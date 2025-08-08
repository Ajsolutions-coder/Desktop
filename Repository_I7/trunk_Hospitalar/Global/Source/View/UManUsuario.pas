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
  dxSkinscxPCPainter, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxButtons;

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
    tsPermissoes: TTabSheet;
    pnlControlePermissoes: TPanel;
    btnIncluir: TBitBtn;
    btnAlterar: TBitBtn;
    btnExcluir: TBitBtn;
    Label5: TLabel;
    dbcbbUSU_PERFIL: TcxDBLookupComboBox;
    tsAcessos: TTabSheet;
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
    grpLegenda: TGroupBox;
    lbl1: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pmCancelar: TPopupMenu;
    Cancelar1: TMenuItem;
    Sair1: TMenuItem;
    chckUSU_PRIVILEGIO_ADMINISTRADOR: TcxDBCheckBox;
    chckUSU_SIMULAR_TABLET: TcxDBCheckBox;
    lbl21: TLabel;
    lbl3: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Cancelar1Click(Sender: TObject);
    procedure dbedtUSU_VENDEDORExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirFormularioPermissoes();
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosVendedor();
  public
    { Public declarations }
  end;

var
  FrmManUsuario: TFrmManUsuario;
  vAcaoPermissao: String;

implementation

{$R *.dfm}

uses UDMUsuario, UManUsuPermissoes, UDMBase, UntPesquisar, UDMVendedor;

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

procedure TFrmManUsuario.AjustarControlesTela(pSituacao: String);
var
 vNomeExe: string;
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnIncluir.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterar.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMUsuario.fdqryLISTA_USU_PERMISSOES.RecordCount > 0);
  btnExcluir.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMUsuario.fdqryLISTA_USU_PERMISSOES.RecordCount > 0);

  chckUSU_PRIVILEGIO_ADMINISTRADOR.Visible := TGlobal.GetInstance.UsuId = 0;

  //Habilita a parte de simular o tablet no sistema
  if (ExtractFileName(Application.ExeName) = 'ParmaIndustrial.exe') then
  begin
    chckUSU_SIMULAR_TABLET.Visible := TGlobal.GetInstance.UsuId = 0;
    CarregarDadosVendedor;
  end;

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
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Usuário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassUsuario.FinalizarCadastro('CON', Acao);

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

procedure TFrmManUsuario.CarregarDadosVendedor;
begin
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

procedure TFrmManUsuario.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsPermissoes) then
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
