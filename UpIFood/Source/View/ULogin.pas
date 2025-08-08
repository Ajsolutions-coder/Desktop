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
  cxButtons, cxImage,DateUtils, StrUtils;// UManLicencaUsuario, , UDMAtivacao;

type
  TFrmLogin = class(TForm)
    ACBrEnterTab1: TACBrEnterTab;
    Timer: TTimer;
    lblEmpresa: TLabel;
    lblUsuário: TLabel;
    lblSenha: TLabel;
    cbbEmpresa: TcxLookupComboBox;
    edtUsuario: TcxTextEdit;
    edtSenha: TcxTextEdit;
    pnlLogin: TPanel;
    lblVersao: TLabel;
    jvgrdnt1: TJvGradient;
    Label1: TLabel;
    btnSair: TcxButton;
    btnLogin: TcxButton;
    btnConfBD: TcxButton;
    imgRevenda: TImage;
    imgCodigoUp: TImage;
    procedure btnSairClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnLoginTouchClick(Sender: TObject);
    procedure btnSenhaTouchClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure btnConfBDClick(Sender: TObject);

  private
    { Private declarations }
    function TecladoTouch(pCampo: string): String;
    procedure MostrarImagem;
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

uses UClassGlobal,
   UDMBase,  UClassSelecionarDB;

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
      try

      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
        end;
      end;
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
  vLogin := TecladoTouch('USU');
  edtUsuario.Text := vLogin;

end;

procedure TFrmLogin.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmLogin.btnSenhaTouchClick(Sender: TObject);
var
  vSenha: string;
begin
  vSenha := TecladoTouch('SENHA');
  edtSenha.Text := vSenha;
  if vSenha <> EmptyStr then
    btnLogin.Click;
end;

procedure TFrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DMBase.fdqryLISTA_EMPRESA.Filtered := False;
  DMBase.fdqryLISTA_EMPRESA.Close;
end;

procedure TFrmLogin.FormCreate(Sender: TObject);
var
  cComputerName, cArqIni, VersaoTemp : String;
  vVersaoBD, vVersaoExe: Integer;
begin
  Timer.Enabled := False;

  vVersaoBD := StrToIntDef(ReplaceStr(VersaoTemp, '.', ''), 0);
  vVersaoExe := StrToIntDef(ReplaceStr(TGlobal.GetInstance.VersaoExe, '.', ''), 0);
  if (vVersaoExe < vVersaoBD)  then
  begin
    lblVersao.Visible := false;
  end
  else
  begin
    lblVersao.Caption := iif((DMBase.TituloAplicacao <> EmptyStr), DMBase.TituloAplicacao, 'UpIfood' ) + ' versão: ' + DMBase.versao;

  end;
  btnLogin.LookAndFeel.NativeStyle := False;
  btnSair.LookAndFeel.NativeStyle := False;
end;

procedure TFrmLogin.FormShow(Sender: TObject);
begin
  ModalResult := mrCancel;
  cbbEmpresa.Properties.ListSource := DMBase.dsLISTA_EMPRESA;
//  pnlLogin.Left :=  Round((Screen.Width / 2) - (pnlLogin.Width / 2));
//  pnlLogin.Top :=  Round((Screen.Height / 2) - (pnlLogin.Height / 2));
  vTentativas := 0;
  MostrarImagem;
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

    Timer.Enabled := (DMBase.LoginTouch = 'S') ;

    edtUsuario.Setfocus;

    // programador nao aguenta mais digitar senha para entrar no sistema (lucas 14/03/2022)
    // showmessage(TGlobal.GetInstance.getSerialHD('C'));
    if MatchStr(TGlobal.GetInstance.getSerialHD('C'), ['1257D0ED', '88363CE9']) then
    begin
      edtUsuario.text := 'UP';
      edtSenha.text := 'UP++' + inttostr(DayOf(Date));
      btnLogin.SetFocus;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk], 0);
      Application.Terminate;
    end;
  end;
end;

procedure TFrmLogin.MostrarImagem;
begin
  if FileExists(DMBase.CaminhoImagem) then
  begin
    imgRevenda.Picture.LoadFromFile(DMBase.CaminhoImagem);
    imgRevenda.Visible := True;
    imgCodigoUp.Visible := False;
    imgRevenda.BringToFront;
    imgRevenda.Align := alClient;
  end
  else
  begin
    imgRevenda.Visible := False;
    imgCodigoUp.Visible := True;
    imgCodigoUp.BringToFront;
    imgCodigoUp.Align := alClient;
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

procedure TFrmLogin.TimerTimer(Sender: TObject);
begin
  Timer.Enabled := False;
end;

end.
