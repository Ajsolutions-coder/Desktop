unit UClassIndOperacao;

interface

uses UClassGlobal, UDMIndOperacao, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria, Classes, Controls, Forms;

Type
  TIndOperacao = Class
  Protected
    FIndCodigo: string;
    FIndStatus: String;
    FIndNome: string;

  Published
    property IndCodigo : string              read FIndCodigo write FIndCodigo;
    property IndStatus : string              read FIndStatus write FIndStatus;
    property IndNome : string              read FIndNome write FIndNome;
  End;

  TIndOperacaoController = Class
  private
    QryAnterior, QryNovo: TFDQuery;
  Published
    class procedure FecharQueryPesquisa;
    class procedure AbrirQueryPesquisa();
    class function RetornarDadosIndOperacao(pCodigo: String): TIndOperacao;
    class procedure AbrirQueryLista();
    class procedure FecharQueryLista();
    class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): String;
    class function AbrirTelaPesquisa(Owner: TComponent): String;

    procedure AbrirQuery(pAbertura: TParametro);
    procedure FecharQuery();
    procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    procedure FinalizarCadastro(Botao, Acao: string);

    destructor Destroy; override;

  End;


implementation

{ TFormula }

uses UManFormula, UntPesquisar, UManCST, UManIndOperacao;


class function TIndOperacaoController.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): String;
var
  Permissao: TPermissao;
begin
  result := '';
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Ind_Operacao');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');
  try

    FrmManIndOperacao := TFrmManIndOperacao.Create(AOwner, pAcao, pAbertura);
    if (FrmManIndOperacao.ShowModal = mrOk) then
      result := FrmManIndOperacao.ParametroAbertura.pString01
    else
      result := '';
  finally
    FreeAndNil(FrmManIndOperacao);
  end;
end;

procedure TIndOperacaoController.AbrirQuery(pAbertura: TParametro);
begin
  DMIndOperacao.fdqryTB_IND_OPERACAO.Close;
  DMIndOperacao.fdqryTB_IND_OPERACAO.ParamByName('ind_codigo').AsString := pAbertura.pString01;
  DMIndOperacao.fdqryTB_IND_OPERACAO.Open();
end;

class procedure TIndOperacaoController.AbrirQueryLista;
begin
  DMIndOperacao.fdqryLISTA_IND_OPERACAO.Open;
end;

class procedure TIndOperacaoController.AbrirQueryPesquisa();
begin
//  DMCST.fdqryPESQUISA_CST.Open;
end;

class function TIndOperacaoController.AbrirTelaPesquisa(Owner: TComponent): String;
begin
  Result := '';
  FrmPesquisar := TFrmPesquisar.Create(Owner, DMIndOperacao.fdqryPESQUISAR_IND_OPERACAO, 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Indicador ';
  try
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      Result := DMIndOperacao.fdqryPESQUISAR_IND_OPERACAOIND_CODIGO.AsString;
    end;
  finally
    FreeAndNil(FrmPesquisar);
  end;
end;

destructor TIndOperacaoController.Destroy;
begin
  if (Assigned(QryAnterior)) then
    FreeAndNil(QryAnterior);
  inherited;
end;

procedure TIndOperacaoController.FecharQuery;
begin
  DMIndOperacao.fdqryTB_IND_OPERACAO.Close;
end;

class procedure TIndOperacaoController.FecharQueryLista;
begin
  DMIndOperacao.fdqryLISTA_IND_OPERACAO.Close;
end;

class procedure TIndOperacaoController.FecharQueryPesquisa;
begin
  DMIndOperacao.fdqryPESQUISAR_IND_OPERACAO.Close;
end;

procedure TIndOperacaoController.FinalizarCadastro(Botao, Acao: string);
var
  vIDAuditoria, vDescAuditoria: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vIDAuditoria := DMIndOperacao.fdqryTB_IND_OPERACAOIND_CODIGO.AsString;
    vDescAuditoria := DMIndOperacao.fdqryTB_IND_OPERACAOIND_NOME.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMIndOperacao.fdqryTB_IND_OPERACAO.State in [dsEdit, dsInsert]) then
        DMIndOperacao.fdqryTB_IND_OPERACAO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMIndOperacao.fdqryTB_IND_OPERACAO.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryNovo := DMIndOperacao.fdqryTB_IND_OPERACAO;
      UClassAuditoria.AuditarQuery('TB_IND_OPERACAO', 'INDICADOR OPERACAO',
                                   vIDAuditoria, vDescAuditoria, Acao, getNow,
                                   QryAnterior, QryNovo,
                                   DMIndOperacao.fdtrnsIndOperacao,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMIndOperacao.fdtrnsIndOperacao.Active) then
      DMIndOperacao.fdtrnsIndOperacao.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMIndOperacao.fdqryTB_IND_OPERACAO.State in [dsEdit, dsInsert]) then
      DMIndOperacao.fdqryTB_IND_OPERACAO.Cancel;
    if (DMIndOperacao.fdtrnsIndOperacao.Active) then
      DMIndOperacao.fdtrnsIndOperacao.Rollback;
  end;
  FecharQuery;
end;

procedure TIndOperacaoController.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMIndOperacao.fdtrnsIndOperacao.StartTransaction;
  DMIndOperacao.fdqryTB_IND_OPERACAO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMIndOperacao.fdqryTB_IND_OPERACAO.Insert;
    DMIndOperacao.fdqryTB_IND_OPERACAOIND_DT_PUBLICACAO.AsDateTime := getNow();
    DMIndOperacao.fdqryTB_IND_OPERACAOIND_DT_INICIO.AsDateTime := getNow();
    DMIndOperacao.fdqryTB_IND_OPERACAOIND_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMIndOperacao.fdqryTB_IND_OPERACAO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMIndOperacao.fdtrnsIndOperacao;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMIndOperacao.fdqryTB_IND_OPERACAO.SQL.Text;
    QryAnterior.ParamByName('ind_codigo').AsString := pAbertura.pString01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

class function TIndOperacaoController.RetornarDadosIndOperacao(pCodigo: String): TIndOperacao;
var
  Query: TFDQuery;
  vFormula: TIndOperacao;
begin
  vFormula := TIndOperacao.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMIndOperacao.fdtrnsIndOperacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                        ');
    Query.SQL.Add('    tb_ind_operacao.*                          ');
    Query.SQL.Add('from tb_ind_operacao                           ');
    Query.SQL.Add('where                                          ');
    Query.SQL.Add('   (tb_ind_operacao.ind_codigo = :ind_codigo)  ');
    Query.ParamByName('ind_codigo').AsString := pCodigo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vFormula.IndCodigo := Query.FieldByName('ind_codigo').AsString;
      vFormula.IndStatus := Query.FieldByName('ind_status').AsString;
      vFormula.IndNome   := Query.FieldByName('ind_nome').AsString;
//      vFormula.CstStatus := Query.FieldByName('cst_status').AsString;
//      vFormula.CstExigeTributacao := Query.FieldByName('cst_exige_tributacao').AsString;
//      vFormula.CstReducaoBC := Query.FieldByName('cst_reducao_bc').AsString;
//      vFormula.CstReducaoAliquota := Query.FieldByName('cst_reducao_aliquota').AsString;
//      vFormula.CstTransferenciaCredito := Query.FieldByName('cst_transferencia_credito').AsString;
//      vFormula.CstDiferimento := Query.FieldByName('cst_diferimento').AsString;
//      vFormula.CstMonofasica := Query.FieldByName('cst_monofasica').AsString;
    end
    else
    begin
      vFormula.IndCodigo := '';
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vFormula;
end;


end.
