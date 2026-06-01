unit uClassCentralizaPessoa;

interface

uses
  System.SysUtils,
  System.Classes,
  System.StrUtils,
  FireDAC.Comp.Client;

type
  TCentralizaPessoaLogProc = reference to procedure(const Msg: string);

  TCentralizaModo = (
    cmConservador,     // só preenche campos vazios na TB_PESSOA
    cmSincronizarSempre // sempre atualiza TB_PESSOA com dados da origem
  );

procedure CentralizarCadastrosParaPessoa(
  Conn: TFDConnection;
  Modo: TCentralizaModo = cmConservador;
  const Log: TCentralizaPessoaLogProc = nil
);

procedure RelatorioDuplicadosProvaveis(
  Conn: TFDConnection;
  const Log: TCentralizaPessoaLogProc
);

implementation

function ApenasNumeros(const S: string): string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to Length(S) do
    if CharInSet(S[I], ['0'..'9']) then
      Result := Result + S[I];
end;

function NormalizaTexto(const S: string): string;
begin
  Result := UpperCase(Trim(S));
  while Pos('  ', Result) > 0 do
    Result := StringReplace(Result, '  ', ' ', [rfReplaceAll]);
end;

function NormalizaEmail(const S: string): string;
begin
  Result := LowerCase(Trim(S));
end;

function NormalizaFone(const S: string): string;
begin
  Result := ApenasNumeros(S);
end;

procedure LogMsg(const Log: TCentralizaPessoaLogProc; const Msg: string);
begin
  if Assigned(Log) then
    Log(Msg);
end;

function GetPessoaIdSmart(
  Qry: TFDQuery;
  const ADoc, AIERG, AEmail, ANome, ATelefone, ACelular: string;
  const ATipoPessoa: string
): Integer;
var
  VDoc, VIeRg, VEmail, VNome, VTel, VCel: string;
begin
  Result := 0;

  VDoc   := ApenasNumeros(ADoc);
  VIeRg  := NormalizaTexto(AIERG);
  VEmail := NormalizaEmail(AEmail);
  VNome  := NormalizaTexto(ANome);
  VTel   := NormalizaFone(ATelefone);
  VCel   := NormalizaFone(ACelular);

  // 1) CPF/CNPJ
  if VDoc <> '' then
  begin
    Qry.Close;
    Qry.SQL.Text := 'SELECT PES_ID FROM TB_PESSOA WHERE PES_CNPJ_CPF = :DOC';
    Qry.ParamByName('DOC').AsString := VDoc;
    Qry.Open;
    if not Qry.IsEmpty then Exit(Qry.FieldByName('PES_ID').AsInteger);
  end;

  // 2) IE/RG
  if VIeRg <> '' then
  begin
    Qry.Close;
    Qry.SQL.Text :=
      'SELECT PES_ID FROM TB_PESSOA ' +
      ' WHERE PES_IE_RG = :IERG AND PES_TIPO_PESSOA = :TIPO';
    Qry.ParamByName('IERG').AsString := VIeRg;
    Qry.ParamByName('TIPO').AsString := ATipoPessoa;
    Qry.Open;
    if not Qry.IsEmpty then Exit(Qry.FieldByName('PES_ID').AsInteger);
  end;

  // 3) Email
  if VEmail <> '' then
  begin
    Qry.Close;
    Qry.SQL.Text := 'SELECT PES_ID FROM TB_PESSOA WHERE LOWER(PES_EMAIL) = :EMAIL';
    Qry.ParamByName('EMAIL').AsString := VEmail;
    Qry.Open;
    if not Qry.IsEmpty then Exit(Qry.FieldByName('PES_ID').AsInteger);
  end;

  // 4) Nome + telefone/celular
  if (VNome <> '') and ((VTel <> '') or (VCel <> '')) then
  begin
    Qry.Close;
    Qry.SQL.Text :=
      'SELECT FIRST 1 PES_ID ' +
      '  FROM TB_PESSOA ' +
      ' WHERE UPPER(PES_RSOCIAL_NOME) = :NOME ' +
      '   AND (' +
      '       REPLACE(REPLACE(REPLACE(REPLACE(COALESCE(PES_TELEFONE, ''''), ''('', ''''), '')'', ''''), ''-'', ''''), '' '', '''') = :TEL ' +
      '    OR REPLACE(REPLACE(REPLACE(REPLACE(COALESCE(PES_CELULAR, ''''), ''('', ''''), '')'', ''''), ''-'', ''''), '' '', '''') = :CEL ' +
      '       )';
    Qry.ParamByName('NOME').AsString := VNome;
    Qry.ParamByName('TEL').AsString := VTel;
    Qry.ParamByName('CEL').AsString := VCel;
    Qry.Open;
    if not Qry.IsEmpty then Exit(Qry.FieldByName('PES_ID').AsInteger);
  end;
