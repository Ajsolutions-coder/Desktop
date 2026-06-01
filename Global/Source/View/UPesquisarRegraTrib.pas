unit UPesquisarRegraTrib;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxImageComboBox, cxTextEdit, cxCheckBox, cxContainer, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls;

type
  TFrmPesquisarRegraTrib = class(TForm)
    pnlResultado: TPanel;
    grpResultado: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    edtPesquisa: TcxTextEdit;
    pnlControles: TPanel;
    btnConfirmar: TcxButton;
    btnCancelar: TcxButton;
    lblCaption: TLabel;
    cxgrdbtblvwGridDBPesquisaRTB_ID: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaRTB_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaRTB_CLASS_TRIB: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCTRB_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaRTB_CST_CBS_IBS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaCST_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaSITUACAO: TcxGridDBColumn;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstylSel: TcxStyle;
    cxstylInativo: TcxStyle;
    cxstylcod: TcxStyle;
    procedure edtPesquisaPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdbtblvwGridDBPesquisaCellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPesquisarRegraTrib: TFrmPesquisarRegraTrib;

implementation

{$R *.dfm}

uses UDMRegraTributaria;

procedure TFrmPesquisarRegraTrib.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmPesquisarRegraTrib.btnConfirmarClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TFrmPesquisarRegraTrib.cxgrdbtblvwGridDBPesquisaCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btnConfirmar.Click;
end;

procedure TFrmPesquisarRegraTrib.edtPesquisaPropertiesChange(Sender: TObject);
begin
  cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text:=(edtPesquisa.Text);
end;

procedure TFrmPesquisarRegraTrib.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) then
    btnConfirmar.Click
  else
  if (Key = VK_ESCAPE) then
    btnCancelar.Click
  else
  if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
    edtPesquisa.SetFocus;
end;

procedure TFrmPesquisarRegraTrib.FormShow(Sender: TObject);
begin
  edtPesquisa.SetFocus;
end;

end.
