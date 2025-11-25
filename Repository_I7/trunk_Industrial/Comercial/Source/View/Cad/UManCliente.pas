unit UManCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit,
  cxDBEdit, cxTextEdit,
  cxDBLookupComboBox, JvDBCombobox, Vcl.Mask,
  JvDBControls,
  Data.DB,
  cxGridLevel,
  cxGridDBTableView, cxGrid, cxCurrencyEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  cxMemo, cxGridCustomTableView, cxGridTableView, cxGridCustomView,
  dxGDIPlusClasses, Vcl.Imaging.jpeg, JvBaseEdits, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvCombobox, JvExMask, JvToolEdit,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCheckBox,
  Vcl.Menus, System.ImageList, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, JvExButtons, JvBitBtn,
  UClassGlobal, cxCalc;

type
  TFrmManCliente = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit;
    dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtCLI_IE_RG: TcxDBTextEdit;
    dbedtCLI_ID: TcxDBTextEdit;
    Label6: TLabel;
    grpEndereco: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    lbUF: TLabel;
    Label19: TLabel;
    lbCodMunicipio: TLabel;
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    dbedtCLI_COMPLEMENTO: TcxDBTextEdit;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    dbcbbCLI_CIDADE: TcxDBLookupComboBox;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    dbedtCLI_TELEFONE: TcxDBTextEdit;
    dbedtCLI_FAX: TcxDBTextEdit;
    dbedtCLI_CELULAR: TcxDBTextEdit;
    dbedtCLI_EMAIL: TcxDBTextEdit;
    dbedtCLI_CONTATO: TcxDBTextEdit;
    Label21: TLabel;
    dbedtCLI_DT_CADASTRO: TJvDBDateEdit;
    dbcbbCLI_STATUS: TJvDBComboBox;
    dbedtCLI_DT_NASCIMENTO: TJvDBDateEdit;
    Label22: TLabel;
    dbcbbCLI_TIPO_PESSOA: TJvDBComboBox;
    tsDadosComerciais: TTabSheet;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    btnConsultarCNPJCPF: TSpeedButton;
    tsFinanceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    pgcFinanceiro: TPageControl;
    tsRecebimentosBaixados: TTabSheet;
    pnlRecebimentosBaixados: TPanel;
    tsChequesAbertos: TTabSheet;
    tsChequesBaixados: TTabSheet;
    pnl2: TPanel;
    grp1: TGroupBox;
    lbl23: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    img4: TImage;
    img5: TImage;
    img8: TImage;
    img10: TImage;
    lbl29: TLabel;
    img12: TImage;
    pnlChequesAbertos: TPanel;
    pnl4: TPanel;
    grp4: TGroupBox;
    cxgrdChequesRecAbertos: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_VENCIMENTO_ORIGINAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlChequesBaixados: TPanel;
    pnl5: TPanel;
    grp5: TGroupBox;
    lbl15: TLabel;
    lbl19: TLabel;
    lbl24: TLabel;
    img6: TImage;
    img22: TImage;
    lbl34: TLabel;
    img24: TImage;
    img27: TImage;
    lbl22: TLabel;
    lbl30: TLabel;
    img9: TImage;
    lbl31: TLabel;
    img16: TImage;
    lbl32: TLabel;
    img18: TImage;
    img20: TImage;
    pnl3: TPanel;
    pnl6: TPanel;
    pnl7: TPanel;
    cxgrdRecBaixados: TcxGrid;
    cxgrdbtblvwRecBx: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    cxgrdbclmnGridDBTableView4REC_ID: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView4REC_TIPO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView4REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView4REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView4REC_DOCUMENTO: TcxGridDBColumn;
    edtRecBaixadoDebito: TcxCurrencyEdit;
    edtRecBaixadoTotal: TcxCurrencyEdit;
    edtRecBaixadoCredito: TcxCurrencyEdit;
    edtRecBaixadoJuros: TcxCurrencyEdit;
    lbl8: TLabel;
    lbl7: TLabel;
    lbl6: TLabel;
    lbl5: TLabel;
    tsRecebimentosAbertos: TTabSheet;
    pnlRecebimentosAbertos: TPanel;
    pnlLegendaRec: TPanel;
    grp2: TGroupBox;
    lbl12: TLabel;
    lbl14: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl18: TLabel;
    img13: TImage;
    img14: TImage;
    img15: TImage;
    img17: TImage;
    img19: TImage;
    img11: TImage;
    lbl28: TLabel;
    pnl1: TPanel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    edtRecAbertoDebito: TcxCurrencyEdit;
    edtRecAbertoJuros: TcxCurrencyEdit;
    edtRecAbertoCredito: TcxCurrencyEdit;
    edtRecAbertoTotal: TcxCurrencyEdit;
    cxgrdRecAbertos: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxgrdbclmn9: TcxGridDBColumn;
    cxgrdbclmn10: TcxGridDBColumn;
    cxgrdbclmn11: TcxGridDBColumn;
    cxgrdbclmn12: TcxGridDBColumn;
    cxgrdbclmn13: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    lbl9: TLabel;
    lbl13: TLabel;
    lbl33: TLabel;
    lbl35: TLabel;
    edtChequeRecebido: TcxCurrencyEdit;
    edtCheque1Devolucao: TcxCurrencyEdit;
    edtCheque2Devolucao: TcxCurrencyEdit;
    edtTotalChequeAberto: TcxCurrencyEdit;
    lbl36: TLabel;
    lbl37: TLabel;
    lbl38: TLabel;
    lbl39: TLabel;
    edtChequeDepositado: TcxCurrencyEdit;
    edtChequePassado: TcxCurrencyEdit;
    edtChequeInadiplente: TcxCurrencyEdit;
    edtTotalChequeBaixado: TcxCurrencyEdit;
    cxgrdChequesRecBaixados: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxgrdbclmn1: TcxGridDBColumn;
    cxgrdbclmn2: TcxGridDBColumn;
    cxgrdbclmn3: TcxGridDBColumn;
    cxgrdbclmn4: TcxGridDBColumn;
    cxgrdbclmn5: TcxGridDBColumn;
    cxgrdbclmn6: TcxGridDBColumn;
    cxgrdbclmn7: TcxGridDBColumn;
    cxgrdbclmn8: TcxGridDBColumn;
    cxgrdbclmn17: TcxGridDBColumn;
    cxgrdbclmn18: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    tsContatos: TTabSheet;
    pnlContato: TPanel;
    pnlControlesItens: TPanel;
    btnIncluirContato: TBitBtn;
    btnAlterarContato: TBitBtn;
    btnExcluirContato: TBitBtn;
    btnVisualizarContato: TBitBtn;
    cxGrid1: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1CON_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CON_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CON_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CON_CARGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CON_CPF: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    grp3: TGroupBox;
    dbmmoCLI_OBSERVACAO: TcxDBMemo;
    lbl42: TLabel;
    dbedtProfissao: TcxDBTextEdit;
    lbl43: TLabel;
    dbedtNacionalidade: TcxDBTextEdit;
    lbl44: TLabel;
    dbedtEstadoCivil: TcxDBTextEdit;
    btnExportar: TBitBtn;
    ilFinanceiro: TImageList;
    Image1: TImage;
    Label27: TLabel;
    pnlDadosComerciais: TPanel;
    pgcDadosComerciais: TPageControl;
    tsDadosGerais: TTabSheet;
    pnlDadosComeciais: TPanel;
    tsPrecoExclusivo: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    btnIncluirProdLicitacao: TBitBtn;
    btnAlterarProdLicitacao: TBitBtn;
    btnExcluirProdLicitacao: TBitBtn;
    btnVisualizarProdLicitacao: TBitBtn;
    cxgrdProdutoCores: TcxGrid;
    cxGridDBTableViewCores: TcxGridDBTableView;
    cxGridLevel6: TcxGridLevel;
    cxGridDBTableViewCoresPRPL_PRODUTO: TcxGridDBColumn;
    cxGridDBTableViewCoresPRPL_PRECO_VENDA: TcxGridDBColumn;
    cxGridDBTableViewCoresPRPL_DATA_INICIO: TcxGridDBColumn;
    cxGridDBTableViewCoresPRPL_DATA_TERMINO: TcxGridDBColumn;
    cxGridDBTableViewCoresPRD_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView3VALOR_JUROS: TcxGridDBColumn;
    cxGridDBTableView3REC_COBRAR_JUROS: TcxGridDBColumn;
    cxGridDBTableView3DIAS_ATRASO: TcxGridDBColumn;
    cxGridDBTableView3FC_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxGridDBTableView3FC_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdbclmnRecBxREC_VALOR_JUROS: TcxGridDBColumn;
    cxgrdbclmnRecBxFC_VALOR_PAGO: TcxGridDBColumn;
    cxgrdbclmnRecBxFC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnRecBxDATA_ULT_REC: TcxGridDBColumn;
    cxgrdbclmnRecBxREC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdbclmnRecBxFC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdRecBaixadosLevel1: TcxGridLevel;
    cxgrdbtblvwRecBaixadosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecBaixadosDBTableView1RIT_ACAO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_DT_ACAO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_VALOR: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_USUARIO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_ESPECIE_MOEDA: TcxGridDBColumn;
    pmOpcoes: TPopupMenu;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    ilImagem: TImageList;
    tsMensalidade: TTabSheet;
    Panel4: TPanel;
    pnlDadosMensalistas: TPanel;
    pnlMensalista: TPanel;
    grpBoleto: TGroupBox;
    lbl61: TLabel;
    lbl63: TLabel;
    dbedtCLI_VCTO_BOLETO: TJvDBCalcEdit;
    dbcbbCLI_GERAR_BOLETOS: TJvDBComboBox;
    grpMensalidade: TGroupBox;
    lbl62: TLabel;
    lbl64: TLabel;
    grpInicioAtividade: TGroupBox;
    dbedtCLI_DT_INICIO: TJvDBDateEdit;
    lbl65: TLabel;
    dbedtCLI_PORCENTAGEM_MENSALIDADE: TJvDBCalcEdit;
    dbedtCLI_VALOR_MENSALIDADE: TJvDBCalcEdit;
    cxgrdbtblvwRecBxREC_VALOR: TcxGridDBColumn;
    cxGridDBTableView3REC_VALOR: TcxGridDBColumn;
    tsCompras: TTabSheet;
    tsProdutosVendidos: TTabSheet;
    pnlVendas: TPanel;
    pgcVendas: TPageControl;
    tsPedidosVenda: TTabSheet;
    tsVendasBalcao: TTabSheet;
    tsCupons: TTabSheet;
    Panel5: TPanel;
    Panel7: TPanel;
    cxgrdProdutosVendidos: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBTableView6: TcxGridDBTableView;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridLevel7: TcxGridLevel;
    cxGridDBTableView4PEVI_PRODUTO: TcxGridDBColumn;
    cxGridDBTableView4PRD_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView4PEVI_CUSTO_TOTAL: TcxGridDBColumn;
    cxGridDBTableView4PEVI_QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView4PEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxGridDBTableView4PEVI_MARGEM: TcxGridDBColumn;
    grp6: TGroupBox;
    lbl68: TLabel;
    dbedtCLI_COMISSAO_PREPOSTO: TJvDBCalcEdit;
    cxGridDBTableViewCoresPRPL_ID: TcxGridDBColumn;
    cxGridDBTableViewCoresPRPL_TIPO_SERVICO: TcxGridDBColumn;
    cxGridDBTableViewCoresTPS_DESCRICAO: TcxGridDBColumn;
    tsPecasCliente: TTabSheet;
    Panel6: TPanel;
    Panel8: TPanel;
    btnFiltrar: TBitBtn;
    btnVisualizarPeca: TBitBtn;
    btnIncluirPeca: TBitBtn;
    btnAlterarPeca: TBitBtn;
    btnExcluirPeca: TBitBtn;
    BitBtn1: TBitBtn;
    btnImprimir: TBitBtn;
    cxgrdPecaCliente: TcxGrid;
    cxGridDBTableView7: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PCA_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_SEQUENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_NUMERO_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_QTE_OCORRENCIAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_NUMERO_MAX: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_DT_PRIMEIRA_OC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PCA_DT_ULT_OC: TcxGridDBColumn;
    cxGridLevel8: TcxGridLevel;
    cxGridDBTableView1DIAS_ATRASO: TcxGridDBColumn;
    cxGridDBTableView2DIAS_ATRASO: TcxGridDBColumn;
    pnlPedidoVenda: TPanel;
    pnl9: TPanel;
    btn1: TBitBtn;
    btn2: TBitBtn;
    btn3: TBitBtn;
    btn4: TBitBtn;
    cxgrd3: TcxGrid;
    cxgrd1: TcxGridDBTableView;
    cxgrd2: TcxGridLevel;
    pnlOrcamento: TPanel;
    pnl10: TPanel;
    btn5: TBitBtn;
    btn6: TBitBtn;
    btn7: TBitBtn;
    btn8: TBitBtn;
    cxgrd5: TcxGrid;
    cxgrd4: TcxGridDBTableView;
    cxgrd11: TcxGridLevel;
    pnlCupons: TPanel;
    pnl11: TPanel;
    btn9: TBitBtn;
    btn10: TBitBtn;
    btn11: TBitBtn;
    btn12: TBitBtn;
    cxgrd8: TcxGrid;
    cxgrd6: TcxGridDBTableView;
    cxgrd7: TcxGridLevel;
    GroupBox5: TGroupBox;
    Label75: TLabel;
    Label76: TLabel;
    edtDescEstDep: TcxTextEdit;
    dbedtCLI_PLANO_CONTAS: TJvDBComboEdit;
    edtContaEstDep: TcxTextEdit;
    pnlTopo: TPanel;
    grpRegiao: TGroupBox;
    btnIncluirRegiao: TSpeedButton;
    btnExcluirRegiao: TSpeedButton;
    Label28: TLabel;
    Label29: TLabel;
    dbedtCLI_REGIAO: TJvDBComboEdit;
    edtRegiao: TcxTextEdit;
    GroupBox1: TGroupBox;
    btnIncluirGrupo: TSpeedButton;
    btnAlterarGrupo: TSpeedButton;
    Label23: TLabel;
    Label24: TLabel;
    dbedtCLI_GRUPO: TJvDBComboEdit;
    edtGrupoCliente: TcxTextEdit;
    pnlDireita: TPanel;
    grpGrupoCliente: TGroupBox;
    Label25: TLabel;
    Label26: TLabel;
    dbedtCLI_NR_PARCELAS: TJvDBCalcEdit;
    dbedtCLI_INTERVALO: TJvDBCalcEdit;
    grpCredito: TGroupBox;
    lbl45: TLabel;
    lbl46: TLabel;
    lbl47: TLabel;
    dbedtCLI_LIMITE_CREDITO: TJvDBCalcEdit;
    dbedtLIMITE_DISPONIVEL: TJvDBCalcEdit;
    dbedtLIMITE_UTILIZADO: TJvDBCalcEdit;
    grpDiversos: TGroupBox;
    lbl40: TLabel;
    lbl52: TLabel;
    lbl53: TLabel;
    lbl48: TLabel;
    lbl49: TLabel;
    lbl50: TLabel;
    lbl51: TLabel;
    lbl41: TLabel;
    lbl54: TLabel;
    lbl55: TLabel;
    lbl56: TLabel;
    lbl57: TLabel;
    lbl58: TLabel;
    lbl59: TLabel;
    lbl60: TLabel;
    lbl66: TLabel;
    dbedtCLI_VENDEDOR: TJvDBComboEdit;
    edtNomeVendedor: TcxTextEdit;
    dbedtCLI_FORMA_PGTO: TJvDBComboEdit;
    edtFormaPagto: TcxTextEdit;
    dbcbbCLI_ESPECIAL: TJvDBComboBox;
    dbedtCLI_ESP_PERCENTUAL_DESCONTO: TJvDBCalcEdit;
    dbedtCLI_AJUSTE: TJvDBCalcEdit;
    dbcbbCLI_AJUSTAR: TJvDBComboBox;
    dbcbbCLI_BLOQUEADO: TJvDBComboBox;
    dbcbbCLI_REGIME: TJvDBComboBox;
    dbedtCLI_FORMA_PAGTO_TABLET: TJvDBComboEdit;
    edtFormaPagtoTablet: TcxTextEdit;
    dbcbbCLI_ALTERAR_FORMA_PAGTO: TJvDBComboBox;
    dbcbbCLI_TABELA_PRECO: TJvDBComboEdit;
    edtDescricaoTabelaPreco: TcxTextEdit;
    dbcbbCLI_PERMITE_DESCONTO: TJvDBComboBox;
    cxGridDBTableView3REC_DT_VENCIMENTO: TcxGridDBColumn;
    Label30: TLabel;
    dbcbbCLI_PRECO_VENDA_CUSTO: TJvDBComboBox;
    GroupBox2: TGroupBox;
    dbmmoCLI_MENSAGEM_ALERTA: TcxDBMemo;
    cxgrdGridDBTableViewSelecionado: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    lbl67: TLabel;
    edtTotalSelecionado: TcxCurrencyEdit;
    btnBorderoRec: TBitBtn;
    btnImprimirRec: TBitBtn;
    btnImprimirItens: TBitBtn;
    dbedtCLI_NOME_MAE: TcxDBTextEdit;
    lbl69: TLabel;
    dbmskCLI_CNPJ_CPF: TcxDBMaskEdit;
    dbmskCLI_CEP: TcxDBMaskEdit;
    grp7: TGroupBox;
    dbcbbCLI_GERAR_13: TJvDBComboBox;
    lbl70: TLabel;
    btnAlterarPreco: TBitBtn;
    btnImpirmir: TBitBtn;
    Label31: TLabel;
    dbedtCLI_DIAS_CARENCIA: TJvDBCalcEdit;
    cxGridDBTableView3REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxGridDBTableView3REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    gridItensDBTableViewGridDBTableView3REC_OBSERVACAO: TcxGridDBColumn;
    pnlContrato: TPanel;
    grp8: TGroupBox;
    lbl71: TLabel;
    dbedtCLI_DT_CONTRATO: TJvDBDateEdit;
    grp9: TGroupBox;
    lbl72: TLabel;
    dbedtCLI_CONTRATO_RESPONSAVEL: TcxDBTextEdit;
    lbl73: TLabel;
    dbedtCLI_CONTRATO_CPF: TcxDBMaskEdit;
    lbl74: TLabel;
    dbedtCLI_CONTRATO_CI: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbCLI_CIDADEExit(Sender: TObject);
    procedure dbedtCLI_CNPJ_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_RSOCIAL_NOMEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_FANTASIA_APELIDOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConsultarCNPJCPFClick(Sender: TObject);
    procedure pgcFinanceiroChange(Sender: TObject);
    procedure btnIncluirContatoClick(Sender: TObject);
    procedure btnVisualizarContatoClick(Sender: TObject);
    procedure btnAlterarContatoClick(Sender: TObject);
    procedure btnExcluirContatoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtCLI_FORMA_PGTOButtonClick(Sender: TObject);
    procedure dbedtCLI_FORMA_PGTOExit(Sender: TObject);
    procedure dbedtCLI_FORMA_PGTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtCLI_VENDEDORButtonClick(Sender: TObject);
    procedure dbedtCLI_VENDEDORExit(Sender: TObject);
    procedure dbedtCLI_VENDEDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbCLI_AJUSTARChange(Sender: TObject);
    procedure dbedtCLI_LIMITE_CREDITOExit(Sender: TObject);
    procedure dbedtCLI_FORMA_PAGTO_TABLETExit(Sender: TObject);
    procedure dbedtCLI_FORMA_PAGTO_TABLETButtonClick(Sender: TObject);
    procedure dbedtCLI_FORMA_PAGTO_TABLETKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnExportarClick(Sender: TObject);
    procedure dbcbbCLI_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbcbbCLI_TABELA_PRECOExit(Sender: TObject);
    procedure dbcbbCLI_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbCLI_GRUPOButtonClick(Sender: TObject);
    procedure dbcbbCLI_GRUPOExit(Sender: TObject);
    procedure dbcbbCLI_GRUPOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirMarcaClick(Sender: TObject);
    procedure btnAlterarMarcaClick(Sender: TObject);
    procedure cxGridDBTableView3CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxGridDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure dbedtCLI_REGIAOButtonClick(Sender: TObject);
    procedure dbedtCLI_REGIAOExit(Sender: TObject);
    procedure btnIncluirRegiaoClick(Sender: TObject);
    procedure btnExcluirRegiaoClick(Sender: TObject);
    procedure btnVisualizarProdLicitacaoClick(Sender: TObject);
    procedure btnIncluirProdLicitacaoClick(Sender: TObject);
    procedure btnAlterarProdLicitacaoClick(Sender: TObject);
    procedure btnExcluirProdLicitacaoClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure pgcDadosComerciaisChange(Sender: TObject);
    procedure dbedtCLI_PORCENTAGEM_MENSALIDADEExit(Sender: TObject);
    procedure dbedtCLI_REGIAOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnVisualizarPecaClick(Sender: TObject);
    procedure btnIncluirPecaClick(Sender: TObject);
    procedure btnAlterarPecaClick(Sender: TObject);
    procedure btnExcluirPecaClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure cxgrdGridDBTableView3Column1PropertiesChange(Sender: TObject);
    procedure cxGridDBTableView3REC_COBRAR_JUROSPropertiesChange(
      Sender: TObject);
    procedure btnBorderoRecClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnImprimirRecClick(Sender: TObject);
    procedure jvbtbtn1Click(Sender: TObject);
    procedure dbedtCLI_PORCENTAGEM_MENSALIDADEEnter(Sender: TObject);
    procedure dbedtCLI_VALOR_MENSALIDADEEnter(Sender: TObject);
    procedure dbedtCLI_VALOR_MENSALIDADEExit(Sender: TObject);
    procedure btnImprimirItensClick(Sender: TObject);
    procedure dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
    procedure btnAlterarPrecoClick(Sender: TObject);
    procedure btnImpirmirClick(Sender: TObject);
    procedure dbcbbCLI_ESPECIALExit(Sender: TObject);
    procedure cxGridDBTableView3REC_VALOR_ACRESCIMOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxGridDBTableView3REC_VALOR_DESCONTOPropertiesEditValueChanged(
      Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
    procedure CalcularTotalRecebimentosAbertos;
    procedure CalcularTotalRecebimentosBaixados;
    procedure CalcularTotalChequesAbertos;
    procedure CalcularTotalChequesBaixados;
    procedure CarregarFormaPagamento;
    procedure CarregarFormaPagamentoTablet;
    procedure CarregarVendedor;
    procedure CarregarTabelaPreco;
    procedure CarregarClienteGrupo;
    procedure CarregarDadosRegiao;
    procedure AbrirFormularioManutencaoProdPrecoLicitacao;
    procedure AbrirFormularioManutencaoPeca;
    procedure TotalizarSelecao();
    function PodeImprimir(): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManCliente: TFrmManCliente;
  vStatusForma, vAcaoLicitacao, vAcaoPeca: String;
  vPerAnterior, vVlrAnterior: Currency;
  Permissao: TPermissao;

implementation

{$R *.dfm}

uses UClassCliente, UClassCidade,
  UDMAuditoria, UClassAuditoria, UManConsultaCNPJ,
  UManConsultaCPF, UManContato,
  UClassContato, UntPesquisar, UClassFormaPagto, UClassVendedor,
  UDMCliente, UDMVendedor, UManClienteExportar, UManLiberacaoSenha,
  UClassTabelaPreco, UDMTabelaPreco, UClassClienteGrupo, UDMClienteGrupo,
  UManClienteGrupo, UDMRegiao, UClassRegiao, UManRegiao,
  UManProdPrecoLicitacao, UManPecaCliente, UDMCidade, UManBorderoRecebimento, UDMBorderoRecebimento, UClassBorderoRecebimento,
  UManImpressorasSistema, UManAlterarPrecoTabelaCliente;

{ TFrmManCliente }

procedure TFrmManCliente.AbrirFormularioManutencaoPeca;
var
  vParametro: TParametro;
begin
  if (DMCliente.fdqryLISTA_PECA_CLIENTE.RecordCount = 0) and (vAcaoPeca <> 'I') then
    Exit;
  try
    vParametro.pInteger01 := DMCliente.fdqryLISTA_PECA_CLIENTEPCA_ID.AsInteger;
    vParametro.pInteger03 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
    FrmManPecaCliente := TFrmManPecaCliente.Create(Self, vAcaoPeca, vParametro);
    FrmManPecaCliente.ShowModal;
  finally
    FrmManPecaCliente.Release;
  end;
  DMCliente.fdqryLISTA_PECA_CLIENTE.Refresh;
end;

procedure TFrmManCliente.AbrirFormularioManutencaoProdPrecoLicitacao;
var
  vParametro: TParametro;
begin
  if (DMCliente.fdqryLISTA_PRECO_LICITACAO.RecordCount = 0) and (vAcaoLicitacao <> 'I') then
    Exit;
  try
    vParametro.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
    vParametro.pInteger02 := DMCliente.fdqryLISTA_PRECO_LICITACAOPRPL_ID.AsInteger;
    FrmManProdPrecoLicitacao := TFrmManProdPrecoLicitacao.Create(Self, vAcaoLicitacao, vParametro);
    FrmManProdPrecoLicitacao.ShowModal;
  finally
    FrmManProdPrecoLicitacao.Release;
  end;
  DMCliente.fdqryLISTA_PRECO_LICITACAO.Refresh;
end;

procedure TFrmManCliente.AjustarControlesTela;
begin
  tsProdutosVendidos.TabVisible := False;
  tsCompras.TabVisible := False;
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;
  pnlDadosComeciais.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlDadosMensalistas.Enabled := (Acao = 'I') or (Acao = 'A');
  dbmmoCLI_OBSERVACAO.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));
  dbmmoCLI_MENSAGEM_ALERTA.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));
  CarregarDadosCidade();
  CarregarFormaPagamento;
  CarregarVendedor;
  CarregarTabelaPreco;
  CarregarDadosRegiao;

  btnIncluirContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirContato.Enabled := (Acao = 'I') or (Acao = 'A');

  //Botões do Preço de Licitação
  btnIncluirProdLicitacao.Enabled := (Acao = 'I') or (Acao = 'A');
  btnVisualizarProdLicitacao.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirProdLicitacao.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarProdLicitacao.Enabled := (Acao = 'I') or (Acao = 'A');

  btnExportar.Visible := (Acao = 'V') and not((TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaCliente = 'S'));
  btnExportar.Enabled := (Acao = 'V') and not((TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaCliente = 'S'));

  if (DMCliente.fdqryTB_CLIENTECLI_ESPECIAL.AsString = 'S') then
    dbedtCLI_ESP_PERCENTUAL_DESCONTO.Enabled := True
  else
    dbedtCLI_ESP_PERCENTUAL_DESCONTO.Enabled := False;

  dbedtCLI_AJUSTE.Enabled := DMCliente.fdqryTB_CLIENTECLI_AJUSTAR.AsString = 'S';

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
  // Habilitar aba Pecas
  tsPecasCliente.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Peca_Cliente').pNomeAcao <> EmptyStr;
  // Habilitar aba Recebimentos
  tsRecebimentosAbertos.TabVisible  := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Recebimento').pNomeAcao <> EmptyStr;
  tsRecebimentosBaixados.TabVisible := tsRecebimentosAbertos.TabVisible;
  // Habilitar aba Cheques
  tsChequesAbertos.TabVisible  := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Cheque_Recebido').pNomeAcao <> EmptyStr;
  tsChequesBaixados.TabVisible := tsChequesAbertos.TabVisible;
  tsFinanceiro.TabVisible := (tsRecebimentosAbertos.TabVisible) or (tsChequesAbertos.TabVisible);

  // Habilitar aba Pecas
  tsPecasCliente.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Peca_Cliente').pNomeAcao <> EmptyStr;
  // Habilitar aba Pecas
  tsPecasCliente.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Peca_Cliente').pNomeAcao <> EmptyStr;
  // Habilitar aba contatos
  tsContatos.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Contato').pNomeAcao <> EmptyStr;

  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000\-00;0;_'
  else
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';

  UClassClienteGrupo.AbrirQueryLista;
  CarregarClienteGrupo;
