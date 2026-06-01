unit UManHospedagem;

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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridBandedTableView,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit,
  cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxMaskEdit, cxSpinEdit,
  cxTimeEdit, UManHospedagemProduto, UManHospedes, cxImageComboBox, cxMemo,
  cxCurrencyEdit, cxCheckBox, UDMBase, UManChequeRecebido, UDMContaBancaria,
  UClassContaBancaria, UManHospedagemPrazo, cxDropDownEdit, cxCalc, dxGDIPlusClasses,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations, cxButtons,
  UClassGlobal, dxBarBuiltInMenu, cxPC;

type
  TFrmManHospedagem = class(TFrmManPadrao)
    pgcDetalhes: TcxPageControl;
    tsHospedes: TcxTabSheet;
    tsProdutos: TcxTabSheet;
    pnlItens: TPanel;
    cxgrdHospedes: TcxGrid;
    cxgrdbtblvwHospedes: TcxGridDBTableView;
    cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnVisualizarHospede: TBitBtn;
    btnIncluirHospede: TBitBtn;
    btnAlterarHospede: TBitBtn;
    btnExcluirHospede: TBitBtn;
    Panel1: TPanel;
    cxgrdProdutos: TcxGrid;
    cxgrdbtblvwProdutos: TcxGridDBTableView;
    cxGridBandedTableView1: TcxGridBandedTableView;
    cxGridLevel1: TcxGridLevel;
    Panel2: TPanel;
    btnVisualizarProduto: TBitBtn;
    btnIncluirProduto: TBitBtn;
    btnAlterarProduto: TBitBtn;
    btnExcluirProduto: TBitBtn;
    grpCabecalho: TGroupBox;
    lbl12: TLabel;
    lbl20: TLabel;
    lbl17: TLabel;
    btnAlterarApto: TSpeedButton;
    btnIncluirApto: TSpeedButton;
    lbl1: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    Label3: TLabel;
    Label4: TLabel;
    btnIncluirConvenio: TSpeedButton;
    btnAlterarConvenio: TSpeedButton;
    Label5: TLabel;
    dbcbbHOS_STATUS: TJvDBComboBox;
    dbedtHOS_ID: TcxDBTextEdit;
    dbedtHOS_APARTAMENTO: TJvDBComboEdit;
    edtDescricaoApto: TcxTextEdit;
    edtTipoApto: TcxTextEdit;
    edtNomeCliente: TcxTextEdit;
    dbedtHOS_CLIENTE: TJvDBComboEdit;
    edtNomeConvenio: TcxTextEdit;
    dbedtHOS_CONVENIO: TJvDBComboEdit;
    cxgrdbtblvwHospedesHHOS_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwHospedesUSU_NOME: TcxGridDBColumn;
    cxgrdbtblvwHospedesCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_DATA_CHEGADA: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_HORA_CHEGADA: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_DATA_SAIDA: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_HORA_SAIDA: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_DATA: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_HORA: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwProdutosPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwProdutosUSU_NOME: TcxGridDBColumn;
    Label18: TLabel;
    dbedtHOS_VALOR_DIARIA: TJvDBCalcEdit;
    tsObservacao: TcxTabSheet;
    Panel3: TPanel;
    dbedtHOS_OBSERVACAO: TcxDBMemo;
    gridItensDBTableViewHospedesHHOS_PLACA: TcxGridDBColumn;
    tsFinalizar: TcxTabSheet;
    pnlFinalizarCupom: TPanel;
    pnlPgtoDigitacao: TPanel;
    pnlPagamento: TPanel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl8: TLabel;
    Label19: TLabel;
    edtValorFPG: TJvCalcEdit;
    dbedtHOS_VALOR_RECEBER: TcxDBCurrencyEdit;
    pnlFormaPagto: TPanel;
    cxgrdFormasPagamento: TcxGrid;
    cxgrdbtblvwFormasPagamentoDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdlvlFormasPagamentoLevel1: TcxGridLevel;
    pnlPgtoMostra: TPanel;
    pnlTopo: TPanel;
    Label22: TLabel;
    Label25: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    dbedtHOS_ID2: TcxDBTextEdit;
    edtTipoApto2: TcxTextEdit;
    edtNomeCliente2: TcxTextEdit;
    grpTotalizadores: TGroupBox;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    lblDiferenca: TLabel;
    Label36: TLabel;
    dbedtHOS_VALOR_ACRESCIMO: TcxDBCurrencyEdit;
    dbedtHOS_SUB_TOTAL: TcxDBCurrencyEdit;
    dbedtHOS_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtHOS_VALOR_RECEBIDO: TcxDBCurrencyEdit;
    dbedtHOS_VALOR_DESCONTO: TcxDBCurrencyEdit;
    Label21: TLabel;
    Label35: TLabel;
    dbedtHOS_APARTAMENTO2: TcxDBTextEdit;
    dbedtHOS_CLIENTE2: TcxDBTextEdit;
    dbchkHOS_TIPO_DESCONTO: TcxDBCheckBox;
    dbchkHOS_TIPO_ACRESCIMO: TcxDBCheckBox;
    pgcFinanceiro: TcxPageControl;
    tsRecebimentos: TcxTabSheet;
    pnlRecebimento: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    tsChequeRecebido: TcxTabSheet;
    pnlChequeRecebidos: TPanel;
    cxgrdCheques: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_ID: TcxGridDBColumn;
    cxGridDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1EMT_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_BOLETO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    Label20: TLabel;
    Label26: TLabel;
    dbedtHOS_DT_TERMINO2: TJvDBDateEdit;
    cxdbtmdtHOS_HR_TERMINO: TcxDBTimeEdit;
    dbedtHOS_TOTAL_PRODUTOS: TcxDBCurrencyEdit;
    dbedtHOS_TOTAL_DIARIA: TcxDBCurrencyEdit;
    dbedtHOS_ACRESCIMO: TJvDBCalcEdit;
    dbedtHOS_DESCONTO: TJvDBCalcEdit;
    Label37: TLabel;
    Label38: TLabel;
    dbedtHOS_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    Label39: TLabel;
    Label40: TLabel;
    dbedtHOS_DT_INICIO1: TJvDBDateEdit;
    cxdbtmdtHOS_HR_INICIO1: TcxDBTimeEdit;
    edtNomeApartamento1: TcxTextEdit;
    Label41: TLabel;
    dbedtHOS_VALOR_DIARIA2: TJvDBCalcEdit;
    cxgrdRecebimentosDBTableView1REC_ESPECIE_MOEDA: TcxGridDBColumn;
    edtDiferenca: TJvCalcEdit;
    tsMovCaixa: TcxTabSheet;
    pnl1: TPanel;
    cxgrdMovCaixa: TcxGrid;
    cxgrdbtblvwMovCaixa: TcxGridDBTableView;
    cxgrdbclmnMovCaixaMOV_STATUS: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ID: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_VALOR: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaPLC_CODIGO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaPLC_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_USUARIO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaUSU_NOME: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ID_ORIGEM: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    pnlDetalhes: TPanel;
    grpReserva: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label12: TLabel;
    Label16: TLabel;
    dbedtHOS_DT_CHEGADA: TJvDBDateEdit;
    cxdbtmdtHOS_HR_CHEGADA: TcxDBTimeEdit;
    dbedtHOS_DT_SAIDA: TJvDBDateEdit;
    cxdbtmdtHOS_HR_SAIDA: TcxDBTimeEdit;
    grpHospedagem: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbedtHOS_DT_INICIO: TJvDBDateEdit;
    cxdbtmdtHOS_HR_INICIO: TcxDBTimeEdit;
    dbedtHOS_DT_TERMINO: TJvDBDateEdit;
    cxDBTimeEdit3: TcxDBTimeEdit;
    grpDetalheReserva: TGroupBox;
    Label24: TLabel;
    Label15: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label17: TLabel;
    dbedtHOS_PESSOA_RESERVOU: TcxDBTextEdit;
    dbedtHOS_TELEFONE_RESERVOU: TcxDBTextEdit;
    dbedtHOS_USUARIO: TcxDBTextEdit;
    edtNomeUsuarioBloqueio: TcxTextEdit;
    dbedtHOS_DT_LANCAMENTO: TcxDBTextEdit;
    tsValorDiaria: TcxTabSheet;
    Panel4: TPanel;
    Panel5: TPanel;
    btnVisualizarValores: TBitBtn;
    btnIncluirValores: TBitBtn;
    btnAlterarValores: TBitBtn;
    btnExcluirValores: TBitBtn;
    tsValores: TcxTabSheet;
    Panel6: TPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridBandedTableView3: TcxGridBandedTableView;
    cxGridLevel4: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridBandedTableView2: TcxGridBandedTableView;
    cxGridLevel5: TcxGridLevel;
    gridItensDBTableViewGridDBTableView3HOSV_DATA_VALOR: TcxGridDBColumn;
    gridItensDBTableViewGridDBTableView3HOSV_NOVO_VALOR: TcxGridDBColumn;
    gridItensDBTableViewGridDBTableView3HOSV_QTDE_HOSPEDE: TcxGridDBColumn;
    tsHospAnterior: TcxTabSheet;
    pnl2: TPanel;
    cxgrdHistorico: TcxGrid;
    cxgrdbtblvwHistorico: TcxGridDBTableView;
    cxgrdbndtblvw1: TcxGridBandedTableView;
    cxgrdlvlHistorico: TcxGridLevel;
    gridItensDBTableViewHistoricoHOS_APARTAMENTO: TcxGridDBColumn;
    gridItensDBTableViewHistoricoHOS_DT_SAIDA: TcxGridDBColumn;
    gridItensDBTableViewHistoricoHOS_ID: TcxGridDBColumn;
    gridItensDBTableViewHistoricoHOS_DT_CHEGADA: TcxGridDBColumn;
    gridItensDBTableViewHistoricoHOS_HR_CHEGADA: TcxGridDBColumn;
    gridItensDBTableViewHistoricoHOS_HR_SAIDA: TcxGridDBColumn;
    gridItensDBTableViewHistoricoHOS_VALOR_TOTAL: TcxGridDBColumn;
    tsLigacoes: TcxTabSheet;
    cxgrdLigacoes: TcxGrid;
    cxgrdbtblvwLigacoes: TcxGridDBTableView;
    cxgrdbndtblvw2: TcxGridBandedTableView;
    cxgrdlvl2: TcxGridLevel;
    gridItensDBTableView1LigacoesHLIG_DATA: TcxGridDBColumn;
    gridItensDBTableView1LigacoesHLIG_HORA: TcxGridDBColumn;
    gridItensDBTableView1LigacoesHLIG_DURACAO: TcxGridDBColumn;
    gridItensDBTableView1LigacoesHLIG_TELEFONE: TcxGridDBColumn;
    gridItensDBTableView1LigacoesHLIG_VALOR: TcxGridDBColumn;
    dbedtHOS_VALOR_LIGACAO: TcxDBCurrencyEdit;
    Label34: TLabel;
    dbedtHOS_PLACA: TcxDBTextEdit;
    Label42: TLabel;
    btnPesquisaTabPreco: TSpeedButton;
    Label23: TLabel;
    dbedtHOS_QTDE_HOSPEDE: TJvDBCalcEdit;
    cxgrdbclmnHistoricoColumn1: TcxGridDBColumn;
    cxgrdbclmnHHOS_STATUS: TcxGridDBColumn;
    lbl2: TLabel;
    img2: TImage;
    lbl5: TLabel;
    img1: TImage;
    btnLimparFinanceiro: TcxButton;
    btnImprimirParcial: TcxButton;
    btnReceberParcial: TcxButton;
    Label43: TLabel;
    edtUltimaDiaria: TcxCurrencyEdit;
    procedure dbedtHOS_APARTAMENTOButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnVisualizarHospedeClick(Sender: TObject);
    procedure btnIncluirHospedeClick(Sender: TObject);
    procedure btnAlterarHospedeClick(Sender: TObject);
    procedure btnExcluirHospedeClick(Sender: TObject);
    procedure btnVisualizarProdutoClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnExcluirProdutoClick(Sender: TObject);
    procedure dbedtHOS_APARTAMENTOExit(Sender: TObject);
    procedure btnIncluirAptoClick(Sender: TObject);
    procedure btnAlterarAptoClick(Sender: TObject);
    procedure dbedtHOS_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtHOS_CLIENTEExit(Sender: TObject);
    procedure btnIncluirConvenioClick(Sender: TObject);
    procedure btnAlterarConvenioClick(Sender: TObject);
    procedure dbedtHOS_CONVENIOExit(Sender: TObject);
    procedure dbedtHOS_CONVENIOButtonClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtHOS_APARTAMENTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtHOS_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtHOS_CONVENIOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure pgcDetalhesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure dbedtHOS_DT_TERMINO2Exit(Sender: TObject);
    procedure dbedtHOS_DESCONTOExit(Sender: TObject);
    procedure dbedtHOS_ACRESCIMOExit(Sender: TObject);
    procedure dbchkHOS_TIPO_ACRESCIMOPropertiesEditValueChanged(
      Sender: TObject);
    procedure dbchkHOS_TIPO_DESCONTOPropertiesEditValueChanged(Sender: TObject);
    procedure btnLimparFinanceiroClick(Sender: TObject);
    procedure dbedtHOS_CAIXAExit(Sender: TObject);
    procedure dbedtHOS_CAIXAButtonClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure cxgrdFormasPagamentoEnter(Sender: TObject);
    procedure edtValorFPGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtHOS_CAIXAEnter(Sender: TObject);
    procedure pgcFinanceiroEnter(Sender: TObject);
    procedure cxgrdMovCaixaEnter(Sender: TObject);
    procedure cxgrdChequesEnter(Sender: TObject);
    procedure cxgrdRecebimentosEnter(Sender: TObject);
    procedure dbedtHOS_VALOR_DIARIA2Enter(Sender: TObject);
    procedure dbedtHOS_DT_TERMINO2Enter(Sender: TObject);
    procedure cxdbtmdtHOS_HR_TERMINOEnter(Sender: TObject);
    procedure dbchkHOS_TIPO_ACRESCIMOEnter(Sender: TObject);
    procedure dbedtHOS_VALOR_DIARIA2Exit(Sender: TObject);
    procedure dbedtHOS_ACRESCIMOEnter(Sender: TObject);
    procedure dbedtHOS_DESCONTOEnter(Sender: TObject);
    procedure btnImprimirParcialClick(Sender: TObject);
    procedure dbedtHOS_DT_CHEGADAExit(Sender: TObject);
    procedure btnVisualizarValoresClick(Sender: TObject);
    procedure btnIncluirValoresClick(Sender: TObject);
    procedure btnAlterarValoresClick(Sender: TObject);
    procedure btnExcluirValoresClick(Sender: TObject);
    procedure dbedtHOS_DT_INICIO1Exit(Sender: TObject);
    procedure cxdbtmdtHOS_HR_INICIO1Exit(Sender: TObject);
    procedure cxdbtmdtHOS_HR_TERMINOExit(Sender: TObject);
    procedure btnPesquisaTabPrecoClick(Sender: TObject);
    procedure btnReceberParcialClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosApto;
    procedure CarregarDadosCliente;
    procedure CarregarDadosConvenio;
    procedure CarregarDadosUsuario;
    procedure AbrirManutencaoHospede;
    procedure AbrirManutencaoProduto;
    procedure AbrirManutencaoValores;
    procedure AbrirManutencaoCheque();
    procedure PagarCartaoDebito();
    procedure AbrirTelaPrazo();
    procedure CarregarDadosCaixa();
    procedure EfetuarPagamento();

    procedure CarregarUltimaDiariaCliente;

  public
    { Public declarations }
  end;

