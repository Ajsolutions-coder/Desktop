unit UManProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer, cxTextEdit, cxDBEdit,
  JvDBCombobox, Data.DB, cxGridLevel, cxGridCustomTableView, cxGridDBTableView,
  cxGrid, Vcl.Mask, JvBaseEdits, JvDBControls, Vcl.ExtDlgs, IniFiles,
  cxDBLookupComboBox,
  UDMProdGrupo, UDMProdMarca, UDMProdSubGrupo, UDMFornecedor, UntPesquisar,
  UManFornecedor, UManProdSubGrupo, UManProdMarca,
  UClassNCM, UDMProdLigacao, UManProdLigacao,
  UManProdutoChassi, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxCheckBox, cxImageComboBox,
  Vcl.ImgList, dxGDIPlusClasses, JvToolEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxGridTableView, cxGridCustomView, cxMemo,
  JvExStdCtrls, JvCombobox, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, System.StrUtils, System.ImageList, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter, UClassLocalPreparo, UDMLocalPreparo, UManLocalPreparo,
  UManProdutoComplemento, UManProdutoSelecionar, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  Vcl.Menus, cxButtons, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, Winapi.ShellAPI, cxGridExportLink;

type
  TFrmManProduto = class(TFrmManPadrao)
    tsMovimentacao: TTabSheet;
    pnlMovimentacoes: TPanel;
    pnlCabecalho: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwMovProduto: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    Label6: TLabel;
    dbedtPRD_ID2: TcxDBTextEdit;
    Label7: TLabel;
    dbedtPRD_DESCRICAO2: TcxDBTextEdit;
    cxgrdbtblvwMovProdutoPRDM_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_TIPO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_DT_MOVIMENTO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoUSU_NOME: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_HISTORICO: TcxGridDBColumn;
    dlgPictureProduto: TOpenPictureDialog;
    tsVeiculo: TTabSheet;
    pnlVeiculo: TPanel;
    grpCoresVeiculo: TGroupBox;
    pnlCores: TPanel;
    cxgrdProdutoCores: TcxGrid;
    cxGridDBTableViewCores: TcxGridDBTableView;
    cxGridDBTableViewCoresPCOR_STATUS: TcxGridDBColumn;
    cxGridDBTableViewCoresPRDC_PROD_COR: TcxGridDBColumn;
    cxGridDBTableViewCoresPCOR_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableViewCoresESTOQUE_COR: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    ilProdutoCor: TImageList;
    lblEstoque: TLabel;
    dbedtESTOQUE_PRODUTO: TJvDBCalcEdit;
    grpChassi: TGroupBox;
    pnlChassi: TPanel;
    cxgrdChassi: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2PVCH_STATUS: TcxGridDBColumn;
    cxGridDBTableView2PVCH_CHASSI: TcxGridDBColumn;
    cxGridDBTableView2PVCH_CONDICAO_CHASSI: TcxGridDBColumn;
    cxGridDBTableView2PVCH_NUMERO_MOTOR: TcxGridDBColumn;
    cxGridDBTableView2PVCH_SERIE: TcxGridDBColumn;
    cxGridDBTableView2PVCH_ANO_FABRICACAO: TcxGridDBColumn;
    cxGridDBTableView2PVCH_ANO_MODELO: TcxGridDBColumn;
    cxGridDBTableView2PVCH_TIPO_PINTURA: TcxGridDBColumn;
    cxGridDBTableView2PVCH_COR_MONTADORA: TcxGridDBColumn;
    cxGridDBTableView2PVCH_COR_DESCRICAO: TcxGridDBColumn;
    cxgrdlvChassi: TcxGridLevel;
    cxGridDBTableView2PVCH_COR_DENATRAN: TcxGridDBColumn;
    cxGridDBTableView2PVCH_ORIGEM: TcxGridDBColumn;
    cxGridDBTableView2PVCH_ORIGEM_NUMERO: TcxGridDBColumn;
    cxGridDBTableView2PCOR_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2PVCH_PROD_COR: TcxGridDBColumn;
    cxGridDBTableView2PVCH_SAIDA: TcxGridDBColumn;
    cxGridDBTableView2PVCH_SAIDA_NUMERO: TcxGridDBColumn;
    Panel1: TPanel;
    btnIncluirChassi: TBitBtn;
    btnAlterarChassi: TBitBtn;
    btnExcluirChassi: TBitBtn;
    cxgrdbtblvwMovProdutoESTOQUE_ATUAL: TcxGridDBColumn;
    grpLegendaCores: TGroupBox;
    Label3: TLabel;
    lblAberto: TLabel;
    grpDadosVeiculo: TGroupBox;
    Label23: TLabel;
    Label24: TLabel;
    Label31: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label47: TLabel;
    Label41: TLabel;
    Label22: TLabel;
    Label37: TLabel;
    dbcbbPRDV_TIPO_COMBUSTIVEL: TJvDBComboBox;
    dbedtPRDV_CMT: TJvDBCalcEdit;
    dbedtPRDV_POTENCIA: TJvDBCalcEdit;
    dbedtPRDV_CILINDRADAS: TJvDBCalcEdit;
    dbedtPRDV_LOTACAO: TJvDBCalcEdit;
    dbedtPRDV_DIST_ENTRE_EIXOS: TJvDBCalcEdit;
    dbcbbPRDV_ESPECIE_VEICULO: TJvDBComboBox;
    dbedtPRDV_MARCA_MODELO: TcxDBTextEdit;
    img4: TImage;
    img5: TImage;
    tsDadosFiscais: TTabSheet;
    pnlTributacao: TPanel;
    grpIPI: TGroupBox;
    Label19: TLabel;
    dbedtPRDT_IPI_ALIQ: TJvDBCalcEdit;
    Label8: TLabel;
    dbcbbPRDT_IPI_CST: TJvDBComboBox;
    grpPIS: TGroupBox;
    Label38: TLabel;
    Label39: TLabel;
    dbedtPRDT_PIS_ALIQ_SAI: TJvDBCalcEdit;
    dbcbbPRDT_PIS_CST_SAI: TJvDBComboBox;
    Label43: TLabel;
    dbcbbPRDT_PIS_CST_ENT: TJvDBComboBox;
    Label44: TLabel;
    dbedtPRDT_PIS_ALIQ_ENT: TJvDBCalcEdit;
    Label40: TLabel;
    dbedtPRDT_PIS_NAT: TcxDBTextEdit;
    grpCONFINS: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    dbedtPRDT_CONFINS_ALIQ_SAI: TJvDBCalcEdit;
    dbcbbPRDT_CONFINS_CST_SAI: TJvDBComboBox;
    dbcbbPRDT_CONFINS_CST_ENT: TJvDBComboBox;
    dbedtPRDT_CONFINS_ALIQ_ENT: TJvDBCalcEdit;
    dbedtPRDT_CONFINS_NAT: TcxDBTextEdit;
    pgcICMS: TPageControl;
    tsRegimeNormal: TTabSheet;
    tsSimplesNacional: TTabSheet;
    dbcbbPRDT_ICMS_ORIGEM: TJvDBComboBox;
    dbcbbPRDV_TIPO_VEICULO: TJvDBComboBox;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    tsConversaoUnidades: TTabSheet;
    pnlConvesaoUnidades: TPanel;
    cxgrdConvUnidade: TcxGrid;
    cxgrdbtblvwUnidade: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    pnlControlesConvUnidades: TPanel;
    btnIncluirUnidade: TBitBtn;
    btnAlterarUnidade: TBitBtn;
    btnExcluirUnidade: TBitBtn;
    cxgrdbclmncxgrdbtblvw1PRDU_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PRDU_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PRDU_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PRDU_PRECO_VENDA: TcxGridDBColumn;
    btnVisualizarChassi: TBitBtn;
    btnVisualizarUnidade: TBitBtn;
    pnl1: TPanel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtPRD_ID3: TcxDBTextEdit;
    dbedtPRD_DESCRICAO3: TcxDBTextEdit;
    dbedt4: TJvDBCalcEdit;
    lblEstoqueUnidade: TLabel;
    edtEstoqueUnidade: TJvCalcEdit;
    edtDescricaoConversao: TcxTextEdit;
    pnl2: TPanel;
    cxgrdbclmnUnidadeUN_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnUnidadePRDU_UNIDADE: TcxGridDBColumn;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwAuditoria: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    btnBaixarChassi: TBitBtn;
    tsGrade: TTabSheet;
    pnlGrade: TPanel;
    pnl9: TPanel;
    btnIncluirGrade: TBitBtn;
    btnAlterarGrade: TBitBtn;
    btnExcluirGrade: TBitBtn;
    btnVisualizarGrade: TBitBtn;
    pnlGradeProduto: TPanel;
    lbl47: TLabel;
    lbl48: TLabel;
    lbl49: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    dbedt2: TcxDBTextEdit;
    dbedt3: TJvDBCalcEdit;
    tsMovimentacaoNF: TTabSheet;
    pnl4: TPanel;
    pnl5: TPanel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    dbedtPRD_ID4: TcxDBTextEdit;
    dbedtPRD_DESCRICAO4: TcxDBTextEdit;
    dbedtESTOQUE_PRODUTO_NF: TJvDBCalcEdit;
    cxgrdMovProdutoNF: TcxGrid;
    cxgrdbtblvwMovProdutoNF: TcxGridDBTableView;
    cxgrdbclmnMovProdutoNFPMNF_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_TIPO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_DT_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFESTOQUE_ATUAL: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_USUARIO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFUSU_NOME: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlTopo: TPanel;
    pgcImagemCobBarrasPromocao: TPageControl;
    tsCodBarras: TTabSheet;
    pnlCodigoBar: TPanel;
    btnExcluirCodBarras: TSpeedButton;
    btnIncluirCodBarras: TSpeedButton;
    pnlCodigoBarras: TPanel;
    cxgrdCodigoBarras: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw2PRDC_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRINCIPAL: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    edtCodigoBarras: TcxTextEdit;
    tsImagem: TTabSheet;
    pnlImagem: TPanel;
    pnlFoto: TPanel;
    imgProduto: TImage;
    btnLimparImagem: TBitBtn;
    btnCarregarImagem: TBitBtn;
    pnlTopoEsquerda: TPanel;
    grpDadosVenda: TGroupBox;
    lbl43: TLabel;
    lbl44: TLabel;
    lbl32: TLabel;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    dbedtPRD_LUCRO: TJvDBCalcEdit;
    dbcbbPRD_UN_VENDA: TcxDBLookupComboBox;
    grpDadosCompra: TGroupBox;
    lbl31: TLabel;
    lbl14: TLabel;
    dbcbbPRD_UN_COMPRA: TcxDBLookupComboBox;
    dbedtPRD_PRECO_CUSTO: TJvDBCalcEdit;
    grpDadosProduto: TGroupBox;
    lbl36: TLabel;
    lbl37: TLabel;
    lbl38: TLabel;
    lbl39: TLabel;
    lbl40: TLabel;
    btnAlterarSubgrupo: TSpeedButton;
    btnIncluirSubGrupo: TSpeedButton;
    btnPesquisarSubGrupo: TSpeedButton;
    btnAlterarMarca: TSpeedButton;
    btnIncluirMarca: TSpeedButton;
    btnPesquisarMarca: TSpeedButton;
    lbl41: TLabel;
    lbl42: TLabel;
    btnAlterarGrupo: TSpeedButton;
    btnIncluirGrupo: TSpeedButton;
    btnPesquisarGrupo: TSpeedButton;
    lbl35: TLabel;
    btnAlterarLigacao: TSpeedButton;
    btnIncluirLigacao: TSpeedButton;
    btnPesquisarLigacao: TSpeedButton;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    dbcbbPRD_STATUS: TJvDBComboBox;
    dbcbbPRD_GRUPO: TcxDBLookupComboBox;
    dbcbbPRD_SUBGRUPO: TcxDBLookupComboBox;
    dbcbbPRD_MARCA: TcxDBLookupComboBox;
    dbedtPRD_ID: TcxDBTextEdit;
    dbcbbPRD_TIPO_PRODUTO: TJvDBComboBox;
    dbcbbPRD_LIGACAO: TcxDBLookupComboBox;
    pnlCentro: TPanel;
    grpEstoque: TGroupBox;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    dbedtPRD_ESTOQUE_MINIMO_NF: TJvDBCalcEdit;
    dbedtPRD_ESTOQUE_MINIMO: TJvDBCalcEdit;
    dbcbbPRD_CONTROLA_ESTOQUE: TJvDBComboBox;
    dbedtESTOQUE_PRODUTO_NF4: TcxDBTextEdit;
    dbedtESTOQUE_PRODUTO3: TcxDBTextEdit;
    lbl21: TLabel;
    dbedtPRD_CAIXA_MASTER: TJvDBCalcEdit;
    lbl20: TLabel;
    dbedtPRD_QTDE_CAIXA: TJvDBCalcEdit;
    lbl1: TLabel;
    dbedtPRD_PRECO_CUSTO_LIQ: TJvDBCalcEdit;
    tsCustos: TTabSheet;
    pnl10: TPanel;
    pnl11: TPanel;
    btn4: TBitBtn;
    btn5: TBitBtn;
    btn7: TBitBtn;
    pnl12: TPanel;
    lbl22: TLabel;
    lbl33: TLabel;
    dbedt5: TcxDBTextEdit;
    dbedt6: TcxDBTextEdit;
    cxgrdCustoProdutos: TcxGrid;
    cxgrdbtblvwCustos: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_NOTA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_LUCRO_NOVO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRECO_VENDA_SUG: TcxGridDBColumn;
    cxgrdlvl4: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw3PRDC_PRECO_VENDA_NOVO: TcxGridDBColumn;
    c: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3PRDC_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3PRDC_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3PRDC_DT_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3PRDC_ORIGEM: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3PRDC_ORIGEM_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3PRDC_ALTERAR_PRECO: TcxGridDBColumn;
    btn6: TBitBtn;
    cxgrdbclmncxgrdbtblvw3PRDC_PRECO_CUSTO_TOTAL: TcxGridDBColumn;
    lbl50: TLabel;
    dbedt7: TJvDBCalcEdit;
    lbl51: TLabel;
    dbedt8: TJvDBCalcEdit;
    tsComposicao: TTabSheet;
    pnl6: TPanel;
    cxgrdComposicao: TcxGrid;
    cxgrdbtblvwComposicao: TcxGridDBTableView;
    cxgrdlvl6: TcxGridLevel;
    pnl14: TPanel;
    btnIncluirComposicao: TBitBtn;
    btnAlterarComposicao: TBitBtn;
    btnExcluirComposicao: TBitBtn;
    btnVisualizarComposicao: TBitBtn;
    pnl15: TPanel;
    lbl52: TLabel;
    lbl53: TLabel;
    dbedtPRD_ID5: TcxDBTextEdit;
    dbedtPRD_DESCRICAO5: TcxDBTextEdit;
    cxgrdbclmncxgrdbtblvw5PRDC_MATERIA_PRIMA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRDC_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRDC_DT_INICIO: TcxGridDBColumn;
    grpVolume: TGroupBox;
    lbl45: TLabel;
    lbl46: TLabel;
    dbedtPRD_PESO_LIQUIDO: TJvDBCalcEdit;
    dbedtPRD_PESO_BRUTO: TJvDBCalcEdit;
    Label1: TLabel;
    dbedtPRD_METRAGEM_CUBICA: TJvDBCalcEdit;
    tsPromocao: TTabSheet;
    Panel2: TPanel;
    grpPromocaoQtde: TGroupBox;
    Panel3: TPanel;
    grpPromocaoData: TGroupBox;
    cxgrdPromocao: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    Label4: TLabel;
    dbedtPRD_DT_INI_PROM: TJvDBDateEdit;
    Label5: TLabel;
    dbedtPRD_DT_FIM_PROM: TJvDBDateEdit;
    Label9: TLabel;
    dbedtPRD_VALOR_PROM: TJvDBCalcEdit;
    Panel4: TPanel;
    btnIncluirPromocao: TBitBtn;
    btnExcluirPromocao: TBitBtn;
    cxGridDBTableView1PRDM_QTDE_INI: TcxGridDBColumn;
    cxGridDBTableView1PRDM_QTDE_FIM: TcxGridDBColumn;
    cxGridDBTableView1PRDM_VALOR_PROM: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    lblStatus: TLabel;
    Label10: TLabel;
    Image1: TImage;
    cxGridDBTableView2PVCH_DT_ORIGEM: TcxGridDBColumn;
    pnlClient: TPanel;
    grpObservacao: TGroupBox;
    dbmmoPRD_OBSERVACAO: TcxDBMemo;
    tsBalanca: TTabSheet;
    pnlBalanca: TPanel;
    pnlInformacoesNutriionais: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtPRDN_PORCAO_QTDE: TJvDBCalcEdit;
    Panel6: TPanel;
    pnlQtdePorcao: TPanel;
    Panel8: TPanel;
    dbedtPRDN_VALOR_ENERGETICO: TJvDBCalcEdit;
    Panel9: TPanel;
    dbedtPRDN_CARBOIDRATO: TJvDBCalcEdit;
    Panel10: TPanel;
    dbedtPRDN_PROTEINA: TJvDBCalcEdit;
    Panel11: TPanel;
    dbedtPRDN_GORDURA_TOTAL: TJvDBCalcEdit;
    Panel12: TPanel;
    dbedtPRDN_GORDURA_SATURADA: TJvDBCalcEdit;
    Panel13: TPanel;
    dbedtPRDN_GORDURA_TRANS: TJvDBCalcEdit;
    Panel14: TPanel;
    dbedtPRDN_FIBRA: TJvDBCalcEdit;
    Panel15: TPanel;
    dbedtPRDN_SODIO: TJvDBCalcEdit;
    Panel16: TPanel;
    pnlCarboidratos: TPanel;
    pnlProteinas: TPanel;
    pnlValorEnergetico: TPanel;
    pnlGordTotais: TPanel;
    pnlGordSaturadas: TPanel;
    pnlGordTrans: TPanel;
    pnlFibra: TPanel;
    pnlSodio: TPanel;
    dbcbbPRDN_PORCAO_UN: TJvDBComboBox;
    dbedtPRDN_PART_INT: TJvDBCalcEdit;
    dbcbbPRDN_PART_DECIMAL: TJvDBComboBox;
    dbcbbPRDN_MED_CASERIA: TJvDBComboBox;
    Panel17: TPanel;
    Label16: TLabel;
    Label17: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    Label20: TLabel;
    dbedtPRDN_DESCRICAO: TcxDBTextEdit;
    Label18: TLabel;
    dbedtPRD_BALANCA_TECLA: TJvDBCalcEdit;
    Label21: TLabel;
    dbedtPRD_BALANCA_VALIDADE: TJvDBCalcEdit;
    Label25: TLabel;
    dbcbbPRD_BALANCA_TIPO: TJvDBComboBox;
    Label27: TLabel;
    dbedtPRD_BALANCA_CODIGO: TcxDBTextEdit;
    btnGondola: TBitBtn;
    cxgrdbtblvwComposicaoVALOR_TOTAL: TcxGridDBColumn;
    grpRestricoes: TGroupBox;
    lbl19: TLabel;
    lbl13: TLabel;
    lbl28: TLabel;
    lbl54: TLabel;
    dbcbbPRD_CALCULA_COMISSAO: TJvDBComboBox;
    dbcbbPRD_APLICA_DESCONTO: TJvDBComboBox;
    dbcbbPRD_EXPORTAR: TJvDBComboBox;
    dbedtPRD_COMISSAO_PERC: TJvDBCalcEdit;
    lbl55: TLabel;
    dbedtPRD_REFERENCIA: TcxDBTextEdit;
    lbl29: TLabel;
    dbedtPRD_LOCAL: TcxDBTextEdit;
    lbl56: TLabel;
    dbedtESTOQUE_RESERVADO: TcxDBTextEdit;
    cxgrdbtblvwCustosPRDC_PRECO_CUSTO_LIQ: TcxGridDBColumn;
    cxgrdbtblvw2PRDC_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwUnidadePRDU_COD_BARRAS: TcxGridDBColumn;
    tsValorServico: TTabSheet;
    Panel7: TPanel;
    Panel18: TPanel;
    btnIncluirTabelaServ: TBitBtn;
    btnAlterarTabelaServ: TBitBtn;
    btnVisualizarTabelaServ: TBitBtn;
    btnExcluirTabelaServ: TBitBtn;
    Panel19: TPanel;
    Label2: TLabel;
    Label32: TLabel;
    Label50: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    dbedtPTS_VALOR: TJvDBCalcEdit;
    cxgrdTabelaServ: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel5: TcxGridLevel;
    Label52: TLabel;
    Label53: TLabel;
    dbedtPTS_TIPO_SERVICO: TcxDBTextEdit;
    dbedtTPS_DESCRICAO: TcxDBTextEdit;
    cxGridDBTableView3PTS_ID: TcxGridDBColumn;
    cxGridDBTableView3PTS_SEQUENCIA: TcxGridDBColumn;
    cxGridDBTableView3PTS_TIPO_SERVICO: TcxGridDBColumn;
    cxGridDBTableView3PTS_VALOR: TcxGridDBColumn;
    cxGridDBTableView3TPS_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_CUSTO_UN: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_CUSTO: TcxGridDBColumn;
    Label54: TLabel;
    dbedtCUSTO_MEDIO: TJvDBCalcEdit;
    Label55: TLabel;
    dbedtFC_VALOR_ESTOQUE: TJvDBCalcEdit;
    Panel20: TPanel;
    lbl9: TLabel;
    dbcbbPRDT_ICMS_CSOSN: TJvDBComboBox;
    cxgrdbtblvwMovProdutoNFPMNF_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoNFPMNF_CUSTO_UN: TcxGridDBColumn;
    Label56: TLabel;
    Label57: TLabel;
    dbedtCUSTO_MEDIO_NF: TJvDBCalcEdit;
    dbedtFC_VALOR_ESTOQUE_NF: TJvDBCalcEdit;
    btnBarras: TSpeedButton;
    lbl58: TLabel;
    dbcbbPRD_FRACIONADO: TJvDBComboBox;
    cxgrdbtblvwComposicaoPRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwComposicaoVALOR_TOTAL_CUSTO: TcxGridDBColumn;
    tsRestaurante: TTabSheet;
    pnlRestaurante: TPanel;
    Panel22: TPanel;
    btnIncluirComplemento: TBitBtn;
    btnAlterarComplemento: TBitBtn;
    btnExcluirComplemento: TBitBtn;
    btnVisualizarComplemento: TBitBtn;
    Panel23: TPanel;
    Label59: TLabel;
    btnAlterarLocalPreparo: TSpeedButton;
    btnIncluirLocalPreparo: TSpeedButton;
    dbedtPRD_LOCAL_PREPARO: TJvDBComboEdit;
    edtDescricaoLocalPreparo: TcxTextEdit;
    Label61: TLabel;
    edtImpressoraLocalPraparo: TcxTextEdit;
    Label62: TLabel;
    GroupBox2: TGroupBox;
    lbl10: TLabel;
    dbedtPRDT_ICMS_ALIQ_CRED: TJvDBCalcEdit;
    GroupBox3: TGroupBox;
    Label58: TLabel;
    Label60: TLabel;
    Label63: TLabel;
    dbedtPRDT_ICMS_ST_ALIQ2: TJvDBCalcEdit;
    dbedtPRDT_ICMS_MVA2: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_ALIQ2: TJvDBCalcEdit;
    chckPRD_UTILIZAR_GRADE: TcxDBCheckBox;
    pnl3: TPanel;
    cxgrdGradeIdentificacao: TcxGrid;
    cxgrdbtblvw3: TcxGridDBTableView;
    cxgrdlvl5: TcxGridLevel;
    pnl8: TPanel;
    btnIncluirGradeIdent: TBitBtn;
    btnExcluirGradeIdent: TBitBtn;
    gridItensDBTableViewcxgrdbtblvw3PRDGI_SEQUENCIA: TcxGridDBColumn;
    gridItensDBTableViewcxgrdbtblvw3PRDGI_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewcxgrdbtblvw3PRDGI_PRECO_VENDA: TcxGridDBColumn;
    gridItensDBTableViewcxgrdbtblvw3PRDGI_QUANTIDADE: TcxGridDBColumn;
    btnExportar: TBitBtn;
    pnl7: TPanel;
    cxgrdModoPreparo: TcxGrid;
    cxgrdbtblvw4: TcxGridDBTableView;
    cxgrdlvl7: TcxGridLevel;
    pnl13: TPanel;
    btnIncluirModoPrep: TBitBtn;
    btnAlterarModoPrep: TBitBtn;
    btnExcluirModoPrep: TBitBtn;
    btnVisualizarModoPrep: TBitBtn;
    lbl30: TLabel;
    dbedtPRD_CODIGO_CARDAPIO: TcxDBTextEdit;
    gridItensDBTableViewcxgrdbtblvw4PRMP_MODO_PREPARO: TcxGridDBColumn;
    gridItensDBTableViewcxgrdbtblvw4MDP_DESCRICAO: TcxGridDBColumn;
    pnl16: TPanel;
    pnl17: TPanel;
    cxgrdComplemento: TcxGrid;
    cxgrdbtblvwComplemento: TcxGridDBTableView;
    cxgrdbtblvwComplementoCOM_STATUS: TcxGridDBColumn;
    cxgrdbtblvwComplementoPCO_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbtblvwComplementoCOM_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwComplementoCOM_VALOR: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    pnl18: TPanel;
    pnlTitulo: TPanel;
    Panel21: TPanel;
    pnl20: TPanel;
    cxgrdGrade: TcxGrid;
    cxgrdbtblvwCores: TcxGridDBTableView;
    cxgrdbclmnCoresPRDG_GRADE: TcxGridDBColumn;
    cxgrdbclmnCoresGRA_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCoresPRDG_REFERENCIA: TcxGridDBColumn;
    gridItensDBTableViewPRDG_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmnCoresESTOQUE_GRADE: TcxGridDBColumn;
    cxgrdlvl3: TcxGridLevel;
    pnl21: TPanel;
    Panel24: TPanel;
    gridItensDBTableViewcxgrdbtblvw3PRDGI_DEPENDENTE: TcxGridDBColumn;
    btnAlterarGradeIdent: TBitBtn;
    gridItensDBTableViewcxgrdbtblvw5PRDC_PORCENTAGEM: TcxGridDBColumn;
    tsGrupoRepasse: TTabSheet;
    pnlICMS: TPanel;
    Label70: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    dbedtPRDT_ST_BC_RET: TJvDBCalcEdit;
    dbedtPRDT_ST_VALOR_RET: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_BC_RET: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_VALOR_RET: TJvDBCalcEdit;
    dbedtPRDT_ICMS_VALOR_RET: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_ALIQ_RET: TJvDBCalcEdit;
    pnlICMSRegimeNormal: TPanel;
    lbl11: TLabel;
    Label28: TLabel;
    Label77: TLabel;
    dbcbbPRDT_ICMS_CST: TJvDBComboBox;
    Panel5: TPanel;
    grpICMS: TGroupBox;
    lbl12: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label76: TLabel;
    dbedtPRDT_ICMS_ALIQ: TJvDBCalcEdit;
    dbedtPRDT_ICMS_RED_BC: TJvDBCalcEdit;
    dbedtPRDT_FCP_ALIQ: TJvDBCalcEdit;
    dbcbbPRDT_MOT_DESON: TJvDBComboBox;
    grpICMSST: TGroupBox;
    Label64: TLabel;
    Label65: TLabel;
    lbl18: TLabel;
    Label66: TLabel;
    dbedtPRDT_ICMS_ST_ALIQ: TJvDBCalcEdit;
    dbedtPRDT_ICMS_ST_RED_BC: TJvDBCalcEdit;
    dbedtPRDT_ICMS_MVA: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_ALIQ: TJvDBCalcEdit;
    dbcbbPRDT_TRIBUTACAO_ECF: TJvDBComboBox;
    dbedtPRDT_COD_BENEF: TcxDBTextEdit;
    Label26: TLabel;
    lbl34: TLabel;
    btnAlterarNCM: TSpeedButton;
    btnIncluirNCM: TSpeedButton;
    Label29: TLabel;
    btnAlterarGrupoTrib: TSpeedButton;
    btnIncluirGrupoNCM: TSpeedButton;
    Label30: TLabel;
    lbl57: TLabel;
    btnAlterarCest: TSpeedButton;
    btnIncluirCest: TSpeedButton;
    dbcbbPRDT_TIPO_PRODUTO: TJvDBComboBox;
    dbedtPRD_NCM: TJvDBComboEdit;
    dbedtPRDT_GRUPO_TRIB: TJvDBComboEdit;
    edtGrupoTributacao: TcxTextEdit;
    dbedtPRDT_CEST: TJvDBComboEdit;
    Label51: TLabel;
    ilOpcoes: TcxImageList;
    pmOpcoes: TPopupMenu;
    ImprimirDados: TMenuItem;
    Exportar1: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    btnOpcoes: TcxButton;
