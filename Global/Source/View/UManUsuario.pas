unit UManUsuario;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, cxDBEdit, cxTextEdit,
  Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, UClassUsuario, UClassGlobal,

  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid,
  cxDBLookupComboBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxCheckBox, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxImageComboBox, dxGDIPlusClasses, Vcl.Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  dxSkinWXI, dxUIAClasses, cxPC;

type
  TFrmManUsuario = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtUSU_NOME: TcxDBTextEdit;
    Label3: TLabel;
    dbedtUSU_LOGIN: TcxDBTextEdit;
    Label4: TLabel;
    dbedtUSU_SENHA: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    tsPermissoes: TcxTabSheet;
    pnlControlePermissoes: TPanel;
    btnIncluir: TBitBtn;
    btnAlterar: TBitBtn;
    btnExcluir: TBitBtn;
    Label5: TLabel;
    dbcbbUSU_PERFIL: TcxDBLookupComboBox;
    tsAcessos: TcxTabSheet;
    pnlPermissoes: TPanel;
    cxgrdPermissoes: TcxGrid;
    GridAcessoDBTableView: TcxGridDBTableView;
    GridAcessoDBTableViewEMP_FANTASIA: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_FORMULARIO: TcxGridDBColumn;
    GridAcessoDBTableViewFORM_DESCRICAO: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_INCLUIR: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_ALTERAR: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_EXCLUIR: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_CANCELAR: TcxGridDBColumn;
    cxgrdbtblvwAcessoDBTableView1: TcxGridDBTableView;
    cxgrdbclmnAcessoDBTableView1FLkpEmpresa: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1ACESSO_FORM: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1FLkpForm: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1ACESSO_INCLUIR: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1ACESSO_EXCLUIR: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1ACESSO_ALTERAR: TcxGridDBColumn;
    cxgrdbtblvwAcessoDBTableView2: TcxGridDBTableView;
    cxgrdbclmnAcessoDBTableView2FLkpEmpresa: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2ACESSO_FORM: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2FLkpForm: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2ACESSO_INCLUIR: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2ACESSO_EXCLUIR: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2ACESSO_ALTERAR: TcxGridDBColumn;
    GridAcessoLevel: TcxGridLevel;
    pnlLogins: TPanel;
    cxgrdLogins: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1USUL_ID: TcxGridDBColumn;
    cxGridDBTableView1USUL_DT_LOGIN: TcxGridDBColumn;
    cxGridDBTableView1USUL_DT_SAIDA: TcxGridDBColumn;
    cxGridDBTableView1USUL_NOME_PC: TcxGridDBColumn;
    cxGridDBTableView1USUL_SERIE_HD: TcxGridDBColumn;
    cxGridDBTableView1USUL_IP: TcxGridDBColumn;
    cxGridDBTableView1USUL_STATUS: TcxGridDBColumn;
    cxGridDBTableView1EMP_RAZAO_SOCIAL: TcxGridDBColumn;
    pnlLegenda: TPanel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pmCancelar: TPopupMenu;
    Cancelar1: TMenuItem;
    Sair1: TMenuItem;
    chckUSU_PRIVILEGIO_ADMINISTRADOR: TcxDBCheckBox;
    chckUSU_SIMULAR_TABLET: TcxDBCheckBox;
    lblAssociar: TLabel;
    dbedtUSU_VENDEDOR: TJvDBComboEdit;
    edtVendedor: TcxTextEdit;
    lbl21: TLabel;
    dbedtUSU_SETOR_MOV: TJvDBComboEdit;
    Label6: TLabel;
    edtNomeSetor: TcxTextEdit;
    Label137: TLabel;
    dbcbbUSU_STATUS: TJvDBComboBox;
    actntlbracttb1: TActionToolBar;
    actnmngrLegenda: TActionManager;
    actAtivo: TAction;
    actInativo: TAction;
    actFinalizado: TAction;
    grpConfEmail: TGroupBox;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbedtUSU_EMAIL_HOST: TcxDBTextEdit;
    dbedtUSU_EMAIL_PORTA: TcxDBTextEdit;
    dbedtUSU_EMAIL_LOGIN: TcxDBTextEdit;
    dbedtUSU_EMAIL_SENHA: TcxDBTextEdit;
    dbedtUSU_EMAIL_REPLAY: TcxDBTextEdit;
    grpOpcoesEnvio: TGroupBox;
    pnlTopoEmail: TPanel;
    dbchkUSU_EMAIL_SSL: TcxDBCheckBox;
    dbchkUSU_EMAIL_TSL: TcxDBCheckBox;
    Panel3: TPanel;
    dbchkUSU_EMAIL_THREAD: TcxDBCheckBox;
    dbchkUSU_EMAIL_CONFIRMA: TcxDBCheckBox;
    dbedtUSU_EMAIL_NOME: TcxDBTextEdit;
    dbedtUSU_EMAIL_REPLAY_NOME: TcxDBTextEdit;
    pnl1: TPanel;
    grpCensuraPedidoVenda: TGroupBox;
    chckUSU_PEDIDO_FORMA_PGTO: TcxDBCheckBox;
    chckUSU_PEDIDO_ALTERAR_VEND: TcxDBCheckBox;
    chckUSU_PEDIDO_VALOR_UNITARIO: TcxDBCheckBox;
    chckUSU_PEDIDO_QUANTIDADE: TcxDBCheckBox;
    chckUSU_PEDIDO_COMISSAO: TcxDBCheckBox;
    grpOpcoes: TGroupBox;
    chckUSU_FINALIZAR_ORCAMENTO: TcxDBCheckBox;
    chckUSU_VER_CUSTO: TcxDBCheckBox;
    chckUSU_FILTRAR_FINANCEIRO: TcxDBCheckBox;
    chckUSU_FILTRAR_ORCAMENTO: TcxDBCheckBox;
    chckUSU_FILTRAR_ORCAMENTO1: TcxDBCheckBox;
    chckUSU_VER_CUSTO_PRE_VENDA: TcxDBCheckBox;
    pnl2: TPanel;
    grp2: TGroupBox;
    chckUSU_PROD_ACABADO: TcxDBCheckBox;
    chckUSU_MAT_PRIMA: TcxDBCheckBox;
    chckUSU_EMBALAGEM: TcxDBCheckBox;
    chckUSU_USO_CONSUMO: TcxDBCheckBox;
    chckUSU_BALANCA: TcxDBCheckBox;
    chckUSU_SERVICO: TcxDBCheckBox;
    grpCensuraCliente: TGroupBox;
    chckUSU_CLIENTE_STATUS: TcxDBCheckBox;
    chckUSU_CLIENTE_F6: TcxDBCheckBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Cancelar1Click(Sender: TObject);
    procedure chckUSU_SIMULAR_TABLETPropertiesChange(Sender: TObject);
    procedure dbedtUSU_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtUSU_VENDEDORExit(Sender: TObject);
    procedure dbedtUSU_VENDEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtUSU_SETOR_MOVButtonClick(Sender: TObject);
    procedure dbedtUSU_SETOR_MOVExit(Sender: TObject);
    procedure actFinalizadoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirFormularioPermissoes();
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosVendedor();
    procedure CarregarDadosSetorMov;
  public
    { Public declarations }
  end;

