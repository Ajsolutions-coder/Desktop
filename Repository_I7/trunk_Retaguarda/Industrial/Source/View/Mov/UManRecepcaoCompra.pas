unit UManRecepcaoCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, UDMRecepcaoCompra, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxTextEdit, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, JvToolEdit, Vcl.Mask, JvExMask, JvBaseEdits, cxCurrencyEdit,
  cxDBEdit, cxGridLevel, cxGridCustomView, cxGrid, UClassGlobal,
  UClassRecepcaoCompra, UManRecepcaoCompraItem, UManRecepcaoPedidoItem,
  UClassFornecedor, UntPesquisar, UDMFornecedor, cxImageComboBox, cxCheckBox,
  UManPagamento, UManRecepcaoCompraCusto, UManProdLigacao, UClassAuditoria,
  dxGDIPlusClasses;

type
  TFrmManRecepcaoCompra = class(TFrmManPadrao)
    grpProdutos: TGroupBox;
    pnlTituloItens: TPanel;
    dbedtRCOI_PRODUTO: TcxDBTextEdit;
    dbedtRCOI_DESCRICAO: TcxDBTextEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    Label9: TLabel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    dbedtRCOM_VALOR: TcxDBCurrencyEdit;
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl6: TLabel;
    lbl3: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    lbl17: TLabel;
    lbl12: TLabel;
    dbedtRCOM_DT_EMISSAO: TJvDBDateEdit;
    dbcbbRCOM_STATUS: TJvDBComboBox;
    dbedtRCOM_ID: TcxDBTextEdit;
    dbedtRCOM_DT_RECEBIMENTO: TJvDBDateEdit;
    dbedtRCOM_FORNECEDOR: TJvDBComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    dbedtRCOM_PEDIDO_COMPRA: TcxDBTextEdit;
    cxgrdbtblvwItensRCOI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_PEDIDO_COMPRA: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_SEQ_PEDIDO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_CAIXA_MASTER: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensPDCI_QTDE_RECEBIDA: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_UNIDADE: TcxGridDBColumn;
    Label1: TLabel;
    dbedtRCOM_VALOR_IPI: TcxDBCurrencyEdit;
    Label2: TLabel;
    dbedtRCOM_VALOR_ST: TcxDBCurrencyEdit;
    Label3: TLabel;
    dbedtRCOM_SUB_TOTAL: TcxDBCurrencyEdit;
    cxgrdbtblvwItensRCOI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_VALOR_IPI: TcxGridDBColumn;
    cxgrdbtblvwItensRCOI_VALOR_ST: TcxGridDBColumn;
    tsFinanceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    pnlNFeCabecalho: TPanel;
    cxgrdPagamentos: TcxGrid;
    cxgrdbtblvwPagamentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwPagamentosDBTableView1PARCELA: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdPagamentosLevel1: TcxGridLevel;
    pnlControleRecebimentos: TPanel;
    Label5: TLabel;
    btnIncluirPag: TBitBtn;
    btnAlterarPag: TBitBtn;
    btnExcluirPag: TBitBtn;
    btnVisualizarPag: TBitBtn;
    dbedtFC_TOTAL_PAGAR: TcxDBCurrencyEdit;
    tsCusto: TTabSheet;
    pnl1: TPanel;
    cxgrdCustoProdutos: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmnPRDC_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvw2PRDC_GONDOLA: TcxGridDBColumn;
    cxgrdbtblvw2PRD_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_NOTA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_CUSTO_ADICIONAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO_NOVO: TcxGridDBColumn;
    cxgrdbtblvw2PRDC_PRECO_CUSTO_TOTAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnl3: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    btnAlterarCusto: TBitBtn;
    btnVisualizarCusto: TBitBtn;
    dbedtRCOM_TOTAL_CUSTO: TcxDBCurrencyEdit;
    btnAtualizarCustos: TBitBtn;
    dbedtRCOM_CUSTO_ADICIONAL: TJvDBCalcEdit;
    btnLigacao: TBitBtn;
    btnRefazerCustos: TBitBtn;
    dbedtRCOM_TOTAL_CUSTO_RECEBIDO: TcxDBCurrencyEdit;
    pnl2: TPanel;
    dbedtPRDC_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    btnLancarCustos: TBitBtn;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label4: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    Label13: TLabel;
    dbedtRCOM_NOTA_FISCAL: TcxDBTextEdit;
    btnImportarPedido: TBitBtn;
    BalloonHint1: TBalloonHint;
    cxgrdbtblvwItensRCOI_QTDE_ESTOQUE: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtRCOM_FORNECEDORExit(Sender: TObject);
    procedure dbedtRCOM_FORNECEDORButtonClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnVisualizarPagClick(Sender: TObject);
    procedure btnIncluirPagClick(Sender: TObject);
    procedure btnAlterarPagClick(Sender: TObject);
    procedure btnExcluirPagClick(Sender: TObject);
    procedure btnLancarCustosClick(Sender: TObject);
    procedure btnVisualizarCustoClick(Sender: TObject);
    procedure btnAlterarCustoClick(Sender: TObject);
    procedure btnLigacaoClick(Sender: TObject);
    procedure btnRefazerCustosClick(Sender: TObject);
    procedure btnAtualizarCustosClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure dbedtRCOM_CUSTO_ADICIONALExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure cxgrdbclmnPRDC_SELECIONADOPropertiesChange(Sender: TObject);
    procedure btnImportarPedidoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure AbrirFormularioManutencaoItem(pAcaoItem: String);
    procedure AbrirFormularioManutencapPag(pAcaoPag: String);
    procedure CarregarDadosFornecedor;
    procedure AbrirFormularioManutencaoCusto(pAcao: string);
  public
    { Public declarations }
  end;