var
  FrmManHospedagem: TFrmManHospedagem;
  vAcaoHospede, vAcaoProduto, vAcaoFinalizar, vAcaoValores: string;
  vApartamento, vTipoId: Integer;

implementation

uses
  UDMHospedagem, UClassHospedagem, UDMApto, UClassApto, UntPesquisar, UManApto, UDMCliente, UClassCliente, UClassTipoApto, UDMUsuario, UClassUsuario, UManCliente,
  UClassCaixa, UDMCaixa, URelOpcaoHospedagem, UManHospedagemValores, UClassTabelaPrecoApto, UDMTabelaPrecoApto, UManRecebimentoHotel;

{$R *.dfm}

procedure TFrmManHospedagem.AbrirManutencaoCheque;
var
  vParametroCheque: TParametro;
begin
  try
    vParametroCheque.pInteger01 := 0;
    vParametroCheque.pInteger02 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger;
    vParametroCheque.pString01  := 'HOSPEDAGEM';
    vParametroCheque.pInteger03 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
    vParametroCheque.pInteger04 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CAIXA.AsInteger;
    vParametroCheque.pInteger05 := 0; //conta crédito;
    vParametroCheque.pCurrency01 := edtValorFPG.Value;
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, 'I', vParametroCheque);
    if (FrmManChequeRecebido.ShowModal = mrOK) then
      UClassHospedagem.LancarValorEntrada(edtValorFPG.Value, 'S');
  finally
    FrmManChequeRecebido.Release;
  end;
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  edtValorFPG.SetFocus;
end;