end;

procedure TFrmManCliente.btnAlterarPecaClick(Sender: TObject);
begin
  inherited;
  vAcaoPeca := 'A';
  AbrirFormularioManutencaoPeca;
end;

procedure TFrmManCliente.btnAlterarContatoClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMCliente.fdqryLISTA_CONTATOCON_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMCliente.fdqryLISTA_CONTATOCON_CLIENTE.AsInteger;
    ParametroAbertura.pInteger03 := 0;
    FrmManContato := TFrmManContato.Create(Self, 'A', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  UClassCidade.AbrirQueryLista;
  DMCliente.fdqryLISTA_CONTATO.Refresh;
end;

procedure TFrmManCliente.btnAlterarMarcaClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsInteger > 0))then
      Exit;
    vAberturaLigacao.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsInteger;
    try
      frmManClienteGrupo := TfrmManClienteGrupo.Create(Self, 'A', vAberturaLigacao);
      frmManClienteGrupo.ShowModal;
    finally
      frmManClienteGrupo.Release;
    end;
    DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.Refresh;
  finally
    dbedtCLI_GRUPO.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarPrecoClick(Sender: TObject);
var
  vParametro: TParametro;
begin
  inherited;
  try
    vParametro.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
    frmManAlterarPrecoTabelaCliente := TfrmManAlterarPrecoTabelaCliente.Create(Self, 'A', vParametro);
    frmManAlterarPrecoTabelaCliente.ShowModal;
  finally
    frmManAlterarPrecoTabelaCliente.Release;
  end;
  DMCliente.fdqryLISTA_PRECO_LICITACAO.Refresh;
