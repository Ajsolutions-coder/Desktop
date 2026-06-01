unit UPrincipal;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  Vcl.CustomizeDlg, System.Actions,
  Vcl.ActnList, Vcl.ActnMan, Vcl.ActnMenus, Vcl.ActnCtrls,
  Vcl.ComCtrls, UClassGlobal,
  Vcl.Themes,  dxSkinsForm, cxClasses, cxLookAndFeels, Vcl.ImgList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ToolWin, dxGDIPlusClasses, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinOffice2013LightGray, System.ImageList;

type
  TfrmPrincipal = class(TForm)
    imgri: TImage;
    BarraPadrao: TActionToolBar;
    ActionMainMenuBar: TActionMainMenuBar;
    statPrincipal: TStatusBar;
    Acoes: TActionManager;
    act_Cad_Empresa: TAction;
    act_Cad_Usuario: TAction;
    act_Conf_Formulario: TAction;
    act_Sis_Logoff: TAction;
    act_Sis_Sair: TAction;
    act_Cad_Usu_Perfil: TAction;
    act_Sis_Registro_Utilizado: TAction;
    CustomizeDlg: TCustomizeDlg;
    PopupMenu: TPopupMenu;
    Personalizar1: TMenuItem;
    Skins1: TMenuItem;
    Windows1: TMenuItem;
    CyanDusk1: TMenuItem;
    IcebergClassico1: TMenuItem;
    ShapphireKamri1: TMenuItem;
    Imagens: TImageList;
    ImagensGrandes: TImageList;
    Timer: TTimer;
    dxskncntrlr1: TdxSkinController;
    ilTreeView: TImageList;
    act_Cad_Licencas: TAction;
    act_Painel_AWS: TAction;

    procedure Personalizar1Click(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure act_Conf_FormularioExecute(Sender: TObject);
    procedure act_Sis_SairExecute(Sender: TObject);
    procedure act_Sis_LogoffExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Windows1Click(Sender: TObject);
    procedure IcebergClassico1Click(Sender: TObject);
    procedure ShapphireKamri1Click(Sender: TObject);
    procedure act_Cad_EmpresaExecute(Sender: TObject);
    procedure act_Cad_UsuarioExecute(Sender: TObject);
    procedure act_Cad_Usu_PerfilExecute(Sender: TObject);
    procedure BarraPadraoResize(Sender: TObject);
    procedure act_Cad_LicencasExecute(Sender: TObject);
    procedure act_Painel_AWSExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirloginSistema();
  public
    { Public declarations }
    procedure CarregarParametrosSistema();
  end;

var
  frmPrincipal: TfrmPrincipal;
  TextoPanel: String;
  giroHorario: Integer;

implementation

{$R *.dfm}

uses  ULogin, UCadEmpresa, UConfFormulario, UClassFormulario, UDMBase,
  UCadUsuario, UCadUsuPerfil, UCadECF, UCadSoftHouse, UManGerarEAD,
  UCadPermissoesECF, UCadLicencas, UDMLicencas, uPainelAWS;

procedure TfrmPrincipal.AbrirloginSistema;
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
        ActionMainMenuBar.ActionClient.Items[Pred(ActionMainMenuBar.ActionClient.Items[0].ActionClients.Count)].Visible := TGlobal.GetInstance.UsuarioParmasoft;
        //ConstruirArvore;
      end;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
        Self.Close;
      end;
    end;
  finally
    FreeAndNil(FrmLogin);
  end;
end;

procedure TfrmPrincipal.act_Cad_LicencasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Licencas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  DMLicencas.fdconTestarConexao.Connected := False;
//  DMLicencas.fdlinkLicencas.VendorLib  := ExtractFilePath(Application.ExeName) + '\libmysql.dll';
//  DMLicencas.fdconBaseLicencas.Params.Values['Server']    := 'parmatech';
//  DMLicencas.fdconBaseLicencas.Params.Values['User_Name'] := 'parmatech';
//  DMLicencas.fdconBaseLicencas.Params.Values['Password']  := 'parmaseriais';
//  DMLicencas.fdconBaseLicencas.Params.Values['Port']  := '3306';
  //DMLicencas.fdconBaseLicencas.LoginPrompt := False;

  //keybd_event(VK_RETURN, 0, 0, 0);
//
//  DMLicencas.fdconTestarConexao.Connected := True;
//
//  if not(DMLicencas.fdconTestarConexao.Connected) then
//    exit;

  Application.CreateForm(TFrmCadLicencas, FrmCadLicencas);
  try
    FrmCadLicencas.ShowModal
  finally
    FreeAndNil(FrmCadLicencas);
  end;
end;

procedure TfrmPrincipal.act_Cad_EmpresaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Empresa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadEmpresa, FrmCadEmpresa);
  try
    FrmCadEmpresa.ShowModal
  finally
    FreeAndNil(FrmCadEmpresa);
  end;