end;

procedure AtualizaPessoaConservador(
  Qry: TFDQuery;
  const APesId: Integer;
  const ANome, AFantasia, ADoc, AIERG, AEndereco, AComplemento, ANumero, ABairro: string;
  const ACidade: Variant;
  const ACEP, ATelefone, AFax, ACelular, AEmail, AContato, AObservacao: string;
  const ATipoPessoa: string
);
begin
  Qry.Close;
  Qry.SQL.Text :=
    'UPDATE TB_PESSOA P SET ' +
    '  P.PES_TIPO_PESSOA = COALESCE(P.PES_TIPO_PESSOA, :TIPO), ' +
    '  P.PES_RSOCIAL_NOME = COALESCE(P.PES_RSOCIAL_NOME, :NOME), ' +
    '  P.PES_FANTASIA_APELIDO = COALESCE(P.PES_FANTASIA_APELIDO, :FANT), ' +
    '  P.PES_CNPJ_CPF = COALESCE(P.PES_CNPJ_CPF, :DOC), ' +
    '  P.PES_IE_RG = COALESCE(P.PES_IE_RG, :IERG), ' +
    '  P.PES_ENDERECO = COALESCE(P.PES_ENDERECO, :ENDERECO), ' +
    '  P.PES_COMPLEMENTO = COALESCE(P.PES_COMPLEMENTO, :COMP), ' +
    '  P.PES_NUMERO = COALESCE(P.PES_NUMERO, :NUMERO), ' +
    '  P.PES_BAIRRO = COALESCE(P.PES_BAIRRO, :BAIRRO), ' +
    '  P.PES_CIDADE = COALESCE(P.PES_CIDADE, :CIDADE), ' +
    '  P.PES_CEP = COALESCE(P.PES_CEP, :CEP), ' +
    '  P.PES_TELEFONE = COALESCE(P.PES_TELEFONE, :TEL), ' +
    '  P.PES_FAX = COALESCE(P.PES_FAX, :FAX), ' +
    '  P.PES_CELULAR = COALESCE(P.PES_CELULAR, :CEL), ' +
    '  P.PES_EMAIL = COALESCE(P.PES_EMAIL, :EMAIL), ' +
    '  P.PES_CONTATO = COALESCE(P.PES_CONTATO, :CONTATO), ' +
    '  P.PES_OBSERVACAO = COALESCE(P.PES_OBSERVACAO, :OBS) ' +
    'WHERE P.PES_ID = :ID';

  Qry.ParamByName('ID').AsInteger := APesId;
  Qry.ParamByName('TIPO').AsString := ATipoPessoa;
  Qry.ParamByName('NOME').AsString := ANome;
  Qry.ParamByName('FANT').AsString := AFantasia;
  Qry.ParamByName('DOC').AsString := ApenasNumeros(ADoc);
  Qry.ParamByName('IERG').AsString := NormalizaTexto(AIERG);
  Qry.ParamByName('ENDERECO').AsString := AEndereco;
  Qry.ParamByName('COMP').AsString := AComplemento;
  Qry.ParamByName('NUMERO').AsString := ANumero;
  Qry.ParamByName('BAIRRO').AsString := ABairro;
  Qry.ParamByName('CIDADE').Value := ACidade;
  Qry.ParamByName('CEP').AsString := ACEP;
  Qry.ParamByName('TEL').AsString := ATelefone;
  Qry.ParamByName('FAX').AsString := AFax;
  Qry.ParamByName('CEL').AsString := ACelular;
  Qry.ParamByName('EMAIL').AsString := AEmail;
  Qry.ParamByName('CONTATO').AsString := AContato;
  Qry.ParamByName('OBS').AsString := AObservacao;
  Qry.ExecSQL;
