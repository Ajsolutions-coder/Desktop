unit UManNotaFiscalRecebidaImportarXML;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxEdit, Data.DB, cxGridLevel,
  cxGridCustomTableView, cxGridDBTableView,
  cxGrid, FireDAC.Comp.DataSet, cxContainer,
  cxDBEdit, UClassFornecedor,

  JvDBCombobox, JvDBControls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxButtonEdit, cxDBLookupComboBox,
  cxImageComboBox, cxGridTableView, cxGridCustomView, cxMaskEdit, cxSpinEdit,
  cxTimeEdit, JvToolEdit, cxMemo, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvBaseEdits, cxTextEdit, cxCurrencyEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, System.Actions, Vcl.ActnList, XMLDoc, XMLIntf, Xml.xmldom,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus,
  dxDateRanges, dxScrollbarAnnotations, cxButtons, dxSkinWXI, dxUIAClasses,
  dxBarBuiltInMenu, cxPC;

type
  TFrmManNotaFiscalRecebidaImportarXML = class(TFrmManPadrao)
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
    tsItens: TcxTabSheet;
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
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1ITEM_SEQ: TcxGridDBColumn;
    cxGridDBTableView1ITEM_COD_PROD: TcxGridDBColumn;
    cxGridDBTableView1ITEM_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1ITEM_PROD_ID: TcxGridDBColumn;
    cxGridDBTableView1ITEM_PROD_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1ITEM_UN: TcxGridDBColumn;
    cxGridDBTableView1ITEM_QTDE: TcxGridDBColumn;
    cxGridDBTableView1ITEM_VALOR_UNITARIO: TcxGridDBColumn;
    cxGridDBTableView1ITEM_VALOR_TOTAL: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1ITEM_CFOP: TcxGridDBColumn;
    cxGridDBTableView1ITEM_NCM: TcxGridDBColumn;
    cxGridDBTableView1ITEM_VALOR_DESC: TcxGridDBColumn;
    cxGridDBTableView1ITEM_VALOR_ACRES: TcxGridDBColumn;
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
    lbl19: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    lbl24: TLabel;
    dbedtXML_MODELO: TcxDBTextEdit;
    dbedtXML_SERIE: TcxDBTextEdit;
    dbedtXML_NUMERO: TJvDBCalcEdit;
    dbedtXML_CHAVE_ACESSO: TcxDBTextEdit;
    lbl25: TLabel;
    dbedtNF_DATA_SAIDA: TJvDBDateEdit;
    lbl26: TLabel;
    dbtmrXML_HR_SAIDA: TcxDBTimeEdit;
    lbl12: TLabel;
    dbcbbXML_TIPO_FRETE: TJvDBComboBox;
    dbedtXML_NAT_OP: TcxDBTextEdit;
    lbl13: TLabel;
    dbedtEMI_TELEFONE: TcxDBTextEdit;
    lbl16: TLabel;
    dbedtDEST_TELEFONE: TcxDBTextEdit;
    pgcEmitente: TcxPageControl;
    tsCliente: TcxTabSheet;
    tsFornecedor: TcxTabSheet;
    pnlCliente: TPanel;
    pnlFornecedor: TPanel;
    btnAlterarFornecedor: TSpeedButton;
    btnIncluirFornecedor: TSpeedButton;
    lbl10: TLabel;
    dbedtEMI_FORNECEDOR: TcxDBTextEdit;
    lblFornecedorNaoEncontrado: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl11: TLabel;
    dbedtEMI_CLIENTE: TcxDBTextEdit;
    lblClienteNaoEncontrado: TLabel;
    tsFinceiro: TcxTabSheet;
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
    cxgrdGridDBTableView1ITEM_PROD_BARRAS: TcxGridDBColumn;
    cxGridDBTableView1ITEM_ICMS_CSOSN: TcxGridDBColumn;
    cxGridDBTableView1ITEM_ICMS_CST: TcxGridDBColumn;
    cxGridDBTableView1ITEM_ICMS_BC: TcxGridDBColumn;
    cxGridDBTableView1ITEM_ICMS_VALOR: TcxGridDBColumn;
    cxGridDBTableView1ITEM_ICMS_ALIQ: TcxGridDBColumn;
    actlstProduto: TActionList;
    actPesquisarProduto: TAction;
    actIncluirProduto: TAction;
    actAlterarProduto: TAction;
    cxGridDBTableView1ITEM_CFOP_NF: TcxGridDBColumn;
    cxGridDBTableView1ITEM_CEST: TcxGridDBColumn;
    cxGridDBTableView1ITEM_PINTAR_NCM: TcxGridDBColumn;
    cxGridDBTableView1ITEM_PINTAR_CEST: TcxGridDBColumn;
    cxGridDBTableView1ITEM_TIPO_PRODUTO: TcxGridDBColumn;
    XMLDocument1: TXMLDocument;
    btnAbrirXML: TcxButton;
    btnAbrirProdutos: TcxButton;
    btnAtualizaDados: TcxButton;
    btnAtualizaAssociacao: TcxButton;
    procedure btnAbrirXMLClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
    procedure btnIncluirFornecedorClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGridDBTableView1EditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAbrirProdutosClick(Sender: TObject);
    procedure actPesquisarProdutoExecute(Sender: TObject);
    procedure actIncluirProdutoExecute(Sender: TObject);
    procedure cxGridDBTableView1FocusedItemChanged(
      Sender: TcxCustomGridTableView; APrevFocusedItem,
      AFocusedItem: TcxCustomGridTableItem);
    procedure cxGridDBTableView1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure cxGridDBTableView1ITEM_NCMCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxGridDBTableView1ITEM_CESTCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnAtualizaDadosClick(Sender: TObject);
    procedure actAlterarProdutoExecute(Sender: TObject);
    procedure btnAtualizaAssociacaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalRecebidaImportarXML: TFrmManNotaFiscalRecebidaImportarXML;
  vTipoEmitente: string; // C - CLIENTE, F - FORNCEDOR;
  vGeraFinanceiro: string; // S - SIM, N - NÃO
  vControleProduto: Integer;
