unit UPrincipal;

interface

uses
  cxPC,
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  Vcl.CustomizeDlg, System.Actions,
  Vcl.ActnList, Vcl.ActnMan, Vcl.ActnMenus, Vcl.ActnCtrls,
  Vcl.ComCtrls, UClassGlobal,
   Vcl.Themes,  dxSkinsForm, cxClasses, cxLookAndFeels, Vcl.ImgList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ToolWin, dxGDIPlusClasses,
  Vcl.Buttons,
  System.ImageList, FireDAC.UI.Intf, FireDAC.Stan.Async,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util,
  FireDAC.Stan.Intf, FireDAC.Comp.Script,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans,
  dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, UClassLicencas, UDMLicencas,
  ACBrUtil, cxLocalization, System.IniFiles, cxGraphics, cxControls, cxLookAndFeelPainters, cxSchedulerRibbonStyleEventEditor,
  dxSkinscxSchedulerPainter, cxStyles, cxEdit, cxScheduler, cxSchedulerStorage, cxSchedulerCustomControls, cxSchedulerCustomResourceView, cxSchedulerDayView, cxSchedulerDateNavigator,
  cxSchedulerHolidays, cxSchedulerTimeGridView, cxSchedulerUtils, cxSchedulerWeekView, cxSchedulerYearView, cxSchedulerGanttView, cxSchedulerRecurrence, JvExControls, JvCalendar, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxSchedulerDBStorage,
  DateUtils, Vcl.StdCtrls, System.StrUtils, TDI,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxCore, cxImageList,
  dxRibbonSkins, dxRibbonCustomizationForm, dxRibbon, dxBar, dxSkinWXI;