end;

procedure TFrmManCliente.btnAlterarProdLicitacaoClick(Sender: TObject);
begin
  inherited;
  vAcaoLicitacao := 'A';
  AbrirFormularioManutencaoProdPrecoLicitacao;
end;

procedure TFrmManCliente.btnBorderoRecClick(Sender: TObject);
begin
  inherited;
  if (edtTotalSelecionado.Value = 0) then
  begin
    MessageDlg('Nenhum recebimento selecionado.', mtWarning, [mbOK], 0);
    Exit;
  end;
  try
    //Incluo o bordero
    UClassCliente.IncluirBorderoRecebimento;
    //Mostro o resultado na tela
    ParametroAbertura.pInteger01 := UClassCliente.vBorderoRecebimento;
    FrmManBorderoRecebimento := TFrmManBorderoRecebimento.Create(Self, 'A', ParametroAbertura);
    FrmManBorderoRecebimento.ShowModal;
  finally
    UClassCliente.vBorderoRecebimento := 0;
    FrmManBorderoRecebimento.Release;
    DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
  end;
end;

procedure TFrmManCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') + ' no Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCliente.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaCliente = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os clientes de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCliente.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.btnConsultarCNPJCPFClick(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
  begin
    // Consultar CPF
    try
      FrmManConsultaCPF := TFrmManConsultaCPF.Create(Self, 'IMP', ParametroAbertura);
      if (FrmManConsultaCPF.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString := FrmManConsultaCPF.ACBrConsultaCPF.Nome;
      end;
    finally
      FrmManConsultaCPF.Release;
    end;
  end
  else
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
  begin
    // Consultar CNPJ
    try
      FrmManConsultaCNPJ := TFrmManConsultaCNPJ.Create(Self, 'IMP', ParametroAbertura);
      if (FrmManConsultaCNPJ.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString     := FrmManConsultaCNPJ.ACBrConsultaCNPJ.RazaoSocial;
        DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString         := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CNPJ);
        DMCliente.fdqryTB_CLIENTECLI_DT_NASCIMENTO.AsDateTime  := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Abertura;
        DMCliente.fdqryTB_CLIENTECLI_FANTASIA_APELIDO.AsString := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Fantasia;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Endereco;
        DMCliente.fdqryTB_CLIENTECLI_NUMERO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Numero;
        DMCliente.fdqryTB_CLIENTECLI_COMPLEMENTO.AsString      := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Complemento;
        DMCliente.fdqryTB_CLIENTECLI_BAIRRO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Bairro;
//        dbcbbCLI_CIDADE.Text                                   := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Cidade;
//        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString:= FrmManConsultaCNPJ.ACBrConsultaCNPJ.Cidade;
//        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString:= FrmManConsultaCNPJ.ACBrConsultaCNPJ.UF;
        DMCliente.fdqryTB_CLIENTECLI_CEP.AsString              := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CEP);
      end;
    finally
      FrmManConsultaCNPJ.Release;
    end;
  end;
end;

procedure TFrmManCliente.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.btnExcluirPecaClick(Sender: TObject);
begin
  inherited;
  vAcaoPeca := 'E';
  AbrirFormularioManutencaoPeca;
end;

procedure TFrmManCliente.btnExcluirContatoClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMCliente.fdqryLISTA_CONTATOCON_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pInteger03 := 0;
    FrmManContato := TFrmManContato.Create(Self, 'E', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  UClassCidade.AbrirQueryLista;
  DMCliente.fdqryLISTA_CONTATO.Refresh;
end;

procedure TFrmManCliente.btnExcluirProdLicitacaoClick(Sender: TObject);
begin
  inherited;
  vAcaoLicitacao := 'E';
  AbrirFormularioManutencaoProdPrecoLicitacao;
end;

procedure TFrmManCliente.btnExcluirRegiaoClick(Sender: TObject);
var
  vAberturaRegiao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger > 0))then
      Exit;
    vAberturaRegiao.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger;
    try
      frmManRegiao := TfrmManRegiao.Create(Self, 'A', vAberturaRegiao);
      frmManRegiao.ShowModal;
    finally
      frmManRegiao.Release;
    end;
  finally
    dbedtCLI_REGIAO.SetFocus;
  end;