//    Label4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCarregarImagemClick(Sender: TObject);
    procedure btnIncluirFornecedorClick(Sender: TObject);
    procedure btnPesquisarSubGrupoClick(Sender: TObject);
    procedure btnPesquisarMarcaClick(Sender: TObject);
    procedure btnIncluirSubGrupoClick(Sender: TObject);
    procedure btnIncluirMarcaClick(Sender: TObject);
    procedure btnAlterarMarcaClick(Sender: TObject);
    procedure btnAlterarSubgrupoClick(Sender: TObject);
    procedure dbedtPRD_LUCROExit(Sender: TObject);
    procedure dbedtPRD_PRECO_VENDAExit(Sender: TObject);
    procedure dbedtPRD_NCMButtonClick(Sender: TObject);
    procedure dbedtPRD_NCMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPRD_NCMExit(Sender: TObject);
    procedure btnIncluirLigacaoClick(Sender: TObject);
    procedure btnAlterarLigacaoClick(Sender: TObject);
    procedure btnPesquisarLigacaoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirChassiClick(Sender: TObject);
    procedure btnAlterarChassiClick(Sender: TObject);
    procedure btnExcluirChassiClick(Sender: TObject);
    procedure dbcbbPRD_TIPO_PRODUTOExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbcbbPRD_LIGACAOExit(Sender: TObject);
    procedure dbcbbPRD_GRUPOExit(Sender: TObject);
    procedure btnPesquisarGrupoClick(Sender: TObject);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
    procedure dbcbbPRD_GRUPOEditing(Sender: TObject; var CanEdit: Boolean);
    procedure dbedtPRD_PRECO_CUSTOExit(Sender: TObject);
    procedure btnIncluirUnidadeClick(Sender: TObject);
    procedure btnAlterarUnidadeClick(Sender: TObject);
    procedure btnExcluirUnidadeClick(Sender: TObject);
    procedure btnVisualizarUnidadeClick(Sender: TObject);
    procedure btnVisualizarChassiClick(Sender: TObject);
    procedure cxgrdbtblvwUnidadeFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnLimparImagemClick(Sender: TObject);
    procedure btnBaixarChassiClick(Sender: TObject);
    procedure btnVisualizarGradeClick(Sender: TObject);
    procedure btnIncluirGradeClick(Sender: TObject);
    procedure btnAlterarGradeClick(Sender: TObject);
    procedure btnExcluirGradeClick(Sender: TObject);
    procedure btnIncluirCodBarrasClick(Sender: TObject);
    procedure btnExcluirCodBarrasClick(Sender: TObject);
    procedure btnAlterarNCMClick(Sender: TObject);
    procedure btnIncluirNCMClick(Sender: TObject);
    procedure btnVisualizarComposicaoClick(Sender: TObject);
    procedure btnIncluirComposicaoClick(Sender: TObject);
    procedure btnAlterarComposicaoClick(Sender: TObject);
    procedure btnExcluirComposicaoClick(Sender: TObject);
    procedure btnExcluirPromocaoClick(Sender: TObject);
    procedure btnIncluirPromocaoClick(Sender: TObject);
    procedure dbedtPRD_VALOR_PROMExit(Sender: TObject);
    procedure dbcbbPRD_STATUSExit(Sender: TObject);
    procedure dbcbbPRD_LIGACAOPropertiesEditValueChanged(Sender: TObject);
    procedure dbcbbPRDT_ICMS_CSTChange(Sender: TObject);
    procedure cxgrdbtblvwMovProdutoNFColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure cxgrdbtblvwMovProdutoColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure cxgrdbtblvwAuditoriaColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cxgrdbtblvwCustosColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure cxgrdbtblvwMovProdutoDataControllerFilterChanged(Sender: TObject);
    procedure cxgrdbtblvwMovProdutoNFDataControllerFilterChanged(
      Sender: TObject);
    procedure btnGondolaClick(Sender: TObject);
    procedure dbedtPRDT_GRUPO_TRIBButtonClick(Sender: TObject);
    procedure dbedtPRDT_GRUPO_TRIBExit(Sender: TObject);
    procedure btnIncluirGrupoNCMClick(Sender: TObject);
    procedure btnAlterarGrupoTribClick(Sender: TObject);
    procedure dbedtPRDT_CESTExit(Sender: TObject);
    procedure dbedtPRDT_CESTButtonClick(Sender: TObject);
    procedure btnIncluirCestClick(Sender: TObject);
    procedure btnAlterarCestClick(Sender: TObject);
    procedure dbcbbPRDT_ICMS_CSTExit(Sender: TObject);
    procedure btnVisualizarTabelaServClick(Sender: TObject);
    procedure btnIncluirTabelaServClick(Sender: TObject);
    procedure btnAlterarTabelaServClick(Sender: TObject);
    procedure btnExcluirTabelaServClick(Sender: TObject);
    procedure dbedtPRD_DESCRICAOKeyPress(Sender: TObject; var Key: Char);
    procedure edtCodigoBarrasKeyPress(Sender: TObject; var Key: Char);
    procedure dbcbbPRDT_ICMS_CSOSNExit(Sender: TObject);
    procedure btnBarrasClick(Sender: TObject);
    procedure dbedtPRD_LOCAL_PREPAROExit(Sender: TObject);
    procedure dbedtPRD_LOCAL_PREPAROButtonClick(Sender: TObject);
    procedure btnIncluirLocalPreparoClick(Sender: TObject);
    procedure btnAlterarLocalPreparoClick(Sender: TObject);
    procedure btnIncluirComplementoClick(Sender: TObject);
    procedure btnVisualizarComplementoClick(Sender: TObject);
    procedure btnAlterarComplementoClick(Sender: TObject);
    procedure btnIncluirGradeIdentClick(Sender: TObject);
    procedure btnExcluirGradeIdentClick(Sender: TObject);
    procedure cxgrdbtblvwCoresFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnExportarClick(Sender: TObject);
    procedure btnVisualizarModoPrepClick(Sender: TObject);
    procedure btnIncluirModoPrepClick(Sender: TObject);
    procedure btnAlterarModoPrepClick(Sender: TObject);
    procedure btnExcluirModoPrepClick(Sender: TObject);
    procedure dbedtPRD_CODIGO_CARDAPIOExit(Sender: TObject);
    procedure btnAlterarGradeIdentClick(Sender: TObject);
    procedure dbedtPRDT_ICMS_ALIQExit(Sender: TObject);
    procedure btnExcluirComplementoClick(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela();
    procedure CarregarDadosNCM();
    procedure CarregarDadosCEST();
    procedure CarregarDadosNCMGrupo();
    procedure CarregarDadosTributos();
    procedure CarregarDadosLigacao();
    procedure CarregarDadoslocalPreparo();
    procedure CarregarImagemProduto;
    procedure AbrirFormularioManutencaoChassi();
    procedure AbrirFormularioConvUnidade();
    procedure AbrirFormularioProdGrade();
    procedure AbrirFormularioComposicao();
    procedure AbrirFormularioPromocao();
    procedure AbrirFormularioGradeIdentificacao();
    procedure AbrirFormularioComplemento(pAcao: string);
    procedure AbrirFormularioModoPreparo(pAcao: string);
    procedure AbrirFormularioTabelaServ();
    procedure AtualizaStatus();
    procedure HabilitarCamposTributacao();
    procedure EncontrarCest();
    procedure PintarMarkup();
    procedure MostrarGradeIdentificadao;
  public
    { Public declarations }
  end;

var
  FrmManProduto: TFrmManProduto;
  vAcaoChassi, vAcaoUnid, vAcaoGrade, vAcaoComposicao, vAcaoPromocao, vAcaoTabelaServ, vAcaoGradeIdent, vCardapioEntrada: string;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UClassAuditoria, UDMAuditoria,
  UClassProdLigacao, UManProdGrupo, UManProdutoUnidade,
  UManProdutoGrade, UClassProdSubGrupo, UManNCM,
  UManProdutoComposicao, UManProdutoPromocao, UDMBase, UClassGondola,
  UClassNaturezaOperacao, UClassNCMGrupo, UDMNCMGrupo, UManNCMGrupo, UClassCEST,
  UManCEST, UDMCest, UManProdTabelaServ, UManProdutoGradeIdentificacao, UManProdModoPreparo;

procedure TFrmManProduto.AbrirFormularioComplemento(pAcao: string);
var
  pAberturaComplemento: TParametro;
begin
  if (DMProduto.fdqryLISTA_PROD_COMPlEMENTO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    pAberturaComplemento.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    pAberturaComplemento.pInteger02 := DMProduto.fdqryLISTA_PROD_COMPlEMENTOPCO_COMPLEMENTO.AsInteger;
    FrmManProdutoComplemento := TFrmManProdutoComplemento.Create(Self, pAcao, pAberturaComplemento);
    FrmManProdutoComplemento.ShowModal;
  finally
    FrmManProdutoComplemento.Release;
  end;
  DMProduto.fdqryLISTA_PROD_COMPLEMENTO.Refresh;
  cxgrdComplemento.SetFocus;
end;

procedure TFrmManProduto.AbrirFormularioComposicao;
begin
  if (DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.RecordCount = 0) and (vAcaoComposicao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA.AsInteger;
    FrmManProdutoComposicao := TFrmManProdutoComposicao.Create(Self, vAcaoComposicao, ParametroAbertura);
    FrmManProdutoComposicao.ShowModal;
  finally
    FrmManProdutoComposicao.Release;
  end;
//  UClassProduto.CalcularPorcentagemComposicao;
  DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Refresh;
  cxgrdComposicao.SetFocus;
end;

procedure TFrmManProduto.AbrirFormularioConvUnidade;
begin
  if (DMProduto.fdqryLISTA_PRODUTO_UNIDADE.RecordCount = 0) and (vAcaoUnid <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_SEQUENCIA.AsInteger;
    FrmManProdutoUnidade := TFrmManProdutoUnidade.Create(Self, vAcaoUnid, ParametroAbertura);
    FrmManProdutoUnidade.ShowModal;
  finally
    FrmManProdutoUnidade.Release;
  end;
  DMProduto.fdqryLISTA_PRODUTO_UNIDADE.Refresh;
  cxgrdConvUnidade.SetFocus;
end;

procedure TFrmManProduto.AbrirFormularioGradeIdentificacao;
var
  ParametroAberturaGrade: TParametro;
begin
  try
    ParametroAberturaGrade.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    ParametroAberturaGrade.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
    ParametroAberturaGrade.pInteger03 := DMProduto.fdqryLISTA_PROD_QTDE_GRADEPRDGI_SEQUENCIA.AsInteger;
    frmManProdutoGradeIdentificacao := TfrmManProdutoGradeIdentificacao.Create(Self, vAcaoGradeIdent, ParametroAberturaGrade);
    frmManProdutoGradeIdentificacao.ShowModal;
  finally
    frmManProdutoGradeIdentificacao.Release;
  end;
  DMProduto.fdqryLISTA_PROD_QTDE_GRADE.Refresh;
  cxgrdGradeIdentificacao.SetFocus;
end;

procedure TFrmManProduto.AbrirFormularioManutencaoChassi;
begin
  if (DMProduto.fdqryLISTA_PRODUTO_CHASSI.RecordCount = 0) and (vAcaoChassi <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    ParametroAbertura.pString01 := DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_CHASSI.AsString;
    FrmManProdutoChassi := TFrmManProdutoChassi.Create(Self, vAcaoChassi, ParametroAbertura);
    FrmManProdutoChassi.ShowModal;
  finally
    FrmManProdutoChassi.Release;
  end;
  DMProduto.fdqryLISTA_PRODUTO_CHASSI.Refresh;
  cxgrdChassi.SetFocus;
end;

procedure TFrmManProduto.AbrirFormularioModoPreparo(pAcao: string);
var
  ParametroAberturaModo: TParametro;
begin
  if (DMProduto.fdqryLISTA_MODO_PREPARO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    ParametroAberturaModo.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    ParametroAberturaModo.pInteger02 := DMProduto.fdqryLISTA_MODO_PREPAROPRMP_MODO_PREPARO.AsInteger;
    frmManProdModoPreparo := TfrmManProdModoPreparo.Create(Self, pAcao, ParametroAberturaModo);
    frmManProdModoPreparo.ShowModal;
  finally
    frmManProdModoPreparo.Release;
  end;
  DMProduto.fdqryLISTA_MODO_PREPARO.Refresh;
  cxgrdModoPreparo.SetFocus;
end;

procedure TFrmManProduto.AbrirFormularioProdGrade;
var
  ParametroAberturaGrade: TParametro;
begin
  if (DMProduto.fdqryLISTA_PRODUTO_GRADE.RecordCount = 0) and (vAcaoGrade <> 'I') then
    Exit;
  try
    ParametroAberturaGrade.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    ParametroAberturaGrade.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
    FrmManProdutoGrade := TFrmManProdutoGrade.Create(Self, vAcaoGrade, ParametroAberturaGrade);
    FrmManProdutoGrade.ShowModal;
  finally
    FrmManProdutoGrade.Release;
  end;
  DMProduto.fdqryLISTA_PRODUTO_GRADE.Refresh;
  cxgrdGrade.SetFocus;
end;

procedure TFrmManProduto.AbrirFormularioPromocao;
var
  ParametroAberturaPromocao: TParametro;
begin
  if (DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.RecordCount = 0) and (vAcaoPromocao <> 'I') then
    Exit;
  try
    ParametroAberturaPromocao.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    ParametroAberturaPromocao.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_PROMOCAOPRDM_SEQUENCIA.AsInteger;
    FrmManProdutoPromocao := TFrmManProdutoPromocao.Create(Self, vAcaoPromocao, ParametroAberturaPromocao);
    FrmManProdutoPromocao.ShowModal;
  finally
    FrmManProdutoPromocao.Release;
  end;
  DMProduto.fdqryLISTA_PRODUTO_PROMOCAO.Refresh;
  UClassProduto.AtualizarStatusProduto(Acao);
  AtualizaStatus;
  cxgrdPromocao.SetFocus;
end;

procedure TFrmManProduto.AbrirFormularioTabelaServ;
var
  ParametroAberturaTabelaServ: TParametro;
begin
  if (DMProduto.fdqryLISTA_PROD_TABELA_SERV.RecordCount = 0) and (vAcaoTabelaServ <> 'I') then
    Exit;
  try
    ParametroAberturaTabelaServ.pInteger01 := DMProduto.fdqryLISTA_PROD_TABELA_SERVPTS_ID.AsInteger;
    ParametroAberturaTabelaServ.pInteger02 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    FrmManProdTabelaServ := TFrmManProdTabelaServ.Create(Self, vAcaoTabelaServ, ParametroAberturaTabelaServ);
    FrmManProdTabelaServ.ShowModal;
  finally
    FrmManProdTabelaServ.Release;
  end;
  DMProduto.fdqryLISTA_PROD_TABELA_SERV.Refresh;
  cxgrdTabelaServ.SetFocus;
end;

procedure TFrmManProduto.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage   := tsDadosPrincipais;
  tsCustos.TabVisible := (TGlobal.GetInstance.UsuVerCusto <> 'N');
  pnlDadosPrincipais.Enabled := True;
  grpDadosProduto.Enabled    := ((Acao = 'I') or (Acao = 'A'));
  grpDadosVenda.Enabled      := ((Acao = 'I') or (Acao = 'A'));
  grpDadosCompra.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  grpVolume.Enabled          := ((Acao = 'I') or (Acao = 'A'));
  grpRestricoes.Enabled      := ((Acao = 'I') or (Acao = 'A'));
  grpEstoque.Enabled         := ((Acao = 'I') or (Acao = 'A'));
  grpObservacao.Enabled      := ((Acao = 'I') or (Acao = 'A'));
  pnlCodigoBar.Enabled       := ((Acao = 'I') or (Acao = 'A'));

  btnLimparImagem.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  btnCarregarImagem.Enabled   := ((Acao = 'I') or (Acao = 'A'));
  edtCodigoBarras.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirCodBarras.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirCodBarras.Enabled := ((Acao = 'I') or (Acao = 'A'));
  grpPromocaoData.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirPromocao.Enabled  := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirPromocao.Enabled  := ((Acao = 'I') or (Acao = 'A'));

  grpDadosCompra.Visible := (TGlobal.GetInstance.UsuVerCusto <> 'N');

  btnGondola.Visible := ((Acao = 'I') or (Acao = 'A'));

  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'P') then
    pgcImagemCobBarrasPromocao.ActivePage := tsPromocao
  else
    pgcImagemCobBarrasPromocao.ActivePage := tsCodBarras;

  //Tributos
  pnlTributacao.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Balança
  tsBalanca.TabVisible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B');
  pnlBalanca.Enabled := ((Acao = 'I') or (Acao = 'A'));
  pnlGradeProduto.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Unidades medidas
  btnIncluirUnidade.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarUnidade.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirUnidade.Enabled := ((Acao = 'I') or (Acao = 'A'));
  tsConversaoUnidades.TabVisible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'N') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'P');
  //tsGrade.TabVisible             := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G');
  //tsRestaurante.TabVisible       := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'R');

  // veiculos
  grpDadosVeiculo.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirChassi.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarChassi.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirChassi.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnBaixarChassi.Enabled := ((Acao = 'I') or (Acao = 'A'));
  tsVeiculo.TabVisible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V');

  //Composição
  btnIncluirComposicao.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarComposicao.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirComposicao.Enabled := ((Acao = 'I') or (Acao = 'A'));

  //Tipo Serviço
  btnIncluirTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Custo
  dbcbbPRD_TIPO_PRODUTO.Enabled := ((Acao = 'I') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'N') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = EmptyStr));

  if ((Acao = 'A') or (Acao = 'V') or (Acao = 'E')) then
    CarregarImagemProduto;

  // Coluna de Estoque não aparece se Produto for do tipo a Serviço
  cxgrdbtblvwMovProduto.Columns[cxgrdbtblvwMovProdutoESTOQUE_ATUAL.Index].Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString <> 'S');
  lblEstoque.Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString <> 'S');
  dbedtESTOQUE_PRODUTO.Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString <> 'S');

  // Dados fiscais
  if (TGlobal.GetInstance.EmpCrt = 1) then
  begin
    pgcICMS.ActivePage :=  tsSimplesNacional;
  end
  else
  begin
    pgcICMS.ActivePage :=  tsRegimeNormal;
  end;

  CarregarDadosNCMGrupo;
  CarregarDadoslocalPreparo;
  HabilitarCamposTributacao;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  // Habilitar movimentações loja ou deposito
  tsMovimentacao.TabVisible   := (TGlobal.GetInstance.EmpcEstoqueDeposito <> 'N');
  tsMovimentacaoNF.TabVisible := (TGlobal.GetInstance.EmpcEstoqueLoja <> 'N');

  AtualizaStatus;

  dbedtPRD_PRECO_VENDA.Enabled := not(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0);
  dbedtPRD_LUCRO.Enabled := dbedtPRD_PRECO_VENDA.Enabled;

  if (Acao = 'I') then
    dbcbbPRD_TIPO_PRODUTO.SetFocus
  else
  if (Acao = 'A') then
    dbedtPRD_DESCRICAO.SetFocus;

  //Pintar Markup
  PintarMarkup;

  //Guardo o código do Cardapio
  vCardapioEntrada := DMProduto.fdqryTB_PRODUTOPRD_CODIGO_CARDAPIO.AsString;
