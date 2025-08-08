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
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, UClassEndereco,
  UDMEndereco, UManEndereco, cxCalc, ACBrCEP, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmManCliente = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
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
    Label22: TLabel;
    dbcbbCLI_TIPO_PESSOA: TJvDBComboBox;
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
    cxgrdbclmnCHR_VENCIMENTO_ORIGINAL: TcxGridDBColumn;
    cxgrdbclmn18: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    tsContatos: TTabSheet;
    pnlContato: TPanel;
    pnlControlesItensContato: TPanel;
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
    ilFinanceiro: TImageList;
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
    cxgrdbtblvwRecBxREC_VALOR: TcxGridDBColumn;
    tsConsultas: TTabSheet;
    pnlVendas: TPanel;
    cxGridDBTableView1DIAS_ATRASO: TcxGridDBColumn;
    cxGridDBTableView2DIAS_ATRASO: TcxGridDBColumn;
    GroupBox2: TGroupBox;
    dbmmoCLI_MENSAGEM_ALERTA: TcxDBMemo;
    dbmskCLI_CNPJ_CPF: TcxDBMaskEdit;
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
    dbmskCLI_CEP: TcxDBMaskEdit;
    edtUF: TcxTextEdit;
    edtCodMunicipio: TcxTextEdit;
    tsLocalCobranca: TTabSheet;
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
    dbedtCLI_ENDERECO_COBRANCA: TJvDBComboEdit;
    edtCobEndereco: TcxTextEdit;
    edtCobNumero: TcxTextEdit;
    edtCobComplemento: TcxTextEdit;
    edtCobBairro: TcxTextEdit;
    edtCobCidade: TcxTextEdit;
    edtCobUF: TcxTextEdit;
    edtCobCodMunicipio: TcxTextEdit;
    edtCobCEP: TcxTextEdit;
    dbcbbCLI_CIDADE: TcxDBLookupComboBox;
    btnBorderoRec: TBitBtn;
    btnImprimirRec: TBitBtn;
    btnImprimirItens: TBitBtn;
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
    Image1: TImage;
    Label27: TLabel;
    pnl1: TPanel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl67: TLabel;
    edtRecAbertoDebito: TcxCurrencyEdit;
    edtRecAbertoJuros: TcxCurrencyEdit;
    edtRecAbertoCredito: TcxCurrencyEdit;
    edtRecAbertoTotal: TcxCurrencyEdit;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtTotalSelecionado: TcxCurrencyEdit;
    pnl6: TPanel;
    lbl9: TLabel;
    lbl13: TLabel;
    lbl33: TLabel;
    lbl35: TLabel;
    edtChequeRecebido: TcxCurrencyEdit;
    edtCheque1Devolucao: TcxCurrencyEdit;
    edtCheque2Devolucao: TcxCurrencyEdit;
    edtTotalChequeAberto: TcxCurrencyEdit;
    cxgrdRecAbertos: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxgrdGridDBTableViewSelecionado: TcxGridDBColumn;
    cxgrdbclmn9: TcxGridDBColumn;
    cxgrdbclmn10: TcxGridDBColumn;
    cxgrdbclmn11: TcxGridDBColumn;
    cxgrdbclmn12: TcxGridDBColumn;
    cxgrdbclmn13: TcxGridDBColumn;
    cxGridDBTableView3REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView3DIAS_ATRASO: TcxGridDBColumn;
    cxGridDBTableView3REC_VALOR: TcxGridDBColumn;
    cxGridDBTableView3VALOR_JUROS: TcxGridDBColumn;
    cxGridDBTableView3FC_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxGridDBTableView3FC_VALOR_ABERTO: TcxGridDBColumn;
    cxGridDBTableView3REC_COBRAR_JUROS: TcxGridDBColumn;
    cxGridDBTableView3REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxGridDBTableView3REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    gridItensDBTableViewGridDBTableView3REC_OBSERVACAO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    pnlEmpresa: TPanel;
    grpEmpresa: TGroupBox;
    dbedtCLI_GRUPO: TJvDBComboEdit;
    edtGrupoCliente: TcxTextEdit;
    tsComplemento: TTabSheet;
    pnlEndereco1: TPanel;
    lbl40: TLabel;
    dbedtCLI_NOME_MAE: TcxDBTextEdit;
    dbedtCLI_NOME_PAI: TcxDBTextEdit;
    lbl401: TLabel;
    dbedtCLI_DT_NASCIMENTO: TJvDBDateEdit;
    lbl41: TLabel;
    lbl63: TLabel;
    dbcbbCLI_GERAR_BOLETOS: TJvDBComboBox;
    dbedtCLI_VCTO_BOLETO: TJvDBCalcEdit;
    lbl61: TLabel;
    dbcbbCLI_CARNE_EMITIDO: TJvDBComboBox;
    lbl42: TLabel;
    dbcbbCLI_CARNE_IMPRESSO: TJvDBComboBox;
    lbl45: TLabel;
    dbedtCLI_NACIONALIDADE: TcxDBTextEdit;
    lbl43: TLabel;
    dbcbbCLI_PARENTESCO: TcxDBLookupComboBox;
    lbl46: TLabel;
    btnParentesco: TcxButton;
    lbl101: TLabel;
    dbcbbCLI_ESTADO_CIVIL: TcxDBLookupComboBox;
    btnCivil: TcxButton;
    dbcbbCLI_SEXO: TJvDBComboBox;
    lbl81: TLabel;
    dbedtCLI_NATURALIDADE: TcxDBTextEdit;
    lbl431: TLabel;
    lbl210: TLabel;
    dbedtCLI_CARTEIRA_TRABALHO: TcxDBTextEdit;
    dbedtCLI_SERIE: TcxDBTextEdit;
    lbl91: TLabel;
    grpObservacao: TGroupBox;
    dbedtCLI_OBSERVACAO: TcxDBMemo;
    dbedtCLI_CARTEIRA: TcxDBMaskEdit;
    lbl44: TLabel;
    dbcbbCLI_EMITIDA: TJvDBComboBox;
    lbl47: TLabel;
    pmProfissao: TPopupMenu;
    mniNovoProfissao: TMenuItem;
    mniEditarProfissao: TMenuItem;
    pmParentesco: TPopupMenu;
    mniNovoParentesco: TMenuItem;
    mniEditarParentesco: TMenuItem;
    pmEstCivil: TPopupMenu;
    mniNovoEstCivil: TMenuItem;
    mniEditarEstCivil: TMenuItem;
    pmEmpresa: TPopupMenu;
    mniNovoEmpresa: TMenuItem;
    mniEditarEmpresa: TMenuItem;
    tsDependentes: TTabSheet;
    pnlDependentes: TPanel;
    cxgrd31: TcxGrid;
    cxgrdbtblvwcxgrd11: TcxGridDBTableView;
    cxgrdlvlcxgrd21: TcxGridLevel;
    pnlControlesItensDependente: TPanel;
    btnIncluirDependente: TBitBtn;
    btnAlterarDependente: TBitBtn;
    btnExcluirDependente: TBitBtn;
    btnVisualizarDependente: TBitBtn;
    lbl48: TLabel;
    dbedtCLI_PROFISSAO: TcxDBTextEdit;
    btnProfissao: TcxButton;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_ENDERECO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_BAIRRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_NUMERO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_COMPLEMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11CID_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11EST_SIGLA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CEP: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CPF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_RG: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_DT_CADASTRO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_SEXO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_PARENTESCO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_PROFISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_EST_CIVIL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_EMITIDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CARTEIRA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_NOME_MAE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CARTEIRA_TRABALHO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_SERIE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_EMAIL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvwcxgrd11DEP_CELULAR: TcxGridDBColumn;
    cxgrdCadastro1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TPS_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TBP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlControlesItensContato1: TPanel;
    btnVisualizarGuia: TBitBtn;
    tsCarne: TTabSheet;
    pnlVendas1: TPanel;
    cxgrdCadastro11: TcxGrid;
    cxgrdbtblvw11: TcxGridDBTableView;
    cxgrdlvl11: TcxGridLevel;
    pnlControlesItensContato11: TPanel;
    cxgrdbclmncxgrdbtblvw11BCI_BORDERO_COBRANCA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw11BCI_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw11BCI_PARCELA: TcxGridDBColumn;
    btnExcluirCarne: TBitBtn;
    Label17: TLabel;
    dbcbbCLI_BLOQUEADO: TJvDBComboBox;
    btnBoleto: TBitBtn;
    rdgrp1: TRadioGroup;
    btnImprimirCarne: TcxButton;
    chckCLI_ESPECIAL: TcxDBCheckBox;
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
    procedure dbedtCLI_FORMA_PGTOExit(Sender: TObject);
    procedure dbedtCLI_LIMITE_CREDITOExit(Sender: TObject);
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
    procedure btnIncluirRegiaoClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure dbedtCLI_PORCENTAGEM_MENSALIDADEExit(Sender: TObject);
    procedure dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
    procedure dbedtCLI_ENDERECO_ENTREGAExit(Sender: TObject);
    procedure dbedtCLI_ENDERECO_COBRANCAExit(Sender: TObject);
    procedure dbedtCLI_ENDERECO_COBRANCAButtonClick(Sender: TObject);
    procedure btnIncluirEnderecoEntregaClick(Sender: TObject);
    procedure btnIncluirEndCobClick(Sender: TObject);

    procedure btnImpirmirClick(Sender: TObject);
    procedure dbmskCLI_CNPJ_CPFExit(Sender: TObject);
    procedure dbedtCLI_PORCENTAGEM_MENSALIDADEEnter(Sender: TObject);
    procedure dbedtCLI_VALOR_MENSALIDADEEnter(Sender: TObject);
    procedure dbedtCLI_VALOR_MENSALIDADEExit(Sender: TObject);
    procedure dbedtCLI_REDEButtonClick(Sender: TObject);
    procedure dbedtCLI_REDEExit(Sender: TObject);
    procedure btnIncluirRedeClick(Sender: TObject);
    procedure btnBorderoRecClick(Sender: TObject);
    procedure btnImprimirRecClick(Sender: TObject);
    procedure btnImprimirItensClick(Sender: TObject);
    procedure cxgrdGridDBTableViewSelecionadoPropertiesChange(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure cxGridDBTableView3REC_VALOR_DESCONTOPropertiesEditValueChanged(
      Sender: TObject);
    procedure dbedtCLI_PLANO_CONTASExit(Sender: TObject);
    procedure cxGridDBTableView2CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxGridDBTableView3REC_COBRAR_JUROSPropertiesChange(Sender: TObject);
    procedure dbmskCLI_CEPExit(Sender: TObject);
    procedure mniNovoParentescoClick(Sender: TObject);
    procedure mniEditarParentescoClick(Sender: TObject);
    procedure mniNovoEstCivilClick(Sender: TObject);
    procedure mniEditarEstCivilClick(Sender: TObject);
    procedure mniNovoProfissaoClick(Sender: TObject);
    procedure mniEditarProfissaoClick(Sender: TObject);
    procedure mniNovoEmpresaClick(Sender: TObject);
    procedure mniEditarEmpresaClick(Sender: TObject);
    procedure btnIncluirDependenteClick(Sender: TObject);
    procedure btnVisualizarDependenteClick(Sender: TObject);
    procedure btnAlterarDependenteClick(Sender: TObject);
    procedure btnExcluirDependenteClick(Sender: TObject);
    procedure btnVisualizarGuiaClick(Sender: TObject);
    procedure btnExcluirCarneClick(Sender: TObject);
    procedure btnBoletoClick(Sender: TObject);
    procedure btnImprimirCarneClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pCodigoCidade: string = ''): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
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
    procedure CarregarClienteRede;
    procedure CarregarDadosLocalEntrega;
    procedure CarregarDadosLocalCobranca;
    procedure CarregarDadosRegiao;
    procedure CarregarDadosRedespacho();
    procedure CarregarDadosPlanoContas();

    function PodeImprimir(): Boolean;
    procedure TotalizarSelecao();
    procedure DesmarcarCobrarJuros();

    procedure AbrirFormularioManutenaoDependente;
  public
    { Public declarations }
  end;