end;

procedure TFrmManCliente.btnExportarClick(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManClienteExportar, FrmManClienteExportar);
    FrmManClienteExportar.ShowModal;
  finally
    FrmManClienteExportar.Release;
  end;
end;

procedure TFrmManCliente.btnIncluirPecaClick(Sender: TObject);
begin
  inherited;
  vAcaoPeca := 'I';
  AbrirFormularioManutencaoPeca;
end;

procedure TFrmManCliente.btnImpirmirClick(Sender: TObject);
begin
  inherited;
  try
    DMCliente.frxREL_PROD_LICITACAO.variables['vDescFiltros']     := QuotedStr('Cliente: ' + DMCliente.fdqryLISTA_CLIENTECLI_RSOCIAL_NOME.AsString);
    DMCliente.frxREL_PROD_LICITACAO.variables['vNomeEmpresa']     := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                                     TGlobal.GetInstance.EmpEndereco + sLineBreak +
                                                                     TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                     '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                     '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
    DMCliente.frxREL_PROD_LICITACAO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManCliente.btnImprimirItensClick(Sender: TObject);
begin
  inherited;
  try
    //Abrir query configuração
    UClassCliente.AbrirQueryConf;
    if DMCliente.fdqryCLIENTE_CONFIGCLIC_TIPO_IMPRESSAO.AsString = 'R' then
    begin
      if (PodeImprimir = True) then
      begin
        if (UClassCliente.SelecionaItensComprasRecebimentos(DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger) > 0) then
          UClassCliente.ImprimirRecebimentoClienteItens(DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger);
      end;
    end
    else
    begin
      if (UClassCliente.SelecionaItensComprasRecebimentos(DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger) > 0) then
        UClassCliente.ImprimirRecebimentoClienteItensFast();
    end;
  finally
    DMCliente.fdqryIMPRIMIR_RECEBIMENTO.Close;
  end;
end;

procedure TFrmManCliente.btnImprimirRecClick(Sender: TObject);
begin
  inherited;
  try
    //Abrir query configuração
    UClassCliente.AbrirQueryConf;
    if DMCliente.fdqryCLIENTE_CONFIGCLIC_TIPO_IMPRESSAO.AsString = 'R' then
    begin
      if (PodeImprimir = True) then
        UClassCliente.ImprimirRecebimentoCliente(DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger);
    end
    else
      UClassCliente.ImprimirRecebimentoClienteFast(DMCliente.fdqryLISTA_CLIENTECLI_ID.AsInteger);
  finally
    DMCliente.fdqryIMPRIMIR_RECEBIMENTO.Close;
  end;

end;

procedure TFrmManCliente.btnIncluirContatoClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  vAberturaCliente.pInteger02 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
  vAberturaCliente.pInteger03 := 0;
  try
    FrmManContato := TFrmManContato.Create(Self, 'I', vAberturaCliente);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  DMCliente.fdqryLISTA_CONTATO.Refresh;
  UClassContato.AbrirQueryLookup;
  UClassCidade.AbrirQueryLista;
end;