end;

procedure TFrmManProduto.AtualizaStatus;
begin
  lblStatus.Caption := dbcbbPRD_STATUS.Text;
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'A') then
    lblStatus.Color   := $0044E140
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'I') then
    lblStatus.Color   := clRed
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'L') then
    lblStatus.Color   := clSilver
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'P') then
    lblStatus.Color   := $00FF8000;
end;

procedure TFrmManProduto.btnAlterarCestClick(Sender: TObject);
var
  vAberturaCest: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsInteger > 0))then
      Exit;
    vAberturaCest.pString01 := DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString;
    try
      FrmManNCM := TFrmManNCM.Create(Self, 'A', vAberturaCest);
      FrmManNCM.ShowModal;
    finally
      FrmManNCM.Release;
    end;
  finally
    dbedtPRD_NCM.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarChassiClick(Sender: TObject);
begin
  inherited;
  if (DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_STATUS.AsString = 'V') then
  begin
    MessageDlg('Não é possível alterar CHASSI de Veículos VENDIDO !', mtInformation, [mbYes], 0);
    Exit;
  end;
//  if (DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_ORIGEM.AsString <> 'MANUAL') then
//  begin
//    MessageDlg('Só é possível alterar CHASSI de Veículos lançados MANUALMENTE.' + sLineBreak +
//               'CHASSI incluso em: ' + DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_ORIGEM.AsString +
//               ' Número: ' + DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_ORIGEM_NUMERO.AsString , mtInformation, [mbYes], 0);
//    Exit;
//  end;
  vAcaoChassi := 'A';
  AbrirFormularioManutencaoChassi;
