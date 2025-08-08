unit UManHistoricoCliente;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, cxCurrencyEdit, cxDBEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid;

type
  TFrmManHistoricoCliente = class(TFrmManPadrao)
    gpbRecebimentos: TGroupBox;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    dbedtRECEBIMENTOS_VENCIDOS: TcxDBCurrencyEdit;
    dbedtRECEBIMENTOS_BAIXADOS: TcxDBCurrencyEdit;
    dbedtRECEBIMENTOS_ABERTOS: TcxDBCurrencyEdit;
    pnlFiltro: TPanel;
    grp1: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    Label1: TLabel;
    dbedtQTD_REC_BAIXADOS: TcxDBCurrencyEdit;
    dbedtQTD_REC_VENCIDOS: TcxDBCurrencyEdit;
    dbedtQTD_REC_ABERTO: TcxDBCurrencyEdit;
    Label2: TLabel;
    Label3: TLabel;
    dbedtRECEBIMENTO_ABERTO_N: TcxDBCurrencyEdit;
    dbedtQTD_REC_ABERTO_N: TcxDBCurrencyEdit;
    Label4: TLabel;
    dbedtRECEBIMENTO_ABERTO_S: TcxDBCurrencyEdit;
    dbedtQTD_REC_ABERTO_S: TcxDBCurrencyEdit;
    Label5: TLabel;
    dbedtVALOR_TOTAL_RECEBIMENTOS: TcxDBCurrencyEdit;
    dbedtQTR_RECEBIMENTOS: TcxDBCurrencyEdit;
    Label6: TLabel;
    dbedtVALOR_PROROGADO: TcxDBCurrencyEdit;
    dbedtQTD_REC_PRORROGADO: TcxDBCurrencyEdit;
    Label7: TLabel;
    cxDBCurrencyEdit14: TcxDBCurrencyEdit;
    gpbCompras: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    dbedtVALOR_MAIOR_FATURA: TcxDBCurrencyEdit;
    dbedtVALOR_PRIMEIRA_FATURA: TcxDBCurrencyEdit;
    dbedtVALOR_ULTIMA_FATURA: TcxDBCurrencyEdit;
    dbedtVALOR_TOTAL_FATURA: TcxDBCurrencyEdit;
    dbedtQTD_TOTAL_FATURA: TcxDBCurrencyEdit;
    dbedtTOTAL_ULTIMO_MES: TcxDBCurrencyEdit;
    cxDBCurrencyEdit24: TcxDBCurrencyEdit;
    dbedtVALOR_MEDIO: TcxDBCurrencyEdit;
    dbedtTOTAL_ULTIMO_PEDIDO: TcxDBCurrencyEdit;
    Label18: TLabel;
    dbedtDT_MAIOR_FATURA: TcxDBDateEdit;
    dbedtDT_ULTIMA_FATURA: TcxDBDateEdit;
    dbedtDT_ULTIMO_PEDIDO: TcxDBDateEdit;
    GroupBox1: TGroupBox;
    Label17: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    dbedtCHR_DEV_VALOR: TcxDBCurrencyEdit;
    dbedtCHR_PRORROGADO_VALOR: TcxDBCurrencyEdit;
    dbedtCHR_BX_VALOR: TcxDBCurrencyEdit;
    dbedtCHR_PRORROGADO_QTDE: TcxDBCurrencyEdit;
    dbedtCHR_DEV_QTDE: TcxDBCurrencyEdit;
    dbedtCHR_BX_QTDE: TcxDBCurrencyEdit;
    dbedtCHR_ABERTO_VALOR: TcxDBCurrencyEdit;
    dbedtCHR_ABERTO_QTDE: TcxDBCurrencyEdit;
    dbedtCHR_TOTAL_VALOR: TcxDBCurrencyEdit;
    dbedtCHR_TOTAL_QTDE: TcxDBCurrencyEdit;
    GroupBox2: TGroupBox;
    dbedtDT_PRIMEIRA_FATURA: TcxDBDateEdit;
    Label32: TLabel;
    dbedtVALOR_PEDIDO: TcxDBCurrencyEdit;
    dbedtQTD_PEDIDO: TcxDBCurrencyEdit;
    cxgrdLimiteCredito: TcxGrid;
    cxgrdbtblvwLimiteCredito: TcxGridDBTableView;
    cxgrdbtblvwLimiteCreditoCLIL_EMPRESA: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoEMP_FANTASIA: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoCLIL_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoLIMITE_UTILIZADO: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoLIMITE_DISPONIVEL: TcxGridDBColumn;
    cxGridLevel8: TcxGridLevel;
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  FrmManHistoricoCliente: TFrmManHistoricoCliente;

implementation

uses
  UClassCliente, UntPesquisar, UClassGlobal, UDMCliente, UClassHistoricoCliente, UDMHistoricoCliente;

{$R *.dfm}

procedure TFrmManHistoricoCliente.btnFecharClick(Sender: TObject);
begin
  inherited;
  UClassHistoricoCliente.FecharHistorico();
  Self.Close;
end;

procedure TFrmManHistoricoCliente.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtNomeCliente.Clear;
      edtCodigoCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManHistoricoCliente.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cliente';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        UClassHistoricoCliente.AbrirHistorico(StrToInt(edtCodigoCliente.Text));
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHistoricoCliente.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
    UClassHistoricoCliente.AbrirHistorico(StrToInt(edtCodigoCliente.Text));
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHistoricoCliente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassHistoricoCliente.FecharHistorico();
end;

procedure TFrmManHistoricoCliente.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Visible := False;
  btnCancelar.Visible := False;
  btnFechar.Visible := True;
  edtCodigoCliente.SetFocus;
end;

end.