var
  FrmManCliente: TFrmManCliente;
  vStatusForma, vAcaoLicitacao, vAcaoPeca: String;
  vPerAnterior, vVlrAnterior: Currency;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente, UClassCidade,
  UDMAuditoria, UClassAuditoria, UManConsultaCNPJ,
  UManConsultaCPF, UManContato,
  UClassContato, UntPesquisar, UClassFormaPagto,
  UDMCliente, UDMVendedor, UManLiberacaoSenha,
  UClassTabelaPreco, UDMTabelaPreco, UClassClienteGrupo, UDMClienteGrupo,
  UManClienteGrupo, UDMRegiao, UClassRegiao, UManRegiao,
  UDMCidade, UDMClienteRede, UClassClienteRede, UManClienteRede, UManBorderoRecebimento,
  UClassBorderoRecebimento, UClassUsuario, UDMUsuario, UDMFormaPagto,
  UClassPlanoContas, UDMPlanoContas, UDMBorderoRecebimento, UDMBase, UManParentesco, UDMDiversos, UClassDiversos,
  UManEstadoCivil, UManProfissao, UManEmpCliente, UManDependente, UManPedidoVenda, UDMBorderoCobranca, UClassBorderoCobranca,
  UDMBoleto, UManConfigBoletoPadrao, UClassRecebimento, UDMRecebimento, UClassBoleto, UCadBoletoConf, UManBoletoBaixa;

