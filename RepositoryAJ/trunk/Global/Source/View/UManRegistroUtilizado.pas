unit UManRegistroUtilizado;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,












  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, System.ImageList, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManRegistroUtilizado = class(TFrmManPadrao)
    cxgrdRegUtilizado: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw1REG_TABELA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REG_ID_REGISTRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REG_USUARIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1USU_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REG_ACAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REG_DT_LANCAMENTO: TcxGridDBColumn;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img3: TImage;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    ilRegUtilizado: TImageList;
    img2: TImage;
    lbl1: TLabel;
    btnAtualizar: TcxButton;
    btnDesbloquear: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFecharClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManRegistroUtilizado: TFrmManRegistroUtilizado;

implementation

{$R *.dfm}

uses UDMRegistroUtilizado, UClassRegistroUtilizado, UClassGlobal;

procedure TFrmManRegistroUtilizado.btnAtualizarClick(Sender: TObject);
begin
  inherited;
  try
    UClassRegistroUtilizado.FecharRegistroUtilizado;
    UClassRegistroUtilizado.AbrirQueryRegistroUtilizado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegistroUtilizado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja desbloquear o registro?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      UClassRegistroUtilizado.ExcluirRegistroUtilizado(DMRegistroUtilizado.fdqryLISTA_REGISTRO_UTILIZADOREG_TABELA.AsString, DMRegistroUtilizado.fdqryLISTA_REGISTRO_UTILIZADOREG_ID_REGISTRO.AsString);
      UClassRegistroUtilizado.FecharRegistroUtilizado;
      UClassRegistroUtilizado.AbrirQueryRegistroUtilizado;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegistroUtilizado.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManRegistroUtilizado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  try
    // Fechar Query
    UClassRegistroUtilizado.FecharRegistroUtilizado();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRegistroUtilizado.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F10) then
    btnDesbloquear.Click
  else
    btnAtualizar.Click;
end;

procedure TFrmManRegistroUtilizado.FormShow(Sender: TObject);
begin
  inherited;
  try
    btnConfirmar.Visible := False;
    btnCancelar.Visible  := False;
    btnFechar.Visible    := True;
    // Abrir Query
    UClassRegistroUtilizado.AbrirQueryRegistroUtilizado();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
