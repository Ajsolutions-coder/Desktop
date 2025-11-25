unit UManCargaFaturar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, System.StrUtils,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxCurrencyEdit, cxDBEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, cxMaskEdit, cxSpinEdit, cxTimeEdit, cxTextEdit,
  JvDBControls, Vcl.Mask, JvExMask, JvToolEdit, cxMemo, JvExStdCtrls,
  JvCombobox, JvDBCombobox, dxGDIPlusClasses, cxCheckBox, JvBaseEdits,
  Vcl.Menus, cxButtons, UManBorderoRecebimento, UManRecebimento,
  UManLiberacaoSenha, UClassUsuario, UManDevolucao,
  UManMovimentoCaixa, UManPagamento, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, UCadBoletoConf, System.ImageList, Vcl.ImgList,
  UManJuntarPedidosVenda, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, cxImageList;

type
  TFrmManCargaFaturar = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl10: TLabel;
    lbl6: TLabel;
    lbl3: TLabel;
    lbl17: TLabel;
    lbl4: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtPDC_ID: TcxDBTextEdit;
    dbedtCARG_DT_SAIDA: TJvDBDateEdit;
    edtNomeTransportador: TcxTextEdit;
    dbtmrCARG_HORA_SAIDA: TcxDBTimeEdit;
    dbedtCARG_PLACA: TcxDBTextEdit;
    dbedtCARG_UF: TcxDBTextEdit;
    dbedtCARG_TRANSPORTADOR: TcxDBTextEdit;
    pgcCarga: TPageControl;
    tsPedidosVenda: TTabSheet;
    pnlPedidosVenda: TPanel;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensCARGI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensPEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnItensCARGI_PEDIDO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    tsNotasFiscais: TTabSheet;
    pnlTotais: TPanel;
    pnlNotasFiscais: TPanel;
    cxgrdNotasFiscais: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl2: TcxGridLevel;
    pnl2: TPanel;
    btnFaturar: TBitBtn;
    btnTransmitir: TBitBtn;
    btnVisualizarNF: TBitBtn;
    cxgrdbclmncxgrdbtblvw1NF_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_MODELO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_NUMERO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_PEDIDO_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_CLIENTE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_VOLUME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_SERIE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFE_COD_RETORNO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFE_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFE_FORMA_EMISSAO: TcxGridDBColumn;
    pnlDadosPedido: TPanel;
    cxgrdbclmnItensPEV_AJUSTE: TcxGridDBColumn;
    lbl18: TLabel;
    dbedtCARGI_PEDIDO: TcxDBTextEdit;
    lbl19: TLabel;
    dbedtPEV_VALOR_TOTAL: TcxDBCurrencyEdit;
    lbl20: TLabel;
    dbedtPEV_VOLUME: TcxDBTextEdit;
    dbedtPEV_FORMA_PAGAMENTO: TcxDBTextEdit;
    lbl21: TLabel;
    dbedtFPG_DESCRICAO: TcxDBTextEdit;
    dbedtPEV_VENDEDOR: TcxDBTextEdit;
    lbl22: TLabel;
    dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit;
    lbl23: TLabel;
    dbedtPEV_AJUSTE: TcxDBTextEdit;
    pnlObservacoes: TPanel;
    grpAlerta: TGroupBox;
    dbmmoPEV_MENSAGEM_ALERTA: TcxDBMemo;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    btnCancelarFat: TBitBtn;
    cxgrdbclmncxgrdbtblvw1NF_STATUS: TcxGridDBColumn;
    btnAlterarNF: TBitBtn;
    pnlDadosNFe: TPanel;
    lbl24: TLabel;
    lbl32: TLabel;
    lblMotivoContigencia: TLabel;
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    btnConfNFe: TBitBtn;
    edtMotivoContigencia: TcxTextEdit;
    cbbTipoAmbiente: TJvComboBox;
    cbbTipoEmissao: TJvComboBox;
    cxgrdbtblvw1NF_SELECIONADO: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    btnImprimir: TBitBtn;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    Label1: TLabel;
    lblAberto: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    Image1: TImage;
    Label5: TLabel;
    Image2: TImage;
    lbl9: TLabel;
    lbl11: TLabel;
    lbl13: TLabel;
    dbedtFC_NOTAS_PENDENTES2: TcxDBCurrencyEdit;
    dbedtFC_NOTAS_TRANSMITIDAS: TcxDBCurrencyEdit;
    dbedtFC_NOTAS_PENDENTES: TcxDBCurrencyEdit;
    btnNFe: TBitBtn;
    btnAlterarPedido: TBitBtn;
    btnBoleto: TBitBtn;
    btnDANFE: TBitBtn;
    lbl15: TLabel;
    lbl12: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dbedtFC_VALOR_VENDA: TcxDBCurrencyEdit;
    dbedtCARG_VOLUMES: TcxDBCurrencyEdit;
    dbedtCARG_PESO_BRUTO: TcxDBCurrencyEdit;
    dbedtCARG_PESO_LIQUIDO: TcxDBCurrencyEdit;
    Label9: TLabel;
    dbedtCARG_METRAGEM: TcxDBCurrencyEdit;
    tsObservacao: TTabSheet;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Image3: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label10: TLabel;
    lbl14: TLabel;
    lbl16: TLabel;
    Label11: TLabel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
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
    pnl1: TPanel;
    GroupBox2: TGroupBox;
    cxdbmCARG_OBSERVACAO: TcxDBMemo;
    Label12: TLabel;
    Label13: TLabel;
    edtDescricaoVeiculo: TcxTextEdit;
    dbedtCARG_VEICULO: TcxDBTextEdit;
    tsOutrasInformacoes: TTabSheet;
    pnlOutrasInformações: TPanel;
    GroupBox5: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView2PEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxGridDBTableView2FPG_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2VALOR_TOTAL: TcxGridDBColumn;
    cxGridDBTableView2QTDE_PEDIDO: TcxGridDBColumn;
    pnlAcertoMotorista: TPanel;
    grpInformacoesAcerto: TGroupBox;
    dbmmoCARG_INFORMACOES_ACERTO: TcxDBMemo;
    cxgrdbtblvwItensPEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbtblvwItensFPG_DESCRICAO: TcxGridDBColumn;
    btnBoletoIndividual: TBitBtn;
    Label6: TLabel;
    cbbEnvioEmail: TJvComboBox;
    btnEnviarEmail: TBitBtn;
    cxgrdbtblvw1CLI_EMAIL: TcxGridDBColumn;
    Label28: TLabel;
    dbedtCARG_RNTRC: TcxDBTextEdit;
    tsProdutos: TTabSheet;
    pnlProdutosCarga: TPanel;
    Panel2: TPanel;
    btnIncluirProduto: TBitBtn;
    btnExcluirProduto: TBitBtn;
    btnVisualizarProduto: TBitBtn;
    btnAlterarProduto: TBitBtn;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxgrdProdutos: TcxGrid;
    cxgrdProdutosDBTableView1: TcxGridDBTableView;
    cxgrdProdutosDBTableView1CARGP_SEQUENCIA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PRODUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_UNIDADE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_QUANTIDADE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1QTDE_PEDIDO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_QTDE_RESTANTE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VOLUMES: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_METRAGEM: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PESO_BRUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdProdutosLevel1: TcxGridLevel;
    tsFinanceiro: TTabSheet;
    Panel3: TPanel;
    cxgrdRecebimento: TcxGrid;
    cxgrdRecebimentoDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentoDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1JUROS_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1FC_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1DATA_ULT_REC: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_USUARIO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_ORIGEM: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_ID_ORIGEM: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1FC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_JUROS: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_VALOR_JUROS: TcxGridDBColumn;
    cxgrdRecebimentoDBTableView1REC_PLANO_CONTAS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_MULTA: TcxGridDBColumn;
    cxgrdRecebimentoLevel1: TcxGridLevel;
    tsBorderoRecebimento: TTabSheet;
    Panel4: TPanel;
    Panel5: TPanel;
    btnIncluirBordero: TBitBtn;
    btnVisualizarBordero: TBitBtn;
    btnCancelarBordero: TBitBtn;
    cxgrdBorderoRecebimento: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxgrdCadastroDBTableView1BDR_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_TOTAL_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_CLIENTE: TcxGridDBColumn;
    cxGridDBColumn1: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_VALOR_MOV_BANCARIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_JUROS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_FECHAMENTO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    tsChequesRecebidos: TTabSheet;
    pnlChequeRecebidos: TPanel;
    pnlControlesCheque: TPanel;
    btnAlterarCheque: TBitBtn;
    btnVisualizarCheque: TBitBtn;
    cxgrdChequesRecebidos: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_VENCIMENTO_ORIGINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_CLIENTE: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_TITULAR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_TIPO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_FECHAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHR_CAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    Panel6: TPanel;
    btnAlterarRec: TBitBtn;
    btnVisualizaRec: TBitBtn;
    pnlTopo: TPanel;
    grpVolume: TGroupBox;
    lbl46: TLabel;
    Label14: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label18: TLabel;
    Label25: TLabel;
    dbedtCARG_KM_SAIDA: TJvDBCalcEdit;
    dbedtCARG_KM_CHEGADA: TJvDBCalcEdit;
    dbedtCARG_KM_GASTO: TJvDBCalcEdit;
    dbedtCARG_LITROS_GASTO: TJvDBCalcEdit;
    dbedtCARG_DT_CHEGADA: TJvDBDateEdit;
    dbedtCARG_KM_LITRO: TJvDBCalcEdit;
    GroupBox4: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label24: TLabel;
    dbedtCARG_REC_DINHEIRO: TJvDBCalcEdit;
    dbedtCARG_REC_CHEQUE: TJvDBCalcEdit;
    dbedtCARG_REC_CARTAO: TJvDBCalcEdit;
    dbedtCARG_TOTAL_RECEBIDO: TJvDBCalcEdit;
    GroupBox3: TGroupBox;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    dbedtCARG_VALOR_PREV: TJvDBCalcEdit;
    dbedtCARG_VALOR_GASTO: TJvDBCalcEdit;
    dbedtCARG_VALOR_RESTANTE: TJvDBCalcEdit;
    dbedtCARG_VALOR_TOTAL2: TJvDBCalcEdit;
    dbedtCARG_VALOR_LIQUIDO: TJvDBCalcEdit;
    grpConferencia: TGroupBox;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    dbedtCARG_USUARIO_CONFERENCIA: TcxDBTextEdit;
    edtNomeUsuarioConf: TcxTextEdit;
    dbedtCARG_DT_CONFERENCIA: TJvDBDateEdit;
    tsDevolucao: TTabSheet;
    pnlDevolucao: TPanel;
    Panel8: TPanel;
    btnIncluirDevolucao: TBitBtn;
    btnVisualizarDevolucao: TBitBtn;
    btnCancelarDevolucao: TBitBtn;
    cxgrdDevolucao: TcxGrid;
    cxgrdDevolucaoDBTableView1: TcxGridDBTableView;
    cxgrdDevolucaoDBTableView1DEV_STAUS: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1DEV_ID: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1DEV_PEDIDO: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1DEV_ORCAMENTO: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1DEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1DEV_CLIENTE: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1DEV_TOTAL_DEVOLUCAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEV_VENDEDOR: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1DEV_USUARIO: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1DEV_MOTIVO: TcxGridDBColumn;
    cxgrdDevolucaoDBTableView1DEVM_DESCRICAO: TcxGridDBColumn;
    cxgrdDevolucaoLevel1: TcxGridLevel;
    tsMovCaixa: TTabSheet;
    pnlMovCaixa: TPanel;
    Panel9: TPanel;
    btnIncluirMovCaixa: TBitBtn;
    btnVisualizarMovCaixa: TBitBtn;
    btnCancelarMovCaixa: TBitBtn;
    btnAlterarMovCaixa: TBitBtn;
    btnExcluirMovCaixa: TBitBtn;
    cxgrdMovCaixa: TcxGrid;
    cxgrdMovCaixaDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOV_FECHAMENTO: TcxGridDBColumn;
    cxgrdMovCaixaLevel1: TcxGridLevel;
    tsPagamentos: TTabSheet;
    Panel7: TPanel;
    Panel10: TPanel;
    btnIncluirPag: TBitBtn;
    btnVisualizarPag: TBitBtn;
    btnAlterarPag: TBitBtn;
    btnExcluirPag: TBitBtn;
    cxgrdPagamentos: TcxGrid;
    cxgrdPagamentosDBTableView1: TcxGridDBTableView;
    cxgrdPagamentosDBTableView1PAG_STATUS: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_TIPO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PARCELA: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1DATA_ULT_PAG: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_VALOR: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1VALOR_PAGO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_FORNECEDOR: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_ORIGEM: TcxGridDBColumn;
    cxgrdPagamentosDBTableView1PAG_ID_ORIGEM: TcxGridDBColumn;
    cxgrdPagamentosLevel1: TcxGridLevel;
    btnCancelarPag: TBitBtn;
    cxgrdbtblvwItensPEV_TOTAL_GERAL: TcxGridDBColumn;
    btnOpcoes: TcxButton;
    pmOpcoes: TPopupMenu;
    ImprimirPedido1: TMenuItem;
    ImprimirEtiqueta1: TMenuItem;
    ImprimirCarregamento1: TMenuItem;
    ImprimirRomaneio1: TMenuItem;
    ilOpcoes: TcxImageList;
    JuntarPedidos1: TMenuItem;
    N1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdbtblvwItensFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnVisualizarPedidoClick(Sender: TObject);
    procedure btnTransmitirClick(Sender: TObject);
    procedure btnVisualizarNFClick(Sender: TObject);
    procedure btnAlterarNFClick(Sender: TObject);
    procedure pgcCargaChange(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnNFeClick(Sender: TObject);
    procedure btnBoletoClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnDANFEClick(Sender: TObject);
    procedure btnAlterarPedidoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvw1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure dbedtCARG_KM_SAIDAExit(Sender: TObject);
    procedure dbedtCARG_KM_CHEGADAExit(Sender: TObject);
    procedure dbedtCARG_REC_DINHEIROExit(Sender: TObject);
    procedure dbedtCARG_VALOR_PREVExit(Sender: TObject);
    procedure btnCancelarFatClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnBoletoIndividualClick(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure btnVisualizarProdutoClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnExcluirProdutoClick(Sender: TObject);
    procedure cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnVisualizarBorderoClick(Sender: TObject);
    procedure btnIncluirBorderoClick(Sender: TObject);
    procedure btnCancelarBorderoClick(Sender: TObject);
    procedure btnVisualizarChequeClick(Sender: TObject);
    procedure btnAlterarChequeClick(Sender: TObject);
    procedure btnVisualizaRecClick(Sender: TObject);
    procedure btnAlterarRecClick(Sender: TObject);
    procedure btnVisualizarDevolucaoClick(Sender: TObject);
    procedure btnIncluirDevolucaoClick(Sender: TObject);
    procedure btnCancelarDevolucaoClick(Sender: TObject);
    procedure btnVisualizarMovCaixaClick(Sender: TObject);
    procedure btnIncluirMovCaixaClick(Sender: TObject);
    procedure btnAlterarMovCaixaClick(Sender: TObject);
    procedure btnExcluirMovCaixaClick(Sender: TObject);
    procedure btnCancelarMovCaixaClick(Sender: TObject);
    procedure btnVisualizarPagClick(Sender: TObject);
    procedure btnIncluirPagClick(Sender: TObject);
    procedure btnAlterarPagClick(Sender: TObject);
    procedure btnExcluirPagClick(Sender: TObject);
    procedure btnCancelarPagClick(Sender: TObject);
    procedure dbedtCARG_LITROS_GASTOExit(Sender: TObject);
    procedure ImprimirPedido1Click(Sender: TObject);
    procedure ImprimirRomaneio1Click(Sender: TObject);
    procedure ImprimirCarregamento1Click(Sender: TObject);
    procedure rdprntEtiquetaPedidoNewPage(Sender: TObject; Pagina: Integer);
    procedure ImprimirEtiqueta1Click(Sender: TObject);
    procedure JuntarPedidos1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosTransportador();
    procedure CarregarDadosVeiculo();
    procedure CarregarDadosUsuarioConferencia();
    procedure AbrirFormularioNF;
    procedure AbrirFormularioPedido();
    procedure AbrirFormularioProduto();
    procedure AbrirFormularioBorderoRec(pAcao: string);
    procedure AbrirFormularioRecebimento(pAcao: string);
    procedure AbrirFormularioCheque(pAcao: string);
    procedure AbrirFormularioDevolucao(pAcao: string);
    procedure AbrirFormularioMovCaixa(pAcao: string);
    procedure AbrirFormularioPagamento(pAcao: string);
    function ValidarCampos(var mensagem: string): Boolean;

    procedure PreparaEtiqueta();
    procedure ImprimirEtiqueta();
    procedure ImprimirEtiquetaPedido(pPedido, pCarga: integer);

  public
    { Public declarations }
  end;

var
  FrmManCargaFaturar: TFrmManCargaFaturar;
  vAcaoNF, vAcaoPedido, vAcaoProduto: string;
  vLinha: integer;

implementation

{$R *.dfm}

uses UDMCarga, UClassCarga, UClassGlobal, UClassTransportador,
  UClassPedidoVenda, UDMBase, UManPedidoVenda, UManNotaFiscalEmitida,
  UClassNotaFiscalEmitida, UDMNotaFiscalEmitida, ULoadingNFe, UManEmpresa,
  UClassCliente, UClassVeiculo, UClassAuditoria, UManCargaProduto, UDMPedidoVenda;

procedure TFrmManCargaFaturar.AbrirFormularioBorderoRec(pAcao: string);
var
  AberturaBordero: TParametro;
begin
  if (DMCarga.fdqryLISTA_BORDERO_REC.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    AberturaBordero.pInteger01 := DMCarga.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger;
    AberturaBordero.pInteger02 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    AberturaBordero.pString01 := 'CARGA';
    FrmManBorderoRecebimento := TFrmManBorderoRecebimento.Create(Self, pAcao, AberturaBordero);
    FrmManBorderoRecebimento.ShowModal;
  finally
    FrmManBorderoRecebimento.Release;
  end;
  DMCarga.fdqryLISTA_BORDERO_REC.Refresh;
  cxgrdBorderoRecebimento.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioCheque(pAcao: string);
var
  AberturaCheque: TParametro;
begin
  if (DMCarga.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    AberturaCheque.pInteger01 := DMCarga.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
    FrmManRecebimento := TFrmManRecebimento.Create(Self, pAcao, AberturaCheque);
    FrmManRecebimento.ShowModal;
  finally
    FrmManRecebimento.Release;
  end;
  DMCarga.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  cxgrdChequesRecebidos.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioDevolucao(pAcao: string);
var
  ParametroDevolucao: TParametro;
begin
  if (DMCarga.fdqryLISTA_DEVOLUCAO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    ParametroDevolucao.pInteger01 := DMCarga.fdqryLISTA_DEVOLUCAODEV_ID.AsInteger;
    ParametroDevolucao.pInteger02 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    FrmManDevolucao := TFrmManDevolucao.Create(Self, pAcao, ParametroDevolucao);
    FrmManDevolucao.ShowModal;
  finally
    FrmManDevolucao.Release;
  end;
  DMCarga.fdqryLISTA_DEVOLUCAO.Refresh;
  cxgrdDevolucao.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioMovCaixa(pAcao: string);
var
  ParametroMovCaixa: TParametro;
begin
  if (DMCarga.fdqryLISTA_MOVIMENTO_CAIXA.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    ParametroMovCaixa.pInteger01 := DMCarga.fdqryLISTA_MOVIMENTO_CAIXAMOV_ID.AsInteger;
    ParametroMovCaixa.pString01 := 'CARGA';
    ParametroMovCaixa.pInteger02 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    FrmManMovimentoCaixa := TFrmManMovimentoCaixa.Create(Self, pAcao, ParametroMovCaixa);
    FrmManMovimentoCaixa.ShowModal;
  finally
    FrmManMovimentoCaixa.Release;
  end;
  DMCarga.fdqryLISTA_MOVIMENTO_CAIXA.Refresh;
  cxgrdMovCaixa.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioNF;
var
  ParametroNotaFiscal: TParametro;
begin
  // Gravar e comitar nota para evitar conflito
  if (DMCarga.fdqryLISTA_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMCarga.fdqryLISTA_NOTA_FISCAL.Post;
  // Comitar e fechar Transação
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.CommitRetaining;

  try
    ParametroNotaFiscal.pInteger01 := DMCarga.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, vAcaoNF, ParametroNotaFiscal);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  cxgrdNotasFiscais.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioPagamento(pAcao: string);
var
  AberturaPag: TParametro;
begin
  if (DMCarga.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    AberturaPag.pInteger01 := DMCarga.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
    AberturaPag.pString01 := 'CARGA';
    AberturaPag.pInteger02 := 0;
    AberturaPag.pInteger03 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    FrmManPagamento := TFrmManPagamento.Create(Self, pAcao, AberturaPag);
    FrmManPagamento.ShowModal;
  finally
    FrmManPagamento.Release;
  end;
  DMCarga.fdqryLISTA_PAGAMENTO.Refresh;
  cxgrdPagamentos.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioPedido;
var
  ParametroPedido: TParametro;
begin
  // Gravar e comitar nota para evitar conflito
  if (DMCarga.fdqryLISTA_CARGA_ITEM.State in [dsEdit, dsInsert]) then
    DMCarga.fdqryLISTA_CARGA_ITEM.Post;
  // Comitar e fechar Transação
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.CommitRetaining;
  try
    ParametroPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, vAcaoPedido, ParametroPedido);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
  end;
  //Atualizar itens do pedido
  DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
  UClassCarga.CalcularValorCarga(vAcaoPedido);
  cxgrdItens.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioProduto;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMCarga.fdqryLISTA_CARGA_PRODUTO.RecordCount = 0) and (vAcaoProduto <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_SEQUENCIA.AsInteger;
    FrmManCargaProduto := TFrmManCargaProduto.Create(Self, vAcaoProduto, vAberturaItem);
    FrmManCargaProduto.ShowModal;
  finally
    FrmManCargaProduto.Release;
  end;
  DMCarga.fdqryLISTA_CARGA_PRODUTO.Refresh;
  if (vAcaoItem = 'I') then
    DMCarga.fdqryLISTA_CARGA_PRODUTO.Last;

  UClassCarga.CalcularValorCarga(Acao);
  cxgrdProdutos.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioRecebimento(pAcao: string);
var
  AberturaRec: TParametro;
begin
  if (DMCarga.fdqryLISTA_RECEBIMENTO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    AberturaRec.pInteger01 := DMCarga.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
    FrmManRecebimento := TFrmManRecebimento.Create(Self, pAcao, AberturaRec);
    FrmManRecebimento.ShowModal;
  finally
    FrmManRecebimento.Release;
  end;
  DMCarga.fdqryLISTA_RECEBIMENTO.Refresh;
  cxgrdRecebimento.SetFocus;
end;

procedure TFrmManCargaFaturar.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    cbbEnvioEmail.ItemIndex := TGlobal.GetInstance.iif(DMCarga.fdqryCARGA_CONFIGCARGC_ENVIAR_EMAIL.AsString = 'M', 1, 0);
    grpCabecalho.Enabled   := (Acao <> 'V');
    btnCancelar.Visible := (Acao <> 'V') and (Acao <> 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcCarga.ActivePage := tsPedidosVenda;

    if (Acao = 'F') then
    begin
      if ((DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'A') or (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'P'))  and (DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime < getDate) then
        DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime := getDate;

      dbedtCARG_DT_SAIDA.SetFocus;
    end
    else
      cxgrdItens.SetFocus;

    btnCancelar.Visible  := (Acao = 'R');
    btnConfirmar.Visible := (Acao = 'R');
    btnFechar.Visible    := (Acao <> 'R');

    CarregarDadosTransportador;
    CarregarDadosVeiculo;

    btnFaturar.Enabled       := (Acao = 'F') and (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'G');
    btnCancelarFat.Enabled   := (Acao = 'F') and (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'F');
    btnAlterarPedido.Enabled := (Acao = 'F');
    btnTransmitir.Enabled    := (Acao = 'F');
    btnImprimir.Enabled      := (Acao = 'F');
    btnAlterarNF.Enabled     := (Acao = 'F');
    btnNFe.Visible           := (Acao = 'F');
    btnNFe.Enabled           := (Acao = 'F');
    pnlDadosNFe.Visible      := (Acao = 'F');
    pnlOutrasInformações.Enabled := (Acao <> 'V');
    cxgrdbtblvw1.OptionsData.Editing := (Acao = 'F');
    dbedtCARG_DT_CONFERENCIA.Enabled := (Acao <> 'F');

    btnAlterarRec.Enabled := (Acao = 'F') or (Acao = 'R');
    btnIncluirBordero.Enabled := (Acao = 'F') or (Acao = 'R');
    btnCancelarBordero.Enabled := (Acao = 'F') or (Acao = 'R');
    btnAlterarCheque.Enabled := (Acao = 'F') or (Acao = 'R');
    btnIncluirDevolucao.Enabled := (Acao = 'F') or (Acao = 'R');
    btnCancelarDevolucao.Enabled := (Acao = 'F') or (Acao = 'R');
    btnIncluirDevolucao.Enabled := (Acao = 'F') or (Acao = 'R');

    btnIncluirMovCaixa.Enabled := (Acao = 'F') or (Acao = 'R');
    btnAlterarMovCaixa.Enabled := (Acao = 'F') or (Acao = 'R');
    btnExcluirMovCaixa.Enabled := (Acao = 'F') or (Acao = 'R');
    btnCancelarMovCaixa.Enabled := (Acao = 'F') or (Acao = 'R');

    CarregarDadosUsuarioConferencia();

    tsProdutos.TabVisible := DMCarga.fdqryTB_CARGACARG_TIPO.AsString = 'PRODUTOS';
    tsProdutos.Visible := tsProdutos.TabVisible;

    if (Acao = 'R') then
    begin
      btnConfirmar.Caption := 'Gravar [F12]';
      AjustarControlesTela('ACERTO');
    end;
  end;
  if (pSituacao = 'NFE') then
  begin
    cbbTipoAmbiente.ItemIndex := (TGlobal.GetInstance.EmpnWsAmbiente - 1);
    cbbTipoEmissao.ItemIndex  := (TGlobal.GetInstance.EmpnGeralFormaEmissao - 1);
    edtMotivoContigencia.Text := IfThen(TGlobal.GetInstance.EmpnGeralFormaEmissao > 1, TGlobal.GetInstance.EmpnMotivoCont, '');
    cxgrdNotasFiscais.SetFocus;
    btnTransmitir.Enabled := (imgVerde.Visible);
  end;
  if (pSituacao = 'ACERTO') then
  begin
    pgcCarga.ActivePage := tsOutrasInformacoes;
    UClassCarga.AbrirQueryValoresReceber(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
    if (Acao = 'F') then
    begin
      dbedtCARG_KM_SAIDA.Enabled := (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'F') or (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'E');;
      dbedtCARG_VALOR_PREV.Enabled := (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'F') or (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'E');;

      dbedtCARG_DT_CHEGADA.Enabled := False;
      dbedtCARG_KM_CHEGADA.Enabled := False;
      dbedtCARG_REC_DINHEIRO.Enabled := False;
      dbedtCARG_REC_CHEQUE.Enabled := False;
      dbedtCARG_REC_CARTAO.Enabled := False;
      dbedtCARG_VALOR_GASTO.Enabled := False;
      dbmmoCARG_INFORMACOES_ACERTO.Enabled := False;
    end;
    if (Acao <> 'V') and (dbedtCARG_KM_SAIDA.Enabled) then
      dbedtCARG_KM_SAIDA.SetFocus;
  end;
end;

procedure TFrmManCargaFaturar.btnVisualizarPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioPagamento('V');
end;

procedure TFrmManCargaFaturar.btnAlterarRecClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioRecebimento('A');
end;

procedure TFrmManCargaFaturar.btnVisualizaRecClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioRecebimento('V');
end;

procedure TFrmManCargaFaturar.btnVisualizarBorderoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioBorderoRec('V');
end;

procedure TFrmManCargaFaturar.btnVisualizarChequeClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioCheque('V');
end;

procedure TFrmManCargaFaturar.btnVisualizarDevolucaoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioDevolucao('V');
end;

procedure TFrmManCargaFaturar.btnVisualizarMovCaixaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioMovCaixa('V');
end;

procedure TFrmManCargaFaturar.btnVisualizarNFClick(Sender: TObject);
begin
  inherited;
  vAcaoNF := 'V';
  AbrirFormularioNF;
end;

procedure TFrmManCargaFaturar.btnAlterarChequeClick(Sender: TObject);
begin
  inherited;
  if (DMCarga.fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel alterar Cheque Recebido com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioCheque('A');
end;

procedure TFrmManCargaFaturar.btnAlterarMovCaixaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioMovCaixa('A');
end;

procedure TFrmManCargaFaturar.btnAlterarNFClick(Sender: TObject);
begin
  inherited;
  vAcaoNF := 'A';
  AbrirFormularioNF;
end;

procedure TFrmManCargaFaturar.btnAlterarPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioPagamento('A');
end;

procedure TFrmManCargaFaturar.btnAlterarPedidoClick(Sender: TObject);
begin
  inherited;
  vAcaoPedido := 'A';
  AbrirFormularioPedido;
end;

procedure TFrmManCargaFaturar.btnAlterarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'A';
  AbrirFormularioProduto;
end;

procedure TFrmManCargaFaturar.btnBoletoClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.EmitirBoleto(False);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnBoletoIndividualClick(Sender: TObject);
begin
  inherited;
  if (btnBoleto.Enabled) then
  begin
    try
      UClassCarga.EmitirBoleto();
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnCancelarBorderoClick(Sender: TObject);
begin
  inherited;
  if (DMCarga.fdqryLISTA_BORDERO_RECBDR_STATUS.AsString = 'C') then
  begin
    MessageDlg('Borderô já cancelado - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirFormularioBorderoRec('C');
end;

procedure TFrmManCargaFaturar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'R') and (MessageDlg('Deseja cancelar Acerto da Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCarga.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnCancelarDevolucaoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioDevolucao('C');
end;

procedure TFrmManCargaFaturar.btnCancelarFatClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.CancelarFaturamento(DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger);
    DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
    DMCarga.fdqryLISTA_CARGA_ITEM.Next;
    cxgrdItens.SetFocus;
    UClassCarga.AbrirQueryNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnCancelarMovCaixaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioMovCaixa('C');
end;

procedure TFrmManCargaFaturar.btnCancelarPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioPagamento('C');
end;

procedure TFrmManCargaFaturar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao <> 'V')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
//    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
//    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
    UClassCarga.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnConfNFeClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  vAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vAberturaEmpresa);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
  end;
  vComponenteConfigurado := False;
  AjustarControlesTela('NFE');
end;

procedure TFrmManCargaFaturar.btnDANFEClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.VisualizarDANFE;
    cxgrdNotasFiscais.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AlterarSelecaoNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, 'N');
    DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryLISTA_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnEnviarEmailClick(Sender: TObject);
begin
  inherited;
  UClassCarga.EnviarEmailNfeSelecionadas;
  UClassCarga.AbrirQueryNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  UClassCarga.CalcularValorCarga(Acao);
  cxgrdNotasFiscais.SetFocus;
end;

procedure TFrmManCargaFaturar.btnExcluirMovCaixaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioMovCaixa('E');
end;

procedure TFrmManCargaFaturar.btnExcluirPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioPagamento('E');
end;

procedure TFrmManCargaFaturar.btnExcluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'E';
  AbrirFormularioProduto;
end;

procedure TFrmManCargaFaturar.btnFaturarClick(Sender: TObject);
begin
  inherited;
  try
    try
      if (DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime < Date) then
      begin
        dbedtCARG_DT_SAIDA.SetFocus;
        raise Exception.Create('Data de saída não pode ser menor que a data atual');
      end;
      UClassCarga.FaturamentoCarga;
    finally
      DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
    end;
    DMCarga.fdqryLISTA_CARGA_ITEM.Next;
    cxgrdItens.SetFocus;
    UClassCarga.AbrirQueryNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.ImprimirNfe;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnIncluirBorderoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioBorderoRec('I');
end;

procedure TFrmManCargaFaturar.btnIncluirDevolucaoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioDevolucao('I');
end;

procedure TFrmManCargaFaturar.btnIncluirMovCaixaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioMovCaixa('I');
end;

procedure TFrmManCargaFaturar.btnIncluirPagClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioPagamento('I');
end;

procedure TFrmManCargaFaturar.btnIncluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'I';
  AbrirFormularioProduto;
end;

procedure TFrmManCargaFaturar.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AlterarSelecaoNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, 'S');
    DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryLISTA_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnNFeClick(Sender: TObject);
begin
  inherited;
  vAcaoNF := 'NFE';
  AbrirFormularioNF;
end;

procedure TFrmManCargaFaturar.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo);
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
  AjustarControlesTela('NFE');
end;

procedure TFrmManCargaFaturar.btnTransmitirClick(Sender: TObject);
begin
  inherited;
  UClassCarga.TransmitirNotasFiscais(TGlobal.GetInstance.iif(cbbEnvioEmail.ItemIndex = 1, False, True));
  UClassCarga.AbrirQueryNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  UClassCarga.CalcularValorCarga(Acao);
  cxgrdNotasFiscais.SetFocus;
end;

procedure TFrmManCargaFaturar.btnVisualizarPedidoClick(Sender: TObject);
begin
  inherited;
  vAcaoPedido := 'V';
  AbrirFormularioPedido;
end;

procedure TFrmManCargaFaturar.btnVisualizarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'V';
  AbrirFormularioProduto;
end;

procedure TFrmManCargaFaturar.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  if not(DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger);
  try
    edtNomeTransportador.Text := vTransportador.TranspRSocialNome;
  finally
    FreeAndNil(vTransportador);
  end;
end;

procedure TFrmManCargaFaturar.CarregarDadosUsuarioConferencia;
var
  vUsuario : TUsuario;
begin
  if not(DMCarga.fdqryTB_CARGACARG_USUARIO_CONFERENCIA.AsInteger > 0) then
    Exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMCarga.fdqryTB_CARGACARG_USUARIO_CONFERENCIA.AsInteger);
  try
    edtNomeUsuarioConf.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManCargaFaturar.CarregarDadosVeiculo;
var
  vVeiculo : TVeiculo;
begin
  if not(DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger > 0) then
    Exit;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger);
  try
    edtDescricaoVeiculo.Text := vVeiculo.VeiDescricao;
  finally
    FreeAndNil(vVeiculo);
  end;
end;

procedure TFrmManCargaFaturar.cxgrdbtblvw1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if (Acao = 'F') then
    btnAlterarNF.Enabled   := (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'T') and (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'E') and (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C');
  btnDANFE.Enabled := (DMCarga.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.asstring <> EmptyStr);
end;

procedure TFrmManCargaFaturar.cxgrdbtblvwItensFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if (Acao = 'F') then
  begin
    btnFaturar.Enabled     := (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'G');
    btnCancelarFat.Enabled := (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'F');
  end;
end;

procedure TFrmManCargaFaturar.cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxgrdProdutosDBTableView1FC_QTDE_RESTANTE.Index]) > 0) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
end;

procedure TFrmManCargaFaturar.dbedtCARG_KM_CHEGADAExit(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryTB_CARGA.Refresh;
  DMCarga.fdqryTB_CARGA.Edit;
  UClassCarga.CalcularValorCarga(Acao);
end;

procedure TFrmManCargaFaturar.dbedtCARG_KM_SAIDAExit(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryTB_CARGA.Refresh;
  DMCarga.fdqryTB_CARGA.Edit;
  UClassCarga.CalcularValorCarga(Acao);
end;

procedure TFrmManCargaFaturar.dbedtCARG_LITROS_GASTOExit(Sender: TObject);
begin
  inherited;
  UClassCarga.CalcularLitrosGastos();
end;

procedure TFrmManCargaFaturar.dbedtCARG_REC_DINHEIROExit(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryTB_CARGA.Refresh;
end;

procedure TFrmManCargaFaturar.dbedtCARG_VALOR_PREVExit(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryTB_CARGA.Refresh;
end;

procedure TFrmManCargaFaturar.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (pgcCarga.ActivePage = tsPedidosVenda) then
    begin
      if (Key = VK_F9) and (btnFaturar.Enabled) then
        btnFaturar.Click
      else
      if (Key = VK_F11) and (btnCancelarFat.Enabled) then
        btnCancelarFat.Click
      else
      if (Key = VK_F3) and (btnAlterarPedido.Enabled) then
        btnAlterarPedido.Click
      else
      if (Key = VK_F5) and (btnBoleto.Enabled) then
        btnBoletoIndividual.Click
      else
      if (Key = VK_F6) and (btnOpcoes.Enabled) then
        btnOpcoes.Click
      else
      if (Key = VK_F8) and (btnBoleto.Enabled) then
        btnBoleto.Click;
    end
    else
    if (pgcCarga.ActivePage = tsNotasFiscais) then
    begin
      if (Key = VK_F9) and (btnTransmitir.Enabled) then
        btnTransmitir.Click
      else
      if (Key = VK_F8) and (btnImprimir.Enabled) then
        btnImprimir.Click
      else
      if (Key = VK_F5) and (btnDANFE.Enabled) then
        btnDANFE.Click
      else
      if (Key = VK_F4) and (btnVisualizarNF.Enabled) then
        btnVisualizarNF.Click
      else
      if (Key = VK_F3) and (btnAlterarNF.Enabled) then
        btnAlterarNF.Click
      else
      if (Key = VK_F7) and (btnNFe.Enabled) then
        btnNFe.Click;
    end
    else
    if (pgcCarga.ActivePage = tsFinanceiro) then
    begin
      if (Key = VK_F4) and (btnVisualizaRec.Enabled) then
        btnVisualizaRec.Click
      else
      if (Key = VK_F3) and (btnAlterarRec.Enabled) then
        btnAlterarRec.Click;
    end
    else
    if (pgcCarga.ActivePage = tsChequesRecebidos) then
    begin
      if (Key = VK_F4) and (btnVisualizarCheque.Enabled) then
        btnVisualizarCheque.Click
      else
      if (Key = VK_F3) and (btnAlterarCheque.Enabled) then
        btnAlterarCheque.Click;
    end
    else
    if (pgcCarga.ActivePage = tsBorderoRecebimento) then
    begin
      if (Key = VK_F4) and (btnVisualizarBordero.Enabled) then
        btnVisualizarBordero.Click
      else
      if (Key = VK_F2) and (btnIncluirBordero.Enabled) then
        btnIncluirBordero.Click
      else
      if (Key = VK_F11) and (btnCancelarBordero.Enabled) then
        btnCancelarBordero.Click;
    end
    else
    if (pgcCarga.ActivePage = tsDevolucao) then
    begin
      if (Key = VK_F4) and (btnVisualizarDevolucao.Enabled) then
        btnVisualizarDevolucao.Click
      else
      if (Key = VK_F2) and (btnIncluirDevolucao.Enabled) then
        btnIncluirDevolucao.Click
      else
      if (Key = VK_F11) and (btnCancelarDevolucao.Enabled) then
        btnCancelarDevolucao.Click;
    end
    else
    if (pgcCarga.ActivePage = tsMovCaixa) then
    begin
      if (Key = VK_F4) and (btnVisualizarMovCaixa.Enabled) then
        btnVisualizarMovCaixa.Click
      else
      if (Key = VK_F2) and (btnIncluirMovCaixa.Enabled) then
        btnIncluirMovCaixa.Click
      else
      if (Key = VK_F3) and (btnAlterarMovCaixa.Enabled) then
        btnAlterarMovCaixa.Click
      else
      if (Key = VK_F10) and (btnExcluirMovCaixa.Enabled) then
        btnExcluirMovCaixa.Click
      else
      if (Key = VK_F11) and (btnCancelarMovCaixa.Enabled) then
        btnCancelarMovCaixa.Click;
    end
    else
    if (pgcCarga.ActivePage = tsPagamentos) then
    begin
      if (Key = VK_F4) and (btnVisualizarPag.Enabled) then
        btnVisualizarPag.Click
      else
      if (Key = VK_F2) and (btnIncluirPag.Enabled) then
        btnIncluirPag.Click
      else
      if (Key = VK_F3) and (btnAlterarPag.Enabled) then
        btnAlterarPag.Click
      else
      if (Key = VK_F10) and (btnExcluirPag.Enabled) then
        btnExcluirPag.Click
      else
      if (Key = VK_F11) and (btnCancelarPag.Enabled) then
        btnCancelarPag.Click;
    end;
  end;
end;

procedure TFrmManCargaFaturar.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManCargaFaturar.ImprimirCarregamento1Click(Sender: TObject);
begin
  inherited;
  UClassCarga.ImprimirCarregamentoCarga(DMCarga.fdqryLISTA_CARGA_ITEMPEV_ID.AsInteger, 0);
end;

procedure TFrmManCargaFaturar.ImprimirEtiqueta;
var
  vTmEtq: Integer;
  procedure IncrementaLinha();
  begin
    if (vLinha = 9) then
    begin
      //rdprntEtiquetaPedido.Novapagina;
    end
    else
      vLinha := vLinha + 1;
  end;
begin
  //Pode começar a imprimir
//  rdprntEtiquetaPedido.Abrir;
//  try
//    vLinha  := 1;
//    DMPedidoVenda.fdmEtiquetas.First;
//    while not(DMPedidoVenda.fdmEtiquetas.Eof) do
//   begin
//
//      //Linha 1
//      rdprntEtiquetaPedido.ImpF(vLinha, 01, 'Empresa.: ' + TGlobal.GetInstance.EmpRazao_social, []);
//      IncrementaLinha();
//
//      rdprntEtiquetaPedido.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 2
//
//      rdprntEtiquetaPedido.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString, []);
//      IncrementaLinha();
//
//      //Linha 3
//
//      rdprntEtiquetaPedido.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString, []);
//      IncrementaLinha();
//
//      rdprntEtiquetaPedido.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 4
//      rdprntEtiquetaPedido.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString, []);
//      IncrementaLinha();
//
//      rdprntEtiquetaPedido.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 5
//      rdprntEtiquetaPedido.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString, []);
//      IncrementaLinha();
//
//      //Espaço
//      rdprntEtiquetaPedido.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      rdprntEtiquetaPedido.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      DMPedidoVenda.fdmEtiquetas.Next;
//    end;
//  finally
//    rdprntEtiquetaPedido.Fechar;
//  end;

end;

procedure TFrmManCargaFaturar.ImprimirEtiqueta1Click(Sender: TObject);
begin
  inherited;
  ImprimirEtiquetaPedido(DMCarga.fdqryLISTA_CARGA_ITEMPEV_ID.AsInteger, 0);
end;

procedure TFrmManCargaFaturar.ImprimirEtiquetaPedido(pPedido, pCarga: integer);
begin
  try
    //Abrir query
    UClassCarga.AbrirQueryPedidoVendaEtiquetasCarga(pPedido, pCarga);

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      PreparaEtiqueta;
      ImprimirEtiqueta;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.ImprimirPedido1Click(Sender: TObject);
begin
  inherited;
  UClassCarga.ImprimirPedidosCarga(DMCarga.fdqryLISTA_CARGA_ITEMPEV_ID.AsInteger, 0);
end;

procedure TFrmManCargaFaturar.ImprimirRomaneio1Click(Sender: TObject);
begin
  inherited;
  UClassCarga.ImprimirRomaneioCarga(DMCarga.fdqryLISTA_CARGA_ITEMPEV_ID.AsInteger, 0);
end;

procedure TFrmManCargaFaturar.JuntarPedidos1Click(Sender: TObject);
var
  AberturaJuntar: TParametro;
begin
  inherited;
  AberturaJuntar.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
  FrmJuntarPedidosVenda := TFrmJuntarPedidosVenda.Create(Self, 'CARGA', AberturaJuntar);
  try
    FrmJuntarPedidosVenda.ShowModal;
  finally
    FreeAndNil(FrmJuntarPedidosVenda);
    DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
    UClassCarga.CalcularValorCarga(Acao);
  end;
end;

procedure TFrmManCargaFaturar.pgcCargaChange(Sender: TObject);
begin
  inherited;
  // Gravar e comitar nota para evitar conflito
  if (DMCarga.fdqryLISTA_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMCarga.fdqryLISTA_NOTA_FISCAL.Post;
  // Comitar
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.CommitRetaining;
  // Comitar e fechar Transação
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;

  if (pgcCarga.ActivePage = tsNotasFiscais) then
  begin
    if (Acao <> 'F') then
      Exit;
    btnStatusClick(nil);
    UClassCarga.AlterarSelecaoNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, 'N');
    DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
    UClassCarga.CalcularValorCarga(Acao);
    AjustarControlesTela('NFE')
  end
  else
  if (pgcCarga.ActivePage = tsOutrasInformacoes) then
    AjustarControlesTela('ACERTO')
  else
  if (pgcCarga.ActivePage = tsProdutos) then
    DMCarga.fdqryLISTA_CARGA_PRODUTO.Refresh
  else
  if (pgcCarga.ActivePage = tsFinanceiro) then
    UClassCarga.AbrirQueryRecebimentos(DMCarga.fdqryTB_CARGACARG_ID.AsInteger)
  else
  if (pgcCarga.ActivePage = tsBorderoRecebimento) then
    UClassCarga.AbrirQueryBorderosRec(DMCarga.fdqryTB_CARGACARG_ID.AsInteger)
  else
  if (pgcCarga.ActivePage = tsChequesRecebidos) then
    UClassCarga.AbrirQueryChequeRec(DMCarga.fdqryTB_CARGACARG_ID.AsInteger)
  else
  if (pgcCarga.ActivePage = tsDevolucao) then
    UClassCarga.AbrirQueryDevolucao(DMCarga.fdqryTB_CARGACARG_ID.AsInteger)
  else
  if (pgcCarga.ActivePage = tsMovCaixa) then
    UClassCarga.AbrirQueryMovCaixa(DMCarga.fdqryTB_CARGACARG_ID.AsInteger)
  else
  if (pgcCarga.ActivePage = tsPagamentos) then
    UClassCarga.AbrirQueryPagamentos(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
end;

procedure TFrmManCargaFaturar.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString, DMCarga.fdtrnsCarga);
  end
end;

procedure TFrmManCargaFaturar.PreparaEtiqueta;
var
  vQtdeEtiqueta, i: Integer;
  vPedido: string;
begin
  vQtdeEtiqueta := 0;
  i := 0;
  DMPedidoVenda.fdmEtiquetas.Close;
  DMPedidoVenda.fdmEtiquetas.Open;
  DMPedidoVenda.fdmEtiquetas.EmptyDataSet;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.First;

  while not(DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Eof) do
  begin

    vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsInteger;

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger > 0) then
      vPedido := 'Nota Fiscal: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger)
    else
      vPedido := 'Pedido: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger);

    //for i := 1 to vQtdeEtiqueta do
    For i := 1 to vQtdeEtiqueta do
    begin
      DMPedidoVenda.fdmEtiquetas.Insert;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := 'Cliente: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := 'Cidade.: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                              ' - ' +
                                                              DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString := 'Produto.: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

        if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsInteger > 0) then
        begin
          DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := FormatFloat('000', i) +
                                                                '/' +
                                                                FormatFloat('000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsFloat) +
                                                                StringOfChar(' ', 20) +
                                                                vPedido;
        end
        else
        begin
          DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := '001/001' +
                                                                StringOfChar(' ', 10) +
                                                                vPedido;
        end;

      DMPedidoVenda.fdmEtiquetas.Post;
    end;

    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;
  end;

  DMPedidoVenda.fdmEtiquetas.Refresh;
end;

procedure TFrmManCargaFaturar.rdprntEtiquetaPedidoNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
  vLinha := 0;
end;

function TFrmManCargaFaturar.ValidarCampos(var mensagem: string): Boolean;
begin
  if (Acao = 'R') then
  begin
    if not(dbedtCARG_DT_CHEGADA.Date > 0) then
    begin
      mensagem := ' O campo obrigatório DATA DE CHEGADA está em branco! - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcCarga.ActivePage := tsOutrasInformacoes;
      dbedtCARG_DT_CHEGADA.SetFocus;
      Result := False;
      Exit;
    end;

    if (DMCarga.fdqryTB_CARGACARG_DT_CONFERENCIA.AsDateTime > 0) then
    begin
      Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
      try
        if (FrmManLiberacaoSenha.ShowModal = mrOk) then
        begin
          DMCarga.fdqryTB_CARGACARG_USUARIO_CONFERENCIA.AsInteger  := FrmManLiberacaoSenha.vUsuarioLiberacao;
        end
        else
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          pgcCarga.ActivePage := tsOutrasInformacoes;
          dbedtCARG_DT_CONFERENCIA.SetFocus;
          mensagem := 'É necessário informar a Senha de Liberação para comprovar a coferência - VERIFIQUE';

          DMCarga.fdqryTB_CARGACARG_DT_CONFERENCIA.Clear;
          DMCarga.fdqryTB_CARGACARG_USUARIO_CONFERENCIA.Clear;
          Result := False;
          Exit;
        end;
      finally
        FreeAndNil(FrmManLiberacaoSenha);
      end;
    end;
  end;

  Result := True;
end;

end.
