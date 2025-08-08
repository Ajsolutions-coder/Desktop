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
  JvGradient, cxButtons,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, Vcl.Menus, cxMaskEdit, cxDropDownEdit,
  Vcl.Imaging.jpeg, dxGDIPlusClasses, JvExControls,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, ACBrBase, cxLookupEdit, cxDBLookupEdit;// UManLicencaUsuario, , UDMAtivacao;

type
  TFrmLogin = class(TForm)
    pnlLogin: TPanel;
    ACBrEnterTab1: TACBrEnterTab;
    lblEmpresa: TLabel;
    lblUsuário: TLabel;
    lblSenha: TLabel;
    lblLogin: TLabel;
    cbbEmpresa: TcxLookupComboBox;
    edtUsuario: TcxTextEdit;
    edtSenha: TcxTextEdit;
    jvgrdnt2: TJvGradient;
    jvgrdnt1: TJvGradient;
    btnLogin: TcxButton;
    btnSair: TcxButton;
    lblRodape: TLabel;
    img4: TImage;
    pnl2: TPanel;
    jvgrdnt4: TJvGradient;
    img3: TImage;
    img1: TImage;
    Timer: TTimer;
    lblHoras: TLabel;
    procedure btnSairClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);

  private
    { Private declarations }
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

uses UClassGlobal, UClassEmpresa;

procedure TFrmLogin.btnLoginClick(Sender: TObject);
var
  msg: string;
begin
  msg := ' ';
  try
    if (TGlobal.getInstance.logar(cbbEmpresa.Text, edtUsuario.Text, edtSenha.Text, msg)) then
    begin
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
        Application.Terminate;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk], 0);
      Application.Terminate;
    end;
  end;
end;

procedure TFrmLogin.btnSairClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  UClassEmpresa.FecharQueryLista;
end;

procedure TFrmLogin.FormCreate(Sender: TObject);
var
  cComputerName, cArqIni : String;
begin
//  cComputerName := SysComputerName;
//  cArqIni       := ChangeFileExt('WhatchDog', '.INI');
//  if not FileExists(cArqIni) then
//  begin
//    try
//      Application.CreateForm(TfrmManLicencaUsuario, frmManLicencaUsuario);
//      frmManLicencaUsuario.VerificaLicenca;
//    finally
//      FreeAndNil(frmManLicencaUsuario);
//      frmManLicencaUsuario.Free;
//    end;
//  end;
//  if (frmLogin = nil) then
//  begin
//    Application.CreateForm(TfrmLogin, frmLogin);
//  end;
//  frmLogin.Show;
end;

procedure TFrmLogin.FormShow(Sender: TObject);
begin
  pnlLogin.Left :=  Round((Screen.Width / 2) - (pnlLogin.Width / 2));
  pnlLogin.Top :=  Round((Screen.Height / 2) - (pnlLogin.Height / 2));
  vTentativas := 0;
  try
    UClassEmpresa.AbrirQueryLista;
    edtUsuario.Text := TGlobal.GetInstance.UsuLogin;
    edtSenha.Text := TGlobal.GetInstance.UsuSenha;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk], 0);
      Application.Terminate;
    end;
  end;
  lblRodape.Caption := 'Sistema Integrado de Gestão' + sLineBreak +
                       'Módulo PDV' + sLineBreak +
                       'Parmasoft Ltda' + sLineBreak +
                       'Versão ' + TGlobal.GetInstance.VersaoExe;
  lblRodape.Refresh;
end;

procedure TFrmLogin.TimerTimer(Sender: TObject);
begin
  lblHoras.Caption := TGlobal.getInstance.mostrahora();
end;

end.
