unit UClassClassTrib;

interface

uses UClassGlobal, UDMClassTrib, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria, Classes, Controls, Forms, UClassCST;
Type
  TClassTrib = Class
  Protected
    FCtrbCodigo: String;
    FCtrbDescricao: string;
    FCtrbPercReducaoIBS     : Currency;
    FCtrbPercReducaoCBS     : Currency;
    FCtrbReducaoBC          : string;
    FCtrbTributacaoRegular  : string;
    FCtrbCreditoPresumido   : string;
    FCtrbCST                : string;
    FCST: TCST;
  Published
    property CtrbCodigo            : string read FCtrbCodigo              write FCtrbCodigo;
    property CtrbDescricao         : string read FCtrbDescricao           write FCtrbDescricao;
    property CtrbPercReducaoIBS    : Currency read  FCtrbPercReducaoIBS     write  FCtrbPercReducaoIBS    ;
    property CtrbPercReducaoCBS    : Currency read  FCtrbPercReducaoCBS     write  FCtrbPercReducaoCBS    ;
    property CtrbReducaoBC         : string read  FCtrbReducaoBC          write  FCtrbReducaoBC         ;
    property CtrbTributacaoRegular : string read  FCtrbTributacaoRegular  write  FCtrbTributacaoRegular ;
    property CtrbCreditoPresumido  : string read  FCtrbCreditoPresumido   write  FCtrbCreditoPresumido  ;
    property  CtrbCST               : string read  FCtrbCST                write  FCtrbCST               ;
    property CST                   : TCST read  FCST                      write  FCST               ;
    destructor Destroy; override;

  End;
  TClassTribController = Class
  private

    QryAnterior, QryNovo: TFDQuery;

  Published
    class procedure FecharQueryPesquisa;
    class procedure AbrirQueryPesquisa(pCST: String);
    class function RetornarDadosClassTrib(pCodigo: String): TClassTrib;
    class procedure AbrirQueryLista();
    class procedure FecharQueryLista();
    class function AbrirManutencao(AOwner: TComponent; pAcao: String; pAbertura: TParametro): String;
    class function AbrirTelaPesquisa(Owner: TComponent; pCST: String): String;

    procedure AbrirQuery(pAbertura: TParametro);
    procedure FecharQuery();
    procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
    procedure FinalizarCadastro(Botao, Acao: string);
  End;

implementation

uses UntPesquisar, UManClassTrib, UClassClassTribNCM, UPesquisarClassTrib;

class function TClassTribController.AbrirManutencao(AOwner: TComponent; pAcao: String;
  pAbertura: TParametro): String;
var
  Permissao: TPermissao;
begin
  result := '';
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Class_Trib');
  if (pAcao = 'I') and not(Permissao.pIncluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para incluir');
  if (pAcao = 'A') and not(Permissao.pAlterar = 'S')  then
    raise Exception.Create('Usuário não tem permissão para alterar');
  if (pAcao = 'E') and not(Permissao.pExcluir = 'S')  then
    raise Exception.Create('Usuário não tem permissão para excluir');
  try

    FrmManClassTrib := TFrmManClassTrib.Create(AOwner, pAcao, pAbertura);
    if (FrmManClassTrib.ShowModal = mrOk) then
      result := FrmManClassTrib.ParametroAbertura.pString01
    else
      result := '';
  finally
    FreeAndNil(FrmManClassTrib);
  end;
end;

procedure TClassTribController.AbrirQuery(pAbertura: TParametro);
begin
  DMClassTrib.fdqryTB_CLASS_TRIB.Close;
  DMClassTrib.fdqryTB_CLASS_TRIB.ParamByName('ctrb_codigo').AsString := pAbertura.pString01;
  DMClassTrib.fdqryTB_CLASS_TRIB.Open();
end;

class procedure TClassTribController.AbrirQueryLista;
begin
  DMClassTrib.fdqryLISTA_CLASS_TRIB.Open;
end;

class procedure TClassTribController.AbrirQueryPesquisa(pCST: String);
begin
  DMClassTrib.fdqryPESQUISA_CLASS_TRIB.Close;
  DMClassTrib.fdqryPESQUISA_CLASS_TRIB.Open;
  DMClassTrib.fdqryPESQUISA_CLASS_TRIB.Filtered := False;
  if (pCST <> EmptyStr) then
  begin
    DMClassTrib.fdqryPESQUISA_CLASS_TRIB.Filter := 'CTRB_CST = ' + QuotedStr(pCST);
    DMClassTrib.fdqryPESQUISA_CLASS_TRIB.Filtered := True;
  end;
end;

class function TClassTribController.AbrirTelaPesquisa(Owner: TComponent; pCST: String): String;
begin
  Result := '';
  TClassTribController.AbrirQueryPesquisa(pCST);
  FrmPesquisarClassTrib := TFrmPesquisarClassTrib.Create(Owner);
  try
    if (FrmPesquisarClassTrib.ShowModal = mrOk) then
    begin
      Result := DMClassTrib.fdqryPESQUISA_CLASS_TRIBCTRB_CODIGO.AsString;
    end;
  finally
    FreeAndNil(FrmPesquisarClassTrib);
    TClassTribController.FecharQueryPesquisa;
  end;
end;

procedure TClassTribController.FecharQuery;
begin
  DMClassTrib.fdqryTB_CLASS_TRIB.Close;
end;

class procedure TClassTribController.FecharQueryLista;
begin
  DMClassTrib.fdqryLISTA_CLASS_TRIB.Close;
end;

class procedure TClassTribController.FecharQueryPesquisa;
begin
  DMClassTrib.fdqryPESQUISA_CLASS_TRIB.Close;
end;

procedure TClassTribController.FinalizarCadastro(Botao, Acao: string);
var
  vIDAuditoria, vDescAuditoria: string; // Variavel para armazenar ID e Nome para Auditoria
begin
  if (Botao = 'CON') then
  begin
    vIDAuditoria := DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.AsString;
    vDescAuditoria := DMClassTrib.fdqryTB_CLASS_TRIBCTRB_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if (DMClassTrib.fdqryTB_CLASS_TRIB.State in [dsEdit, dsInsert]) then
        DMClassTrib.fdqryTB_CLASS_TRIB.Post;
    end
    else
    if (Acao = 'E') then
    begin
      TClassTribNCMController.ExcluirNCMs(DMClassTrib.fdqryTB_CLASS_TRIBCTRB_CODIGO.AsString);
      DMClassTrib.fdqryTB_CLASS_TRIB.Delete;
    end;
    if (Acao <> 'V') then
    begin
      QryNovo := DMClassTrib.fdqryTB_CLASS_TRIB;
      UClassAuditoria.AuditarQuery('TB_CLASS_TRIB', 'Classificação Tributaria',
                                   vIDAuditoria, vDescAuditoria, Acao, getNow,
                                   QryAnterior, QryNovo,
                                   DMClassTrib.fdtransClassTrib,
                                   TGlobal.GetInstance.UsuId);
    end;
    if (DMClassTrib.fdtransClassTrib.Active) then
      DMClassTrib.fdtransClassTrib.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMClassTrib.fdqryTB_CLASS_TRIB.State in [dsEdit, dsInsert]) then
      DMClassTrib.fdqryTB_CLASS_TRIB.Cancel;
    if (DMClassTrib.fdtransClassTrib.Active) then
      DMClassTrib.fdtransClassTrib.Rollback;
  end;
  FecharQuery;