var
  FrmManUsuario: TFrmManUsuario;
  vAcaoPermissao: String;

implementation

{$R *.dfm}

uses UDMUsuario, UManUsuPermissoes, UDMBase, UntPesquisar, UClassVendedor, UDMVendedor, UDMSetorMov, UManSetorMov, UClassSetorMov;

procedure TFrmManUsuario.AbrirFormularioPermissoes;
begin
  try
    if (DMUsuario.fdqryLISTA_USU_PERMISSOES.RecordCount = 0) and (vAcaoPermissao <> 'I') then
      exit;
    ParametroAbertura.pInteger01 := DMUsuario.fdqryTB_USUARIOUSU_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMUsuario.fdqryLISTA_USU_PERMISSOESUPER_EMPRESA.AsInteger;
    FrmManUsuPermissoes := TFrmManUsuPermissoes.Create(Self, vAcaoPermissao, ParametroAbertura);
    FrmManUsuPermissoes.ShowModal;
  finally
    FrmManUsuPermissoes.Release;
  end;
  DMUsuario.fdqryLISTA_USU_PERMISSOES.Refresh;
  cxgrdPermissoes.SetFocus;
end;

procedure TFrmManUsuario.actAtivoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManUsuario.actFinalizadoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManUsuario.actInativoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManUsuario.AjustarControlesTela(pSituacao: String);
var
 vNomeExe: string;
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnIncluir.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterar.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMUsuario.fdqryLISTA_USU_PERMISSOES.RecordCount > 0);
  btnExcluir.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMUsuario.fdqryLISTA_USU_PERMISSOES.RecordCount > 0);

  //chckUSU_PRIVILEGIO_ADMINISTRADOR.Visible := TGlobal.GetInstance.UsuId = 0;

  //Habilita a parte de simular o tablet no sistema
  if (ExtractFileName(Application.ExeName) = 'ParmaIndustrial.exe') or
     (ExtractFileName(Application.ExeName) = 'MinasRio.exe')
  then
  begin
    chckUSU_SIMULAR_TABLET.Visible := TGlobal.GetInstance.UsuId = 0;

    chckUSU_SIMULAR_TABLETPropertiesChange(Self);
    CarregarDadosVendedor;
  end;

  CarregarDadosSetorMov;

  if (pSituacao = 'SHOW')then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtUSU_NOME.SetFocus;

    tsPermissoes.TabVisible := (Acao <> 'I');
  end
  else
  if (pSituacao = 'PERMISSOES')then
  begin
    btnCancelar.Visible := False;
  end;