implementation

{$R *.dfm}

uses UDMNotaFiscalRecebida, UDMProduto, UClassProduto, UntPesquisar,
  UClassGlobal, UManFornecedor, UClassNotaFiscalRecebida, UManProduto,
  UClassCidade, UClassProdCor, UClassNaturezaOperacao, UManCliente,
  UClassCliente, UClassCFOP, UCadProduto, UFrmPesquisarProduto,
  UManNotaFiscalRecebidaListarXMLs, UClassNotaFiscalImportarXML, UManProdXMLImportacao, UDMBase;

procedure TFrmManNotaFiscalRecebidaImportarXML.actAlterarProdutoExecute(Sender: TObject);
var
  vAberturaProduto: TParametro;

begin
  inherited;
  try
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString = EmptyStr) then
      raise Exception.Create('CÓDIGO PRODUTO está vazio. Verfique!!!');

    vAberturaProduto.pTransacao := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    vAberturaProduto.pInteger01  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;

    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal
    finally
      FrmManProduto.Release;
    end;

    CarregarDadosProdutoXML();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.actIncluirProdutoExecute(Sender: TObject);
var
  vAberturaProduto: TParametro;
  vProdutoCodBarras: TProdutoCodBarras;
  vBarrasXML: string;
begin
  inherited;
  try
    vBarrasXML := TGlobal.GetInstance.RemovePalavra(
                    Trim(DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString),
                    'SEM GTIN');

    vProdutoCodBarras := UClassProduto.RetonarProdutoCodBarras(vBarrasXML, True);
    try
      if (vProdutoCodBarras.PrdcProduto > 0) and (vProdutoCodBarras.PrdcStatus <> 'I') then
        raise Exception.Create('Código de barras já existe no produto código: ' +
                               IntToStr(vProdutoCodBarras.PrdcProduto));
    finally
      FreeAndNil(vProdutoCodBarras);
    end;

    FillChar(vAberturaProduto, SizeOf(vAberturaProduto), 0);

    vAberturaProduto.pTransacao := DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida;
    vAberturaProduto.pInteger01 := 0;
    vAberturaProduto.pString01  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString;
    vAberturaProduto.pString02  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString;
    vAberturaProduto.pString03  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;

    if DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString <> EmptyStr then
      vAberturaProduto.pString05 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CEST.AsString;

    if DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_PRODUTO_COM_IMPOSTO.AsString = 'S' then
      vAberturaProduto.pCurrency01 :=
        TGlobal.GetInstance.Arredondar(
          (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_TOTAL.AsCurrency
           - DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_DESC.AsCurrency
           + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_ACRES.AsCurrency
           + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_FRETE.AsCurrency
           + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_SEGURO.AsCurrency
           + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_ICMS_ST_VALOR.AsCurrency
           + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_FCP_ST_VALOR.AsCurrency
           + DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_IPI_VALOR.AsCurrency)
          / DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_QTDE.AsCurrency, 2)
    else
      vAberturaProduto.pCurrency01 :=
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_VALOR_UNITARIO.AsCurrency;

    if DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> 'SEM GTIN' then
      vAberturaProduto.pString04 :=
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString;

    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    try
      if FrmManProduto.ShowModal = mrOk then
      begin
        // IMPORTANTE:
        // Como o produto foi incluído usando a transação da nota,
        // precisa confirmar a transação para a pesquisa enxergar o produto.
        if DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active then
          DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.CommitRetaining;

        // Atualiza o item do XML com o produto criado
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger :=
          FrmManProduto.ParametroAbertura.pInteger01;
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

        // Fecha a pesquisa antiga para não ficar cacheada
        UClassProduto.FecharQueryPesquisa;

        // Recarrega os dados do produto no XML
        CarregarDadosProdutoXML;
      end;
    finally
      FrmManProduto.Release;
      FrmManProduto := nil;
    end;

  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;


