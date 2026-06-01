unit UClassPessoaUtils;

interface

uses
  System.SysUtils,
  System.StrUtils,
  System.Classes,
  Data.DB,
  FireDAC.Comp.Client,
  FireDAC.Stan.Intf;

type
  /// <summary>
  ///  Helper para criar/obter TB_PESSOA a partir de um dataset (Cliente/Fornecedor/Vendedor/Colaborador)
  ///  sem precisar passar todos os parâmetros. Copia automaticamente campos comuns usando prefixo.
  /// </summary>
  TPessoaUtils = class
  public
    class function OnlyDigits(const S: string): string; static;

    /// <summary>
    ///  Retorna PES_ID existente (por CPF/CNPJ) ou cria novo em TB_PESSOA copiando campos.
    ///  - ASource: query/dataset já posicionado no registro origem
    ///  - APrefix: 'CLI_' | 'FOR_' | 'VDR_' | 'COL_'
    ///  - Flags: marca PES_CLIENTE/FORNECEDOR/VENDEDOR/COLABORADOR como 'S' quando True
    /// </summary>
    class function GetOrCreatePessoaFromDataset(
      AConn: TFDCustomConnection;
      ATrans: TFDTransaction;
      ASource: TFDQuery;
      const APrefix: string;
      ACliente, AFornecedor, AVendedor, AColaborador: Boolean
    ): Integer; static;
  private
    class function GetFieldStrSafe(Q: TFDQuery; const FieldName: string): string; static;

    class procedure SetPessoaFlags(
      AConn: TFDCustomConnection;
      ATrans: TFDTransaction;
      APesID: Integer;
      ACliente, AFornecedor, AVendedor, AColaborador: Boolean
    ); static;
  end;

implementation

class function TPessoaUtils.OnlyDigits(const S: string): string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to Length(S) do
    if CharInSet(S[I], ['0'..'9']) then
      Result := Result + S[I];
end;

class function TPessoaUtils.GetFieldStrSafe(Q: TFDQuery; const FieldName: string): string;
var
  F: TField;
begin
  F := Q.FindField(FieldName);
  if (F = nil) or F.IsNull then
    Exit('');
  Result := Trim(F.AsString);
end;

class procedure TPessoaUtils.SetPessoaFlags(
  AConn: TFDCustomConnection;
  ATrans: TFDTransaction;
  APesID: Integer;
  ACliente, AFornecedor, AVendedor, AColaborador: Boolean
);
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := AConn;
    Q.Transaction := ATrans;

    Q.SQL.Text :=
      'UPDATE TB_PESSOA P SET ' +
      '  P.PES_CLIENTE     = CASE WHEN :CLI = ''S'' THEN ''S'' ELSE P.PES_CLIENTE END, ' +
      '  P.PES_FORNECEDOR  = CASE WHEN :FORN = ''S'' THEN ''S'' ELSE P.PES_FORNECEDOR END, ' +
      '  P.PES_VENDEDOR    = CASE WHEN :VDR = ''S'' THEN ''S'' ELSE P.PES_VENDEDOR END, ' +
      '  P.PES_COLABORADOR = CASE WHEN :COL = ''S'' THEN ''S'' ELSE P.PES_COLABORADOR END, ' +
      '  P.PES_ULTIMA_ALTERACAO = CURRENT_TIMESTAMP ' +
      'WHERE P.PES_ID = :ID';

    Q.ParamByName('CLI').AsString  := IfThen(ACliente, 'S', 'N');
    Q.ParamByName('FORN').AsString := IfThen(AFornecedor, 'S', 'N');
    Q.ParamByName('VDR').AsString  := IfThen(AVendedor, 'S', 'N');
    Q.ParamByName('COL').AsString  := IfThen(AColaborador, 'S', 'N');
    Q.ParamByName('ID').AsInteger  := APesID;

    Q.ExecSQL;
  finally
    Q.Free;
  end;
end;

