unit UClassCST;

interface

uses UClassGlobal, UDMCST, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria, Classes, Controls, Forms;
Type
  TCST = Class
  Protected
    FCstCodigo: String;
    FCstDescricao: string;
    FCstStatus: string;
    FCstExigeTributacao: string;
    FCstReducaoBC: string;
    FCstReducaoAliquota: string;
    FCstTransferenciaCredito: string;
    FCstDiferimento: string;
    FCstMonofasica: string;

  Published
    property CstCodigo : string              read FCstCodigo write FCstCodigo;
    property CstDescricao: string            read FCstDescricao write FCstDescricao;
    property CstStatus: string               read FCstStatus write FCstStatus;
    property CstExigeTributacao: string      read FCstExigeTributacao write FCstExigeTributacao;
    property CstReducaoBC: string            read FCstReducaoBC write FCstReducaoBC;
    property CstReducaoAliquota: string      read FCstReducaoAliquota write FCstReducaoAliquota;
    property CstTransferenciaCredito: string read FCstTransferenciaCredito write FCstTransferenciaCredito;
    property CstDiferimento: string          read FCstDiferimento write FCstDiferimento;
    property CstMonofasica: string           read FCstMonofasica write FCstMonofasica;

  End;

  TCSTController = Class
  private
    QryAnterior, QryNovo: TFDQuery;
  Published
    class procedure FecharQueryPesquisa;
    class procedure AbrirQueryPesquisa();
    class function RetornarDadosCst(pCodigo: String): TCST;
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

uses UManFormula, UntPesquisar, UManCST;


class function TCSTController.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): String;
var
  Permissao: TPermissao;
begin
  result := '';
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_CST');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');
  try

    FrmManCST := TFrmManCST.Create(AOwner, pAcao, pAbertura);
    if (FrmManCST.ShowModal = mrOk) then
      result := FrmManCST.ParametroAbertura.pString01
    else
      result := '';
  finally
    FreeAndNil(FrmManCST);
  end;
end;

procedure TCSTController.AbrirQuery(pAbertura: TParametro);
begin
  DMCST.fdqryTB_CST.Close;
  DMCST.fdqryTB_CST.ParamByName('cst_codigo').AsString := pAbertura.pString01;
  DMCST.fdqryTB_CST.Open();
end;

class procedure TCSTController.AbrirQueryLista;
begin
  DMCST.fdqryLISTA_CST.Open;
end;

class procedure TCSTController.AbrirQueryPesquisa();
begin
  DMCST.fdqryPESQUISA_CST.Open;
end;

class function TCSTController.AbrirTelaPesquisa(Owner: TComponent): String;
begin
  Result := '';
  FrmPesquisar := TFrmPesquisar.Create(Owner, DMCST.fdqryPESQUISA_CST, 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'CST CBS/IBS';
  try
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      Result := DMCST.fdqryPESQUISA_CSTCST_CODIGO.AsString;
    end;
  finally
    FreeAndNil(FrmPesquisar);
  end;
end;

destructor TCSTController.Destroy;
begin
  if (Assigned(QryAnterior)) then
    FreeAndNil(QryAnterior);
  inherited;
end;

procedure TCSTController.FecharQuery;
begin
  DMCST.fdqryTB_CST.Close;
end;

class procedure TCSTController.FecharQueryLista;
begin
  DMCST.fdqryLISTA_CST.Close;
end;

class procedure TCSTController.FecharQueryPesquisa;
begin
  DMCST.fdqryPESQUISA_CST.Close;
end;

procedure TCSTController.FinalizarCadastro(Botao, Acao: string);
var
  vIDAuditoria, vDescAuditoria: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vIDAuditoria := DMCST.fdqryTB_CSTCST_CODIGO.AsString;
    vDescAuditoria := DMCST.fdqryTB_CSTCST_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCST.fdqryTB_CST.State in [dsEdit, dsInsert]) then
        DMCST.fdqryTB_CST.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMCST.fdqryTB_CST.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryNovo := DMCST.fdqryTB_CST;
      UClassAuditoria.AuditarQuery('TB_CST', 'CST',
                                   vIDAuditoria, vDescAuditoria, Acao, getNow,
                                   QryAnterior, QryNovo,
                                   DMCST.fdtransCST,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMCST.fdtransCST.Active) then
      DMCST.fdtransCST.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCST.fdqryTB_CST.State in [dsEdit, dsInsert]) then
      DMCST.fdqryTB_CST.Cancel;
    if (DMCST.fdtransCST.Active) then
      DMCST.fdtransCST.Rollback;
  end;
  FecharQuery;
end;

procedure TCSTController.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCST.fdtransCST.StartTransaction;
  DMCST.fdqryTB_CST.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCST.fdqryTB_CST.Insert;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCST.fdqryTB_CST.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCST.fdtransCST;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCST.fdqryTB_CST.SQL.Text;
    QryAnterior.ParamByName('cst_codigo').AsString := pAbertura.pString01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

class function TCSTController.RetornarDadosCst(pCodigo: String): TCST;
var
  Query: TFDQuery;
  vFormula: TCST;
begin
  vFormula := TCST.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCST.fdtransCST;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_cst.*                                ');
    Query.SQL.Add('from tb_cst                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (tb_cst.cst_codigo = :cst_codigo)                     ');
    Query.ParamByName('cst_codigo').AsString := pCodigo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vFormula.CstCodigo := Query.FieldByName('cst_codigo').AsString;
      vFormula.CstDescricao := Query.FieldByName('cst_descricao').AsString;
      vFormula.CstStatus := Query.FieldByName('cst_status').AsString;
      vFormula.CstExigeTributacao := Query.FieldByName('cst_exige_tributacao').AsString;
      vFormula.CstReducaoBC := Query.FieldByName('cst_reducao_bc').AsString;
      vFormula.CstReducaoAliquota := Query.FieldByName('cst_reducao_aliquota').AsString;
      vFormula.CstTransferenciaCredito := Query.FieldByName('cst_transferencia_credito').AsString;
      vFormula.CstDiferimento := Query.FieldByName('cst_diferimento').AsString;
      vFormula.CstMonofasica := Query.FieldByName('cst_monofasica').AsString;
    end
    else
    begin
      vFormula.CstCodigo := '';
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vFormula;
end;


end.
