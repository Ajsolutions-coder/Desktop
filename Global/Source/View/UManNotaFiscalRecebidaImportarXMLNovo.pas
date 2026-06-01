unit UManNotaFiscalRecebidaImportarXMLNovo;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxEdit, Data.DB, cxGridLevel,
  cxGridCustomTableView, cxGridDBTableView,
  cxGrid, FireDAC.Comp.DataSet, cxContainer,
  cxDBEdit, UClassPessoa,
  JvDBCombobox, JvDBControls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxButtonEdit, cxDBLookupComboBox,
  cxImageComboBox, cxGridTableView, cxGridCustomView, cxMaskEdit, cxSpinEdit,
  cxTimeEdit, JvToolEdit, cxMemo, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvBaseEdits, cxTextEdit, cxCurrencyEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinscxPCPainter, cxButtons, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, System.Actions, Vcl.ActnList,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, UClassNaturezaOperacao,
  UManProdutoUnidade, cxCheckBox, dxDateRanges, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  dxLayoutLookAndFeels, FireDAC.Comp.Client, dxLayoutContainer, dxLayoutControl,
  cxImage, cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations,
  UClassUnidadeMedida, uDmUnidadeMedida, System.Variants, dxSkinWXI;

type
  TFrmManNotaFiscalRecebidaImportarXMLNovo = class(TFrmManPadrao)
    dlgOpen: TOpenDialog;
    grpDestinatario: TGroupBox;
    Label30: TLabel;
    Label79: TLabel;
    Label86: TLabel;
    Label88: TLabel;
    Label89: TLabel;
    Label90: TLabel;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    dbedtDEST_NOME: TcxDBTextEdit;
    dbedtDEST_CNPJ_CPF: TcxDBTextEdit;
    dbedtDEST_IE: TcxDBTextEdit;
    dbedtDEST_ENDERECO: TcxDBTextEdit;
    dbedtDEST_NUMERO: TcxDBTextEdit;
    dbedtDEST_BAIRRO: TcxDBTextEdit;
    dbedtDEST_CIDADE: TcxDBTextEdit;
    dbedtDEST_UF: TcxDBTextEdit;
    dbedtDEST_CEP: TcxDBTextEdit;
    grpEmitente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    dbedtEMI_NOME: TcxDBTextEdit;
    dbedtEMI_CNPJ_CPF: TcxDBTextEdit;
    dbedtEMI_IE: TcxDBTextEdit;
    dbedtEMI_ENDERECO: TcxDBTextEdit;
    dbedtEMI_NUMERO: TcxDBTextEdit;
    dbedtEMI_BAIRRO: TcxDBTextEdit;
    dbedtEMI_CIDADE: TcxDBTextEdit;
    dbedtEMI_UF: TcxDBTextEdit;
    dbedtEMI_CEP: TcxDBTextEdit;
    tsItens: TTabSheet;
    Label11: TLabel;
    dbedtEMI_COMPL: TcxDBTextEdit;
    Label12: TLabel;
    dbedtEMI_COD_MUNICIPIO: TcxDBTextEdit;
    lblDestinatarioInvalido: TLabel;
    Label13: TLabel;
    dbedtDEST_COMPL: TcxDBTextEdit;
    Label14: TLabel;
    dbedtDEST_COD_MUNICIPIO: TcxDBTextEdit;
    pnlItensXML: TPanel;
    cxgrdItensNotaFiscal: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbtblvwItensITEM_SEQ: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_COD_PROD: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_PROD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_UN: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_QTDE: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_VALOR_TOTAL: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdbtblvwItensITEM_CFOP: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_NCM: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_VALOR_DESC: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_VALOR_ACRES: TcxGridDBColumn;
    grpTotalizadores: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    dbedtXML_VALOR_BC_ICMS_ST: TcxDBCurrencyEdit;
    dbedtXML_VALOR_ICMS_ST: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit;
    dbedtXML_VALOR_IPI: TcxDBCurrencyEdit;
    dbedtXML_VALOR_PRODUTOS: TcxDBCurrencyEdit;
    dbedtXML_DESCONTO: TcxDBCurrencyEdit;
    dbedtXML_OUTRAS_DESPEZAS: TcxDBCurrencyEdit;
    dbedtXML_VALOR_BC_ICMS: TcxDBCurrencyEdit;
    dbedtXML_VALOR_ICMS: TcxDBCurrencyEdit;
    grpFrete: TGroupBox;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtXML_VALOR_SEGURO: TJvDBCalcEdit;
    dbedtXML_VALOR_FRETE: TJvDBCalcEdit;
    grpObservacao: TGroupBox;
    dbmmoXML_DADOS_ADIC: TcxDBMemo;
    grpCabecalho: TGroupBox;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    lbl24: TLabel;
    dbedtXML_MODELO: TcxDBTextEdit;
    dbedtXML_SERIE: TcxDBTextEdit;
    dbedtXML_CHAVE_ACESSO: TcxDBTextEdit;
    lbl12: TLabel;
    dbcbbXML_TIPO_FRETE: TJvDBComboBox;
    lbl13: TLabel;
    dbedtEMI_TELEFONE: TcxDBTextEdit;
    lbl16: TLabel;
    dbedtDEST_TELEFONE: TcxDBTextEdit;
    tsFinceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    pnl1: TPanel;
    cxgrdDuplicatas: TcxGrid;
    cxgrdbtblvwDuplicatas: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxgrdbclmnDuplicatasXML_DUP: TcxGridDBColumn;
    cxgrdbclmnDuplicatasXML_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnDuplicatasXML_VALOR: TcxGridDBColumn;
    pnl2: TPanel;
    dbedtITEM_PROD_ID: TcxDBTextEdit;
    dbedtITEM_PROD_DESCRICAO: TcxDBTextEdit;
    cxgrdGridDBTableView1ITEM_COD_BARRAS: TcxGridDBColumn;
    pnlFornecedor: TPanel;
    btnAlterarFornecedor: TSpeedButton;
    btnIncluirFornecedor: TSpeedButton;
    lbl10: TLabel;
    lblFornecedorNaoEncontrado: TLabel;
    dbedtEMI_FORNECEDOR: TcxDBTextEdit;
    btnAbrirXML: TcxButton;
    btnAbrirProdutos: TcxButton;
    cxgrdbtblvwItensITEM_COD_FORN: TcxGridDBColumn;
    actlstProduto: TActionList;
    actPesquisarProduto: TAction;
    actIncluirProduto: TAction;
    actAlterarProduto: TAction;
    Label10: TLabel;
    Label19: TLabel;
    btnIncluirNatOp: TSpeedButton;
    btnAlterarNatOp: TSpeedButton;
    dbedtXML_NATUREZA_OPERACAO: TJvDBComboEdit;
    dbcbbXML_NATUREZA_OPERACAO: TcxDBLookupComboBox;
    dbedtXML_NUMERO: TcxDBTextEdit;
    Label15: TLabel;
    dbedtXML_NAT_OP: TcxDBTextEdit;
    cxgrdbtblvwItensITEM_UN_FORN: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_QTDE_MOV_ESTOQUE: TcxGridDBColumn;
    actPesquisarUN: TAction;
    actIncluirConvUN: TAction;
    actAlterarConvUN: TAction;
    cxgrdbtblvwItensITEM_ICMS_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_RED_BC: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_CRED_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_CRED_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_ST_BC: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_ST_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_IPI_CST: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_IPI_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_IPI_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_PIS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_PIS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_PIS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_PIS_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_COFINS_CST: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_COFINS_BC: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_COFINS_ALIQ: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_COFINS_VALOR: TcxGridDBColumn;
    actPesqCFOP: TAction;
    actIncluirCFOP: TAction;
    actAlterarCFOP: TAction;
    edtRazaoSocial: TcxTextEdit;
    cxgrdbtblvwItensITEM_CST_XML: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_CSOSN_XML: TcxGridDBColumn;
    btnIncluirProdutos: TcxButton;
    cxgrdbtblvwItensITEM_INCLUSAO_MASSA: TcxGridDBColumn;
    lblLayout: TLabel;
    btnLayouts: TcxButton;
    cbbLayout: TcxLookupComboBox;
    btnSalvarLayout: TcxButton;
    btnSalvarRel: TcxButton;
    btnLimparProdutos: TcxButton;
    Label16: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    dbchkXML_ICMS_DESON_TOTAL: TcxDBCheckBox;
    cxgrdbtblvwItensITEM_CFOP_XML: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_NCM_XML: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_CEST: TcxGridDBColumn;
    actIncluirCB: TAction;
    MenuItem: TPopupMenu;
    IncluirCdigodeBarrasparaoProdutoSelecionado1: TMenuItem;
    cxgrdbtblvwItensITEM_PROD_COD_BARRAS: TcxGridDBColumn;
    tsLotes: TTabSheet;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    cxGridDBTableView1nLote: TcxGridDBColumn;
    cxGridDBTableView1qLote: TcxGridDBColumn;
    cxGridDBTableView1dFab: TcxGridDBColumn;
    cxGridDBTableView1dVal: TcxGridDBColumn;
    cxGridDBTableView1id_produto: TcxGridDBColumn;
    cxGridDBTableView1Seq: TcxGridDBColumn;
    cxGridDBTableView1descricao_xml: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_QTDE_TRIB: TcxGridDBColumn;
    CadastrarConversoMultiplicandoporX1: TMenuItem;
    cxgrdbtblvwItensITEM_PROD_CST_PIS: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_PROD_CST_COFINS: TcxGridDBColumn;
    cxGridDBTableView1vAnoFab: TcxGridDBColumn;
    cxGridDBTableView1vAnoMod: TcxGridDBColumn;
    cxgrdbclmnItensPRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_VARIACAO: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_DESC_VARIACAO: TcxGridDBColumn;
    actPesquisarVariacao: TAction;
    btnGrade: TcxButton;
    btniMendes: TcxButton;
    cxgrdbtblvwItensPRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_ID: TcxGridDBColumn;
    cxgrdbclmnItensPRD_REFERENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_CONVERTER_UNID: TcxGridDBColumn;
    cxgrdbtblvwItensITEM_VALOR_UNITARIO_CONV: TcxGridDBColumn;
    procedure btnAbrirXMLClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
    procedure btnIncluirFornecedorClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdbtblvwItensEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAbrirProdutosClick(Sender: TObject);
    procedure actPesquisarProdutoExecute(Sender: TObject);
    procedure actIncluirProdutoExecute(Sender: TObject);
    procedure actAlterarProdutoExecute(Sender: TObject);
    procedure dbedtXML_NATUREZA_OPERACAOButtonClick(Sender: TObject);
    procedure btnConfirmarExit(Sender: TObject);
    procedure dbedtXML_NATUREZA_OPERACAOExit(Sender: TObject);
    procedure btnIncluirNatOpClick(Sender: TObject);
    procedure actPesquisarUNExecute(Sender: TObject);
    procedure actIncluirConvUNExecute(Sender: TObject);
    procedure actAlterarConvUNExecute(Sender: TObject);
    procedure cxgrdbtblvwItensFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure actPesqCFOPExecute(Sender: TObject);
    procedure actIncluirCFOPExecute(Sender: TObject);
    procedure actAlterarCFOPExecute(Sender: TObject);
    procedure btnAlterarNatOpClick(Sender: TObject);
    procedure btnIncluirProdutosClick(Sender: TObject);
    procedure btnSalvarLayoutClick(Sender: TObject);
    procedure btnLayoutsClick(Sender: TObject);
    procedure cbbLayoutPropertiesEditValueChanged(Sender: TObject);
    procedure btnSalvarRelClick(Sender: TObject);
    procedure dbedtXML_NATUREZA_OPERACAOEnter(Sender: TObject);
    procedure btnLimparProdutosClick(Sender: TObject);
    procedure cxgrdbtblvwItensITEM_ICMS_CSTCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbtblvwItensITEM_ICMS_CSOSNCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbtblvwItensITEM_NCM_XMLCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure actIncluirCBExecute(Sender: TObject);
    procedure CadastrarConversoMultiplicandoporX1Click(Sender: TObject);
    procedure cxGridDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure actPesquisarVariacaoExecute(Sender: TObject);
    procedure btnGradeClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btniMendesClick(Sender: TObject);
    procedure cxgrdbtblvwItensITEM_CONVERTER_UNIDPropertiesChange(
      Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosNatOp();
    procedure RecarregarItens;
    procedure AbrirManutencaoConvUn(pAcao: string);
    procedure AbrirManutencaoCFOP(pAcao: string);
    procedure IniciarLayout();
    procedure CarregarLayout();
    procedure AtualizarNCMCEST;
    procedure  IncluirConversaoUNX;
    procedure CarregarDadosVariacao;
    procedure AbrirPesquisaUnidadeConversao;
    procedure DesmarcarConversaoUnidade;
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalRecebidaImportarXMLNovo: TFrmManNotaFiscalRecebidaImportarXMLNovo;
  vNaturezaOperacao: TNaturezaOperacao;
  vNatControle: Integer;

implementation

{$R *.dfm}

uses UDMNotaFiscalRecebida, UDMProduto, UClassProduto, UntPesquisar,
  UClassGlobal, UManPessoa, UClassNotaFiscalRecebida, UManProduto,
  UClassCidade, UClassCliente, UClassCFOP, UCadProduto, UPesquisarProduto,
  UManNotaFiscalRecebidaListarXMLs, UDMPessoa, UDMNaturezaOperacao, UManNaturezaOperacao,
  UDMCfop, UManCFOP, UClassLayoutGrid, UDMLayoutGrid, UCadLayoutGrid, UDMBase,
  UClassNotaFiscalRecebidaImportar, USplash, UManCodBarras,
  UClassProdutoVariacao, UManProdutoVariacaoVenda, UClassIMendesApi, UMsgAlerta,
  UDMProdutoConf,
  UClassProdutoConf, UDMProdutoVeiculo, uClassProdutoVeiculo;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.AbrirManutencaoCFOP(
  pAcao: string);
var
  vParametroCFOP: TParametro;
begin
  if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString = EmptyStr) and (pAcao = 'A') then
    Exit;
  try
    vParametroCFOP.pString01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString;
    FrmManCFOP := TFrmManCFOP.Create(Self, pAcao, vParametroCFOP);
    if (FrmManCFOP.ShowModal = mrOk) then
    begin
      if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := FrmManCFOP.ParametroAbertura.pString01;
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
    end;
  finally
    FrmManCFOP.Release;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.AbrirManutencaoConvUn(
  pAcao: string);
