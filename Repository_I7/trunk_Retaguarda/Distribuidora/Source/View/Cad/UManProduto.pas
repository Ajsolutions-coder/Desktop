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
  cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxCheckBox, cxImageComboBox,
  Vcl.ImgList, dxGDIPlusClasses, JvToolEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxGridTableView, cxGridCustomView, cxMemo,
  JvExStdCtrls, JvCombobox, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, System.StrUtils, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, DateUtils, cxGroupBox, cxRadioGroup, UManProdutoChassi, cxGridExportLink,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, Vcl.Menus, cxButtons, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Winapi.ShellAPI, UManProdutoSelecionar, UManProdModoPreparo, cxCalc,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList;

type
  TFrmManProduto = class(TFrmManPadrao)
    tsMovimentacao: TTabSheet;
    pnlMovimentacoes: TPanel;
    pnlCabecalho: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwMovProduto: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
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
    lblEstoque: TLabel;
    dbedtESTOQUE_PRODUTO: TJvDBCalcEdit;
    cxgrdbtblvwMovProdutoESTOQUE_ATUAL: TcxGridDBColumn;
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
    pnlICMSRegimeNormal: TPanel;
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
    tsGrade: TTabSheet;
    pnlGrade: TPanel;
    cxgrdGrade: TcxGrid;
    cxgrdbtblvwCores: TcxGridDBTableView;
    cxgrdbclmnCoresPRDG_GRADE: TcxGridDBColumn;
    cxgrdbclmnCoresGRA_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCoresPRDG_REFERENCIA: TcxGridDBColumn;
    cxgrdbclmnCoresESTOQUE_GRADE: TcxGridDBColumn;
    cxgrdlvl3: TcxGridLevel;
    pnl9: TPanel;
    btnIncluirGrade: TBitBtn;
    btnAlterarGrade: TBitBtn;
    btnExcluirGrade: TBitBtn;
    btnVisualizarGrade: TBitBtn;
    pnl8: TPanel;
    lbl47: TLabel;
    lbl48: TLabel;
    lbl49: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    dbedt2: TcxDBTextEdit;
    dbedt3: TJvDBCalcEdit;
    tsMovimentacaoNF: TTabSheet;
    pnl4: TPanel;
    pnl5: TPanel;
    lbl17: TLabel;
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
    pnl7: TPanel;
    pnlCodigoBarras: TPanel;
    cxgrdCodigoBarras: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw2PRDC_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRINCIPAL: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    tsImagem: TTabSheet;
    pnlImagem: TPanel;
    pnlFoto: TPanel;
    imgProduto: TImage;
    btnLimparImagem: TBitBtn;
    btnCarregarImagem: TBitBtn;
    pnlTopoEsquerda: TPanel;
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
    cxgrdbclmncxgrdbtblvw3FOR_RSOCIAL_NOME: TcxGridDBColumn;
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
    tsPromocao: TTabSheet;
    Panel2: TPanel;
    grpPromocaoQtde: TGroupBox;
    Panel3: TPanel;
    grpPromocaoData: TGroupBox;
    cxgrdPromocao: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    Panel4: TPanel;
    btnIncluirPromocao: TBitBtn;
    btnExcluirPromocao: TBitBtn;
    cxGridDBTableView1PRDM_QTDE_INI: TcxGridDBColumn;
    cxGridDBTableView1PRDM_QTDE_FIM: TcxGridDBColumn;
    cxGridDBTableView1PRDM_VALOR_PROM: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    pnlClient: TPanel;
    grpObservacao: TGroupBox;
    dbmmoPRD_OBSERVACAO: TcxDBMemo;
    lbl11: TLabel;
    dbcbbPRDT_ICMS_CST: TJvDBComboBox;
    lblReferencia: TLabel;
    cxgrdbtblvwCustosPRDC_PRECO_CUSTO_LIQ: TcxGridDBColumn;
    cxgrdbtblvw2PRDC_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwUnidadePRDU_COD_BARRAS: TcxGridDBColumn;
    gridItensDBTableView1PRDM_CUSTO_DIA: TcxGridDBColumn;
    gridItensDBTableView1PRDM_CUSTO_DIA_TOTAL: TcxGridDBColumn;
    Label54: TLabel;
    dbedtCUSTO_MEDIO: TJvDBCalcEdit;
    Label55: TLabel;
    dbedtFC_VALOR_ESTOQUE: TJvDBCalcEdit;
    Panel20: TPanel;
    lbl9: TLabel;
    dbcbbPRDT_ICMS_CSOSN: TJvDBComboBox;
    gridItensDBTableView1PMNF_CUSTO_DIA_TOTAL: TcxGridDBColumn;
    gridItensDBTableView1PMNF_CUSTO_DIA: TcxGridDBColumn;
    Label56: TLabel;
    Label57: TLabel;
    dbedtCUSTO_MEDIO_NF: TJvDBCalcEdit;
    dbedtFC_VALOR_ESTOQUE_NF: TJvDBCalcEdit;
    grpPerido: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrarMovDep: TBitBtn;
    GroupBox4: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    edtDtInicioLoja: TJvDateEdit;
    edtDtFinalLoja: TJvDateEdit;
    btnFiltrarMovLoja: TBitBtn;
    cxgrdbtblvwMovProdutoPRDM_GRADE: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoESTOQUE_GRADE_ATUAL: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoGRA_DESCRICAO: TcxGridDBColumn;
    tsFCI: TTabSheet;
    Panel1: TPanel;
    Label31: TLabel;
    dbedtPRDT_CONTEUDO_IMPORTACAO: TJvDBCalcEdit;
    Label22: TLabel;
    dbedtPRDT_CODIGO_FCI: TcxDBTextEdit;
    GroupBox5: TGroupBox;
    Label24: TLabel;
    Label32: TLabel;
    dbedtPRDT_ULTIMO_FCI: TcxDBTextEdit;
    dbedtPRDT_DT_FCI: TcxDBTextEdit;
    grpDadosCompra: TGroupBox;
    lbl21: TLabel;
    dbedtPRD_CAIXA_MASTER: TJvDBCalcEdit;
    Panel5: TPanel;
    GroupBox3: TGroupBox;
    Label58: TLabel;
    Label60: TLabel;
    Label47: TLabel;
    dbedtPRDT_ICMS_ST_ALIQ2: TJvDBCalcEdit;
    dbedtPRDT_ICMS_MVA2: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_ALIQ2: TJvDBCalcEdit;
    GroupBox2: TGroupBox;
    lbl10: TLabel;
    dbedtPRDT_ICMS_ALIQ_CRED: TJvDBCalcEdit;
    Panel7: TPanel;
    grpICMS: TGroupBox;
    lbl12: TLabel;
    Label28: TLabel;
    Label52: TLabel;
    dbedtPRDT_ICMS_ALIQ: TJvDBCalcEdit;
    dbedtPRDT_ICMS_RED_BC: TJvDBCalcEdit;
    dbedtPRDT_FCP_ALIQ: TJvDBCalcEdit;
    grpICMSST: TGroupBox;
    Label33: TLabel;
    Label34: TLabel;
    lbl18: TLabel;
    Label53: TLabel;
    dbedtPRDT_ICMS_ST_ALIQ: TJvDBCalcEdit;
    dbedtPRDT_ICMS_ST_RED_BC: TJvDBCalcEdit;
    dbedtPRDT_ICMS_MVA: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_ALIQ: TJvDBCalcEdit;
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
    dbcbbPRDT_TRIBUTACAO_ECF: TJvDBComboBox;
    Label23: TLabel;
    Label77: TLabel;
    dbedtPRDT_COD_BENEF: TcxDBTextEdit;
    Label76: TLabel;
    dbcbbPRDT_MOT_DESON: TJvDBComboBox;
    Label78: TLabel;
    dbedtPRDT_DIF_ALIQ: TJvDBCalcEdit;
    pmOpcoes: TPopupMenu;
    ImprimirDados: TMenuItem;
    Exportar1: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    ilOpcoes: TcxImageList;
    btnOpcoes: TcxButton;
    pnlTitulo: TPanel;
    cxgrdComposicao: TcxGrid;
    cxgrdbtblvwComposicao: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw5PRDC_DT_INICIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRDC_MATERIA_PRIMA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRDC_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw5PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwComposicaoVALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwComposicaoPRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwComposicaoVALOR_TOTAL_CUSTO: TcxGridDBColumn;
    gridItensDBTableViewcxgrdbtblvw5PRDC_PORCENTAGEM: TcxGridDBColumn;
    cxgrdlvl6: TcxGridLevel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    gridItensDBTableView1PMNF_CUSTO_UN: TcxGridDBColumn;
    gridItensDBTableView1MovProdutoNFColumn2: TcxGridDBColumn;
    gridItensDBTableView1PRDM_CUSTO_UN: TcxGridDBColumn;
    gridItensDBTableView1PRDM_CUSTO: TcxGridDBColumn;
    tsCombustivel: TTabSheet;
    Panel19: TPanel;
    Label67: TLabel;
    Label68: TLabel;
    Label69: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    Label79: TLabel;
    dbedtPRD_CODIGO_ANP: TJvDBCalcEdit;
    dbedtPRD_PERCENTUAL_GLP: TJvDBCalcEdit;
    dbedtPRD_PERCENTUAL_GAS_IMPORTADO: TJvDBCalcEdit;
    dbedtPRD_KG_UNID_GLP: TJvDBCalcEdit;
    dbedtPRD_PERCENTUAL_GAS_NACIONAL: TJvDBCalcEdit;
    dbedtPRD_PRECO_KG_ICMS: TJvDBCalcEdit;
    gridItensDBTableView1PRD_ESTOQUE: TcxGridDBColumn;
    gridItensDBTableView1PRD_ESTOQUE_NF: TcxGridDBColumn;
    Label80: TLabel;
    dbedtPRD_DESC_PROD_ANP: TcxDBTextEdit;
    cxgrdbclmnPRDC_ORDEM: TcxGridDBColumn;
    grpDadosVenda: TGroupBox;
    lbl44: TLabel;
    lbl32: TLabel;
    lbl54: TLabel;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    dbedtPRD_COMISSAO_RECBTO: TJvDBCalcEdit;
    tsIRRF: TTabSheet;
    Panel24: TPanel;
    Label107: TLabel;
    dbedtPRDT_IRRF_ALIQ: TJvDBCalcEdit;
    btnGondola: TcxButton;
    btnVisualizarItem: TcxButton;
    lblStatus: TLabel;
    pnlDiversos: TPanel;
    Label26: TLabel;
    Label51: TLabel;
    lbl34: TLabel;
    btnAlterarNCM: TSpeedButton;
    btnIncluirNCM: TSpeedButton;
    Label29: TLabel;
    btnAlterarGrupoTrib: TSpeedButton;
    btnIncluirGrupoNCM: TSpeedButton;
    Label30: TLabel;
    Label10: TLabel;
    lbl57: TLabel;
    btnIncluirCest: TSpeedButton;
    dbcbbPRDT_TIPO_PRODUTO: TJvDBComboBox;
    dbcbbPRDT_ICMS_ORIGEM: TJvDBComboBox;
    dbedtPRD_NCM: TJvDBComboEdit;
    dbedtPRDT_GRUPO_TRIB: TJvDBComboEdit;
    edtGrupoTributacao: TcxTextEdit;
    dbcbbPRDT_CALCULA_FCI: TJvDBComboBox;
    dbedtPRDT_CEST: TJvDBComboEdit;
    btnAlterarCest: TSpeedButton;
    pnlRepresentada: TPanel;
    grpRepresentada: TGroupBox;
    btnIncluirRepresentada: TSpeedButton;
    btnAlterarRepresentada: TSpeedButton;
    dbedtPRD_REPRESENTADA: TJvDBComboEdit;
    edtNomeRepresentada: TcxTextEdit;
    grpRepresentada1: TGroupBox;
    dbedtPRD_PRODUTO_REPRESENTADA: TcxDBTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    dbedtPRD_DT_INI_PROM: TJvDBDateEdit;
    dbedtPRD_DT_FIM_PROM: TJvDBDateEdit;
    dbedtPRD_VALOR_PROM: TJvDBCalcEdit;
    pnl22: TPanel;
    edtCodigoBarras: TcxTextEdit;
    btnIncluirCodBarras: TSpeedButton;
    btnExcluirCodBarras: TSpeedButton;
    btnBarras: TSpeedButton;
    Label11: TLabel;
    dbcbbPRD_UN_VENDA: TcxDBLookupComboBox;
    dbedtPRD_COMISSAO_FATURAMENTO: TJvDBCalcEdit;
    grpImpostos: TGroupBox;
    dbedtPRDT_IPI_ALIQ1: TJvDBCalcEdit;
    Label12: TLabel;
    dbedtPRDT_ICMS_ST_ALIQ1: TJvDBCalcEdit;
    Label13: TLabel;
    grpVolume: TGroupBox;
    lbl45: TLabel;
    lbl46: TLabel;
    Label36: TLabel;
    dbedtPRD_PESO_LIQUIDO: TJvDBCalcEdit;
    dbedtPRD_PESO_BRUTO: TJvDBCalcEdit;
    dbedtPRD_VOLUME: TJvDBCalcEdit;
    dbcbbPRD_FATOR_VOLUME: TJvDBComboBox;
    lbl1: TLabel;
    dbedtPRD_CODIGO: TcxDBTextEdit;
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

    procedure dbedtPRD_PRECO_VENDAExit(Sender: TObject);
    procedure dbedtPRD_NCMButtonClick(Sender: TObject);
    procedure dbedtPRD_NCMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPRD_NCMExit(Sender: TObject);
    procedure btnIncluirLigacaoClick(Sender: TObject);
    procedure btnAlterarLigacaoClick(Sender: TObject);
    procedure btnPesquisarLigacaoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbcbbPRD_TIPO_PRODUTOExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbcbbPRD_LIGACAOExit(Sender: TObject);
    procedure dbcbbPRD_GRUPOExit(Sender: TObject);
    procedure btnPesquisarGrupoClick(Sender: TObject);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
    procedure dbcbbPRD_GRUPOEditing(Sender: TObject; var CanEdit: Boolean);

    procedure btnIncluirUnidadeClick(Sender: TObject);
    procedure btnAlterarUnidadeClick(Sender: TObject);
    procedure btnExcluirUnidadeClick(Sender: TObject);
    procedure btnVisualizarUnidadeClick(Sender: TObject);
    procedure cxgrdbtblvwUnidadeFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnLimparImagemClick(Sender: TObject);

    procedure btnIncluirGradeClick(Sender: TObject);
    procedure btnAlterarGradeClick(Sender: TObject);
    procedure btnExcluirGradeClick(Sender: TObject);
    procedure btnIncluirCodBarrasClick(Sender: TObject);
    procedure btnExcluirCodBarrasClick(Sender: TObject);
    procedure btnAlterarNCMClick(Sender: TObject);
    procedure btnIncluirNCMClick(Sender: TObject);

    procedure btnExcluirPromocaoClick(Sender: TObject);
    procedure btnIncluirPromocaoClick(Sender: TObject);
    procedure dbedtPRD_VALOR_PROMExit(Sender: TObject);
    procedure dbcbbPRD_STATUSExit(Sender: TObject);
    procedure dbcbbPRD_LIGACAOPropertiesEditValueChanged(Sender: TObject);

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

    procedure dbedtPRD_DESCRICAOKeyPress(Sender: TObject; var Key: Char);
    procedure edtCodigoBarrasKeyPress(Sender: TObject; var Key: Char);

    procedure btnBarrasClick(Sender: TObject);
    procedure btnFiltrarMovDepClick(Sender: TObject);
    procedure btnFiltrarMovLojaClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure cxgrdbtblvwMovProdutoNFCellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnExportarClick(Sender: TObject);
    procedure dbedtPRD_DESCRICAOExit(Sender: TObject);
    procedure dbedtPRD_REPRESENTADAButtonClick(Sender: TObject);
    procedure dbedtPRD_REPRESENTADAExit(Sender: TObject);
    procedure dbedtPRD_REPRESENTADAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirRepresentadaClick(Sender: TObject);
    procedure btnAlterarRepresentadaClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela();
    procedure CarregarDadosNCM();
    procedure CarregarDadosCEST();
    procedure CarregarDadosNCMGrupo();
    procedure CarregarDadosTributos();
    procedure CarregarDadosLigacao();
    procedure CarregarImagemProduto;
    procedure AbrirFormularioConvUnidade();
    procedure AbrirFormularioProdGrade();
    procedure AbrirFormularioPromocao();
    procedure AtualizaStatus();
    procedure HabilitarCamposTributacao();
    procedure AbrirFormularioNotaFiscal();
    procedure CarregarDadosRepresentada;
  public
    { Public declarations }
  end;

