Unit ULogin;

interface

uses
  System.SysUtils,
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls,
  cxContainer,
  Vcl.StdCtrls,
  cxTextEdit,
  cxDBLookupComboBox, Inifiles, ACBrEnterTab,
  JvGradient, cxGraphics, cxControls,
  Vcl.Menus,
  Vcl.Imaging.jpeg, dxGDIPlusClasses, JvExControls, Vcl.Buttons, cxLookAndFeels, cxLookAndFeelPainters, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, ACBrBase, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, JvGIF,
  cxButtons;// UManLicencaUsuario, , UDMAtivacao;

type
  TFrmLogin = class(TForm)
    ACBrEnterTab1: TACBrEnterTab;
    lblEmpresa: TLabel;
    lblUsuário: TLabel;
    lblSenha: TLabel;
    cbbEmpresa: TcxLookupComboBox;
    edtUsuario: TcxTextEdit;
    edtSenha: TcxTextEdit;
    pnlLogin: TPanel;
    lblVersao: TLabel;
    jvgrdnt1: TJvGradient;
    imgLogo: TImage;
    Label1: TLabel;
    Image1: TImage;
    btnSair: TcxButton;
    btnLogin: TcxButton;
    btnConfBD: TcxButton;
    procedure btnSairClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnLoginTouchClick(Sender: TObject);
    procedure btnSenhaTouchClick(Sender: TObject);
    procedure btnConfBDClick(Sender: TObject);

  private
    { Private declarations }
    function TecladoTouch(pCampo: string): String;
  public
    Nr_Tent_Login: integer;
    iniconf: TIniFile;
    { Public declarations }
  end;

var
  FrmLogin: TFrmLogin;
  vTentativas: integer;

implementation

{$R *.dfm}

uses UClassGlobal, UDMBase, UClassSelecionarDB;

procedure TFrmLogin.btnConfBDClick(Sender: TObject);
begin
  try
    Self.FormStyle := fsNormal;
    UClassSelecionarDB.AbrirSelecionarBD;
  finally
    Self.FormStyle := fsStayOnTop;
  end;
end;

procedure TFrmLogin.btnLoginClick(Sender: TObject);
var
  msg: string;
begin
  if (Date <> getDate) then
  begin
    raise Exception.Create('Data do Servidor diferente da Máquina Local.'  + sLineBreak +
                           '   Data Servidor: ' + DateTimeToStr(getDate) + sLineBreak +
                           '   Data Local:    ' + DateTimeToStr(Date) + sLineBreak +
                           'Verifique a Data do Computador. ');
  end;
  msg := ' ';
  try
    TGlobal.GetInstance.DestruirInstance;
    if (TGlobal.getInstance.logar(cbbEmpresa.Text, edtUsuario.Text, edtSenha.Text, msg)) then
    begin
       // Verificar se Usuário já logou no sistema com Data maior que a atual
//      try
//        vDataUltLogin := UClassUsuario.RetornarUltimoLogin();
//        if (Trunc(vDataUltLogin.UsulDtLogin) > getDate) then
//        begin
//          raise Exception.Create('Não é possível Logar no sistema.'  + sLineBreak +
//                                 'Dados do Último Login válido: '  + sLineBreak +
//                                 '  Usuário:   ' + vDataUltLogin.UsulUsuario.UsuNome + sLineBreak +
//                                 '  Data Hora: ' + DateTimeToStr(vDataUltLogin.UsulDtLogin) + sLineBreak +
//                                 '  Nome PC:   ' + vDataUltLogin.UsulNomePC + sLineBreak +
//                                 'Verifique a Data do Servidor. ');
//        end;
//      except
//        on E : Exception do
//        begin
//          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//        end;
//      end;
      ModalResult := mrOk;
    end
    else
    begin
      vTentativas := vTentativas + 1;
      MessageDlg(msg, mtWarning, [mbOK],0);
      cbbEmpresa.SetFocus;
      if (vTentativas = 3) then
      begin
        MessageDlg('Você tentou se logar incorretamente 3 vezes.'+#13+'A aplicação será encerrada.',mtError,[mbOK],0);
        ModalResult := mrCancel;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtError,[mbOk], 0);
      ModalResult := mrCancel;
    end;
  end;