end;

procedure TFrmManProduto.btnAlterarComplementoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioComplemento('A');
end;

procedure TFrmManProduto.btnAlterarComposicaoClick(Sender: TObject);
begin
  inherited;
  vAcaoComposicao := 'A';
  AbrirFormularioComposicao;
end;

procedure TFrmManProduto.btnAlterarGradeClick(Sender: TObject);
begin
  inherited;
  vAcaoGrade := 'A';
  AbrirFormularioProdGrade;
end;

procedure TFrmManProduto.btnAlterarGrupoClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger;
    try
      FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'A', vAberturaMarca);
      FrmManProdGrupo.ShowModal;
    finally
      FrmManProdGrupo.Release;
    end;
    DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
  finally
    dbcbbPRD_GRUPO.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarLigacaoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (DMProduto.fdqryTB_PRODUTO.State in [dsEdit, dsInsert]) then
    DMProduto.fdqryTB_PRODUTO.Post;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.CommitRetaining;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0))then
      Exit;
    vAberturaLigacao.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger;
    try
      FrmManProdLigacao := TFrmManProdLigacao.Create(Self, 'A', vAberturaLigacao);
      FrmManProdLigacao.ShowModal;
    finally
      FrmManProdLigacao.Release;
    end;
    DMProdLigacao.fdqryLISTA_LIGACAO.Refresh;
    DMProduto.fdqryTB_PRODUTO.Refresh;
    DMProduto.fdqryTB_PRODUTO.Edit;
    CarregarDadosLigacao;
  finally
    dbcbbPRD_LIGACAO.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarLocalPreparoClick(Sender: TObject);
var
  vAberturaLocal: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMProduto.fdqryTB_PRODUTOPRD_LOCAL_PREPARO.AsInteger > 0))then
    Exit;
  vAberturaLocal.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_LOCAL_PREPARO.AsInteger;
  try
    FrmManLocalPreparo := TFrmManLocalPreparo.Create(Self, 'A', vAberturaLocal);
    FrmManLocalPreparo.ShowModal;
  finally
    FrmManLocalPreparo.Release;
    dbedtPRD_LOCAL_PREPARO.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarMarcaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_MARCA.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_MARCA.AsInteger;
    try
      FrmManProdMarca := TFrmManProdMarca.Create(Self, 'A', vAberturaMarca);
      FrmManProdMarca.ShowModal;
    finally
      FrmManProdMarca.Release;
    end;
    DMProdMarca.fdqryLISTA_MARCA.Refresh;
  finally
    dbcbbPRD_MARCA.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarModoPrepClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioModoPreparo('A');
end;

procedure TFrmManProduto.btnAlterarNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_NCM.AsInteger > 0))then
      Exit;
    vAberturaNCM.pString01 := DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString;
    try
      FrmManNCM := TFrmManNCM.Create(Self, 'A', vAberturaNCM);
      FrmManNCM.ShowModal;
    finally
      FrmManNCM.Release;
    end;
  finally
    dbedtPRD_NCM.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarSubgrupoClick(Sender: TObject);
var
  vAberturaSubGrupo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.AsInteger > 0))then
      Exit;
    vAberturaSubGrupo.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.AsInteger;
    try
      FrmManProdSubGrupo := TFrmManProdSubGrupo.Create(Self, 'A', vAberturaSubGrupo);
      FrmManProdSubGrupo.ShowModal;
    finally
      FrmManProdSubGrupo.Release;
    end;
    DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Refresh;
  finally
    dbcbbPRD_SUBGRUPO.SetFocus;
    // Abrir lookups denovo (ManSubGrupo tem lookup para grupos e pode fechar a query de lookup de grupo)
    UClassProduto.AbrirQueryLookup;
  end;
end;

procedure TFrmManProduto.btnAlterarTabelaServClick(Sender: TObject);
begin
  inherited;
  vAcaoTabelaServ := 'A';
  AbrirFormularioTabelaServ;
end;

procedure TFrmManProduto.btnAlterarUnidadeClick(Sender: TObject);
begin
  inherited;
  vAcaoUnid := 'A';
  AbrirFormularioConvUnidade;
