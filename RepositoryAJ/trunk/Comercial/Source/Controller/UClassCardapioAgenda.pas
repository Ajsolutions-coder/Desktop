unit UClassCardapioAgenda;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;

Type
  TCardAgenda = Class
  Protected
    FPCadAgendaId: Integer;
    FPCadAgendaGrupo: Integer;
    FPCadAgendaProduto: Integer;
    FPCadAgendaDom: string;
    FPCadAgendaSeg: string;
    FPCadAgendaTer: string;
    FPCadAgendaQua: string;
    FPCadAgendaQui: string;
    FPCadAgendaSex: string;
    FPCadAgendaSab: string;
    FPCadAgendaFeriado: string;
    FPCadAgendaHrInicial: TDate;
    FPCadAgendaHrFinal: TDate;

  Published
    property PCardAgendaId : Integer read FPCadAgendaId write FPCadAgendaId;
    property PCardAgendaGrupo : Integer read FPCadAgendaGrupo write FPCadAgendaGrupo;
    property PCardAgendaProduto : Integer read FPCadAgendaProduto write FPCadAgendaProduto;
    property PCardAgendaDom : string read FPCadAgendaDom write FPCadAgendaDom;
    property PCardAgendaSeg : string read FPCadAgendaSeg write FPCadAgendaSeg;
    property PCardAgendaTer : string read FPCadAgendaTer write FPCadAgendaTer;
    property PCardAgendaQua : string read FPCadAgendaQua write FPCadAgendaQua;
    property PCardAgendaQui : string read FPCadAgendaQui write FPCadAgendaQui;
    property PCardAgendaSex : string read FPCadAgendaSex write FPCadAgendaSex;
    property PCardAgendaSab : string read FPCadAgendaSab write FPCadAgendaSab;
    property PCardAgendaFeriado : string read FPCadAgendaFeriado write FPCadAgendaFeriado;
    property PCardAgendaHrInicial : TDate read FPCadAgendaHrInicial write FPCadAgendaHrInicial;
    property PCardAgendaHrFinal : TDate read FPCadAgendaHrFinal write FPCadAgendaHrFinal;
  End;

  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure AbrirQueryPesquisa(pGrupo: integer);
  procedure FecharQueryPesquisa;
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure FiltrarQuery(pCampo, pValor: String; TodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQuery(pAbertura: TParametro);
  function RetornaDadosCardapio(pCardapio: Integer): TCardAgenda;

  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UClassEmpresa, UDMEmpresa, UDMCardapioAgenda;


procedure AbrirQueryLista;
begin
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.Close;
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.ParamByName('cdpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.Open();
end;

procedure FecharQueryLista;
begin
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.Close;
  if (DMCardapioAgenda.fdtrnsCardapio.Active) then
    DMCardapioAgenda.fdtrnsCardapio.Commit;
end;

procedure AbrirQueryPesquisa(pGrupo: integer);
begin
  DMCardapioAgenda.fdqryPESQUISA_SUB_GRUPO.Close;
  DMCardapioAgenda.fdqryPESQUISA_SUB_GRUPO.ParamByName('psgr_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCardapioAgenda.fdqryPESQUISA_SUB_GRUPO.ParamByName('psgr_grupo').AsInteger := pGrupo;
  DMCardapioAgenda.fdqryPESQUISA_SUB_GRUPO.Open();
end;

procedure FecharQueryPesquisa;
begin
  DMCardapioAgenda.fdqryPESQUISA_SUB_GRUPO.Close;
  if (DMCardapioAgenda.fdtrnsCardapio.Active) then
    DMCardapioAgenda.fdtrnsCardapio.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; TodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMCardapioAgenda.fdqryLISTA_CARDAPIO);
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.SQL.Clear;
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.SQL.Add(SqlPadrao);
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.SQL.Add(' where ( tb_cardapio_agenda.cdpa_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
  begin
    DMCardapioAgenda.fdqryLISTA_CARDAPIO.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(TodaParte, '%'+pValor, pValor))+ '%')+')');
  end;
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.SQL.Add(' order by tb_prod_grupo.pgru_id desc');
  DMCardapioAgenda.fdqryLISTA_CARDAPIO.Open();
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMCardapioAgenda.fdqryTB_CARDAPIO.Close;
  DMCardapioAgenda.fdqryTB_CARDAPIO.ParamByName('cdpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCardapioAgenda.fdqryTB_CARDAPIO.ParamByName('cdpa_id').AsInteger := pAbertura.pInteger01;
  DMCardapioAgenda.fdqryTB_CARDAPIO.Open;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vCardID: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vCardID := DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_ID.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCardapioAgenda.fdqryTB_CARDAPIO.State in [dsEdit, dsInsert]) then
        DMCardapioAgenda.fdqryTB_CARDAPIO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      // Excluir grupo das Empresas que herdam dessa
      DMCardapioAgenda.fdqryTB_CARDAPIO.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMCardapioAgenda.fdqryTB_CARDAPIO;
      UClassAuditoria.AuditarQuery('TB_CARDAPIO_AGENDA', 'CARDAPIO AGENDA', vCardID, '', Acao, getNow, QryAnterior, QryNovo, DMCardapioAgenda.fdtrnsCardapio, TGlobal.GetInstance.UsuId);
    end;
    if (DMCardapioAgenda.fdtrnsCardapio.Active) then
      DMCardapioAgenda.fdtrnsCardapio.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCardapioAgenda.fdqryTB_CARDAPIO.State in [dsEdit, dsInsert]) then
      DMCardapioAgenda.fdqryTB_CARDAPIO.Cancel;
    if (DMCardapioAgenda.fdtrnsCardapio.Active) then
      DMCardapioAgenda.fdtrnsCardapio.Rollback;
  end;
  DMCardapioAgenda.fdqryTB_CARDAPIO.Close;
  UClassCardapioAgenda.FecharQueryLista;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCardapioAgenda.fdtrnsCardapio.StartTransaction;
  DMCardapioAgenda.fdqryTB_CARDAPIO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCardapioAgenda.fdqryTB_CARDAPIO.Insert;

    // 3 - Buscar o ultimo sequencial
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_CARDAPIO_AGENDA');
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_SEGUNDA.AsString := 'N';
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_TERCA.AsString := 'N';
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_QUARTA.AsString := 'N';
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_QUINTA.AsString := 'N';
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_SEXTA.AsString := 'N';
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_SABADO.AsString := 'N';
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_DOMINGO.AsString := 'N';
    DMCardapioAgenda.fdqryTB_CARDAPIOCDPA_FERIADO.AsString := 'N';

    // 4 - Preecher os campos chave

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCardapioAgenda.fdqryTB_CARDAPIO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCardapioAgenda.fdtrnsCardapio;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCardapioAgenda.fdqryTB_CARDAPIO.SQL.Text;
    QryAnterior.ParamByName('cdpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('cdpa_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

function RetornaDadosCardapio(pCardapio: Integer): TCardAgenda;
var
  Query: TFDQuery;
  vCardapio: TCardAgenda;
begin
  vCardapio := TCardAgenda.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCardapioAgenda.fdtrnsCardapio;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_id,                          ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_hora_inicial,                ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_hora_final,                  ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_segunda,                     ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_terca,                       ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_quarta,                      ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_quinta,                      ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_sexta,                       ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_sabado,                      ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_domingo,                     ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_feriado,                     ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_grupo,                       ');
    Query.SQL.Add('     tb_cardapio_agenda.cdpa_produto                      ');
    Query.SQL.Add('from tb_cardapio_agenda                                   ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_cardapio_agenda.cdpa_empresa  = :cdp_empresa)   ');
    Query.SQL.Add('   and (tb_cardapio_agenda.cdpa_id = :cdpa_id)            ');
    Query.ParamByName('cdpa_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cdpa_id').AsInteger      := pCardapio;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vCardapio.PCardAgendaId := Query.FieldByName('cdpa_id').AsInteger;
      vCardapio.PCardAgendaId := Query.FieldByName('cdpa_grupo').AsInteger;
      vCardapio.PCardAgendaId := Query.FieldByName('cdpa_produto').AsInteger;
      vCardapio.PCardAgendaDom := Query.FieldByName('psgr_descricao').AsString;
    end
    else
      vCardapio.PCardAgendaId := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vCardapio;
end;

end.
