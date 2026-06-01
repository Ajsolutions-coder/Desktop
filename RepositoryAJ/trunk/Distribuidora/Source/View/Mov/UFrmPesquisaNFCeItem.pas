unit UFrmPesquisaNFCeItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxSkinsForm,
  cxClasses, Vcl.StdCtrls, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.ExtCtrls, Vcl.Buttons, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, cxCustomData, cxFilter, cxData, dxUIAClasses,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxDateRanges, dxScrollbarAnnotations;

type
  TFrmPesquisaNFCeItem = class(TForm)
    pnlPesquisa: TPanel;
    cxgrdProdutos: TcxGrid;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    gridItensDBTableView1NFI_SEQUENCIA: TcxGridDBColumn;
    gridItensDBTableView1NFI_UNIDADE: TcxGridDBColumn;
    gridItensDBTableView1NFI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1NFI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1NFI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnAliquotaGrid1DBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    pnlControles: TPanel;
    btnSair: TBitBtn;
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPesquisaNFCeItem: TFrmPesquisaNFCeItem;
  vPodeFechar: Boolean;
  vAbertura: TParametro;

implementation

{$R *.dfm}

uses UClassNotaFiscalEmitida, UDMNFCe;

procedure TFrmPesquisaNFCeItem.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmPesquisaNFCeItem.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
    ModalResult := mrOk;
    vPodeFechar := True;
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TFrmPesquisaNFCeItem.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmPesquisaNFCeItem.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TFrmPesquisaNFCeItem.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
end;

end.
