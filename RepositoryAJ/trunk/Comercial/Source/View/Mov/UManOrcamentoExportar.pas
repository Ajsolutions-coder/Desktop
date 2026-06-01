unit UManOrcamentoExportar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxCurrencyEdit, cxDBEdit, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit,
  JvDBControls, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxCheckBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, cxButtons;

type
  TFrmManOrcamentoExportar = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    grpCabecalho: TGroupBox;
    lbl11: TLabel;
    lbl20: TLabel;
    lbl17: TLabel;
    lbl2: TLabel;
    dbedtORC_DT_EMISSAO: TJvDBDateEdit;
    dbedtORC_ID: TcxDBTextEdit;
    dbedtORC_CLIENTE: TJvDBComboEdit;
    edtRazaoCliente: TcxTextEdit;
    pnlProdutos: TPanel;
    grpProdutos: TGroupBox;
    pnl1: TPanel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    dbedtPEVI_PRODUTO: TcxDBTextEdit;
    dbedtPDV_ITEM_PROD_DESCRICAO: TcxDBTextEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbtblvwItensORCI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbtblvwItensORCI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensORCI_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensORCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensORCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensORCI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensORCI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwItensORCI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensORCI_IMPORTAR: TcxGridDBColumn;
    cxgrdbtblvwItensESTOQUE_NF: TcxGridDBColumn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbedtFC_TOTAL_EXPORTADO: TcxDBCurrencyEdit;
    dbedtORC_VALOR_TOTAL: TcxDBCurrencyEdit;
    btnDesmarcarNegativos: TBitBtn;
    Label3: TLabel;
    dbedtFC_QTDE_ITENS_EXPORTAR: TcxDBCurrencyEdit;
    cxgrdbclmnItensESTOQUE_PRODUTO: TcxGridDBColumn;
    btnEquilibrar: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure cxgrdbtblvwItensCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarNegativosClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxgrdbtblvwItensORCI_IMPORTARPropertiesChange(Sender: TObject);
    procedure btnEquilibrarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  FrmManOrcamentoExportar: TFrmManOrcamentoExportar;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento, UClassGlobal, UClassCliente;

procedure TFrmManOrcamentoExportar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    vPodeFechar := True;
    ModalResult := mrCancel;
    UClassOrcamento.FinalizarExportar('CON');
//    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamentoExportar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    vPodeFechar := True;
    ModalResult := mrOk;
    UClassOrcamento.FinalizarExportar('CON');
//    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamentoExportar.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.AlterarSelecaoItens('N');
    UClassOrcamento.CalcularValorExportado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamentoExportar.btnDesmarcarNegativosClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.AlterarSelecaoItens('-');
    UClassOrcamento.CalcularValorExportado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamentoExportar.btnEquilibrarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.AlterarSelecaoItens('N');
    UClassOrcamento.AlterarSelecaoItens('=');
    UClassOrcamento.CalcularValorExportado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamentoExportar.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.AlterarSelecaoItens('S');
    UClassOrcamento.CalcularValorExportado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamentoExportar.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtORC_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
  try
    edtRazaoCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManOrcamentoExportar.cxgrdbtblvwItensCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[10] <= 0)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManOrcamentoExportar.cxgrdbtblvwItensORCI_IMPORTARPropertiesChange(
  Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.CalcularValorExportado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrcamentoExportar.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  CanClose := vPodeFechar;
end;

procedure TFrmManOrcamentoExportar.FormShow(Sender: TObject);
begin
  inherited;
  try
    vPodeFechar := False;
    UClassOrcamento.IniciarExportar(ParametroAbertura);
    CarregarDadosCliente;
    UClassOrcamento.CalcularValorExportado;
    cxgrdItens.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