end;

procedure TFrmManUsuario.btnAlterarClick(Sender: TObject);
begin
  inherited;
  vAcaoPermissao := 'A';
  AbrirFormularioPermissoes;
  AjustarControlesTela('PERMISSOES');
end;

procedure TFrmManUsuario.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Usuário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassUsuario.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuario.fdqryTB_USUARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuario.btnConfirmarClick(Sender: TObject);
var
  vHintNFe: THintWindow;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Usuário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassUsuario.FinalizarCadastro('CON', Acao);

    // CARREGAR PARÂMETROS DO SISTEMA
    vHintNFe := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO PARAMETROS DO SISTEMA...', 1000);
    try
      TGlobal.GetInstance.CarregarParametrosSistema(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.UsuId);
      //FrmPrincipal.CarregarParametrosSistema();
    finally
      FreeAndNil(vHintNFe);
    end;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuario.fdqryTB_USUARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuario.btnExcluirClick(Sender: TObject);
begin
  inherited;
  vAcaoPermissao := 'E';
  AbrirFormularioPermissoes;
  AjustarControlesTela('PERMISSOES');
end;

procedure TFrmManUsuario.btnIncluirClick(Sender: TObject);
begin
  inherited;
  vAcaoPermissao := 'I';
  AbrirFormularioPermissoes;
  AjustarControlesTela('PERMISSOES');
end;

procedure TFrmManUsuario.Cancelar1Click(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja Cancelar o Login?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      UClassUsuario.CancelarUsuarioLogin(DMUsuario.fdqryLISTA_USU_LOGINUSUL_EMPRESA.AsInteger, DMUsuario.fdqryLISTA_USU_LOGINUSUL_ID.AsInteger);
      DMUsuario.fdqryLISTA_USU_LOGIN.Refresh;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuario.fdqryTB_USUARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuario.CarregarDadosSetorMov;
var
  vSetorMov: TSetorMov;
begin
  if (dbedtUSU_SETOR_MOV.Text = EmptyStr) then
  begin
    edtNomeSetor.Clear;
    Exit;
  end;
  vSetorMov := UClassSetorMov.RetornarDadosSetorMov(DMUsuario.fdqryTB_USUARIOUSU_SETOR_MOV.AsInteger);
  try
    edtNomeSetor.Text := vSetorMov.SetorDescricao;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vSetorMov.SetorId = 0) then
      begin
        DMUsuario.fdqryTB_USUARIOUSU_SETOR_MOV.Clear;
        dbedtUSU_SETOR_MOV.SetFocus;
        raise Exception.Create('Setor Movimentação informado não Existe');
      end;
      if (vSetorMov.SetorStatus = 'I') then
      begin
        DMUsuario.fdqryTB_USUARIOUSU_SETOR_MOV.Clear;
        edtNomeSetor.Clear;
        dbedtUSU_SETOR_MOV.SetFocus;
        raise Exception.Create('Setor Movimentação INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vSetorMov);
  end;
end;

procedure TFrmManUsuario.CarregarDadosVendedor;
var
  vVendedor : TVendedor;
begin
  edtVendedor.Clear;
  if (dbedtUSU_VENDEDOR.Text = EmptyStr) then
    Exit;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMUsuario.fdqryTB_USUARIOUSU_VENDEDOR.AsInteger);

  if (vVendedor.VdrApelido <> EmptyStr) then
    edtVendedor.Text := vVendedor.VdrApelido
  else
    edtVendedor.Text := vVendedor.VdrRSocialNome;

  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    if (vVendedor.VdrId = 0) then
    begin
      DMUsuario.fdqryTB_USUARIOUSU_VENDEDOR.Clear;
      edtVendedor.Clear;
      dbedtUSU_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor informada não Existe');
    end;
    if (vVendedor.VdrStatus = 'I') then
    begin
      DMUsuario.fdqryTB_USUARIOUSU_VENDEDOR.Clear;
      edtVendedor.Clear;
      dbedtUSU_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor INATIVO não pode ser informado');
    end;
  end;
