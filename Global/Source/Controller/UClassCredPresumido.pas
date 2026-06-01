unit UClassCredPresumido;

interface

uses UClassGlobal, UDMCredPresumido, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria, Classes, Controls, Forms;

Type
  TCredPresumido = Class
  Protected
    FCrpCodigo: Integer;
    FCrpStatus: String;
    FCrpDescricao: string;

  Published
    property CrpCodigo : Integer              read FCrpCodigo write FCrpCodigo;
    property CrpStatus : string              read FCrpStatus write FCrpStatus;
    property CrpDescricao: string            read FCrpDescricao write FCrpDescricao;
  End;

  TCredPresController = Class
  private
    QryAnterior, QryNovo: TFDQuery;
  Published
    class procedure FecharQueryPesquisa;
    class procedure AbrirQueryPesquisa();
    class function RetornarDadosCredPresumido(pCodigo: Integer): TCredPresumido;
    class procedure AbrirQueryLista();
    class procedure FecharQueryLista();
    class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): Integer;
    class function AbrirTelaPesquisa(Owner: TComponent): Integer;

    procedure AbrirQuery(pAbertura: TParametro);
    procedure FecharQuery();
    procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    procedure FinalizarCadastro(Botao, Acao: string);

    destructor Destroy; override;

  End;


implementation

{ TFormula }

uses UManFormula, UntPesquisar, UManCST, UManCredPresumido;


class function TCredPresController.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): Integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Cred_Presumido');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');
  try

    FrmManCredPresumido := TFrmManCredPresumido.Create(AOwner, pAcao, pAbertura);
    if (FrmManCredPresumido.ShowModal = mrOk) then
      result := FrmManCredPresumido.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManCredPresumido);
  end;
end;

procedure TCredPresController.AbrirQuery(pAbertura: TParametro);
begin
  DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Close;
  DMCredPresumido.fdqryTB_CRED_PRESUMIDO.ParamByName('crp_codigo').AsInteger := pAbertura.pInteger01;
  DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Open();
end;

class procedure TCredPresController.AbrirQueryLista;
begin
  DMCredPresumido.fdqryLISTA_CRED_PRESUMIDO.Open;
end;

class procedure TCredPresController.AbrirQueryPesquisa();
begin
  DMCredPresumido.fdqryPESQUISAR_CRED_PRESUMIDO.Open;
end;

class function TCredPresController.AbrirTelaPesquisa(Owner: TComponent): Integer;
begin
  Result := 0;
  FrmPesquisar := TFrmPesquisar.Create(Owner, DMCredPresumido.fdqryPESQUISAR_CRED_PRESUMIDO, 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Crédito Presumido';
  try
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      Result := DMCredPresumido.fdqryPESQUISAR_CRED_PRESUMIDOCRP_CODIGO.AsInteger;
    end;
  finally
    FreeAndNil(FrmPesquisar);
  end;
end;

destructor TCredPresController.Destroy;
begin
  if (Assigned(QryAnterior)) then
    FreeAndNil(QryAnterior);
  inherited;
end;

procedure TCredPresController.FecharQuery;
begin
  DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Close;
end;

class procedure TCredPresController.FecharQueryLista;
begin
  DMCredPresumido.fdqryLISTA_CRED_PRESUMIDO.Close;
end;

class procedure TCredPresController.FecharQueryPesquisa;
begin
  DMCredPresumido.fdqryPESQUISAR_CRED_PRESUMIDO.Close;
end;

procedure TCredPresController.FinalizarCadastro(Botao, Acao: string);
var
  vIDAuditoria, vDescAuditoria: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vIDAuditoria := DMCredPresumido.fdqryTB_CRED_PRESUMIDOCRP_CODIGO.AsString;
    vDescAuditoria := DMCredPresumido.fdqryTB_CRED_PRESUMIDOCRP_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMCredPresumido.fdqryTB_CRED_PRESUMIDO.State in [dsEdit, dsInsert]) then
        DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryNovo := DMCredPresumido.fdqryTB_CRED_PRESUMIDO;
      UClassAuditoria.AuditarQuery('TB_CRED_PRESUMIDO', 'CREDITO PRESUMIDO',
                                   vIDAuditoria, vDescAuditoria, Acao, getNow,
                                   QryAnterior, QryNovo,
                                   DMCredPresumido.fdtrnsCredPresumido,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMCredPresumido.fdtrnsCredPresumido.Active) then
      DMCredPresumido.fdtrnsCredPresumido.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMCredPresumido.fdqryTB_CRED_PRESUMIDO.State in [dsEdit, dsInsert]) then
      DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Cancel;
    if (DMCredPresumido.fdtrnsCredPresumido.Active) then
      DMCredPresumido.fdtrnsCredPresumido.Rollback;
  end;
  FecharQuery;
end;

procedure TCredPresController.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMCredPresumido.fdtrnsCredPresumido.StartTransaction;
  DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Insert;
    DMCredPresumido.fdqryTB_CRED_PRESUMIDOCRP_DT_INSC.AsDateTime := getNow();
    DMCredPresumido.fdqryTB_CRED_PRESUMIDOCRP_STATUS.AsString := 'A';

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMCredPresumido.fdqryTB_CRED_PRESUMIDO.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMCredPresumido.fdtrnsCredPresumido;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMCredPresumido.fdqryTB_CRED_PRESUMIDO.SQL.Text;
    QryAnterior.ParamByName('crp_codigo').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

class function TCredPresController.RetornarDadosCredPresumido(pCodigo: Integer): TCredPresumido;
var
  Query: TFDQuery;
  vFormula: TCredPresumido;
begin
  vFormula := TCredPresumido.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCredPresumido.fdtrnsCredPresumido;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_cred_presumido.*                                ');
    Query.SQL.Add('from tb_cred_presumido                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (tb_cred_presumido.crp_codigo = :crp_codigo)                     ');
    Query.ParamByName('crp_codigo').AsInteger := pCodigo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vFormula.CrpCodigo := Query.FieldByName('crp_codigo').AsInteger;
      vFormula.CrpStatus := Query.FieldByName('crp_status').AsString;
      vFormula.CrpDescricao := Query.FieldByName('crp_descricao').AsString;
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
      vFormula.CrpCodigo := 0;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vFormula;
end;


end.
