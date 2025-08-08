unit UMovNFCe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UClassGlobal, DB, UMovPadrao,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxGDIPlusClasses, Vcl.ExtCtrls, Vcl.StdCtrls,
  System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxButtons, Vcl.Buttons, cxImageComboBox, cxContainer, cxTextEdit,
  cxCurrencyEdit, cxDBEdit;

type
  TfrmMovNFCe = class(TFrmMovPadrao)
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    lbl2: TLabel;
    lblAberto: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    img2: TImage;
    lbl6: TLabel;
    img3: TImage;
    img1: TImage;
    lbl1: TLabel;
    btnRetransmitir: TBitBtn;
    gridItensDBTableViewCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_DT_EMISSAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_VENDEDOR: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_SUB_TOTAL: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_VALOR_DESCONTO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_VALOR_ACRESCIMO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PEV_QTDE_ITENS: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    grpTroco: TGroupBox;
    dbedtORC_VALOR_TROCO: TcxDBCurrencyEdit;
    N1: TMenuItem;
    CTRLCImportarVenda1: TMenuItem;
    CTRLIInutilizarNmeroNFCe1: TMenuItem;
    gridItensDBTableViewCadastroDBTableView1PEV_ID_ORIGEM: TcxGridDBColumn;
    procedure btnStatusClick(Sender: TObject);
    procedure btnRetransmitirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure CTRLCImportarVenda1Click(Sender: TObject);
    procedure CTRLIInutilizarNmeroNFCe1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioFaturamento();
    procedure AbrirFormularioNota();
    procedure AbrirFormularioOrcamento();
    procedure TransmitirNFCe(pIdOrcamento: Integer; pImportado: string = 'N');
    procedure ExportarOrcamentoPedidoVenda(pAbertura: TParametro);
    procedure ImportarOrcamento();
    procedure MostrarMensagem(pMensagem: string);
    procedure InutilizarNumeroNFCe();
    procedure CancelarPedidoOrcamento();

  public
    { Public declarations }
    var
      pIdOrcamento: Integer;
  end;

var
  frmMovNFCe: TfrmMovNFCe;
  vNotaPreenchida, vComponenteConfigurado, vStatusVerificado: Boolean;

implementation

uses
  ULoadingNFe, UDMPedidoVenda, UManPedidoVendaConfig, UManPedidoVendaFat, UManPedidoVendaImprimir, UMovPedidoVenda, UClassPedidoVenda, UClassNotaFiscalEmitida, UDMNotaFiscalEmitida, UClassRegistroUtilizado, UClassBoleto, UDMBase, UManOrcamento, UClassOrcamento, UDMOrcamento, UManNotaFiscalEmitida, UFrmManVendaNFCe, UFrmProdutoNaoCadastrado, UManNotaFiscalInutilizada, UFtrOrcamento, UFtrNFCe;

{$R *.dfm}

procedure TfrmMovNFCe.AbrirFormularioFaturamento;
var
  vStatusNF: string;
  vPedidoVenda: TParametro;
begin
  //agora vamos faturar
  try
    vPedidoVenda.pInteger01 := DMPedidoVenda.fdqryLISTA_NFCEPEV_ID.AsInteger;
    UClassPedidoVenda.IniciarCadastro('F', vPedidoVenda);
    FrmManPedidoVendaFat := TFrmManPedidoVendaFat.Create(nil, 'F', vPedidoVenda);
    FrmManPedidoVendaFat.btnCalcularNFClick(nil);
    UClassPedidoVenda.FinalizarCadastro('CON', 'F');;
  finally
    FrmManPedidoVendaFat.Release;
  end;
  DMPedidoVenda.fdqryLISTA_NFCE.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovNFCe.AbrirFormularioManutencao;
