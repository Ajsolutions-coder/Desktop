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
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, UDMBase,
  UClassTransportador, UDMTransportador, UManVendedor, UManTabelaPreco,
  UManFormaPagto, UManTransportador, UDMEndereco, UManEndereco, UClassEndereco,
  UManClienteLimite;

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
    pnlCupons: TPanel;
    cxGridDBTableView3REC_DT_VENCIMENTO: TcxGridDBColumn;
    GroupBox2: TGroupBox;
    dbmmoCLI_MENSAGEM_ALERTA: TcxDBMemo;
    dbmskCLI_CNPJ_CPF: TcxDBMaskEdit;
    pnlDireita: TPanel;
    grpParcelas: TGroupBox;
    pnlGerarParcela: TPanel;
    Label31: TLabel;
    Label32: TLabel;
    btnGerarParcelas: TBitBtn;
    edtIntervaloDias: TJvCalcEdit;
    dbedtCLI_NR_PARCELAS: TJvDBCalcEdit;
    cxgrdParcelas: TcxGrid;
    cxgrdParcelasDBTableView1: TcxGridDBTableView;
    cxgrdParcelasDBTableView1CLIP_SEQUENCIA: TcxGridDBColumn;
    cxgrdParcelasDBTableView1CLIP_DIAS: TcxGridDBColumn;
    cxgrdParcelasLevel1: TcxGridLevel;
    grpTributos: TGroupBox;
    dbchkCLI_TRIBUTA_ICMS: TcxDBCheckBox;
    dbchkCLI_TRIBUTA_IPI: TcxDBCheckBox;
    dbchkCLI_AJUSTAR: TcxDBCheckBox;
    dbchkCLI_PERMITE_DESCONTO: TcxDBCheckBox;
    dbchkCLI_ALTERAR_FORMA_PAGTO: TcxDBCheckBox;
    pnlClient: TPanel;
    grpDiversos: TGroupBox;
    lbl40: TLabel;
    lbl52: TLabel;
    lbl55: TLabel;
    lbl59: TLabel;
    Label30: TLabel;
    btnIncluirRegiao: TSpeedButton;
    btnExcluirRegiao: TSpeedButton;
    Label28: TLabel;
    btnIncluirGrupo: TSpeedButton;
    btnAlterarGrupo: TSpeedButton;
    Label23: TLabel;
    lbl50: TLabel;
    lbl54: TLabel;
    Label24: TLabel;
    btnIncluirTransportador: TSpeedButton;
    btnAlterarTransportador: TSpeedButton;
    dbedtCLI_VENDEDOR: TJvDBComboEdit;
    edtNomeVendedor: TcxTextEdit;
    dbedtCLI_FORMA_PGTO: TJvDBComboEdit;
    edtFormaPagto: TcxTextEdit;
    dbedtCLI_FORMA_PAGTO_TABLET: TJvDBComboEdit;
    edtFormaPagtoTablet: TcxTextEdit;
    dbedtCLI_TABELA_PRECO: TJvDBComboEdit;
    edtDescricaoTabelaPreco: TcxTextEdit;
    dbcbbCLI_PRECO_VENDA_CUSTO: TJvDBComboBox;
    dbedtCLI_REGIAO: TJvDBComboEdit;
    edtRegiao: TcxTextEdit;
    dbedtCLI_GRUPO: TJvDBComboEdit;
    edtGrupoCliente: TcxTextEdit;
    dbedtCLI_AJUSTE: TJvDBCalcEdit;
    dbcbbCLI_REGIME: TJvDBComboBox;
    dbedtCLI_TRANSPORTADOR: TJvDBComboEdit;
    edtTransportador: TcxTextEdit;
    GroupBox5: TGroupBox;
    Label75: TLabel;
    Label76: TLabel;
    edtDescEstDep: TcxTextEdit;
    dbedtCLI_PLANO_CONTAS: TJvDBComboEdit;
    edtContaEstDep: TcxTextEdit;
    btnIncluirTabelaPreco: TSpeedButton;
    btnAlterarTabelaPreco: TSpeedButton;
    btnAlterarVendedor: TSpeedButton;
    btnIncluirVendedor: TSpeedButton;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    btnIncluirFormaPagtoTablet: TSpeedButton;
    btnAlterarFormaPadtoTablet: TSpeedButton;
    GroupBox1: TGroupBox;
    dbmmoCLI_OBS_NOTA: TcxDBMemo;
    Label25: TLabel;
    btnIncluirRedespacho: TSpeedButton;
    btnAlterarRedespacho: TSpeedButton;
    dbedtCLI_REDESPACHO: TJvDBComboEdit;
    edtNomeRedespacho: TcxTextEdit;
    pgcEndereco: TPageControl;
    tsEndereco: TTabSheet;
    pnlEndereco: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    dbedtCLI_COMPLEMENTO: TcxDBTextEdit;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    dbcbbCLI_CIDADE: TcxDBLookupComboBox;
    dbmskCLI_CEP: TcxDBMaskEdit;
    tsLocalEntrega: TTabSheet;
    tsLocalCobranca: TTabSheet;
    pnlLocalEntrega: TPanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label40: TLabel;
    Label52: TLabel;
    dbedtCLI_ENDERECO_ENTREGA: TJvDBComboEdit;
    btnIncluirEnderecoEntrega: TSpeedButton;
    btnalterarEndereco: TSpeedButton;
    Label26: TLabel;
    edtEntEndereco: TcxTextEdit;
    edtEntNumero: TcxTextEdit;
    edtEntCompl: TcxTextEdit;
    edtEntBairro: TcxTextEdit;
    edtEntCidade: TcxTextEdit;
    edtEntUF: TcxTextEdit;
    edtEntCodMunicipio: TcxTextEdit;
    edtEntCEP: TcxTextEdit;
    edtEntCNPJ: TcxTextEdit;
    pnlLocalCobranca: TPanel;
    Label39: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    btnIncluirEndCob: TSpeedButton;
    btnAlterarEnderecoCob: TSpeedButton;
    Label48: TLabel;
    dbedtCLI_ENDERECO_COBRANCA: TJvDBComboEdit;
    edtCobEndereco: TcxTextEdit;
    edtCobNumero: TcxTextEdit;
    edtCobComplemento: TcxTextEdit;
    edtCobBairro: TcxTextEdit;
    edtCobCidade: TcxTextEdit;
    edtCobUF: TcxTextEdit;
    edtCobCodMunicipio: TcxTextEdit;
    edtCobCEP: TcxTextEdit;
    edtCobCNPJ: TcxTextEdit;
    edtUF: TcxTextEdit;
    edtCodMunicipio: TcxTextEdit;
    dbchkCLI_FORNECEDOR: TcxDBCheckBox;
    dbedtCLI_DIAS_DESCARGA: TJvDBCalcEdit;
    Label49: TLabel;
    Label50: TLabel;
    btnAlterarSupervisor: TSpeedButton;
    btnIncluirSupervisor: TSpeedButton;
    dbedtCLI_SUPERVISOR: TJvDBComboEdit;
    edtNomeSupervisor: TcxTextEdit;
    Label29: TLabel;
    dbcbbCLI_TIPO_FRETE_RED: TJvDBComboBox;
    tsLimiteCredito: TTabSheet;
    Panel3: TPanel;
    Panel6: TPanel;
    btnincluirLimite: TBitBtn;
    btnAlterarLimite: TBitBtn;
    btnExcluirLimite: TBitBtn;
    btnVisualizarLimite: TBitBtn;
    cxgrdLimiteCredito: TcxGrid;
    cxgrdbtblvwLimiteCredito: TcxGridDBTableView;
    cxGridLevel8: TcxGridLevel;
    cxgrdbtblvwLimiteCreditoCLIL_EMPRESA: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoCLIL_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoEMP_FANTASIA: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoLIMITE_DISPONIVEL: TcxGridDBColumn;
    cxgrdbtblvwLimiteCreditoLIMITE_UTILIZADO: TcxGridDBColumn;
    Label51: TLabel;
    dbcbbCLI_TIPO_FRETE: TJvDBComboBox;
    Label53: TLabel;
    dbedtCLI_EMAIL_COTACAO: TcxDBTextEdit;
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
    procedure dbedtLIMITE_TOTALExit(Sender: TObject);
    procedure dbedtCLI_FORMA_PAGTO_TABLETExit(Sender: TObject);
    procedure dbedtCLI_FORMA_PAGTO_TABLETButtonClick(Sender: TObject);
    procedure dbedtCLI_FORMA_PAGTO_TABLETKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCLI_TABELA_PRECOButtonClick(Sender: TObject);
    procedure dbedtCLI_TABELA_PRECOExit(Sender: TObject);
    procedure dbedtCLI_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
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
    procedure dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
    procedure btnGerarParcelasClick(Sender: TObject);
    procedure dbedtCLI_TRANSPORTADORExit(Sender: TObject);
    procedure dbedtCLI_TRANSPORTADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCLI_TRANSPORTADORButtonClick(Sender: TObject);
    procedure btnIncluirVendedorClick(Sender: TObject);
    procedure btnIncluirTabelaPrecoClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnIncluirFormaPagtoTabletClick(Sender: TObject);
    procedure btnIncluirTransportadorClick(Sender: TObject);
    procedure btnAlterarTabelaPrecoClick(Sender: TObject);
    procedure btnAlterarTransportadorClick(Sender: TObject);
    procedure btnAlterarVendedorClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure btnAlterarFormaPadtoTabletClick(Sender: TObject);
    procedure dbedtCLI_REDESPACHOExit(Sender: TObject);
    procedure dbedtCLI_REDESPACHOButtonClick(Sender: TObject);
    procedure dbedtCLI_REDESPACHOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirRedespachoClick(Sender: TObject);
    procedure btnAlterarRedespachoClick(Sender: TObject);
    procedure btnIncluirEnderecoEntregaClick(Sender: TObject);
    procedure btnalterarEnderecoClick(Sender: TObject);
    procedure dbedtCLI_ENDERECO_ENTREGAExit(Sender: TObject);
    procedure dbedtCLI_ENDERECO_ENTREGAButtonClick(Sender: TObject);
    procedure dbedtCLI_ENDERECO_COBRANCAExit(Sender: TObject);
    procedure dbedtCLI_ENDERECO_COBRANCAButtonClick(Sender: TObject);
    procedure btnIncluirEndCobClick(Sender: TObject);
    procedure btnAlterarEnderecoCobClick(Sender: TObject);
    procedure dbmskCLI_CNPJ_CPFExit(Sender: TObject);
    procedure dbedtCLI_SUPERVISORButtonClick(Sender: TObject);
    procedure dbedtCLI_SUPERVISORExit(Sender: TObject);
    procedure dbedtCLI_SUPERVISORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirSupervisorClick(Sender: TObject);
    procedure btnAlterarSupervisorClick(Sender: TObject);
    procedure btnVisualizarLimiteClick(Sender: TObject);
    procedure btnincluirLimiteClick(Sender: TObject);
    procedure btnExcluirLimiteClick(Sender: TObject);
    procedure btnAlterarLimiteClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
    procedure CarregarDadosLocalEntrega();
    procedure CarregarDadosLocalCobranca();
    procedure CalcularTotalRecebimentosAbertos;
    procedure CalcularTotalRecebimentosBaixados;
    procedure CalcularTotalChequesAbertos;
    procedure CalcularTotalChequesBaixados;
    procedure CarregarFormaPagamento;
    procedure CarregarFormaPagamentoTablet;
    procedure CarregarVendedor;
    procedure CarregarSupervisor;
    procedure CarregarTabelaPreco;
    procedure CarregarClienteGrupo;
    procedure CarregarDadosRegiao;
    procedure CarregarDadosTransportador();
    procedure CarregarDadosRedespacho();
    procedure AbrirFormularioManutencaoProdPrecoLicitacao;
    procedure AbrirManutencaoLimite(Acao: string);

  public
    { Public declarations }
  end;