{ TFrmManCliente }

procedure TFrmManCliente.AbrirFormularioManutenaoDependente;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMCliente.fdqryLISTA_DEPENDENTE.RecordCount = 0) and (vAcaoMov <> 'I') then
    Exit;

  try
    vAberturaItem.pInteger01 := DMCliente.fdqryLISTA_DEPENDENTEDEP_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
    frmManDependente := TfrmManDependente.Create(Self, vAcaoMov, vAberturaItem);
    frmManDependente.ShowModal;
  finally
    frmManDependente.Release;
  end;

  DMCliente.fdqryLISTA_DEPENDENTE.Refresh;
end;

procedure TFrmManCliente.AjustarControlesTela;
begin
  pnlDados.Enabled := True;

  if (Acao <> 'R') then
  pgcManutencao.ActivePage := tsDadosPrincipais;

  //pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  grpCliente.Enabled := (Acao = 'I') or (Acao = 'A');
  grpEmpresa.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlEndereco.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlLocalCobranca.Enabled := (Acao = 'I') or (Acao = 'A');
  grpContato.Enabled := (Acao = 'I') or (Acao = 'A');
  dbmmoCLI_OBSERVACAO.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));
  dbmmoCLI_MENSAGEM_ALERTA.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));

  CarregarDadosCidade();
  CarregarFormaPagamento;
  CarregarVendedor;
  CarregarDadosRedespacho();
  CarregarTabelaPreco;
  CarregarDadosRegiao;
  CarregarDadosLocalEntrega;
  CarregarDadosLocalCobranca;
  CarregarClienteRede;
  CarregarSupervisor;
  CarregarDadosPlanoContas;

  btnIncluirContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirContato.Enabled := (Acao = 'I') or (Acao = 'A');

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  // Habilitar aba Recebimentos
  tsRecebimentosAbertos.TabVisible  := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Recebimento').pNomeAcao <> EmptyStr;
  tsRecebimentosBaixados.TabVisible := tsRecebimentosAbertos.TabVisible;

  // Habilitar aba Cheques
  tsChequesAbertos.TabVisible  := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Cheque_Recebido').pNomeAcao <> EmptyStr;
  tsChequesBaixados.TabVisible := tsChequesAbertos.TabVisible;
  tsFinanceiro.TabVisible := (tsRecebimentosAbertos.TabVisible) or (tsChequesAbertos.TabVisible);
  tsDependentes.TabVisible := (Acao <> 'I');

  // Habilitar aba contatos
  tsContatos.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Contato').pNomeAcao <> EmptyStr;

  pgcEndereco.ActivePage := tsEndereco;

  // vamos habilitar ou não o campo de Status do Cliente mediante a configuração do Usuário  // Jorginho
  dbcbbCLI_STATUS.Enabled := (DMCliente.fdqryLISTA_PERMISSAO_USUUSU_CLIENTE_STATUS.AsString <> 'S');

  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';

  UClassClienteGrupo.AbrirQueryLista;
  CarregarClienteGrupo;


  btnBorderoRec.Enabled := (Acao = 'V'); //and (TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Recebimento').pNomeAcao <> EmptyStr);
  btnBoleto.Enabled := (Acao = 'V');
  rdgrp1.Enabled := (Acao = 'V');

  btnBorderoRec.Enabled := (Acao = 'R'); // and (TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Recebimento').pNomeAcao <> EmptyStr);

  grpMarcar.Visible := not(Acao = 'R');
  cxgrdGridDBTableViewSelecionado.Visible := not(Acao = 'R');