procedure TFrmManNotaFiscalRecebidaImportarXML.actPesquisarProdutoExecute(
  Sender: TObject);
begin
  inherited;
  try
    // Colocar MemoryTable de Itens em Edição
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        UClassNotaFiscalRecebida.CarregarDadosProduto;
      end;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa;
    end;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;

    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.AjustarControlesTela;
var
  vObjFornecedor: TFornecedor;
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

  btnAbrirXML.Visible := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString = EmptyStr);

  // Se Encontrar ID do Fornecedor Comparar os dados do XML com BD e colocar em vermelho Campos diferentes
  if (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0) then
  begin
    vObjFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger);
    // nome
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString) <> UpperCase(vObjFornecedor.ForRSocialNome) then
      dbedtEMI_NOME.Style.Font.Color := clRed
    else
      dbedtEMI_NOME.Style.Font.Color := clBlack;
    // Inscrição Estadual
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString) <> UpperCase(vObjFornecedor.ForIeRg) then
      dbedtEMI_IE.Style.Font.Color := clRed
    else
      dbedtEMI_IE.Style.Font.Color := clBlack;
    // Endereço
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString) <> UpperCase(vObjFornecedor.ForEndereco) then
      dbedtEMI_ENDERECO.Style.Font.Color := clRed
    else
      dbedtEMI_ENDERECO.Style.Font.Color := clBlack;
    // Numero
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString) <> UpperCase(vObjFornecedor.ForNumero) then
      dbedtEMI_NUMERO.Style.Font.Color := clRed
    else
      dbedtEMI_NUMERO.Style.Font.Color := clBlack;
    // Complemento
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString) <> UpperCase(vObjFornecedor.ForComplemento) then
      dbedtEMI_COMPL.Style.Font.Color := clRed
    else
      dbedtEMI_COMPL.Style.Font.Color := clBlack;
    // Bairro
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString) <> UpperCase(vObjFornecedor.ForBairro) then
      dbedtEMI_BAIRRO.Style.Font.Color := clRed
    else
      dbedtEMI_BAIRRO.Style.Font.Color := clBlack;

    // Cidade
    try
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CIDADE.AsString) <> UpperCase(vObjFornecedor.ForCidade.CidNome) then
        dbedtEMI_CIDADE.Style.Font.Color := clRed
      else
        dbedtEMI_CIDADE.Style.Font.Color := clBlack;
    except

    end;

    // UF
    try
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString) <> UpperCase(vObjFornecedor.ForCidade.CidUF) then
        dbedtEMI_UF.Style.Font.Color := clRed
      else
        dbedtEMI_UF.Style.Font.Color := clBlack;
    except

    end;

    // Cod Municpio
    try
      if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsString) <> UpperCase(vObjFornecedor.ForCidade.CidCodMunicipio) then
        dbedtEMI_COD_MUNICIPIO.Style.Font.Color := clRed
      else
        dbedtEMI_COD_MUNICIPIO.Style.Font.Color := clBlack;
    except

    end;

    // CEP
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString) <> UpperCase(vObjFornecedor.ForCep) then
      dbedtEMI_CEP.Style.Font.Color := clRed
    else
      dbedtEMI_CEP.Style.Font.Color := clBlack;
  end;

  if (vTipoEmitente = 'C') then
  begin
    pgcEmitente.ActivePage := tsCliente;
    lblClienteNaoEncontrado.Visible := ((DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger > 0));
    btnIncluirCliente.Enabled := (not(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger > 0));
    btnAlterarCliente.Enabled := (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger > 0);
  end
  else
  if (vTipoEmitente = 'F') then
  begin
    pgcEmitente.ActivePage := tsFornecedor;
    lblFornecedorNaoEncontrado.Visible := (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0);
    btnIncluirFornecedor.Enabled := (not(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0));
    btnAlterarFornecedor.Enabled := (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0);
  end;

  if not(vObjFornecedor = Nil) then
  begin
    if (vObjFornecedor.ForId > 0) then
      lblFornecedorNaoEncontrado.Caption := vObjFornecedor.ForRSocialNome;
  end;

  // Colocar Mensagem se Destinatário da NFE não for a Empresa Logada
  if (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString) then
    lblDestinatarioInvalido.Visible := True; //(TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString);
  tsFinceiro.TabVisible := (vGeraFinanceiro = 'S');
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnAbrirProdutosClick(
  Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
//  try
//    vAberturaProduto.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
//
//    try
//      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
//
//      if (FrmManProduto.ShowModal = mrOk) then
//        CarregarDadosProdutoXML();
//    finally
//      FrmManProduto.Release;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
  Application.CreateForm(TFrmCadProduto, FrmCadProduto);
  try
    FrmCadProduto.ShowModal
  finally
    FreeAndNil(FrmCadProduto);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnAbrirXMLClick(
  Sender: TObject);
var
  vCaminho: string;
begin
  inherited;

  vCaminho := TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\' + TGlobal.GetInstance.EmpFantasia;

  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString <> EmptyStr) then
  begin
    UClassNotaFiscalRecebida.CarregarXMLNovo(EmptyStr, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString);
    AjustarControlesTela;
  end
  else
  if DirectoryExists(vCaminho) then
  begin
    Application.CreateForm(TFrmManNotaRecebidaListaXMLs, FrmManNotaRecebidaListaXMLs);

    DMNotaFiscalRecebida.fdmtbLISTAR_XMLS.Open;
    try
      if (FrmManNotaRecebidaListaXMLs.ShowModal = mrOk) then
      begin
        UClassNotaFiscalRecebida.CarregarXML(DMNotaFiscalRecebida.fdmtbLISTAR_XMLSXML_CAMINHO_XML.AsString);
        AjustarControlesTela;
        UClassProdCor.AbrirQueryPesquisa;
        btnConfirmar.Enabled := True;
      end;

      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_CNPJ_DIFERENTE.AsString = 'S') then
      begin
        btnConfirmar.Enabled := True;
      end
      else
      begin
        if (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString) then
          btnConfirmar.Enabled := False
        else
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
       UClassNotaFiscalRecebida.CarregarXML(dlgOpen.FileName);
       AjustarControlesTela;
       UClassProdCor.AbrirQueryPesquisa;
       if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_CNPJ_DIFERENTE.AsString = 'S') then
       begin
         btnConfirmar.Enabled := True;
       end
       else
       begin
         if (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString) then
           btnConfirmar.Enabled := False
         else
           btnConfirmar.Enabled := True;
       end;
     end;
     SetForegroundWindow(Handle);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnAlterarClienteClick(
  Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  AjustarControlesTela;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnAlterarFornecedorClick(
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
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
  end;
  AjustarControlesTela;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnAtualizaAssociacaoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;

begin
  inherited;
  try
    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsString = EmptyStr) then
      raise Exception.Create('CÓDIGO PRODUTO EMITENTE está vazio. Verfique!!!');

    // Atualizar Tabela que Liga os Produtos dos Clientes/Fornecedores com os Produtos do sistema
    UClassProduto.AtualizarTabelaProdXMLImportado(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString,
                                                  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString,
                                                  DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger,
                                                  DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

    vAberturaProduto.pString01 := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString;
    vAberturaProduto.pString02  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_PROD.AsString;

    try
      frmManProdXMLImportacao := TfrmManProdXMLImportacao.Create(Self, 'A', vAberturaProduto);
      if (frmManProdXMLImportacao.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := frmManProdXMLImportacao.ParametroAbertura.pInteger01;
        DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
        CarregarDadosProdutoXML();
      end;

    finally
      frmManProdXMLImportacao.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnAtualizaDadosClick(
  Sender: TObject);
begin
  inherited;
  if (UClassNotaFiscalRecebida.AtualizarCestNCMProduto) then
    MessageDlg('Dados atualizados com sucesso', mtInformation, [mbOK], 0);
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnCancelarClick(
  Sender: TObject);
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja cancelar importação de dados do XML?', mtConfirmation, mbYesNo, 0) = mrYes) then
    Self.Close;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
//  try
//    if not(ValidarCampos(mensagem))   then
//      raise Exception.Create(mensagem);
//    if (MessageDlg('Tem certeza que deseja importar os dados do XML?', mtConfirmation, mbYesNo, 0) = mrNo) then
//      Exit;
//    // Limpar Cabeçalho e itens
//    UClassNotaFiscalRecebida.ImportarCabecalhoXML;
//    UClassNotaFiscalRecebida.ImportarItensXML(ParametroAbertura);
//    if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopGeraFinanceiro = 'S') then
//      UClassNotaFiscalRecebida.ImportarDuplicatasXML();
//    UClassNotaFiscalRecebida.MoverXmlImportado(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString);
//    ModalResult := mrOk;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
//    end;
//  end;

  try
    if not(ValidarCampos(mensagem))   then
      raise Exception.Create(mensagem);
    if (MessageDlg('Tem certeza que deseja importar os dados do XML?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    // Limpar Cabeçalho e itens
    UClassNotaFiscalRecebida.ImportarCabecalhoXML;
    UClassNotaFiscalRecebida.ImportarRemetenteCTe;
    UClassNotaFiscalRecebida.ImportarDestinatarioCTe;
    UClassNotaFiscalRecebida.ImportarRecebedorCTe;
    UClassNotaFiscalRecebida.ImportarExpedidorCTe;
    UClassNotaFiscalRecebida.ImportarItensXML(ParametroAbertura);
    if (UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopGeraFinanceiro = 'S') then
      UClassNotaFiscalRecebida.ImportarDuplicatasXML();
    UClassNotaFiscalRecebida.MoverXmlImportado(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnIncluirClienteClick(
  Sender: TObject);
var
  vObjCliente: TCliente;
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja incluir Cliente?', mtConfirmation, mbYesNo, 0) = mrNo) then
    Exit;
  vObjCliente := TCliente.Create;
  try
    vObjCliente.CliRSocialNome := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString;
    vObjCliente.CliCnpjCpf := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString;
    vObjCliente.CliStatus := 'A';
    vObjCliente.CliTipoPessoa := 'J';
    vObjCliente.CliIeRg := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString;
    vObjCliente.CliEndereco := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString;
    vObjCliente.CliNumero := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString;

    vObjCliente.CliComplemento := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString;
    vObjCliente.CliBairro := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString;
    vObjCliente.CliCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsString);
    vObjCliente.CliCep := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString;
    vObjCliente.CliTelefone := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_TELEFONE.AsString;
    vObjCliente.CliDtCadastro := getDate;
    UClassCliente.IncluirCliente(vObjCliente);
    MessageDlg('Cliente incluído com sucesso', mtInformation, [mbOK], 0);
    if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
      UClassNotaFiscalRecebida.CarregarDadosEmitenteXML
    else
    if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
      UClassNotaFiscalRecebida.CarregarDadosEmitenteXMLCTe;
    AjustarControlesTela;
  finally
    FreeAndNil(vObjCliente);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnIncluirFornecedorClick(
  Sender: TObject);
var
  vObjFornecedor: TFornecedor;
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja incluir Fornecedor?', mtConfirmation, mbYesNo, 0) = mrNo) then
    Exit;
  vObjFornecedor := TFornecedor.Create;
  try
    vObjFornecedor.ForRSocialNome := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString;
    vObjFornecedor.ForCnpjCpf := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CNPJ_CPF.AsString;
    vObjFornecedor.ForStatus := 'A';
    vObjFornecedor.ForTipoPessoa := 'J';
    vObjFornecedor.ForIeRg := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_IE.AsString;
    vObjFornecedor.ForEndereco := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_ENDERECO.AsString;
    vObjFornecedor.ForNumero := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NUMERO.AsString;
    vObjFornecedor.ForComplemento := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COMPL.AsString;
    vObjFornecedor.ForBairro := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_BAIRRO.AsString;
    vObjFornecedor.ForCidade := UClassCidade.RetornarDadosCidade(0, DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsString);
    vObjFornecedor.ForCep := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString;
    vObjFornecedor.ForTelefone := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_TELEFONE.AsString;

    UClassFornecedor.IncluirFornecedor(vObjFornecedor, DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida);

    if (DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Active) then
      DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida.Commit;

    MessageDlg('Fornecedor incluído com sucesso', mtInformation, [mbOK], 0);

    if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
    begin
      UClassNotaFiscalRecebida.CarregarDadosEmitenteXML;
      lblFornecedorNaoEncontrado.Caption := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString;
    end
    else
    if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
    begin
      UClassNotaFiscalRecebida.CarregarDadosEmitenteXMLCTe;
      lblFornecedorNaoEncontrado.Caption := DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_NOME.AsString;
    end;

    AjustarControlesTela;
  finally
    FreeAndNil(vObjFornecedor);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.cxGridDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxGridDBTableView1ITEM_NCM.Index] = 'AB')
    and (AViewInfo.GridRecord.Values[cxGridDBTableView1ITEM_PROD_ID.Index] > 0))
  then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.cxGridDBTableView1EditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) or (Key = VK_LEFT) or (Key = VK_RIGHT) or (Key = VK_UP) or (Key = VK_DOWN) then
  begin
    if (DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
    try
      if (vControleProduto <> DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger) then
        UClassNotaFiscalRecebida.CarregarDadosProduto;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdmtbXML_ITENS), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.cxGridDBTableView1FocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  vControleProduto := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.cxGridDBTableView1ITEM_CESTCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxGridDBTableView1ITEM_PINTAR_CEST.Index] = 'S')
    and (AViewInfo.GridRecord.Values[cxGridDBTableView1ITEM_PROD_ID.Index] > 0))
  then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.cxGridDBTableView1ITEM_NCMCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxGridDBTableView1ITEM_PINTAR_NCM.Index] = 'S')
    and (AViewInfo.GridRecord.Values[cxGridDBTableView1ITEM_PROD_ID.Index] > 0))
  then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Dados dos Memory Table e do componente AcbrNFe
  UClassNotaFiscalRecebida.LimparDadosXML;
  DMNotaFiscalRecebida.fdmtbXML_EMITENTE.Close;
  DMNotaFiscalRecebida.fdmtbXML_DESTINATARIO.Close;
  DMNotaFiscalRecebida.fdmtbXML_CABECALHO.Close;
  DMNotaFiscalRecebida.fdmtbXML_ITENS.Close;
  DMNotaFiscalRecebida.fdmtbXML_DUPLICATAS.Close;

  UClassProdCor.FecharQueryPesquisa;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnAbrirXMLClick(Sender)
  else
  if (Key = VK_F2) and (pgcManutencao.ActivePage.Name = 'tsItens') then
    btnAbrirProdutosClick(Sender);
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.FormShow(Sender: TObject);
var
  vCaminhoXML: string;