procedure TFrmManHospedagem.AbrirManutencaoHospede;
var
  vAberturaHospede: TParametro;
begin
  if (DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.RecordCount = 0) and (vAcaoHospede <> 'I') then
    Exit;
  try
    InitParametro(vAberturaHospede);
    vAberturaHospede.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
    vAberturaHospede.pInteger02 := DMHospedagem.fdqryLISTA_HOSP_HOSPEDEHHOS_SEQUENCIA.AsInteger;
    vAberturaHospede.pString01  := 'HOSPEDE';
    FrmManHospedes := TFrmManHospedes.Create(Self, vAcaoHospede, vAberturaHospede);
    FrmManHospedes.ShowModal;
  finally
    FrmManHospedes.Release;
  end;
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Refresh;
  cxgrdHospedes.SetFocus;
end;

procedure TFrmManHospedagem.AbrirManutencaoProduto;
begin
  if (DMHospedagem.fdqryLISTA_HOSP_PRODUTO.RecordCount = 0) and (vAcaoProduto <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMHospedagem.fdqryLISTA_HOSP_PRODUTOHPRD_SEQUENCIA.AsInteger;;
    FrmManHospedagemProduto := TFrmManHospedagemProduto.Create(Self, vAcaoProduto, ParametroAbertura);
    FrmManHospedagemProduto.ShowModal;
  finally
    FrmManHospedagemProduto.Release;
  end;
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Refresh;
  cxgrdProdutos.SetFocus;
end;

procedure TFrmManHospedagem.AbrirManutencaoValores;
begin
  if (DMHospedagem.fdqryLISTA_HOSP_VALORES.RecordCount = 0) and (vAcaoValores <> 'I') then
    Exit;
  try
    DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Refresh;
    ParametroAbertura.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
    ParametroAbertura.pData01 := DMHospedagem.fdqryLISTA_HOSP_VALORESHOSV_DATA_VALOR.AsDateTime;
    ParametroAbertura.pInteger02 := vTipoId;
    frmManHospedagemValores := TfrmManHospedagemValores.Create(Self, vAcaoValores, ParametroAbertura);
    frmManHospedagemValores.ShowModal;
  finally
    frmManHospedagemValores.Release;
  end;
  DMHospedagem.fdqryLISTA_HOSP_VALORES.Refresh;
  cxGrid2.SetFocus;
end;

procedure TFrmManHospedagem.AbrirTelaPrazo;
var
  vAberturaMovBanc: TParametro;
begin
  vAberturaMovBanc.pCurrency01 := StrToCurrDef(edtValorFPG.Text, 0);
  DMHospedagem.fdmtbRECEBIMENTO.Open;
  FrmManHospedagemPrazo := TFrmManHospedagemPrazo.Create(self, Acao, vAberturaMovBanc);
  try
    if (FrmManHospedagemPrazo.ShowModal = mrOk) then
    begin
      edtValorFPG.Text := FormatCurr(',0.00', FrmManHospedagemPrazo.edtValor.Value);

      UClassHospedagem.MovimentarConta(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CAIXA.AsInteger,
                                       DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString,
                                       'C',
                                       edtValorFPG.Value);

      UClassHospedagem.GerarRecebimentosPravoPDV();
    end;
  finally
    FreeAndNil(FrmManHospedagemPrazo);
    DMHospedagem.fdmtbRECEBIMENTO.Close;
  end;
end;

procedure TFrmManHospedagem.AjustarControlesTela(pSituacao: string);
begin
  pnlDadosPrincipais.Enabled := True;
  pnlDados.Enabled := True;

  if (pSituacao = 'SHOW') then
  begin
    tsDadosPrincipais.TabVisible := not(Acao = 'F');
    tsFinalizar.TabVisible := (Acao <> 'I') and (Acao <> 'A') and (Acao <> 'R') and (Acao <> 'G');
    tsDadosPrincipais.Visible := True;

    grpCabecalho.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'G');
    pnlDetalhes.Enabled := (Acao = 'I') or (Acao = 'A') or (Acao = 'G');
    btnIncluirHospede.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'G');
    btnAlterarHospede.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'G');
    btnExcluirHospede.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'G');
    btnIncluirProduto.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'G');
    btnAlterarProduto.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'G');
    btnExcluirProduto.Visible := (Acao = 'I') or (Acao = 'A') or (Acao = 'G');
    btnReceberParcial.Visible := (Acao = 'G');
    btnReceberParcial.Enabled := (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger > 0);

    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcDetalhes.ActivePage := tsHospedes;
    btnLimparFinanceiro.Visible := (Acao = 'F');

    CarregarDadosCliente;
    CarregarDadosApto;
    CarregarDadosUsuario;
    CarregarDadosConvenio;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtHOS_APARTAMENTO.SetFocus
    else
    if (Acao = 'G') then
    begin
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_INICIO.AsDateTime := getDate;
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_INICIO.AsDateTime := getNow;

      if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsString = EmptyStr) then
        dbedtHOS_CLIENTE.SetFocus
      else
        dbedtHOS_DT_INICIO.SetFocus;
    end
    else
    if (Acao = 'F') then
    begin
      CarregarDadosCaixa;
      //UClassHospedagem.AbrirFormasPagto();
      pgcManutencao.ActivePageIndex := tsFinalizar.PageIndex;
      pgcFinanceiro.ActivePageIndex := tsRecebimentos.PageIndex;

      if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime = 0) then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime := getDate;

      if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime = 0) then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsDateTime := getNow;

      AjustarControlesTela('RECEBER');

      edtValorFPG.SetFocus;
    end;
  end
  else
  if (pSituacao = 'RECEBER') then
  begin
    if not(DMHospedagem.fdqryLISTA_FORMA_PGTO.RecordCount > 0) then
    begin
      MessageDlg('Antes de prosseguir configure as formas de pagamento.' + sLineBreak +
                 'Na opção [Usar a Forma] marque o campo:' + sLineBreak +
                 '[Pré-Venda/NFC-e/Hotel]', mtWarning, [mbOK], 0);
    end;

    //Importa as ligações do arquivo BILHE2.txt
    if FileExists(DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO_LIGACAO.AsString) then
      UClassHospedagem.LerArquivoLigacoesEfetuadas;

    //Calcula os valores
    UClassHospedagem.CalcularValorHospedagem(Acao);

    pgcManutencao.ActivePageIndex := tsFinalizar.PageIndex;
    pnlTopo.Enabled := (Acao = 'F');
    pnlPgtoDigitacao.Enabled := (Acao = 'F');

    if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency > 0) then
    begin
      lblDiferenca.Caption := 'Troco';
      edtDiferenca.DisabledTextColor := clRed;
      edtDiferenca.Value := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency;
    end
    else
    begin
      lblDiferenca.Caption := 'Valor Faltante';
      edtDiferenca.DisabledTextColor := clBlack;
      edtDiferenca.Value := (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency * -1);
    end;

    if (Acao = 'F') then
    begin
      if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency < 0) then
        edtValorFPG.Value := (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency * -1)
      else
        edtValorFPG.Value := 0;
    end
    else
      pgcFinanceiro.SetFocus;

    edtNomeApartamento1.Text := edtDescricaoApto.Text;
  end;