end;

procedure TClassTribController.IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMClassTrib.fdtransClassTrib.StartTransaction;
  DMClassTrib.fdqryTB_CLASS_TRIB.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMClassTrib.fdqryTB_CLASS_TRIB.Insert;

  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMClassTrib.fdqryTB_CLASS_TRIB.Edit;

    // Copiar Query para Auditar
    QryAnterior := TFDQuery.Create(nil);
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMClassTrib.fdtransClassTrib;
    QryAnterior.Close;
    QryAnterior.SQL.Clear;
    QryAnterior.SQL.Text := DMClassTrib.fdqryTB_CLASS_TRIB.SQL.Text;
    QryAnterior.ParamByName('ctrb_codigo').AsString := pAbertura.pString01;
    QryAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

class function TClassTribController.RetornarDadosClassTrib(pCodigo: String): TClassTrib;
var
  Query: TFDQuery;
  vFormula: TClassTrib;
begin
  vFormula := TClassTrib.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClassTrib.fdtransClassTrib;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                   ');
    Query.SQL.Add('    tb_class_trib.*                                ');
    Query.SQL.Add('from tb_class_trib                                        ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('   (tb_class_trib.ctrb_codigo = :ctrb_codigo)                     ');
    Query.ParamByName('ctrb_codigo').AsString := pCodigo;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vFormula.CtrbCodigo           := Query.FieldByName('CTRB_CODIGO').AsString;
      vFormula.CtrbDescricao        := Query.FieldByName('CTRB_DESCRICAO').AsString;
      vFormula.CtrbPercReducaoIBS   := Query.FieldByName('CTRB_PERC_REDUCAO_IBS').AsCurrency;
      vFormula.CtrbPercReducaoCBS   := Query.FieldByName('CTRB_PERC_REDUCAO_CBS').AsCurrency;
      vFormula.CtrbReducaoBC        := Query.FieldByName('CTRB_REDUCAO_BC').AsString;
      vFormula.CtrbTributacaoRegular:= Query.FieldByName('CTRB_TRIBUTACAO_REGULAR').AsString;
      vFormula.CtrbCreditoPresumido := Query.FieldByName('CTRB_CREDITO_PRESUMIDO').AsString;
      vFormula.CtrbCST              := Query.FieldByName('CTRB_CST').AsString;
      vFormula.CST                  := TCSTController.RetornarDadosCST(vFormula.CtrbCST);
    end
    else
    begin
      vFormula.CtrbCodigo := '';
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vFormula;
end;


{ TClassTrib }

destructor TClassTrib.Destroy;
begin
  if Assigned(CST) then
    FreeAndNil(CST);
  inherited;
end;

end.