var
  FrmManCliente: TFrmManCliente;
  vStatusForma, vAcaoLicitacao, vAcaoPeca: String;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente, UClassCidade,
  UDMAuditoria, UClassAuditoria, UManConsultaCNPJ,
  UManConsultaCPF, UManContato,
  UClassContato, UntPesquisar, UClassFormaPagto, UClassVendedor,
  UDMCliente, UDMVendedor, UManLiberacaoSenha,
  UClassTabelaPreco, UDMTabelaPreco, UClassClienteGrupo, UDMClienteGrupo,
  UManClienteGrupo, UDMRegiao, UClassRegiao, UManRegiao,
  UManProdPrecoLicitacao, UDMCidade;

{ TFrmManCliente }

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

procedure TFrmManCliente.AbrirManutencaoLimite(Acao: string);
var
  vParametro: TParametro;
begin
  if (DMCliente.fdqryLISTA_CLIENTE_LIMITE.RecordCount = 0) and (Acao <> 'I') then
    Exit;

  if ((Acao = 'A') or (Acao = 'E')) and (DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsInteger > 0) then
  begin
    if (UClassClienteGrupo.RetornarLimiteGrupo(DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsInteger,
                                               DMCliente.fdqryLISTA_CLIENTE_LIMITECLIL_EMPRESA.AsInteger) > 0) then
    begin
      MessageDlg('Limite definido no Grupo do Cliente, não é possível ' + TGlobal.GetInstance.iif(Acao = 'E', 'Excluir', 'Alterar') +  '.', mtWarning, [mbOk], 0);
      Exit;
    end;
  end;
  try
    vParametro.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
    vParametro.pInteger02 := DMCliente.fdqryLISTA_CLIENTE_LIMITECLIL_EMPRESA.AsInteger;
    FrmManClienteLimite := TFrmManClienteLimite.Create(Self, Acao, vParametro);
    FrmManClienteLimite.ShowModal;
  finally
    FrmManClienteLimite.Release;
  end;
  DMCliente.fdqryLISTA_CLIENTE_LIMITE.Refresh;