var
  FrmManRecepcaoCompra: TFrmManRecepcaoCompra;
  vHint: THintWindow;

implementation

{$R *.dfm}

{ TFrmManRecepcaoCompra }

procedure TFrmManRecepcaoCompra.AbrirFormularioManutencaoCusto(pAcao: string);
var
  ParametroCusto: TParametro;
begin
  if (DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    ParametroCusto.pInteger01 := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_PRODUTO.AsInteger;
    ParametroCusto.pInteger02 := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SEQUENCIA.AsInteger;
    FrmManRecepcaoCompraCusto := TFrmManRecepcaoCompraCusto.Create(Self, pAcao, ParametroCusto);
    FrmManRecepcaoCompraCusto.ShowModal;
  finally
    FrmManRecepcaoCompraCusto.Release;
  end;
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  UClassRecepcaoCompra.CalcularValorRecepcaoCompra(Acao);
  cxgrdCustoProdutos.SetFocus;
end;

procedure TFrmManRecepcaoCompra.AbrirFormularioManutencaoItem(pAcaoItem: String);
var
  vAberturaItem: TParametro;
begin
  if (DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.RecordCount = 0) and (pAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
    vAberturaItem.pInteger02 := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMRCOI_SEQUENCIA.AsInteger;
    FrmManRecepcaoCompraItem := TFrmManRecepcaoCompraItem.Create(Self, pAcaoItem, vAberturaItem);
    FrmManRecepcaoCompraItem.ShowModal;
  finally
    FrmManRecepcaoCompraItem.Release;
  end;
  DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Refresh;

  if (pAcaoItem = 'I') then
    DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Last;

  UClassRecepcaoCompra.CalcularValorRecepcaoCompra(Acao);
  cxgrdItens.SetFocus;
end;

procedure TFrmManRecepcaoCompra.AbrirFormularioManutencapPag(pAcaoPag: String);
var
  ParametroPagamento: TParametro;
begin
  if (DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (pAcaoPag <> 'I') then
    Exit;
  try
    ParametroPagamento.pInteger01 := DMRecepcaoCompra.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
    ParametroPagamento.pInteger02 := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsInteger;
    ParametroPagamento.pString01  := 'REC.COMPRA';
    ParametroPagamento.pInteger03 := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
    ParametroPagamento.pInteger04 := 0;

    ParametroPagamento.pInteger06 := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMPDC_PEDIDO_FORN.AsInteger;
    ParametroPagamento.pData01    := DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEMPDC_DT_EMISSAO.AsDateTime;

    FrmManPagamento := TFrmManPagamento.Create(Self, pAcaoPag, ParametroPagamento);
    FrmManPagamento.ShowModal;
  finally
    FreeAndNil(FrmManPagamento);
  end;
  DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.Refresh;
  // Calcular valor da NF
  UClassRecepcaoCompra.CalcularValorRecepcaoCompra(Acao);

  cxgrdPagamentos.SetFocus;
end;

procedure TFrmManRecepcaoCompra.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    //tsDadosPrincipais
    btnIncluirItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnAlterarItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnLancarCustos.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');

//    btnLancarFinanceiro.Visible := (Acao = 'R');
//    btnLancarCustos2.Visible := (Acao = 'R');// or (Acao = 'N');
//    btnReceberTudo.Visible := (Acao = 'R');// or (Acao = 'N');
    dbedtRCOM_CUSTO_ADICIONAL.Enabled := (Acao = 'R') or (Acao = 'N');

    btnMarcar.Enabled := (Acao = 'R') or (Acao = 'N');
    btnDesmarcar.Enabled := (Acao = 'R') or (Acao = 'N');

    pgcManutencao.ActivePage := tsDadosPrincipais;

    //tsFinanceiro
    btnIncluirPag.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnAlterarPag.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnExcluirPag.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');

    //tsCustos
    btnAlterarCusto.Enabled    := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnLigacao.Enabled         := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnRefazerCustos.Enabled   := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');
    btnAtualizarCustos.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N');

    CarregarDadosFornecedor;

    if (Acao = 'I') then
      dbedtRCOM_FORNECEDOR.SetFocus
    else
    if (Acao = 'A') then
      cxgrdItens.SetFocus
    else
    if (Acao = 'R') or (Acao = 'N') then
    begin
      //tsDadosPrincipais
      btnIncluirItem.Enabled          := False;
//      btnAlterarItem.Enabled          := False;
      btnExcluirItem.Enabled          := False;

      dbedtRCOM_FORNECEDOR.Enabled     := False;
      dbedtRCOM_DT_RECEBIMENTO.Enabled := True;
      dbedtRCOM_DT_RECEBIMENTO.SetFocus;
    end;
  end
  else
  if (pSituacao = 'ITEM') then
  begin
    grpCabecalho.Enabled   := False;
    cxgrdItens.SetFocus
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    tsFinanceiro.TabVisible  := True;

    pnlDadosPrincipais.Enabled := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
    cxgrdPagamentos.SetFocus;
  end
  else
  if (pSituacao = 'CUSTOS') then
  begin
    tsCusto.TabVisible := (Acao = 'R');
    pgcManutencao.ActivePage := tsCusto;
    btnConfirmar.Enabled := True;
  end;
end;

procedure TFrmManRecepcaoCompra.btnAlterarCustoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoCusto('A');
end;

procedure TFrmManRecepcaoCompra.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoItem('A');
end;

procedure TFrmManRecepcaoCompra.btnAlterarPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencapPag('A');
end;

procedure TFrmManRecepcaoCompra.btnAtualizarCustosClick(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoCompra.AtualizarCustoProdutos();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassRecepcaoCompra.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'R') or (Acao = 'N')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Tem certeza que deseja excluir Recepção de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Recepção de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;

    if (Acao = 'C') then
    begin
      if (MessageDlg('Tem certeza que deseja cancelar o Pedido de Compra?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    end;

    UClassRecepcaoCompra.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoCompra.MarcarDesmarcarCustos('N');
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoItem('E');
end;

procedure TFrmManRecepcaoCompra.btnExcluirPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencapPag('E');
end;

procedure TFrmManRecepcaoCompra.btnImportarPedidoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.RecordCount > 0) then
      raise Exception.Create('Já existem itens na recepção do pedido, não é possível importar pedido de compra.');

    FrmPesquisar := TFrmPesquisar.Create(Self, UClassRecepcaoCompra.RetornaQueryPesquisa, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pedidos Compra';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_PEDIDO_COMPRA.AsInteger := DMRecepcaoCompra.fdqryPESQUISA_PEDIDO_COMPRAPDC_ID.AsInteger;
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsInteger := DMRecepcaoCompra.fdqryPESQUISA_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger;
        CarregarDadosFornecedor;
        UClassRecepcaoCompra.ImportarPedidoCompra(DMRecepcaoCompra.fdqryPESQUISA_PEDIDO_COMPRAPDC_ID.AsInteger);
        DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.Refresh;
        DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.First;
      end;
    finally
      FrmPesquisar.Release;
      DMRecepcaoCompra.fdqryPESQUISA_PEDIDO_COMPRA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoItem('I');
end;

procedure TFrmManRecepcaoCompra.btnIncluirPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencapPag('I');
end;

procedure TFrmManRecepcaoCompra.btnLancarCustosClick(Sender: TObject);
begin
  inherited;
  UClassRecepcaoCompra.IncluirCustoProdutos();
  DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  UClassRecepcaoCompra.CalcularValorRecepcaoCompra(Acao);
  AjustarControlesTela('CUSTOS');
  tsCusto.tabvisible := true;
end;

procedure TFrmManRecepcaoCompra.btnLigacaoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0))then
      Exit;
    vAberturaLigacao.pInteger01 := DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger;
    try
      FrmManProdLigacao := TFrmManProdLigacao.Create(Self, 'A', vAberturaLigacao);
      FrmManProdLigacao.ShowModal;
    finally
      FrmManProdLigacao.Release;
    end;
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  finally
    cxgrdCustoProdutos.SetFocus;
  end;
end;

procedure TFrmManRecepcaoCompra.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoCompra.MarcarDesmarcarCustos('S');
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.btnRefazerCustosClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Os custos serão incluídos novamente e as alterações descartadas.' + sLineBreak+ 'Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      vHint := TGlobal.GetInstance.MensagemAviso('INCLUÍNDO CUSTOS...', 0);
      try
        tsCusto.tabvisible := true;
        UClassRecepcaoCompra.IncluirCustoProdutos();
        DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
        UClassRecepcaoCompra.CalcularValorRecepcaoCompra(Acao);
      finally
        FreeAndNil(vHint);
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.btnVisualizarCustoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoCusto('V');
end;

procedure TFrmManRecepcaoCompra.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoItem('V');
end;

procedure TFrmManRecepcaoCompra.btnVisualizarPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencapPag('V');
end;

procedure TFrmManRecepcaoCompra.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (dbedtRCOM_FORNECEDOR.Text = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsInteger);
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.Clear;
        dbedtRCOM_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.Clear;
        edtFor_Nome_RazaoSocial.Clear;
        dbedtRCOM_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado no Pagamento.');
      end;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManRecepcaoCompra.cxgrdbclmnPRDC_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString = 'S') and (DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRD_LIGACAO.AsInteger > 0) then
  begin
    MessageDlg('Não é possível alterar valor de produto em Ligação', mtWarning, [mbOK], 0);
    DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTOPRDC_SELECIONADO.AsString := 'N';
  end;
end;

procedure TFrmManRecepcaoCompra.dbedtRCOM_CUSTO_ADICIONALExit(Sender: TObject);
begin
  inherited;
  // Ratear Custo adicional para os produtos
  try
    vHint := TGlobal.GetInstance.MensagemAviso('CALCULANDO CUSTO ADICIONAL...', 0);
    try
      UClassRecepcaoCompra.CalcularCustoAdicional(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_CUSTO_ADICIONAL.AsCurrency);
      DMRecepcaoCompra.fdqryLISTA_PRODUTO_CUSTO.Refresh;
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.dbedtRCOM_FORNECEDORButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.dbedtRCOM_FORNECEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled)then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsCusto) then
  begin
    if (Key = VK_F3) and (btnAlterarCusto.Enabled)then
      btnAlterarCusto.Click
    else
    if (Key = VK_F4) and (btnVisualizarCusto.Enabled) then
      btnVisualizarCusto.Click
    else
    if (Key = VK_F6) and (btnLigacao.Visible) then
      btnLigacao.Click
    else
    if (Key = VK_F7) and (btnRefazerCustos.Visible) then
      btnRefazerCustos.Click
    else
    if (Key = VK_F9) and (btnAtualizarCustos.Visible) then
      btnAtualizarCustos.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (Key = VK_F2) and (btnIncluirPag.Enabled)then
      btnIncluirPag.Click
    else
    if (Key = VK_F3) and (btnAlterarPag.Enabled)then
      btnAlterarPag.Click
    else
    if (Key = VK_F4) and (btnVisualizarPag.Enabled) then
      btnVisualizarPag.Click
    else
    if (Key = VK_F10) and (btnExcluirPag.Enabled)then
      btnExcluirPag.Click;
  end;