procedure TFrmManCliente.btnIncluirMarcaClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    frmManClienteGrupo := TfrmManClienteGrupo.Create(Self, 'I', vAberturaLigacao);
    frmManClienteGrupo.ShowModal;
  finally
    frmManClienteGrupo.Release;
  end;
  // Refresh Grupo Incluído ficar Acessivel no Produto
  DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO.Refresh;
end;

procedure TFrmManCliente.btnIncluirProdLicitacaoClick(Sender: TObject);
begin
  inherited;
  vAcaoLicitacao := 'I';
  AbrirFormularioManutencaoProdPrecoLicitacao;
end;

procedure TFrmManCliente.btnIncluirRegiaoClick(Sender: TObject);
var
  vAberturaRegiao: TParametro;
begin
  inherited;
  vAberturaRegiao.pInteger01 := 0;
  try
    frmManRegiao := TfrmManRegiao.Create(Self, 'I', vAberturaRegiao);
    frmManRegiao.ShowModal;
  finally
    frmManRegiao.Release;
  end;
end;

procedure TFrmManCliente.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.MarcarRecebimentos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.btnVisualizarPecaClick(Sender: TObject);
begin
  inherited;
  vAcaoPeca := 'V';
  AbrirFormularioManutencaoPeca;
end;

procedure TFrmManCliente.btnVisualizarContatoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMCliente.fdqryLISTA_CONTATO.RecordCount = 0) then
      Exit;
    ParametroAbertura.pInteger01 := DMCliente.fdqryLISTA_CONTATOCON_ID.AsInteger;
    FrmManContato := TFrmManContato.Create(Self, 'V', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  DMCliente.fdqryLISTA_CONTATO.Refresh;
end;

procedure TFrmManCliente.btnVisualizarProdLicitacaoClick(Sender: TObject);
begin
  inherited;
  vAcaoLicitacao := 'V';
  AbrirFormularioManutencaoProdPrecoLicitacao;
end;

procedure TFrmManCliente.CalcularTotalChequesAbertos;
var
  registro: TBookmark;
  vChequeRecebido, vCheque1Devolucao, vCheque2Devolucao, vTotalCheque: Currency;
begin
  vChequeRecebido := 0;
  vCheque1Devolucao := 0;
  vCheque2Devolucao := 0;
  vTotalCheque := 0;
  // Percorre Recebimentos Baixados e Calcula totais apenas se Query estiver ativa
  if (DMCliente.fdqryLISTA_CHEQUE_ABERTO.Active) then
  begin
    registro := DMCliente.fdqryLISTA_CHEQUE_ABERTO.GetBookmark;
    DMCliente.fdqryLISTA_CHEQUE_ABERTO.DisableControls;
    DMCliente.fdqryLISTA_CHEQUE_ABERTO.First;

    while not(DMCliente.fdqryLISTA_CHEQUE_ABERTO.Eof) do
    begin
      // Se for CR
      if (DMCliente.fdqryLISTA_CHEQUE_ABERTOCHR_SITUACAO.AsString = 'CR') then
        vChequeRecebido := (vChequeRecebido + DMCliente.fdqryLISTA_CHEQUE_ABERTOCHR_VALOR_CHEQUE.AsFloat)
      else // Se For C1
      if (DMCliente.fdqryLISTA_CHEQUE_ABERTOCHR_SITUACAO.AsString = 'C1') then
        vCheque1Devolucao := (vCheque1Devolucao + DMCliente.fdqryLISTA_CHEQUE_ABERTOCHR_VALOR_CHEQUE.AsFloat)
      else // Se For C2
      if (DMCliente.fdqryLISTA_CHEQUE_ABERTOCHR_SITUACAO.AsString = 'C2') then
        vCheque2Devolucao := (vCheque2Devolucao + DMCliente.fdqryLISTA_CHEQUE_ABERTOCHR_VALOR_CHEQUE.AsFloat);

      DMCliente.fdqryLISTA_CHEQUE_ABERTO.Next;
    end;
    DMCliente.fdqryLISTA_CHEQUE_ABERTO.EnableControls;
    if (Registro <> nil) and (DMCliente.fdqryLISTA_CHEQUE_ABERTO.RecordCount > 0) then
    begin
      DMCliente.fdqryLISTA_CHEQUE_ABERTO.GotoBookmark(Registro);
      DMCliente.fdqryLISTA_CHEQUE_ABERTO.FreeBookmark(Registro);
    end;

    // Total Cheque = (Cheque ecebido + Cheque 1 Devolução + Cheque 2 Devolução)
    vTotalCheque := (vChequeRecebido + vCheque1Devolucao + vCheque2Devolucao );
  end;
  edtChequeRecebido.Value   := vChequeRecebido;
  edtCheque1Devolucao.Value    := vCheque1Devolucao;
  edtCheque2Devolucao.Value  := vCheque2Devolucao;
  edtTotalChequeAberto.Value    := vTotalCheque;
end;

procedure TFrmManCliente.CalcularTotalChequesBaixados;
var
  registro: TBookmark;
  vChequeDepositado, vChequePassado, vChequeInadiplente, vTotalCheque: Currency;
begin
  vChequeDepositado := 0;
  vChequePassado := 0;
  vChequeInadiplente := 0;
  vTotalCheque := 0;
  // Percorre Recebimentos Baixados e Calcula totais apenas se Query estiver ativa
  if (DMCliente.fdqryLISTA_CHEQUE_BAIXADO.Active) then
  begin
    registro := DMCliente.fdqryLISTA_CHEQUE_BAIXADO.GetBookmark;
    DMCliente.fdqryLISTA_CHEQUE_BAIXADO.DisableControls;
    DMCliente.fdqryLISTA_CHEQUE_BAIXADO.First;

    while not(DMCliente.fdqryLISTA_CHEQUE_BAIXADO.Eof) do
    begin
      // Se for CD
      if (DMCliente.fdqryLISTA_CHEQUE_BAIXADOCHR_SITUACAO.AsString = 'CD') then
        vChequeDepositado := (vChequeDepositado + DMCliente.fdqryLISTA_CHEQUE_BAIXADOCHR_VALOR_CHEQUE.AsFloat)
      else // Se For CP
      if (DMCliente.fdqryLISTA_CHEQUE_BAIXADOCHR_SITUACAO.AsString = 'CP') then
        vChequePassado := (vChequePassado + DMCliente.fdqryLISTA_CHEQUE_BAIXADOCHR_VALOR_CHEQUE.AsFloat)
      else // Se For CI
      if (DMCliente.fdqryLISTA_CHEQUE_BAIXADOCHR_SITUACAO.AsString = 'CI') then
        vChequeInadiplente := (vChequeInadiplente + DMCliente.fdqryLISTA_CHEQUE_BAIXADOCHR_VALOR_CHEQUE.AsFloat);

      DMCliente.fdqryLISTA_CHEQUE_BAIXADO.Next;
    end;
    DMCliente.fdqryLISTA_CHEQUE_BAIXADO.EnableControls;
    if (Registro <> nil) and (DMCliente.fdqryLISTA_CHEQUE_BAIXADO.RecordCount > 0) then
    begin
      DMCliente.fdqryLISTA_CHEQUE_BAIXADO.GotoBookmark(Registro);
      DMCliente.fdqryLISTA_CHEQUE_BAIXADO.FreeBookmark(Registro);
    end;

    // Total Cheque = (Cheque ecebido + Cheque 1 Devolução + Cheque 2 Devolução)
    vTotalCheque := (vChequeDepositado + vChequePassado );
  end;
  edtChequeDepositado.Value   := vChequeDepositado;
  edtChequePassado.Value      := vChequePassado;
  edtChequeInadiplente.Value  := vChequeInadiplente;
  edtTotalChequeBaixado.Value := vTotalCheque;
end;

procedure TFrmManCliente.CalcularTotalRecebimentosAbertos;
var
  registro: TBookmark;
  vValorDebito, vValorCredito, vValorJuros, vValorTotal: Currency;
begin
  vValorDebito := 0;
  vValorCredito := 0;
  vValorJuros := 0;
  vValorTotal := 0;
  // Percorre Recebimentos Abertos e Calcula totais apenas se Query estiver ativa
  if (DMCliente.fdqryLISTA_REC_ABERTO.Active) then
  begin
    //  Recebimentos Abertos
    registro := DMCliente.fdqryLISTA_REC_ABERTO.GetBookmark;
    DMCliente.fdqryLISTA_REC_ABERTO.DisableControls;
    DMCliente.fdqryLISTA_REC_ABERTO.First;

    while not(DMCliente.fdqryLISTA_REC_ABERTO.Eof) do
    begin
      // Se for Debito
      if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'DP') then
      begin
        if (DMCliente.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') then
        begin
          vValorDebito := (vValorDebito + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat - DMCliente.fdqryLISTA_REC_ABERTOVALOR_JUROS.AsFloat);
          vValorJuros := (vValorJuros + DMCliente.fdqryLISTA_REC_ABERTOVALOR_JUROS.AsFloat)
        end
        else
          vValorDebito := (vValorDebito + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat);
      end
      else // Se For Juros
      if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'JR') then
        vValorJuros := (vValorJuros + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat)
      else // Se For Crédito
      if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'CR') then
        vValorCredito := (vValorCredito + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat);

      DMCliente.fdqryLISTA_REC_ABERTO.Next;
    end;
    DMCliente.fdqryLISTA_REC_ABERTO.EnableControls;
    if (Registro <> nil) and (DMCliente.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
      DMCliente.fdqryLISTA_REC_ABERTO.GotoBookmark(Registro);
      DMCliente.fdqryLISTA_REC_ABERTO.FreeBookmark(Registro);
    end;

    // Total Recebido = (Debito + Juros - Crédito)
    vValorTotal := (vValorDebito + vValorJuros - vValorCredito);
  end;
  edtRecAbertoDebito.Value   := vValorDebito;
  edtRecAbertoJuros.Value    := vValorJuros;
  edtRecAbertoCredito.Value  := vValorCredito;
  edtRecAbertoTotal.Value    := vValorTotal;
end;

procedure TFrmManCliente.CalcularTotalRecebimentosBaixados;
var
  registro: TBookmark;
  vValorDebito, vValorCredito, vValorJuros, vValorTotal: Currency;
begin
  vValorDebito := 0;
  vValorCredito := 0;
  vValorJuros := 0;
  vValorTotal := 0;
  // Percorre Recebimentos Baixados e Calcula totais apenas se Query estiver ativa
  if (DMCliente.fdqryLISTA_REC_BAIXADO.Active) then
  begin
    registro := DMCliente.fdqryLISTA_REC_BAIXADO.GetBookmark;
    DMCliente.fdqryLISTA_REC_BAIXADO.DisableControls;
    DMCliente.fdqryLISTA_REC_BAIXADO.First;

    while not(DMCliente.fdqryLISTA_REC_BAIXADO.Eof) do
    begin
      // Se for Debito
      if (DMCliente.fdqryLISTA_REC_BAIXADOREC_TIPO.AsString = 'DP') then
      begin
        vValorDebito := (vValorDebito + DMCliente.fdqryLISTA_REC_BAIXADOVALOR_PAGO.AsFloat - DMCliente.fdqryLISTA_REC_BAIXADOREC_VALOR_JUROS.AsFloat);
        vValorJuros := (vValorJuros + DMCliente.fdqryLISTA_REC_BAIXADOREC_VALOR_JUROS.AsFloat);
      end
      else // Se For Juros
      if (DMCliente.fdqryLISTA_REC_BAIXADOREC_TIPO.AsString = 'JR') then
        vValorJuros := (vValorJuros + DMCliente.fdqryLISTA_REC_BAIXADOVALOR_PAGO.AsFloat)
      else // Se For Crédito
      if (DMCliente.fdqryLISTA_REC_BAIXADOREC_TIPO.AsString = 'CR') then
        vValorCredito := (vValorCredito + DMCliente.fdqryLISTA_REC_BAIXADOVALOR_PAGO.AsFloat);

      DMCliente.fdqryLISTA_REC_BAIXADO.Next;
    end;
    DMCliente.fdqryLISTA_REC_BAIXADO.EnableControls;
    if (Registro <> nil) and (DMCliente.fdqryLISTA_REC_BAIXADO.RecordCount > 0) then
    begin
      DMCliente.fdqryLISTA_REC_BAIXADO.GotoBookmark(Registro);
      DMCliente.fdqryLISTA_REC_BAIXADO.FreeBookmark(Registro);
    end;

    // Total Recebido = (Debito + Juros )  // Valor de Crédito não entra na conta dos baixados
    vValorTotal := (vValorDebito + vValorJuros );
  end;
  edtRecBaixadoDebito.Value   := vValorDebito;
  edtRecBaixadoJuros.Value    := vValorJuros;
  edtRecBaixadoCredito.Value  := vValorCredito;
  edtRecBaixadoTotal.Value    := vValorTotal;
end;

procedure TFrmManCliente.CarregarClienteGrupo;
var
  vClienteGrupo: TClienteGrupo;
begin
  edtGrupoCliente.Clear;
  if (dbedtCLI_GRUPO.Text = EmptyStr) then
    Exit;
  vClienteGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(dbedtCLI_GRUPO.Text));
  try
    if (vClienteGrupo.CGruId = 0) then
    begin
      edtGrupoCliente.Clear;
      dbedtCLI_GRUPO.Clear;
      dbedtCLI_GRUPO.SetFocus;
      raise Exception.Create('Grupo do Clilente informado não existe.');
    end;
    edtGrupoCliente.Text := vClienteGrupo.CGruDescricao;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TFrmManCliente.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_CEP.AsString = EmptyStr)then
      DMCliente.fdqryTB_CLIENTECLI_CEP.AsString     := vCidade.CidCep;
    // Busca Regiao da cidade se estiver Incluindo ou alterando e Regiao estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger = 0) and (vCidade.CidRegiao > 0) then
      DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger := vCidade.CidRegiao;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMCliente.fdqryTB_CLIENTECLI_CIDADE.Clear;
      dbcbbCLI_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManCliente.CarregarDadosRegiao;