end;

procedure TFrmManCliente.AjustarControlesTela;
begin
  tsProdutosVendidos.TabVisible := False;
  tsCompras.TabVisible := False;
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;
  pnlDadosComeciais.Enabled   := (Acao = 'I') or (Acao = 'A');
  pnlGerarParcela.Visible     := (Acao = 'I') or (Acao = 'A');
  btnGerarParcelas.Visible    := (Acao = 'I') or (Acao = 'A');
  pnlDadosMensalistas.Enabled := (Acao = 'I') or (Acao = 'A');
  dbmmoCLI_OBSERVACAO.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));
  dbmmoCLI_MENSAGEM_ALERTA.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));
  CarregarDadosCidade();
  CarregarFormaPagamento;
  CarregarVendedor;
  CarregarSupervisor;
  CarregarDadosTransportador;
  CarregarDadosRedespacho;
  CarregarTabelaPreco;
  CarregarDadosRegiao;
  CarregarDadosLocalEntrega;
  CarregarDadosLocalCobranca;

  btnIncluirContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirContato.Enabled := (Acao = 'I') or (Acao = 'A');

  //Botões do Preço de Licitação
  btnIncluirProdLicitacao.Enabled := (Acao = 'I') or (Acao = 'A');
  btnVisualizarProdLicitacao.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirProdLicitacao.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarProdLicitacao.Enabled := (Acao = 'I') or (Acao = 'A');

  dbedtCLI_AJUSTE.Enabled := DMCliente.fdqryTB_CLIENTECLI_AJUSTAR.AsString = 'S';

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
  // Habilitar aba Recebimentos
  tsRecebimentosAbertos.TabVisible  := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Recebimento').pNomeAcao <> EmptyStr;
  tsRecebimentosBaixados.TabVisible := tsRecebimentosAbertos.TabVisible;
  // Habilitar aba Cheques
  tsChequesAbertos.TabVisible  := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Cheque_Recebido').pNomeAcao <> EmptyStr;
  tsChequesBaixados.TabVisible := tsChequesAbertos.TabVisible;
  tsFinanceiro.TabVisible := (tsRecebimentosAbertos.TabVisible) or (tsChequesAbertos.TabVisible);
  // Habilitar aba contatos
  tsContatos.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Contato').pNomeAcao <> EmptyStr;

  pgcEndereco.ActivePage := tsEndereco;

  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';

  CarregarClienteGrupo;

  dbchkCLI_FORNECEDOR.Visible := TGlobal.GetInstance.EmpcCliForUnificados = 'S';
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