var
  vParametroProduto: TParametro;
  vParametroUN: TParametro;
begin
  try
    if (Trim(TGlobal.GetInstance.EmpcHostApi) <> EmptyStr) then
    raise Exception.Create('Produtos configurados para serem atualizados pela Api não podem ser alterados localmente');

    if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
      raise Exception.Create('Produto deve ser informado antes da Unidade Medida - VERIFIQUE!');

    vParametroProduto.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
    UClassProduto.IniciarCadastro('A', vParametroProduto);
    try
      vParametroUN.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
      vParametroUN.pInteger02 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ_UN_CONV.AsInteger;
      vParametroUN.pString01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString;
      vParametroUN.pCurrency01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency;

      if length(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.asstring) = 14 then
         vParametroUN.pString02 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString;

      FrmManProdutoUnidade := TFrmManProdutoUnidade.Create(Self, pAcao, vParametroUN);
      try
        if (FrmManProdutoUnidade.ShowModal = mrOk) then
        begin
          if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
            DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := FrmManProdutoUnidade.ParametroAbertura.pString01;
          DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
          UClassNotaFiscalRecebidaImportar.CarregarConvUnXML;
        end;
      finally
        FreeAndNil(FrmManProdutoUnidade);
      end;
    finally
      UClassProduto.FinalizarCadastro('CON', 'A');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.AbrirPesquisaUnidadeConversao;
begin
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
  try
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
      raise Exception.Create('Produto deve ser informado antes da Unidade Conversão - VERIFIQUE!');

    UClassProduto.AbrirQueryPesquisaUnidade(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                            DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger,
                                            'C', getDate);

    if (DMProduto.fdqryPESQUISA_UNIDADE.RecordCount > 1) then
    begin
      FrmPesquisar := TFrmPesquisar.Create(Self, DMProduto.fdqryPESQUISA_UNIDADE, 800, 600);
      try
        FrmPesquisar.Caption := FrmPesquisar.Caption + 'Unidades de Medidas';
        if (FrmPesquisar.ShowModal = mrOk) then
        begin
          if (DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString <> DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString) then
          begin
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERTER.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.AsCurrency;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_ORIGINAL.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency;
            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString;

            // Se fator de conversão for Multiplicar
            if (DMProduto.fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO.AsString = 'M') then
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_ORIGINAL.AsFloat *
                                                                                   DMProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.AsFloat)
            else // Se for Dividir
            if (DMProduto.fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO.AsString = 'D') then
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_ORIGINAL.AsFloat /
                                                                                   DMProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.AsFloat)
            else
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_ORIGINAL.AsFloat);

            // Garantir quantidade a baixar no estoque
            if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat > 0) then
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_ORIGINAL.AsFloat);

            DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO_CONV.asFloat := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsFloat / DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsFloat;
          end
          else
          begin
            DesmarcarConversaoUnidade;

            FrmMsgAlerta := TFrmMsgAlerta.Create(Self, 'Unidade de Conversão deve ser diferente da Unidade da NF-e.', 'ALERTA');
            try
              FrmMsgAlerta.ShowModal;
            finally
              FreeAndNil(FrmMsgAlerta);
            end;
          end;
        end
        else
          DesmarcarConversaoUnidade;
      finally
        FrmPesquisar.Release;
        UClassProduto.FecharQueryPesquisaUnidade;
      end;
    end
    else
    begin
      DesmarcarConversaoUnidade;

      FrmMsgAlerta := TFrmMsgAlerta.Create(Self, 'Produto não possui Conversão de Unidade.', 'ALERTA');
      try
        FrmMsgAlerta.ShowModal;
      finally
        FreeAndNil(FrmMsgAlerta);
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
  if DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit] then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actAlterarCFOPExecute(
  Sender: TObject);
begin
  inherited;
  AbrirManutencaoCFOP('A');
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actAlterarConvUNExecute(
  Sender: TObject);
