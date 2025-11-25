unit UManPedidoCompraCusto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans,
  dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, cxTextEdit, cxDBEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManPedidoCompraCusto = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtPRDC_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    dbedtPRDC_PRECO_CUSTO: TJvDBCalcEdit;
    dbedt2: TJvDBCalcEdit;
    grpUnidadePadrao: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtPRDC_PRECO_VENDA_SUG: TJvDBCalcEdit;
    dbedtPRDC_PRECO_CUSTO_NOVO: TJvDBCalcEdit;
    dbedtPRDC_LUCRO_NOVO: TJvDBCalcEdit;
    dbedtPRDC_CUSTO_ADICIONAL: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPRDC_CUSTO_ADICIONALExit(Sender: TObject);
    procedure dbedtPRDC_LUCRO_NOVOExit(Sender: TObject);
    procedure dbedtPRDC_PRECO_VENDA_SUGExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManPedidoCompraCusto: TfrmManPedidoCompraCusto;

implementation

uses
  UDMPedidoCompra, UClassGlobal, UClassPedidoCompra;

{$R *.dfm}

procedure TfrmManPedidoCompraCusto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.FinalizarCadastroCusto('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoCompraCusto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.FinalizarCadastroCusto('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoCompraCusto.dbedtPRDC_CUSTO_ADICIONALExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularPrecoVendaProduto;
end;

procedure TfrmManPedidoCompraCusto.dbedtPRDC_LUCRO_NOVOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularPrecoVendaProduto;
end;

procedure TfrmManPedidoCompraCusto.dbedtPRDC_PRECO_VENDA_SUGExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularLucroProduto;
end;

procedure TfrmManPedidoCompraCusto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.IniciarProdutoCusto(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
    ParametroAbertura.pInteger02 := DMPedidoCompra.fdqryTB_PRODUTO_CUSTOPRDC_SEQUENCIA.AsInteger;
    if (Acao = 'A') then
      dbedtPRDC_CUSTO_ADICIONAL.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