procedure TFrmManCliente.btnalterarEnderecoClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger > 0))then
    Exit;
  vAberturaEnd.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'A', vAberturaEnd);
    if (FrmManEndereco.ShowModal = mrOk) then
      CarregarDadosLocalEntrega;
  finally
    FrmManEndereco.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_ENDERECO_ENTREGA.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarEnderecoCobClick(Sender: TObject);
var
  vAberturaCob: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger > 0))then
    Exit;
  vAberturaCob.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'A', vAberturaCob);
    if (FrmManEndereco.ShowModal = mrOk) then
      CarregarDadosLocalCobranca;
  finally
    FrmManEndereco.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_ENDERECO_COBRANCA.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarFormaPadtoTabletClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtCLI_FORMA_PGTO.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarLimiteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoLimite('A');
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
  finally
    dbedtCLI_GRUPO.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarProdLicitacaoClick(Sender: TObject);
begin
  inherited;
  vAcaoLicitacao := 'E';
  AbrirFormularioManutencaoProdPrecoLicitacao;
end;

procedure TFrmManCliente.btnAlterarRedespachoClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_REDESPACHO.AsInteger > 0))then
    Exit;
  vAberturaTransportador.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_REDESPACHO.AsInteger;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    UClassCidade.AbrirQueryLista;
    CarregarDadosRedespacho;
    dbedtCLI_REDESPACHO.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger > 0))then
    Exit;
  vAberturaTabelaPreco.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'A', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbedtCLI_TABELA_PRECO.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarTransportadorClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_TRANSPORTADOR.AsInteger > 0))then
    Exit;
  vAberturaTransportador.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_TRANSPORTADOR.AsInteger;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'A', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    UClassCidade.AbrirQueryLista;
    CarregarDadosTransportador;
    dbedtCLI_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TFrmManCliente.btnAlterarVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.AsInteger > 0))then
    Exit;
  vAberturaVendedor.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_VENDEDOR.SetFocus;
  end;
end;

procedure TFrmManCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCliente.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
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
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString <> 'I') and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if (Acao = 'A') and (DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString <> EmptyStr) then
        Application.MessageBox(PWideChar(DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString), 'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);

    UClassCliente.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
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
        DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString     := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCPF.ACBrConsultaCPF.CPF);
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
        DMCliente.fdqryTB_CLIENTECLI_DT_NASCIMENTO.AsDateTime  := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Abertura;
        DMCliente.fdqryTB_CLIENTECLI_FANTASIA_APELIDO.AsString := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Fantasia;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Endereco;
        DMCliente.fdqryTB_CLIENTECLI_NUMERO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Numero;
        DMCliente.fdqryTB_CLIENTECLI_COMPLEMENTO.AsString      := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Complemento;
        DMCliente.fdqryTB_CLIENTECLI_BAIRRO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Bairro;
        DMCliente.fdqryTB_CLIENTECLI_CEP.AsString              := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CEP);
      end;
    finally
      FrmManConsultaCNPJ.Release;
    end;
  end;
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

procedure TFrmManCliente.btnExcluirLimiteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoLimite('E');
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

procedure TFrmManCliente.btnGerarParcelasClick(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.GerarParcelas(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger,
                                DMCliente.fdqryTB_CLIENTECLI_NR_PARCELAS.AsInteger,
                                edtIntervaloDias.AsInteger);
    DMCliente.fdqryLISTA_CLIENTE_PARCELAS.Refresh;
    cxgrdParcelas.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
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

procedure TFrmManCliente.btnIncluirEndCobClick(Sender: TObject);
var
  vAberturaCob: TParametro;
begin
  inherited;
  vAberturaCob.pInteger01 := 0;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'I', vAberturaCob);
    if (FrmManEndereco.ShowModal = mrOk) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger := FrmManEndereco.vIDEndereco;
      CarregarDadosLocalCobranca;
    end;
  finally
    FrmManEndereco.Release;
    UClassCidade.AbrirQueryLista;
  end;