begin
  inherited;
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ_UN_CONV.AsInteger > 0) then
    exit;
  AbrirManutencaoConvUn('A');
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actAlterarProdutoExecute(
  Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
 try
    InitParametro(vAberturaProduto);
    vAberturaProduto.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
    vAberturaProduto.pInteger01 := UClassProduto.AbrirManutencaoProduto(Self, 'A', vAberturaProduto);
    if (vAberturaProduto.pInteger01 > 0) then
    begin
      CarregarDadosProdutoXML();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actIncluirCBExecute(
  Sender: TObject);
var
  vProdCodBarras: TProdutoCodBarras;
  vCodBarras: String;
begin
  inherited;
  if not (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Value > 0 ) then
     exit;

  Application.CreateForm(TFrmManCodBarras, FrmManCodBarras);
  FrmManCodBarras.Caption := 'Incluir Código de Barras para o Produto: ' + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.asstring + ' '  + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.asstring;
  try
    if (FrmManCodBarras.ShowModal = mrOk) then
    begin
      vCodBarras := FrmManCodBarras.vCodBarras;
    end;
  finally
    FreeAndNil(FrmManCodBarras);
  end;

  if (vCodBarras = EmptyStr) then
    Exit;
  try
    try
      vProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(vCodBarras));
      try
        if (vProdCodBarras.PrdcProduto > 0) then
          raise Exception.Create('Código de Barras já pertence ao Produto de Código: ' + IntToStr(vProdCodBarras.PrdcProduto) + ' - VERIFIQUE');
      finally
        FreeAndNil(vProdCodBarras);
      end;
      UClassProduto.IncluirCodigoBarrasProduto(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger, Trim(vCodBarras), DmBase.fdtrnsBase);
      MessageDlg('Código Barras incluído com Sucesso!', mtInformation, [mbOK], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmNotaFiscalRecebida.fdmtbXML_ITENS), mtWarning, [mbOK], 0);
      end;
    end;
  finally

  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actIncluirCFOPExecute(
  Sender: TObject);
begin
  inherited;
  AbrirManutencaoCFOP('I');
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actIncluirConvUNExecute(
  Sender: TObject);
begin
  inherited;
  AbrirManutencaoConvUn('I');
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actIncluirProdutoExecute(
  Sender: TObject);
var
  vAberturaProduto: TParametro;
  vProdutoId: Integer;
  vMensagem, vUnConv, vCstCsosn: string;
  vProduto: TProduto;
  vProdXML: TProdXMLImportado;
  vNatOp: TNaturezaOperacao;
begin
  inherited;
  if (Trim(TGlobal.GetInstance.EmpcHostApi) <> EmptyStr) then
    raise Exception.Create('Produtos configurados para serem atualizados pela Api não podem ser alterados localmente');

  vMensagem := EmptyStr;
  // Buscar por codigo barras
  vProdXML := UClassProduto.RetornarProdutoEquivalente(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger,
                                                             DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString,
                                                             EmptyStr,
                                                             DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
  try
    vProdutoId := vProdXML.PxiProduto;
  finally
    FreeAndNil(vProdXML);
  end;
  if (vProdutoId > 0) then
    vMensagem := 'Existe produto equivalente ao produto do fornecedor.';

  if not(vProdutoId > 0) and (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr) then
  begin
    vProdutoId := UClassProduto.RetonarProdutoCodBarras(Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString)).PrdcProduto;
    if (vProdutoId > 0) then
      vMensagem := 'Existe produto com mesmo código de barras.';
  end;

  if not(vProdutoId > 0) then
  begin
    vProdutoId := UClassProduto.RetornarProdutoMesmaDescricao(TGlobal.GetInstance.GetInstance.EmpId,
                                                              Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString),
                                                              DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
    if (vProdutoId > 0) then
      vMensagem := 'Existe produto com mesma descrição.';
  end;

  if (vMensagem <> EmptyStr) then
  begin
    vProduto := UClassProduto.RetornarDadosProduto(vProdutoId);
    try
      vMensagem := vMensagem + sLineBreak + vProduto.PrdCodigo + ' - ' + vProduto.PrdDescricao + '.';
      if (MessageDlg(vMensagem + sLineBreak + 'Tem certeza que deseja incluir novo produto?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;
    finally
      FreeAndNil(vProduto);
    end;
  end;

  vAberturaProduto.pInteger01 := 0;
  vAberturaProduto.pString01  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString;
  vAberturaProduto.pString02  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString;
  vAberturaProduto.pString03  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;
  vAberturaProduto.pString06  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_FORN.AsString;
  vAberturaProduto.pString07  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString;
  vAberturaProduto.pString08  := UpperCase(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_INFADPROD.asString);

  TProdutoConf.AbrirQueryConf;
  if (DMProdutoConf.fdqryTB_PRODUTO_CONFPC_TIPO_PADRAO.AsString <> '') then
      vAberturaProduto.pString05 := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_TIPO_PADRAO.AsString;


  if (Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString) <> EmptyStr) then
        vCstCsosn := UClassNaturezaOperacao.RetornarNatCSTCSOSN(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger,
          Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CST_XML.AsString))
      else
        vCstCsosn := UClassNaturezaOperacao.RetornarNatCSTCSOSN(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger,
          Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CSOSN_XML.AsString));

  vAberturaProduto.pString10 := vCstCsosn;

  try
    if DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL.Active then
    vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.asinteger)
    else
    vNatOp := UClassNaturezaOperacao.RetornarNatOpPadraoCompra ;

    vAberturaProduto.pString09 :=   vNatOp.NopTipoPadraoEnt;
  finally
    FreeAndNil(vNatOp);
  end;


  vAberturaProduto.pCurrency01 := TGlobal.GetInstance.Arredondar(((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsCurrency +
                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency +
                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency +
                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency +
                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency +
                                                                   DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency)
                                                                   / DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsFloat), 2);
  vAberturaProduto.pInteger02 := StrToIntDef(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ORIGEM.AsString, 0);

  if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> EmptyStr) and
      (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> 'SEM GTIN') then
      begin
        vAberturaProduto.pString04 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString;
        // tratar para nao jogar codigo de barras DUN14 para a unidade principal

        if Length(vAberturaProduto.pString04) = 14 then
           vAberturaProduto.pString04 := copy(vAberturaProduto.pString04, 2, 13);
      end
      else
        vAberturaProduto.pString04 := EmptyStr;

  // Verificar se existe produto com mesma descrição Cod de Barras
  try
    if UClassProduto.AbrirManutencaoProduto(Self, 'I', vAberturaProduto) > 0 then
    begin
      if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := FrmManProduto.ParametroAbertura.pInteger01;
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
      vAberturaProduto.pInteger01 := FrmManProduto.ParametroAbertura.pInteger01;

      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CHASSI.AsString <> EmptyStr) then
      begin
          uClassProduto.IniciarCadastro('A', vAberturaProduto);
          DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'V';
          TProdutoVeiculo.ExcluirProdutoVeiculo(vAberturaProduto.pInteger01);
          TProdutoVeiculo.IniciarCadastro('I', vAberturaProduto);
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_TIPO_VEICULO.asInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_VEIC.asInteger;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_ESPECIE_VEICULO.asInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_ESPECIE.asInteger;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_MARCA_MODELO.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_MARCA_MODELO.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_TIPO_COMBUSTIVEL.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_COMB.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_POTENCIA.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_POTENCIA.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_CILINDRADAS.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CILINDRADA.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_CMT.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_CMT.AsCurrency;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_DIST_ENTRE_EIXOS.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_DIST_ENTRE_EIXOS.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_PESO_LIQUIDO.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_LIQ.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_PESO_BRUTO.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_PESO_BRUTO.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_TIPO_OPERACAO.asString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_TIPO_OPERACAO.asString;
          DMProdutoveiculo.fdqryTB_PRODUTO_VEICPRDV_LOTACAO.asInteger := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VEIC_LOTACAO.asInteger;
          TProdutoVeiculo.FinalizarCadastro('CON', 'I');
          uClassProduto.FinalizarCadastro('CON', 'A');
       end;


      CarregarDadosProdutoXML();

      vUnConv := UClassProduto.RetornarUNCompraAposCadastro(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger);
      if (vUnConv = '*') then
        actPesquisarUNExecute(Self)
      else
      if (vUnConv <> '') then
      begin
        if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
          DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString :=  vUnConv;
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
        CarregarConvUnXML;
      end;
    end;

  finally
   // FrmManProduto.Release;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actPesqCFOPExecute(
  Sender: TObject);
begin
  inherited;
  try
    UClassCFOP.AbrirQueryPesquisa('E');
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCFOP.fdqryPESQUISA_CFOP, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
          DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := DMCFOP.fdqryPESQUISA_CFOPCFOP_CODIGO.AsString;
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actPesquisarProdutoExecute(
  Sender: TObject);
begin
  inherited;
  try
    // Colocar MemoryTable de Itens em Edição
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
//    UClassProduto.AbrirQueryPesquisa(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger);

    try
      if uClassProduto.AbrirPesquisaProduto('F', '', DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger) > 0  then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := FrmPesquisarProdutos.vIDProduto;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString := FrmPesquisarProdutos.vCodProduto;
        UClassNotaFiscalRecebidaImportar.CarregarDadosProdutoXML('CODIGO');
      end;
    finally
      
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
  if DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit] then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actPesquisarUNExecute(
  Sender: TObject);