end;

procedure AtualizaPessoaSincronizarSempre(
  Qry: TFDQuery;
  const APesId: Integer;
  const ANome, AFantasia, ADoc, AIERG, AEndereco, AComplemento, ANumero, ABairro: string;
  const ACidade: Variant;
  const ACEP, ATelefone, AFax, ACelular, AEmail, AContato, AObservacao: string;
  const ATipoPessoa: string
);
begin
  Qry.Close;
  Qry.SQL.Text :=
    'UPDATE TB_PESSOA SET ' +
    '  PES_TIPO_PESSOA = :TIPO, ' +
    '  PES_RSOCIAL_NOME = :NOME, ' +
    '  PES_FANTASIA_APELIDO = :FANT, ' +
    '  PES_CNPJ_CPF = COALESCE(:DOC, PES_CNPJ_CPF), ' +
    '  PES_IE_RG = COALESCE(:IERG, PES_IE_RG), ' +
    '  PES_ENDERECO = :ENDERECO, ' +
    '  PES_COMPLEMENTO = :COMP, ' +
    '  PES_NUMERO = :NUMERO, ' +
    '  PES_BAIRRO = :BAIRRO, ' +
    '  PES_CIDADE = :CIDADE, ' +
    '  PES_CEP = :CEP, ' +
    '  PES_TELEFONE = :TEL, ' +
    '  PES_FAX = :FAX, ' +
    '  PES_CELULAR = :CEL, ' +
    '  PES_EMAIL = :EMAIL, ' +
    '  PES_CONTATO = :CONTATO, ' +
    '  PES_OBSERVACAO = :OBS ' +
    'WHERE PES_ID = :ID';

  Qry.ParamByName('ID').AsInteger := APesId;
  Qry.ParamByName('TIPO').AsString := ATipoPessoa;
  Qry.ParamByName('NOME').AsString := ANome;
  Qry.ParamByName('FANT').AsString := AFantasia;

  // DOC / IERG não pode apagar o que já existe, então COALESCE
  Qry.ParamByName('DOC').AsString := NullIf(ApenasNumeros(ADoc), '');
  Qry.ParamByName('IERG').AsString := NullIf(NormalizaTexto(AIERG), '');

  Qry.ParamByName('ENDERECO').AsString := AEndereco;
  Qry.ParamByName('COMP').AsString := AComplemento;
  Qry.ParamByName('NUMERO').AsString := ANumero;
  Qry.ParamByName('BAIRRO').AsString := ABairro;
  Qry.ParamByName('CIDADE').Value := ACidade;
  Qry.ParamByName('CEP').AsString := ACEP;
  Qry.ParamByName('TEL').AsString := ATelefone;
  Qry.ParamByName('FAX').AsString := AFax;
  Qry.ParamByName('CEL').AsString := ACelular;
  Qry.ParamByName('EMAIL').AsString := AEmail;
  Qry.ParamByName('CONTATO').AsString := AContato;
  Qry.ParamByName('OBS').AsString := AObservacao;

  Qry.ExecSQL;
end;