var
  FrmManProduto: TFrmManProduto;
  vAcaoChassi, vAcaoUnid, vAcaoGrade, vAcaoComposicao, vAcaoPromocao, vAcaoTabelaServ, vCodBalAnterior, vAcaoSetor: string;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UClassAuditoria, UDMAuditoria,
  UClassProdLigacao, UManProdGrupo, UManProdutoUnidade,
  UManProdutoGrade, UClassProdSubGrupo, UManNCM,
  UManProdutoComposicao, UManProdutoPromocao, UDMBase, UClassGondola,
  UClassNaturezaOperacao, UClassNCMGrupo, UDMNCMGrupo, UManNCMGrupo, UClassCEST,
  UManCEST, UDMCest, UClassExportaProdutoTXT, UClassNotaFiscalRecebida, UManNotaFiscalRecebida, UDMLocalPreparo, UClassLocalPreparo, UManLocalPreparo, UManProdutoComplemento, UClassFornecedor, UManSetorMov, UManRepresentada, UDMRepresentada, UClassRepresentada;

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

procedure TFrmManProduto.AbrirFormularioNotaFiscal;
begin
  try
    ParametroAbertura.pInteger01 := DMProduto.fdqryLISTA_PRODUTO_MOV_NFPMNF_ORIGEM_NUMERO.AsInteger;
    FrmManNotaFiscalRecebida := TFrmManNotaFiscalRecebida.Create(Self, 'A', ParametroAbertura);
    FrmManNotaFiscalRecebida.ShowModal;
  finally
    FrmManNotaFiscalRecebida.Release;
  end;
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
  grpObservacao.Enabled      := ((Acao = 'I') or (Acao = 'A'));

  btnLimparImagem.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  btnCarregarImagem.Enabled   := ((Acao = 'I') or (Acao = 'A'));
  edtCodigoBarras.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirCodBarras.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirCodBarras.Enabled := ((Acao = 'I') or (Acao = 'A'));
  grpPromocaoData.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirPromocao.Enabled  := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirPromocao.Enabled  := ((Acao = 'I') or (Acao = 'A'));
  grpDadosCompra.Visible := (TGlobal.GetInstance.UsuVerCusto <> 'N');

  btnGondola.Visible := False; //((Acao = 'I') or (Acao = 'A'));

  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'P') then
    pgcImagemCobBarrasPromocao.ActivePage := tsPromocao
  else
    pgcImagemCobBarrasPromocao.ActivePage := tsImagem;

  //Tributos
  pnlTributacao.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Unidades medidas
  btnIncluirUnidade.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarUnidade.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirUnidade.Enabled := ((Acao = 'I') or (Acao = 'A'));
  tsConversaoUnidades.TabVisible := False; //(DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'N') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'P');
  tsGrade.TabVisible             := False; //(DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G');
  tsComposicao.TabVisible        := False; //(DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G');
  tsDadosFiscais.TabVisible      := False;
  tsCustos.TabVisible            := False;

  //Composição
  btnIncluirComposicao.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarComposicao.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirComposicao.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Custo
  //dbcbbPRD_TIPO_PRODUTO.Enabled := ((Acao = 'I') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'N') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = EmptyStr));

  if ((Acao = 'A') or (Acao = 'V') or (Acao = 'E')) then
  begin
    if FileExists(TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString) then
      CarregarImagemProduto;
  end;

  // Coluna de Estoque não aparece se Produto for do tipo a Serviço
  cxgrdbtblvwMovProduto.Columns[cxgrdbtblvwMovProdutoESTOQUE_ATUAL.Index].Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString <> 'S');
  lblEstoque.Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString <> 'S');
  dbedtESTOQUE_PRODUTO.Visible := (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString <> 'S');

  // Dados fiscais
  if (TGlobal.GetInstance.EmpCrt = 1) then
    pgcICMS.ActivePage :=  tsSimplesNacional
  else
    pgcICMS.ActivePage :=  tsRegimeNormal;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  // Habilitar movimentações loja ou deposito
  tsMovimentacao.TabVisible   := (TGlobal.GetInstance.EmpcEstoqueDeposito <> 'N');
  tsMovimentacaoNF.TabVisible := (TGlobal.GetInstance.EmpcEstoqueLoja <> 'N');


  cxgrdbtblvwMovProdutoPRDM_GRADE.Visible := DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G';
  cxgrdbtblvwMovProdutoGRA_DESCRICAO.Visible := DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G';
  cxgrdbtblvwMovProdutoESTOQUE_GRADE_ATUAL.Visible := DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G';

  AtualizaStatus;

  dbedtPRD_PRECO_VENDA.Enabled := not(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0);

  CarregarDadosRepresentada;

  if not(ParametroAbertura.pString10 = 'D') then
  begin
    if (Acao = 'I') then
      dbedtPRD_REPRESENTADA.SetFocus
    else
    if ((Acao = 'A') and (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString <> 'L')) then
    begin
      if not(TGlobal.GetInstance.EmpcUsarPrecoPrazoProduto = 'S') then
        dbedtPRD_PRECO_VENDA.SetFocus
    end
    else
    if not(TGlobal.GetInstance.EmpcUsarPrecoPrazoProduto = 'S') and (Acao = 'A') then
      dbedtPRD_PRECO_VENDA.SetFocus;
  end;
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
    if (dbedtPRD_NCM.Enabled) then
      dbedtPRD_NCM.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarRepresentadaClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_REPRESENTADA.AsInteger > 0))then
      Exit;
    vAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_REPRESENTADA.AsInteger;
    try
      FrmManRepresentada := TFrmManRepresentada.Create(Self, 'A', vAbertura);
      FrmManRepresentada.ShowModal;
    finally
      FrmManRepresentada.Release;
    end;
    DMRepresentada.fdqryPESQUISA_REPRESENTADA.Refresh;
  finally
    dbcbbPRD_SUBGRUPO.SetFocus;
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