end;

procedure TFrmManProduto.btnBaixarChassiClick(Sender: TObject);
begin
  inherited;
  if (DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_STATUS.AsString = 'V') then
  begin
    MessageDlg('Não é possível Baixar CHASSI de Veículos VENDIDO !', mtInformation, [mbYes], 0);
    Exit;
  end;
  vAcaoChassi := 'B';
  AbrirFormularioManutencaoChassi;
end;

procedure TFrmManProduto.btnBarrasClick(Sender: TObject);
var
  i, fak, sum : Integer;
  vCodigo: string;
Begin
  inherited;
  sum := 0;
  vCodigo := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
  fak := Length(vCodigo);
  edtCodigoBarras.Text := EmptyStr;

  for i := 1 to Length(vCodigo) do
  begin
    if (fak mod 2) = 0 then
      sum := sum + (StrToInt(vCodigo[i])*1)
    else
      sum := sum + (StrToInt(vCodigo[i])*3);
    dec(fak);
  end;

  if (sum mod 10) = 0 then
    edtCodigoBarras.Text := vCodigo + '0'
  else
    edtCodigoBarras.Text := vCodigo + IntToStr(10-(sum mod 10));

  btnIncluirCodBarrasClick(Sender);
end;

procedure TFrmManProduto.btnIncluirFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  vAberturaFornecedor.pInteger01 := 0;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'I', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
  end;
  // Refresh Pesquisa Fornecedor para Fornecedor Incluído ficar Acessivel no Produto
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
end;

procedure TFrmManProduto.btnIncluirGradeClick(Sender: TObject);
begin
  inherited;
  vAcaoGrade := 'I';
  AbrirFormularioProdGrade;
end;

procedure TFrmManProduto.btnIncluirGradeIdentClick(Sender: TObject);
begin
  inherited;
  vAcaoGradeIdent := 'I';
  AbrirFormularioGradeIdentificacao;
end;

procedure TFrmManProduto.btnIncluirGrupoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'I', vAberturaLigacao);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
  end;
  // Refresh Grupo Incluído ficar Acessivel no Produto
  DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
end;

procedure TFrmManProduto.btnIncluirCestClick(Sender: TObject);
var
  vAberturaCest: TParametro;
begin
  inherited;
  vAberturaCest.pString01 := EmptyStr;
  try
    FrmManCest := TFrmManCest.Create(Self, 'I', vAberturaCest);
    FrmManCest.ShowModal;
  finally
    FrmManCest.Release;
  end;
end;

procedure TFrmManProduto.btnIncluirChassiClick(Sender: TObject);
begin
  inherited;
  vAcaoChassi := 'I';
  AbrirFormularioManutencaoChassi;
end;

procedure TFrmManProduto.btnIncluirCodBarrasClick(Sender: TObject);
var
  vProdCodBarras: TProdutoCodBarras;
begin
  inherited;
  if (edtCodigoBarras.Text = EmptyStr) then
    Exit;
  try
    try
      vProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(edtCodigoBarras.Text));
      try
        if (vProdCodBarras.PrdcProduto > 0) then
          raise Exception.Create('Código de Barras já pertence ao Produto de Código: ' + IntToStr(vProdCodBarras.PrdcProduto) + ' - VERIFIQUE');
      finally
        FreeAndNil(vProdCodBarras);
      end;

      UClassProduto.IncluirCodigoBarras(Trim(edtCodigoBarras.Text));
      UClassProduto.AbrirQueryCodBarras(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      MessageDlg('Código Barras incluído com Sucesso!', mtInformation, [mbOk], 0);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
      end;
    end;
  finally
    edtCodigoBarras.SetFocus;
  end;
end;

procedure TFrmManProduto.btnIncluirComplementoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioComplemento('I');
end;

procedure TFrmManProduto.btnIncluirComposicaoClick(Sender: TObject);
begin
  inherited;
  vAcaoComposicao := 'I';
  AbrirFormularioComposicao;
end;

procedure TFrmManProduto.btnIncluirLigacaoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManProdLigacao := TFrmManProdLigacao.Create(Self, 'I', vAberturaLigacao);
    FrmManProdLigacao.ShowModal;
  finally
    FrmManProdLigacao.Release;
  end;
  // Refresh Ligação Incluído ficar Acessivel no Produto
  DMProdLigacao.fdqryLISTA_LIGACAO.Refresh;
end;

procedure TFrmManProduto.btnIncluirLocalPreparoClick(Sender: TObject);
var
  vAberturaLocal: TParametro;
begin
  inherited;
  vAberturaLocal.pInteger01 := 0;
  try
    FrmManLocalPreparo := TFrmManLocalPreparo.Create(Self, 'I', vAberturaLocal);
    FrmManLocalPreparo.ShowModal;
  finally
    FrmManLocalPreparo.Release;
    dbedtPRD_LOCAL_PREPARO.SetFocus;
  end;
end;

procedure TFrmManProduto.btnIncluirMarcaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  vAberturaMarca.pInteger01 := 0;
  try
    FrmManProdMarca := TFrmManProdMarca.Create(Self, 'I', vAberturaMarca);
    FrmManProdMarca.ShowModal;
  finally
    FrmManProdMarca.Release;
  end;
  // Refresh Marca Incluído ficar Acessivel no Produto
  DMProdMarca.fdqryLISTA_MARCA.Refresh;
end;

procedure TFrmManProduto.btnIncluirModoPrepClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioModoPreparo('I');
end;

procedure TFrmManProduto.btnIncluirNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  vAberturaNCM.pString01 := EmptyStr;
  try
    FrmManNCM := TFrmManNCM.Create(Self, 'I', vAberturaNCM);
    FrmManNCM.ShowModal;
  finally
    FrmManNCM.Release;
  end;
end;

procedure TFrmManProduto.btnIncluirPromocaoClick(Sender: TObject);
begin
  inherited;
  vAcaoPromocao := 'I';
  AbrirFormularioPromocao;
end;

procedure TFrmManProduto.btnIncluirSubGrupoClick(Sender: TObject);
var
  vAberturaSubGrupo: TParametro;
begin
  inherited;
  vAberturaSubGrupo.pInteger01 := 0;
  try
    FrmManProdSubGrupo := TFrmManProdSubGrupo.Create(Self, 'I', vAberturaSubGrupo);
    FrmManProdSubGrupo.ShowModal;
  finally
    FrmManProdSubGrupo.Release;
  end;
  // Refresh SubGrupo Incluído ficar Acessivel no Produto
  DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Refresh;
  // Abrir lookups denovo (ManSubGrupo tem lookup para grupos e pode fechar a query de lookup de grupo)
  UClassProduto.AbrirQueryLookup;
end;

procedure TFrmManProduto.btnIncluirTabelaServClick(Sender: TObject);
begin
  inherited;
  vAcaoTabelaServ := 'I';
  AbrirFormularioTabelaServ;
end;

procedure TFrmManProduto.btnIncluirUnidadeClick(Sender: TObject);
begin
  inherited;
  vAcaoUnid := 'I';
  AbrirFormularioConvUnidade;
end;

procedure TFrmManProduto.btnLimparImagemClick(Sender: TObject);
begin
  inherited;
  DMProduto.fdqryTB_PRODUTOPRD_FOTO.Clear;
  imgProduto.Picture := nil;
end;

procedure TFrmManProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProduto.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnCarregarImagemClick(Sender: TObject);
var
  diretorio: string;
begin
  inherited;
  try
    diretorio := TGlobal.GetInstance.EmpcCaminhoFotosProd;
    if (diretorio = EmptyStr) then
      raise Exception.Create('Caminho das fotos deve ser informado no cadastro de empresa - Verifique');

    if not(DirectoryExists(diretorio)) then
      raise Exception.Create('Caminho das fotos informado não é válido - Verifique');

    if dlgPictureProduto.Execute then
    begin
      imgProduto.Picture.LoadFromFile(dlgPictureProduto.FileName);
      diretorio := diretorio + '\' + DMProduto.fdqryTB_PRODUTOPRD_ID.AsString +  ExtractFileExt(dlgPictureProduto.FileName);
      imgProduto.Picture.SaveToFile(diretorio);
      DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString + ExtractFileExt(dlgPictureProduto.FileName);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os produtos de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnExcluirChassiClick(Sender: TObject);
begin
  inherited;
  if (DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_STATUS.AsString = 'V') then
  begin
    MessageDlg('Não é possível excluir CHASSI de Veículos VENDIDO !', mtInformation, [mbYes], 0);
    Exit;
  end;
  if (DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_ORIGEM.AsString <> 'MANUAL') then
  begin
    MessageDlg('Só é possível excluir CHASSI de Veículos lançados MANUALMENTE.' + sLineBreak +
               'CHASSI incluso em: ' + DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_ORIGEM.AsString +
               ' Código: ' + DMProduto.fdqryLISTA_PRODUTO_CHASSIPVCH_ORIGEM_NUMERO.AsString , mtInformation, [mbYes], 0);
    Exit;
  end;
  vAcaoChassi := 'E';
  AbrirFormularioManutencaoChassi;
end;

procedure TFrmManProduto.btnExcluirCodBarrasClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Código de Barras do Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassProduto.ExcluirCodigoBarrasProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_COD_BARRAS.AsString);
    DMProduto.fdqryLISTA_CODIGO_BARRAS.Refresh;
    MessageDlg('Código Barras excluído com Sucesso!', mtInformation, [mbOk], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnExcluirComplementoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioComplemento('E');
end;

procedure TFrmManProduto.btnExcluirComposicaoClick(Sender: TObject);
begin
  inherited;
  vAcaoComposicao := 'E';
  AbrirFormularioComposicao;
end;

procedure TFrmManProduto.btnExcluirGradeClick(Sender: TObject);
begin
  inherited;
  vAcaoGrade := 'E';
  AbrirFormularioProdGrade;
end;

procedure TFrmManProduto.btnExcluirGradeIdentClick(Sender: TObject);
begin
  inherited;
  vAcaoGradeIdent := 'E';
  AbrirFormularioGradeIdentificacao;
end;

procedure TFrmManProduto.btnExcluirModoPrepClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioModoPreparo('E');
end;

procedure TFrmManProduto.btnExcluirPromocaoClick(Sender: TObject);
begin
  inherited;
  vAcaoPromocao := 'E';
  AbrirFormularioPromocao;
end;

procedure TFrmManProduto.btnExcluirTabelaServClick(Sender: TObject);
begin
  inherited;
  vAcaoTabelaServ := 'E';
  AbrirFormularioTabelaServ;
end;

procedure TFrmManProduto.btnExcluirUnidadeClick(Sender: TObject);
begin
  inherited;
  vAcaoUnid := 'E';
  AbrirFormularioConvUnidade;
end;

procedure TFrmManProduto.btnExportarClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManProdutoSelecionar, FrmManProdutoSelecionar);
  try
    if (FrmManProdutoSelecionar.ShowModal = mrOK) then
    begin
      // Incluir complementos nos produtos selecionados
      UClassProduto.ExportarComplementosProdutosSel;
      MessageDlg('Complementos Exportados com Sucesso!', mtInformation, [mbOK], 0);
    end;
  finally
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Close;
    FreeAndNil(FrmManProdutoSelecionar);
  end;
end;

procedure TFrmManProduto.btnGondolaClick(Sender: TObject);
var
  vGondola: TGondola;