function InserePessoa(
  Qry: TFDQuery;
  const ANome, AFantasia, ADoc, AIERG, AEndereco, AComplemento, ANumero, ABairro: string;
  const ACidade: Variant;
  const ACEP, ATelefone, AFax, ACelular, AEmail, AContato, AObservacao: string;
  const ATipoPessoa: string;
  const FlagCliente, FlagVendedor, FlagFornecedor: Boolean
): Integer;
begin
  Qry.Close;
  Qry.SQL.Text :=
    'INSERT INTO TB_PESSOA (' +
    ' PES_TIPO_PESSOA, PES_RSOCIAL_NOME, PES_FANTASIA_APELIDO, PES_CNPJ_CPF, PES_IE_RG,' +
    ' PES_ENDERECO, PES_COMPLEMENTO, PES_NUMERO, PES_BAIRRO, PES_CIDADE, PES_CEP,' +
    ' PES_TELEFONE, PES_FAX, PES_CELULAR, PES_EMAIL, PES_CONTATO, PES_OBSERVACAO,' +
    ' PES_CLIENTE, PES_VENDEDOR, PES_FORNECEDOR' +
    ') VALUES (' +
    ' :TIPO, :NOME, :FANT, :DOC, :IERG,' +
    ' :ENDERECO, :COMP, :NUMERO, :BAIRRO, :CIDADE, :CEP,' +
    ' :TEL, :FAX, :CEL, :EMAIL, :CONTATO, :OBS,' +
    ' :CLIENTE, :VEND, :FORN' +
    ') RETURNING PES_ID';

  Qry.ParamByName('TIPO').AsString := ATipoPessoa;
  Qry.ParamByName('NOME').AsString := ANome;
  Qry.ParamByName('FANT').AsString := AFantasia;
  Qry.ParamByName('DOC').AsString := ApenasNumeros(ADoc);
  Qry.ParamByName('IERG').AsString := NormalizaTexto(AIERG);
  Qry.ParamByName('ENDERECO').AsString := AEndereco;
  Qry.ParamByName('COMP').AsString := AComplemento;
  Qry.ParamByName('NUMERO').AsString := ANumero;
  Qry.ParamByName('BAIRRO').AsString := ABairro;
  Qry.ParamByName('CIDADE').Value := ACidade;
  Qry.ParamByName('CEP').AsString := ACEP;
  Qry.ParamByName('TEL').AsString := ATelefone;
  Qry.ParamByName('FAX').AsString := AFax;
  Qry.ParamByName('CEL').AsString := ACelular;
  Qry.ParamByName('EMAIL').AsString := AEmail;
  Qry.ParamByName('CONTATO').AsString := AContato;
  Qry.ParamByName('OBS').AsString := AObservacao;

  Qry.ParamByName('CLIENTE').AsString := IfThen(FlagCliente, 'S', 'N');
  Qry.ParamByName('VEND').AsString    := IfThen(FlagVendedor, 'S', 'N');
  Qry.ParamByName('FORN').AsString    := IfThen(FlagFornecedor, 'S', 'N');

  Qry.Open;
  Result := Qry.Fields[0].AsInteger;
end;

procedure MarcarFlagPessoa(Qry: TFDQuery; const APesId: Integer; const CampoFlag: string);
begin
  Qry.Close;
  Qry.SQL.Text := 'UPDATE TB_PESSOA SET ' + CampoFlag + ' = ''S'' WHERE PES_ID = :ID';
  Qry.ParamByName('ID').AsInteger := APesId;
  Qry.ExecSQL;
end;

procedure AtualizaPesIdOrigem(Qry: TFDQuery; const ATabela, ACampoPesId, ACampoPK: string;
  const AValorPK: Variant; const APesId: Integer);
begin
  Qry.Close;
  Qry.SQL.Text :=
    'UPDATE ' + ATabela +
    '   SET ' + ACampoPesId + ' = :PES_ID ' +
    ' WHERE ' + ACampoPK + ' = :PK';

  Qry.ParamByName('PES_ID').AsInteger := APesId;
  Qry.ParamByName('PK').Value := AValorPK;
  Qry.ExecSQL;
end;

procedure ImportaClientes(Conn: TFDConnection; Modo: TCentralizaModo; const Log: TCentralizaPessoaLogProc);
var
  QOrigem, QExec: TFDQuery;
  PesId: Integer;
  Inseridos, Atualizados, AtualizadosPes: Integer;

  VClienteId: Integer;
  VTipoPessoa, VNome, VFantasia, VDoc, VIeRg: string;
  VEndereco, VComplemento, VNumero, VBairro: string;
  VCidade: Variant;
  VCEP, VTelefone, VFax, VCelular: string;
  VEmail, VContato, VObservacao: string;