//  btnImprimirRec.Enabled := (Acao = 'R');
//  btnImprimirItens.Enabled := (Acao = 'R');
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

procedure TFrmManCliente.btnAlterarDependenteClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'A';
  AbrirFormularioManutenaoDependente;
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



procedure TFrmManCliente.btnBoletoClick(Sender: TObject);
var
  vBoletoConf: integer;
begin
  try
    // Boletos
    vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
    if (vBoletoConf = 0) then
    begin
      if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
        try
          FrmCadBoletoConf.ShowModal;
        finally
          FreeAndNil(FrmCadBoletoConf);
          vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
        end;
      end
      else
        Exit;
    end;

    try
      // abrir Query Pedido e Recebimntos
      UClassCliente.GerarBoletos(vBoletoConf, rdgrp1.ItemIndex);
      DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManCliente.btnBorderoRecClick(Sender: TObject);
begin
  inherited;

  UClassBoleto.AbrirQueryLista(DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger);

  if (DMBoleto.fdqryLISTA_BOLETO.RecordCount > 0) then
  begin
    Application.CreateForm(TFrmManBoletoBaixa, FrmManBoletoBaixa);
    try
      FrmManBoletoBaixa.ShowModal;
      DMBoleto.fdqryLISTA_BOLETO.Refresh;
    finally
      FreeAndNil(FrmManBoletoBaixa);
      DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
    end;
  end
  else
  begin

  end;

//  TotalizarSelecao;

//  if (edtTotalSelecionado.Value = 0) then
//  begin
//    MessageDlg('Nenhum recebimento selecionado.', mtWarning, [mbOK], 0);
//    Exit;
//  end;
//
//  try
//    //Incluo o bordero
//    UClassCliente.IncluirBorderoRecebimento;
//
//    //Mostro o resultado na tela
//    ParametroAbertura.pInteger01 := UClassCliente.vBorderoRecebimento;
//    FrmManBorderoRecebimento := TFrmManBorderoRecebimento.Create(Self, 'A', ParametroAbertura);
//    FrmManBorderoRecebimento.ShowModal;
//  finally
//    if (UClassCliente.vBorderoRecebimento > 0) then
//    begin
//      try
//        try
//          //Abrir Query Filtrando
//          UClassBorderoRecebimento.AbrirQueryReciboPagamento(UClassCliente.vBorderoRecebimento,
//                                                             DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
//          //Gerar Relatório
//          if (DMBorderoRecebimento.fdqryReciboPagamento.RecordCount > 0) then
//          begin
//            if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_IMPRESSAO.AsString = 'R') then
//              UClassBorderoRecebimento.ImprimirReciboPagamento
//            else
//              UClassBorderoRecebimento.ImprimirReciboPagamentoFast;
//          end;
//        finally
//          UClassBorderoRecebimento.FecharQueryReciboPagamento;
//          DMBorderoRecebimento.fdqryTB_ECF.Close;
//        end;
//      except
//        on E : Exception do
//        begin
//          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//        end;
//      end;
//    end;
//
//    UClassCliente.vBorderoRecebimento := 0;
//    FrmManBorderoRecebimento.Release;
//
//    //UClassCliente.AbrirQueryRecebimentosAbertos(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
//    DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
//  end;
end;

procedure TFrmManCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCliente.FinalizarCadastro('CAN', Acao);
    Self.ModalResult := mrCancel;