begin
  if (DMPedidoVenda.fdqryLISTA_NFCE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (DMPedidoVenda.fdqryLISTA_NFCENF_NUMERO.AsString = EmptyStr) then
    Exit;

  if (vAcaoManutencao <> 'V') then
  begin
    if (DMPedidoVenda.fdqryLISTA_NFCENF_STATUS.AsString = 'T') and not(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCALNF_MODELO.AsString = '01') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status TRANSMITIDA.');

    if (DMPedidoVenda.fdqryLISTA_NFCENF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status ENVIADA POR EMAIL.');

    if (DMPedidoVenda.fdqryLISTA_NFCENF_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status CANCELADA.');
  end;

  try
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_NFCEPEV_NOTA_FISCAL.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMPedidoVenda.fdqryLISTA_NFCE.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovNFCe.AbrirFormularioNota;
begin
  if (DMPedidoVenda.fdqryLISTA_NFCE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_NFCEPEV_NOTA_FISCAL.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'NFE', ParametroAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMPedidoVenda.fdqryLISTA_NFCE.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovNFCe.AbrirFormularioOrcamento;
begin
  try
    pIdOrcamento := 0;
    try
      ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_NFCEPEV_ID_ORIGEM.AsInteger;
      ParametroAbertura.pString01 := 'N';
      FrmManOrcamento := TFrmManOrcamento.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManOrcamento.ShowModal;
    finally
      FrmManOrcamento.Release;
    end;
    //Atualizo o formulario
    Self.Refresh;
    //Se deu tudo certo emite o NFC-e
    TransmitirNFCe(pIdOrcamento);
    //Atualizo a tabela
    DMPedidoVenda.fdqryLISTA_NFCE.Refresh;
    //Coloco no primeiro registro
    if (DMPedidoVenda.fdqryLISTA_NFCE.RecordCount > 0) then
      DMPedidoVenda.fdqryLISTA_NFCE.First;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmMovNFCe.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovNFCe.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  //UClassPedidoVenda.CarregarConfigNFCe;
end;

procedure TfrmMovNFCe.btnRetransmitirClick(Sender: TObject);
var
  vStatusAnt: string;
begin
  inherited;
  try
    //Salvo o status para poder cancelar
    vStatusAnt := DMPedidoVenda.fdqryLISTA_NFCENF_STATUS.AsString;

    if (DMPedidoVenda.fdqryLISTA_NFCENF_STATUS.AsString = 'C') then
      raise Exception.Create('NFC-e Cancelada.');

    if (DMPedidoVenda.fdqryLISTA_NFCENF_NUMERO.AsInteger > 0) then
      AbrirFormularioNota
    else
      AbrirFormularioFaturamento;

    if (vStatusAnt <> DMPedidoVenda.fdqryLISTA_NFCENF_STATUS.AsString) then
    begin
      if (DMPedidoVenda.fdqryLISTA_NFCENF_STATUS.AsString = 'C') then
        CancelarPedidoOrcamento;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmMovNFCe.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrNFCe.ShowModal;
end;

procedure TfrmMovNFCe.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_NFCEPEV_NOTA_FISCAL.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'NFE', ParametroAbertura);
    UClassNotaFiscalEmitida.IniciarCadastro('V', ParametroAbertura);
    FrmManNotaFiscalEmitida.btnImprimirClick(Self);
  finally
    UClassNotaFiscalEmitida.FinalizarCadastro('V', 'CON');
    FrmManNotaFiscalEmitida.Release;
  end;
end;

procedure TfrmMovNFCe.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_PEDIDO_VENDA', 'pev_empresa');
    AbrirFormularioOrcamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovNFCe.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo, True));
    finally
      vStatusVerificado := True;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      lblStatus.Caption := 'INATIVO OU INOPERANTE';
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmMovNFCe.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovNFCe.CancelarPedidoOrcamento;
begin
//   UClassOrcamento.CancelarOrcamentoNFCe(DMPedidoVenda.fdqryLISTA_NFCEPEV_ID_ORIGEM.AsInteger);
//   UClassPedidoVenda.CancelarOrcamentoNFCe(DMPedidoVenda.fdqryLISTA_NFCEPEV_ID_ORIGEM.AsInteger);
end;

procedure TfrmMovNFCe.CTRLCImportarVenda1Click(Sender: TObject);
begin
  inherited;
  ImportarOrcamento;
end;

procedure TfrmMovNFCe.CTRLIInutilizarNmeroNFCe1Click(Sender: TObject);
begin
  inherited;
  InutilizarNumeroNFCe;
end;

procedure TfrmMovNFCe.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  //btnFaturar.Enabled :=  (Permissao.pAlterar = 'S') and ((DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString = 'G'));
  btnAlterar.Enabled :=  (Permissao.pAlterar = 'S') and (DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString = 'O') or (DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString = 'F') or (DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString = 'B');
  btnCancelar.Enabled := (Permissao.pCancelar = 'S') and (DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString <> 'C') and (DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString <> 'G');

  if (DMPedidoVenda.fdqryLISTA_NFCEPEV_STATUS.AsString = 'F') then
    btnCancelar.Caption := 'Cancelar Fatura'
  else
    btnCancelar.Caption := 'Cancelar Pedido';
end;

procedure TfrmMovNFCe.ExportarOrcamentoPedidoVenda(pAbertura: TParametro);
var
  vAcaoPedido, vAcaoitem: string;
  vAberturaItem, vPedidoVenda: TParametro;
  vNumeroPedido, vNumeroOrc: Integer;
begin
  try
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_PEDIDO_VENDA.AsInteger > 0) then
      vAcaoPedido := 'A'
    else
      vAcaoPedido := 'I';

    //Seleciona todos os itens do orçamento
    vNumeroOrc := pAbertura.pInteger01;
    UClassOrcamento.AlterarSelecaoItensNFCe(vNumeroOrc);

    //Inicio um novo pedido
    pAbertura.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_PEDIDO_VENDA.AsInteger;
    UClassPedidoVenda.IniciarCadastro(vAcaoPedido, pAbertura);

    //Pego o número do pedido gerado
    vPedidoVenda.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO.AsInteger := TGlobal.GetInstance.EmpnCodNatOperNFCe;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString := 'NFCE';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID_ORIGEM.AsInteger := vNumeroOrc;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA.AsDateTime :=  getDate;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_AJUSTE.AsCurrency := 100;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_IMPORTADO.AsString := pAbertura.pString01;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger := DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF.AsString := 'T';
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE.AsInteger := 9;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO.AsString := 'V';

    UClassOrcamento.AbrirQueryExportarItens(vNumeroOrc);

    if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.RecordCount > 0) then
    begin
      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.First;

      while not(DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Eof) do
      begin
        if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR.AsString = 'S') then
        begin
          vAcaoitem := 'I';
          vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
          vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
          UClassPedidoVenda.IniciarCadastroItem(vAcaoitem, vAberturaItem);

          if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ORIGEM.AsString = 'NFCE') then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_STATUS.AsString := 'A';

          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger         := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_APLICA_DESCONTO.AsString  := 'S';
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString         := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_UNIDADE.AsString;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCRICAO.AsString        := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMPRD_DESCRICAO.AsString;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString     := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMPRD_TIPO_PRODUTO.AsString;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency     := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsCurrency := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger           := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_GRADE.AsInteger;

          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_DESCONTO.AsString    := 'T';

          if ((DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency +
               DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency) > 0)
          then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_DESCONTO.AsCurrency       := (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency -
                                                                                     (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_DESCONTO.AsCurrency +
                                                                                      DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO.AsCurrency));

          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_TIPO_ACRESCIMO.AsString   := 'T';

          if ((DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency +
               DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsCurrency) > 0)
          then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency       := (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency +
                                                                                      (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency +
                                                                                       DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO.AsCurrency));

          if (DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO.AsCurrency > 0) then
            DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO.AsCurrency      := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsCurrency;

          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_COMISSAO.AsCurrency       := 0;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsCurrency   := DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency;

          UClassPedidoVenda.CalcularValorPedidoItem(vAcaoitem);
          UClassPedidoVenda.FinalizarCadastroItem('CON', vAcaoitem);
        end;

        DMOrcamento.fdqryEXPORTAR_ORCAMENTO_ITEM.Next;
      end;
    end;

    UClassPedidoVenda.AbrirQueryListaItens(vPedidoVenda);
    UClassPedidoVenda.CalcularValorPedidoVenda(vAcaoPedido);
    UClassPedidoVenda.FinalizarCadastro('CON', vAcaoPedido);

    //Atualizo a tabela
    Self.Refresh;

    //Pedido gerado com sucesso
    //agora vamos faturar
    try
      UClassPedidoVenda.IniciarCadastro('F', vPedidoVenda);
      FrmManPedidoVendaFat := TFrmManPedidoVendaFat.Create(nil, 'F', vPedidoVenda);
      FrmManPedidoVendaFat.btnCalcularNFClick(nil);
      UClassPedidoVenda.FinalizarCadastro('CON', 'F');;
    finally
      FrmManPedidoVendaFat.Release;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovNFCe.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.FecharQueryListaNFCe();