begin
  Inseridos := 0;
  Atualizados := 0;
  AtualizadosPes := 0;

  QOrigem := TFDQuery.Create(nil);
  QExec := TFDQuery.Create(nil);
  try
    QOrigem.Connection := Conn;
    QExec.Connection := Conn;

    QOrigem.SQL.Text :=
      'SELECT CLI_ID, CLI_PES_ID, CLI_TIPO_PESSOA, CLI_RSOCIAL_NOME, CLI_FANTASIA_APELIDO, CLI_CNPJ_CPF,' +
      '       CLI_IE_RG, CLI_ENDERECO, CLI_COMPLEMENTO, CLI_NUMERO, CLI_BAIRRO,' +
      '       CLI_CIDADE, CLI_CEP, CLI_TELEFONE, CLI_FAX, CLI_CELULAR, CLI_EMAIL,' +
      '       CLI_CONTATO, CLI_OBSERVACAO ' +
      '  FROM TB_CLIENTE';
    QOrigem.Open;

    while not QOrigem.Eof do
    begin
      VClienteId    := QOrigem.FieldByName('CLI_ID').AsInteger;

      VTipoPessoa   := QOrigem.FieldByName('CLI_TIPO_PESSOA').AsString;
      VNome         := QOrigem.FieldByName('CLI_RSOCIAL_NOME').AsString;
      VFantasia     := QOrigem.FieldByName('CLI_FANTASIA_APELIDO').AsString;
      VDoc          := QOrigem.FieldByName('CLI_CNPJ_CPF').AsString;
      VIeRg         := QOrigem.FieldByName('CLI_IE_RG').AsString;
      VEndereco     := QOrigem.FieldByName('CLI_ENDERECO').AsString;
      VComplemento  := QOrigem.FieldByName('CLI_COMPLEMENTO').AsString;
      VNumero       := QOrigem.FieldByName('CLI_NUMERO').AsString;
      VBairro       := QOrigem.FieldByName('CLI_BAIRRO').AsString;
      VCidade       := QOrigem.FieldByName('CLI_CIDADE').Value;
      VCEP          := QOrigem.FieldByName('CLI_CEP').AsString;
      VTelefone     := QOrigem.FieldByName('CLI_TELEFONE').AsString;
      VFax          := QOrigem.FieldByName('CLI_FAX').AsString;
      VCelular      := QOrigem.FieldByName('CLI_CELULAR').AsString;
      VEmail        := QOrigem.FieldByName('CLI_EMAIL').AsString;
      VContato      := QOrigem.FieldByName('CLI_CONTATO').AsString;
      VObservacao   := QOrigem.FieldByName('CLI_OBSERVACAO').AsString;

      if (not QOrigem.FieldByName('CLI_PES_ID').IsNull) and
         (QOrigem.FieldByName('CLI_PES_ID').AsInteger > 0) then
        PesId := QOrigem.FieldByName('CLI_PES_ID').AsInteger
      else
        PesId := GetPessoaIdSmart(QExec, VDoc, VIeRg, VEmail, VNome, VTelefone, VCelular, VTipoPessoa);

      if PesId = 0 then
      begin
        PesId := InserePessoa(QExec,
          VNome, VFantasia, VDoc, VIeRg, VEndereco, VComplemento, VNumero, VBairro, VCidade,
          VCEP, VTelefone, VFax, VCelular, VEmail, VContato, VObservacao,
          VTipoPessoa, True, False, False
        );
        Inc(Inseridos);
      end
      else
      begin
        if Modo = cmSincronizarSempre then
          AtualizaPessoaSincronizarSempre(QExec, PesId,
            VNome, VFantasia, VDoc, VIeRg, VEndereco, VComplemento, VNumero, VBairro, VCidade,
            VCEP, VTelefone, VFax, VCelular, VEmail, VContato, VObservacao, VTipoPessoa
          )
        else
          AtualizaPessoaConservador(QExec, PesId,
            VNome, VFantasia, VDoc, VIeRg, VEndereco, VComplemento, VNumero, VBairro, VCidade,
            VCEP, VTelefone, VFax, VCelular, VEmail, VContato, VObservacao, VTipoPessoa
          );

        MarcarFlagPessoa(QExec, PesId, 'PES_CLIENTE');
        Inc(Atualizados);
      end;

      AtualizaPesIdOrigem(QExec, 'TB_CLIENTE', 'CLI_PES_ID', 'CLI_ID', VClienteId, PesId);
      Inc(AtualizadosPes);

      QOrigem.Next;
    end;

    LogMsg(Log, Format('[CLIENTES] Inseridos: %d | Atualizados: %d | PES_ID gravados: %d',
      [Inseridos, Atualizados, AtualizadosPes]));
  finally
    QOrigem.Free;
    QExec.Free;
  end;