end;

procedure TFrmManCliente.btnIncluirEnderecoEntregaClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  vAberturaEnd.pInteger01 := 0;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'I', vAberturaEnd);
    if (FrmManEndereco.ShowModal = mrOk) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger := FrmManEndereco.vIDEndereco;
      CarregarDadosLocalEntrega;
    end;
  finally
    FrmManEndereco.Release;
    UClassCidade.AbrirQueryLista;
  end;
end;

procedure TFrmManCliente.btnIncluirFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  vAberturaFormaPgto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtCLI_FORMA_PGTO.SetFocus;
  end;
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
end;

procedure TFrmManCliente.btnIncluirProdLicitacaoClick(Sender: TObject);
begin
  inherited;
  vAcaoLicitacao := 'I';
  AbrirFormularioManutencaoProdPrecoLicitacao;
end;

procedure TFrmManCliente.btnIncluirRedespachoClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'I', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_REDESPACHO.SetFocus;
  end;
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

procedure TFrmManCliente.btnIncluirTabelaPrecoClick(Sender: TObject);
var
  vAberturaTabelaPreco: TParametro;
begin
  inherited;
  vAberturaTabelaPreco.pInteger01 := 0;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'I', vAberturaTabelaPreco);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    dbedtCLI_TABELA_PRECO.SetFocus;
  end;
end;

procedure TFrmManCliente.btnIncluirTransportadorClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    frmManTransportador := TfrmManTransportador.Create(Self, 'I', vAberturaTransportador);
    frmManTransportador.ShowModal;
  finally
    frmManTransportador.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_TRANSPORTADOR.SetFocus;
  end;
end;

procedure TFrmManCliente.btnIncluirVendedorClick(Sender: TObject);
var
  vAberturaVendedor: TParametro;
begin
  inherited;
  vAberturaVendedor.pInteger01 := 0;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'I', vAberturaVendedor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_VENDEDOR.SetFocus;
  end;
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

procedure TFrmManCliente.btnVisualizarLimiteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoLimite('V');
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
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vClienteGrupo.CGruId = 0) then
      begin
        edtGrupoCliente.Clear;
        dbedtCLI_GRUPO.Clear;
        dbedtCLI_GRUPO.SetFocus;
        raise Exception.Create('Grupo do Clilente informado não existe.');
      end;
      if (vClienteGrupo.CGruTabelaPreco > 0) and not(DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger > 0) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger := vClienteGrupo.CGruTabelaPreco;
        CarregarTabelaPreco;
      end;
      UClassCliente.AlterarLimiteClientesPorGrupo(DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsInteger,
                                                  DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
      if (DMCliente.fdqryLISTA_CLIENTE_LIMITE.Active) then
        DMCliente.fdqryLISTA_CLIENTE_LIMITE.Refresh;
      if (Acao = 'A') then
      begin
        DMCliente.fdqryTB_CLIENTE.Refresh;
        DMCliente.fdqryTB_CLIENTE.Edit;
      end;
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
  edtUF.Clear;
  edtCodMunicipio.Clear;
  if (not (DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger > 0)) then
    exit;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger, EmptyStr);
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      dbcbbCLI_CIDADE.SetFocus;
    end;

    edtUF.Text := vCidade.CidUF;
    edtCodMunicipio.Text := vCidade.CidCodMunicipio;

    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_CEP.AsString = EmptyStr)then
      DMCliente.fdqryTB_CLIENTECLI_CEP.AsString     := vCidade.CidCep;
    // Busca Regiao da cidade se estiver Incluindo ou alterando e Regiao estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger = 0) and (vCidade.CidRegiao > 0) then
      DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger := vCidade.CidRegiao;
  finally
    FreeAndNil(vCidade);
  end;
end;

procedure TFrmManCliente.CarregarDadosLocalCobranca;
var
  vEndereco: TEndereco;
begin
  edtCobEndereco.Clear;
  edtCobNumero.Clear;
  edtCobComplemento.Clear;
  edtCobBairro.Clear;
  edtCobCidade.Clear;
  edtCobUF.Clear;
  edtCobCodMunicipio.Clear;
  edtCobCEP.Clear;
  edtCobCNPJ.Clear;

  if not(DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger > 0) then
    Exit;
  vEndereco := UClassEndereco.RetornarDadosEndereco(DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vEndereco.EndId = 0) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        pgcEndereco.ActivePage := tsLocalCobranca;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.Clear;
        dbedtCLI_ENDERECO_COBRANCA.SetFocus;
        raise Exception.Create('Região informada não Existe');
      end;
    end;
    edtCobEndereco.Text     := vEndereco.EndEndereco;
    edtCobNumero.Text       := vEndereco.EndNumero;
    edtCobComplemento.Text  := vEndereco.EndComplemento;
    edtCobBairro.Text       := vEndereco.EndBairro;
    edtCobCidade.Text       := vEndereco.EndCidade.CidNome;
    edtCobUF.Text           := vEndereco.EndCidade.CidUF;
    edtCobCodMunicipio.Text := vEndereco.EndCidade.CidCodMunicipio;
    edtCobCEP.Text          := vEndereco.EndCep;
    edtCobCNPJ.Text         := vEndereco.EndCNPJ;
  finally
    FreeAndNil(vEndereco);
  end;