procedure TFrmManProduto.btnAlterarUnidadeClick(Sender: TObject);
begin
  inherited;
  vAcaoUnid := 'A';
  AbrirFormularioConvUnidade;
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

procedure TFrmManProduto.btnIncluirCodBarrasClick(Sender: TObject);
var
  vProdCodBarras: TProdutoCodBarras;
begin
  inherited;
  if (edtCodigoBarras.Text = EmptyStr) then
    Exit;
  try
    try
      vProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(edtCodigoBarras.Text), True);
      try
        if (vProdCodBarras.PrdcProduto > 0) then
          raise Exception.Create('Código de Barras já pertence ao Produto: ' +
                                  sLineBreak +
                                  IntToStr(vProdCodBarras.PrdcProduto) +
                                  ' - ' +
                                  vProdCodBarras.PrdcDescricao + '.' +
                                  sLineBreak +
                                  'Tente outro Código de Barras.');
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

procedure TFrmManProduto.btnIncluirRepresentadaClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    FrmManRepresentada := TFrmManRepresentada.Create(Self, 'I', vAbertura);
    FrmManRepresentada.ShowModal;
  finally
    FrmManRepresentada.Release;
  end;
  DMRepresentada.fdqryPESQUISA_REPRESENTADA.Refresh;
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

    if ((Acao = 'I') or (Acao = 'A')) and (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString <> 'I') and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Produtos?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
        Exit;

    UClassProduto.FinalizarCadastro('CON', Acao, 0, 0);
    ModalResult := mrOk;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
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

