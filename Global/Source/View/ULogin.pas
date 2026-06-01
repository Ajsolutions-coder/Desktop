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
  cxEdit, Vcl.Menus, ACBrBase, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, Vcl.Imaging.jpeg, dxGDIPlusClasses, JvExControls,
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
  dxSkinOffice2013LightGray, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, ACBrUtil, dxUIAClasses, dxSkinWXI;

type
  TFrmLogin = class(TForm)
    pnlLogin: TPanel;
    ACBrEnterTab1: TACBrEnterTab;
    lblEmpresa: TLabel;
    lblUsuário: TLabel;
    lblSenha: TLabel;
    cbbEmpresa: TcxLookupComboBox;
    edtUsuario: TcxTextEdit;
    edtSenha: TcxTextEdit;
    jvgrdnt2: TJvGradient;
    btnLogin: TcxButton;
    btnSair: TcxButton;
    img4: TImage;
    Timer: TTimer;
    lblHoras: TLabel;
    btnDemo: TcxButton;
    imgLogin: TImage;
    lblRodape: TLabel;
    btnSair2: TcxButton;
    procedure btnSairClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnDemoClick(Sender: TObject);
    procedure btnSair2Click(Sender: TObject);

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
uses UClassGlobal, UClassEmpresa, UClassUsuario, UDMBase, UDMEmpresa;

procedure TFrmLogin.btnDemoClick(Sender: TObject);
begin
  TGlobal.GetInstance.Demo := True;
  TGlobal.GetInstance.UsuLogin := EmptyStr;
  TGlobal.GetInstance.UsuSenha := EmptyStr;
  cbbEmpresa.Clear;
  FormShow(Sender);
  cbbEmpresa.SetFocus;
end;

procedure TFrmLogin.btnLoginClick(Sender: TObject);
var
  msg: string;
  vDataUltLogin: TUsuarioLogin;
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
    if (TGlobal.getInstance.logar(cbbEmpresa.Text, edtUsuario.Text, edtSenha.Text, msg)) then
    begin
       // Verificar se Usuário já logou no sistema com Data maior que a atual
      try
        vDataUltLogin := UClassUsuario.RetornarUltimoLogin();
        if (Trunc(vDataUltLogin.UsulDtLogin) > getDate) then
        begin
          raise Exception.Create('Não é possível Logar no sistema.'  + sLineBreak +
                                 'Dados do Último Login válido: '  + sLineBreak +
                                 '  Usuário:   ' + vDataUltLogin.UsulUsuario.UsuNome + sLineBreak +
                                 '  Data Hora: ' + DateTimeToStr(vDataUltLogin.UsulDtLogin) + sLineBreak +
                                 '  Nome PC:   ' + vDataUltLogin.UsulNomePC + sLineBreak +
                                 'Verifique a Data do Servidor. ');
        end;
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
        Application.Terminate;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtError,[mbOk], 0);
      Application.Terminate;
    end;
  end;
end;

procedure TFrmLogin.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmLogin.btnSair2Click(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Timer.Enabled := False;

  try
    cbbEmpresa.EditValue := '';

    if Assigned(cbbEmpresa.Properties.ListSource) then
      cbbEmpresa.Properties.ListSource := nil;
  except
  end;

  try
    UClassEmpresa.FecharQueryLista;
  except

  end;
end;

procedure TFrmLogin.FormCreate(Sender: TObject);
var
  cArqIni : String;
  vCaminhoLogo: string;
begin
//  cArqIni := ExtractFilePath(Application.ExeName) + 'WatchDog.ini';
//  if not FileExists(cArqIni) then
//  begin
//    Application.CreateForm(TfrmManSolicitaLicenca, frmManSolicitaLicenca);
//    try
//      frmManSolicitaLicenca.ShowModal;
//      //if (frmManLiberaLIcenca.ModalResult = mrOk) then
//      //frmManLiberaLIcenca.VerificaLicenca;
//    finally
//      FreeAndNil(frmManSolicitaLicenca);
//      frmManSolicitaLicenca.Free;
//    end;
//  end
//  else
//  begin
//    if (UDMAtivacao.ValidaChave) then
//    begin
//      if (frmLogin = nil) then
//      begin
//        Application.CreateForm(TfrmLogin, frmLogin);
//      end;
//      frmLogin.Show;
//    end;
//  end;

 //Carregar logo tela principal
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\logo\Login';

  if FilesExists(vCaminhoLogo + '.png') then
    vCaminhoLogo := vCaminhoLogo + '.png'
  else
  if FilesExists(vCaminhoLogo + '.jpg') then
    vCaminhoLogo := vCaminhoLogo + '.jpg'
  else
  if FilesExists(vCaminhoLogo + '.jpeg') then
    vCaminhoLogo := vCaminhoLogo + '.jpeg'
  else
  if FilesExists(vCaminhoLogo + '.bmp') then
    vCaminhoLogo := vCaminhoLogo + '.bmp';

  if FilesExists(vCaminhoLogo) then
  begin
    imgLogin.Picture := nil;
    imgLogin.Picture.LoadFromFile(vCaminhoLogo);
    imgLogin.Stretch := True;
    imgLogin.Refresh;
  end;
end;

procedure TFrmLogin.FormShow(Sender: TObject);
begin
  pnlLogin.Left := Round((Screen.Width / 2) - (pnlLogin.Width / 2));
  pnlLogin.Top  := Round((Screen.Height / 2) - (pnlLogin.Height / 2));
  vTentativas := 0;
  try
    UClassEmpresa.AbrirQueryLista('A');

    if (DMEmpresa.fdqryLISTA_EMPRESA.RecordCount = 1) then
    begin
      // Só uma empresa — seleciona automaticamente
      cbbEmpresa.EditValue := DMEmpresa.fdqryLISTA_EMPRESAEMP_FANTASIA.AsString;
      edtUsuario.SetFocus;
    end
    else
    begin
      // Mais de uma empresa — tenta selecionar a empresa principal
      DMEmpresa.fdqryLISTA_EMPRESA.First;
      while not DMEmpresa.fdqryLISTA_EMPRESA.Eof do
      begin
        if DMEmpresa.fdqryLISTA_EMPRESA.FieldByName('EMP_PRINCIPAL').AsString = 'S' then
        begin
          cbbEmpresa.EditValue := DMEmpresa.fdqryLISTA_EMPRESA.FieldByName('EMP_FANTASIA').AsString;
          edtUsuario.SetFocus;
          Break;
        end;
        DMEmpresa.fdqryLISTA_EMPRESA.Next;
      end;
    end;

    lblRodape.Caption := 'Versão: ' +
                         TGlobal.GetInstance.VersaoExe +
                         ' Release: ' +
                         TGlobal.GetInstance.DataExe;
    lblRodape.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      Application.Terminate;
    end;
  end;
end;

procedure TFrmLogin.TimerTimer(Sender: TObject);
begin
  lblHoras.Caption := TGlobal.getInstance.mostrahora();
end;

end.