begin
  inherited;
  try
    if (pgcManutencao.ActivePage = tsConversaoUnidades) then
    begin
      if not(DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_PRODUTO.AsInteger > 0)then
        raise Exception.Create('Não existe conversão de unidade a ser enviada à gôndola.');
      vGondola := TGondola.Create;
      try
        vGondola.GdlProduto := DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_PRODUTO.AsInteger;
        vGondola.GdlDescricao := DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
        vGondola.GdlValor   := DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_PRECO_VENDA.AsCurrency;
        vGondola.GdlUN      := DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_UNIDADE.AsString;
        vGondola.GdlCodigoBarras := DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_COD_BARRAS.AsString;
        vGondola.GdlQuantidade := 1;
        vGondola.GdlSelecionado := 'S';
        vGondola.GdlUsuario := TGlobal.GetInstance.UsuId;
        UClassGondola.IncluirGondola(vGondola);
      finally
        FreeAndNil(vGondola);
      end;
    end
    else
    begin
      if not(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger > 0)then
        Exit;
      UClassProduto.EnviarProdutoGondola(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
    end;
    MessageDlg('Produto enviado para Gôndola com Sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnPesquisarSubGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.AsInteger := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsInteger;
      dbcbbPRD_SUBGRUPO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProduto.btnVisualizarChassiClick(Sender: TObject);
begin
  inherited;
  vAcaoChassi := 'V';
  AbrirFormularioManutencaoChassi;
end;

procedure TFrmManProduto.btnVisualizarComplementoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioComplemento('V');
end;

procedure TFrmManProduto.btnVisualizarComposicaoClick(Sender: TObject);
begin
  inherited;
  vAcaoComposicao := 'V';
  AbrirFormularioComposicao;
end;

procedure TFrmManProduto.btnVisualizarGradeClick(Sender: TObject);
begin
  inherited;
  vAcaoUnid := 'V';
  AbrirFormularioProdGrade;
end;

procedure TFrmManProduto.btnVisualizarModoPrepClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioModoPreparo('V');
end;

procedure TFrmManProduto.btnVisualizarTabelaServClick(Sender: TObject);
begin
  inherited;
  vAcaoTabelaServ := 'V';
  AbrirFormularioTabelaServ;
end;

procedure TFrmManProduto.btnVisualizarUnidadeClick(Sender: TObject);
begin
  inherited;
  vAcaoUnid := 'V';
  AbrirFormularioConvUnidade;
end;

procedure TFrmManProduto.btnPesquisarGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
      dbcbbPRD_GRUPO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProduto.btnPesquisarLigacaoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdLigacao.fdqryLISTA_LIGACAO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Ligação de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger := DMProdLigacao.fdqryLISTA_LIGACAOPLIG_ID.AsInteger;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProduto.btnPesquisarMarcaClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_MARCA.AsInteger := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsInteger;
      dbcbbPRD_MARCA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProduto.CarregarDadosCEST;
var
  vCEST: TCEST;
begin
  if (dbedtPRDT_CEST.Text = EmptyStr) then
    Exit;
  vCEST := UClassCEST.RetornarDadosCEST(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString, DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCEST.CestCodigo = EmptyStr) then
      begin
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.Clear;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.Clear;
        dbedtPRDT_CEST.SetFocus;
        raise Exception.Create('CEST informado não Existe');
      end;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString := vCEST.CestNcm;
    end;
  finally
    FreeAndNil(vCEST);
  end;
end;

procedure TFrmManProduto.CarregarDadosLigacao;
var
  vLigacao: TProdLigacao;
begin
  if (dbcbbPRD_LIGACAO.Text = EmptyStr) then
    Exit;
  vLigacao := UClassProdLigacao.RetornarDadosLigacao(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vLigacao.PLigId = 0) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.Clear;
        dbcbbPRD_LIGACAO.SetFocus;
        raise Exception.Create('Ligação informado não Existe');
      end;
      DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency := vLigacao.PLigPrecoVenda;
      UClassProduto.CalcularLucro();
    end;
  finally
    FreeAndNil(vLigacao);
  end;
end;

procedure TFrmManProduto.CarregarDadoslocalPreparo;
var
  vLocal: TLocalPreparo;
begin
  edtDescricaoLocalPreparo.Clear;
  edtImpressoraLocalPraparo.Clear;
  if not(DMProduto.fdqryTB_PRODUTOPRD_LOCAL_PREPARO.AsInteger > 0) then
    Exit;
  vLocal := UClassLocalPreparo.RetornaDadosLocalPreparo(DMProduto.fdqryTB_PRODUTOPRD_LOCAL_PREPARO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if not(vLocal.LocId > 0) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_LOCAL_PREPARO.Clear;
        pgcManutencao.ActivePage := tsRestaurante;
        dbedtPRD_LOCAL_PREPARO.SetFocus;
        raise Exception.Create('Local de Preparo informado não Existe');
      end;
      edtDescricaoLocalPreparo.Text := vLocal.LocDescricao;
      edtImpressoraLocalPraparo.Text := vLocal.LocImpressora;
    end;
  finally
    FreeAndNil(vLocal);
  end;
end;

procedure TFrmManProduto.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (dbedtPRD_NCM.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_NCM.Clear;
        dbedtPRD_NCM.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
      EncontrarCest;
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManProduto.CarregarDadosNCMGrupo;
var
  vNCMGrupo : TNCMGrupo;
begin
  dbedtPRD_NCM.Enabled := True;
  dbcbbPRDT_ICMS_CST.Enabled := True;
  pnlICMSRegimeNormal.Enabled := True;
  edtGrupoTributacao.Clear;
  if not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.AsInteger > 0) then
    Exit;
  vNCMGrupo := UClassNCMGrupo.RetornarDadosNCMGrupo(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.AsInteger);
  try
    edtGrupoTributacao.Text := vNCMGrupo.NcmgDescricao;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vNCMGrupo.NcmgId = 0) then
      begin
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.Clear;
        edtGrupoTributacao.Clear;
        dbedtPRDT_GRUPO_TRIB.SetFocus;
        raise Exception.Create('Grupo de Tributação informada não existe.');
      end;
      DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := vNCMGrupo.NcmgNCM;
      dbedtPRD_NCM.Enabled := False;
      dbcbbPRDT_ICMS_CST.Enabled := False;
      EncontrarCest;
      CarregarDadosTributos;
      if (TGlobal.GetInstance.EmpCrt = 1) and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = EmptyStr) then
        raise Exception.Create('Grupo de Tributação não possui tributação cadastrada para esse produto - VERIFIQUE')
      else
      if (TGlobal.GetInstance.EmpCrt <> 1) and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString = EmptyStr) then
        raise Exception.Create('Grupo de Tributação não possui tributação cadastrada para esse produto - VERIFIQUE');
    end;
  finally
    FreeAndNil(vNCMGrupo);
  end;
end;

procedure TFrmManProduto.CarregarDadosTributos;
var
  vObjNCMTributacao: TNCMTributo;
  vObjNatOpPadrao: TNaturezaOperacao;
  vTipoProd: string;
  vGrupoTrib: Integer;
begin
  // Buscar tributação do ncm
  vObjNatOpPadrao := UClassNaturezaOperacao.RetornarNatOpPadrao();
  try
    // Buscar tributação do ncm
    if (vObjNatOpPadrao.NopCfopGrupo > 0) then
    begin
      try
        if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString = '04') then
          vTipoProd := 'I'
        else
        if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString = '00') then
          vTipoProd := 'C';

        vGrupoTrib := DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.AsInteger;
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOpPadrao.NopCfopGrupo, DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString, TGlobal.GetInstance.EstSigla, 'T', vTipoProd);
        
        // Se Encontrar tributação no NCM
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString  := vObjNCMTributacao.NcmtIcmsOrigem;
        if (TGlobal.GetInstance.EmpCrt = 1) then
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString := vObjNCMTributacao.NcmtIcmsCsosn
        else
          DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString   := vObjNCMTributacao.NcmtIcmsCst;

        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsFloat      := vObjNCMTributacao.NcmtIcmsAliq;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ.AsFloat       := vObjNCMTributacao.NcmtFCPAliq;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsFloat    := vObjNCMTributacao.NcmtIcmsRedBc;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsFloat   := vObjNCMTributacao.NcmtIcmsStAliq;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MVA.AsFloat       := vObjNCMTributacao.NcmtIcmsStMva;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC.AsFloat := vObjNCMTributacao.NcmtIcmsStRedBc;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ.AsFloat    := vObjNCMTributacao.NcmtFCPSTAliq;
      finally
        FreeAndNil(vObjNCMTributacao);
      end;
    end;
  finally
    FreeAndNil(vObjNatOpPadrao);
  end;
  HabilitarCamposTributacao;
end;

procedure TFrmManProduto.CarregarImagemProduto;
var
  vArqImagem: String;
begin
  try
    vArqImagem := TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString;
    imgProduto.Picture.LoadFromFile(vArqImagem);
  except
    raise Exception.Create('Caminho da Imagem do Produto não foi encontrada!');
  end;
end;

procedure TFrmManProduto.cxgrdbtblvwAuditoriaColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdbtblvwAuditoria.DataController.DataModeController.GridMode := False;
end;

procedure TFrmManProduto.cxgrdbtblvwCoresFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  MostrarGradeIdentificadao;
end;

procedure TFrmManProduto.cxgrdbtblvwCustosColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdbtblvwCustos.DataController.DataModeController.GridMode := False;
end;

procedure TFrmManProduto.cxgrdbtblvwMovProdutoColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdbtblvwMovProduto.DataController.DataModeController.GridMode := False;
end;

procedure TFrmManProduto.cxgrdbtblvwMovProdutoDataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  cxgrdbtblvwMovProduto.DataController.DataModeController.GridMode := False;
end;

procedure TFrmManProduto.cxgrdbtblvwMovProdutoNFColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdbtblvwMovProdutoNF.DataController.DataModeController.GridMode := False;
end;

procedure TFrmManProduto.cxgrdbtblvwMovProdutoNFDataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  cxgrdbtblvwMovProdutoNF.DataController.DataModeController.GridMode := False;
end;

procedure TFrmManProduto.cxgrdbtblvwUnidadeFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  lblEstoqueUnidade.Caption := 'Estoque em ' + DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_UNIDADE.AsString ;

  // Se fator de conversão for Multiplicar então divide para achar o estoque
  if (DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_FATOR_CONVERSAO.AsString = 'M') then
  begin
    edtEstoqueUnidade.Value   := DMProduto.fdqryTB_PRODUTOESTOQUE_PRODUTO.AsFloat / DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_QUANTIDADE.AsFloat;
    edtDescricaoConversao.Text := '1 ' + DMProduto.fdqryLISTA_PRODUTO_UNIDADEUN_DESCRICAO.AsString + ' possui ' + DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_QUANTIDADE.AsString + ' ' + dbcbbPRD_UN_VENDA.Text;
  end
  else // Se fator de conversão for DIVIDIR então multiplica para achar o estoque
  if (DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_FATOR_CONVERSAO.AsString = 'D') then
  begin
    edtEstoqueUnidade.Value   := DMProduto.fdqryTB_PRODUTOESTOQUE_PRODUTO.AsFloat * DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_QUANTIDADE.AsFloat;
    edtDescricaoConversao.Text := '1 ' + dbcbbPRD_UN_VENDA.Text + ' possui ' + DMProduto.fdqryLISTA_PRODUTO_UNIDADEPRDU_QUANTIDADE.AsString + ' ' + DMProduto.fdqryLISTA_PRODUTO_UNIDADEUN_DESCRICAO.AsString;
  end;
end;

procedure TFrmManProduto.dbcbbPRDT_ICMS_CSOSNExit(Sender: TObject);
begin
  inherited;
  HabilitarCamposTributacao;
end;

procedure TFrmManProduto.dbcbbPRDT_ICMS_CSTChange(Sender: TObject);
begin
  inherited;
  HabilitarCamposTributacao;
  EncontrarCest;
end;

procedure TFrmManProduto.dbcbbPRDT_ICMS_CSTExit(Sender: TObject);
begin
  inherited;
  HabilitarCamposTributacao;
  EncontrarCest;
  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString = '00') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF.AsString := 'T'
  else
  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString = '60') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF.AsString := 'F'
  else
  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString = '40') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF.AsString := 'I';
end;

procedure TFrmManProduto.dbcbbPRD_GRUPOEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  // Alterou grupo limpa o sub grupo
  if (DMProduto.fdqryTB_PRODUTO.State in [dsInsert, dsEdit]) then
    DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.Clear;
end;

procedure TFrmManProduto.dbcbbPRD_GRUPOExit(Sender: TObject);
begin
  inherited;
  // Se foi informado valor no Grupo
  if (DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger > 0) then
  begin
    // Fecha Query Lookup e SubGrupo e chama abrir query lookups para Abrir SubGrupos do Grupo informado
    DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Close;
    UClassProdSubGrupo.AbrirQueryPesquisa(DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger);
    // Habilita SubGrupo e joga foco
    dbcbbPRD_SUBGRUPO.Enabled := True;
    btnPesquisarSubGrupo.Enabled := True;
    dbcbbPRD_SUBGRUPO.SetFocus;
  end
  else  // Se não foi informado Grupo
  begin
    // Desabilita SubGrupo e limpa Valor
    dbcbbPRD_SUBGRUPO.Enabled := False;
    btnPesquisarSubGrupo.Enabled := False;
    dbcbbPRD_MARCA.SetFocus;
  end;
end;

procedure TFrmManProduto.dbcbbPRD_LIGACAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLigacao;
    UClassProduto.AtualizarStatusProduto(Acao);
    AtualizaStatus;
    dbedtPRD_PRECO_VENDA.Enabled := not(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0);
    dbedtPRD_LUCRO.Enabled := not(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbcbbPRD_LIGACAOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if (dbcbbPRD_LIGACAO.Text = EmptyStr) then
      Exit;
    if (MessageDlg('Produto terá seu preço alterado. Confirma LIGAÇÃO do Produto?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      CarregarDadosLigacao;
      UClassProduto.AtualizarStatusProduto(Acao);
      AtualizaStatus;
    end
    else
    begin
      dbcbbPRD_LIGACAO.Text := EmptyStr;
      DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.Clear;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbcbbPRD_STATUSExit(Sender: TObject);
begin
  inherited;
  UClassProduto.AtualizarStatusProduto(Acao);
  AtualizaStatus;
end;

procedure TFrmManProduto.dbcbbPRD_TIPO_PRODUTOExit(Sender: TObject);
begin
  inherited;
  // Definir Tipo Produto Tributos
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'S') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '09'
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'M') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '01'
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'U') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '07'
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'P') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '04';


  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
  begin
    if (MessageDlg('Confirma produto como Balança?', mtConfirmation, mbYesNo, 0) = mrNo) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'N';
      Exit;
    end;
    dbcbbPRD_TIPO_PRODUTO.Enabled := False;
    UClassProduto.IncluirProdutoNutricional(ParametroAbertura);
    tsBalanca.TabVisible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B');
  end
  else
  // se for Veiculo habilita aba e inclui registro Query Produto Veiculos
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V') then
  begin
    if (MessageDlg('Confirma produto como Veículo?', mtConfirmation, mbYesNo, 0) = mrNo) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'N';
      Exit;
    end;
    dbcbbPRD_TIPO_PRODUTO.Enabled := False;
    pgcManutencao.ActivePage := tsVeiculo;
    UClassProduto.IncluirProdutoVeiculo(ParametroAbertura);
  end;
  tsRestaurante.TabVisible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'R');
  tsVeiculo.TabVisible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V');
  // Colunas de Cor e Descrição da cor no Grid de Movimentação s´fica visicvel se produto for do tipo V
  cxgrdbtblvwMovProduto.Columns[5].Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V');
  cxgrdbtblvwMovProduto.Columns[6].Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V');
  cxgrdbtblvwMovProduto.Columns[7].Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V');
  cxgrdbtblvwMovProdutoNF.Columns[5].Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V');
  cxgrdbtblvwMovProdutoNF.Columns[6].Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V');
  cxgrdbtblvwMovProdutoNF.Columns[7].Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V');

  tsGrade.TabVisible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G');