end;

procedure TFrmManHospedagem.btnAlterarAptoClick(Sender: TObject);
var
  vAberturaApto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger > 0))then
    Exit;
  vAberturaApto.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger;
  try
    frmManApto := TfrmManApto.Create(Self, 'A', vAberturaApto);
    frmManApto.ShowModal;
  finally
    frmManApto.Release;
  end;
  CarregarDadosApto;
end;

procedure TFrmManHospedagem.btnAlterarHospedeClick(Sender: TObject);
begin
  inherited;
  vAcaoHospede := 'A';
  AbrirManutencaoHospede;
end;

procedure TFrmManHospedagem.btnAlterarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'A';
  AbrirManutencaoProduto;
end;

procedure TFrmManHospedagem.btnAlterarValoresClick(Sender: TObject);
begin
  inherited;
  vAcaoValores := 'A';
  AbrirManutencaoValores;
end;

procedure TFrmManHospedagem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Hospedagem?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassHospedagem.FinalizarCadastro('CAN', vAcaoFinalizar);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSPEDAGEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (Acao = 'F') and (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency < 0) then
    begin
      MessageDlg('Valor à receber não foi todo informado. Verifique!', mtConfirmation, [mbOk], 0);
      Exit;
    end;

    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'G')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if (Acao = 'G') or (Acao = 'A') then
    begin
      if not(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIARIA.AsInteger > 0) then
      begin
        MessageDlg('Valor da Diáriao não pode ser vazio. - VERIFIQUE!', mtWarning, [mbOK], 0);
        pgcManutencao.ActivePage := tsDadosPrincipais;
        btnPesquisaTabPrecoClick(Self);
        Exit;
      end;
    end;

    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Hospedagem?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassHospedagem.FinalizarCadastro('CON', vAcaoFinalizar);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSPEDAGEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.btnExcluirHospedeClick(Sender: TObject);