begin
  inherited;
  vTipoEmitente := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente;
  vGeraFinanceiro := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopGeraFinanceiro;
  btnConfirmar.Caption := 'Importar [F12]';
  pgcManutencao.ActivePageIndex := tsDadosPrincipais.PageIndex;

  if (ParametroAbertura.pXML <> EmptyStr) then
    btnAbrirXML.Click
  else
  if (ParametroAbertura.pString01 = EmptyStr) then
    btnAbrirXML.Click;

  btnAtualizaDados.Visible := False;
  btnAtualizaAssociacao.Visible := False;
  btnAbrirProdutos.Visible := False;

  if (ParametroAbertura.pString01 <> EmptyStr) then
  begin
    vCaminhoXML := TGlobal.GetInstance.EmpnCaminhoXMLRecebido + '\' + TGlobal.GetInstance.EmpFantasia +
                   '\' +
                   ParametroAbertura.pString01 + '-nfe.xml';

    UClassNotaFiscalRecebida.CarregarXML(vCaminhoXML);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.pgcManutencaoChange(
  Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsItens') then
  begin
    btnAbrirProdutos.Visible := True;
    btnAtualizaAssociacao.Visible := True;
    btnAtualizaDados.Visible := True;
  end
  else
  begin
    btnAbrirProdutos.Visible := False;
    btnAtualizaDados.Visible := False;
    btnAtualizaAssociacao.Visible := False;
  end;
end;

function TFrmManNotaFiscalRecebidaImportarXML.ValidarCampos(
  var mensagem: string): Boolean;
var
  registro: TBookmark;
begin
  if (vTipoEmitente = 'F') then
  begin
    // Se Fornecedor não encontrado
    if not (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0) then
    begin
      mensagem := 'Fonecedor não encontrado!' + sLineBreak + 'Para importar XML é preciso incluir o Fornecedor - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      Result := False;
      Exit;
    end;
  end
  else
  if (vTipoEmitente = 'C') then
  begin
    // Se Cliente não encontrado
    if not (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger > 0) then
    begin
      mensagem := 'Cliente não encontrado!' + sLineBreak + 'Para importar XML é preciso incluir o Cliente - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      Result := False;
      Exit;
    end;
  end;
  if (UClassNotaFiscalRecebida.VerificarExistenciaChaveAcesso(mensagem, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger, DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CHAVE_ACESSO.AsString)) then
  begin
    Result := False;
    Exit;
  end;

//  if (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString) then
//  begin
//    mensagem := 'CNPJ do Destinatário não é igual o da empresa logada!' + sLineBreak + 'Não é possivel importar XML - VERIFIQUE';
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    Result := False;
//    Exit;
//  end;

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
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Next;
    end;
  finally
    DMNotaFiscalRecebida.fdmtbXML_ITENS.EnableControls;
    if (Registro <> nil) and (DMNotaFiscalRecebida.fdmtbXML_ITENS.RecordCount > 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENS.GotoBookmark(Registro);
      DMNotaFiscalRecebida.fdmtbXML_ITENS.FreeBookmark(Registro);
    end;
  end;

  Result:= True;
end;

end.
