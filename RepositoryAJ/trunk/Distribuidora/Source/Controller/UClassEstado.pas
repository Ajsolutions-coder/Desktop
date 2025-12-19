unit UClassEstado;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, vcl.Controls, Classes;

type
  TEstado = Class
  Protected
    FEstId: Integer;
    FEstNome: string;
    FEstSigla: string;
    FEstRegiao: string;
    FPaiNome: string;
    FEstTipoDifal: string;
    FEstICMSAliq: Currency;
    FEstICMSAliqConsFinal: Currency;
    FEstIBSUF: Currency;
    FEstGovRedutor: Currency;
    FEstImpAliq: Currency;
    FEstFCPAliq: Currency;
    FEstCodOrSt: String;
    FEstCodReceitaSt: String;
    FEstDiaVenctoSt: Integer;
    FEstCodOrDifal: String;
    FEstCodReceitaDifal: String;
    FEstDiaVenctoDifal: Integer;
  Published
    property EstId : Integer read FEstId write FEstId;
    property EstNome : string read FEstNome write FEstNome;
    property EstSigla : string read FEstSigla write FEstSigla;
    property EstRegiao : string read FEstRegiao write FEstRegiao;
    property PaiNome : string read FPaiNome write FPaiNome;
    property EstTipoDifal : string read FEstTipoDifal write FEstTipoDifal;
    property EstICMSAliq : currency read FEstICMSAliq write FEstICMSAliq;
    property EstIBSUF : currency read FEstIBSUF write FEstIBSUF;
    property EstGovRedutor : currency read FEstGovRedutor write FEstGovRedutor;
    property EstICMSAliqConsFinal : currency read FEstICMSAliqConsFinal write FEstICMSAliqConsFinal;
    property EstImpAliq : currency read FEstImpAliq write FEstImpAliq;
    property EstFCPAliq : currency read FEstFCPAliq write FEstFCPAliq;
    property EstDiaVenctoSt : Integer read FEstDiaVenctoSt write FEstDiaVenctoSt;
    property EstCodOrSt : string read FEstCodOrSt write FEstCodOrSt;
    property EstCodReceitaSt : string read FEstCodReceitaSt write FEstCodReceitaSt;
    property EstDiaVenctoDifal : Integer read FEstDiaVenctoDifal write FEstDiaVenctoDifal;
    property EstCodReceitaDifal : string read FEstCodReceitaDifal write FEstCodReceitaDifal;
    property EstCodOrDifal : string read FEstCodOrDifal write FEstCodOrDifal;
  end;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  function RetornaDadosEstado(pEstadoId: Integer; pUF: string = ''): TEstado;
  function AbrirEstado(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMEstado, UClassAuditoria, UManEstado;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMEstado.fdqryTB_ESTADO.Close;
  DMEstado.fdqryTB_ESTADO.ParamByName('est_id').AsInteger := pAbertura.pInteger01;
  DMEstado.fdqryTB_ESTADO.Open;

  DMEstado.fdqryLISTA_PAIS.Close;
  DMEstado.fdqryLISTA_PAIS.Open();
end;

procedure AbrirQueryLista;
begin
  DMEstado.fdqryLISTA_ESTADO.Close;
  DMEstado.fdqryLISTA_ESTADO.Open();
end;

procedure FecharQueryLista;
begin
  DMEstado.fdqryLISTA_ESTADO.Close;
  if (DMEstado.fdtrnsEstado.Active) then
    DMEstado.fdtrnsEstado.Commit;
end;

procedure FiltrarQuery(pFiltro: String = ''; pOrder: String = '');
var
  SqlPadrao: String;
begin
  DMEstado.fdqryLISTA_ESTADO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMEstado.fdqryLISTA_ESTADO);
  DMEstado.fdqryLISTA_ESTADO.SQL.Clear;
  DMEstado.fdqryLISTA_ESTADO.SQL.Add(SqlPadrao);

  if (pFiltro <> EmptyStr) then
    DMEstado.fdqryLISTA_ESTADO.SQL.Add(' where (' + pFiltro + ')');

  if (pOrder <> EmptyStr) then
    DMEstado.fdqryLISTA_ESTADO.SQL.Add(pOrder)
  else
    DMEstado.fdqryLISTA_ESTADO.SQL.Add(' order by tb_estado.est_nome');

  DMEstado.fdqryLISTA_ESTADO.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMEstado.fdtrnsEstado.StartTransaction;
  DMEstado.fdqryTB_ESTADO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMEstado.fdqryTB_ESTADO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMEstado.fdqryTB_ESTADOEST_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ESTADO', False);

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMEstado.fdtrnsEstado;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMEstado.fdqryTB_ESTADO.SQL.Text;
    QryAnterior.ParamByName('est_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

    // 2 - Colocar o dataset em modo de edição
    DMEstado.fdqryTB_ESTADO.Edit;
  end;
  if (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vEstadoID, vEstadoNome: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMEstado.fdqryTB_ESTADOEST_ID.AsInteger;
  if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_ESTADO', vId, False);

  if (Botao = 'CON') then
  begin
    vEstadoID   := DMEstado.fdqryTB_ESTADOEST_ID.AsString;
    vEstadoNome := DMEstado.fdqryTB_ESTADOEST_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMEstado.fdqryTB_ESTADO.State in [dsEdit, dsInsert]) then
        DMEstado.fdqryTB_ESTADO.Post;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMEstado.fdqryTB_ESTADO;
      UClassAuditoria.AuditarQuery('TB_ESTADO', 'ESTADO', vEstadoID, vEstadoNome, Acao, getNow, QryAnterior, QryNovo, DMEstado.fdtrnsEstado, TGlobal.GetInstance.UsuId);
    end;
    if (DMEstado.fdtrnsEstado.Active) then
      DMEstado.fdtrnsEstado.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMEstado.fdqryTB_ESTADO.State in [dsEdit]) then
      DMEstado.fdqryTB_ESTADO.Cancel;
    if (DMEstado.fdtrnsEstado.Active) then
      DMEstado.fdtrnsEstado.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_ESTADO', vId, False);

  end;
  DMEstado.fdqryTB_ESTADO.Close;
  DMEstado.fdqryLISTA_PAIS.Close;
