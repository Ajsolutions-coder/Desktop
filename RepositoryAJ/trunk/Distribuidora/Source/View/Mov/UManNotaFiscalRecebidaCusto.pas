unit UManNotaFiscalRecebidaCusto;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,


  JvDBControls, cxDBEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManNotaFiscalRecebidaCusto = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRDC_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpUnidadePadrao: TGroupBox;
    lbl10: TLabel;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    lbl3: TLabel;
    dbedtPRDC_PRECO_CUSTO: TJvDBCalcEdit;
    lbl4: TLabel;
    dbedt2: TJvDBCalcEdit;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtPRDC_PRECO_VENDA_SUG: TJvDBCalcEdit;
    dbedtPRDC_PRECO_CUSTO_NOVO: TJvDBCalcEdit;
    dbedtPRDC_LUCRO_NOVO: TJvDBCalcEdit;
    lbl8: TLabel;
    dbedtPRDC_CUSTO_ADICIONAL: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtPRDC_CUSTO_ADICIONALExit(Sender: TObject);
    procedure dbedtPRDC_LUCRO_NOVOExit(Sender: TObject);
    procedure dbedtPRDC_PRECO_VENDA_SUGExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalRecebidaCusto: TFrmManNotaFiscalRecebidaCusto;

implementation

{$R *.dfm}

uses UDMNotaFiscalRecebida, UClassNotaFiscalRecebida, UClassGlobal;

procedure TFrmManNotaFiscalRecebidaCusto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
//    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
    UClassNotaFiscalRecebida.FinalizarCadastroCusto('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaCusto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
//    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
//      raise Exception.Create(mensagem);
//    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
//    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
    UClassNotaFiscalRecebida.FinalizarCadastroCusto('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaCusto.dbedtPRDC_CUSTO_ADICIONALExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularPrecoVendaProduto;
end;

procedure TFrmManNotaFiscalRecebidaCusto.dbedtPRDC_LUCRO_NOVOExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularPrecoVendaProduto;
end;

procedure TFrmManNotaFiscalRecebidaCusto.dbedtPRDC_PRECO_VENDA_SUGExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularLucroProduto;
end;

procedure TFrmManNotaFiscalRecebidaCusto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.IniciarProdutoCusto(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
    ParametroAbertura.pInteger02 := DMNotaFiscalRecebida.fdqryTB_PRODUTO_CUSTOPRDC_SEQUENCIA.AsInteger;
    if (Acao = 'A') then
      dbedtPRDC_CUSTO_ADICIONAL.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