begin
  inherited;
  vAcaoHospede := 'E';
  AbrirManutencaoHospede;
end;

procedure TFrmManHospedagem.btnExcluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'E';
  AbrirManutencaoProduto;
end;

procedure TFrmManHospedagem.btnExcluirValoresClick(Sender: TObject);
begin
  inherited;
  vAcaoValores := 'E';
  AbrirManutencaoValores;
end;

procedure TFrmManHospedagem.btnImprimirParcialClick(Sender: TObject);
begin
  inherited;
  UClassHospedagem.ImprimirResumoHospedagem;
end;

procedure TFrmManHospedagem.btnIncluirAptoClick(Sender: TObject);
var
  vAberturaApto: TParametro;
begin
  inherited;
  vAberturaApto.pInteger01 := 0;
  try
    frmManApto := TfrmManApto.Create(Self, 'I', vAberturaApto);
    frmManApto.ShowModal;
  finally
    frmManApto.Release;
  end;
end;

procedure TFrmManHospedagem.btnIncluirHospedeClick(Sender: TObject);
begin
  inherited;
  vAcaoHospede := 'I';
  AbrirManutencaoHospede;
end;

procedure TFrmManHospedagem.btnIncluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'I';
  AbrirManutencaoProduto;
end;

procedure TFrmManHospedagem.btnIncluirValoresClick(Sender: TObject);
begin
  inherited;
  vAcaoValores := 'I';
  AbrirManutencaoValores;