end;

function RetornaDadosEstado(pEstadoId: Integer; pUF: string = ''): TEstado;
var
  Query: TFDQuery;
  Estado: TEstado;
begin
  Estado := TEstado.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEstado.fdtrnsEstado;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select ');
    Query.SQL.Add('  tb_estado.est_id,     ');
    Query.SQL.Add('  tb_estado.est_nome,   ');
    Query.SQL.Add('  tb_estado.est_pais,   ');
    Query.SQL.Add('  tb_estado.est_sigla,  ');
    Query.SQL.Add('  tb_estado.est_regiao, ');
    Query.SQL.Add('  tb_estado.est_tipo_difal, ');
    Query.SQL.Add('  coalesce(tb_estado.est_icms_aliq, 0) as est_icms_aliq, ');
    Query.SQL.Add('  coalesce(tb_estado.est_icms_aliq_cons_final, 0) as est_icms_aliq_cons_final, ');
    Query.SQL.Add('  coalesce(tb_estado.est_imp_aliq, 4) as est_imp_aliq, ');
    Query.SQL.Add('  coalesce(tb_estado.est_fcp_aliq, 0) as est_fcp_aliq, ');
    Query.SQL.Add('  coalesce(tb_estado.est_ibs, 0) as est_ibs, ');
    Query.SQL.Add('  coalesce(tb_estado.est_gov_redutor, 0) as est_gov_redutor, ');
    Query.SQL.Add('  tb_estado.est_cod_or_st,      ');
    Query.SQL.Add('  tb_estado.est_cod_receita_st, ');
    Query.SQL.Add('  tb_estado.est_dia_vencto_st,  ');
    Query.SQL.Add('  tb_estado.est_cod_or_difal,      ');
    Query.SQL.Add('  tb_estado.est_cod_receita_difal, ');
    Query.SQL.Add('  tb_estado.est_dia_vencto_difal,  ');
    Query.SQL.Add('  tb_pais.pai_nome      ');
    Query.SQL.Add('from tb_estado          ');
    Query.SQL.Add('  left outer join tb_pais on (tb_estado.est_pais = tb_pais.pai_id) ');
    Query.SQL.Add('where                  ');
    if (pEstadoId > 0) then
      Query.SQL.Add('  (tb_estado.est_id = :est_id)')
    else
    if (pUF <> '') then
      Query.SQL.Add('  (tb_estado.est_sigla = :est_sigla)');

    if (pEstadoId > 0) then
      Query.ParamByName('est_id').AsInteger := pEstadoId
    else
    if (pUF <> '') then
      Query.ParamByName('est_sigla').AsString := pUF;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Estado.EstId := Query.FieldByName('est_id').AsInteger;
      Estado.EstNome := Query.FieldByName('est_nome').AsString;
      Estado.EstSigla := Query.FieldByName('est_sigla').AsString;
      Estado.EstRegiao := Query.FieldByName('est_regiao').AsString;
      Estado.PaiNome := Query.FieldByName('pai_nome').AsString;
      Estado.EstTipoDifal := Query.FieldByName('est_tipo_difal').AsString;
      Estado.EstICMSAliq := Query.FieldByName('est_icms_aliq').AsCurrency;
      Estado.EstICMSAliqConsFinal := Query.FieldByName('est_icms_aliq_cons_final').AsCurrency;
      Estado.EstFCPAliq := Query.FieldByName('est_fcp_aliq').AsCurrency;
      Estado.EstImpAliq := Query.FieldByName('est_imp_aliq').AsCurrency;
      Estado.EstIBSUF := Query.FieldByName('est_ibs').AsCurrency;
      Estado.EstGovRedutor := Query.FieldByName('est_gov_redutor').AsCurrency;
      Estado.EstCodOrSt := Query.FieldByName('est_cod_or_st').AsString;
      Estado.EstCodReceitaSt := Query.FieldByName('est_cod_receita_st').AsString;
      Estado.EstDiaVenctoSt := Query.FieldByName('est_dia_vencto_st').AsInteger;
      Estado.EstCodOrDifal := Query.FieldByName('est_cod_or_difal').AsString;
      Estado.EstCodReceitaDifal := Query.FieldByName('est_cod_receita_difal').AsString;
      Estado.EstDiaVenctoDifal := Query.FieldByName('est_dia_vencto_difal').AsInteger;
    end
    else
    begin
      Estado.EstId := 0;
      Estado.EstICMSAliq := 0;
      Estado.EstIBSUF := 0;
      Estado.EstGovRedutor := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := Estado;
end;

function AbrirEstado(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Estado');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir Estado');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar Estado');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir Estado');
  try
    FrmManEstado := TFrmManEstado.Create(AOwner, pAcao, pAbertura);
    if (FrmManEstado.ShowModal = mrOk) then
      result := FrmManEstado.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FrmManEstado.Release;
  end;
end;

end.