end;

procedure TFrmManRecepcaoCompra.FormShow(Sender: TObject);
begin
  inherited;
  try
    // Abrir layout Grade Salva
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdbtblvwItens.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
//    .......................................................................................................................
    UClassRecepcaoCompra.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManRecepcaoCompra.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcManutencao.ActivePage = tsAuditoria) then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_RECEPCAO_COMPRA', DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_ID.AsString, DMRecepcaoCompra.fdtrnsRecepcaoCompra);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManRecepcaoCompra.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtRCOM_FORNECEDOR.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'GRAVAR') then
  begin
    if not(DMRecepcaoCompra.fdqryLISTA_RECEPCAO_COMPRA_ITEM.RecordCount > 0) then
    begin
      mensagem := ' Pedido de Compra não possui itens! - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      cxgrdItens.SetFocus;
      Result := False;
      Exit;
    end;

    if (DMRecepcaoCompra.fdqryLISTA_PAGAMENTO.RecordCount = 0) then
    begin
      if (MessageDlg('Não foi lançado financeiro do Pedido de Compra, tem certeza que deseja gravar?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        mensagem := 'Não gerado financeiro do Pedido de Compra - VERIFIQUE';
        AjustarControlesTela('FINANCEIRO');
        Result := False;
        Exit;
      end;
    end;

    if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_VALOR.AsCurrency <> DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRAFC_TOTAL_PAGAR.AsCurrency) then
    begin
      if (MessageDlg('Valor Total do Pedido de Compra difere do Total a Pagar. Tem certeza que deseja gravar?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        mensagem := 'Valor Total do Pedido de Compra diferente do Total à Pagar - VERIFIQUE';
        AjustarControlesTela('FINANCEIRO');
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;

end.