//    Self.Close;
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

    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString <> 'I') and (not(ValidarCampos(mensagem, edtUF.Text)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if (Acao = 'A') and (DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString <> EmptyStr) then
        Application.MessageBox(PWideChar(DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString), 'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);

    UClassCliente.FinalizarCadastro('CON', Acao);

    Self.ModalResult := mrok;
//    podeFechar := True;
//    Self.Close;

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
      FrmManConsultaCPF.edtCPF.Text := Trim(dbmskCLI_CNPJ_CPF.Text);

      if (dbedtCLI_DT_NASCIMENTO.Date > 0) then
      FrmManConsultaCPF.edtDtNasc.Date := dbedtCLI_DT_NASCIMENTO.Date;

      if (FrmManConsultaCPF.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString := FrmManConsultaCPF.ACBrConsultaCPF.Nome;
        DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString     := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCPF.ACBrConsultaCPF.CPF);
        if (FrmManConsultaCPF.edtDtNasc.Date > 0) then
          DMCliente.fdqryTB_CLIENTECLI_DT_NASCIMENTO.AsDateTime := FrmManConsultaCPF.edtDtNasc.Date;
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
      FrmManConsultaCNPJ.medtCNPJ.Text := Trim(dbmskCLI_CNPJ_CPF.Text);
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

procedure TFrmManCliente.btnExcluirCarneClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoCobranca.fdqryLISTA_CARNE.RecordCount > 0) then
    Exit;

  if (MessageDlg('Deseja excluir o Carnê?', mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    if (MessageDlg('Deseja realmente excluir o Carnê? Operação não poderá ser revertida.', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      UClassBorderoCobranca.ExcluirCarne(DMBorderoCobranca.fdqryLISTA_CARNEBCI_BORDERO_COBRANCA.AsInteger);
      DMBorderoCobranca.fdqryLISTA_CARNE.Refresh;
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

procedure TFrmManCliente.btnExcluirDependenteClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'E';
  AbrirFormularioManutenaoDependente;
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

procedure TFrmManCliente.btnImprimirCarneClick(Sender: TObject);
var
  vBoletoConf: integer;
begin
  try
    // Boletos
    vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
    if (vBoletoConf = 0) then
    begin
      if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
        try
          FrmCadBoletoConf.ShowModal;
        finally
          FreeAndNil(FrmCadBoletoConf);
          vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
        end;
      end
      else
        Exit;
    end;

    try
      UClassBoleto.FiltrarQueryListaBoletos(EmptyStr,     //doc
                                            EmptyStr,     //status
                                            EmptyStr,     //remessa
                                            'CARNE',      //origem
                                            DMBorderoCobranca.fdqryLISTA_CARNEBCI_BORDERO_COBRANCA.AsString, //id_origem
                                            EmptyStr,     // tipo
                                            IntToStr(vBoletoConf), //conf
                                            0,
                                            0,
                                            0);

      // Imprimir boletos originados desse PDV
      UClassBoleto.ImprimirBoletos('C');


      UClassBoleto.MarcarBoletos('N');
    finally
      UClassBoleto.FecharQueryListaBoletos;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;


end;

procedure TFrmManCliente.btnImprimirItensClick(Sender: TObject);
begin
  inherited;
  TotalizarSelecao;

  if (edtTotalSelecionado.Value = 0) then
  begin
    MessageDlg('Nenhum recebimento selecionado.', mtWarning, [mbOK], 0);
    Exit;
  end;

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
  TotalizarSelecao;

  if (edtTotalSelecionado.Value = 0) then
  begin
    MessageDlg('Nenhum recebimento selecionado.', mtWarning, [mbOK], 0);
    Exit;
  end;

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

procedure TFrmManCliente.btnIncluirDependenteClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'I';
  AbrirFormularioManutenaoDependente;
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

procedure TFrmManCliente.btnIncluirRedeClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    frmManClienteRede := TfrmManClienteRede.Create(Self, 'I', vAberturaLigacao);
    frmManClienteRede.ShowModal;
  finally
    frmManClienteRede.Release;
  end;
  // Refresh Grupo Incluído ficar Acessivel no Produto
  //DMClienteRede.fdqryLISTA_CLIENTE_REDE.Refresh;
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

procedure TFrmManCliente.btnVisualizarGuiaClick(Sender: TObject);
begin
  inherited;
  try
    if (DMCliente.fdqryLISTA_GUIAS.RecordCount = 0) then
      Exit;
    ParametroAbertura.pInteger01 := DMCliente.fdqryLISTA_GUIASPEV_ID.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'V', ParametroAbertura);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
  end;
  DMCliente.fdqryLISTA_GUIAS.Refresh;
end;

procedure TFrmManCliente.btnVisualizarDependenteClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'V';
  AbrirFormularioManutenaoDependente;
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
          vValorDebito := (vValorDebito + DMCliente.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat);
      end
      else // Se For Juros
      if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'JR') then
        vValorJuros := (vValorJuros + DMCliente.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat)
      else // Se For Crédito
      if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'CR') then
        vValorCredito := (vValorCredito + DMCliente.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat);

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
  vClienteGrupo: TCliente;
begin
  edtGrupoCliente.Clear;
  if (dbedtCLI_GRUPO.Text = EmptyStr) then
    Exit;
  vClienteGrupo := UClassCliente.RetornarDadosCliente(StrToInt(dbedtCLI_GRUPO.Text));
  try
    if (Acao = 'A') or (Acao = 'I') then
    begin
      if (vClienteGrupo.CliId = 0) then
      begin
        edtGrupoCliente.Clear;
        dbedtCLI_GRUPO.Clear;
        dbedtCLI_GRUPO.SetFocus;
        raise Exception.Create('Empresa informada não existe.');
      end;
    end;
    edtGrupoCliente.Text := vClienteGrupo.CliRSocialNome;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TFrmManCliente.CarregarClienteRede;
begin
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
  finally
    FreeAndNil(vEndereco);
  end;
end;

procedure TFrmManCliente.CarregarDadosLocalEntrega;
begin
end;

procedure TFrmManCliente.CarregarDadosPlanoContas;
begin
end;

procedure TFrmManCliente.CarregarDadosRedespacho;
begin
end;

procedure TFrmManCliente.CarregarDadosRegiao;
begin
end;

procedure TFrmManCliente.CarregarFormaPagamento;
begin
end;

procedure TFrmManCliente.CarregarFormaPagamentoTablet;
begin
end;

procedure TFrmManCliente.CarregarSupervisor;
begin
end;

procedure TFrmManCliente.CarregarTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
//  edtDescricaoTabelaPreco.Clear;
//  if (dbedtCLI_TABELA_PRECO.Text = EmptyStr) then
//    Exit;
//  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger);
//  if (vTabelaPreco.TbpId <> 0)then
//    edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao
//  else
//    edtDescricaoTabelaPreco.Clear;
//  if (Acao = 'I') or (Acao = 'A') then
//  begin
//    if (vTabelaPreco.TbpId = 0) then
//    begin
//      DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.Clear;
//      dbedtCLI_TABELA_PRECO.SetFocus;
//      raise Exception.Create('Tabela de Preço informada não existe.');
//    end;
//    if (vTabelaPreco.TbpStatus = 'I') then
//    begin
//      DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.Clear;
//      dbedtCLI_TABELA_PRECO.SetFocus;
//      raise Exception.Create('Tabela de Preço INATIVA não pode ser informada.');
//    end;
//  end;
end;

procedure TFrmManCliente.CarregarVendedor;
begin
end;

procedure TFrmManCliente.cxgrdGridDBTableViewSelecionadoPropertiesChange(
  Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryLISTA_REC_ABERTO.State in [dsEdit, dsInsert]) then
  begin
    DMCliente.fdqryLISTA_REC_ABERTO.Post;

    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.CommitRetaining;
  end;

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

procedure TFrmManCliente.cxGridDBTableView2CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbclmnCHR_VENCIMENTO_ORIGINAL.Index] > getDate) then
    ACanvas.Canvas.Font.Color := $00408000;
end;

procedure TFrmManCliente.cxGridDBTableView3CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxGridDBTableView3REC_DT_VENCIMENTO.Index] < getDate)then
    ACanvas.Canvas.Font.Color := $000000B9;