end;

procedure TFrmManUsuario.chckUSU_SIMULAR_TABLETPropertiesChange(Sender: TObject);
begin
  inherited;
  if (TGlobal.GetInstance.UsuId = 0) then
  begin
    if (chckUSU_SIMULAR_TABLET.Checked = True) then
    begin
      lblAssociar.Visible := True;
      dbedtUSU_VENDEDOR.Visible := True;
      edtVendedor.Visible := True;
    end
    else
    begin
      lblAssociar.Visible := False;
      dbedtUSU_VENDEDOR.Visible := False;
      edtVendedor.Visible := False;
      dbedtUSU_VENDEDOR.Clear;
      CarregarDadosVendedor;
    end;
  end
  else
  begin
    lblAssociar.Visible := False;
    dbedtUSU_VENDEDOR.Visible := False;
    edtVendedor.Visible := False;
  end;
end;

procedure TFrmManUsuario.dbedtUSU_SETOR_MOVButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassSetorMov.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Setor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMUsuario.fdqryTB_USUARIOUSU_SETOR_MOV.AsInteger := UClassSetorMov.RetornaQueryPesquisa.FieldByName('TIPM_ID').AsInteger;
        CarregarDadosSetorMov;
      end;
    finally
      FrmPesquisar.Release;
      UClassSetorMov.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuario.fdqryTB_USUARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuario.dbedtUSU_SETOR_MOVExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSetorMov;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuario.dbedtUSU_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMUsuario.fdqryTB_USUARIOUSU_VENDEDOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      dbedtUSU_VENDEDOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuario.dbedtUSU_VENDEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuario.dbedtUSU_VENDEDORKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtUSU_VENDEDOR.text = EmptyStr) then
    dbedtUSU_VENDEDORButtonClick(self);
end;

procedure TFrmManUsuario.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsPermissoes') then
  begin
    if (key = VK_F2) and (btnIncluir.Enabled) then
      btnIncluir.Click
    else
    if (key = VK_F3) and (btnAlterar.Enabled) then
      btnAlterar.Click
    else
    if (key = VK_F10) and (btnExcluir.Enabled) then
      btnExcluir.Click;
  end;
end;

procedure TFrmManUsuario.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassUsuario.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuario.fdqryTB_USUARIO), mtWarning, [mbOK], 0);
      podeFechar := True;
      Self.Close;
    end;
  end;
end;

function TFrmManUsuario.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtUSU_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtUSU_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LOGIN', dbedtUSU_LOGIN.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtUSU_LOGIN.SetFocus;
    Result := False;
    Exit;
  end;
  if (UClassUsuario.VerificarExistenciaUsuario(DMUsuario.fdqryTB_USUARIOUSU_ID.AsInteger, DMUsuario.fdqryTB_USUARIOUSU_LOGIN.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := 'Login já cadastrado para outro usuário. Verifique!';
    dbedtUSU_LOGIN.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SENHA', dbedtUSU_SENHA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtUSU_SENHA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