//  UClassPedidoVenda.FecharQueryConfNFCe;
  DMPedidoVenda.fdqryLISTA_NFCE.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrNFCe);
  FrmMovNFCe.Release;
  FrmMovNFCe := nil;
end;

procedure TfrmMovNFCe.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Tecla [CTRL+I] - Importar Orçamento
  if ((Shift = [ssCtrl]) and (Key = Ord('C'))) then
  begin
    ImportarOrcamento;
    Exit;
  end;

  //Tecla [CTRL+I] - Importar Orçamento
  if ((Shift = [ssCtrl]) and (Key = Ord('I'))) then
  begin
    InutilizarNumeroNFCe;
    Exit;
  end;

  //Tecla F9
  if (Key = VK_F9) and (btnRetransmitir.Enabled) then
  begin
    btnRetransmitir.Click;
  end;
end;

procedure TfrmMovNFCe.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_NFCe';
  inherited;
  Self.Height := 710;
  Self.Width := 1140;
  vComponenteConfigurado := False;
  // Guarda Sql Query
  SqlPadrao := DMPedidoVenda.fdqryLISTA_NFCE.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrNFCe, FrmFtrNFCe);
  // Abrir a Query que apresenta os dados no GRID
  UClassPedidoVenda.FecharQueryListaNFCe;
  UClassPedidoVenda.AbrirQueryListaNFCe();
  cxgrdcadastro.SetFocus;
  //Verifico disponibilidade do sefaz
  btnStatusClick(Self);

  //Carrogo as configurações
  //UClassPedidoVenda.CarregarConfigNFCe;

   // Carrego configuração do Orçamento
  UClassOrcamento.CarregarConfiguracaoECF;