type
  TFrmPrincipal = class(TForm)
    Acoes: TActionManager;
    CustomizeDlg: TCustomizeDlg;
    PopupMenu: TPopupMenu;
    Personalizar1: TMenuItem;
    Timer: TTimer;
    act_Sis_Sair: TAction;
    act_Sis_Logoff: TAction;
    dxskncntrlr1: TdxSkinController;
    ilTreeView: TImageList;
    imgri: TImage;
    statPrincipal: TStatusBar;
    cxLocalizer: TcxLocalizer;
    act_Skin: TAction;
    pnlAgendamento: TPanel;
    schDBAgendamento: TcxSchedulerDBStorage;
    pgcControle: TPageControl;
    tsDashBoard: TTabSheet;
    pnlGrafico: TPanel;

    procedure Personalizar1Click(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormDestroy(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirloginSistema();

  public
    { Public declarations }
    procedure CarregarParametrosSistema();
    procedure MostrarDadosDashBoard();
  end;

var
  FrmPrincipal: TFrmPrincipal;
  TextoPanel: String;
  giroHorario: Integer;
  FTDI: TTDI;

implementation

{$R *.dfm}

uses ULogin, UClassFormulario, UDMBase, UClassUsuario, UClassControleVersao,
  UControleVersao, UFrmHome;


procedure TFrmPrincipal.AbrirloginSistema;
var
  vParametroEmpresa: TParametro;
  vMensagem: String;
begin
  FrmLogin := TFrmLogin.Create(Self);
  try
    try
      if (FrmLogin.ShowModal <> mrOk) then
      begin
        Application.Terminate;
      end
      else
      begin
        CarregarParametrosSistema;

        // Se não for Demo e não for usuario de configuração valida Licença
        if not(TGlobal.GetInstance.Demo) and not(TGlobal.GetInstance.UsuarioSistema) then
        begin
          vMensagem := EmptyStr;

          //Carrgo os parametros
          CarregarParametrosSistema();

//          // ValidarLicenca
//          // Se passar na validação Grava Serial
//          if (TGlobal.GetInstance.ValidarLicenca = 'S') then
//          begin
//            if (UClassLicencas.ValidarLicenca(vMensagem)) then
//            begin
//              if (vMensagem <> EmptyStr) then
//                MessageDlg(vMensagem, mtInformation, [mbOk], 0);
//            end
//            else
//            begin
//              raise Exception.Create(vMensagem);
//            end;
//          end;
        end;

      end;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtError,[mbOk],0);
        Application.Terminate;
      end;
    end;
  finally
    FreeAndNil(FrmLogin);
  end;
end;


procedure TFrmPrincipal.CarregarParametrosSistema;
var
  vCaminhoLogo, CaminhoINI: string;
  ArquivoINI: TIniFile;
begin
  //FrmPrincipal.Caption := TGlobal.GetInstance.EmpRazao_social + ' - ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);
  // Carregar informações da barra de status na página inicial
  // Carregar informações da barra de status na página inicial
  statPrincipal.Panels[0].Text := 'Empresa: ' + TGlobal.GetInstance.EmpFantasia;
  statPrincipal.Panels[1].Text := 'Usuário: ' + TGlobal.GetInstance.UsuNome;
  statPrincipal.Panels[3].Text := 'Versão: ' + TGlobal.GetInstance.VersaoExe;
  statPrincipal.Panels[5].Text := 'Servidor: ' + dmbase.fdconBase.Params.Values['Server'];

//  if (TGlobal.GetInstance.StatusLicenca = 'A') then
//    statPrincipal.Panels[2].Text := 'LICENÇA ATIVADA'
//  else
//  if (TGlobal.GetInstance.StatusLicenca = 'B') then
//    statPrincipal.Panels[2].Text := 'Sistema Bloqueado'
//  else
//  if (TGlobal.GetInstance.StatusLicenca = 'V') then
//    statPrincipal.Panels[2].Text := 'Licença valida até: ' + FormatDateTime('dd/mm/yyyy', TGlobal.GetInstance.ValidadeLicenca);

  if (TGlobal.GetInstance.EmpnValidadeCertificado > 0) then
    statPrincipal.Panels[2].Text := 'Certificado válido até: ' + FormatDateTime('dd/mm/yyyy', TGlobal.GetInstance.EmpnValidadeCertificado);

  TGlobal.GetInstance.CarregarPermissoesUsuario(Acoes);
  //ConstruirArvore;
  //btnFecharArvoreClick(Self);
  textoPanel := statPrincipal.Panels[0].Text;

  //Carregar logo tela principal
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\logo.png';
  if FilesExists(vCaminhoLogo) then
  begin
    imgri.Picture := nil;
    imgri.Picture.LoadFromFile(vCaminhoLogo);
    imgri.Stretch := True;
    imgri.Refresh;
  end
  else
  begin
    vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\logo.jpg';
    if FilesExists(vCaminhoLogo) then
    begin
      imgri.Picture := nil;
      imgri.Picture.LoadFromFile(vCaminhoLogo);
      imgri.Stretch := True;
      imgri.Refresh;
    end;
  end;

  CaminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';

  //Leio as informações
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    TGlobal.GetInstance.EmpSkin := ArquivoINI.ReadString('SKIN', 'Style', TGlobal.GetInstance.EmpSkin);
    TGlobal.GetInstance.EmpMostrarAgenda := ArquivoINI.ReadString('CONFIGURACAO', 'Mostrar Agenda', TGlobal.GetInstance.EmpMostrarAgenda);
    TGlobal.GetInstance.EmpMostrarDashBoard := ArquivoINI.ReadString('CONFIGURACAO', 'Mostrar DashBoard', TGlobal.GetInstance.EmpMostrarDashBoard);
  finally
    ArquivoINI.Free;
  end;

  if (TGlobal.GetInstance.EmpSkin <> EmptyStr) then
    TStyleManager.TrySetStyle(TGlobal.GetInstance.EmpSkin)
  else
    TStyleManager.TrySetStyle('Cyan Dusk');

  MostrarDadosDashBoard;
end;

procedure TFrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
Var ArqINI : String ;
    INI : TIniFile ;
begin
  CanClose := False;
  if (MessageDlg('Tem certeza que deseja sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CanClose := True;
    // Finalizar Login do Usuário
    UClassUsuario.FinalizarUsuarioLogin;
    Application.Terminate;
  end;

end;

procedure TFrmPrincipal.FormCreate(Sender: TObject);
var
  handle: Thandle;
  cArqIni : String;
  Retorno: TModalResult;
  hSysMenu: HMENU;
begin

//  frmAberturaSistema := TfrmAberturaSistema.Create(Application);
//  frmAberturaSistema.show;

  //  Arquivo de tradução
  if FileExists(ExtractFilePath(Application.ExeName) + '\UpBr.ini') then // VERIFICA SE EXISTE O ARQUIVO DENTRO DA PASTA
  begin
   cxLocalizer.LoadFromFile(ExtractFilePath(Application.ExeName) + '\UpBr.ini');
   cxLocalizer.LanguageIndex := 1; // MUDA DE LINGUAGEM
   cxLocalizer.Active := TRUE;     // ATIVA O COMPONENTE
  end
  else
    cxLocalizer.Active := False;

  // Atualizar Atualizações
  UClassControleVersao.AtualizarScript;

  // Verificar Versão se não estiver atualizado abre controle de versões
  if (UClassControleVersao.VerificarAtualizacaoPendente) then
  begin
    Application.CreateForm(TFrmControleVersao, FrmControleVersao);
    try
      FrmControleVersao.ShowModal;
    finally
      FreeAndNil(FrmControleVersao);
    end;
  end;

  TGlobal.GetInstance.Demo := False;
  AbrirLoginSistema();
  giroHorario := 1;

  FTDI := TTDI.Create(Self, TFrmHome);
  FTDI.MostrarMenuPopup := True;
  FTDI.PageControl.Images := DMBase.ilImagensPrincipal;
  FTDI.PageControl.Properties.CloseButtonMode := cbmActiveTab;
  FTDI.PageControl.Properties.AllowTabDragDrop := True;
  FTDI.PageControl.Options := [pcoAlwaysShowGoDialogButton,
                               pcoCloseButton,
                               pcoGoDialog,
                               pcoGradient,
                               pcoGradientClientArea,
                               pcoRedrawOnResize];

end;

procedure TFrmPrincipal.FormDestroy(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFrmPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) and( MessageDlg('Tem certeza que deseja sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Application.Terminate;
  end
end;

procedure TFrmPrincipal.FormResize(Sender: TObject);
begin
  TGlobal.GetInstance.EmpPrincipalAltura := Self.Height;
  TGlobal.GetInstance.EmpPrincipalLargura := Self.Width;
end;

procedure TFrmPrincipal.FormShow(Sender: TObject);
var
  vMensagem: String;
begin
  vMensagem := EmptyStr;
  try
    // ValidarLicenca
    // Se passar na validação Grava Serial
    if (TGlobal.GetInstance.EmpValidarLicenca = 'S') then
    begin
      if (UClassLicencas.ValidarLicenca(vMensagem)) then
      begin
        if (vMensagem <> EmptyStr) then
          MessageDlg(vMensagem, mtInformation, [mbOk], 0);
      end
      else
      begin
        raise Exception.Create(vMensagem);
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtError,[mbOk],0);
      Application.Terminate;
    end;
  end;
end;

procedure TFrmPrincipal.MostrarDadosDashBoard;
var
  vPerAgenda: TPermissao;
  vTInicial, vTFinal: TTime;
begin
  tsDashBoard.TabVisible := (TGlobal.GetInstance.EmpMostrarDashBoard = 'S');
end;

procedure TFrmPrincipal.Personalizar1Click(Sender: TObject);
var
  a: string;
begin
  CustomizeDlg.Show;
end;

procedure TFrmPrincipal.TimerTimer(Sender: TObject);
procedure _giroHorario();
  begin
    case giroHorario of
      1 : begin
            statPrincipal.Panels[0].Text := textoPanel;
            giroHorario := 2;
            Exit;
          end;
      2 : begin
            statPrincipal.Panels[0].Text := textoPanel;
            giroHorario := 3;
            Exit;
          end;
      3 : begin
            statPrincipal.Panels[0].Text := textoPanel;
            giroHorario := 4;
            Exit;
          end;
      4 : begin
            statPrincipal.Panels[0].Text := textoPanel;
            giroHorario := 1;
            Exit;
          end;
    end;
  end;
begin
  try
    statPrincipal.Panels[4].Text := TGlobal.getInstance.mostradata() + ' ' + TGlobal.getInstance.mostrahora();
    _giroHorario();
  except
    on E : Exception do
    begin
      Timer.Enabled := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOK], 0);
      Timer.Enabled := True;
    end;
  end;
end;


end.
