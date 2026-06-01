unit UCadConsultaConferenciaPedidoTablet;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans,
  dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, UDMRecepcaoPedido, UClassRecepcaoPedido, UClassGlobal,
  UDMConferePedidoTablet, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxUIAClasses,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxDateRanges, dxScrollbarAnnotations;

type
  TfrmConsultaConferenciaPedidoTablet = class(TForm)
    edtFiltro: TEdit;
    gridItens: TcxGrid;
    gridItensDBTableView1: TcxGridDBTableView;
    gridItensLevel1: TcxGridLevel;
    gridItensDBTableView1REPI_PRODUTO: TcxGridDBColumn;
    gridItensDBTableView1REPI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1REPI_QTDE_VENDIDA: TcxGridDBColumn;
    gridItensDBTableView1REPI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstyl1: TcxStyle;
    procedure edtFiltroChange(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure gridItensDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConsultaConferenciaPedidoTablet: TfrmConsultaConferenciaPedidoTablet;

implementation

{$R *.dfm}

procedure TfrmConsultaConferenciaPedidoTablet.edtFiltroChange(Sender: TObject);
var
  vCampo, vValor: string;
begin
  if (edtFiltro.Text >= 'A') and (edtFiltro.Text <= 'Z') then
    vCampo := 'prd_descricao'
  else
  if (edtFiltro.Text >= '00000000000000000000') and (edtFiltro.Text <= '999999999999999999999') then
    vCampo := 'prdc_cod_barras';


  vValor := edtFiltro.Text;
  UClassRecepcaoPedido.FiltrarQueryConsultaItemPedido(vCampo, vValor);
end;

procedure TfrmConsultaConferenciaPedidoTablet.edtFiltroKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) or (Key = VK_DOWN) then
    gridItens.SetFocus;
end;

procedure TfrmConsultaConferenciaPedidoTablet.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (key = vk_escape) then
    ModalResult := mrCancel;
end;

procedure TfrmConsultaConferenciaPedidoTablet.FormShow(Sender: TObject);
begin
  UClassRecepcaoPedido.AbrirQueryPesquisaItensPedido(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEMREPI_VENDEDOR.AsInteger,
                                                     DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEMREPI_RECEPCAO_PEDIDO.AsInteger);
end;

procedure TfrmConsultaConferenciaPedidoTablet.gridItensDBTableView1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    ModalResult := mrOk;
  end;
end;

end.