end;

procedure TfrmMovNFCe.ImportarOrcamento;
begin
  try
    Application.CreateForm(TfrmManVendaNFCe, frmManVendaNFCe);
    try
      if (frmManVendaNFCe.ShowModal = mrOk) then
      begin
        if (frmManVendaNFCe.vIDOrcamento > 0) then
          TransmitirNFCe(frmManVendaNFCe.vIDOrcamento, 'S');
      end;
    finally
      FreeAndNil(frmManVendaNFCe);
    end
  except
    raise Exception.Create('Erro ao importar a Mesa/Comanda.');
  end;
end;

procedure TfrmMovNFCe.InutilizarNumeroNFCe;
begin
  try
    ParametroAbertura.pString01 := 'NFCE';
    ParametroAbertura.pInteger02 := DMPedidoVenda.fdqryTB_NFCE_CONFNFCEC_SERIE.AsInteger;
    FrmManNotaFiscalInutilizada := TFrmManNotaFiscalInutilizada.Create(Self, 'A', ParametroAbertura);
    FrmManNotaFiscalInutilizada.ShowModal;
  finally
    ParametroAbertura.pString01 := EmptyStr;
    ParametroAbertura.pInteger02 := 0;
    FrmManNotaFiscalInutilizada.Release;
  end;
end;

procedure TfrmMovNFCe.MostrarMensagem(pMensagem: string);
begin
  Application.CreateForm(TFrmProdutoNaoCadastrado, FrmProdutoNaoCadastrado);
  try
    FrmProdutoNaoCadastrado.vDescricao := pMensagem;
    FrmProdutoNaoCadastrado.ShowModal;
  finally
    FreeAndNil(FrmProdutoNaoCadastrado);
  end;
end;

procedure TfrmMovNFCe.TransmitirNFCe(pIdOrcamento: Integer; pImportado: string = 'N');
var
  pAbertura: TParametro;
begin
  try
    pAbertura.pInteger01 := pIdOrcamento;
    pAbertura.pString01 := pImportado;
    UClassOrcamento.AbrirQuery(pAbertura);
    if (DMOrcamento.fdqryTB_ORCAMENTO.RecordCount > 0) then
    begin
      //Só ativos
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'C') then
        ExportarOrcamentoPedidoVenda(pAbertura);
    end
    else
      MostrarMensagem('Nenhum registro encontrado.');
  finally
    DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Close;
    DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Close;
    DMOrcamento.fdqryTB_ORCAMENTO.Close;
  end;
end;

end.