end;

procedure TFrmManHospedagem.btnLimparFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if not(MessageDlg('Deseja realmente limpar o financeiro?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;

    UClassHospedagem.ExcluirFinanceiro();

    edtValorFPG.Value := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBER.AsCurrency;
    edtValorFPG.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSPEDAGEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.btnPesquisaTabPrecoClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPrecoApto.RetornaQueryPesquisa(vTipoId,
                                                                                        DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.RecordCount), 900, 600);
  FrmPesquisar.Caption := Self.Caption + 'Tabela de Preço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIARIA.AsCurrency := DMTabelaPrecoApto.fdqryPESQUISA_TAB_PRECOTPA_VALOR.AsCurrency;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManHospedagem.btnReceberParcialClick(Sender: TObject);
begin
  inherited;
  UClassHospedagem.CalcularValorHospedagem(Acao);

  if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency >= 0) then
  begin
    MessageDlg('Não existe valor a ser recebido!', mtInformation, [mbOK], 0);
    exit;
  end;

  try
    Application.CreateForm(TfrmManRecebimentoHotel, frmManRecebimentoHotel);
    frmManRecebimentoHotel.Acao := 'P';
    frmManRecebimentoHotel.ShowModal;
  finally
    FreeAndNil(frmManRecebimentoHotel);
  end;

//  try
//    ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
//    ParametroAbertura.pData02 := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_OUT.AsDateTime;
//    frmManRecebimentoHotel := TfrmManRecebimentoHotel.Create(Self, 'P', ParametroAbertura);
//    frmManRecebimentoHotel.ShowModal;
//  finally
//    frmManRecebimentoHotel.Release;
//  end;

end;

procedure TFrmManHospedagem.btnVisualizarHospedeClick(Sender: TObject);
begin
  inherited;
  vAcaoHospede := 'V';
  AbrirManutencaoHospede;
end;

procedure TFrmManHospedagem.btnVisualizarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'V';
  AbrirManutencaoProduto;
end;

procedure TFrmManHospedagem.btnVisualizarValoresClick(Sender: TObject);
begin
  inherited;
  vAcaoValores := 'V';
  AbrirManutencaoValores;
end;

procedure TFrmManHospedagem.CarregarDadosApto;
var
  vApto: TApto;
  vTipoApto: TTipoApto;
begin
  edtDescricaoApto.Clear;
  edtTipoApto.Clear;
  if (dbedtHOS_APARTAMENTO.Text = EmptyStr) then
    Exit;
  vApto := UClassApto.RetornaDadosApto(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger);

  if (Acao = 'I') or (Acao = 'A') or (Acao = 'G') then
  begin
    if (vApto.PAptoId = 0) then
    begin
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.Clear;
      dbedtHOS_APARTAMENTO.SetFocus;
      raise Exception.Create('Apartamento informado não existe.');
    end;

    if (vApto.PAptoId <> 0)then
    begin
      if (vApartamento <> DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger) then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIARIA.AsCurrency := vApto.PAptoValor
      else
      if not(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIARIA.AsCurrency > 0) then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIARIA.AsCurrency := vApto.PAptoValor;

      vApartamento := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger;
    end;
  end;

  edtDescricaoApto.Text := vApto.PAptoDesc;
  vTipoApto := UClassTipoApto.RetornaDadosTipoApto(vApto.PAptoTipo);

  if (vTipoApto.PTipoId <> 0) then
  begin
    edtTipoApto.Text := vTipoApto.PTipoDesc;
    vTipoId := vTipoApto.PTipoId;
  end;

  edtTipoApto2.Text := edtTipoApto.Text;
end;

procedure TFrmManHospedagem.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtHOS_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtHOS_CAIXA.Text));
  try
    if (Acao = 'F') then
    begin
      if (vCaixa.PCaxId = 0) then
      begin
        MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
        dbedtHOS_CAIXA.Clear;
        dbedtHOS_CAIXA.SetFocus;
        Exit;
      end;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManHospedagem.CarregarDadosCliente;
var
  vCliente: TCliente;
  vHospede: TParametro;
begin
  edtNomeCliente.Clear;
  if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsString = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'F') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.Clear;
        edtNomeCliente.Clear;
        dbedtHOS_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não existe.');
      end;
    end;
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    edtNomeCliente2.Text := edtNomeCliente.Text;

    if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_SAIDA.AsDateTime > 0) then
    begin
      if (not(vCliente.CliTipoPessoa = 'J') and
         (Acao = 'G'))
      then
      begin
        if not(VerificaSeJaExisteHospede(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger,
                                         DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger))
        then
        begin
          InitParametro(vHospede);
          vHospede.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
          vHospede.pInteger03 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger;

          UClassHospedagem.IniciarCadastroHospede('I', vHospede);
          UClassHospedagem.FinalizarCadastroHospede('CON', 'I');

          DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Refresh;
        end;
      end;
    end;

    UClassHospedagem.AbrirQueryHistorico(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger);

    btnReceberParcial.Enabled := (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger > 0);

    CarregarUltimaDiariaCliente;

  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManHospedagem.CarregarDadosConvenio;
