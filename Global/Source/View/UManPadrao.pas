unit UManPadrao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, cxGridExportLink,
  Vcl.Controls, Vcl.Forms, Vcl.ComCtrls,
  Vcl.ExtCtrls, UClassGlobal, Vcl.AppEvnts, cxStyles,
  Vcl.StdCtrls, Vcl.Dialogs, System.StrUtils,
  Data.DB, cxGridCustomTableView, cxGridDBTableView,
  Vcl.Buttons, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  cxGridLevel, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, cxPC, dxBarBuiltInMenu;

type
  TFrmManPadrao = class(TForm)
    pnlControles: TPanel;
    pnlDados: TPanel;
    pgcManutencao: TcxPageControl;
    tsDadosPrincipais: TcxTabSheet;
    pnlDadosPrincipais: TPanel;
    ACBrEnterTab: TACBrEnterTab;
    ApplicationEvents: TApplicationEvents;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstylCorSel: TcxStyle;
    btnCancelar: TcxButton;
    btnConfirmar: TcxButton;
    btnFechar: TcxButton;
    btn1: TBitBtn;
    constructor Create(AOwner: TComponent; pAcao: String; pAbertura: TParametro);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    Acao: string;
    podeFechar: Boolean;
    ParametroAbertura: TParametro;
    Permissao: TPermissao;
    vAction: string;
  protected
    mensagem: string;
  end;

var
  FrmManPadrao: TFrmManPadrao;

implementation

{$R *.dfm}

procedure TFrmManPadrao.btnCancelarClick(Sender: TObject);
begin
  podeFechar := True;
end;

procedure TFrmManPadrao.btnConfirmarClick(Sender: TObject);
begin
  podeFechar := True;
end;

procedure TFrmManPadrao.btnFecharClick(Sender: TObject);
begin
  btnConfirmar.Click; // Botão fica visivel se ação for VISUALIZAR e chama confirmar
end;

constructor TFrmManPadrao.Create(AOwner: TComponent; pAcao: String; pAbertura: TParametro);
begin
  inherited Create(AOwner);
  Acao := pAcao;
  podeFechar := False;
  ParametroAbertura := pAbertura;
end;

procedure TFrmManPadrao.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := podeFechar;
end;

procedure TFrmManPadrao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12)and(btnConfirmar.Visible)and(btnConfirmar.Enabled) then
  begin
    btnConfirmar.SetFocus;
    btnConfirmar.Click
  end
  else
  if (Key = VK_ESCAPE) and (btnCancelar.Visible) and (btnCancelar.Enabled) then
  begin
    btnCancelar.Click;
  end
  else
  if (Key = VK_ESCAPE) and (btnFechar.Visible) and (btnFechar.Enabled) then
  begin
    btnFechar.SetFocus;
    btnFechar.Click;
  end;
end;

procedure TFrmManPadrao.FormShow(Sender: TObject);
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  if (not(TGlobal.GetInstance.UsuarioSistema)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    if (Permissao.pIncluir = 'N') and (Acao = 'I') then
    begin
      podeFechar := True;
      MessageDlg('Usuário não possui permissão.', mtInformation, [mbOK], 0);
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    if (Permissao.pExcluir = 'N') and (Acao = 'E') then
    begin
      podeFechar := True;
      MessageDlg('Usuário não possui permissão.', mtInformation, [mbOK], 0);
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    if (Permissao.pAlterar = 'N') and (Acao = 'A') then
    begin
      podeFechar := True;
      MessageDlg('Usuário não possui permissão.', mtInformation, [mbOK], 0);
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
  end;

  btnFechar.Visible := (Acao = 'V');
  btnCancelar.Visible := (Acao <> 'V');
  btnConfirmar.Visible := (Acao <> 'V');

  if ((Acao = 'I') or (Acao = 'A')) then
    btnConfirmar.Caption := 'Gravar [F12]'
  else
    btnConfirmar.Caption := 'Confirmar [F12]';

  // configurar controles
  if ((Acao = 'E') or (Acao = 'C') or (Acao = 'P')) then
  begin
    pnlDados.Enabled := False;
    SetFocusedControl(btnConfirmar);
  end
  else
  if (Acao = 'V') then
  begin
    pnlDados.Enabled := False;
    SetFocusedControl(btnFechar);
  end;
  if Acao = 'V' then
    Self.Caption := Self.Caption + ' - VISUALIZAR'
  else
  if  Acao = 'I' then
    Self.Caption := Self.Caption + ' - INCLUIR'
  else
  if  Acao = 'A' then
    Self.Caption := Self.Caption + ' - ALTERAR'
  else
  if  Acao = 'E' then
    Self.Caption := Self.Caption + ' - EXCLUIR'
  else
  if  Acao = 'C' then
    Self.Caption := Self.Caption + ' - CANCELAR';
end;

end.
