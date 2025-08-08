unit UClassSoftHouse;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes,
     UClassAuditoria, UClassEmpresa, UDMEmpresa;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure AbrirQueryLista();
  procedure FecharQueryLista();
  procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure FinalizarCadastro(Botao, Acao: string);
  procedure AbrirQueryPesquisa(pId: Integer);
  procedure FecharQueryPesquisa;

  var
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UDMSoftHouse;

procedure AbrirQuery(pAbertura: TParametro);
begin
  DMSoftHouse.fdqryTB_SOFTHOUSE.Close;
  DMSoftHouse.fdqryTB_SOFTHOUSE.ParamByName('sft_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSoftHouse.fdqryTB_SOFTHOUSE.ParamByName('sft_id').AsInteger := pAbertura.pInteger01;
  DMSoftHouse.fdqryTB_SOFTHOUSE.Open;
end;

procedure AbrirQueryLista;
begin
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.ParamByName('sft_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.Open();
end;

procedure FecharQueryLista;
begin
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.Close;
  if (DMSoftHouse.fdtrnsSoftHouse.Active) then
    DMSoftHouse.fdtrnsSoftHouse.Commit;
end;

procedure FiltrarQuery(pCampo, pValor: String; pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMSoftHouse.fdqryLISTA_SOFTHOUSE);
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.SQL.Clear;
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.SQL.Add(SqlPadrao);
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.SQL.Add(' where (tb_ecf_soft_house.sft_empresa = '+IntToStr(TGlobal.GetInstance.EmpId)+' )');
  if (pValor <> EmptyStr) then
    DMSoftHouse.fdqryLISTA_SOFTHOUSE.SQL.Add(' and (UPPER('+pCampo+') like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%')+')');
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.SQL.Add(' order by tb_ecf_soft_house.sft_razao_social ');
  DMSoftHouse.fdqryLISTA_SOFTHOUSE.Open();
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMSoftHouse.fdtrnsSoftHouse.StartTransaction;
  DMSoftHouse.fdqryTB_SOFTHOUSE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMSoftHouse.fdqryTB_SOFTHOUSE.Insert;

    // 3 - Buscar o ultimo sequencial e empresa
    DMSoftHouse.fdqryTB_SOFTHOUSESFT_EMPRESA.AsInteger := TGlobal.GetInstance.EmpId;
    DMSoftHouse.fdqryTB_SOFTHOUSESFT_ID.AsInteger := TGlobal.GetInstance.proximoID('TB_ECF_SOFT_HOUSE');

    // 4 - Preecher os campos chave
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMSoftHouse.fdtrnsSoftHouse;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMSoftHouse.fdqryTB_SOFTHOUSE.SQL.Text;
    QryAnterior.ParamByName('sft_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    QryAnterior.ParamByName('sft_id').AsInteger := pAbertura.pInteger01;
    QryAnterior.Open;

     // 2 - Colocar o dataset em modo de edição
    DMSoftHouse.fdqryTB_SOFTHOUSE.Edit;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
var
  vSFTID, vSFTRazao: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vSFTID := DMSoftHouse.fdqryTB_SOFTHOUSESFT_ID.AsString;
    vSFTRazao := DMSoftHouse.fdqryTB_SOFTHOUSESFT_RAZAO_SOCIAL.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMSoftHouse.fdqryTB_SOFTHOUSE.State in [dsEdit, dsInsert]) then
        DMSoftHouse.fdqryTB_SOFTHOUSE.Post;
    end
    else
    if (Acao = 'E') then
    begin
      DMSoftHouse.fdqryTB_SOFTHOUSE.Delete;
    end;
    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      QryNovo := DMSoftHouse.fdqryTB_SOFTHOUSE;
      UClassAuditoria.AuditarQuery('TB_ECF_SOFT_HOUSE', 'SOFT HOSE', vSFTID, vSFTRazao, Acao, Now, QryAnterior, QryNovo, DMSoftHouse.fdtrnsSoftHouse, TGlobal.GetInstance.UsuId);
    end;

    // Comitar
    if (DMSoftHouse.fdtrnsSoftHouse.Active) then
      DMSoftHouse.fdtrnsSoftHouse.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMSoftHouse.fdqryTB_SOFTHOUSE.State in [dsEdit]) then
      DMSoftHouse.fdqryTB_SOFTHOUSE.Cancel;
    if (DMSoftHouse.fdtrnsSoftHouse.Active) then
      DMSoftHouse.fdtrnsSoftHouse.Rollback;
  end;
  // Fehar Query que mostra auditoria do registro
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure AbrirQueryPesquisa(pId: Integer);
begin
  DMSoftHouse.fdqryPESQUISA_SOFT_HOUSE.Close;
  DMSoftHouse.fdqryPESQUISA_SOFT_HOUSE.ParamByName('sft_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMSoftHouse.fdqryPESQUISA_SOFT_HOUSE.ParamByName('sft_id').AsInteger := pId;
  DMSoftHouse.fdqryPESQUISA_SOFT_HOUSE.Open;
end;

procedure FecharQueryPesquisa;
begin
  DMSoftHouse.fdqryPESQUISA_SOFT_HOUSE.Close;
end;

end.