end;

procedure TFrmManProduto.dbedtPRDT_CESTButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCEST.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CEST';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString     := DMCEST.fdqryPESQUISA_CESTCEST_CODIGO.AsString;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString := DMCEST.fdqryPESQUISA_CESTCEST_NCM.AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCEST.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRDT_CESTExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCEST;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_TRIBUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRDT_GRUPO_TRIBButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCMGrupo.RetornarQueryPesquisa(), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Tributação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.AsInteger := DMNCMGrupo.fdqryPESQUISA_NCM_GRUPONCMG_ID.AsInteger;
        CarregarDadosNCMGrupo;
        dbedtPRDT_GRUPO_TRIB.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCMGrupo.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRDT_GRUPO_TRIBExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCMGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRDT_ICMS_ALIQExit(Sender: TObject);
begin
  inherited;
  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsString = EmptyStr) then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsCurrency := 0;
end;

procedure TFrmManProduto.dbedtPRD_CODIGO_CARDAPIOExit(Sender: TObject);
begin
  inherited;
  if (vCardapioEntrada <> dbedtPRD_CODIGO_CARDAPIO.Text) then
  begin
    if (UClassProduto.VerificaCodigoCardapio(StrToIntDef(dbedtPRD_CODIGO_CARDAPIO.Text, 0)) > 0) then
    begin
      MessageDlg('Código do cardápio já existe.', mtWarning, [mbOK], 0);
      DMProduto.fdqryTB_PRODUTOPRD_CODIGO_CARDAPIO.Clear;
      dbedtPRD_CODIGO_CARDAPIO.SetFocus;
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRD_DESCRICAOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManProduto.dbedtPRD_LOCAL_PREPAROButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassLocalPreparo.RetornaQueryPesquisa(), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Local Preparo';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_LOCAL_PREPARO.AsInteger := DMLocalPrepraro.fdqryPESQUISA_LOCAL_PREPAROLOC_ID.AsInteger;
        CarregarDadoslocalPreparo;
        dbedtPRD_LOCAL_PREPARO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassLocalPreparo.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRD_LOCAL_PREPAROExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadoslocalPreparo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRD_LUCROExit(Sender: TObject);
begin
  inherited;
  UClassProduto.CalcularPrecoVenda;
  PintarMarkup;
end;

procedure TFrmManProduto.dbedtPRD_NCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRD_NCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRD_NCMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((dbedtPRD_NCM.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtPRD_NCMButtonClick(Sender);
end;

procedure TFrmManProduto.dbedtPRD_PRECO_CUSTOExit(Sender: TObject);
begin
  inherited;
  if (Acao = 'A') then
  begin
    DMProduto.fdqryTB_PRODUTO.Refresh;
    DMProduto.fdqryTB_PRODUTO.Edit;
  end;
  UClassProduto.CalcularLucro;
  PintarMarkup;
end;

procedure TFrmManProduto.dbedtPRD_PRECO_VENDAExit(Sender: TObject);
begin
  inherited;
  UClassProduto.CalcularLucro;
  PintarMarkup;
end;

procedure TFrmManProduto.dbedtPRD_VALOR_PROMExit(Sender: TObject);
begin
  inherited;
  UClassProduto.AtualizarStatusProduto(Acao);
  AtualizaStatus;
end;

procedure TFrmManProduto.edtCodigoBarrasKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
//  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
//    key := #0;
end;

procedure TFrmManProduto.EncontrarCest;
var
  vCest: TCEST;
begin
  if (DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString = EmptyStr) and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString <> EmptyStr) then
    Exit;
  vCest := UClassCEST.EncontrarCestNcm(DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString);

  if (vCest.CestCodigo <> EmptyStr) then
  begin
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := vCest.CestCodigo;
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString := vCest.CestNcm;
  end;
end;

procedure TFrmManProduto.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML(pnlTitulo.Caption + '.html', cxgrdComposicao, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManProduto.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel(pnlTitulo.Caption + '.xls', cxgrdComposicao, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManProduto.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText(pnlTitulo.Caption + '.txt', cxgrdComposicao, False);
  ShellExecute(Handle, 'open', pchar(pnlTitulo.Caption + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManProduto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManProduto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) and (pgcImagemCobBarrasPromocao.ActivePage = tsPromocao) then
  begin
    if (Key = VK_F2) and (btnIncluirPromocao.Enabled) then
      btnIncluirPromocao.Click
    else
    if (Key = VK_F10) and (btnExcluirPromocao.Enabled) then
      btnExcluirPromocao.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsVeiculo) then
  begin
    if (Key = VK_F4) and (btnVisualizarChassi.Enabled) then
      btnVisualizarChassi.Click
    else
    if (Key = VK_F2) and (btnIncluirChassi.Enabled) then
      btnIncluirChassi.Click
    else
    if (Key = VK_F3) and (btnAlterarChassi.Enabled) then
      btnAlterarChassi.Click
    else
    if (Key = VK_F10) and (btnExcluirChassi.Enabled) then
      btnExcluirChassi.Click
    else
    if (Key = VK_F5) and (btnBaixarChassi.Enabled) then
      btnBaixarChassi.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsConversaoUnidades) then
  begin
    if (Key = VK_F4) and (btnVisualizarUnidade.Enabled) then
      btnVisualizarUnidade.Click
    else
    if (Key = VK_F2) and (btnIncluirUnidade.Enabled) then
      btnIncluirUnidade.Click
    else
    if (Key = VK_F3) and (btnAlterarUnidade.Enabled) then
      btnAlterarUnidade.Click
    else
    if (Key = VK_F10) and (btnExcluirUnidade.Enabled) then
      btnExcluirUnidade.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsComposicao) then
  begin
    if (Key = VK_F4) and (btnVisualizarComposicao.Enabled) then
      btnVisualizarComposicao.Click
    else
    if (Key = VK_F2) and (btnIncluirComposicao.Enabled) then
      btnIncluirComposicao.Click
    else
    if (Key = VK_F3) and (btnAlterarComposicao.Enabled) then
      btnAlterarComposicao.Click
    else
    if (Key = VK_F10) and (btnExcluirComposicao.Enabled) then
      btnExcluirComposicao.Click;
    if (Key = VK_F6) then
      btnOpcoes.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsRestaurante) then
  begin
    if (Key = VK_F4) and (btnVisualizarComplemento.Enabled) then
      btnVisualizarComplemento.Click
    else
    if (Key = VK_F2) and (btnIncluirComplemento.Enabled) then
      btnIncluirComplemento.Click
    else
    if (Key = VK_F3) and (btnAlterarComplemento.Enabled) then
      btnAlterarComplemento.Click
    else
    if (Key = VK_F5) and (btnIncluirModoPrep.Enabled) then
      btnIncluirModoPrep.Click
    else
    if (Key = VK_F6) and (btnAlterarModoPrep.Enabled) then
      btnAlterarModoPrep.Click
    else
    if (Key = VK_F8) and (btnExcluirModoPrep.Enabled) then
      btnExcluirModoPrep.Click
    else
    if (Key = VK_F9) and (btnVisualizarModoPrep.Enabled) then
      btnVisualizarModoPrep.Click
    else
    if (Key = VK_F10) and (btnExcluirComplemento.Enabled) then
      btnExcluirComplemento.Click
    else
    if (Key = VK_F6) and (btnExportar.Enabled) then
      btnExportar.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsValorServico) then
  begin
    if (Key = VK_F4) and (btnVisualizarTabelaServ.Enabled) then
      btnVisualizarTabelaServ.Click
    else
    if (Key = VK_F2) and (btnIncluirTabelaServ.Enabled) then
      btnIncluirTabelaServ.Click
    else
    if (Key = VK_F3) and (btnAlterarTabelaServ.Enabled) then
      btnAlterarTabelaServ.Click
    else
    if (Key = VK_F10) and (btnExcluirTabelaServ.Enabled) then
      btnExcluirTabelaServ.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsGrade) then
  begin
    if (Key = VK_F4) and (btnVisualizarGrade.Enabled) then
      btnVisualizarGrade.Click
    else
    if (Key = VK_F2) and (btnIncluirGrade.Enabled) then
      btnIncluirGrade.Click
    else
    if (Key = VK_F3) and (btnAlterarGrade.Enabled) then
      btnAlterarGrade.Click
    else
    if (Key = VK_F5) and (btnAlterarGrade.Enabled) then
      btnIncluirGradeIdent.Click
    else
    if (Key = VK_F6) and (btnAlterarGradeIdent.Enabled) then
      btnAlterarGradeIdent.Click
    else
    if (Key = VK_F7) and (btnExcluirGrade.Enabled) then
      btnExcluirGradeIdent.Click
    else
    if (Key = VK_F10) and (btnExcluirGrade.Enabled) then
      btnExcluirGrade.Click;
  end;
  if (Key = VK_F7) and (btnGondola.Visible) then
    btnGondola.Click;
end;

procedure TFrmManProduto.FormShow(Sender: TObject);
var
  vCodigoProduto: integer;
  vTexto: String;
  vProduto: Tproduto;
begin
  vAction := 'act_Cad_Produto';

  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\CadProdComposicao.ini') then
    cxgrdbtblvwComposicao.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\CadProdComposicao.ini');

  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PRODUTO', 'prd_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;

  if (TGlobal.GetInstance.EmpcInformarCodProduto = 'S') and (Acao = 'I') then
  begin
    vTexto := EmptyStr;
    if (inputQuery('Código Produto', 'Informe o Código', vTexto)) then
      vCodigoProduto := StrToIntDef(vTexto, 0)
    else
    begin
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;

    if not(vCodigoProduto > 0) then
    begin
      MessageDlg('Código não é valido.', mtWarning, [mbOk], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    vProduto := UClassProduto.RetornarDadosProduto(vCodigoProduto);
    try
      if (vProduto.PrdID > 0) then
      begin
        MessageDlg('Já existem produto com código informado.', mtWarning, [mbOk], 0);
        podeFechar := True;
        PostMessage(Self.Handle, WM_CLOSE, 0, 0);
        Exit;
      end;
    finally
      FreeAndNil(vProduto);
    end;
    ParametroAbertura.pInteger01 := vCodigoProduto;
  end;

  try
    UClassProduto.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.HabilitarCamposTributacao;
begin
dbcbbPRDT_ICMS_ORIGEM.Enabled := True;
  dbcbbPRDT_ICMS_CST.Enabled    := True;
  dbcbbPRDT_ICMS_CSOSN.Enabled  := True;

  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.AsInteger > 0) then
  begin
    dbcbbPRDT_ICMS_ORIGEM.Enabled := False;
    dbcbbPRDT_ICMS_CST.Enabled    := False;
    dbcbbPRDT_ICMS_CSOSN.Enabled  := False;

    dbedtPRDT_ICMS_ALIQ.Enabled      := False;
    dbedtPRDT_FCP_ALIQ.Enabled       := False;
    dbedtPRDT_ICMS_RED_BC.Enabled    := False;
    dbedtPRDT_ICMS_ST_ALIQ.Enabled   := False;
    dbedtPRDT_ICMS_MVA.Enabled       := False;
    dbedtPRDT_ICMS_ST_RED_BC.Enabled := False;
    dbedtPRDT_FCP_ST_ALIQ.Enabled    := False;

    dbedtPRDT_ICMS_ST_ALIQ2.Enabled   := False;
    dbedtPRDT_ICMS_MVA2.Enabled       := False;
    dbedtPRDT_FCP_ST_ALIQ2.Enabled   := False;
  end
  else
  if (TGlobal.GetInstance.EmpCrt = 1) then
  begin
    if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = EmptyStr) then
    begin
      dbedtPRDT_ICMS_ST_ALIQ2.Enabled   := False;
      dbedtPRDT_ICMS_MVA2.Enabled       := False;
      dbedtPRDT_FCP_ST_ALIQ2.Enabled   := False;
    end
    else
    begin
      dbedtPRDT_ICMS_ST_ALIQ2.Enabled   :=  (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsInteger in [201, 202, 203]) or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '900');
      dbedtPRDT_ICMS_MVA2.Enabled       :=  (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsInteger in [201, 202, 203]) or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '900');
      dbedtPRDT_FCP_ST_ALIQ2.Enabled   := dbedtPRDT_ICMS_ST_ALIQ2.Enabled;
    end;
  end
  else
  begin
    if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString = EmptyStr) then
    begin
      dbedtPRDT_ICMS_ALIQ.Enabled      := False;
      dbedtPRDT_FCP_ALIQ.Enabled       := False;
      dbedtPRDT_ICMS_RED_BC.Enabled    := False;
      dbedtPRDT_ICMS_ST_ALIQ.Enabled   := False;
      dbedtPRDT_ICMS_MVA.Enabled       := False;
      dbedtPRDT_ICMS_ST_RED_BC.Enabled := False;
      dbedtPRDT_FCP_ST_ALIQ.Enabled    := False;
    end
    else
    begin
      dbedtPRDT_ICMS_ALIQ.Enabled      :=  DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [00, 10, 20, 70, 90];
      dbedtPRDT_FCP_ALIQ.Enabled       :=  dbedtPRDT_ICMS_ALIQ.Enabled;
      dbedtPRDT_ICMS_RED_BC.Enabled    :=  DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [20, 70];
      dbedtPRDT_ICMS_ST_ALIQ.Enabled   :=  DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [10, 70];
      dbedtPRDT_FCP_ST_ALIQ.Enabled    :=  dbedtPRDT_ICMS_ST_ALIQ.Enabled;
      dbedtPRDT_ICMS_MVA.Enabled       :=  DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [10, 70];
      dbedtPRDT_ICMS_ST_RED_BC.Enabled :=  DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [70];
    end;
  end;
