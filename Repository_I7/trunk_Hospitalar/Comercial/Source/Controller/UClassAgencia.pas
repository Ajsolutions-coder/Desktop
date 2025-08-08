unit UClassAgencia;

interface

uses UClassGlobal, UDMAgencia, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UClassBanco, UClassCidade;

Type
  TAgencia = Class
  Protected
    FBcaCodigoAgencia: string;
    FBcaCodigoBanco  : TBanco;
    FBcaNomeAgencia  : string;
    FBcaEndereco     : string;
    FBcaNumero       : string;
    FBcaComplemento  : string;
    FBcaBairro       : string;
    FBcaCep          : string;
    FBcaCidade       : TCidade;
    FBcaTelefone     : string;
    FBcaDataInicio   : TDate;
    FBcaGerente      : string;

  Published
    property BcaCodigoAgencia : string read FBcaCodigoAgencia write FBcaCodigoAgencia;
    property BcaCodigoBanco   : TBanco read FBcaCodigoBanco   write FBcaCodigoBanco  ;
    property BcaNomeAgencia   : string read FBcaNomeAgencia   write FBcaNomeAgencia  ;
    property BcaEndereco      : string read FBcaEndereco      write FBcaEndereco     ;
    property BcaNumero        : string read FBcaNumero        write FBcaNumero       ;
    property BcaComplemento   : string read FBcaComplemento   write FBcaComplemento  ;
    property BcaBairro        : string read FBcaBairro        write FBcaBairro       ;
    property BcaCep           : string read FBcaCep           write FBcaCep          ;
    property BcaCidade        : TCidade read FBcaCidade        write FBcaCidade       ;
    property BcaTelefone      : string read FBcaTelefone      write FBcaTelefone     ;
    property BcaDataInicio    : TDate read FBcaDataInicio    write FBcaDataInicio   ;
    property BcaGerente       : string read FBcaGerente       write FBcaGerente      ;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  function RetornarQueryPesquisa(): TFDQuery;
  procedure FecharQueryPesquisa();
  procedure AbrirQueryLookups();
  procedure FecharQueryLookups();
  function RetornarDadosAgencia(pCodBanco, pCodAgencia: string): TAgencia;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);

  implementation

{ TCidade }


procedure AbrirQueryLista;
begin
  DMAgencia.fdqryLISTA_AGENCIA.Open();
end;

procedure FecharQueryLista;
begin
  DMAgencia.fdqryLISTA_AGENCIA.Close;
  if (DMAgencia.fdtrnsAgencia.Active) then
    DMAgencia.fdtrnsAgencia.Commit;
end;

function RetornarQueryPesquisa(): TFDQuery;
begin
  Result := DMAgencia.fdqryPESQUISAR_AGENCIA;
end;

procedure FecharQueryPesquisa;
begin
  DMAgencia.fdqryPESQUISAR_AGENCIA.Close;
  if (DMAgencia.fdtrnsAgencia.Active) then
    DMAgencia.fdtrnsAgencia.Commit;
end;

procedure AbrirQueryLookups;
begin
  // Abrir Query Lookup Banco
  UClassBanco.AbrirQueryLista;
  // Abrir Query Lookup Cidade
  UClassCidade.AbrirQueryLista;
end;

procedure FecharQueryLookups;
begin
  // Fechar Query Lookup Banco
  UClassBanco.FecharQueryLista;
  // Fechar Query Lookup Cidade
  UClassCidade.FecharQueryLista;
end;

function RetornarDadosAgencia(pCodBanco, pCodAgencia: string): TAgencia;
var
  Query: TFDQuery;
  Agencia: TAgencia;
begin
  Agencia := TAgencia.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMAgencia.fdtrnsAgencia;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select First 1  ');
    Query.SQL.Add('  tb_banco_agencia.bca_codigo_agencia, ');
    Query.SQL.Add('  tb_banco_agencia.bca_codigo_banco, ');
    Query.SQL.Add('  tb_banco_agencia.bca_nome_agencia ');
    Query.SQL.Add('from tb_banco_agencia ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_banco_agencia.bca_codigo_agencia = ' + QuotedStr(pCodAgencia) + ') ');
    if (pCodBanco <> EmptyStr) then
      Query.SQL.Add(' and (tb_banco_agencia.bca_codigo_banco = ' + QuotedStr(pCodBanco) + ') ');
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Agencia.BcaCodigoAgencia:= Query.FieldByName('bca_codigo_agencia').AsString;
      Agencia.BcaCodigoBanco  := UClassBanco.RetornarDadosBanco(Query.FieldByName('bca_codigo_banco').AsString);
      Agencia.BcaNomeAgencia  := Query.FieldByName('bca_nome_agencia').AsString;
    end
    else
      Agencia.BcaCodigoAgencia := EmptyStr;
    Query.Close;
    if (DMAgencia.fdtrnsAgencia.Active) then
      DMAgencia.fdtrnsAgencia.Commit;
  finally
    FreeAndNil(Query);
  end;
  Result := Agencia;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMAgencia.fdqryLISTA_AGENCIA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMAgencia.fdqryLISTA_AGENCIA);
  DMAgencia.fdqryLISTA_AGENCIA.SQL.Clear;
  DMAgencia.fdqryLISTA_AGENCIA.SQL.Add(SqlPadrao);
  if (pValor <> EmptyStr) then
    DMAgencia.fdqryLISTA_AGENCIA.SQL.Add(' where (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMAgencia.fdqryLISTA_AGENCIA.SQL.Add(' order by tb_banco_agencia.bca_codigo_banco, tb_banco_agencia.bca_codigo_agencia');
  DMAgencia.fdqryLISTA_AGENCIA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lookup
  UClassAgencia.AbrirQueryLookups;
  // Abrir Query Agencia
  DMAgencia.fdqryTB_AGENCIA.Close;
  DMAgencia.fdqryTB_AGENCIA.ParamByName('bca_codigo_banco').AsString := pAbertura.pString01;
  DMAgencia.fdqryTB_AGENCIA.ParamByName('bca_codigo_agencia').AsString := pAbertura.pString02;
  DMAgencia.fdqryTB_AGENCIA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMAgencia.fdqryTB_AGENCIA.State in [dsEdit, dsInsert]) then
        DMAgencia.fdqryTB_AGENCIA.Post;
      if (DMAgencia.fdtrnsAgencia.Active) then
        DMAgencia.fdtrnsAgencia.Commit;
    end
    else
    if (Acao = 'E') then
    begin
      DMAgencia.fdqryTB_AGENCIA.Delete;
      if (DMAgencia.fdtrnsAgencia.Active) then
        DMAgencia.fdtrnsAgencia.Commit;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMAgencia.fdqryTB_AGENCIA.State in [dsEdit]) then
      DMAgencia.fdqryTB_AGENCIA.Cancel;
    if (DMAgencia.fdtrnsAgencia.Active) then
      DMAgencia.fdtrnsAgencia.Rollback;
  end;
  DMAgencia.fdqryTB_AGENCIA.Close;
  // Finalizar Query Lookup
  UClassAgencia.FecharQueryLookups;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMAgencia.fdqryTB_AGENCIA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pString01 := EmptyStr;
    pAbertura.pString02 := EmptyStr;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMAgencia.fdqryTB_AGENCIA.Insert;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMAgencia.fdqryTB_AGENCIA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

end.