begin
  inherited;
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
  try
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
      raise Exception.Create('Produto deve ser informado antes da Unidade Medida - VERIFIQUE!');

    UClassProduto.AbrirQueryPesquisaUnidade(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                            DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger,
                                            'C', getDate);

    FrmPesquisar := TFrmPesquisar.Create(Self, DMProduto.fdqryPESQUISA_UNIDADE, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Unidades de Medidas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString;
        CarregarConvUnXML;
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisaUnidade;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
  if DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit] then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.actPesquisarVariacaoExecute(
  Sender: TObject);
begin
  inherited;
  if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
  try
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
      raise Exception.Create('Produto deve ser informado antes da Variação - VERIFIQUE!');

    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger := TProdutoVariacao.AbrirTelaPesquisa(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger);
    CarregarDadosVariacao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
  if DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit] then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.AjustarControlesTela;
var
  vObjFornecedor: TPessoa;
begin
  // Colocar todos os Campo com texto da cor preta
  dbedtEMI_NOME.Style.Font.Color           := clBlack;
  dbedtEMI_IE.Style.Font.Color             := clBlack;
  dbedtEMI_ENDERECO.Style.Font.Color       := clBlack;
  dbedtEMI_NUMERO.Style.Font.Color         := clBlack;
  dbedtEMI_COMPL.Style.Font.Color          := clBlack;
  dbedtEMI_BAIRRO.Style.Font.Color         := clBlack;
  dbedtEMI_CIDADE.Style.Font.Color         := clBlack;
  dbedtEMI_UF.Style.Font.Color             := clBlack;
  dbedtEMI_CEP.Style.Font.Color            := clBlack;
  dbedtEMI_COD_MUNICIPIO.Style.Font.Color  := clBlack;

  btnGrade.Visible := (pgcManutencao.ActivePage = tsItens);
  //btnConvUnidade.Visible := (pgcManutencao.ActivePage = tsItens);
  btniMendes.Visible := (pgcManutencao.ActivePage = tsItens);

  CarregarDadosNatOp;

  // Se Encontrar ID do Fornecedor Comparar os dados do XML com BD e colocar em vermelho Campos diferentes
  if (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0) then
  begin
    vObjFornecedor := UClassPessoa.RetornarDadosPessoa(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger);
    try
      // nome
      edtRazaoSocial.Text := UpperCase(vObjFornecedor.PesRSocialNome);
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString) <> UpperCase(vObjFornecedor.PesRSocialNome) then
        dbedtEMI_NOME.Style.Font.Color := clRed
      else
        dbedtEMI_NOME.Style.Font.Color := clBlack;
      // Inscrição Estadual
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString) <> UpperCase(vObjFornecedor.PesIeRg) then
        dbedtEMI_IE.Style.Font.Color := clRed
      else
        dbedtEMI_IE.Style.Font.Color := clBlack;
      // Endereço
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString) <> UpperCase(vObjFornecedor.PesEndereco) then
        dbedtEMI_ENDERECO.Style.Font.Color := clRed
      else
        dbedtEMI_ENDERECO.Style.Font.Color := clBlack;
      // Numero
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString) <> UpperCase(vObjFornecedor.PesNumero) then
        dbedtEMI_NUMERO.Style.Font.Color := clRed
      else
        dbedtEMI_NUMERO.Style.Font.Color := clBlack;
      // Complemento
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString) <> UpperCase(vObjFornecedor.PesComplemento) then
        dbedtEMI_COMPL.Style.Font.Color := clRed
      else
        dbedtEMI_COMPL.Style.Font.Color := clBlack;
      // Bairro
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString) <> UpperCase(vObjFornecedor.PesBairro) then
        dbedtEMI_BAIRRO.Style.Font.Color := clRed
      else
        dbedtEMI_BAIRRO.Style.Font.Color := clBlack;
      // Cidade
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CIDADE.AsString) <> UpperCase(vObjFornecedor.PesCidade.CidNome) then
        dbedtEMI_CIDADE.Style.Font.Color := clRed
      else
        dbedtEMI_CIDADE.Style.Font.Color := clBlack;
      // UF
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString) <> UpperCase(vObjFornecedor.PesCidade.CidUF) then
        dbedtEMI_UF.Style.Font.Color := clRed
      else
        dbedtEMI_UF.Style.Font.Color := clBlack;
      // Cod Municpio
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsString) <> UpperCase(vObjFornecedor.PesCidade.CidCodMunicipio) then
        dbedtEMI_COD_MUNICIPIO.Style.Font.Color := clRed
      else
        dbedtEMI_COD_MUNICIPIO.Style.Font.Color := clBlack;
      // CEP
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString) <> UpperCase(vObjFornecedor.PesCep) then
        dbedtEMI_CEP.Style.Font.Color := clRed
      else
        dbedtEMI_CEP.Style.Font.Color := clBlack;
    finally
      FreeAndNil(vObjFornecedor);
    end;
  end;
  if (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0) then
  begin
    lblFornecedorNaoEncontrado.Caption := 'EMITENTE ENCONTRADO COM SUCESSO!';
    lblFornecedorNaoEncontrado.Font.Color := clBlue;
  end
  else
  begin
    lblFornecedorNaoEncontrado.Caption := 'EMITENTE NÃO ENCONTRADO, PARA INCLUÍ-LO CLIQUE NO BOTÃO +';
    lblFornecedorNaoEncontrado.Font.Color := clRed;
  end;
  btnIncluirFornecedor.Enabled := (not(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0));
  btnAlterarFornecedor.Enabled := (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0);

  // Colocar Mensagem se Destinatário da NFE não for a Empresa Logada
  lblDestinatarioInvalido.Visible := (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString);

  tsFinceiro.TabVisible := True;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnAbrirProdutosClick(
  Sender: TObject);
begin
  inherited;
  FrmCadProduto := TFrmCadProduto.Create(self);
  try
    FrmCadProduto.ShowModal;
  finally
    FreeAndNil(FrmCadProduto);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnAbrirXMLClick(
  Sender: TObject);
begin
  inherited;
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString <> EmptyStr) then
    begin
      UClassNotaFiscalRecebidaImportar.CarregarXML(EmptyStr, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString);
      AjustarControlesTela;
    end
    else
    if (TGlobal.GetInstance.EmpnTelaSelecionarXML = 'S') and DirectoryExists(TGlobal.GetInstance.EmpnCaminhoXMLRecebido) then
    begin
      if True then

      Application.CreateForm(TFrmManNotaRecebidaListaXMLs, FrmManNotaRecebidaListaXMLs);
      DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Open;
      try
        if (FrmManNotaRecebidaListaXMLs.ShowModal = mrOk) then
        begin
          UClassNotaFiscalRecebidaImportar.CarregarXML(DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString);
          AjustarControlesTela;
          btnConfirmar.Enabled := True;
        end;
      finally
        FreeAndNil(FrmManNotaRecebidaListaXMLs);
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.EmptyDataSet;
        DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Close;
      end;
    end
    else
    begin
      dlgOpen.Title := 'Selecione o Arquivo XML para ser importado';
      dlgOpen.DefaultExt := '*.xml';
      dlgOpen.Filter := 'Arquivos XML (*.xml)|*.xml';
      dlgOpen.InitialDir := ExtractFileDir(application.ExeName);
      if dlgOpen.Execute then
       begin
         UClassNotaFiscalRecebidaImportar.CarregarXML(dlgOpen.FileName);
         AjustarControlesTela;
         btnConfirmar.Enabled := True;
       end;
       SetForegroundWindow(Handle);
    end;

