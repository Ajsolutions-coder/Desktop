unit UClassNumeracaoControleComanda;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UDMNumeracaoControleComanda;

Type
  TNumeracaoControleComanda = Class
  Protected
    FnccEmpresa        : Integer;
    FnccId             : Integer;
    FnccEmissao        : TDate;
    FnccValor_um_ini   : Integer;
    FnccValor_um_fim   : Integer;
    FnccValor_dois_ini : Integer;
    FnccValor_dois_fim : Integer;

  Published
    property nccEmpresa        : Integer read FnccEmpresa        write FnccEmpresa;
    property nccId             : Integer read FnccId             write FnccId;
    property nccEmissao        : TDate   read FnccEmissao        write FnccEmissao;
    property nccValor_um_ini   : Integer read FnccValor_um_ini   write FnccValor_um_ini;
    property nccValor_um_fim   : Integer read FnccValor_um_fim   write FnccValor_um_fim;
    property nccValor_dois_ini : Integer read FnccValor_dois_ini write FnccValor_dois_ini;
    property nccValor_dois_fim : Integer read FnccValor_dois_fim write FnccValor_dois_fim;

  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosMarca(pNumeracaoControleComanda: Integer): TNumeracaoControleComanda;

  procedure ExportarMarcaEmpresasHeranca();
  procedure ExcluirMarcaEmpresaHeranca();

  function VerificarDataNumeracao(pData : TDate): Boolean;


  var
    QryAnterior, QryNovo: TFDQuery;

implementation
uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UClassExportarCadastro;

procedure AbrirQueryLista;
begin
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.Close;
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.ParamByName('ncc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.Open();
end;

procedure FecharQueryLista;
begin
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.Close;

  if (DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda.Active) then
    DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA);
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.SQL.Clear;
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.SQL.Add(SqlPadrao);
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.SQL.Add(' where ( NumeracaoControleComanda.ncc_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.SQL.Add(' order by NumeracaoControleComanda.ncc_id desc');
  DMNumeracaoControleComanda.fdqryLISTA_NUMERACAO_CONTROLE_COMANDA.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Close;
  DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.ParamByName('ncc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.ParamByName('ncc_id').AsInteger := pAbertura.pInteger01;
  DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vNCCId      : string;     // Variavel para armazenar ID e Nome para Auditoria
  vNCCEmissao : TDate;      // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vNCCId      := DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_ID.AsString;
    // vNCCEmissao := DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_EMISSAO.AsString; // .AsDateTime;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.State in [dsEdit, dsInsert]) then
        DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Post;

//        if (DMProdMarca.fdqryTB_MARCA.State in [dsEdit, dsInsert]) then

      // Exportar grupo para empresas que herdam dessa
      if (Acao = 'I') or (Acao = 'A') then
        UClassNumeracaoControleComanda.ExportarMarcaEmpresasHeranca();
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      UClassNumeracaoControleComanda.ExcluirMarcaEmpresaHeranca();
      DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA;
      UClassAuditoria.AuditarQuery('TB_NUMERACAO_CONTROLE_COMANDA', 'NUMERAÇÃO CONTROLE DE COMANDAS', vNCCId, ' ', Acao, getNow, QryAnterior, QryNovo, DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda, TGlobal.GetInstance.UsuId);
    end;

    if (DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Active) then
      DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda.Commit;

  end;
  if (Botao = 'CAN') then
  begin
    if (DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.State in [dsEdit]) then
      DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Cancel;
    if (DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Active) then
      DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda.Rollback;
  end;
  DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda.StartTransaction;
  DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_NUMERACAO_CONTROLE_COMANDA');

    // 4 - Preecher os campos chave
    DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_EMISSAO.AsDateTime := UClassGlobal.getDate;
    DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_INI.AsInteger := 0;
    DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_VALOR_DOIS_FIM.AsInteger := 0;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.SQL.Text;
    QryAnterior.ParamByName('ncc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('ncc_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosMarca(pNumeracaoControleComanda: Integer): TNumeracaoControleComanda;
var
  Query: TFDQuery;
  vMarca: TNumeracaoControleComanda;
begin
  vMarca := TNumeracaoControleComanda.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                           ');
    Query.SQL.Add('    tb_numeracao_controle_comanda.ncc_id,                         ');
    Query.SQL.Add('    tb_numeracao_controle_comanda.ncc_emissao                     ');
    Query.SQL.Add('from tb_numeracao_controle_comanda                                ');
    Query.SQL.Add('where                                                             ');
    Query.SQL.Add('      (tb_numeracao_controle_comanda.ncc_empresa  = :ncc_empresa) ');
    Query.SQL.Add('   and (tb_numeracao_controle_comanda.ncc_id = :ncc_id)           ');
    Query.ParamByName('ncc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ncc_id').AsInteger      := pNumeracaoControleComanda;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vMarca.nccId := Query.FieldByName('ncc_id').AsInteger;
      vMarca.nccEmissao := Query.FieldByName('ncc_emissao').AsDateTime;
    end
    else
      vMarca.nccId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vMarca;
end;

procedure ExportarMarcaEmpresasHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' update or insert into TB_NUMERACAO_CONTROLE_COMANDA (NCC_EMPRESA, NCC_ID, NCC_EMISSAO) ');
    Query.SQL.Add('  values (:NCC_EMPRESA, :NCC_ID, :NCC_EMISSAO)                                          ');
    Query.SQL.Add('  matching (NCC_EMPRESA, NCC_ID)                                                        ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExportarCadastro(Query, DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDA, 'NCC_EMPRESA', DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExcluirMarcaEmpresaHeranca();
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNumeracaoControleComanda.fdtrnsNumeracaoControleComanda;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_NUMERACAO_CONTROLE_COMANDA ');
    Query.SQL.Add(' where (NCC_EMPRESA = :empresa) and        ');
    Query.SQL.Add('       (NCC_ID = :codigo)                  ');

    // Abrir Query de empresas que herdam dessa
    UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId);
    // Verificar se existem empresas que herdam
    if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
      Exit;
    // Percorre Empresas
    DMEmpresa.fdqryEMPRESAS_HERANCA.First;
    while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
    begin
      if (DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO.AsString = 'S') then
        UClassExportarCadastro.ExcluirCadastro(Query, DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger, DMNumeracaoControleComanda.fdqryTB_NUMERACAO_CONTROLE_COMANDANCC_ID.AsInteger);
      DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
    end;
    UClassEmpresa.FecharQueryEmpresaHeranca();
  finally
    FreeAndNil(Query);
  end;
end;

function VerificarDataNumeracao(pData : TDate): Boolean;
var
  Query: TFDQuery;
begin
  Result := False;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNumeracaoControleComanda.fdtrnsNumeracao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                          ');
    Query.SQL.Add('    tb_numeracao_controle_comanda.ncc_id                         ');
    Query.SQL.Add('from tb_numeracao_controle_comanda                               ');
    Query.SQL.Add('where                                                            ');
    Query.SQL.Add('   (                                                             ');
    Query.SQL.Add('      (tb_numeracao_controle_comanda.ncc_empresa = :empresa)     ');
    Query.SQL.Add('   and                                                           ');
    Query.SQL.Add('      (tb_numeracao_controle_comanda.ncc_emissao = :data)        ');
    Query.SQL.Add('   )                                                             ');

    Query.ParamByName('empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('data').AsDate          := pData;
    Query.Open;
    //Query.FetchAll;

    if (Query.RecordCount > 0) then
    begin
      Result := True;
    end
    else
    begin
      Result := False;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;


end.