var
  vRegiao: TRegiao;
begin
  edtRegiao.Clear;
  if (dbedtCLI_REGIAO.Text = EmptyStr) Then
    Exit;
  vRegiao := UClassRegiao.RetornaDadosRegiao(DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vRegiao.RegId = 0) then
      begin
        pgcManutencao.ActivePage := tsDadosComerciais;
        DMCliente.fdqryTB_CLIENTECLI_REGIAO.Clear;
        dbedtCLI_REGIAO.SetFocus;
        raise Exception.Create('Região informada não Existe');
      end;
    end;
    dbedtCLI_REGIAO.Text := IntToStr(vRegiao.RegId);
    edtRegiao.Text       := vRegiao.RegDescricao;
  finally
    FreeAndNil(vRegiao);
  end;
end;

procedure TFrmManCliente.CarregarFormaPagamento;
var
  vFormaPagto : TFormaPagto;
begin
  edtFormaPagto.Clear;
  if (dbedtCLI_FORMA_PGTO.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.AsInteger);
  edtFormaPagto.Text := vFormaPagto.FpgDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.Clear;
      dbedtCLI_FORMA_PGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
  end;
end;

procedure TFrmManCliente.CarregarFormaPagamentoTablet;
var
  vFormaPagto : TFormaPagto;
begin
  edtFormaPagtoTablet.Clear;
  if (dbedtCLI_FORMA_PAGTO_TABLET.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.AsInteger);
  edtFormaPagtoTablet.Text := vFormaPagto.FpgDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.Clear;
      dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgExportar <> 'S') then
    begin
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.Clear;
      dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não pode ser exportada para Tablet');
    end;
  end;
end;

procedure TFrmManCliente.CarregarTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  edtDescricaoTabelaPreco.Clear;
  if (dbcbbCLI_TABELA_PRECO.Text = EmptyStr) then
    Exit;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger);
  if (vTabelaPreco.TbpId <> 0)then
    edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao
  else
    edtDescricaoTabelaPreco.Clear;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPreco.TbpId = 0) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.Clear;
      dbcbbCLI_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço informada não existe.');
    end;
    if (vTabelaPreco.TbpStatus = 'I') then
    begin
      DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.Clear;
      dbcbbCLI_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço INATIVA não pode ser informada.');
    end;
  end;
end;

procedure TFrmManCliente.CarregarVendedor;
var
  vVendedor : TVendedor;
begin
  edtNomeVendedor.Clear;
  if (dbedtCLI_VENDEDOR.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.AsInteger);

  try
    if (vVendedor.VdrApelido <> EmptyStr) then
      edtNomeVendedor.Text := vVendedor.VdrApelido
    else
      edtNomeVendedor.Text := vVendedor.VdrRSocialNome;

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vVendedor.VdrId = 0) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.Clear;
        DBEDTCLI_VENDEDOR.SetFocus;
        raise Exception.Create('Vendedor informado não Existe');
      end;
      if (vVendedor.VdrStatus = 'I') then
      begin
        DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.Clear;
        DBEDTCLI_VENDEDOR.SetFocus;
        raise Exception.Create('Vendedor INATIVO não pode ser informado');
      end;
    end;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmManCliente.cxgrdGridDBTableView3Column1PropertiesChange(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManCliente.cxGridDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmnCadastroDBTableView1CHR_DT_VENCIMENTO.Index] < Date)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManCliente.cxGridDBTableView3CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxGridDBTableView3REC_DT_VENCIMENTO.Index] < getDate)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManCliente.cxGridDBTableView3REC_COBRAR_JUROSPropertiesChange(
  Sender: TObject);
begin
  inherited;
  DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
  TotalizarSelecao;
end;

procedure TFrmManCliente.cxGridDBTableView3REC_VALOR_ACRESCIMOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
end;

procedure TFrmManCliente.cxGridDBTableView3REC_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
end;

procedure TFrmManCliente.dbcbbCLI_AJUSTARChange(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_AJUSTAR.AsString = 'N') then
  begin
    DMCliente.fdqryTB_CLIENTECLI_AJUSTE.AsCurrency := 100;
    dbedtCLI_AJUSTE.Enabled := False;
  end
  else
  begin
    dbedtCLI_AJUSTE.Enabled := True;
  end;
end;