//  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnAlterarFornecedorClick(
  Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger;
  try
    FrmManPessoa := TFrmManPessoa.Create(Self, 'A', vAberturaFornecedor);
    FrmManPessoa.ShowModal;
  finally
    FrmManPessoa.Release;
  end;
  AjustarControlesTela;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnAlterarNatOpClick(
  Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger > 0))then
    Exit;
  vAbertura.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger;
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, 'A', vAbertura);
    if (FrmManNaturezaOperacao.ShowModal = mrOk) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger := FrmManNaturezaOperacao.ParametroAbertura.pInteger01;
      CarregarDadosNatOp;
    end;
  finally
    FrmManNaturezaOperacao.Release;
  end;
  TNotaFiscalRecebida.AbrirQueryLookups(Acao);
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnCancelarClick(
  Sender: TObject);
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja cancelar importação de dados do XML?', mtConfirmation, mbYesNo, 0) = mrYes) then
    modalresult := mrCancel;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  try
    if not(ValidarCampos(mensagem))   then
      raise Exception.Create(mensagem);

    if (MessageDlg('Tem certeza que deseja importar os dados do XML?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;

    // Limpar Cabeçalho e itens
    ConstruiSplash('Importando dados Nota Fiscal', 'V');
    try
      DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Post;
      UClassNotaFiscalRecebidaImportar.SalvarRelacionamentos;
      UClassNotaFiscalRecebidaImportar.ImportarCabecalhoXML;
      UClassNotaFiscalRecebidaImportar.ImportarRemetenteCTe;
      UClassNotaFiscalRecebidaImportar.ImportarDestinatarioCTe;
      UClassNotaFiscalRecebidaImportar.ImportarRecebedorCTe;
      UClassNotaFiscalRecebidaImportar.ImportarExpedidorCTe;
      UClassNotaFiscalRecebidaImportar.ImportarItensXML(ParametroAbertura);
      if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_GERAR_FINANCEIRO.AsString = 'S') then
        UClassNotaFiscalRecebidaImportar.ImportarDuplicatasXML();

      if TGlobal.GetInstance.EmpnAtualizaNcmCest <> 'N' then
        UClassNotaFiscalRecebidaImportar.AtualizarNCMCEST;

      if TGlobal.GetInstance.EmpnAtualizaCstCSOSN = 'S' then
        UClassNotaFiscalRecebidaImportar.AtualizarCstCSOSN;

      if (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString <> EmptyStr) then
        UClassNotaFiscalRecebidaImportar.MoverXmlImportado(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString);
    finally
      DestruirSplash();
    end;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnConfirmarExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnGradeClick(Sender: TObject);
begin
  inherited;
  if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S') and
     not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_CONVERTER.AsCurrency > 0))
  then
  begin
    AbrirPesquisaUnidadeConversao;
    if (DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString = DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString) then
    begin
      FrmMsgAlerta := TFrmMsgAlerta.Create(Self, 'Unidade de Conversão deve ser diferente da Unidade da NF-e.', 'ALERTA');
      try
        FrmMsgAlerta.ShowModal;
      finally
        FreeAndNil(FrmMsgAlerta);
      end;
    end;
    exit;
  end;

  UClassProduto.AbrirPesquisaProdutoVariacao(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString);
  try
    if (DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.RecordCount >= 1) then
    begin
      //Verifico se ja foi digitado algo
      DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.First;
      while not(DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.Eof) do
      begin
        if DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Locate('VAR_SEQ; VAR_VARIACAO', VarArrayOf([DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsString,
                                                                                                    DMProduto.fdqryPESQUISA_PRODUTO_VARIACAOPRV_ID.AsString]), [])
        then
        begin
          DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.Edit;
            DMProduto.fdqryPESQUISA_PRODUTO_VARIACAOFC_QTDE.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.AsCurrency;
          DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.Post;
        end;
        DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.Next;
      end;

      DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.First;

      Application.CreateForm(TFrmManProdutoVariacaoVenda, FrmManProdutoVariacaoVenda);
      try
        //RECEBIDA
        FrmManProdutoVariacaoVenda.ParametroAbertura.pString01 := 'R';
        FrmManProdutoVariacaoVenda.vLancadoInicial := 0;
        //FrmManProdutoVariacaoVenda.vTotal := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency;

         if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S') Then
           FrmManProdutoVariacaoVenda.vTotal := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_MOV_ESTOQUE.AsCurrency
         else
           FrmManProdutoVariacaoVenda.vTotal := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency;

        if (FrmManProdutoVariacaoVenda.ShowModal = mrOk) then
        begin
          DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.First;

          //Pego a quantidade que digitou e salvo
          if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
            DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency := FrmManProdutoVariacaoVenda.vLancado;
          if DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit] then
            DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

          while not(DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.Eof) do
          begin
            if (DMProduto.fdqryPESQUISA_PRODUTO_VARIACAOFC_QTDE.AsFloat > 0) then
            begin
              UClassNotaFiscalRecebidaImportar.IncluirVariacao(DMProduto.fdqryPESQUISA_PRODUTO_VARIACAOFC_QTDE.AsCurrency,
                                                               DMProduto.fdqryPESQUISA_PRODUTO_VARIACAOPRD_ID.AsString,
                                                               DMProduto.fdqryPESQUISA_PRODUTO_VARIACAOPRV_ID.AsString,
                                                               DMProduto.fdqryPESQUISA_PRODUTO_VARIACAOPRD_DESCRICAO.AsString,
                                                               DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsString);
            end;
            DMProduto.fdqryPESQUISA_PRODUTO_VARIACAO.Next;
          end;
        end
      finally
        FreeAndNil(FrmManProdutoVariacaoVenda);
      end;
    end;
  finally
    UClassProduto.FecharPesquisaProdutoVariacao;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btniMendesClick(Sender: TObject);
var
 vAberturaProduto: TParametro;
begin
  inherited;
  try
    try
      cxgrdbtblvwItens.OptionsSelection.MultiSelect := True;
      cxgrdbtblvwItens.OptionsSelection.CheckBoxVisibility := [cbvDataRow, cbvGroupRow ,cbvColumnHeader];
      cxgrdbtblvwItens.Controller.SelectAll;

      if (cxgrdbtblvwItens.Controller.SelectedRecordCount > 0) then
      begin
        vAberturaProduto.pInteger01 := TGlobal.GetInstance.proximoID('iMENDES', False);

        TIMendesApi.ConsultarTributacaoLoteIMendes(cxgrdbtblvwItens);
                                                   //DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);
      end;

      TIMendesApi.AbrirManutencao(Self, 'V', vAberturaProduto);
    finally
      cxgrdbtblvwItens.OptionsSelection.MultiSelect := False;
      cxgrdbtblvwItens.OptionsSelection.CheckBoxVisibility := [];
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnIncluirFornecedorClick(
  Sender: TObject);
var
  vObjFornecedor: TPessoa;
  AberturaFor: TParametro;
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja incluir Fornecedor?', mtConfirmation, mbYesNo, 0) = mrNo) then
    Exit;
  AberturaFor.pInteger01 := 0;
    // Passar como parametro quem esta abrindo o formulario;
  AberturaFor.pString01  := 'FORNECEDOR';
  UClassPessoa.IniciarCadastro('I', AberturaFor);
  try
    DMPessoa.fdqryTB_PESSOAPES_RSOCIAL_NOME.AsString     := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString;
    DMPessoa.fdqryTB_PESSOAPES_FANTASIA_APELIDO.AsString := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FANTASIA.AsString;
    DMPessoa.fdqryTB_PESSOAPES_CNPJ_CPF.AsString         := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString;
    DMPessoa.fdqryTB_PESSOAPES_STATUS.AsString           :=  'A';
    DMPessoa.fdqryTB_PESSOAPES_TIPO_PESSOA.AsString      := 'J';
    DMPessoa.fdqryTB_PESSOAPES_IE_RG.AsString            :=  DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString;
    DMPessoa.fdqryTB_PESSOAPES_ENDERECO.AsString         :=  DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString;
    DMPessoa.fdqryTB_PESSOAPES_NUMERO.AsString           :=  DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString;
    DMPessoa.fdqryTB_PESSOAPES_COMPLEMENTO.AsString      :=  DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString;
    DMPessoa.fdqryTB_PESSOAPES_BAIRRO.AsString           :=  DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString;
    DMPessoa.fdqryTB_PESSOAPES_CIDADE.AsInteger          :=   UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsString).CidId;
    DMPessoa.fdqryTB_PESSOAPES_CEP.AsString              := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString;
    DMPessoa.fdqryTB_PESSOAPES_TELEFONE.AsString         := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_TELEFONE.AsString;
    DMPessoa.fdqryTB_PESSOAPES_FORNECEDOR.AsString       := 'S';
  finally
    UClassPessoa.FinalizarCadastro('CON', 'I');
  end;
  MessageDlg('Fornecedor incluído com sucesso', mtInformation, [mbOK], 0);
  if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
    UClassNotaFiscalRecebidaImportar.CarregarDadosEmitenteXML
  else
  if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
    UClassNotaFiscalRecebidaImportar.CarregarDadosEmitenteXMLCTe;
  AjustarControlesTela;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnIncluirNatOpClick(
  Sender: TObject);
var
  vAberturaNatOp: TParametro;
begin
  inherited;
  vAberturaNatOp.pInteger01 := 0;
  try
    FrmManNaturezaOperacao := TFrmManNaturezaOperacao.Create(Self, 'I', vAberturaNatOp);
    FrmManNaturezaOperacao.ShowModal;
  finally
    FrmManNaturezaOperacao.Release;
  end;
  TNotaFiscalRecebida.AbrirQueryLookups(Acao);
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnIncluirProdutosClick(
  Sender: TObject);