class function TPessoaUtils.GetOrCreatePessoaFromDataset(
  AConn: TFDCustomConnection;
  ATrans: TFDTransaction;
  ASource: TFDQuery;
  const APrefix: string;
  ACliente, AFornecedor, AVendedor, AColaborador: Boolean
): Integer;
const
  // Sufixos comuns (PES_ + sufixo) e (PREFIXO + sufixo) para CLI_/FOR_/VDR_
  COMMON_SUFFIXES: array[0..19] of string = (
    'TIPO_PESSOA',
    'RSOCIAL_NOME',
    'FANTASIA_APELIDO',
    'CNPJ_CPF',
    'IE_RG',
    'ENDERECO',
    'COMPLEMENTO',
    'NUMERO',
    'BAIRRO',
    'CIDADE',
    'CEP',
    'TELEFONE',
    'FAX',
    'CELULAR',
    'EMAIL',
    'CONTATO',
    'OBSERVACAO',
    'DT_CADASTRO',
    'DT_NASCIMENTO',
    'STATUS'
  );
var
  QFind, QPessoa, QGen: TFDQuery;
  PesID: Integer;
  Doc: string;
  I: Integer;
  SrcField, PesField: TField;
  SrcName, PesName: string;

  function GetDocFromSource: string;
  begin
    // Cliente/Fornecedor/Vendedor usam *_CNPJ_CPF
    if not SameText(APrefix, 'COL_') then
      Exit(OnlyDigits(GetFieldStrSafe(ASource, APrefix + 'CNPJ_CPF')));

    // Colaborador: COL_CPF
    Result := OnlyDigits(GetFieldStrSafe(ASource, 'COL_CPF'));
  end;

  procedure CopyCommonFields;
  var
    i: integer;
  begin
    for I := Low(COMMON_SUFFIXES) to High(COMMON_SUFFIXES) do
    begin
      PesName := 'PES_' + COMMON_SUFFIXES[I];

      // Colaborador tem nomes diferentes para alguns campos
      if SameText(APrefix, 'COL_') then
      begin
        if COMMON_SUFFIXES[I] = 'RSOCIAL_NOME' then
          SrcName := 'COL_NOME'
        else if COMMON_SUFFIXES[I] = 'FANTASIA_APELIDO' then
          SrcName := 'COL_APELIDO'
        else if COMMON_SUFFIXES[I] = 'CNPJ_CPF' then
          SrcName := 'COL_CPF'
        else if COMMON_SUFFIXES[I] = 'IE_RG' then
          SrcName := 'COL_RG'
        else
          SrcName := APrefix + COMMON_SUFFIXES[I]; // pode não existir e será ignorado
      end
      else
        SrcName := APrefix + COMMON_SUFFIXES[I];

      PesField := QPessoa.FindField(PesName);
      SrcField := ASource.FindField(SrcName);

      if (PesField <> nil) and (SrcField <> nil) and (not PesField.ReadOnly) and (not SrcField.IsNull) then
        PesField.Value := SrcField.Value;
    end;
  end;