end;

procedure TFrmManCliente.CarregarDadosLocalEntrega;
var
  vEndereco: TEndereco;
begin
  edtEntEndereco.Clear;
  edtEntNumero.Clear;
  edtEntCompl.Clear;
  edtEntBairro.Clear;
  edtEntCidade.Clear;
  edtEntUF.Clear;
  edtEntCodMunicipio.Clear;
  edtEntCEP.Clear;
  edtEntCNPJ.Clear;

  if not(DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger > 0) then
    Exit;
  vEndereco := UClassEndereco.RetornarDadosEndereco(DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vEndereco.EndId = 0) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        pgcEndereco.ActivePage := tsLocalEntrega;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.Clear;
        dbedtCLI_ENDERECO_ENTREGA.SetFocus;
        raise Exception.Create('Região informada não Existe');
      end;
    end;
    edtEntEndereco.Text     := vEndereco.EndEndereco;
    edtEntNumero.Text       := vEndereco.EndNumero;
    edtEntCompl.Text        := vEndereco.EndComplemento;
    edtEntBairro.Text       := vEndereco.EndBairro;
    edtEntCidade.Text       := vEndereco.EndCidade.CidNome;
    edtEntUF.Text           := vEndereco.EndCidade.CidUF;
    edtEntCodMunicipio.Text := vEndereco.EndCidade.CidCodMunicipio;
    edtEntCEP.Text          := vEndereco.EndCep;
    edtEntCNPJ.Text         := vEndereco.EndCNPJ;
  finally
    FreeAndNil(vEndereco);
  end;
end;

procedure TFrmManCliente.CarregarDadosRedespacho;
var
  vTransportador : TTransportador;
begin
  edtNomeRedespacho.Clear;
  if not(DMCliente.fdqryTB_CLIENTECLI_REDESPACHO.AsInteger > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMCliente.fdqryTB_CLIENTECLI_REDESPACHO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vTransportador.TranspId = 0) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_REDESPACHO.Clear;
        dbedtCLI_REDESPACHO.SetFocus;
        raise Exception.Create('Redespacho informada não existe.');
      end;
      if (vTransportador.TranspStatus = 'I') then
      begin
        DMCliente.fdqryTB_CLIENTECLI_REDESPACHO.Clear;
        dbedtCLI_REDESPACHO.SetFocus;
        raise Exception.Create('Redespacho INATIVO não pode ser informado.');
      end;
    end;
    edtNomeRedespacho.Text := vTransportador.TranspRSocialNome;
  finally
    FreeAndNil(vTransportador);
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

procedure TFrmManCliente.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  edtTransportador.Clear;
  if not(DMCliente.fdqryTB_CLIENTECLI_TRANSPORTADOR.AsInteger > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMCliente.fdqryTB_CLIENTECLI_TRANSPORTADOR.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vTransportador.TranspId = 0) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_TRANSPORTADOR.Clear;
        edtTransportador.Clear;
        dbedtCLI_TRANSPORTADOR.SetFocus;
        raise Exception.Create('Transportador informada não existe.');
      end;
      if (vTransportador.TranspStatus = 'I') then
      begin
        DMCliente.fdqryTB_CLIENTECLI_TRANSPORTADOR.Clear;
        edtTransportador.Clear;
        dbedtCLI_TRANSPORTADOR.SetFocus;
        raise Exception.Create('Transportador INATIVO não pode ser informado.');
      end;
    end;
    edtTransportador.Text := vTransportador.TranspRSocialNome;
  finally
    FreeAndNil(vTransportador);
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
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.Clear;
      pgcManutencao.ActivePage := tsDadosComerciais;
      dbedtCLI_FORMA_PGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.Clear;
      pgcManutencao.ActivePage := tsDadosComerciais;
      dbedtCLI_FORMA_PGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada.');
    end;
  end;
  edtFormaPagto.Text := vFormaPagto.FpgDescricao;
end;

procedure TFrmManCliente.CarregarFormaPagamentoTablet;
var
  vFormaPagto : TFormaPagto;
begin
  edtFormaPagtoTablet.Clear;
  if (dbedtCLI_FORMA_PAGTO_TABLET.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.AsInteger);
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
  edtFormaPagtoTablet.Text := vFormaPagto.FpgDescricao;
end;

procedure TFrmManCliente.CarregarSupervisor;
var
  vSupervisor : TVendedor;
begin
  edtNomeSupervisor.Clear;
  if (dbedtCLI_SUPERVISOR.Text = EmptyStr) then
    Exit;
  vSupervisor := UClassVendedor.RetornarDadosVendedor(DMCliente.fdqryTB_CLIENTECLI_SUPERVISOR.AsInteger);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vSupervisor.VdrId = 0) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_SUPERVISOR.Clear;
      dbedtCLI_SUPERVISOR.SetFocus;
      raise Exception.Create('Supervisor informado não Existe');
    end;
    if (vSupervisor.VdrStatus = 'I') then
    begin
      DMCliente.fdqryTB_CLIENTECLI_SUPERVISOR.Clear;
      dbedtCLI_SUPERVISOR.SetFocus;
      raise Exception.Create('Supervisor INATIVO não pode ser informado');
    end;
  end;
  if (vSupervisor.VdrApelido <> EmptyStr) then
    edtNomeSupervisor.Text := vSupervisor.VdrApelido
  else
    edtNomeSupervisor.Text := vSupervisor.VdrRSocialNome;
