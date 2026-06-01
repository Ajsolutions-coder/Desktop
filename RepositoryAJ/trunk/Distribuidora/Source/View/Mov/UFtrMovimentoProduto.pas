unit UFtrMovimentoProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Mask,
  JvExMask, JvToolEdit, cxTextEdit, JvExStdCtrls, JvCombobox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrMovimentoProduto = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigoPedido: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    pnl3: TPanel;
    grpProduto: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtNomeProduto: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmFtrMovimentoProduto: TFrmFtrMovimentoProduto;
  vStatus, vCliente, vProduto, vFornecedor, vCodigo, vTipo: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassMovimentoProduto, UClassGlobal;

{$R *.dfm}

procedure TFrmFtrMovimentoProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrMovimentoProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassMovimentoProduto.FiltrarQueryMovimentoProduto(vStatus, vCodigo, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
    MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovimentoProduto.CarregarDadosCliente;
begin

end;

procedure TFrmFtrMovimentoProduto.CarregarDadosProduto;
begin

end;

procedure TFrmFtrMovimentoProduto.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
end;

procedure TFrmFtrMovimentoProduto.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vCliente         := EmptyStr;
  vFornecedor      := EmptyStr;
  vProduto         := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'C';
  end;

//  if (edtPedidoCliente.Text <> EmptyStr) then
//    vPedidoCliente := edtPedidoCliente.Text;
//
//  if (edtPedidoVendedor.Text <> EmptyStr) then
//    vPedidoVendedor := edtPedidoVendedor.Text;

  if (edtCodigo.Text <> EmptyStr) then
    vCodigo := edtCodigo.Text;

//  case cbbData.ItemIndex of
//    0 : vTipoData := 'EMISSAO';
//    1 : vTipoData := 'ENTREGA';
//    2 : vTipoData := 'FATURAMENTO';
//  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

//  if (edtCodigoCliente.Text <> EmptyStr) then
//    vCliente := edtCodigoCliente.Text;
//
//  if (edtCodigoVendedor.Text <> EmptyStr) then
//    vVendedor := edtCodigoVendedor.Text;
//
//  if (edtCodigoFormaPgto.Text <> EmptyStr) then
//    vFormaPagto := edtCodigoFormaPgto.Text;
//
//  case cbbTipoFrete.ItemIndex of
//    0 : vTipoFrete := EmptyStr;
//    1 : vTipoFrete := '0';  //EMITENTE
//    2 : vTipoFrete := '1';  //DESTINATORIO
//    3 : vTipoFrete := '2';  //TERCEIROS
//    4 : vTipoFrete := '3';  //SEM FRETE
//  end;
//
//
//  if (edtCodigoProduto.Text <> EmptyStr) then
//    vProduto := edtCodigoProduto.Text;

end;

end.