procedure TFrmManCliente.dbcbbCLI_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
    CarregarDadosRegiao();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbcbbCLI_ESPECIALExit(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_ESPECIAL.AsString = 'N') then
  begin
    DMCliente.fdqryTB_CLIENTECLI_ESP_PERCENTUAL_DESCONTO.AsCurrency := 0;
    dbedtCLI_ESP_PERCENTUAL_DESCONTO.Enabled := False;
  end
  else
  begin
    Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
    try
      if (FrmManLiberacaoSenha.ShowModal = mrOk) then
      begin
        dbedtCLI_ESP_PERCENTUAL_DESCONTO.Enabled := True;
        ////DMCliente.fdqryTB_CLIENTECLI_ESP_PERCENTUAL_DESCONTO.AsCurrency := 10.7;
        dbedtCLI_ESP_PERCENTUAL_DESCONTO.SetFocus;
      end
      else
      begin
        DMCliente.fdqryTB_CLIENTECLI_ESPECIAL.AsString := 'N';
        DMCliente.fdqryTB_CLIENTECLI_ESP_PERCENTUAL_DESCONTO.AsCurrency := 0;
        dbedtCLI_ESP_PERCENTUAL_DESCONTO.Enabled := False;
      end;
    finally
      FreeAndNil(FrmManLiberacaoSenha);
    end;
  end;
end;

procedure TFrmManCliente.dbcbbCLI_GRUPOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPO, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsInteger := DMClienteGrupo.fdqryLISTA_CLIENTE_GRUPOCLIG_ID.AsInteger;
        CarregarClienteGrupo;
        dbedtCLI_GRUPO.SetFocus;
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

procedure TFrmManCliente.dbcbbCLI_GRUPOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbcbbCLI_GRUPOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_GRUPO.text = EmptyStr) then
    dbcbbCLI_GRUPOButtonClick(self);
end;

procedure TFrmManCliente.dbcbbCLI_TABELA_PRECOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
        CarregarTabelaPreco;
        dbcbbCLI_TABELA_PRECO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassTabelaPreco.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbcbbCLI_TABELA_PRECOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbcbbCLI_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbcbbCLI_TABELA_PRECO.text = EmptyStr) then
    dbcbbCLI_TABELA_PRECOButtonClick(self);
end;

procedure TFrmManCliente.dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000\-00;0;_'
  else
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManCliente.dbedtCLI_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_CNPJ_CPFKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_FANTASIA_APELIDOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_PORCENTAGEM_MENSALIDADEEnter(Sender: TObject);
begin
  inherited;
  vPerAnterior := DMCliente.fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE.AsCurrency;
end;

procedure TFrmManCliente.dbedtCLI_PORCENTAGEM_MENSALIDADEExit(Sender: TObject);
begin
  inherited;
  if (vPerAnterior <> DMCliente.fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE.AsCurrency) then
  begin
    if (DMCliente.fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE.AsCurrency > 0) then
      DMCliente.fdqryTB_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency := TGlobal.GetInstance.Arredondar((TGlobal.GetInstance.EmpVlrSalarioMinimo * DMCliente.fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE.AsCurrency) / 100, 2)
    else
      DMCliente.fdqryTB_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency := 0;
  end;
end;

procedure TFrmManCliente.dbedtCLI_REGIAOButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      FrmPesquisar := TFrmPesquisar.Create(Self, DMRegiao.fdqryPESQUISA_REGIAO, 740, 500);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Região';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger := DMRegiao.fdqryPESQUISA_REGIAOREG_ID.AsInteger;
        CarregarDadosRegiao;
        dbedtCLI_REGIAO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      DMRegiao.fdqryPESQUISA_REGIAO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_REGIAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegiao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_REGIAOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_REGIAO.text = EmptyStr) then
    dbedtCLI_REGIAOButtonClick(self);
end;

procedure TFrmManCliente.dbedtCLI_RSOCIAL_NOMEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_VALOR_MENSALIDADEEnter(Sender: TObject);
begin
  inherited;
  vVlrAnterior := DMCliente.fdqryTB_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency;
end;

procedure TFrmManCliente.dbedtCLI_VALOR_MENSALIDADEExit(Sender: TObject);
begin
  inherited;
  if (vVlrAnterior <> DMCliente.fdqryTB_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency) then
  begin
    if (DMCliente.fdqryTB_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency > 0) then
      DMCliente.fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE.AsCurrency := ((DMCliente.fdqryTB_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency / TGlobal.GetInstance.EmpVlrSalarioMinimo) * 100)
    else
      DMCliente.fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE.AsCurrency := 0;
  end;
end;

procedure TFrmManCliente.dbedtCLI_VENDEDORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarVendedor;
        DBEDTCLI_VENDEDOR.SetFocus;
      end
      else
        DBEDTCLI_VENDEDOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_VENDEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_VENDEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (DBEDTCLI_VENDEDOR.text = EmptyStr) then
    DBEDTCLI_VENDEDORButtonClick(self);
end;

procedure TFrmManCliente.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwRecBx.ViewData.Expand(True);
end;

procedure TFrmManCliente.dbedtCLI_FORMA_PAGTO_TABLETButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.AsInteger := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsInteger;
        CarregarFormaPagamentoTablet;
      end
      else
         dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_FORMA_PAGTO_TABLETExit(Sender: TObject);
begin
  inherited;
  try
    CarregarFormaPagamentoTablet;
    if (vStatusForma = 'I') then
    begin
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.Clear;
      dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
      raise Exception.Create('Forma de Pagamento do tablet INATIVA não pode ser informada na Nota Fiscal.');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_FORMA_PAGTO_TABLETKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_FORMA_PAGTO_TABLET.text = EmptyStr) then
    dbedtCLI_FORMA_PAGTO_TABLETButtonClick(self);
end;

procedure TFrmManCliente.dbedtCLI_FORMA_PGTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.AsInteger := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsInteger;
        CarregarFormaPagamento;
      end
      else
         dbedtCLI_FORMA_PGTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_FORMA_PGTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarFormaPagamento;
    if (vStatusForma = 'I') then
    begin
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.Clear;
      dbedtCLI_FORMA_PGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Nota Fiscal.');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_FORMA_PGTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_FORMA_PGTO.text = EmptyStr) then
    dbedtCLI_FORMA_PGTOButtonClick(self);
end;

procedure TFrmManCliente.dbedtCLI_LIMITE_CREDITOExit(Sender: TObject);
begin
  inherited;
  if (Acao = 'A') then
  begin
    DMCliente.fdqryTB_CLIENTE.Refresh;
    DMCliente.fdqryTB_CLIENTE.Edit;
  end;
end;

procedure TFrmManCliente.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwRecBx.ViewData.Collapse(True);
end;

procedure TFrmManCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManCliente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsContatos) then
  begin
    if (Key = VK_F2) and (btnIncluirContato.Enabled) then
      btnIncluirContato.Click
    else
    if (Key = VK_F3) and (btnAlterarContato.Enabled)then
      btnAlterarContato.Click
    else
    if (Key = VK_F4) and (btnVisualizarContato.Enabled) then
      btnVisualizarContato.Click
    else
    if (Key = VK_F10) and (btnExcluirContato.Enabled) then
      btnExcluirContato.Click;
  end;

  if (pgcDadosComerciais.ActivePage = tsPrecoExclusivo) then
  begin
    if (Key = VK_F2) and (btnIncluirProdLicitacao.Enabled) then
      btnIncluirProdLicitacao.Click
    else
    if (Key = VK_F3) and (btnAlterarProdLicitacao.Enabled)then
      btnAlterarProdLicitacao.Click
    else
    if (Key = VK_F4) and (btnVisualizarProdLicitacao.Enabled) then
      btnVisualizarProdLicitacao.Click
    else
    if (Key = VK_F10) and (btnExcluirProdLicitacao.Enabled) then
      btnExcluirProdLicitacao.Click;
  end;

  if (pgcDadosComerciais.ActivePage = tsPecasCliente) then
  begin
    if (Key = VK_F2) and (btnIncluirPeca.Enabled) then
      btnIncluirPeca.Click
    else
    if (Key = VK_F3) and (btnAlterarPeca.Enabled)then
      btnAlterarPeca.Click
    else
    if (Key = VK_F4) and (btnVisualizarPeca.Enabled) then
      btnVisualizarPeca.Click
    else
    if (Key = VK_F10) and (btnExcluirPeca.Enabled) then
      btnExcluirPeca.Click;
  end;

  if (pgcDadosComerciais.ActivePage = tsFinanceiro) then
  begin
    if (Key = VK_F7) and (btnBorderoRec.Enabled) then
      btnBorderoRec.Click
    else
    if (Key = VK_F8) and (btnImprimirRec.Enabled) then
      btnImprimirRec.Click;
  end;
end;

procedure TFrmManCliente.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Cliente';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CLIENTE', 'cli_empresa');

    UClassCliente.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbCLI_TIPO_PESSOA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TFrmManCliente.jvbtbtn1Click(Sender: TObject);