end;

procedure TFrmManCliente.cxGridDBTableView3REC_COBRAR_JUROSPropertiesChange(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryLISTA_REC_ABERTO.State in [dsEdit, dsInsert]) then
  begin
    DMCliente.fdqryLISTA_REC_ABERTO.Post;

    UClassCliente.AtualizarCobrarJurosCliente(DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger,
                                              DMCliente.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString);

    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.CommitRetaining;

    DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
  end;

  TotalizarSelecao;
end;

procedure TFrmManCliente.cxGridDBTableView3REC_VALOR_DESCONTOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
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
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisaCliEmpresa, 900, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Empresa';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsInteger := DMCliente.fdqryPESQUISA_CLIENTE_EMPCLI_ID.AsInteger;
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
//  try
//    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
//    try
//      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
//      if (FrmPesquisar.ShowModal = mrOk) then
//      begin
//        DMCliente.fdqryTB_CLIENTECLI_TABELA_PRECO.AsInteger := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsInteger;
//        CarregarTabelaPreco;
//        dbedtCLI_TABELA_PRECO.SetFocus;
//      end;
//    finally
//      FrmPesquisar.Release;
//      UClassTabelaPreco.FecharQueryPesquisa;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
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
//  if (Key = VK_RETURN) and (dbedtCLI_TABELA_PRECO.text = EmptyStr) then
//    dbedtCLI_TABELA_PRECOButtonClick(self);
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

procedure TFrmManCliente.dbedtCLI_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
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

procedure TFrmManCliente.dbmskCLI_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString    := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False)));
        DMCliente.fdqryTB_CLIENTECLI_COMPLEMENTO.AsString := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False)));

        DMCliente.fdqryTB_CLIENTECLI_BAIRRO.AsString      := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False)));

        pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
        pEstado := DMBase.ACBrCEP.Enderecos[i].UF;

        if (pCidade = 'Diamante-Ubá') then
          pCidade := 'DIAMANTE';

        if (pCidade = EmptyStr) then
        begin
          pCidade := 'UBA';
          pEstado := 'MG';
        end;

        pCidade := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False)));

        //Procuro estado
        if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
        begin
          if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
          begin
            DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TFrmManCliente.dbmskCLI_CNPJ_CPFExit(Sender: TObject);