procedure TFrmManProduto.btnExcluirGradeClick(Sender: TObject);
begin
  inherited;
  vAcaoGrade := 'E';
  AbrirFormularioProdGrade;
end;

procedure TFrmManProduto.btnExcluirPromocaoClick(Sender: TObject);
begin
  inherited;
  vAcaoPromocao := 'E';
  AbrirFormularioPromocao;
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

procedure TFrmManProduto.btnFiltrarMovDepClick(Sender: TObject);
begin
  inherited;
  try
    if not(edtDataFinal.Date > 0) then
      raise Exception.Create('Data final não nformada - Verifique');
    if (edtDataInicial.Date > edtDataFinal.Date) then
      raise Exception.Create('Data inicial não pode ser maior que a final - Verifique');
    UclassProduto.AbrirQueryMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, edtDataInicial.Date, edtDataFinal.Date);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnFiltrarMovLojaClick(Sender: TObject);
begin
  inherited;
  try
    if not(edtDtFinalLoja.Date > 0) then
      raise Exception.Create('Data final não nformada - Verifique');
    if (edtDtInicioLoja.Date > edtDtFinalLoja.Date) then
      raise Exception.Create('Data inicial não pode ser maior que a final - Verifique');
    UclassProduto.AbrirQueryMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, edtDtInicioLoja.Date, edtDtFinalLoja.Date);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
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