begin
  inherited;
  // Incluir produtos
  try
    if (Trim(TGlobal.GetInstance.EmpcHostApi) <> EmptyStr) then
      raise Exception.Create('Produtos configurados para serem atualizados pela Api não podem ser alterados localmente');

    if (MessageDlg('Tem certeza que deseja incluir todos produtos não relacionados?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;
    TProdutoConf.AbrirQueryConf;
    UClassNotaFiscalRecebidaImportar.IncluirProdutosNaoRelacionados;
    DMProdutoConf.fdqryTB_PRODUTO_CONF.Close;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnLayoutsClick(Sender: TObject);
var
  pAberturaLayout: TParametro;
begin
  FrmCadLayoutGrid := TFrmCadLayoutGrid.Create(Self);
  FrmCadLayoutGrid.vGrid := Self.name;
  FrmCadLayoutGrid.vDescricaoGrid := Self.Caption;
  try
    FrmCadLayoutGrid.ShowModal;
  finally
    FreeAndNil(FrmCadLayoutGrid);
    DMLayoutGrid.fdqryLISTA_LAYOUT.Refresh;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnLimparProdutosClick(
  Sender: TObject);
begin
  inherited;
   try
    if (MessageDlg('Tem certeza que deseja limpar todos produtos relacionados?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;
    UClassNotaFiscalRecebidaImportar.LimparProdutosRelacionados;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnSalvarLayoutClick(
  Sender: TObject);
var
  vLayout: TMemoryStream;
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('Salvando Grade', 1500);
    vLayout := TMemoryStream.Create;
    try
      if not(DMLayoutGrid.fdqryLISTA_LAYOUTLAY_ID.AsInteger > 0) then
        raise Exception.Create('Não existe Layout a ser salvo');

      cxgrdbtblvwItens.StoreToStream(vLayout);
      vLayout.Position := 0;
      DMLayoutGrid.fdqryLISTA_LAYOUT.Edit;
      DMLayoutGrid.fdqryLISTA_LAYOUTLAY_LAYOUT.LoadFromStream(vLayout);
      DMLayoutGrid.fdqryLISTA_LAYOUT.Post;

      if (DMLayoutGrid.fdtrnsLayoutGrid.Active) then
        DMLayoutGrid.fdtrnsLayoutGrid.Commit;
    finally
      FreeAndNil(vHint);
      FreeAndNil(vLayout);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.btnSalvarRelClick(
  Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja salvar relacionamentos?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassNotaFiscalRecebidaImportar.SalvarRelacionamentos();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.AtualizarNCMCEST;
begin
  try
    if (MessageDlg('Tem certeza que deseja Atualizar NCMs e CESTs dos produtos de acordo com o XML ?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassNotaFiscalRecebidaImportar.AtualizarNCMCEST();
  except
    on E : Exception do
    begin
      MessageDlg('Erro ao Atualizar NCM / CEST.', mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.CadastrarConversoMultiplicandoporX1Click(
  Sender: TObject);
begin
  inherited;
  IncluirConversaoUNX;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.CarregarDadosNatOp;
begin
  if (dbedtXML_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(dbedtXML_NATUREZA_OPERACAO.text));
  if (vNaturezaOperacao.NopId = 0) then
  begin
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.Clear;
    dbedtXML_NATUREZA_OPERACAO.SetFocus;
    raise Exception.Create('Natureza de operação informada não Existe');
  end;
  if (vNaturezaOperacao.NopEmitirReceber = 'E') then
  begin
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.Clear;
    dbedtXML_NATUREZA_OPERACAO.SetFocus;
    raise Exception.Create('Natureza de operação informada deve ser de RECEBIMENTO');
  end;
  if (vNaturezaOperacao.NopStatus = 'I') then
  begin
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.Clear;
    dbedtXML_NATUREZA_OPERACAO.SetFocus;
    raise Exception.Create('Natureza de operação INATIVA não pode ser informada na Nota Fiscal.');
  end;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_GERAR_FINANCEIRO.AsString := vNaturezaOperacao.NopGeraFinanceiro;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_PROD_EMIT.AsString := vNaturezaOperacao.NopTipoPadraoEnt;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_MARKUP_PADRAO.AsCurrency := vNaturezaOperacao.NopMarkupPadraoEnt;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_IPI_IMPORTAR.AsString := vNaturezaOperacao.NopIPIEnt;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_TIPO_DT_ENTRADA.AsString := vNaturezaOperacao.NopTipoDtEntrada;
  if (vNaturezaOperacao.NopPlanoContas > 0) then
    DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CONTA_CREDITO.AsInteger := vNaturezaOperacao.NopPlanoContas;

  if vNaturezaOperacao.NopModelo <> '57' then
  DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DADOS_ADIC.AsString := iif((vNaturezaOperacao.NopMsgFiscal.MsgDescricao <> EmptyStr),
                                                                         vNaturezaOperacao.NopMsgFiscal.MsgDescricao + SlineBreak, '') +
                                                                         DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Items[0].NFe.InfAdic.infCpl
  else
  DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_DADOS_ADIC.AsString := iif((vNaturezaOperacao.NopMsgFiscal.MsgDescricao <> EmptyStr),
                                                                         vNaturezaOperacao.NopMsgFiscal.MsgDescricao + SlineBreak, '');


end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.CarregarDadosVariacao;
var
  objVariacao: TProdutoVariacao;
begin
  if (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit]) then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

  if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger > 0) then
  begin
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESC_VARIACAO.Clear;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

    Exit;
  end;

  objVariacao := TProdutoVariacao.RetornarDadosVariacao(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                                        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger,
                                                        EmptyStr);

  try
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESC_VARIACAO.AsString := Copy(objVariacao.PrvDescricao , 1, 100);
  finally
    FreeAndNil(objVariacao);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.CarregarLayout;
var
  vLayout: TMemoryStream;
begin
  if (DMLayoutGrid.fdqryLISTA_LAYOUTLAY_LAYOUT.AsString = EmptyStr) then
    exit;
  vLayout := TMemoryStream.Create;
  try
    DMLayoutGrid.fdqryLISTA_LAYOUTLAY_LAYOUT.SaveToStream(vLayout);
    vLayout.Position := 0;
    cxgrdbtblvwItens.RestoreFromStream(vLayout);
  finally
    FreeAndNil(vLayout);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.cbbLayoutPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  CarregarLayout;
  btnSalvarLayout.Visible := DMLayoutGrid.fdqryLISTA_LAYOUTLAY_USUARIO.AsInteger = TGlobal.GetInstance.UsuId;
  lblLayout.Left := 5000;
  cbbLayout.Left := 6000;
  btnSalvarLayout.Left := 7000;
  btnLayouts.Left := 8000;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.cxgrdbtblvwItensEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
var
  vProdutoBarras: TProdutoCodBarras;
begin
  inherited;
  if (Key = VK_RETURN) or (Key = VK_LEFT) or (Key = VK_RIGHT) or (Key = VK_UP) or (Key = VK_DOWN) then
  begin
    if (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
    try
      if (length(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString) = 13)
         or (length(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString) = 14) then
      begin
            DMNotaFiscalRecebida.fdmtbXML_ITENS.edit;
            vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString);
            if vProdutoBarras.PrdcProduto > 0 then
            begin
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := vProdutoBarras.PrdcProduto;
              DMNotaFiscalRecebida.fdmtbXML_ITENS.post;
              UClassNotaFiscalRecebidaImportar.CarregarDadosProdutoXML('ID');
              try
                DMNotaFiscalRecebida.fdmtbXML_ITENS.next;
                cxgrdbtblvwItensITEM_COD_PROD.FocusWithSelection;
              except
              end;
            end
            else
            begin
              MessageDlg('Código de Barras não Cadastrado!', mtWarning, [mbOK], 0);
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.Clear;
              DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.clear;
              DMNotaFiscalRecebida.fdmtbXML_ITENS.post;
            end;
      end
      else
      UClassNotaFiscalRecebidaImportar.CarregarDadosProdutoXML('CODIGO');
      UClassNotaFiscalRecebidaImportar.CarregarConvUnXML(false);
      UClassNotaFiscalRecebidaImportar.CarregarDadosVariacao;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdmtbXML_ITENS), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.cxgrdbtblvwItensFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  vControleProduto := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
  btnGrade.Visible := ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString = 'G') and
                       //(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency = 0) and
                       (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger = 0));
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.cxgrdbtblvwItensITEM_CONVERTER_UNIDPropertiesChange(
  Sender: TObject);
begin
  inherited;

  if DMNotaFiscalRecebida.fdmtbXML_ITENS.Active then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

  if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = '') then
  begin
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString = 'S') then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE_ORIGINAL.AsCurrency;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UNID_ORIGINAL.AsString;
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

      if (DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) then
      begin
        // Filtro a variação para saber quais foram usadas
        DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filtered := false;
        DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filter := 'VAR_SEQ = ' +  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsString;
        DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.filtered := True;

        if (DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.RecordCount > 0) Then
        begin
          DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.first;
          while not(DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Eof) do
          begin
            DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Edit;
              DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAOVAR_QTDE.Clear;
            DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Post;
            DmNotaFiscalRecebida.fdmtbXML_ITENS_VARIACAO.Next;
          end;
        end;
      end;
    end
    else
      AbrirPesquisaUnidadeConversao;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.cxgrdbtblvwItensITEM_ICMS_CSOSNCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
var TributadoSN, STSN, TributadoN, STN, CFOPT: string;
begin
  inherited;
     TributadoSN := '101|102|103|400' ;
     STSN        := '201|202|203|300|500';

     TributadoN := '00|20|40' ;
     STN        := '10|30|50|51|60|70'  ;

     CFOPT       := '5556|6556|5101|5102|6101|6102';

     if AViewInfo.text = '' then Exit;

      try
      if  (pos((AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_ICMS_CSOSN.Index]) , TributadoSN) > 0) and
          (pos(AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_CFOP_XML.Index], CFOPT) = 0)  then
      begin
         ACanvas.Canvas.Font.Color := clBlack;
         ACanvas.Canvas.Font.Style := [fsBold];
         ACanvas.Canvas.Brush.Color := $0000EAEA;
      end;

      if  (pos((AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_ICMS_CSOSN.Index]) , STSN) > 0) and
          (pos(AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_CFOP_XML.Index], CFOPT) > 0)  then
      begin
         ACanvas.Canvas.Font.Color := clBlack;
         ACanvas.Canvas.Font.Style := [fsBold];
         ACanvas.Canvas.Brush.Color := $0000EAEA;
      end;
      except

      end;


