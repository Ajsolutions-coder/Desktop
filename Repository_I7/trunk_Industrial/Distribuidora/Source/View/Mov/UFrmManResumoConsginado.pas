unit UFrmManResumoConsginado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, JvToolEdit, cxTextEdit, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxCurrencyEdit, cxDBEdit, JvBaseEdits, JvDBControls;

type
  TfrmManResumoConsginado = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    btnFiltrar: TBitBtn;
    grpFiltro: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    edtNomeVendedor: TcxTextEdit;
    edtCodVendedor: TJvComboEdit;
    edtCodNatureza: TJvComboEdit;
    lbl5: TLabel;
    edtNomeNatureza: TcxTextEdit;
    grpRestante: TGroupBox;
    pnl1: TPanel;
    lbl6: TLabel;
    edtPesquisarRestante: TcxTextEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdItensDBTableView1: TcxGridDBTableView;
    cxgrdItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdItensDBTableView1ESTOQUE_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_EMPRESA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_FRETE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_GRADE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESCONTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_ACRESCIMO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_FRETE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_COMISSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_UNITARIO_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_TOTAL_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_SELECIONADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESC_RATEADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_ACRESC_RATEADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_METRAGEM: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    cxgrdItensLevel1: TcxGridLevel;
    pnl2: TPanel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    dbedtCNS_VALOR_TOTAL1: TJvDBCalcEdit;
    edtdbCNS_VALOR_VENDIDO: TcxDBCurrencyEdit;
    dbedtCNS_VALOR_DEVOLVIDO1: TJvDBCalcEdit;
    cxgrdbclmnItensCODIGO: TcxGridDBColumn;
    cxgrdbclmnItensDESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensUNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensUNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensQTDE_CONSIG: TcxGridDBColumn;
    cxgrdbclmnItensVALOR_CONSIG: TcxGridDBColumn;
    cxgrdbclmnItensQTDE_DEV: TcxGridDBColumn;
    cxgrdbclmnItensVALOR_DEV: TcxGridDBColumn;
    cxgrdbclmnItensQTDE_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensVALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensREFERENCIA: TcxGridDBColumn;
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodVendedorButtonClick(Sender: TObject);
    procedure edtCodNaturezaButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosNatureza;

    var
      vVendedor, vNatureza: Integer;
      vDataInicial, vDataFinal: TDate;

  public
    { Public declarations }
  end;

var
  frmManResumoConsginado: TfrmManResumoConsginado;

implementation

uses
  UDMPedidoVenda, UDMBase, UClassGlobal, UClassPedidoVenda, UntPesquisar, UDMVendedor, UClassVendedor, UDMNaturezaOperacao, UClassNaturezaOperacao;

{$R *.dfm}

procedure TfrmManResumoConsginado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManResumoConsginado.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    if (vDataFinal <= 0) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
    end;
    if (vDataInicial > vDataFinal) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassPedidoVenda.RetornarProdutosConsignado(vVendedor, vNatureza, vDataInicial, vDataFinal);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManResumoConsginado.CarregarDadosNatureza;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  edtNomeNatureza.Clear;
  if (edtCodNatureza.Text = EmptyStr) then
    Exit;

  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtCodNatureza.Text));

  edtNomeNatureza.Text := vNaturezaOperacao.NopDescricaoNF;
  if (Acao = 'I') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      edtCodNatureza.Clear;
      edtNomeNatureza.Clear;
      edtCodNatureza.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      edtCodNatureza.Clear;
      edtNomeNatureza.Clear;
      edtCodNatureza.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
  end;
end;

procedure TfrmManResumoConsginado.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodVendedor.Text));
  try
    edtNomeVendedor.Text := vVendedor.VdrRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vVendedor.VdrId = 0) then
      begin
        edtCodVendedor.Clear;
        edtNomeVendedor.Clear;
        edtCodVendedor.SetFocus;
        raise Exception.Create('Vendedor informado não Existe');
      end;
      if (vVendedor.VdrStatus = 'I') then
      begin
        edtCodVendedor.Clear;
        edtNomeVendedor.Clear;
        edtCodVendedor.SetFocus;
        raise Exception.Create('Vendedor INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmManResumoConsginado.edtCodNaturezaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodNatureza.Text := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsString;
        CarregarDadosNatureza;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManResumoConsginado.edtCodVendedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManResumoConsginado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMPedidoVenda.fdqryLISTA_ITENS_RESTANTES.Close;
end;

procedure TfrmManResumoConsginado.FormShow(Sender: TObject);
begin
  inherited;
  edtCodVendedor.SetFocus;
end;

procedure TfrmManResumoConsginado.PreencherFiltros;
begin
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vVendedor := StrToIntDef(edtCodVendedor.Text, 0);
  vNatureza := StrToIntDef(edtCodNatureza.Text, 0);
end;

end.