end;

procedure TFrmLogin.btnLoginTouchClick(Sender: TObject);
var
  vLogin: string;
begin
//  vLogin := TecladoTouch('USU');
//  edtUsuario.Text := vLogin;
//
//  if vLogin <> EmptyStr then
//    btnSenhaTouch.Click;
end;

procedure TFrmLogin.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmLogin.btnSenhaTouchClick(Sender: TObject);
var
  vSenha: string;
begin
//  vSenha := TecladoTouch('SENHA');
//  edtSenha.Text := vSenha;
//  if vSenha <> EmptyStr then
//    btnLogin.Click;
end;

procedure TFrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DMBase.fdqryLISTA_EMPRESA.Filtered := False;
  DMBase.fdqryLISTA_EMPRESA.Close;
end;

procedure TFrmLogin.FormCreate(Sender: TObject);
var
  cComputerName, cArqIni, vVersaoBD : String;
begin
//  vVersaoBD := UClassControleVersao.RetornarUltimaVersao;
//  if (vVersaoBD <> TGlobal.GetInstance.VersaoExe)  then
//  begin
//    lblAvisoVersao.Caption := 'ATENÇÃO BD: v' + vVersaoBD + ' Sistema: v' + TGlobal.GetInstance.VersaoExe;
//    lblVersao.Visible := false;
//  end
//  else
//  begin
//    lblVersao.Caption := iif((DMBase.TituloAplicacao <> EmptyStr), DMBase.TituloAplicacao, 'Código UP' ) + ' versão: ' + TGlobal.GetInstance.VersaoExe;
//    lblAvisoVersao.Visible := false;
//  end;
  cbbEmpresa.Properties.ListSource := DMBase.dsLISTA_EMPRESA;
  btnLogin.LookAndFeel.NativeStyle := False;
  btnSair.LookAndFeel.NativeStyle := False;
end;

procedure TFrmLogin.FormShow(Sender: TObject);
begin
  ModalResult := mrCancel;
  pnlLogin.Left :=  Round((Screen.Width / 2) - (pnlLogin.Width / 2));
  pnlLogin.Top :=  Round((Screen.Height / 2) - (pnlLogin.Height / 2));
  vTentativas := 0;
  try
    DMBase.fdqryLISTA_EMPRESA.Open;
    DMBase.fdqryLISTA_EMPRESA.Filtered := False;
    DMBase.fdqryLISTA_EMPRESA.Filter := 'emp_status <> ''I''';
    DMBase.fdqryLISTA_EMPRESA.Filtered := True;

    if (DMBase.fdqryLISTA_EMPRESA.Locate('emp_id', DMBase.EmpresaID)) then
      cbbEmpresa.Text := DMBase.fdqryLISTA_EMPRESAEMP_FANTASIA.AsString
    else
      cbbEmpresa.ItemIndex := 0;

    edtUsuario.Text := '';// TGlobal.GetInstance.UsuLogin;
    edtSenha.Text := '';// TGlobal.GetInstance.UsuSenha;


    edtUsuario.Setfocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk], 0);
      Application.Terminate;
    end;
  end;
end;

function TFrmLogin.TecladoTouch(pCampo: string): string;
var
  vResultado: string;
begin
  vResultado := EmptyStr;
  Self.FormStyle := fsNormal;
//  Application.CreateForm(TFrmTecladoTouch, FrmTecladoTouch);
//  try
//    if (pCampo = 'USU') then
//      FrmTecladoTouch.Caption := 'Informe o usuário'
//    else
//    if (pCampo = 'SENHA') then
//    begin
//      FrmTecladoTouch.edtResultado.Properties.EchoMode := eemPassword;
//      FrmTecladoTouch.Caption := 'Informe a senha';
//    end;
//
//    FrmTecladoTouch.btnVirgula.Visible := False;
//    if (FrmTecladoTouch.ShowModal = mrOk) then
//    begin
//      vResultado := FrmTecladoTouch.vResultado;
//    end;
//  finally
//    FreeAndNil(FrmTecladoTouch);
//    Self.FormStyle := fsStayOnTop;
//    Result := vResultado;
//  end;
end;

end.