begin
  Result := 0;

  if (AConn = nil) then
    raise Exception.Create('TPessoaUtils: AConn nil.');

  if (ATrans = nil) then
    raise Exception.Create('TPessoaUtils: ATrans nil.');

  if (ASource = nil) then
    raise Exception.Create('TPessoaUtils: ASource nil.');

  if not ASource.Active then
    raise Exception.Create('TPessoaUtils: ASource precisa estar aberta/ativa.');

  Doc := GetDocFromSource;

  QFind := TFDQuery.Create(nil);
  QPessoa := TFDQuery.Create(nil);
  QGen := TFDQuery.Create(nil);
  try
    QFind.Connection := AConn;
    QFind.Transaction := ATrans;

    // 1) Se tem CPF/CNPJ, tenta achar pessoa existente
    PesID := 0;
    if Doc <> '' then
    begin
      QFind.SQL.Text := 'SELECT PES_ID FROM TB_PESSOA WHERE PES_CNPJ_CPF = :DOC ROWS 1';
      QFind.ParamByName('DOC').AsString := Doc;
      QFind.Open;
      if not QFind.Eof then
        PesID := QFind.FieldByName('PES_ID').AsInteger;
      QFind.Close;
    end;

    // 2) Se achou, só liga flags e retorna
    if PesID > 0 then
    begin
      SetPessoaFlags(AConn, ATrans, PesID, ACliente, AFornecedor, AVendedor, AColaborador);
      Exit(PesID);
    end;

    // 3) Se não achou, cria
    QGen.Connection := AConn;
    QGen.Transaction := ATrans;
    QGen.SQL.Text := 'SELECT GEN_ID(GEN_TB_PESSOA_ID, 1) AS NEW_ID FROM RDB$DATABASE';
    QGen.Open;
    PesID := QGen.FieldByName('NEW_ID').AsInteger;
    QGen.Close;

    QPessoa.FieldOptions.AutoCreateMode := acCombineAlways;
    QPessoa.Connection := AConn;
    QPessoa.Transaction := ATrans;

    // abre estrutura (sem registros)
    QPessoa.SQL.Text := 'SELECT * FROM TB_PESSOA WHERE 1=0';
    QPessoa.Open;
    QPessoa.Insert;

    QPessoa.FieldByName('PES_ID').AsInteger := PesID;

    // flags
    if QPessoa.FindField('PES_CLIENTE') <> nil then
      QPessoa.FieldByName('PES_CLIENTE').AsString := IfThen(ACliente, 'S', 'N');
    if QPessoa.FindField('PES_FORNECEDOR') <> nil then
      QPessoa.FieldByName('PES_FORNECEDOR').AsString := IfThen(AFornecedor, 'S', 'N');
    if QPessoa.FindField('PES_VENDEDOR') <> nil then
      QPessoa.FieldByName('PES_VENDEDOR').AsString := IfThen(AVendedor, 'S', 'N');
    if QPessoa.FindField('PES_COLABORADOR') <> nil then
      QPessoa.FieldByName('PES_COLABORADOR').AsString := IfThen(AColaborador, 'S', 'N');

    // copia campos comuns automaticamente
    CopyCommonFields;

    // força doc normalizado (se tiver)
    if (Doc <> '') and (QPessoa.FindField('PES_CNPJ_CPF') <> nil) then
      QPessoa.FieldByName('PES_CNPJ_CPF').AsString := Doc;

    // defaults
    if (QPessoa.FindField('PES_DT_CADASTRO') <> nil) and QPessoa.FieldByName('PES_DT_CADASTRO').IsNull then
      QPessoa.FieldByName('PES_DT_CADASTRO').AsDateTime := Date;

    if (QPessoa.FindField('PES_STATUS') <> nil) and QPessoa.FieldByName('PES_STATUS').IsNull then
      QPessoa.FieldByName('PES_STATUS').AsString := 'A';

    try
      QPessoa.Post;
    except
      // Corrida/violação de unique: tenta buscar de novo e retorna o existente
      QPessoa.Cancel;

      if Doc <> '' then
      begin
        QFind.SQL.Text := 'SELECT PES_ID FROM TB_PESSOA WHERE PES_CNPJ_CPF = :DOC ROWS 1';
        QFind.ParamByName('DOC').AsString := Doc;
        QFind.Open;
        if not QFind.Eof then
        begin
          PesID := QFind.FieldByName('PES_ID').AsInteger;
          QFind.Close;
          SetPessoaFlags(AConn, ATrans, PesID, ACliente, AFornecedor, AVendedor, AColaborador);
          Exit(PesID);
        end;
        QFind.Close;
      end;

      raise; // se não era corrida, sobe o erro real
    end;

    Result := PesID;
  finally
    QFind.Free;
    QPessoa.Free;
    QGen.Free;
  end;
end;

end.
