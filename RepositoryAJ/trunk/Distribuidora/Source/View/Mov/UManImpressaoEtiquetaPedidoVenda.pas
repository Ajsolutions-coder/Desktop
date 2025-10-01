unit UManImpressaoEtiquetaPedidoVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxCalc, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Vcl.StdCtrls, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer, cxTextEdit, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TfrmManImpressaoEtiquetaPedidoVenda = class(TFrmManPadrao)
    grpProdutos: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdItensDBTableView1: TcxGridDBTableView;
    cxgrdItensItens: TcxGridLevel;
    cxgrdItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA: TcxGridDBColumn;
    grpCabecalho: TGroupBox;
    btnFiltrarDados: TBitBtn;
    edtCodigo: TcxTextEdit;
    btnRepetirQtde: TBitBtn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA_CX: TcxGridDBColumn;
    cxstylrpstry1: TcxStyleRepository;
    cxstyl1: TcxStyle;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarDadosClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnRepetirQtdeClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETAPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA_CXPropertiesEditValueChanged(
      Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManImpressaoEtiquetaPedidoVenda: TfrmManImpressaoEtiquetaPedidoVenda;

implementation

uses
  UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, URelPedidoVendaEtiquetas;

{$R *.dfm}

procedure TfrmManImpressaoEtiquetaPedidoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  if (edtCodigo.Text = EmptyStr) then
  begin
    edtCodigo.SetFocus;
    raise Exception.Create('Informe o número do Pedido.');
  end;
  Application.CreateForm(TfrmRelPedidoVendaEtiquetas, frmRelPedidoVendaEtiquetas);
  try
    frmRelPedidoVendaEtiquetas.vPedidoVenda := StrToInt(edtCodigo.Text);
    frmRelPedidoVendaEtiquetas.ShowModal;
  finally
    frmRelPedidoVendaEtiquetas.Release;
  end;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.btnFiltrarDadosClick(
  Sender: TObject);
begin
  inherited;
  try
    if (edtCodigo.Text = EmptyStr) then
    begin
      edtCodigo.SetFocus;
      raise Exception.Create('Informe o número do Pedido.');
    end;
    UClassPedidoVenda.AbrirQueryListaItensEtiquetas(StrToInt(edtCodigo.Text));
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.btnRepetirQtdeClick(
  Sender: TObject);
begin
  inherited;
  try
    if (edtCodigo.Text = EmptyStr) then
    begin
      edtCodigo.SetFocus;
      raise Exception.Create('Informe o número do Pedido.');
    end;
    UClassPedidoVenda.AtualizarQuantidadeItemEtiqueta(StrToInt(edtCodigo.Text));
    UClassPedidoVenda.AtualizarQuantidadeItemEtiquetaCX(StrToInt(edtCodigo.Text));
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETAPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Post;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.cxgrdItensDBTableView1PEVI_QUANTIDADE_ETIQUETA_CXPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Post;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.FecharQueryListaItensEtiquetas;
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) then
    btnFiltrarDadosClick(Sender)
  else
  if (Key = VK_F3) then
    btnRepetirQtdeClick(Sender);
end;

procedure TfrmManImpressaoEtiquetaPedidoVenda.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigo.SetFocus;
end;

end.