begin
  inherited;
  if (Trim(DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString) <> EmptyStr) then
  begin
    if UClassCliente.ExisteCNPJCPF(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger, DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString) then
    begin
      MessageDlg(TGlobal.GetInstance.iif(DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ', mtWarning, [mbOk], 0);
      dbmskCLI_CNPJ_CPF.SetFocus;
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
end;

procedure TFrmManCliente.DesmarcarCobrarJuros;
var
  qtSel: Integer;
  reg: TBookmark;
begin
  if not(DMCliente.fdqryLISTA_REC_ABERTO.Active) then
    Exit;
  // Atualizar dados rodapé
  qtSel := 0;
  reg := DMCliente.fdqryLISTA_REC_ABERTO.GetBookmark;
  DMCliente.fdqryLISTA_REC_ABERTO.DisableControls;
  try
    DMCliente.fdqryLISTA_REC_ABERTO.First;
    while (not (DMCliente.fdqryLISTA_REC_ABERTO.Eof)) do
    begin
      if (DMCliente.fdqryTB_CLIENTECLI_DIAS_CARENCIA.AsInteger > 0) then
      begin
        if (DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > DMCliente.fdqryTB_CLIENTECLI_DIAS_CARENCIA.AsInteger) then
          UClassCliente.AtualizarCobrarJurosCliente(DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger, 'S')
        else
          UClassCliente.AtualizarCobrarJurosCliente(DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger, 'N');
      end;
      DMCliente.fdqryLISTA_REC_ABERTO.Next;
    end;
    if (DMCliente.fdtrnsCliente.Active) then
      DMCliente.fdtrnsCliente.CommitRetaining;
  finally
    if (reg <> nil) and (DMCliente.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
       DMCliente.fdqryLISTA_REC_ABERTO.GotoBookmark(reg);
       DMCliente.fdqryLISTA_REC_ABERTO.FreeBookmark(reg);
    end;
    DMCliente.fdqryLISTA_REC_ABERTO.EnableControls;
  end;
  DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
end;

procedure TFrmManCliente.dbedtCLI_REDEButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteRede.RetornaQueryPesquisa, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Rede de Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_REDE.AsInteger := DMClienteRede.fdqryPESQUISA_REDE_CLIENTECLIR_ID.AsInteger;
        CarregarClienteRede;
        //dbedtCLI_REDE.SetFocus;
        dbedtCLI_CONTATO.SetFocus;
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

procedure TFrmManCliente.dbedtCLI_REDEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteRede;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwRecBx.ViewData.Expand(True);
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

  UClassCliente.FecharQueryPermissaoUsuario();
  DMCliente.fdqryCLIENTE_CONFIG.Close;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
  DMCliente.fdqryLISTA_GUIAS.Close;
  DMCliente.fdqryLISTA_DEPENDENTE.Close;
  DMBorderoCobranca.fdqryLISTA_CARNE.Close;
end;

procedure TFrmManCliente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F3) and (btnConsultarCNPJCPF.Enabled)then
      btnConsultarCNPJCPF.Click;
  end;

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

  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (Key = VK_F7) and (btnBoleto.Enabled) then
      btnBoleto.Click
    else
    if (Key = VK_F8) and (btnBorderoRec.Enabled) then
      btnBorderoRec.Click;
  end;

  if (pgcManutencao.ActivePage = tsCarne) then
  begin
    if (Key = VK_F8) and (btnImprimirCarne.Enabled) then
      btnImprimirCarne.Click
    else
    if (Key = VK_F10) and (btnExcluirCarne.Enabled) then
      btnExcluirCarne.Click;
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
    ParametroAbertura.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;

    AjustarControlesTela();

    if  (Acao = 'A') and (DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString <> EmptyStr) then
      Application.MessageBox(PWideChar(DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString),
                             'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);

    if (Acao = 'I') then
      dbedtCLI_GRUPO.SetFocus;

    if (Acao = 'A') then
      dbedtCLI_RSOCIAL_NOME.SetFocus;

    if (Acao = 'R') then
    begin
      pgcManutencao.ActivePage := tsFinanceiro;
      pgcFinanceiroChange(sender);
      DesmarcarCobrarJuros;
      cxgrdRecAbertos.SetFocus;
      btnFechar.Visible := True;
      btnCancelar.Visible := False;
      btnConfirmar.Visible := False;
    end;

    if (ParametroAbertura.pString01 = 'DEPENDENTE') then
    begin
      pgcManutencao.ActivePage := tsDependentes;
      UClassCliente.AbrirQueryListaDependente(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
      btnIncluirDependente.Click;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.mniEditarEmpresaClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsString = EmptyStr)then
      Exit;
    vAberturaEmpresa.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_GRUPO.AsInteger;
    try
      FrmManEmpCliente := TFrmManEmpCliente.Create(Self, 'A', vAberturaEmpresa);
      FrmManEmpCliente.ShowModal;
    finally
      FrmManEmpCliente.Release;
    end;
  finally
    DMCliente.fdqryPESQUISA_CLIENTE_EMP.Refresh;;
  end;
end;

procedure TFrmManCliente.mniEditarEstCivilClick(Sender: TObject);
var
  vAberturaCivil: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMCliente.fdqryTB_CLIENTECLI_ESTADO_CIVIL.AsString = EmptyStr)then
      Exit;
    vAberturaCivil.pInteger01 := UClassDiversos.ExisteEstadoCivil(DMCliente.fdqryTB_CLIENTECLI_ESTADO_CIVIL.AsString);
    try
      FrmManEstadoCivil := TFrmManEstadoCivil.Create(Self, 'A', vAberturaCivil);
      FrmManEstadoCivil.ShowModal;
    finally
      FrmManEstadoCivil.Release;
    end;
  finally
    DMDiversos.fdqryPESQUISA_EST_CIVIL.Refresh;;
  end;
end;

procedure TFrmManCliente.mniEditarParentescoClick(Sender: TObject);
var
  vAberturaParente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMCliente.fdqryTB_CLIENTECLI_PARENTESCO.AsString = EmptyStr)then
      Exit;
    vAberturaParente.pInteger01 := UClassDiversos.ExisteParentesco(DMCliente.fdqryTB_CLIENTECLI_PARENTESCO.AsString);
    try
      frmManParentesco := TfrmManParentesco.Create(Self, 'A', vAberturaParente);
      frmManParentesco.ShowModal;
    finally
      frmManParentesco.Release;
    end;
  finally
    DMDiversos.fdqryPESQUISA_PARENTESCO.Refresh;;
  end;
end;

procedure TFrmManCliente.mniEditarProfissaoClick(Sender: TObject);
var
  vAberturaProfissao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMCliente.fdqryTB_CLIENTECLI_PROFISSAO.AsString = EmptyStr)then
      Exit;
    vAberturaProfissao.pInteger01 := UClassDiversos.ExisteProfissao(DMCliente.fdqryTB_CLIENTECLI_PROFISSAO.AsString);
    try
      frmManProfissao := TfrmManProfissao.Create(Self, 'A', vAberturaProfissao);
      frmManProfissao.ShowModal;
    finally
      frmManProfissao.Release;
    end;
  finally
    DMDiversos.fdqryPESQUISA_PROFISSAO.Refresh;;
  end;
end;

procedure TFrmManCliente.mniNovoEmpresaClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  vAberturaEmpresa.pInteger01 := 0;
  try
    FrmManEmpCliente := TFrmManEmpCliente.Create(Self, 'I', vAberturaEmpresa);
    FrmManEmpCliente.ShowModal;
  finally
    FrmManEmpCliente.Release;
    DMCliente.fdqryPESQUISA_CLIENTE_EMP.Refresh;;
  end;