end;

procedure TFrmManCliente.CarregarTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  edtDescricaoTabelaPreco.Clear;
  if (dbedtCLI_TABELA_PRECO.Text = EmptyStr) then
    Exit;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTabelaPreco.TbpId = 0) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.Clear;
      dbedtCLI_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço informada não existe.');
    end;
    if (vTabelaPreco.TbpStatus = 'I') then
    begin
      DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.Clear;
      dbedtCLI_TABELA_PRECO.SetFocus;
      raise Exception.Create('Tabela de Preço INATIVA não pode ser informada.');
    end;
  end;
  edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao
end;

procedure TFrmManCliente.CarregarVendedor;
var
  vVendedor : TVendedor;
begin
  edtNomeVendedor.Clear;
  if (dbedtCLI_VENDEDOR.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.AsInteger);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vVendedor.VdrId = 0) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.Clear;
      DBEDTCLI_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor informada não Existe');
    end;
    if (vVendedor.VdrStatus = 'I') then
    begin
      DMCliente.fdqryTB_CLIENTECLI_VENDEDOR.Clear;
      DBEDTCLI_VENDEDOR.SetFocus;
      raise Exception.Create('Vendedor INATIVO não pode ser informado');
    end;
  end;
  if (vVendedor.VdrApelido <> EmptyStr) then
    edtNomeVendedor.Text := vVendedor.VdrApelido
  else
    edtNomeVendedor.Text := vVendedor.VdrRSocialNome;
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

procedure TFrmManCliente.dbedtCLI_TABELA_PRECOButtonClick(Sender: TObject);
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
        dbedtCLI_TABELA_PRECO.SetFocus;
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

procedure TFrmManCliente.dbedtCLI_TABELA_PRECOExit(Sender: TObject);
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

procedure TFrmManCliente.dbedtCLI_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_TABELA_PRECO.text = EmptyStr) then
    dbedtCLI_TABELA_PRECOButtonClick(self);
end;

procedure TFrmManCliente.dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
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

procedure TFrmManCliente.dbedtCLI_ENDERECO_COBRANCAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassEndereco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Endereço Cobrança';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger := DMEndereco.fdqryPESQUISA_ENDERECOEND_ID.AsInteger;
        CarregarDadosLocalCobranca;
        dbedtCLI_ENDERECO_COBRANCA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassEndereco.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_ENDERECO_COBRANCAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLocalCobranca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_ENDERECO_ENTREGAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassEndereco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Endereço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger := DMEndereco.fdqryPESQUISA_ENDERECOEND_ID.AsInteger;
        CarregarDadosLocalEntrega;
        dbedtCLI_ENDERECO_ENTREGA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassEndereco.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_ENDERECO_ENTREGAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLocalEntrega;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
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

procedure TFrmManCliente.dbedtCLI_PORCENTAGEM_MENSALIDADEExit(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE.AsCurrency > 0) then
    DMCliente.fdqryTB_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency := TGlobal.GetInstance.Arredondar((TGlobal.GetInstance.EmpVlrSalarioMinimo * DMCliente.fdqryTB_CLIENTECLI_PORCENTAGEM_MENSALIDADE.AsCurrency) / 100, 2)
  else
    DMCliente.fdqryTB_CLIENTECLI_VALOR_MENSALIDADE.AsCurrency := 0;
end;

procedure TFrmManCliente.dbedtCLI_REDESPACHOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_REDESPACHO.AsString := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosRedespacho;
      end;
      dbedtCLI_REDESPACHO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_REDESPACHOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRedespacho;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_REDESPACHOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_REDESPACHO.text = EmptyStr) then
    dbedtCLI_REDESPACHOButtonClick(self);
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

procedure TFrmManCliente.dbedtCLI_SUPERVISORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Supervisor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_SUPERVISOR.AsString := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarSupervisor;
        dbedtCLI_SUPERVISOR.SetFocus;
      end
      else
        dbedtCLI_SUPERVISOR.SetFocus;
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

procedure TFrmManCliente.dbedtCLI_SUPERVISORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarSupervisor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_SUPERVISORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_SUPERVISOR.text = EmptyStr) then
    dbedtCLI_SUPERVISORButtonClick(self);
end;

procedure TFrmManCliente.dbedtCLI_TRANSPORTADORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 895, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Transportador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_TRANSPORTADOR.AsString := DMTransportador.fdqryPESQUISA_TRANSPORTADORTRANSP_ID.AsString;
        CarregarDadosTransportador;
      end;
      dbedtCLI_TRANSPORTADOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_TRANSPORTADORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTransportador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_TRANSPORTADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_TRANSPORTADOR.text = EmptyStr) then
    dbedtCLI_TRANSPORTADORButtonClick(self);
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