begin
  inherited;
  UClassCliente.ImprimirRecebimentoClienteItens(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
end;

procedure TFrmManCliente.pgcDadosComerciaisChange(Sender: TObject);
begin
  inherited;
  if (pgcDadosComerciais.ActivePage = tsPrecoExclusivo) then
  begin
    AbrirQueryListaProdPrecoLicitacao(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
    cxgrdProdutoCores.SetFocus;
  end
  else
  if (pgcDadosComerciais.ActivePage = tsPecasCliente) then
  begin
    AbrirQueryListaPecas(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
    cxgrdPecaCliente.SetFocus;
  end;
end;

procedure TFrmManCliente.pgcFinanceiroChange(Sender: TObject);
begin
  inherited;
  // se acessar a Aba de Recebimentos Baixados e Query ainda não estiver aberta abre a query
  if (pgcFinanceiro.ActivePage = tsRecebimentosAbertos) and not(DMCliente.fdqryLISTA_REC_ABERTO.active) then
  begin
    UClassCliente.AbrirQueryRecebimentosAbertos(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
    CalcularTotalRecebimentosAbertos;
    TotalizarSelecao;
  end;
  if (pgcFinanceiro.ActivePage = tsRecebimentosBaixados) and not(DMCliente.fdqryLISTA_REC_BAIXADO.Active) then
  begin
    UClassCliente.AbrirQueryRecebimentosBaixados(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
    CalcularTotalRecebimentosBaixados;
  end
  else
  if (pgcFinanceiro.ActivePage = tsChequesAbertos) and not(DMCliente.fdqryLISTA_CHEQUE_ABERTO.Active) then
  begin
    UClassCliente.AbrirQueryChequesAbertos(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
    CalcularTotalChequesAbertos;
  end
  else
  if (pgcFinanceiro.ActivePage = tsChequesBaixados) and not(DMCliente.fdqryLISTA_CHEQUE_BAIXADO.Active) then
  begin
    UClassCliente.AbrirQueryChequesBaixados(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
    CalcularTotalChequesBaixados;
  end;
end;

procedure TFrmManCliente.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage <> tsDadosPrincipais) and
     (pgcManutencao.ActivePage <> tsDadosComerciais)
  then
    btnExportar.Visible := False
  else
  begin
    if (Acao <> 'I') and (Acao <> 'A') then
      btnExportar.Visible := True;
  end;

  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CLIENTE', DMCliente.fdqryTB_CLIENTECLI_ID.AsString, DMCliente.fdtrnsCliente);
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    //Configuro permissão para o recebimento
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Bordero_Recebimento');
    btnBorderoRec.Enabled := (Permissao.pAlterar = 'S') or (Permissao.pIncluir = 'S');
    btnImprimirRec.Enabled := (Permissao.pAlterar = 'S') or (Permissao.pIncluir = 'S');
    cxgrdGridDBTableViewSelecionado.Options.Editing := (Permissao.pAlterar = 'S') or (Permissao.pIncluir = 'S');
    grpMarcar.Enabled := (Permissao.pAlterar = 'S') or (Permissao.pIncluir = 'S');
    //******************************************************************************************************************************
    if (tsRecebimentosAbertos.TabVisible) then
      pgcFinanceiro.ActivePage := tsRecebimentosAbertos
    else
    if (tsRecebimentosBaixados.TabVisible) then
      pgcFinanceiro.ActivePage := tsRecebimentosBaixados
    else
    if (tsChequesAbertos.TabVisible) then
      pgcFinanceiro.ActivePage := tsChequesAbertos
    else
    if (tsChequesBaixados.TabVisible) then
      pgcFinanceiro.ActivePage := tsChequesBaixados;

    pgcFinanceiroChange(sender);
  end
  else
  if (pgcManutencao.ActivePage = tsDadosComerciais) then
  begin
    pgcDadosComerciais.ActivePage := tsDadosGerais;
  end
  else
  if (pgcManutencao.ActivePage = tsContatos) then
  begin
    // Abrir Query Contatos
    UClassCliente.AbrirQueryContato(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsProdutosVendidos) then
  begin
    // Abrir Query Contatos
    //UClassCliente.AbrirQueryProdutosVendidos(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
  end
end;

procedure TFrmManCliente.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado, qtSel: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMCliente.fdqryLISTA_REC_ABERTO.Active) then
    Exit;
  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtRecSelecionado := 0;
  qtJurosSelecionado := 0;
  qtSel := 0;
  vlCredSelecionado := 0;
  vlRecSelecionado := 0;
  vlJurosSelecionado := 0;
  reg := DMCliente.fdqryLISTA_REC_ABERTO.GetBookmark;
  DMCliente.fdqryLISTA_REC_ABERTO.DisableControls;
  try
    DMCliente.fdqryLISTA_REC_ABERTO.First;
    while (not (DMCliente.fdqryLISTA_REC_ABERTO.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMCliente.fdqryLISTA_REC_ABERTOREC_SELECIONADO.AsString = 'S') then
      begin
        if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'CR') then
        begin
          inc(qtCredSelecionado);
          vlCredSelecionado := vlCredSelecionado + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;
        end
        else
        if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'DP') then
        begin
          if (DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat > (DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0))) then
          begin
            inc(qtRecSelecionado);
            if (DMCliente.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') then
              vlRecSelecionado := vlRecSelecionado + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat - DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat - TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0)
            else
              vlRecSelecionado := vlRecSelecionado + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;

            if (DMCliente.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') and (DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat +  TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0) > 0) then
            begin
              inc(qtJurosSelecionado);
              vlJurosSelecionado := vlJurosSelecionado + DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0);
            end
          end
          else
          begin
            inc(qtJurosSelecionado);
            vlJurosSelecionado := vlJurosSelecionado + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;
          end;
        end
        else
        if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMCliente.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat;
        end;
        inc(qtSel);
      end;

      DMCliente.fdqryLISTA_REC_ABERTO.Next;
    end;
  finally
    if (reg <> nil) and (DMCliente.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
       DMCliente.fdqryLISTA_REC_ABERTO.GotoBookmark(reg);
       DMCliente.fdqryLISTA_REC_ABERTO.FreeBookmark(reg);
    end;
    DMCliente.fdqryLISTA_REC_ABERTO.EnableControls;
  end;

  // Atualizar Labels
  edtTotalSelecionado.Text := FormatFloat('#,###,##0.00', vlRecSelecionado);
end;

function TFrmManCliente.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString <> 'I') then
  begin

    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString <> 'C') then
    begin
      if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') or (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
      begin
        if UClassCliente.ExisteCNPJCPF(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger, DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString) then
        begin
          mensagem := TGlobal.GetInstance.iif(DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ';
          pgcManutencao.ActivePage := tsDadosPrincipais;
          DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.Clear;
          dbmskCLI_CNPJ_CPF.SetFocus;
          Result := False;
          Exit;
        end;
      end;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL / NOME', dbedtCLI_RSOCIAL_NOME.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtCLI_RSOCIAL_NOME.SetFocus;
      Result := False;
      Exit;
    end;

    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString <> 'C') then
    begin
      // Validar CNPJ
      if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
      begin
        if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.Clear;
          dbmskCLI_CNPJ_CPF.SetFocus;
           Result := False;
          Exit;
        end;

       // Validar IE
        if  not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',lbUF.Caption , dbedtCLI_IE_RG.text)) then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          dbedtCLI_IE_RG.SetFocus;
          Result := false;
         Exit;
        end;
      end
      else
      if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
      begin
        if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.Clear;
          dbmskCLI_CNPJ_CPF.SetFocus;
           Result := False;
          Exit;
        end;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtCLI_ENDERECO.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtCLI_ENDERECO.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtCLI_NUMERO.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtCLI_NUMERO.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtCLI_BAIRRO.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtCLI_BAIRRO.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbCLI_CIDADE.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbcbbCLI_CIDADE.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbmskCLI_CEP.SetFocus;
        Result := False;
        Exit;
      end;
      // Validar Cep
      if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbmskCLI_CEP.SetFocus;
        Result := false;
        Exit;
      end;
    end;
                                      // Validar Vendedor

  //    pgcManutencao.ActivePage := tsDadosPrincipais;
  //    DBEDTCLI_VENDEDOR.SetFocus;
  //    Result := false;
  //    Exit;

  //  else
  //    DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.AsString := DBEDTCLI_VENDEDOR.Text;

    if (DMCliente.fdqryTB_CLIENTECLI_ALTERAR_FORMA_PAGTO.AsString = 'N') then
    begin
      if not(DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.AsInteger > 0) then
      begin
        mensagem := 'Cliente não pode ter Formas de Pagamentos Alteradas, informe Formas de Pagto!';
        pgcManutencao.ActivePage := tsDadosComerciais;
        dbedtCLI_FORMA_PGTO.SetFocus;
        Result := False;
        Exit;
      end;
      if not(DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.AsInteger > 0) then
      begin
        mensagem := 'Cliente não pode ter Formas de Pagamentos Alteradas, informe Formas de Pagto!';
        pgcManutencao.ActivePage := tsDadosComerciais;
        dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
        Result := False;
        Exit;
      end;
    end;
    Result := True;
  end
  else
    Result := True;
end;

function TFrmManCliente.PodeImprimir(): Boolean;
begin
  Result := False;
  TGlobal.GetInstance.PosPrinterLerImpPadrao;
  if TGlobal.GetInstance.ImpModeloPosPrinter > 0 then
  begin
    if DMCliente.fdqryCLIENTE_CONFIGCLIC_MOSTRAR_IMP.AsString = 'S' then
    begin
      Application.CreateForm(TfrmManImpressorasSistema, frmManImpressorasSistema);
      if (frmManImpressorasSistema.ShowModal = mrOk) then
        Result := True;
    end
    else
      Result := True;
  end
  else
  begin
    //Configuração pos printer
    Application.CreateForm(TfrmManImpressorasSistema, frmManImpressorasSistema);
    if (frmManImpressorasSistema.ShowModal = mrOk) then
      Result := True;
  end;
end;

end.