procedure TFrmManProduto.CarregarDadosRepresentada;
var
  vRepresentada: TRepresentada;
begin
  edtNomeRepresentada.Clear;
  if (dbedtPRD_REPRESENTADA.Text = EmptyStr) then
    Exit;
  vRepresentada := UClassRepresentada.RetornarDadosRepresentada(StrToInt(dbedtPRD_REPRESENTADA.Text));
  try
    if (Acao = 'A') or (Acao = 'I') then
    begin
      if (vRepresentada.RepId = 0) then
      begin
        edtNomeRepresentada.Clear;
        dbedtPRD_REPRESENTADA.Clear;
        dbedtPRD_REPRESENTADA.SetFocus;
        raise Exception.Create('Representada informada não existe.');
      end;
    end;
    edtNomeRepresentada.Text := vRepresentada.RepRSocialNome;
  finally
    FreeAndNil(vRepresentada);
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

    end;
  finally
    FreeAndNil(vNCMGrupo);
    HabilitarCamposTributacao;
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
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib,
                                                                 vObjNatOpPadrao.NopCfopGrupo,
                                                                 DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString,
                                                                 TGlobal.GetInstance.EstSigla,
                                                                 'T',
                                                                 vTipoProd);
        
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
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_MOT_DESON.AsInteger      := vObjNCMTributacao.NcmtMotDeson;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_COD_BENEF.AsString      := vObjNCMTributacao.NcmtCodBenef;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_DIF_ALIQ.AsCurrency      := vObjNCMTributacao.NcmtDifAliq;
      finally
        FreeAndNil(vObjNCMTributacao);
      end;
    end;
  finally
    FreeAndNil(vObjNatOpPadrao);
  end;