procedure TFrmManCliente.dbmskCLI_CNPJ_CPFExit(Sender: TObject);
var
  vCliente: Integer;
begin
  inherited;
  try
    if (Trim(DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString) <> EmptyStr) then
    begin
      vCliente := UClassCliente.ExisteCNPJCPF(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger,
                                             DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString);
      if (vCliente > 0) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.Clear;
        raise Exception.Create('CNPJ do Cliente já existe com código: ' + IntToStr(vCliente));
      end;

      if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
      begin
        if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
        begin
          MessageDlg(mensagem, mtWarning, [mbOk], 0);
          dbmskCLI_CNPJ_CPF.SetFocus;
        end;
      end
      else
      if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
      begin
        if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
        begin
          MessageDlg(mensagem, mtWarning, [mbOk], 0);
          dbmskCLI_CNPJ_CPF.SetFocus;
        end;
      end
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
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

procedure TFrmManCliente.dbedtLIMITE_TOTALExit(Sender: TObject);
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
  end
  else
  if (pgcManutencao.ActivePage = tsDadosComerciais) then
  begin
    if (pgcDadosComerciais.ActivePage = tsDadosGerais) then
    begin
      if (Key = VK_F2) and (btnGerarParcelas.Visible) then
        btnGerarParcelas.Click
    end
    else
    if (pgcDadosComerciais.ActivePage = tsPrecoExclusivo) then
    begin
      if (Key = VK_F2) and (btnincluirLimite.Enabled) then
        btnincluirLimite.Click
      else
      if (Key = VK_F3) and (btnAlterarLimite.Enabled)then
        btnAlterarLimite.Click
      else
      if (Key = VK_F4) and (btnVisualizarLimite.Enabled) then
        btnVisualizarLimite.Click
      else
      if (Key = VK_F10) and (btnExcluirLimite.Enabled) then
        btnExcluirLimite.Click;
    end;
  end;
end;

procedure TFrmManCliente.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Cliente';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CLIENTE', 'cli_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
  try
    UClassCliente.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if  (Acao = 'A') and (DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString <> EmptyStr) then
        Application.MessageBox(PWideChar(DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString), 'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbCLI_TIPO_PESSOA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.pgcDadosComerciaisChange(Sender: TObject);
begin
  inherited;
  if (pgcDadosComerciais.ActivePage = tsPrecoExclusivo) then
  begin
    AbrirQueryListaProdPrecoLicitacao(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
    cxgrdProdutoCores.SetFocus;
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
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CLIENTE', DMCliente.fdqryTB_CLIENTECLI_ID.AsString, DMCliente.fdtrnsCliente, False);
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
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
  end;
end;

procedure TFrmManCliente.btnAlterarSupervisorClick(Sender: TObject);
var
  vAberturaSupervisor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_SUPERVISOR.AsInteger > 0))then
    Exit;
  vAberturaSupervisor.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_SUPERVISOR.AsInteger;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'A', vAberturaSupervisor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_SUPERVISOR.SetFocus;
  end;

end;

procedure TFrmManCliente.btnIncluirSupervisorClick(Sender: TObject);
var
  vAberturaSupervisor: TParametro;
begin
  inherited;
  vAberturaSupervisor.pInteger01 := 0;
  try
    FrmManVendedor := TFrmManVendedor.Create(Self, 'I', vAberturaSupervisor);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_SUPERVISOR.SetFocus;
  end;
end;

procedure TFrmManCliente.btnIncluirFormaPagtoTabletClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  vAberturaFormaPgto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
  end;
end;

procedure TFrmManCliente.btnincluirLimiteClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoLimite('I');
end;

function TFrmManCliente.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') or (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
  begin
    if (DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString <> EmptyStr) and (UClassCliente.ExisteCNPJCPF(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger, DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString) > 0) then
    begin
      mensagem := TGlobal.GetInstance.iif(DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.Clear;
      dbmskCLI_CNPJ_CPF.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL / NOME', dbedtCLI_RSOCIAL_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCLI_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;

  // Validar CNPJ
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString <> 'I') then
  begin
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
      if  not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',edtUF.Text , DMCliente.fdqryTB_CLIENTECLI_IE_RG.AsString)) then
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
      pgcEndereco.ActivePage := tsEndereco;
      dbedtCLI_ENDERECO.SetFocus;
      Result := False;
      Exit;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtCLI_NUMERO.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcEndereco.ActivePage := tsEndereco;
      dbedtCLI_NUMERO.SetFocus;
      Result := False;
      Exit;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtCLI_BAIRRO.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcEndereco.ActivePage := tsEndereco;
      dbedtCLI_BAIRRO.SetFocus;
      Result := False;
      Exit;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbCLI_CIDADE.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcEndereco.ActivePage := tsEndereco;
      dbcbbCLI_CIDADE.SetFocus;
      Result := False;
      Exit;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcEndereco.ActivePage := tsEndereco;
      dbmskCLI_CEP.SetFocus;
      Result := False;
      Exit;
    end;
    // Validar Cep
    if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcEndereco.ActivePage := tsEndereco;
      dbmskCLI_CEP.SetFocus;
      Result := false;
      Exit;
    end;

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
  end;
  Result := True;
end;

end.