end;

procedure TFrmManCliente.mniNovoEstCivilClick(Sender: TObject);
var
  vAberturaCivil: TParametro;
begin
  inherited;
  vAberturaCivil.pInteger01 := 0;
  try
    FrmManEstadoCivil := TfrmManEstadoCivil.Create(Self, 'I', vAberturaCivil);
    FrmManEstadoCivil.ShowModal;
  finally
    FrmManEstadoCivil.Release;
    DMDiversos.fdqryPESQUISA_EST_CIVIL.Refresh;;
  end;
end;

procedure TFrmManCliente.mniNovoParentescoClick(Sender: TObject);
var
  vAberturaParente: TParametro;
begin
  inherited;
  vAberturaParente.pInteger01 := 0;
  try
    frmManParentesco := TfrmManParentesco.Create(Self, 'I', vAberturaParente);
    frmManParentesco.ShowModal;
  finally
    frmManParentesco.Release;
    DMDiversos.fdqryPESQUISA_PARENTESCO.Refresh;
  end;
end;

procedure TFrmManCliente.mniNovoProfissaoClick(Sender: TObject);
var
  vAberturaProfissao: TParametro;
begin
  inherited;
  vAberturaProfissao.pInteger01 := 0;
  try
    frmManProfissao := TfrmManProfissao.Create(Self, 'I', vAberturaProfissao);
    frmManProfissao.ShowModal;
  finally
    frmManProfissao.Release;
    DMDiversos.fdqryPESQUISA_PROFISSAO.Refresh;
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

  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CLIENTE', DMCliente.fdqryTB_CLIENTECLI_ID.AsString, DMCliente.fdtrnsCliente);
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
  if (pgcManutencao.ActivePage = tsContatos) then
    // Abrir Query Contatos
    UClassCliente.AbrirQueryContato(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger)
  else
  if (pgcManutencao.ActivePage = tsDependentes) then
    UClassCliente.AbrirQueryListaDependente(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger)
  else
  if (pgcManutencao.ActivePage = tsConsultas) then
    UClassCliente.AbrirQueryListaGuias(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger)
  else
  if (pgcManutencao.ActivePage = tsCarne) then
    UClassBorderoCobranca.AbrirQueryListaCarne(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
end;

function TFrmManCliente.ValidarCampos(var mensagem: string; pCodigoCidade: string = ''): Boolean;
begin
  if not(DMCliente.fdqryCLIENTE_CONFIGCLIC_VALIDAR_CAMPOS.AsString = 'N') then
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


  if (TGlobal.GetInstance.EmpTipoEmpresa <> 'H') then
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
      if  not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',edtUF.Text , DMCliente.fdqryTB_CLIENTECLI_IE_RG.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtCLI_IE_RG.SetFocus;
        Result := false;
       Exit;
      end;
    end
    else
    if not(DMCliente.fdqryCLIENTE_CONFIGCLIC_VALIDAR_CAMPOS.AsString = 'N') then
    begin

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
        if pCodigoCidade <> 'EX' then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          dbmskCLI_CEP.SetFocus;
          Result := False;
          Exit;
        end;
      end;
      // Validar Cep
      if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
      begin
        if pCodigoCidade <> 'EX' then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          dbmskCLI_CEP.SetFocus;
          Result := false;
          Exit;
        end;
      end;
    end;
  end;

//  if (DMCliente.fdqryTB_CLIENTECLI_ALTERAR_FORMA_PAGTO.AsString = 'N') then
//  begin
//    if not(DMCliente.fdqryTB_CLIENTECLI_FORMA_PGTO.AsInteger > 0) then
//    begin
//      mensagem := 'Cliente não pode ter Formas de Pagamentos Alteradas, informe Formas de Pagto!';
//      pgcManutencao.ActivePage := tsDadosComerciais;
//      dbedtCLI_FORMA_PGTO.SetFocus;
//      Result := False;
//      Exit;
//    end;
//    if not(DMCliente.fdqryTB_CLIENTECLI_FORMA_PAGTO_TABLET.AsInteger > 0) then
//    begin
//      mensagem := 'Cliente não pode ter Formas de Pagamentos Alteradas, informe Formas de Pagto!';
//      pgcManutencao.ActivePage := tsDadosComerciais;
//      dbedtCLI_FORMA_PAGTO_TABLET.SetFocus;
//      Result := False;
//      Exit;
//    end;
//  end;
  Result := True;
end;

function TFrmManCliente.PodeImprimir(): Boolean;
begin

end;

procedure TFrmManCliente.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado, qtSel: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  //Aqui apelei
  CalcularTotalRecebimentosAbertos;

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
          vlCredSelecionado := vlCredSelecionado + DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
        end
        else
        if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'DP') then
        begin
          if (DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat > (DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0))) then
          begin
            inc(qtRecSelecionado);
            if (DMCliente.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') then
              //vlRecSelecionado := vlRecSelecionado + DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat - DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat - TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0)
              vlRecSelecionado := vlRecSelecionado + DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO.AsFloat
            else
              vlRecSelecionado := vlRecSelecionado + DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;

            if (DMCliente.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') and (DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat +  TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0) > 0) then
            begin
              inc(qtJurosSelecionado);
              vlJurosSelecionado := vlJurosSelecionado + DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMCliente.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0);
            end
          end
          else
          begin
            inc(qtJurosSelecionado);
            vlJurosSelecionado := vlJurosSelecionado + DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
          end;
        end
        else
        if (DMCliente.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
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
  edtTotalSelecionado.Refresh;
end;

end.