end;

// ✅ Mesma lógica pode ser copiada para ImportaVendedores / ImportaFornecedores
// (Se quiser, eu já completo fornecedor também quando você mandar os campos/nomes.)

procedure CentralizarCadastrosParaPessoa(
  Conn: TFDConnection;
  Modo: TCentralizaModo;
  const Log: TCentralizaPessoaLogProc
);
begin
  Conn.StartTransaction;
  try
    ImportaClientes(Conn, Modo, Log);
    // ImportaVendedores(Conn, Modo, Log);
    // ImportaFornecedores(Conn, Modo, Log);
    Conn.Commit;

    LogMsg(Log, 'Centralização finalizada com sucesso.');
  except
    on E: Exception do
    begin
      Conn.Rollback;
      LogMsg(Log, 'ERRO: ' + E.Message);
      raise;
    end;
  end;
end;

procedure RelatorioDuplicadosProvaveis(Conn: TFDConnection; const Log: TCentralizaPessoaLogProc);
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := Conn;

    // Possíveis duplicados: mesmo nome + mesmo telefone/celular OU mesmo email
    Q.SQL.Text :=
      'SELECT A.PES_ID AS PES1, B.PES_ID AS PES2, A.PES_RSOCIAL_NOME AS NOME, ' +
      '       A.PES_TELEFONE AS TEL1, B.PES_TELEFONE AS TEL2, ' +
      '       A.PES_CELULAR AS CEL1, B.PES_CELULAR AS CEL2, ' +
      '       A.PES_EMAIL AS EMAIL1, B.PES_EMAIL AS EMAIL2 ' +
      '  FROM TB_PESSOA A ' +
      '  JOIN TB_PESSOA B ON B.PES_ID > A.PES_ID ' +
      ' WHERE UPPER(A.PES_RSOCIAL_NOME) = UPPER(B.PES_RSOCIAL_NOME) ' +
      '   AND ( ' +
      '        (COALESCE(A.PES_EMAIL, '''') <> '''' AND LOWER(A.PES_EMAIL) = LOWER(B.PES_EMAIL)) ' +
      '     OR (COALESCE(A.PES_TELEFONE, '''') <> '''' AND A.PES_TELEFONE = B.PES_TELEFONE) ' +
      '     OR (COALESCE(A.PES_CELULAR, '''') <> '''' AND A.PES_CELULAR = B.PES_CELULAR) ' +
      '       ) ' +
      ' ORDER BY A.PES_RSOCIAL_NOME';

    Q.Open;

    LogMsg(Log, '--- POSSÍVEIS DUPLICADOS TB_PESSOA ---');
    while not Q.Eof do
    begin
      LogMsg(Log,
        Format('PES1=%d | PES2=%d | %s | TEL:%s/%s | CEL:%s/%s | EMAIL:%s/%s',
          [Q.FieldByName('PES1').AsInteger,
           Q.FieldByName('PES2').AsInteger,
           Q.FieldByName('NOME').AsString,
           Q.FieldByName('TEL1').AsString,
           Q.FieldByName('TEL2').AsString,
           Q.FieldByName('CEL1').AsString,
           Q.FieldByName('CEL2').AsString,
           Q.FieldByName('EMAIL1').AsString,
           Q.FieldByName('EMAIL2').AsString]
        )
      );
      Q.Next;
    end;

    LogMsg(Log, '--- FIM RELATÓRIO ---');
  finally
    Q.Free;
  end;
end;

end.

