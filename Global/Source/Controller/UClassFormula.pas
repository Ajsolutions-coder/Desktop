unit UClassFormula;

interface

uses UClassGlobal, UDMFormula, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria, Classes, Controls, Forms;
Type
  TFormula = Class
  Protected
    FFrmId: Integer;
    FFrmTitulo: string;
    FFrmFormula: string;
    FFrmStatus: string;
    FFrmDescricao: string;
    QryAnterior, QryNovo: TFDQuery;

  Published
    property FrmId : Integer read FFrmId write FFrmId;
    property FrmTitulo : string read FFrmTitulo write FFrmTitulo;
    property FrmFormula : string read FFrmFormula write FFrmFormula;
    property FrmStatus : string read FFrmStatus write FFrmStatus;
    property FrmDescricao : string read FFrmDescricao write FFrmDescricao;

    class procedure FecharQueryPesquisa;
    class procedure AbrirQueryPesquisa();
    class function RetornarDadosFormula(pFormula: Integer): TFormula;
    class procedure AbrirQueryLista();
    class procedure FecharQueryLista();
    class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): integer;

    procedure AbrirQuery(pAbertura: TParametro);
    procedure FecharQuery();
    procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    procedure FinalizarCadastro(Botao, Acao: string);

  End;

implementation

{ TFormula }

uses UManFormula;


class function TFormula.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): integer;
var
  Permissao: TPermissao;
begin
  result := 0;
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Formula');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');
  try

    FrmManFormula := TFrmManFormula.Create(AOwner, pAcao, pAbertura);
    if (FrmManFormula.ShowModal = mrOk) then
      result := FrmManFormula.ParametroAbertura.pInteger01
    else
      result := 0;
  finally
    FreeAndNil(FrmManFormula);
  end;
end;

procedure TFormula.AbrirQuery(pAbertura: TParametro);
begin
  DMFormula.fdqryTB_FORMULA.Close;
  DMFormula.fdqryTB_FORMULA.ParamByName('frm_id').AsInteger := pAbertura.pInteger01;
  DMFormula.fdqryTB_FORMULA.Open();
end;

class procedure TFormula.AbrirQueryLista;
begin
  DMFormula.fdqryLISTA_FORMULA.Open;
end;

class procedure TFormula.AbrirQueryPesquisa();
begin
  DMFormula.fdqryPESQUISA_FORMULA.Open;
end;

procedure TFormula.FecharQuery;
begin
  DMFormula.fdqryTB_FORMULA.Close;
end;

class procedure TFormula.FecharQueryLista;
begin
  DMFormula.fdqryLISTA_FORMULA.Close;
end;

class procedure TFormula.FecharQueryPesquisa;
begin
  DMFormula.fdqryPESQUISA_FORMULA.Close;
end;

procedure TFormula.FinalizarCadastro(Botao, Acao: string);
var
  vIDAuditoria, vDescAuditoria: string; // Variavel para armazenar ID e Nome para Auditoria
  vId: Integer;
begin
  vId := DMFormula.fdqryTB_FORMULAFRM_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vIDAuditoria := DMFormula.fdqryTB_FORMULAFRM_ID.AsString;
    vDescAuditoria := DMFormula.fdqryTB_FORMULAFRM_TITULO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMFormula.fdqryTB_FORMULA.State in [dsEdit, dsInsert]) then
        DMFormula.fdqryTB_FORMULA.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMFormula.fdqryTB_FORMULA.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryNovo := DMFormula.fdqryTB_FORMULA;
      UClassAuditoria.AuditarQuery('TB_FORMULA', 'FORMULA',
                                   vIDAuditoria, vDescAuditoria, Acao, getNow,
                                   QryAnterior, QryNovo,
                                   DMFormula.fdtransFormula,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMFormula.fdtransFormula.Active) then
      DMFormula.fdtransFormula.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMFormula.fdqryTB_FORMULA.State in [dsEdit, dsInsert]) then
      DMFormula.fdqryTB_FORMULA.Cancel;
    if (DMFormula.fdtransFormula.Active) then
      DMFormula.fdtransFormula.Rollback;
    if (Acao = 'I') then
      TGlobal.GetInstance.DeletarID('TB_FORMULA', vId, False);
  end;
  FecharQuery;
end;

procedure TFormula.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMFormula.fdtransFormula.StartTransaction;
  DMFormula.fdqryTB_FORMULA.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMFormula.fdqryTB_FORMULA.Insert;

    // 3 - Buscar o ultimo sequencial
    DMFormula.fdqryTB_FORMULAFRM_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_FORMULA', false);
    pAbertura.pInteger01 := DMFormula.fdqryTB_FORMULAFRM_ID.AsInteger;
    DMFormula.fdqryTB_FORMULAFRM_STATUS.AsString := 'A';
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMFormula.fdqryTB_FORMULA.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMFormula.fdtransFormula;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMFormula.fdqryTB_FORMULA.SQL.Text;
    QryAnterior.ParamByName('frm_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

class function TFormula.RetornarDadosFormula(pFormula: Integer): TFormula;
var
  Query: TFDQuery;
  vFormula: TFormula;
begin
  vFormula := TFormula.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMFormula.fdtransFormula;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_formula.*                                ');
    Query.SQL.Add('from tb_formula                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (tb_formula.frm_id = :frm_id)                     ');
    Query.ParamByName('frm_id').AsInteger      := pFormula;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vFormula.FrmId := Query.FieldByName('frm_id').AsInteger;
      vFormula.FrmTitulo := Query.FieldByName('frm_titulo').AsString;
      vFormula.FrmStatus := Query.FieldByName('frm_status').AsString;
      vFormula.FrmDescricao := Query.FieldByName('frm_descricao').AsString;
      vFormula.FrmFormula := Query.FieldByName('frm_formula').AsString;
    end
    else
    begin
      vFormula.FrmId := 0;
      vFormula.FrmFormula := '';
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vFormula;
end;


end.
