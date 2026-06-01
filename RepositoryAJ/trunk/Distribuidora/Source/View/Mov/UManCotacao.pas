unit UManCotacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  Vcl.StdCtrls, cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  JvDBControls, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  JvExMask, JvToolEdit, Vcl.Buttons, JvExExtCtrls, JvExtComponent, JvRollOut,
  cxImageComboBox, cxCheckBox, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxScrollbarAnnotations, dxSkinWXI,
  dxUIAClasses, dxBarBuiltInMenu, cxPC;

type
  TFrmManCotacao = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtCOT_DT_EMISSAO: TJvDBDateEdit;
    dbcbbCOT_STATUS: TJvDBComboBox;
    dbedtCOT_ID: TcxDBTextEdit;
    dbedtCOT_DT_FECHAMENTO: TJvDBDateEdit;
    dbedtCOT_DT_LIMITE: TJvDBDateEdit;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    Label15: TLabel;
    dbedtPRD_CODIGO: TcxDBTextEdit;
    dbedtCOTI_DESCRICAO: TcxDBTextEdit;
    edtPesquisa: TcxTextEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbtblvwItensCOTI_STATUS: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_ID: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_EMPRESA: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_COTACAO: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_CODIGO: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_REFERENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_UN: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_VALOR_UNITARIO_ATUAL: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_VALOR_TOTAL_ATUAL: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_DT_LIMITE: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_UNITARIO_MAX: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_FORNECEDOR: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_UNITARIO_VENCEDOR: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_QUANTIDADE_VENC: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_TOTAL_VENC: TcxGridDBColumn;
    cxgrdbtblvwItensPES_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwItensCOTI_DT_ENTREGA: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlArvoreTelas: TJvRollOut;
    pnlProposta: TPanel;
    cxgrdPropostas: TcxGrid;
    cxgrdbtblvwPropostas: TcxGridDBTableView;
    cxgrdbtblvwPropostasCOTP_VENCEDOR: TcxGridDBColumn;
    cxgrdbtblvwPropostasSEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_TOTAL_PONTOS: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_ID: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_COTACAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_ITEM: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_FORNECEDOR: TcxGridDBColumn;
    cxgrdbtblvwPropostasPES_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_VALOR_UNIT_CONVERTIDO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_UN: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_PRAZO_PAGTO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_DIAS_ENTREGAR: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasPRD_CODIGO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTI_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_OBSERVACAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasCOTP_QTDE_CONVERTIDO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlControlePropostas: TPanel;
    btnVisualizarProposta: TcxButton;
    btnExcluirProposta: TcxButton;
    btnAlterarProposta: TcxButton;
    btnIncluirProposta: TcxButton;
    pnlControleItens: TPanel;
    btnVisualizarItem: TcxButton;
    btnExcluirItem: TcxButton;
    btnAlterarItem: TcxButton;
    btnIncluirItem: TcxButton;
    btnImportar: TcxButton;
    tsPropostas: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    dbedtNOME: TcxDBTextEdit;
    edtPesquisarPropostas: TcxTextEdit;
    cxgrdFornecedores: TcxGrid;
    cxgrdbtblvwFornecedores: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    Panel5: TPanel;
    btnImportarPropostas: TcxButton;
    cxgrdbtblvwFornecedoresCOTP_FORNECEDOR: TcxGridDBColumn;
    cxgrdbtblvwFornecedoresNOME: TcxGridDBColumn;
    cxgrdbtblvwFornecedoresQTDE: TcxGridDBColumn;
    cxgrdbtblvwFornecedoresQTDE_VENCEDOR: TcxGridDBColumn;
    cxgrdbtblvwFornecedoresVALOR_TOTAL: TcxGridDBColumn;
    btnVencedores: TcxButton;
    JvRollOut1: TJvRollOut;
    Panel3: TPanel;
    cxgrdPropostasForn: TcxGrid;
    cxgrdbtblvwPropostasForn: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    Panel4: TPanel;
    btnVisualizarPropForn: TcxButton;
    btnExcluirPropForn: TcxButton;
    btnAlterarPropForn: TcxButton;
    cxgrdbtblvwPropostasFornSEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_ID: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_COTACAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_ITEM: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_FORNECEDOR: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_VALOR_UNIT_CONVERTIDO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_UN: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornPRD_CODIGO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_OBSERVACAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_QTDE_CONVERTIDO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_PRAZO_PAGTO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_VENCEDOR: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_DIAS_ENTREGAR: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTP_TOTAL_PONTOS: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTI_COTACAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTI_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTI_UN: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTI_VALOR_UNITARIO_ATUAL: TcxGridDBColumn;
    cxgrdbtblvwPropostasFornCOTI_VALOR_TOTAL_ATUAL: TcxGridDBColumn;
    cxgrdbtblvwItensQTDE: TcxGridDBColumn;
    btnFinalizar: TcxButton;
    tsPedidosCompras: TTabSheet;
    pnlPedidosCompras: TPanel;
    Panel7: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    edtPesquisarCompra: TcxTextEdit;
    Panel8: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCompra: TcxGridDBTableView;
    cxgrdbtblvwCompraPDC_STATUS: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_ID: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_DT_ENVIO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_DT_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_VALOR_PEDIDO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_FORNECEDOR: TcxGridDBColumn;
    cxgrdbtblvwCompraPES_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_VALOR_FRETE: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_VALOR_IPI: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_NUMERO_NOTA: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_PEDIDO_FORN: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_VOLUME: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_OBSERVACAO: TcxGridDBColumn;
    cxgrdbtblvwCompraPDC_DT_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnVisualizarCompra: TcxButton;
    btnExcluirCompra: TcxButton;
    btnAlterarCompra: TcxButton;
    tsFornecedor: TTabSheet;
    Panel6: TPanel;
    Panel9: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    edtPesquisarForn: TcxTextEdit;
    cxgrdCotacaoFornecedores: TcxGrid;
    cxgrdbtblvwCotacaoFornecedores: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    Panel10: TPanel;
    btnGerar: TcxButton;
    btnEnviar: TcxButton;
    btnIncluirFornecedores: TcxButton;
    cxgrdbtblvwCotacaoFornecedoresCOTF_ID: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_FORNECEDOR: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_EMAIL: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_CAMINHO_PLANILHA: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_CAMINHO_PROPOSTA: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_RESPONSAVEL: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_PRAZO_PAGTO: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_DIAS_ENTREGA: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_TELEFONE: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresPES_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresPES_RSOCIAL_NOME: TcxGridDBColumn;
    btnExcluirFornecedores: TcxButton;
    pmExcel: TPopupMenu;
    mniAbrirplanilha1: TMenuItem;
    pmEnviar: TPopupMenu;
    mniEnviarporEmail1: TMenuItem;
    mniEnviarporWhatsapp1: TMenuItem;
    cxgrdbtblvwCotacaoFornecedoresCOTF_EMAIL_ENVIADO: TcxGridDBColumn;
    cxgrdbtblvwCotacaoFornecedoresCOTF_WHATS_APP: TcxGridDBColumn;
    ActionManager1: TActionManager;
    actRecebido: TAction;
    actCancelados: TAction;
    actAberto: TAction;
    actEnviado: TAction;
    actDigitado: TAction;
    acttb1: TActionToolBar;
    fdqryLAYOUT_ITENS: TFDQuery;
    fdqryLAYOUT_ITENSLAY_ID: TIntegerField;
    fdqryLAYOUT_ITENSLAY_STATUS: TStringField;
    fdqryLAYOUT_ITENSLAY_GRID: TStringField;
    fdqryLAYOUT_ITENSLAY_GRID_DESCRICAO: TStringField;
    fdqryLAYOUT_ITENSLAY_DESCRICAO: TStringField;
    fdqryLAYOUT_ITENSLAY_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLAYOUT_ITENSLAY_TODOS: TStringField;
    fdqryLAYOUT_ITENSLAY_IMP_ORIENTACAO: TStringField;
    fdqryLAYOUT_ITENSLAY_IMP_AJUSTAR: TStringField;
    fdqryLAYOUT_ITENSLAY_LAYOUT: TBlobField;
    fdqryLAYOUT_ITENSLAY_USUARIO: TIntegerField;
    fdqryLAYOUT_ITENSLAY_PADRAO: TStringField;
    fdqryLAYOUT_ITENSLAY_IMP_TITULO_ESQ: TBlobField;
    fdqryLAYOUT_ITENSLAY_IMP_TITULO_CENTRO: TBlobField;
    fdqryLAYOUT_ITENSLAY_IMP_TITULO_DIR: TBlobField;
    fdqryLAYOUT_ITENSLAY_IMP_FONT: TStringField;
    fdqryLAYOUT_ITENSLAY_IMP_FONT_SIZE: TIntegerField;
    fdqryLAYOUT_ITENSLAY_IMP_FONT_STYLE: TIntegerField;
    fdqryLAYOUT_ITENSLAY_IMP_FONT_COR: TStringField;
    fdqryLAYOUT_ITENSLAY_IMP_PADRAO: TStringField;
    fdqryLAYOUT_ITENSLAY_IMP_BACKGROUND: TStringField;
    fdqryLAYOUT_ITENSLAY_IMP_COR_GRID: TStringField;
    fdqryLAYOUT_ITENSUSU_NOME: TStringField;
    dsLAYOUT_ITENS: TDataSource;
    fdqryLAYOUT_PROP: TFDQuery;
    fdqryLAYOUT_PROPLAY_ID: TIntegerField;
    fdqryLAYOUT_PROPLAY_STATUS: TStringField;
    fdqryLAYOUT_PROPLAY_GRID: TStringField;
    fdqryLAYOUT_PROPLAY_GRID_DESCRICAO: TStringField;
    fdqryLAYOUT_PROPLAY_DESCRICAO: TStringField;
    fdqryLAYOUT_PROPLAY_USUARIO: TIntegerField;
    fdqryLAYOUT_PROPLAY_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLAYOUT_PROPLAY_TODOS: TStringField;
    fdqryLAYOUT_PROPLAY_PADRAO: TStringField;
    fdqryLAYOUT_PROPLAY_LAYOUT: TBlobField;
    fdqryLAYOUT_PROPLAY_IMP_ORIENTACAO: TStringField;
    fdqryLAYOUT_PROPLAY_IMP_TITULO_ESQ: TBlobField;
    fdqryLAYOUT_PROPLAY_IMP_TITULO_CENTRO: TBlobField;
    fdqryLAYOUT_PROPLAY_IMP_TITULO_DIR: TBlobField;
    fdqryLAYOUT_PROPLAY_IMP_AJUSTAR: TStringField;
    fdqryLAYOUT_PROPLAY_IMP_FONT: TStringField;
    fdqryLAYOUT_PROPLAY_IMP_FONT_SIZE: TIntegerField;
    fdqryLAYOUT_PROPLAY_IMP_FONT_STYLE: TIntegerField;
    fdqryLAYOUT_PROPLAY_IMP_FONT_COR: TStringField;
    fdqryLAYOUT_PROPLAY_IMP_PADRAO: TStringField;
    fdqryLAYOUT_PROPLAY_IMP_BACKGROUND: TStringField;
    fdqryLAYOUT_PROPLAY_IMP_COR_GRID: TStringField;
    fdqryLAYOUT_PROPUSU_NOME: TStringField;
    dsLAYOUT_PROP: TDataSource;
    fdqryLAYOUT_FORN: TFDQuery;
    fdqryLAYOUT_FORNLAY_ID: TIntegerField;
    fdqryLAYOUT_FORNLAY_STATUS: TStringField;
    fdqryLAYOUT_FORNLAY_GRID: TStringField;
    fdqryLAYOUT_FORNLAY_GRID_DESCRICAO: TStringField;
    fdqryLAYOUT_FORNLAY_DESCRICAO: TStringField;
    fdqryLAYOUT_FORNLAY_USUARIO: TIntegerField;
    fdqryLAYOUT_FORNLAY_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLAYOUT_FORNLAY_TODOS: TStringField;
    fdqryLAYOUT_FORNLAY_PADRAO: TStringField;
    fdqryLAYOUT_FORNLAY_LAYOUT: TBlobField;
    fdqryLAYOUT_FORNLAY_IMP_ORIENTACAO: TStringField;
    fdqryLAYOUT_FORNLAY_IMP_TITULO_ESQ: TBlobField;
    fdqryLAYOUT_FORNLAY_IMP_TITULO_CENTRO: TBlobField;
    fdqryLAYOUT_FORNLAY_IMP_TITULO_DIR: TBlobField;
    fdqryLAYOUT_FORNLAY_IMP_AJUSTAR: TStringField;
    fdqryLAYOUT_FORNLAY_IMP_FONT: TStringField;
    fdqryLAYOUT_FORNLAY_IMP_FONT_SIZE: TIntegerField;
    fdqryLAYOUT_FORNLAY_IMP_FONT_STYLE: TIntegerField;
    fdqryLAYOUT_FORNLAY_IMP_FONT_COR: TStringField;
    fdqryLAYOUT_FORNLAY_IMP_PADRAO: TStringField;
    fdqryLAYOUT_FORNLAY_IMP_BACKGROUND: TStringField;
    fdqryLAYOUT_FORNLAY_IMP_COR_GRID: TStringField;
    fdqryLAYOUT_FORNUSU_NOME: TStringField;
    dsLAYOUT_FORN: TDataSource;
    fdqryLAYOUT_COMPRA: TFDQuery;
    fdqryLAYOUT_COMPRALAY_ID: TIntegerField;
    fdqryLAYOUT_COMPRALAY_STATUS: TStringField;
    fdqryLAYOUT_COMPRALAY_GRID: TStringField;
    fdqryLAYOUT_COMPRALAY_GRID_DESCRICAO: TStringField;
    fdqryLAYOUT_COMPRALAY_DESCRICAO: TStringField;
    fdqryLAYOUT_COMPRALAY_USUARIO: TIntegerField;
    fdqryLAYOUT_COMPRALAY_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLAYOUT_COMPRALAY_TODOS: TStringField;
    fdqryLAYOUT_COMPRALAY_PADRAO: TStringField;
    fdqryLAYOUT_COMPRALAY_LAYOUT: TBlobField;
    fdqryLAYOUT_COMPRALAY_IMP_ORIENTACAO: TStringField;
    fdqryLAYOUT_COMPRALAY_IMP_TITULO_ESQ: TBlobField;
    fdqryLAYOUT_COMPRALAY_IMP_TITULO_CENTRO: TBlobField;
    fdqryLAYOUT_COMPRALAY_IMP_TITULO_DIR: TBlobField;
    fdqryLAYOUT_COMPRALAY_IMP_AJUSTAR: TStringField;
    fdqryLAYOUT_COMPRALAY_IMP_FONT: TStringField;
    fdqryLAYOUT_COMPRALAY_IMP_FONT_SIZE: TIntegerField;
    fdqryLAYOUT_COMPRALAY_IMP_FONT_STYLE: TIntegerField;
    fdqryLAYOUT_COMPRALAY_IMP_FONT_COR: TStringField;
    fdqryLAYOUT_COMPRALAY_IMP_PADRAO: TStringField;
    fdqryLAYOUT_COMPRALAY_IMP_BACKGROUND: TStringField;
    fdqryLAYOUT_COMPRALAY_IMP_COR_GRID: TStringField;
    fdqryLAYOUT_COMPRAUSU_NOME: TStringField;
    dsLAYOUT_COMPRA: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnVisualizarPropostaClick(Sender: TObject);
    procedure btnIncluirPropostaClick(Sender: TObject);
    procedure btnAlterarPropostaClick(Sender: TObject);
    procedure btnExcluirPropostaClick(Sender: TObject);
    procedure pnlArvoreTelasExpand(Sender: TObject);
    procedure pnlArvoreTelasCollapse(Sender: TObject);
    procedure cxgrdbtblvwItensFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxgrdbtblvwPropostasCOTP_VENCEDORPropertiesEditValueChanged(
      Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure cxgrdbtblvwFornecedoresFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxgrdbtblvwPropostasFornCOTP_VENCEDORPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnVisualizarPropFornClick(Sender: TObject);
    procedure btnAlterarPropFornClick(Sender: TObject);
    procedure btnExcluirPropFornClick(Sender: TObject);
    procedure btnVencedoresClick(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
    procedure btnAlterarCompraClick(Sender: TObject);
    procedure btnExcluirCompraClick(Sender: TObject);
    procedure btnVisualizarCompraClick(Sender: TObject);
    procedure btnIncluirFornecedoresClick(Sender: TObject);
    procedure btnExcluirFornecedoresClick(Sender: TObject);
    procedure mniAbrirplanilha1Click(Sender: TObject);
    procedure mniEnviarporEmail1Click(Sender: TObject);
    procedure mniEnviarporWhatsapp1Click(Sender: TObject);
    procedure btnImportarPropostasClick(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure actAbertoExecute(Sender: TObject);
    procedure btnSalvarLayoutItensClick(Sender: TObject);
    procedure btnSalvarLayoutPropostasClick(Sender: TObject);
    procedure btnSalvarLayoutFornClick(Sender: TObject);
    procedure btnSalvarLayoutProposta2Click(Sender: TObject);
    procedure btnLayoutsItensClick(Sender: TObject);
    procedure btnLayoutsPropostasClick(Sender: TObject);
    procedure btnLayoutsFornClick(Sender: TObject);
    procedure btnSalvarLayoutsComprasClick(Sender: TObject);
    procedure btnLayoutsComprasClick(Sender: TObject);
    procedure cbbLayoutItensPropertiesEditValueChanged(Sender: TObject);
    procedure cbbLayoutPropostasPropertiesEditValueChanged(Sender: TObject);
    procedure cbbLayoutFornecedorPropertiesEditValueChanged(Sender: TObject);
    procedure cbbLayoutProposta2PropertiesEditValueChanged(Sender: TObject);
    procedure cbbLayoutsComprasPropertiesEditValueChanged(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure actRecebidoExecute(Sender: TObject);
    procedure actDigitadoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: String);
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AbrirManutencaoItem(pAcao: String);
    procedure AbrirManutencaoProposta(pAcao: String);
    procedure AbrirManutencaoPropostaForm(pAcao: String);
    procedure AbrirPropostas();
    procedure AbrirFornecedores();
    procedure AbrirPropostasFornecedor();
    procedure AbrirPedidoCompra(pAcao: String);
    procedure IncluirFornecedores();
    procedure ExcluirFornecedores();
    procedure ImportarPropostas();


    const
      vNomeGridItens: string = 'ITENS_COTACAO';
      vCapionGridItens: string = 'Itens Cotação';
      vNomeGridPropostas: string = 'PROPOSTA_COTACAO';
      vCapionGridPropostas: string = 'Propostas Cotação';
      vNomeGridFornecedor: string = 'FORN_COTACAO';
      vCapionGridFornecedor: string = 'Fornecedores Cotação';
      vNomeGridCompra: string = 'COMPRA_COTACAO';
      vCapionGridCompra: string = 'Compras Cotação';

    var
      vHint: THintWindow;
  public
    { Public declarations }
  end;

var
  FrmManCotacao: TFrmManCotacao;

implementation

{$R *.dfm}

uses UDMCotacao, UClassCotacao, UClassRegistroUtilizado, UClassGlobal,
  UClassAuditoria, UClassCotacaoItem, UDMBase, UClassCotacaoProposta,
  UManCotacaoImportarProdutos, UManCotacaoEscolherVencedor, UClassPedidoCompra,
  UntPesquisar, UDMFornecedor, UClassCotacaoFornecedor, UClassFornecedor; //, UClassLayoutGrid, UDMLayoutGrid, UCadLayoutGrid;

procedure TFrmManCotacao.AbrirFornecedores;
var
  vAbertura: TParametro;
begin
  InitParametro(vAbertura);
  vAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  TCotacaoProposta.AbrirQueryListaFornecedores(vAbertura);
end;

procedure TFrmManCotacao.AbrirManutencaoItem(pAcao: String);
var
  vAbertura: TParametro;
begin
  InitParametro(vAbertura);
  if (DMCotacao.fdqryLISTA_COTACAO_ITEM.RecordCount = 0) and (pAcao <> 'I') then
    Exit;

  vAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  vAbertura.pInteger02 := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_ID.AsInteger;
  vAbertura.pData01    := DMCotacao.fdqryTB_COTACAOCOT_DT_LIMITE.AsDateTime;

  vAbertura.pInteger02 := TCotacaoItem.AbrirManutencao(Self, pAcao, vAbertura);
  if (vAbertura.pInteger02 > 0) then
  begin
    TCotacao.CalcularValor(vAcaoManutencao);
    DMCotacao.fdqryLISTA_COTACAO_ITEM.Refresh;
    if (pAcao = 'I') then
      DMCotacao.fdqryLISTA_COTACAO_ITEM.Locate('COTI_ID', vAbertura.pInteger02);
  end;
end;

procedure TFrmManCotacao.AbrirManutencaoProposta(pAcao: String);
var
  vAbertura: TParametro;
begin
  InitParametro(vAbertura);
  if (DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.RecordCount = 0) and (pAcao <> 'I') then
    Exit;

  vAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  vAbertura.pInteger02 := DMCotacao.fdqryLISTA_COTACAO_PROPOSTACOTP_ID.AsInteger;
  vAbertura.pInteger03 := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_ID.AsInteger;
  vAbertura.pInteger04 := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_PRODUTO.AsInteger;
  vAbertura.pCurrency01 := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE.AsFloat;
  vAbertura.pString01 := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_UN.AsString;

  vAbertura.pInteger02 := TCotacaoProposta.AbrirManutencao(Self, pAcao, vAbertura);
  if (vAbertura.pInteger02 > 0) then
  begin
    TCotacao.CalcularValor(vAcaoManutencao);
    DMCotacao.fdqryLISTA_COTACAO_ITEM.Refresh;
    DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.Refresh;
    if (pAcao = 'I') then
      DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.Locate('COTP_ID', vAbertura.pInteger02);
  end;
end;

procedure TFrmManCotacao.AbrirManutencaoPropostaForm(pAcao: String);
var
  vAbertura: TParametro;
begin
  InitParametro(vAbertura);
  if (DMCotacao.fdqryLISTA_PROPOSTAS_FORN.RecordCount = 0) and (pAcao <> 'I') then
    Exit;

  vAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  vAbertura.pInteger02 := DMCotacao.fdqryLISTA_PROPOSTAS_FORNCOTP_ID.AsInteger;
  vAbertura.pInteger03 := DMCotacao.fdqryLISTA_PROPOSTAS_FORNCOTP_ITEM.AsInteger;
  vAbertura.pInteger04 := DMCotacao.fdqryLISTA_PROPOSTAS_FORNCOTP_PRODUTO.AsInteger;
  vAbertura.pCurrency01 := DMCotacao.fdqryLISTA_PROPOSTAS_FORNCOTP_QUANTIDADE.AsFloat;
  vAbertura.pString01 := DMCotacao.fdqryLISTA_PROPOSTAS_FORNCOTP_UN.AsString;

  vAbertura.pInteger02 := TCotacaoProposta.AbrirManutencao(Self, pAcao, vAbertura);
  if (vAbertura.pInteger02 > 0) then
  begin
    DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Refresh;
    if (pAcao = 'I') then
      DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Locate('COTP_ID', vAbertura.pInteger02);
  end;
end;

procedure TFrmManCotacao.AbrirPedidoCompra(pAcao: String);
var
  vAberturaCompra: TParametro;
begin
  InitParametro(vAberturaCompra);
  if (DMCotacao.fdqryLISTA_PEDIDO_COMPRA.RecordCount = 0) and (pAcao <> 'I') then
    Exit;

  vAberturaCompra.pTransacao := DMCotacao.fdtrnsCotacao;
  vAberturaCompra.pInteger01 := DMCotacao.fdqryLISTA_PEDIDO_COMPRAPDC_ID.AsInteger;
  vAberturaCompra.pInteger01 := UClassPedidoCompra.AbrirManutencao(Self, pAcao, vAberturaCompra);
  if (vAberturaCompra.pInteger01 > 0) then
  begin
    DMCotacao.fdqryLISTA_PEDIDO_COMPRA.Refresh;
    if (pAcao = 'I') then
      DMCotacao.fdqryLISTA_PEDIDO_COMPRA.Locate('PDC_ID', vAberturaCompra.pInteger01);
  end;
end;

procedure TFrmManCotacao.AbrirPropostas;
var
  vAbertura: TParametro;
begin
  if not(DMCotacao.fdqryLISTA_COTACAO_ITEM.RecordCount > 0) then
    exit;
  InitParametro(vAbertura);
  vAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  vAbertura.pInteger02 := DMCotacao.fdqryLISTA_COTACAO_ITEMCOTI_ID.AsInteger;
  TCotacaoProposta.AbrirQueryLista(vAbertura);
end;

procedure TFrmManCotacao.AbrirPropostasFornecedor;
var
  vAbertura: TParametro;
begin
  if not(DMCotacao.fdqryLISTA_FORNECEDORES.RecordCount > 0) then
    exit;
  InitParametro(vAbertura);
  vAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
  vAbertura.pInteger02 := DMCotacao.fdqryLISTA_FORNECEDORESCOTP_FORNECEDOR.AsInteger;
  TCotacaoProposta.AbrirQueryListaPropostasForn(vAbertura);
end;

procedure TFrmManCotacao.actAbertoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManCotacao.actDigitadoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManCotacao.actRecebidoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmManCotacao.AjustarControleTela(pSituacao: String);
var
  vAlterar: Boolean;
begin
  LockWindowUpdate(Self.Handle);
  try
    vAlterar := ((Acao = 'I') or (Acao = 'A') or (Acao = 'F')) and (DMCotacao.fdqryTB_COTACAOCOT_STATUS.AsString <> 'F');
    if (pSituacao = 'SHOW') then
    begin
      pnlDados.Enabled := True;
      pnlDadosPrincipais.Enabled := True;

      pgcManutencao.ActivePage := tsDadosPrincipais;

      grpCabecalho.Enabled := vAlterar;
      btnIncluirItem.Visible := vAlterar;
      btnAlterarItem.Visible := vAlterar;
      btnExcluirItem.Visible := vAlterar;
      btnImportar.Visible := vAlterar;

      btnIncluirFornecedores.Visible := vAlterar;
//      btnAlterarForm.Visible := vAlterar;
      btnExcluirFornecedores.Visible := vAlterar;
      btnGerar.Visible := vAlterar;
      btnEnviar.Visible := vAlterar;

      btnIncluirProposta.Visible := vAlterar;
      btnAlterarProposta.Visible := vAlterar;
      btnExcluirProposta.Visible := vAlterar;
      btnVencedores.Visible := vAlterar;
      btnFinalizar.Visible := vAlterar;
      cxgrdbtblvwPropostas.OptionsSelection.CellSelect := vAlterar;

      btnImportarPropostas.Visible := vAlterar;
      btnVencedores.Visible := vAlterar;
      btnAlterarPropForn.Visible := vAlterar;
      btnExcluirPropForn.Visible := vAlterar;
      cxgrdbtblvwPropostasForn.OptionsSelection.CellSelect := vAlterar;
    end;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TFrmManCotacao.btnAlterarCompraClick(Sender: TObject);
begin
  inherited;
  AbrirPedidoCompra('A');
end;

procedure TFrmManCotacao.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoItem('A');
end;

procedure TFrmManCotacao.btnAlterarPropFornClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPropostaForm('A');
end;

procedure TFrmManCotacao.btnAlterarPropostaClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoProposta('A');
end;

procedure TFrmManCotacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+ iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Cotação?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;
    TCotacao.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TFrmManCotacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Cotação?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;

    TCotacao.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.btnVencedoresClick(Sender: TObject);
var
  vopcao: Integer;
  vTodos: Boolean;
begin
  inherited;
  try
    vOpcao := 0;
    Application.CreateForm(TFrmManCotacaoEscolherVencedor, FrmManCotacaoEscolherVencedor);
    try
      FrmManCotacaoEscolherVencedor.rdgrpOpcoes.ItemIndex := DMCotacao.fdqryTB_COTACAO_CONFCOTC_OPCAO_PADRAO.Asinteger - 1;
      if (FrmManCotacaoEscolherVencedor.ShowModal = mrOk) then
      begin
        vOpcao := FrmManCotacaoEscolherVencedor.rdgrpOpcoes.ItemIndex + 1;
        vTodos := FrmManCotacaoEscolherVencedor.rdgrpTodos.ItemIndex = 0;
      end;
    finally
      FreeAndNil(FrmManCotacaoEscolherVencedor);
    end;

    if (vOpcao = 0) then
      exit;

    if (vOpcao = 4) then
    begin
      if (MessageDlg('Certeza que deseja definir como vencedoras todas as propostas do fornecedor ' +
          DMCotacao.fdqryLISTA_FORNECEDORESCOTP_FORNECEDOR.AsString + ' - ' +
          DMCotacao.fdqryLISTA_FORNECEDORESNOME.AsString + '?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        exit;

      TCotacaoProposta.DefinirFornecedorVencedor(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger,
                                                 DMCotacao.fdqryLISTA_FORNECEDORESCOTP_FORNECEDOR.AsInteger);
    end
    else
    begin
      TCotacaoProposta.EscolherPropostasVencedoras(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger, vOpcao, vTodos);
    end;
    DMCotacao.fdqryLISTA_FORNECEDORES.Refresh;
    DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.btnExcluirCompraClick(Sender: TObject);
begin
  inherited;
  AbrirPedidoCompra('E');
end;

procedure TFrmManCotacao.btnExcluirFornecedoresClick(Sender: TObject);
begin
  inherited;
  ExcluirFornecedores();
end;

procedure TFrmManCotacao.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoItem('E');
end;

procedure TFrmManCotacao.btnExcluirPropFornClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPropostaForm('E');
end;

procedure TFrmManCotacao.btnExcluirPropostaClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoProposta('E');
end;

procedure TFrmManCotacao.btnFinalizarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja finalizar cotação e gerar pedidos de compras?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    TCotacao.GerarPedidosCompras(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger);
    TCotacao.AbrirPedidoCompra(DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger);
    AjustarControleTela('SHOW');
    TCotacao.CalcularValor(vAcaoManutencao);
    pgcManutencao.ActivePageIndex := tsPedidosCompras.PageIndex;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.btnGerarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gerar planilhas?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    TCotacaoFornecedor.GerarPlanilhaExcelFornecedores(cxgrdbtblvwCotacaoFornecedores);
    DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.btnImportarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'ITEM')))   then
      raise Exception.Create(mensagem);

    Application.CreateForm(TFrmManCotacaoImportarProduto, FrmManCotacaoImportarProduto);
    try
      if (FrmManCotacaoImportarProduto.ShowModal = mrOk) then
      begin
        DMCotacao.fdqryLISTA_COTACAO_ITEM.Refresh;
        TCotacao.CalcularValor(Acao);
      end;

    finally
      FreeAndNil(FrmManCotacaoImportarProduto);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.btnImportarPropostasClick(Sender: TObject);
begin
  inherited;
  ImportarPropostas;
end;

procedure TFrmManCotacao.btnIncluirFornecedoresClick(Sender: TObject);
begin
  inherited;
  IncluirFornecedores();
end;

procedure TFrmManCotacao.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoItem('I');
end;

procedure TFrmManCotacao.btnIncluirPropostaClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoProposta('I');
end;

procedure TFrmManCotacao.btnLayoutsComprasClick(Sender: TObject);
var
  pAberturaLayout: TParametro;
begin
//  FrmCadLayoutGrid := TFrmCadLayoutGrid.Create(Self);
//  FrmCadLayoutGrid.vGrid := vNomeGridCompra;
//  FrmCadLayoutGrid.vDescricaoGrid := vCapionGridCompra;
//  try
//    FrmCadLayoutGrid.ShowModal;
//  finally
//    FreeAndNil(FrmCadLayoutGrid);
//    fdqryLAYOUT_COMPRA.Refresh;
//  end;
end;

procedure TFrmManCotacao.btnLayoutsFornClick(Sender: TObject);
var
  pAberturaLayout: TParametro;
begin
//  FrmCadLayoutGrid := TFrmCadLayoutGrid.Create(Self);
//  FrmCadLayoutGrid.vGrid := vNomeGridFornecedor;
//  FrmCadLayoutGrid.vDescricaoGrid := vCapionGridFornecedor;
//  try
//    FrmCadLayoutGrid.ShowModal;
//  finally
//    FreeAndNil(FrmCadLayoutGrid);
//    fdqryLAYOUT_FORN.Refresh;
//  end;
end;

procedure TFrmManCotacao.btnLayoutsItensClick(Sender: TObject);
var
  pAberturaLayout: TParametro;
begin
//  FrmCadLayoutGrid := TFrmCadLayoutGrid.Create(Self);
//  FrmCadLayoutGrid.vGrid := vNomeGridItens;
//  FrmCadLayoutGrid.vDescricaoGrid := vCapionGridItens;
//  try
//    FrmCadLayoutGrid.ShowModal;
//  finally
//    FreeAndNil(FrmCadLayoutGrid);
//    fdqryLAYOUT_ITENS.Refresh;
//  end;
end;

procedure TFrmManCotacao.btnLayoutsPropostasClick(Sender: TObject);
var
  pAberturaLayout: TParametro;
begin
//  FrmCadLayoutGrid := TFrmCadLayoutGrid.Create(Self);
//  FrmCadLayoutGrid.vGrid := vNomeGridPropostas;
//  FrmCadLayoutGrid.vDescricaoGrid := vCapionGridPropostas;
//  try
//    FrmCadLayoutGrid.ShowModal;
//  finally
//    FreeAndNil(FrmCadLayoutGrid);
//    fdqryLAYOUT_PROP.Refresh;
//  end;
end;

procedure TFrmManCotacao.btnSalvarLayoutFornClick(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
//  try
//    vHint := TGlobal.GetInstance.MensagemAviso('Salvando Grade', 1500);
//    vLayout := TMemoryStream.Create;
//    try
//      if not(fdqryLAYOUT_FORNLAY_ID.AsInteger > 0) then
//        raise Exception.Create('Não existe Layout a ser salvo');
//
//      cxgrdbtblvwCotacaoFornecedores.StoreToStream(vLayout);
//      vLayout.Position := 0;
//      fdqryLAYOUT_FORN.Edit;
//      fdqryLAYOUT_FORNLAY_LAYOUT.LoadFromStream(vLayout);
//      fdqryLAYOUT_FORN.Post;
//
//      if (DMLayoutGrid.fdtrnsLayoutGrid.Active) then
//        DMLayoutGrid.fdtrnsLayoutGrid.Commit;
//    finally
//      FreeAndNil(vHint);
//      FreeAndNil(vLayout);
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManCotacao.btnSalvarLayoutItensClick(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
//  try
//    vHint := TGlobal.GetInstance.MensagemAviso('Salvando Grade', 1500);
//    vLayout := TMemoryStream.Create;
//    try
//      if not(fdqryLAYOUT_ITENSLAY_ID.AsInteger > 0) then
//        raise Exception.Create('Não existe Layout a ser salvo');
//
//      cxgrdbtblvwItens.StoreToStream(vLayout);
//      vLayout.Position := 0;
//      fdqryLAYOUT_ITENS.Edit;
//      fdqryLAYOUT_ITENSLAY_LAYOUT.LoadFromStream(vLayout);
//      fdqryLAYOUT_ITENS.Post;
//
//      if (DMLayoutGrid.fdtrnsLayoutGrid.Active) then
//        DMLayoutGrid.fdtrnsLayoutGrid.Commit;
//    finally
//      FreeAndNil(vHint);
//      FreeAndNil(vLayout);
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManCotacao.btnSalvarLayoutProposta2Click(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
//  try
//    vHint := TGlobal.GetInstance.MensagemAviso('Salvando Grade', 1500);
//    vLayout := TMemoryStream.Create;
//    try
//      if not(fdqryLAYOUT_PROPLAY_ID.AsInteger > 0) then
//        raise Exception.Create('Não existe Layout a ser salvo');
//
//      cxgrdbtblvwPropostasForn.StoreToStream(vLayout);
//      vLayout.Position := 0;
//      fdqryLAYOUT_PROP.Edit;
//      fdqryLAYOUT_PROPLAY_LAYOUT.LoadFromStream(vLayout);
//      fdqryLAYOUT_PROP.Post;
//
//      if (DMLayoutGrid.fdtrnsLayoutGrid.Active) then
//        DMLayoutGrid.fdtrnsLayoutGrid.Commit;
//    finally
//      FreeAndNil(vHint);
//      FreeAndNil(vLayout);
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManCotacao.btnSalvarLayoutPropostasClick(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
//  try
//    vHint := TGlobal.GetInstance.MensagemAviso('Salvando Grade', 1500);
//    vLayout := TMemoryStream.Create;
//    try
//      if not(fdqryLAYOUT_PROPLAY_ID.AsInteger > 0) then
//        raise Exception.Create('Não existe Layout a ser salvo');
//
//      cxgrdbtblvwPropostas.StoreToStream(vLayout);
//      vLayout.Position := 0;
//      fdqryLAYOUT_PROP.Edit;
//      fdqryLAYOUT_PROPLAY_LAYOUT.LoadFromStream(vLayout);
//      fdqryLAYOUT_PROP.Post;
//
//      if (DMLayoutGrid.fdtrnsLayoutGrid.Active) then
//        DMLayoutGrid.fdtrnsLayoutGrid.Commit;
//    finally
//      FreeAndNil(vHint);
//      FreeAndNil(vLayout);
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManCotacao.btnSalvarLayoutsComprasClick(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
//  try
//    vHint := TGlobal.GetInstance.MensagemAviso('Salvando Grade', 1500);
//    vLayout := TMemoryStream.Create;
//    try
//      if not(fdqryLAYOUT_COMPRALAY_ID.AsInteger > 0) then
//        raise Exception.Create('Não existe Layout a ser salvo');
//
//      cxgrdbtblvwCompra.StoreToStream(vLayout);
//      vLayout.Position := 0;
//      fdqryLAYOUT_COMPRA.Edit;
//      fdqryLAYOUT_COMPRALAY_LAYOUT.LoadFromStream(vLayout);
//      fdqryLAYOUT_COMPRA.Post;
//
//      if (DMLayoutGrid.fdtrnsLayoutGrid.Active) then
//        DMLayoutGrid.fdtrnsLayoutGrid.Commit;
//    finally
//      FreeAndNil(vHint);
//      FreeAndNil(vLayout);
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManCotacao.btnVisualizarCompraClick(Sender: TObject);
begin
  inherited;
  AbrirPedidoCompra('V');
end;

procedure TFrmManCotacao.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoItem('V');
end;

procedure TFrmManCotacao.btnVisualizarPropFornClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoPropostaForm('V');
end;

procedure TFrmManCotacao.btnVisualizarPropostaClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoProposta('V');
end;

procedure TFrmManCotacao.cbbLayoutFornecedorPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//  AtualizarLayoutUsuarioForn;
//  CarregarLayoutForn;
//  btnSalvarLayoutForn.Visible := fdqryLAYOUT_FORNLAY_USUARIO.AsInteger = TGlobal.GetInstance.UsuId;
//  cbbLayoutFornecedor.Left := 6000;
//  btnSalvarLayoutForn.Left := 7000;
//  btnLayoutsForn.Left := 8000;
end;

procedure TFrmManCotacao.cbbLayoutItensPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//  AtualizarLayoutUsuarioItens;
//  CarregarLayoutItens;
//  btnSalvarLayoutItens.Visible := fdqryLAYOUT_ITENSLAY_USUARIO.AsInteger = TGlobal.GetInstance.UsuId;
//  cbbLayoutItens.Left := 6000;
//  btnSalvarLayoutItens.Left := 7000;
//  btnLayoutsItens.Left := 8000;
end;

procedure TFrmManCotacao.cbbLayoutProposta2PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//  AtualizarLayoutUsuarioPropostas;
//  CarregarLayoutPropostas;
//  btnSalvarLayoutProposta2.Visible := fdqryLAYOUT_PROPLAY_USUARIO.AsInteger = TGlobal.GetInstance.UsuId;
//  cbbLayoutProposta2.Left := 6000;
//  btnSalvarLayoutProposta2.Left := 7000;
//  btnLayoutsPropostas2.Left := 8000;
end;

procedure TFrmManCotacao.cbbLayoutPropostasPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//  AtualizarLayoutUsuarioPropostas;
//  CarregarLayoutPropostas;
//  btnSalvarLayoutPropostas.Visible := fdqryLAYOUT_PROPLAY_USUARIO.AsInteger = TGlobal.GetInstance.UsuId;
//  cbbLayoutPropostas.Left := 6000;
//  btnSalvarLayoutPropostas.Left := 7000;
//  btnLayoutsPropostas.Left := 8000;
end;

procedure TFrmManCotacao.cbbLayoutsComprasPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
//  AtualizarLayoutUsuarioCompra;
//  CarregarLayoutCompra;
//  btnSalvarLayoutsCompras.Visible := fdqryLAYOUT_COMPRALAY_USUARIO.AsInteger = TGlobal.GetInstance.UsuId;
//  cbbLayoutsCompras.Left := 6000;
//  btnSalvarLayoutsCompras.Left := 7000;
//  btnLayoutsPropostas.Left := 8000;
end;

procedure TFrmManCotacao.cxgrdbtblvwFornecedoresFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  AbrirPropostasFornecedor;
end;

procedure TFrmManCotacao.cxgrdbtblvwItensFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  AbrirPropostas;
end;

procedure TFrmManCotacao.cxgrdbtblvwPropostasCOTP_VENCEDORPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.Post;
  if (DMCotacao.fdqryLISTA_COTACAO_PROPOSTACOTP_VENCEDOR.AsString = 'S') then
    TCotacaoProposta.DesmarcarPropostas(DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger,
                                        DMCotacao.fdqryLISTA_COTACAO_PROPOSTACOTP_ITEM.Asinteger,
                                        DMCotacao.fdqryLISTA_COTACAO_PROPOSTACOTP_ID.Asinteger);
  DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.Refresh;
  DMCotacao.fdqryLISTA_COTACAO_ITEM.Refresh;
end;

procedure TFrmManCotacao.cxgrdbtblvwPropostasFornCOTP_VENCEDORPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Post;
  if (DMCotacao.fdqryLISTA_PROPOSTAS_FORNCOTP_VENCEDOR.AsString = 'S') then
    TCotacaoProposta.DesmarcarPropostas(DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger,
                                        DMCotacao.fdqryLISTA_PROPOSTAS_FORNCOTP_ITEM.Asinteger,
                                        DMCotacao.fdqryLISTA_PROPOSTAS_FORNCOTP_ID.Asinteger);
  DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Refresh;
  DMCotacao.fdqryLISTA_FORNECEDORES.Refresh;
end;


procedure TFrmManCotacao.ExcluirFornecedores;
begin
  try
    if (MessageDlg('Tem certeza que deseja exclui fornecedores selecionados?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    TCotacaoFornecedor.ExcluirFornecedoresSelecionados(DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger,
                                                       cxgrdbtblvwCotacaoFornecedores);
    DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassRegistroUtilizado.ExcluirRegistroUtilizado('COTACAO', IntToStr(ParametroAbertura.pInteger01));
//  AtualizarLayoutUsuarioItens;
//  AtualizarLayoutUsuarioPropostas;
//  AtualizarLayoutUsuarioForn;
//  AtualizarLayoutUsuarioCompra;
//  fdqryLAYOUT_ITENS.Close;
//  fdqryLAYOUT_PROP.Close;
//  fdqryLAYOUT_FORN.Close;
//  fdqryLAYOUT_COMPRA.Close;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;


procedure TFrmManCotacao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsDadosPrincipais') then
  begin
    if (Key = VK_F1) and (btnImportar.Enabled) and (btnImportar.Visible) then
      btnImportar.Click
    else
    if (Key = VK_F2) and (btnIncluirItem.Enabled) and (btnIncluirItem.Visible) then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled) and (btnAlterarItem.Visible) then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) and (btnVisualizarItem.Visible) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible)  then
      btnExcluirItem.Click
    else
    if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
      edtPesquisa.SetFocus;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsPropostas') then
  begin
    if (Key = VK_F1) and (btnImportarPropostas.Enabled) and (btnImportarPropostas.Visible) then
      btnImportarPropostas.Click
    else
    if (Key = VK_F7) and (btnVencedores.Enabled) and (btnVencedores.Visible) then
      btnVencedores.Click
    else
    if (Key = VK_F8) and (btnFinalizar.Enabled) and (btnFinalizar.Visible) then
      btnFinalizar.Click
    else
    if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
      edtPesquisarPropostas.SetFocus;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsFornecedor') then
  begin
    if (Key = VK_F2) and (btnIncluirFornecedores.Enabled) and (btnIncluirFornecedores.Visible) then
      btnIncluirFornecedores.Click
//    else
//    if (Key = VK_F3) and (btnAlterarForm.Enabled) and (btnAlterarForm.Visible) then
//      btnAlterarForm.Click
    else
    if (Key = VK_F10) and (btnExcluirFornecedores.Enabled) and (btnExcluirFornecedores.Visible) then
      btnExcluirFornecedores.Click
    else
    if (Key = VK_F5) and (btnGerar.Enabled) and (btnGerar.Visible) then
      btnGerar.Click
    else
    if (Key = VK_F6) and (btnEnviar.Enabled) and (btnEnviar.Visible)  then
      btnEnviar.Click
    else
    if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
      edtPesquisarForn.SetFocus;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsPedidosCompras') then
  begin
    if (Key = VK_F4) and (btnVisualizarCompra.Enabled) and (btnVisualizarCompra.Visible) then
      btnVisualizarCompra.Click
    else
    if (Key = VK_F3) and (btnAlterarCompra.Enabled) and (btnAlterarCompra.Visible) then
      btnAlterarCompra.Click
    else
    if (Key = VK_F10) and (btnExcluirCompra.Enabled) and (btnExcluirCompra.Visible)  then
      btnExcluirCompra.Click
    else
    if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
      edtPesquisarCompra.SetFocus;
  end;
end;

procedure TFrmManCotacao.FormShow(Sender: TObject);
var
  vFiltrarEspecie: Boolean;
begin
  inherited;
  try
    TCotacao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger;
    UClassRegistroUtilizado.IncluirRegistroUtilizado('COTACAO', IntToStr(ParametroAbertura.pInteger01), Acao);
    AjustarControleTela('SHOW');
    Self.WindowState := wsMaximized;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.ImportarPropostas;
var
  dlgOpen1: TOpenDialog;
  vDiretorio: String;
begin
  try
    dlgOpen1 := TOpenDialog.Create(Self);
    try
      dlgOpen1.Title := 'Selecione a planilha';
      if (DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PROPOSTAS.AsString <> EmptyStr)
      and DirectoryExists(DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PROPOSTAS.AsString) then
        vDiretorio := DMCotacao.fdqryTB_COTACAO_CONFCOTC_DIRETORIO_PROPOSTAS.AsString
      else
        vDiretorio := ExtractFileDir(application.ExeName);

      dlgOpen1.InitialDir :=  vDiretorio;
      if dlgOpen1.Execute then
      begin
        TCotacaoFornecedor.ImportarPlanilhaExcel(dlgOpen1.FileName)
      end;
    finally
      FreeAndNil(dlgOpen1);
      DMCotacao.fdqryLISTA_FORNECEDORES.Refresh;
      if (DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Active) then
        DMCotacao.fdqryLISTA_PROPOSTAS_FORN.Refresh;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.IncluirFornecedores;
begin
  UClassFornecedor.AbrirQueryPesquisa;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      with FrmPesquisar.cxgrdbtblvwGridDBPesquisa do
      begin
        OptionsSelection.MultiSelect := True;
        OptionsSelection.CheckBoxPosition := cbpIndicator;
        OptionsSelection.CheckBoxVisibility := [cbvDataRow, cbvGroupRow, cbvColumnHeader];
        DataController.ClearSelection;
        DataController.FocusedRecordIndex := -1; // remove foco de qualquer registro
      end;

      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        TCotacaoFornecedor.IncluirFornecedores(DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger, FrmPesquisar.cxgrdbtblvwGridDBPesquisa);
        DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Refresh;
      end;
    finally
      FreeAndNil(FrmPesquisar);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.mniAbrirplanilha1Click(Sender: TObject);
var
  vPlanilha: String;
begin
  inherited;
  try
    vPlanilha := iif(DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_CAMINHO_PROPOSTA.AsString <> EmptyStr,
                     DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_CAMINHO_PROPOSTA.AsString,
                     DMCotacao.fdqryLISTA_COTACAO_FORNECEDORCOTF_CAMINHO_PLANILHA.AsString);

    if (vPlanilha = EmptyStr) then
      raise Exception.Create('Fornecedor selecionado não possui planilha gerada.');

    TCotacao.AbrirPlanilhaExcel(vPlanilha);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.mniEnviarporEmail1Click(Sender: TObject);
var
  vQtde: Integer;
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja enviar planilhas por e-mail?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    vQtde := TCotacaoFornecedor.EnviarPlanilhaFornecedores('EMAIL', cxgrdbtblvwCotacaoFornecedores);

    if (vQtde > 0) then
      MessageDlg(iif(vQtde = 1, 'Planilha enviada',  IntToStr(vQtde) + ' planilhas enviadas') + ' por e-mail com sucesso!', mtInformation, [mbOk], 0)
    else
      MessageDlg('Nenhuma foi planilha enviada, verifique!', mtInformation, [mbOk], 0);

    DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.mniEnviarporWhatsapp1Click(Sender: TObject);
var
  vQtde: Integer;
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja enviar planilhas por whatsapp', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    vQtde := TCotacaoFornecedor.EnviarPlanilhaFornecedores('WHATS', cxgrdbtblvwCotacaoFornecedores);

    if (vQtde > 0) then
      MessageDlg(iif(vQtde = 1, 'Planilha enviada',  IntToStr(vQtde) + ' planilhas enviadas') + ' pelo whatsapp com sucesso!', mtInformation, [mbOk], 0)
    else
      MessageDlg('Nenhuma foi planilha enviada, verifique!', mtInformation, [mbOk], 0);

    DMCotacao.fdqryLISTA_COTACAO_FORNECEDOR.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsDadosPrincipais') then
  begin
    DMCotacao.fdqryLISTA_COTACAO_ITEM.Refresh;
    DMCotacao.fdqryLISTA_COTACAO_PROPOSTA.Refresh;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsFornecedor') then
  begin
    TCotacaoFornecedor.AbrirQueryLista(ParametroAbertura);
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsPropostas') then
  begin
    AbrirFornecedores;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsPedidosCompras') then
  begin
    TCotacao.AbrirPedidoCompra(DMCotacao.fdqryTB_COTACAOCOT_ID.Asinteger);
  end;
end;

procedure TFrmManCotacao.pnlArvoreTelasCollapse(Sender: TObject);
begin
  inherited;
  pnlProposta.Align := alClient;
  pnlControlePropostas.Align := alBottom;
  cxgrdPropostas.Align := alClient;
end;

procedure TFrmManCotacao.pnlArvoreTelasExpand(Sender: TObject);
begin
  inherited;
  pnlProposta.Align := alClient;
  pnlControlePropostas.Align := alBottom;
  cxgrdPropostas.Align := alClient;

end;

function TFrmManCotacao.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  Result := True;
end;

end.