end;

procedure TFrmManProduto.CarregarImagemProduto;
var
  vArqImagem: String;
begin
  try
    vArqImagem := TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString;
    imgProduto.Picture.LoadFromFile(vArqImagem);
  except
  end;
end;

procedure TFrmManProduto.cxgrdbtblvwAuditoriaColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdbtblvwAuditoria.DataController.DataModeController.GridMode := False;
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

procedure TFrmManProduto.cxgrdbtblvwMovProdutoNFCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if ((DMProduto.fdqryLISTA_PRODUTO_MOV_NFPMNF_TIPO.AsString = 'ENT') and
     (DMProduto.fdqryLISTA_PRODUTO_MOV_NFPMNF_ORIGEM_MOVIMENTO.AsString = 'NOTA'))
  then
    AbrirFormularioNotaFiscal;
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

procedure TFrmManProduto.dbedtPRD_DESCRICAOExit(Sender: TObject);
begin
  inherited;
  if (ParametroAbertura.pString10 = 'D') then
    dbedtPRD_PRECO_VENDA.SetFocus;
end;

procedure TFrmManProduto.dbedtPRD_DESCRICAOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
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

procedure TFrmManProduto.dbedtPRD_PRECO_VENDAExit(Sender: TObject);
begin
  inherited;
  if (ParametroAbertura.pString10 = 'D') then
    edtCodigoBarras.SetFocus;