end;

procedure TfrmPrincipal.act_Cad_UsuarioExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadUsuario, FrmCadUsuario);
  try
    FrmCadUsuario.ShowModal
  finally
    FreeAndNil(FrmCadUsuario);
  end;
end;

procedure TfrmPrincipal.act_Cad_Usu_PerfilExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadUsuPerfil, FrmCadUsuPerfil);
  try
    FrmCadUsuPerfil.ShowModal
  finally
    FreeAndNil(FrmCadUsuPerfil);
  end;
end;

procedure TfrmPrincipal.act_Conf_FormularioExecute(Sender: TObject);
begin
  try
    FrmConfFormulario := TFrmConfFormulario.Create (Self, Acoes);
    FrmConfFormulario.ShowModal;
  finally
    FreeAndNil(FrmConfFormulario);
  end;
end;

procedure TfrmPrincipal.act_Painel_AWSExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Painel_AWS.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmPainelAWS, frmPainelAWS);
  try
    frmPainelAWS.ShowModal
  finally
    FreeAndNil(frmPainelAWS);
  end;

end;

procedure TfrmPrincipal.act_Sis_LogoffExecute(Sender: TObject);
var
  Count : word;
begin
  // Fechar todas as janelas
  for Count := 0 to ComponentCount - 1 do
    if Components[Count] is TForm then
      TForm(Components[Count]).Close;
  AbrirloginSistema;
end;

procedure TfrmPrincipal.act_Sis_SairExecute(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Application.Terminate;
  end;
end;

procedure TfrmPrincipal.BarraPadraoResize(Sender: TObject);
begin
  BarraPadrao.Height := 62;
end;

procedure TfrmPrincipal.CarregarParametrosSistema;
begin
  FrmPrincipal.Caption := 'GP - Gestor Parmasoft Ltda <--> '+ TGlobal.GetInstance.EmpRazao_social + ' - ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);
  // Carregar informações da barra de status na página inicial
  statPrincipal.Panels[0].Text := 'EMPRESA: ' + TGlobal.GetInstance.EmpFantasia;
  statPrincipal.Panels[1].Text := 'USUARIO: ' + TGlobal.GetInstance.UsuNome;
  statPrincipal.Panels[2].Text := 'VERSÃO: ' + TGlobal.GetInstance.VersaoExe;//'V1.0A';
  statPrincipal.Panels[5].Text := 'Servidor: ' + dmbase.fdconBase.Params.Values['Server'];
  TGlobal.GetInstance.CarregarPermissoesUsuario(Acoes);
  //btnFecharArvoreClick(Self);
  textoPanel := statPrincipal.Panels[0].Text;
end;

procedure TfrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := False;
  if (MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CanClose := True;
    Application.Terminate;
  end;
end;

procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  AbrirLoginSistema();
  giroHorario := 1;
end;

procedure TfrmPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) and( MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Application.Terminate;
  end
end;

procedure TfrmPrincipal.IcebergClassico1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Luna');
end;

procedure TfrmPrincipal.Personalizar1Click(Sender: TObject);
begin
  CustomizeDlg.Show;
end;

procedure TfrmPrincipal.ShapphireKamri1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Sapphire Kamri');
end;

procedure TfrmPrincipal.TimerTimer(Sender: TObject);
procedure _giroHorario();
  begin
    case giroHorario of
      1 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   -';
            giroHorario := 2;
            Exit;
          end;
      2 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   \';
            giroHorario := 3;
            Exit;
          end;
      3 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   |';
            giroHorario := 4;
            Exit;
          end;
      4 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   /';
            giroHorario := 1;
            Exit;
          end;
    end;
  end;
begin
  statPrincipal.Panels[3].Text := TGlobal.getInstance.mostrahora();
  statPrincipal.Panels[4].Text := TGlobal.getInstance.mostradata();
  _giroHorario();
end;

procedure TfrmPrincipal.Windows1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Windows');
end;

end.