end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.cxgrdbtblvwItensITEM_ICMS_CSTCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);

  var TributadoSN, STSN, TributadoN, STN, CFOPT: string;
begin
  inherited;

     TributadoSN := '101|102|103|400' ;
     STSN        := '201|202|203|300|500';

     TributadoN := '00|20|40' ;
     STN        := '10|30|50|51|60|70'  ;

     CFOPT       := '5556|6556|5101|5102|6101|6102';

      if AViewInfo.text = '' then Exit;

      try
      if  (pos((AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_ICMS_CST.Index]) , TributadoN) > 0) and
          (pos(AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_CFOP_XML.Index], CFOPT) = 0)  then
      begin
         ACanvas.Canvas.Font.Color := clBlack;
         ACanvas.Canvas.Font.Style := [fsBold];
         ACanvas.Canvas.Brush.Color := $0000EAEA;
      end;

      if  (pos((AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_ICMS_CST.Index]) , STN) > 0) and
          (pos(AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_CFOP_XML.Index], CFOPT) > 0)  then
      begin
         ACanvas.Canvas.Font.Color := clBlack;
         ACanvas.Canvas.Font.Style := [fsBold];
         ACanvas.Canvas.Brush.Color := $0000EAEA;
      end;
      except

      end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.cxgrdbtblvwItensITEM_NCM_XMLCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
      try
          if  AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_NCM.Index] <> AViewInfo.GridRecord.Values[cxgrdbtblvwItensITEM_NCM_XML.Index] then
          begin
             ACanvas.Canvas.Font.Color := clBlack;
             ACanvas.Canvas.Font.Style := [fsBold];
             ACanvas.Canvas.Brush.Color := $0000EAEA;
          end;

      except

      end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.cxGridDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if (DMNotaFiscalRecebida.fdmtbXML_ITENS_LOTEpTipoProduto.AsString = 'V') then
  begin
    cxGridDBTableView1nLote.Caption := 'Chassi';
    cxGridDBTableView1dFab.Visible := False;
    cxGridDBTableView1dVal.Visible := False;
    cxGridDBTableView1vAnoFab.Visible := True;
    cxGridDBTableView1vAnoMod.Visible := True;
  end
  else
  begin
    cxGridDBTableView1nLote.Caption := 'Número Lote';
    cxGridDBTableView1dFab.Visible := True;
    cxGridDBTableView1dVal.Visible := True;
    cxGridDBTableView1vAnoFab.Visible := False;
    cxGridDBTableView1vAnoMod.Visible := False;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.dbedtXML_NATUREZA_OPERACAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassNaturezaOperacao.AbrirQueryPesquisa('A', 'R');
    FrmPesquisar := TFrmPesquisar.Create(Self, DMNaturezaOperacao.fdqryPESQUISA_NAT_OP, 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        dbedtXML_NATUREZA_OPERACAO.Text := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsString;
        CarregarDadosNatOp;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.dbedtXML_NATUREZA_OPERACAOEnter(
  Sender: TObject);
begin
  inherited;
  vNatControle := DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.Asinteger;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.dbedtXML_NATUREZA_OPERACAOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
    if (vNatControle <> DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.Asinteger) then
    begin
      RecarregarItens;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.DesmarcarConversaoUnidade;
begin
  if DMNotaFiscalRecebida.fdmtbXML_ITENS.Active then
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

  DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
    DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CONVERTER_UNID.AsString := 'N';
  DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  vUsuLayout: TUsuLayout;
begin
  inherited;
  vUsuLayout := TUsuLayout.Create;
  try
    vUsuLayout.ULayUsuario := TGlobal.GetInstance.UsuId;
    vUsuLayout.ULayLayout  := DMLayoutGrid.fdqryLISTA_LAYOUTLAY_ID.AsInteger;
    vUsuLayout.ULayGrid    := Self.Name;
    vUsuLayout.ULayGridDescricao := 'Imp XML Itens';
    vUsuLayout.ULayBloquear := '';

    UClassLayoutGrid.IncluirLayoutUsuario(vUsuLayout);
  finally
    FreeAndNil(vUsuLayout);
  end;

  // Limpar Dados dos Memory Table e do componente AcbrNFe
  UClassNotaFiscalRecebidaImportar.LimparDadosXML;
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Close;
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Close;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Close;
  DMNotaFiscalRecebida.fdmtbXML_ITENS.Close;
  DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Close;

//  UClassProdCor.FecharQueryPesquisa;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnAbrirXMLClick(Sender)
  else
  if (Key = VK_F2) then
    btnAbrirProdutosClick(Sender)
  else
  if (Key = VK_F3) then
    btnIncluirProdutos.Click
  else
  if (Key = VK_F7) then
    btnLimparProdutos.Click
  else
  if (Key = VK_F8) then
    btnGrade.Click
  else
  if (Key = VK_F10) then
    btniMendes.Click
  else if (Key = vk_insert) then
  begin
    actIncluirProdutoExecute(self);
  end
  else if (Shift = [ssAlt]) and (Key = vk_return) then
  begin
    if DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString = '' then
      actPesquisarProdutoExecute(self)
    else
      actAlterarProdutoExecute(self);
  end
  else if (Key = VK_F6) and (pgcManutencao.ActivePage = tsDadosPrincipais)  and (btnIncluirFornecedor.Enabled) then
  begin
      btnIncluirFornecedor.Click;
  end
  else
  begin
    if (pgcManutencao.ActivePage = tsItens) and (Key = VK_F6) and (btnSalvarRel.Enabled) then
      btnSalvarRel.Click;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.FormShow(Sender: TObject);
begin
  inherited;
  IniciarLayout();
  btnConfirmar.Visible := False;
  btnCancelar.Visible := False;
  btnAbrirProdutos.Visible := False;
  btnAbrirXML.Visible := False;
  btnProximo.Visible := False;

  if (Trim(TGlobal.GetInstance.EmpcHostApi) <> EmptyStr) then
  begin
    btnIncluirProdutos.Visible := False;
    cxgrdbtblvwItensITEM_COD_PROD.Properties.Buttons[1].Visible := False;
    cxgrdbtblvwItensITEM_COD_PROD.Properties.Buttons[2].Visible := False;
  end;


  btnConfirmar.Visible := True;
  btnCancelar.Visible := True;
  btnAbrirProdutos.Visible := True;
  btnAbrirXML.Visible := True;
  btnProximo.Visible := True;
  btnConfirmar.Caption := 'Importar [F12]';
  pgcManutencao.ActivePage := tsDadosPrincipais;
  btnAbrirXML.Click;

  btnConfirmar.Left := 0;
  btnCancelar.Left := 0;
  btnAbrirProdutos.Left := 0;
  btnIncluirProdutos.Left := 0;
  btnLimparProdutos.Left := 0;
  btnAbrirXML.Left := 0;
  btnProximo.Left := 0;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.IniciarLayout;
var
  Permissao: TPermissao;
  Aview: TcxGridDBTableView;
  vArquivoGrid: TMemoryStream;
  vTitulo: TStringList;
  vUsuLayout: TUsuLayout;
begin
  UClassLayoutGrid.AbrirQueryLayout(Self.Name);
  vArquivoGrid := TMemoryStream.Create;
  try
    cxgrdbtblvwItens.StoreToStream(vArquivoGrid);
    vArquivoGrid.Position := 0;
    if not(DMLayoutGrid.fdqryLISTA_LAYOUT.RecordCount > 0) then
    begin
      vTitulo := TStringList.Create;
      vTitulo.Add('#NOME_FANTASIA');
      vTitulo.Add(Self.Caption);
      UClassLayoutGrid.IncluirLayoutPadrao(Self.Name, 'ITENS IMP XML', vArquivoGrid, vTitulo);
      FreeAndNil(vTitulo);
    end
    else
    begin
      UClassLayoutGrid.AtualizarLayoutPadrao(Self.Name, vArquivoGrid);
    end;
  finally
    FreeAndNil(vArquivoGrid);
    AbrirQueryLayout(Self.Name);
  end;

  vUsuLayout := UClassLayoutGrid.RetornarDadosLayoutUsuario(Self.Name);
  try
    if (vUsuLayout.ULayLayout > 0) then
      DMLayoutGrid.fdqryLISTA_LAYOUT.Locate('lay_id', vUsuLayout.ULayLayout, [])
    else
      DMLayoutGrid.fdqryLISTA_LAYOUT.Locate('lay_padrao', 'S', []);
    cbbLayout.Text := DMLayoutGrid.fdqryLISTA_LAYOUTLAY_DESCRICAO.AsString;
    CarregarLayout;
    cbbLayout.Enabled := (vUsuLayout.ULayBloquear <> 'S');
    btnLayouts.Visible := (vUsuLayout.ULayBloquear <> 'S');
    cxgrdbtblvwItens.OptionsCustomize.ColumnsQuickCustomization := (vUsuLayout.ULayBloquear <> 'S');

  finally
    FreeAndNil(vUsuLayout);
  end;

  lblLayout.Left := 5000;
  cbbLayout.Left := 6000;
  btnSalvarLayout.Left := 7000;
  btnLayouts.Left := 8000;

end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.pgcManutencaoChange(
  Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsItens) Then
  begin
    btnGrade.Visible := (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString = 'G');
    btniMendes.Visible := (TGlobal.GetInstance.EmpiMendesAtivo = 'S');
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.RecarregarItens;
begin
  if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
  begin
    DMNotaFiscalRecebida.fdmtbXML_ITENS.Open;
    DMNotaFiscalRecebida.fdmtbXML_ITENS.EmptyDataSet;
    DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Open;
    DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.EmptyDataSet;
    // Carregar Itens
    UClassNotaFiscalRecebidaImportar.CarregarItensXML(False);
    // Carregar Dados Financeiro
    UClassNotaFiscalRecebidaImportar.CarregarFinanceiro;
  end
end;

function TFrmManNotaFiscalRecebidaImportarXMLNovo.ValidarCampos(
  var mensagem: string): Boolean;
var
  registro: TBookmark;
  vQtdeGrade: Currency;
begin
  if not (DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_NATUREZA_OPERACAO.AsInteger > 0) then
  begin
    mensagem := 'Natureza de operação não informada - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtXML_NATUREZA_OPERACAO.SetFocus;
    Result := False;
    Exit;
  end;
  // Se Fornecedor não encontrado
  if not (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0) then
  begin
    mensagem := 'Fonecedor não encontrado!' + sLineBreak + 'Para importar XML é preciso incluir o Fornecedor - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  if (Trim(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString) = EmptyStr) then
  begin
    mensagem := 'Chave de acesso não informada.' + sLineBreak + 'Documento pode não estar autorizado - VERIFIQUE';
    Result := False;
    Exit;
  end
  else
  if (TNotaFiscalRecebida.VerificarExistenciaChaveAcesso(mensagem, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString)) then
  begin
    Result := False;
    Exit;
  end;

  // bloquear dar entrada em nota com cnpj diferente da empresa logada
  if (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString)
     and (TGlobal.getInstance.EmpnBloquearEntradaDif = 'S') then
  begin
    mensagem := 'CNPJ do Destinatário não é igual o da empresa logada!' + sLineBreak + 'Não é possivel importar XML - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;

  // Verificar se Todos os Itens da NFe
  DMNotaFiscalRecebida.fdmtbXML_ITENS.DisableControls;
  registro := DMNotaFiscalRecebida.fdmtbXML_ITENS.GetBookmark;
  try
    DMNotaFiscalRecebida.fdmtbXML_ITENS.First;
    while not(DMNotaFiscalRecebida.fdmtbXML_ITENS.Eof) do
    begin
      //Verificar se Todos os Itens da NFe tiveram os produtos associados
      if not (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
      begin
        mensagem := 'Produto do item: ' + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsString + ' não informado - VERIFIQUE';
        Result := False;
        Exit;
      end;
      //Verificar se Todos os Itens da NFe tiveram os produtos associados
      if not (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString <> EmptyStr) then
      begin
        mensagem := 'UN do item: ' + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsString + ' não informado - VERIFIQUE';
        Result := False;
        Exit;
      end;

      // Verificar se todos os CFOPs informados existem
      if (UClassCFOP.RetornarDadosCFOP(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString).CfopCodigo = EmptyStr) then
      begin
        mensagem := 'CFOP do item: ' + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsString + ' não existe na base de dados - VERIFIQUE';
        Result := False;
        Exit;
      end;

      //varro pra pegar a quantidade digita na variação e uso para proporção do imposto
      if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_TIPO_PRODUTO.AsString ='G') then
      begin
        if ((DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_GRADE_QTDE_DIGITADA.AsCurrency = 0) and
            not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VARIACAO.AsInteger > 0))
        then
        begin
          mensagem := 'VARIAÇÃO/GRADE do item ' + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ.AsString +
                      ' ' +
                      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString +
                      slinebreak +
                      'não foi informada. - VERIFIQUE';
          Result := False;
          Exit;
        end;
      end;

      DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
    end;
  finally
    if (Registro <> nil) and (DMNotaFiscalRecebida.fdmtbXML_ITENS.RecordCount > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENS.GotoBookmark(Registro);
      DMNotaFiscalRecebida.fdmtbXML_ITENS.FreeBookmark(Registro);
    end;
    DMNotaFiscalRecebida.fdmtbXML_ITENS.EnableControls;
  end;

  Result:= True;
end;

procedure TFrmManNotaFiscalRecebidaImportarXMLNovo.IncluirConversaoUNX;
var
  vParametroProduto: TParametro;
  vParametroUN: TParametro;
  qtde: string;
  Conversao: real;
  vUnidadeMedida: TUnidadeMedida;
  vProdCodBarras: TProdutoCodBarras;
begin
  try
    if (Trim(TGlobal.GetInstance.EmpcHostApi) <> EmptyStr) then
    raise Exception.Create('Produtos configurados para serem atualizados pela Api não podem ser alterados localmente');

    if not(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
      raise Exception.Create('Produto deve ser informado antes da Unidade Medida - VERIFIQUE!');

    InputQuery('Incluir Conversão Unidade', 'Digite a Conversão de unidade para ' + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString + ' do produto ' +
               DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_DESCRICAO.asstring, qtde);
    try
     Conversao := StrtoFloat(qtde);
     if (conversao > 0) and (trim(qtde) = '') then
       raise Exception.create('Quantidade de conversão inválida!');
    except
       raise Exception.create('Quantidade de conversão inválida!');
    end;

    vParametroProduto.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
    UClassProduto.IniciarCadastro('A', vParametroProduto);
    try
       InitParametro(vParametroUN);
      if length(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS_DUN14.asstring) = 14 then
            vParametroUN.pString02 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS_DUN14.AsString
      else if length(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.asstring) = 14 then
            vParametroUN.pString02 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString;

      vParametroUN.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
      vParametroUN.pInteger02 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_SEQ_UN_CONV.AsInteger;
      vParametroUN.pString01 := UPPERCASE(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString);

      try
        vUnidadeMedida:=  UClassUnidadeMedida.RetornarDadosUnidadeMedida(UPPERCASE(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString));
        if vUnidadeMedida.UnSigla = '' then
        begin
            UClassUnidadeMedida.IniciarCadastro('I',vParametroUN);
            DmUnidadeMedida.fdqryTB_UNIDADE_MEDIDAUN_SIGLA.asString := UPPERCASE(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString);
            DmUnidadeMedida.fdqryTB_UNIDADE_MEDIDAUN_DESCRICAO.asString := UPPERCASE(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString) + ' ' + FloatToStr(Conversao);
            DmUnidadeMedida.fdqryTB_UNIDADE_MEDIDAUN_PESAVEL.asString := 'N';
            DmUnidadeMedida.fdqryTB_UNIDADE_MEDIDAUN_CASAS_DECIMAIS.asInteger := -1;
            UClassUnidadeMedida.FinalizarCadastro('CON', 'I');
        end;

      finally
        FreeAndNIl(vUnidadeMedida)
      end;

      UClassProduto.AbrirQueryPesquisaUnidade(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                            DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger,
                                            'C', getDate);

      if DmProduto.fdqryPESQUISA_UNIDADE.locate('PRDU_UNIDADE', vParametroUN.pString01, [loCaseInsensitive]) then
      begin
           if  ((DmProduto.fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO.asstring = 'M') and
               (DmProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.asFloat <> Conversao)) then
             raise Exception.Create('Já existe uma conversão da unidade ' + vParametroUN.pString01 + ' com a conversão de ' + DmProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.asString + #13 +
                                     'Crie uma conversão manualmente clicando no incluir (+).' );
      end
      else
      begin
          UClassProduto.IniciarCadastroProdUnidade('I', vParametroUN);
          DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_UTILIZAR_VENDA.AsString := 'N';
          DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_UTILIZAR_COMPRA.AsString := 'S';

          DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_PRECO_CUSTO.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.ascurrency;
          DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_PRECO_COMPRA.AsCurrency := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.ascurrency;
          DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_FATOR_CONVERSAO.asstring := 'M';
          DMProduto.fdqryTB_PRODUTO_UNIDADEPRDU_QUANTIDADE.asfloat := Conversao;

          if vParametroUN.pString02 <> '' then
          begin
                try
                      vProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(vParametroUN.pString02));
                      try
                        if (vProdCodBarras.PrdcProduto > 0) then
                          raise Exception.Create('Código de Barras já pertence ao Produto de Código: ' + IntToStr(vProdCodBarras.PrdcProduto) + ' - VERIFIQUE');
                      finally
                        FreeAndNil(vProdCodBarras);
                      end;

                      UClassProduto.IncluirCodigoBarras(Trim(vParametroUN.pString02));
                except
                      on E : Exception do
                      begin
                        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
                      end;
                end;
          end;
          UClassProduto.FinalizarCadastroProdUnidade('CON', 'A');
      end;

      if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsInsert, dsEdit]) then
            DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

          DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString := UPPERCASE(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN_FORN.AsString);

          DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

          UClassNotaFiscalRecebidaImportar.CarregarConvUnXML;
    finally

      UClassProduto.FinalizarCadastro('CON', 'A');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;



end.