end;

procedure TFrmManProduto.dbedtPRD_REPRESENTADAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassRepresentada.RetornarQueryPesquisa, 900, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Representada';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_REPRESENTADA.AsInteger := DMRepresentada.fdqryPESQUISA_REPRESENTADAREP_ID.AsInteger;
        CarregarDadosRepresentada;
        dbedtPRD_REPRESENTADA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManProduto.dbedtPRD_REPRESENTADAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRepresentada;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManProduto.dbedtPRD_REPRESENTADAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPRD_REPRESENTADA.text = EmptyStr) then
    dbedtPRD_REPRESENTADAButtonClick(self);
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
  UClassProduto.FecharQueryMovSetor;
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
    if (Key = VK_F10) and (btnExcluirGrade.Enabled) then
      btnExcluirGrade.Click;
  end
  else
  if (pgcManutencao.ActivePage = tsMovimentacao) then
  begin
    if (Key = VK_F1) and (btnFiltrarMovDep.Enabled) then
      btnFiltrarMovDep.Click;
  end;
  if (pgcManutencao.ActivePage = tsMovimentacaoNF) then
  begin
    if (Key = VK_F1) and (btnFiltrarMovLoja.Enabled) then
      btnFiltrarMovLoja.Click;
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

  //se for usar 2 precos
  if not(TGlobal.GetInstance.EmpcUsarPrecoPrazoProduto = 'S') then
   grpDadosVenda.Visible := True
  else
   grpDadosVenda.Visible := False;

  try
    UClassProduto.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    AjustarControlesTela;

    //Produto está sendo duplicado
    if (ParametroAbertura.pString10 = 'D') then
      dbedtPRD_DESCRICAO.SetFocus;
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
    begin
      edtDataInicial.Date := StartOfTheMonth(getDate);
      edtDataFinal.Date   := EndOfTheMonth(getDate);
      UclassProduto.AbrirQueryMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, edtDataInicial.Date, edtDataFinal.Date);
    end;
  end
  else
  if (pgcManutencao.ActivePage = tsMovimentacaoNF) then
  begin
    // Abrir Query Movimentação Produtos NF
    if not(DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Active) then
    begin
      edtDtInicioLoja.Date := StartOfTheMonth(getDate);
      edtDtFinalLoja.Date   := EndOfTheMonth(getDate);
      UclassProduto.AbrirQueryMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, edtDtInicioLoja.Date, edtDtFinalLoja.Date);
    end;
  end
  else
  if (pgcManutencao.ActivePage = tsCustos) then
  begin
    // Abrir Query Custos
    if not(DMProduto.fdqryLISTA_PRODUTO_CUSTO.Active) then
      UClassproduto.AbrirQueryListaCusto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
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
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPRD_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRD_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;