//var
//  vConvenio: TConvenio;
begin
//  edtNomeConvenio.Clear;
//  if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CONVENIO.AsString = EmptyStr) then
//  begin
//    edtNomeConvenio.Clear;
//    Exit;
//  end;
//  vConvenio := UClassConvenio.RetornaDadosConvenio(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CONVENIO.AsInteger);
//  try
//    edtNomeConvenio.Text := vConvenio.PConNome;
//    if (vConvenio.PConId = 0) then
//    begin
//      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CONVENIO.Clear;
//      edtNomeConvenio.Clear;
//      dbedtHOS_CONVENIO.SetFocus;
//      raise Exception.Create('Convênio informado não existe.');
//    end;
//  finally
//    FreeAndNil(vConvenio);
//  end;
end;

procedure TFrmManHospedagem.CarregarDadosUsuario;
Var
  vUsuario: TUsuario;
begin
  edtNomeUsuarioBloqueio.Text := EmptyStr;
  vUsuario := TUsuario.Create;
  try
    if (not (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_USUARIO.AsInteger > 0)) then
      exit;
    vUsuario := UClassUsuario.RetornarDadosUsuario(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_USUARIO.AsInteger);
    edtNomeUsuarioBloqueio.Text := vUsuario.UsuNome;
    // se Não encontrar CIDADE para o ID informado
    if (vUsuario.UsuId = 0) then
    begin
      MessageDlg('Não existe Usuário Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_USUARIO.Clear;
    end;
  finally
    vUsuario.Free;
  end;
end;

procedure TFrmManHospedagem.CarregarUltimaDiariaCliente;
var
  vUltimaDiaria: Currency;
begin
  vUltimaDiaria := UClassHospedagem.BuscarUltimaDiariaCliente(
    TGlobal.GetInstance.EmpId,
    DMHospedagem.dsTB_HOSPEDAGEM.DataSet.FieldByName('HOS_CLIENTE').AsInteger,
    DMHospedagem.dsTB_HOSPEDAGEM.DataSet.FieldByName('HOS_ID').AsInteger
  );

  edtUltimaDiaria.Value := vUltimaDiaria;
end;

procedure TFrmManHospedagem.cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) and (edtValorFPG.Value > 0) then
  begin
    EfetuarPagamento;
  end;
end;

procedure TFrmManHospedagem.cxgrdChequesEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.cxgrdFormasPagamentoEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := not(Acao = 'F');
end;

procedure TFrmManHospedagem.cxgrdMovCaixaEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.cxgrdRecebimentosEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.dbchkHOS_TIPO_ACRESCIMOEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.dbchkHOS_TIPO_ACRESCIMOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbchkHOS_TIPO_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_ACRESCIMOEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.dbedtHOS_ACRESCIMOExit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_APARTAMENTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassApto.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Apartamentos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger := DMApto.fdqryPESQUISA_APTOAP_ID.AsInteger;
        CarregarDadosApto;
        dbedtHOS_APARTAMENTO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassApto.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_APARTAMENTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosApto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_APARTAMENTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtHOS_APARTAMENTO.text = EmptyStr) then
    dbedtHOS_APARTAMENTOButtonClick(self);
end;

procedure TFrmManHospedagem.dbedtHOS_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtHOS_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_CAIXAEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.dbedtHOS_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSPEDAGEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtHOS_CLIENTE.text = EmptyStr) then
    dbedtHOS_CLIENTEButtonClick(self);
end;

procedure TFrmManHospedagem.dbedtHOS_CONVENIOButtonClick(Sender: TObject);
begin
  inherited;
//  try
//    FrmPesquisar := TFrmPesquisar.Create(Self, UClassConvenio.RetornarQueryPesquisa, 890, 600);
//    try
//      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Convênios';
//      if (FrmPesquisar.ShowModal = mrOk) then
//      begin
//        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CONVENIO.AsInteger := DMConvenio.fdqryPESQUISA_CONVENIOCON_ID.AsInteger;
//        CarregarDadosConvenio;
//        dbedtHOS_CONVENIO.SetFocus;
//      end;
//    finally
//      FrmPesquisar.Release;
//      UClassConvenio.FecharQueryPesquisa;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManHospedagem.dbedtHOS_CONVENIOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvenio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_CONVENIOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtHOS_CONVENIO.text = EmptyStr) then
    dbedtHOS_CONVENIOButtonClick(self);
end;

procedure TFrmManHospedagem.dbedtHOS_DESCONTOEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.dbedtHOS_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_DT_CHEGADAExit(Sender: TObject);
begin
  inherited;
  if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_CHEGADA.AsDateTime > DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_SAIDA.AsDateTime) then
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_SAIDA.AsDateTime := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_CHEGADA.AsDateTime;
end;

procedure TFrmManHospedagem.dbedtHOS_DT_INICIO1Exit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_DT_TERMINO2Enter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.dbedtHOS_DT_TERMINO2Exit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.cxdbtmdtHOS_HR_INICIO1Exit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.cxdbtmdtHOS_HR_TERMINOEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.cxdbtmdtHOS_HR_TERMINOExit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.edtValorFPGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
    cxgrdFormasPagamento.SetFocus;
end;