end;

procedure TFrmManProduto.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PrinterPage.PageHeader.CenterTitle.Clear;
  dxComponentPrinterLink1.PrinterPage.PageHeader.Font.Name := 'Times New Roman' ;
  dxComponentPrinterLink1.PrinterPage.PageHeader.Font.Size := 20;
  dxComponentPrinterLink1.PrinterPage.PageHeader.CenterTitle.Add(pnlTitulo.Caption);

  dxComponentPrinterLink1.PDFExportOptions.Title := pnlTitulo.Caption;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := pnlTitulo.Caption;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManProduto.MostrarGradeIdentificadao;
var
  ParametroAberturaGrade: TParametro;
begin
  ParametroAberturaGrade.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
  ParametroAberturaGrade.pInteger02 := DMProduto.fdqryLISTA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
  ParametroAberturaGrade.pInteger03 := DMProduto.fdqryLISTA_PROD_QTDE_GRADEPRDGI_SEQUENCIA.AsInteger;
  UClassProduto.AbrirQueryListaGradeIdentificacao(ParametroAberturaGrade);
end;

procedure TFrmManProduto.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PRODUTO', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, DMProduto.fdtrnsProduto);
  end
  else
  if (pgcManutencao.ActivePage = tsComposicao) then
  begin
    // Abrir Query Composição
    if not(DMProduto.fdqryLISTA_PRODUTO_COMPOSICAO.Active) then
      UClassproduto.AbrirQueryListaComposicao(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Grade
    if not(DMProduto.fdqryLISTA_PRODUTO_GRADE.Active) then
      UClassproduto.AbrirQueryListaGrade(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsMovimentacao) then
  begin
    // Abrir Query Movimentação Produtos
    if not(DMProduto.fdqryLISTA_PRODUTO_MOV.Active) then
      UclassProduto.AbrirQueryMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsMovimentacaoNF) then
  begin
    // Abrir Query Movimentação Produtos NF
    if not(DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Active) then
      UclassProduto.AbrirQueryMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsCustos) then
  begin
    // Abrir Query Custos
    if not(DMProduto.fdqryLISTA_PRODUTO_CUSTO.Active) then
      UClassproduto.AbrirQueryListaCusto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsValorServico) then
  begin
    // Abrir Query Custos
    if not(DMProduto.fdqryLISTA_PROD_TABELA_SERV.Active) then
      UClassproduto.AbrirQueryListaTabelaServ(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsGrade) then
    MostrarGradeIdentificadao;
end;

procedure TFrmManProduto.PintarMarkup;
begin
  if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if (DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsCurrency > TGlobal.GetInstance.EmpcMarkupMin) and
       (DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsCurrency <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      dbedtPRD_LUCRO.Font.Style:= [fsBold];
      dbedtPRD_LUCRO.Color := $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsCurrency) then
    begin
      dbedtPRD_LUCRO.Font.Style:= [fsBold];
      dbedtPRD_LUCRO.Color := $009F9FFF;
    end
    else
    begin
      dbedtPRD_LUCRO.Font.Style:= [fsBold];
      dbedtPRD_LUCRO.Color := $00C1FF84;
    end;
  end;
end;

procedure TFrmManProduto.RestaurarGradeDefault1Click(Sender: TObject);
var
  vHint: THintWindow;
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\CadProdComposicao.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManProduto.SalvarGrade1Click(Sender: TObject);
var
  vHint: THintWindow;
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdbtblvwComposicao.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\CadProdComposicao.ini', True, [gsoUseSummary]);
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManProduto.btnAlterarGrupoTribClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.AsInteger > 0))then
    Exit;
  vAberturaGrupo.pInteger01 := DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_GRUPO_TRIB.AsInteger;
  try
    FrmManNCMGrupo := TFrmManNCMGrupo.Create(Self, 'A', vAberturaGrupo);
    FrmManNCMGrupo.ShowModal;
  finally
    FrmManNCMGrupo.Release;
    dbedtPRDT_GRUPO_TRIB.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarGradeIdentClick(Sender: TObject);
begin
  inherited;
  vAcaoGradeIdent := 'A';
  AbrirFormularioGradeIdentificacao;
end;

procedure TFrmManProduto.btnIncluirGrupoNCMClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    FrmManNCMGrupo := TFrmManNCMGrupo.Create(Self, 'I', vAberturaTransportador);
    FrmManNCMGrupo.ShowModal;
  finally
    FrmManNCMGrupo.Release;
    dbedtPRDT_GRUPO_TRIB.SetFocus;
  end;
end;

function TFrmManProduto.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString <> 'I') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPRD_DESCRICAO.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPRD_DESCRICAO.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NCM', dbedtPRD_NCM.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosFiscais;
      dbedtPRD_NCM.SetFocus;
      Result := False;
      Exit;
    end;
    // Se empresa for SIMPLES NACIONAL informa CSOSN
    if  (TGlobal.GetInstance.EmpCrt = 1) then
    begin
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CSOSN', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosFiscais;
        pgcICMS.ActivePage := tsSimplesNacional;
        dbcbbPRDT_ICMS_CSOSN.SetFocus;
        Result := False;
        Exit;
      end;

      if ((DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '201')
           or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '202')
           or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '203')
           or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '500'))
          and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString = EmptyStr) then
      begin
        mensagem := 'Campo CEST Obrigatório para produto com CSOSN: ' + DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString;
        pgcManutencao.ActivePage := tsDadosFiscais;
        pgcICMS.ActivePage := tsRegimeNormal;
        if (dbedtPRDT_CEST.Enabled) then
          dbedtPRDT_CEST.SetFocus;
        Result := False;
        Exit;
      end;
    end
    else // Se empresa não for SIMPLES NACIONAL informa CST
    begin
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosFiscais;
        pgcICMS.ActivePage := tsRegimeNormal;
        if (dbcbbPRDT_ICMS_CST.Enabled) then
          dbcbbPRDT_ICMS_CST.SetFocus;
        Result := False;
        Exit;
      end;

      if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [10, 30, 60, 70])
          and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString = EmptyStr) then
      begin
        mensagem := 'Campo CEST Obrigatório para produto com CST: ' + DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString;
        pgcManutencao.ActivePage := tsDadosFiscais;
        pgcICMS.ActivePage := tsRegimeNormal;
        if (dbedtPRDT_CEST.Enabled) then
          dbedtPRDT_CEST.SetFocus;
        Result := False;
        Exit;
      end;
    end;

  //  if not(DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency > 0) then
  //  begin
  //    mensagem := 'PREÇO DE VENDA do produto deve ser maior que Zero';
  //    pgcManutencao.ActivePage := tsDadosPrincipais;
  //    dbedtPRD_PRECO_VENDA.SetFocus;
  //    Result := False;
  //    Exit;
  //  end;
  //  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'L') and not(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0) then
  //  begin
  //    mensagem := 'Produto com status LIGAÇÃO, altere o status ou informe a ligação';
  //    pgcManutencao.ActivePage := tsDadosPrincipais;
  //    dbcbbPRD_STATUS.SetFocus;
  //    Result := False;
  //    Exit;
  //  end;
  //  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString <> 'L') and (DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0) then
  //  begin
  //    mensagem := 'Produto com ligação deve estar com status LIGAÇÃO, apague a ligação ou altere o Status';
  //    pgcManutencao.ActivePage := tsDadosPrincipais;
  //    dbcbbPRD_STATUS.SetFocus;
  //    Result := False;
  //    Exit;
  //  end;
    // Dados Fiscais
    if (TGlobal.GetInstance.EmpcValidarDadosFiscais <> 'N') then
    begin
      // Se empresa for SIMPLES NACIONAL informa CSOSN
      if  (TGlobal.GetInstance.EmpCrt = 1) then
      begin
        if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CSOSN', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString)) then
        begin
          pgcManutencao.ActivePage := tsDadosFiscais;
          pgcICMS.ActivePage := tsSimplesNacional;
          dbcbbPRDT_ICMS_CSOSN.SetFocus;
          Result := False;
          Exit;
        end;

        if ((DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '201')
             or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '202')
             or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '203')
             or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '500'))
            and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString = EmptyStr) then
        begin
          mensagem := 'Campo CEST Obrigatório para produto com CSOSN: ' + DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString;
          pgcManutencao.ActivePage := tsDadosFiscais;
          pgcICMS.ActivePage := tsRegimeNormal;
          if (dbedtPRDT_CEST.Enabled) then
            dbedtPRDT_CEST.SetFocus;
          Result := False;
          Exit;
        end;

        if ((DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '201')
             or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '202')
             or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '203'))
             and (not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsCurrency > 0)) then
        begin
          mensagem := ' O campo obrigatório ALÍQUOTA ST está em branco! - VERIFIQUE';
          pgcManutencao.ActivePage := tsDadosFiscais;
          pgcICMS.ActivePage := tsSimplesNacional;
          dbedtPRDT_ICMS_ST_ALIQ2.SetFocus;
          Result := False;
          Exit;
        end;
      end
      else // Se empresa não for SIMPLES NACIONAL informa CST
      begin
        if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString)) then
        begin
          pgcManutencao.ActivePage := tsDadosFiscais;
          pgcICMS.ActivePage := tsRegimeNormal;
          if (dbcbbPRDT_ICMS_CST.Enabled) then
            dbcbbPRDT_ICMS_CST.SetFocus;
          Result := False;
          Exit;
        end;

        if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [10, 30, 60, 70])
            and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString = EmptyStr) then
        begin
          mensagem := 'Campo CEST Obrigatório para produto com CST: ' + DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString;
          pgcManutencao.ActivePage := tsDadosFiscais;
          pgcICMS.ActivePage := tsRegimeNormal;
          if (dbedtPRDT_CEST.Enabled) then
            dbedtPRDT_CEST.SetFocus;
          Result := False;
          Exit;
        end;

         if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [00, 10, 20, 70, 90])
            and (not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsCurrency > 0)) then
        begin
          mensagem := ' O campo obrigatório ALÍQUOTA ICMS. está em branco! - VERIFIQUE';
          pgcManutencao.ActivePage := tsDadosFiscais;
          pgcICMS.ActivePage := tsRegimeNormal;
          dbedtPRDT_ICMS_ALIQ.SetFocus;
          Result := False;
          Exit;
        end;
        if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [20, 70])
            and (not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsCurrency > 0)) then
        begin
          mensagem := ' O campo obrigatório Redução BC. está em branco! - VERIFIQUE';
          pgcManutencao.ActivePage := tsDadosFiscais;
          pgcICMS.ActivePage := tsRegimeNormal;
          dbedtPRDT_ICMS_RED_BC.SetFocus;
          Result := False;
          Exit;
        end;
        if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [10, 70])
            and (not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsCurrency > 0)) then
        begin
          mensagem := ' O campo obrigatório ALÍQUOTA ST está em branco! - VERIFIQUE';
          pgcManutencao.ActivePage := tsDadosFiscais;
          pgcICMS.ActivePage := tsRegimeNormal;
          dbedtPRDT_ICMS_ST_ALIQ.SetFocus;
          Result := False;
          Exit;
        end;
      end;
    end;


    // Validar Dados Veiculo
    if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V') then
    begin
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO VEÍCULO', DMProduto.fdqryTB_PRODUTO_VEICPRDV_TIPO_VEICULO.AsString)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbcbbPRDV_TIPO_VEICULO.SetFocus;
        Result := False;
        Exit;
      end;
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESPÉCIE VEÍCULO', DMProduto.fdqryTB_PRODUTO_VEICPRDV_ESPECIE_VEICULO.AsString)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbcbbPRDV_ESPECIE_VEICULO.SetFocus;
        Result := False;
        Exit;
      end;
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MARCA / MODELO', dbedtPRDV_MARCA_MODELO.Text)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbedtPRDV_MARCA_MODELO.SetFocus;
        Result := False;
        Exit;
      end;
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO COMBUSTÍVEL', DMProduto.fdqryTB_PRODUTO_VEICPRDV_TIPO_COMBUSTIVEL.AsString)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbcbbPRDV_TIPO_COMBUSTIVEL.SetFocus;
        Result := False;
        Exit;
      end;
       if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'POTÊNCIA', dbedtPRDV_POTENCIA.Text)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbedtPRDV_POTENCIA.SetFocus;
        Result := False;
        Exit;
      end;
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CILANDRADAS', dbedtPRDV_CILINDRADAS.Text)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbedtPRDV_CILINDRADAS.SetFocus;
        Result := False;
        Exit;
      end;
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LOTAÇÃO', dbedtPRDV_LOTACAO.Text)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbedtPRDV_LOTACAO.SetFocus;
        Result := False;
        Exit;
      end;
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAPACIDADE TRAÇÃO', dbedtPRDV_CMT.Text)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbedtPRDV_CMT.SetFocus;
        Result := False;
        Exit;
      end;
      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DISTÂNCIA ENTRE EIXOS', dbedtPRDV_DIST_ENTRE_EIXOS.Text)) then
      begin
        pgcManutencao.ActivePage := tsVeiculo;
        dbedtPRDV_DIST_ENTRE_EIXOS.SetFocus;
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;
end.