//  if (TGlobal.GetInstance.EmpcValidarDadosFiscais <> 'N') then
//  begin
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NCM', dbedtPRD_NCM.Text)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbedtPRD_NCM.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    // Se empresa for SIMPLES NACIONAL informa CSOSN
//    if  (TGlobal.GetInstance.EmpCrt = 1) then
//    begin
//      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CSOSN', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString)) then
//      begin
//        pgcManutencao.ActivePage := tsDadosFiscais;
//        pgcICMS.ActivePage := tsSimplesNacional;
//        dbcbbPRDT_ICMS_CSOSN.SetFocus;
//        Result := False;
//        Exit;
//      end;
//
//      if ((DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '201')
//           or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '202')
//           or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '203')
//           or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '500'))
//          and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString = EmptyStr)
//      then
//      begin
//        mensagem := 'Campo CEST Obrigatório para produto com CSOSN: ' + DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString;
//        pgcManutencao.ActivePage := tsDadosFiscais;
//        pgcICMS.ActivePage := tsRegimeNormal;
//        if (dbedtPRDT_CEST.Enabled) then
//          dbedtPRDT_CEST.SetFocus;
//        Result := False;
//        Exit;
//      end;
//
//      if ((DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '201')
//           or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '202')
//           or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '203'))
//           and (not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsCurrency > 0))
//      then
//      begin
//        mensagem := ' O campo obrigatório ALÍQUOTA ST está em branco! - VERIFIQUE';
//        pgcManutencao.ActivePage := tsDadosFiscais;
//        pgcICMS.ActivePage := tsSimplesNacional;
//        dbedtPRDT_ICMS_ST_ALIQ2.SetFocus;
//        Result := False;
//        Exit;
//      end;
//    end
//    else // Se empresa não for SIMPLES NACIONAL informa CST
//    begin
//      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString)) then
//      begin
//        pgcManutencao.ActivePage := tsDadosFiscais;
//        pgcICMS.ActivePage := tsRegimeNormal;
//        if (dbcbbPRDT_ICMS_CST.Enabled) then
//          dbcbbPRDT_ICMS_CST.SetFocus;
//        Result := False;
//        Exit;
//      end;
//
//      if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [10, 30, 60, 70])
//          and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString = EmptyStr)
//      then
//      begin
//        mensagem := 'Campo CEST Obrigatório para produto com CST: ' + DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString;
//        pgcManutencao.ActivePage := tsDadosFiscais;
//        pgcICMS.ActivePage := tsRegimeNormal;
//        if (dbedtPRDT_CEST.Enabled) then
//          dbedtPRDT_CEST.SetFocus;
//        Result := False;
//        Exit;
//      end;
//
//      if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [00, 10, 20, 70, 90])
//          and (not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsCurrency > 0))
//      then
//      begin
//        mensagem := ' O campo obrigatório ALÍQUOTA ICMS. está em branco! - VERIFIQUE';
//        pgcManutencao.ActivePage := tsDadosFiscais;
//        pgcICMS.ActivePage := tsRegimeNormal;
//        dbedtPRDT_ICMS_ALIQ.SetFocus;
//        Result := False;
//        Exit;
//      end;
//      if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [20, 70])
//          and (not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsCurrency > 0))
//      then
//      begin
//        mensagem := ' O campo obrigatório Redução BC. está em branco! - VERIFIQUE';
//        pgcManutencao.ActivePage := tsDadosFiscais;
//        pgcICMS.ActivePage := tsRegimeNormal;
//        dbedtPRDT_ICMS_RED_BC.SetFocus;
//        Result := False;
//        Exit;
//      end;
//      if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsInteger in [10, 70])
//          and (not(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsCurrency > 0))
//      then
//      begin
//        mensagem := ' O campo obrigatório ALÍQUOTA ST está em branco! - VERIFIQUE';
//        pgcManutencao.ActivePage := tsDadosFiscais;
//        pgcICMS.ActivePage := tsRegimeNormal;
//        dbedtPRDT_ICMS_ST_ALIQ.SetFocus;
//        Result := False;
//        Exit;
//      end;
//    end;
//
//    // Dados Fiscais
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO PRODUTO', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbcbbPRDT_TIPO_PRODUTO.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ORIGEM', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbcbbPRDT_ICMS_ORIGEM.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST IPI', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbcbbPRDT_IPI_CST.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST PIS DE SAÍDA', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbcbbPRDT_PIS_CST_SAI.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST PIS DE ENTRADA', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbcbbPRDT_PIS_CST_ENT.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST COFINS DE SAÍDA', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_SAI.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbcbbPRDT_CONFINS_CST_SAI.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST COFINS DE ENTRADA', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_ENT.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbcbbPRDT_CONFINS_CST_ENT.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST COFINS DE ENTRADA', DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_ENT.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosFiscais;
//      dbcbbPRDT_CONFINS_CST_ENT.SetFocus;
//      Result := False;
//      Exit;
//    end;
//  end;
  Result := True;
end;


end.