procedure TFrmManHospedagem.EfetuarPagamento;
Begin
  if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CH') then
  begin
    AbrirManutencaoCheque;
  end
  else
  if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CD') then
  begin
    PagarCartaoDebito;
  end
  else
  if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
  begin
    AbrirTelaPrazo;
  end
  else
  if ((DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'PZ') or
     (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'BL') or
     (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'FT'))
  then
  begin
    AbrirTelaPrazo;
  end
  else
    UClassHospedagem.LancarValorEntrada(edtValorFPG.Value, 'S');

  DMHospedagem.fdqryLISTA_RECEBIMENTO.Refresh;
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.Refresh;
  UClassHospedagem.CalcularValorHospedagem(Acao);
  AjustarControlesTela('RECEBER');
end;

procedure TFrmManHospedagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //DMHospedagem.fdmtbFormasPagto.Close;
  DMHospedagem.fdqryLISTA_FORMA_PGTO.Close
end;

procedure TFrmManHospedagem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcDetalhes.ActivePage = tsHospedes) then
  begin
    if ((Key = VK_F4) and (btnVisualizarHospede.Enabled = True)) then
    begin
      btnVisualizarHospedeClick(Self);
      Exit;
    end
    else
    if ((Key = VK_F2) and (btnIncluirHospede.Enabled = True)) then
    begin
      btnIncluirHospedeClick(Self);
      Exit;
    end
    else
    if ((Key = VK_F3) and (btnAlterarHospede.Enabled = True)) then
    begin
      btnAlterarHospedeClick(Self);
      Exit;
    end
    else
    if ((Key = VK_F10) and (btnExcluirHospede.Enabled = True)) then
    begin
      btnExcluirHospedeClick(Self);
      Exit;
    end;
  end;
  if (pgcDetalhes.ActivePage = tsProdutos) then
  begin
    if ((Key = VK_F4) and (btnVisualizarProduto.Enabled = True)) then
    begin
      btnVisualizarProdutoClick(Self);
      Exit;
    end
    else
    if ((Key = VK_F2) and (btnIncluirProduto.Enabled = True)) then
    begin
      btnIncluirProdutoClick(Self);
      Exit;
    end
    else
    if ((Key = VK_F3) and (btnAlterarProduto.Enabled = True)) then
    begin
      btnAlterarProdutoClick(Self);
      Exit;
    end
    else
    if ((Key = VK_F10) and (btnExcluirProduto.Enabled = True)) then
    begin
      btnExcluirProdutoClick(Self);
      Exit;
    end;
  end;
end;

procedure TFrmManHospedagem.FormShow(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'G') and not(ParametroAbertura.pInteger01 > 0)) then
      vAcaoFinalizar := 'I'
    else
      vAcaoFinalizar := Acao;

    UClassHospedagem.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;

    vApartamento := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMApto.fdqryTB_APTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.PagarCartaoDebito;
var
  vBanco, vAgencia, vConta: string;
begin
  vConta := EmptyStr;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      vConta  := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
      vAgencia := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
      vBanco   := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
    end
    else
      Exit;
  finally
    FrmPesquisar.Release;
    UClassContaBancaria.FecharQueryPesquisa
  end;
  if (vConta <> EmptyStr) then
  begin
    UClassHospedagem.LancarMovimentacaoContaBancaria(vBanco, vAgencia, vConta, edtValorFPG.Value);
    UClassHospedagem.LancarValorEntrada(edtValorFPG.Value, 'S');
  end;
end;

procedure TFrmManHospedagem.dbedtHOS_VALOR_DIARIA2Enter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.dbedtHOS_VALOR_DIARIA2Exit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagem.pgcDetalhesChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsHospedes') then
    cxgrdHospedes.SetFocus
  else
  if (pgcManutencao.ActivePage.Name = 'tsProdutos') then
    cxgrdProdutos.SetFocus
  else
  if (pgcManutencao.ActivePage.Name = 'tsObservacao') then
    dbedtHOS_OBSERVACAO.SetFocus;
end;

procedure TFrmManHospedagem.pgcFinanceiroEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManHospedagem.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsFinalizar') then
    AjustarControlesTela('RECEBER');
end;

procedure TFrmManHospedagem.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    vAberturaCliente.pString01 := 'HOSPEGEM';
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManHospedagem.btnIncluirConvenioClick(Sender: TObject);
var
  vAberturaCon: TParametro;
begin
  inherited;
  vAberturaCon.pInteger01 := 0;
//  try
//    frmManConvenio := TfrmManConvenio.Create(Self, 'I', vAberturaCon);
//    frmManConvenio.ShowModal;
//  finally
//    frmManConvenio.Release;
//  end;
end;

procedure TFrmManHospedagem.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManHospedagem.btnAlterarConvenioClick(Sender: TObject);
var
  vAberturaCon: TParametro;
begin
  inherited;
  ActiveControl := nil;
//  if (not (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CONVENIO.AsInteger > 0))then
//    Exit;
//  vAberturaCon.pInteger01 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CONVENIO.AsInteger;
//  try
//    frmManConvenio := TfrmManConvenio.Create(Self, 'A', vAberturaCon);
//    frmManConvenio.ShowModal;
//  finally
//    frmManConvenio.Release;
//  end;
//  CarregarDadosConvenio;
end;

function TFrmManHospedagem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtHOS_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_CHEGADA.AsDateTime > 0) then
  begin
    mensagem := 'Data Prev. Chegada deve ser informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtHOS_DT_CHEGADA.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_SAIDA.AsDateTime < DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_CHEGADA.AsDateTime) then
  begin
    mensagem := 'Data Prev. Chegada não pode ser maior que Data Prev. Saída! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtHOS_DT_CHEGADA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
