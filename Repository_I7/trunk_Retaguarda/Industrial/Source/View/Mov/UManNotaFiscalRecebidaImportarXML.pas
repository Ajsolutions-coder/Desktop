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
  dxSkinscxPCPainter, System.Actions, Vcl.ActnList, UDMCfop, dxBarBuiltInMenu,
  cxPC;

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
    tsItens: TTabSheet;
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
    btnAbrirXML: TBitBtn;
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
    lbl16: TLabel;
    dbedtDEST_TELEFONE: TcxDBTextEdit;
    btn1: TBitBtn;
    tsFinceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    cxgrdbclmnGridDBTableView1ITEM_VEIC_PESO_LIQ: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1ITEM_VEIC_PESO_BRUTO: TcxGridDBColumn;
    pnl1: TPanel;
    cxgrdDuplicatas: TcxGrid;
    cxgrdbtblvwDuplicatas: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxgrdbclmnDuplicatasXML_DUP: TcxGridDBColumn;
    cxgrdbclmnDuplicatasXML_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnDuplicatasXML_VALOR: TcxGridDBColumn;
    btnAbrirProdutos: TBitBtn;
    pnl2: TPanel;
    dbedtITEM_PROD_ID: TcxDBTextEdit;
    dbedtITEM_PROD_DESCRICAO: TcxDBTextEdit;
    cxgrdGridDBTableView1ITEM_PROD_BARRAS: TcxGridDBColumn;
    actlstProduto: TActionList;
    actPesquisarProduto: TAction;
    actIncluirProduto: TAction;
    actAlterarProduto: TAction;
    pgcPessoas: TcxPageControl;
    tsRemetente: TcxTabSheet;
    pnlRemetente: TPanel;
    tsDestinatario: TcxTabSheet;
    pnlDestinatario: TPanel;
    tsExpedidor: TcxTabSheet;
    pnlExpedidor: TPanel;
    tsRecebedor: TcxTabSheet;
    pnlRecebedor: TPanel;
    tsEmitente: TcxTabSheet;
    pnlEmitente: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    lbl13: TLabel;
    dbedtEMI_NOME: TcxDBTextEdit;
    dbedtEMI_CNPJ_CPF: TcxDBTextEdit;
    dbedtEMI_IE: TcxDBTextEdit;
    dbedtEMI_ENDERECO: TcxDBTextEdit;
    dbedtEMI_NUMERO: TcxDBTextEdit;
    dbedtEMI_BAIRRO: TcxDBTextEdit;
    dbedtEMI_CIDADE: TcxDBTextEdit;
    dbedtEMI_UF: TcxDBTextEdit;
    dbedtEMI_CEP: TcxDBTextEdit;
    dbedtEMI_COMPL: TcxDBTextEdit;
    dbedtEMI_COD_MUNICIPIO: TcxDBTextEdit;
    dbedtEMI_TELEFONE: TcxDBTextEdit;
    pgcEmitente: TPageControl;
    tsCliente: TTabSheet;
    pnlCliente: TPanel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl11: TLabel;
    lblClienteNaoEncontrado: TLabel;
    dbedtEMI_CLIENTE: TcxDBTextEdit;
    tsFornecedor: TTabSheet;
    pnlFornecedor: TPanel;
    btnAlterarFornecedor: TSpeedButton;
    btnIncluirFornecedor: TSpeedButton;
    lbl10: TLabel;
    lblFornecedorNaoEncontrado: TLabel;
    dbedtEMI_FORNECEDOR: TcxDBTextEdit;
    Label10: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    dbedtREM_NOME: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBTextEdit11: TcxDBTextEdit;
    cxDBTextEdit12: TcxDBTextEdit;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    cxDBTextEdit14: TcxDBTextEdit;
    cxDBTextEdit15: TcxDBTextEdit;
    cxDBTextEdit16: TcxDBTextEdit;
    cxDBTextEdit17: TcxDBTextEdit;
    cxDBTextEdit18: TcxDBTextEdit;
    cxDBTextEdit19: TcxDBTextEdit;
    cxDBTextEdit20: TcxDBTextEdit;
    cxDBTextEdit21: TcxDBTextEdit;
    cxDBTextEdit22: TcxDBTextEdit;
    cxDBTextEdit23: TcxDBTextEdit;
    cxDBTextEdit24: TcxDBTextEdit;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    cxDBTextEdit25: TcxDBTextEdit;
    cxDBTextEdit26: TcxDBTextEdit;
    cxDBTextEdit27: TcxDBTextEdit;
    cxDBTextEdit28: TcxDBTextEdit;
    cxDBTextEdit29: TcxDBTextEdit;
    cxDBTextEdit30: TcxDBTextEdit;
    cxDBTextEdit31: TcxDBTextEdit;
    cxDBTextEdit32: TcxDBTextEdit;
    cxDBTextEdit33: TcxDBTextEdit;
    cxDBTextEdit34: TcxDBTextEdit;
    cxDBTextEdit35: TcxDBTextEdit;
    cxDBTextEdit36: TcxDBTextEdit;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Label62: TLabel;
    cxDBTextEdit37: TcxDBTextEdit;
    cxDBTextEdit38: TcxDBTextEdit;
    cxDBTextEdit39: TcxDBTextEdit;
    cxDBTextEdit40: TcxDBTextEdit;
    cxDBTextEdit41: TcxDBTextEdit;
    cxDBTextEdit42: TcxDBTextEdit;
    cxDBTextEdit43: TcxDBTextEdit;
    cxDBTextEdit44: TcxDBTextEdit;
    cxDBTextEdit45: TcxDBTextEdit;
    cxDBTextEdit46: TcxDBTextEdit;
    cxDBTextEdit47: TcxDBTextEdit;
    cxDBTextEdit48: TcxDBTextEdit;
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
    procedure actIncluirProdutoExecute(Sender: TObject);
    procedure actPesquisarProdutoExecute(Sender: TObject);
    procedure cxGridDBTableView1ITEM_CFOPPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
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
implementation

{$R *.dfm}

uses UDMNotaFiscalRecebida, UDMProduto, UClassProduto, UntPesquisar,
  UClassGlobal, UManFornecedor, UClassNotaFiscalRecebida, UManProduto,
  UClassCidade, UClassProdCor, UClassNaturezaOperacao, UManCliente,
  UClassCliente, UClassCFOP, UCadProduto, UFrmPesquisarProduto,
  UManNotaFiscalRecebidaListarXMLs;

procedure TFrmManNotaFiscalRecebidaImportarXML.actIncluirProdutoExecute(
  Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  vAberturaProduto.pString01  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString;
  vAberturaProduto.pString02  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_NCM.AsString;
  vAberturaProduto.pString03  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_UN.AsString;
  if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString <> 'SEM GTIN') then
    vAberturaProduto.pString04  := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_COD_BARRAS.AsString;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    if (FrmManProduto.ShowModal = mrOk) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := FrmManProduto.ParametroAbertura.pInteger01;
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Post;
      CarregarDadosProdutoXML();
    end;

  finally
    FrmManProduto.Release;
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
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        UClassNotaFiscalRecebida.CarregarDadosProdutoXML;
      end;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa;
    end;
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
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CIDADE.AsString) <> UpperCase(vObjFornecedor.ForCidade.CidNome) then
      dbedtEMI_CIDADE.Style.Font.Color := clRed
    else
      dbedtEMI_CIDADE.Style.Font.Color := clBlack;
    // UF
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_UF.AsString) <> UpperCase(vObjFornecedor.ForCidade.CidUF) then
      dbedtEMI_UF.Style.Font.Color := clRed
    else
      dbedtEMI_UF.Style.Font.Color := clBlack;
    // Cod Municpio
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_COD_MUNICIPIO.AsString) <> UpperCase(vObjFornecedor.ForCidade.CidCodMunicipio) then
      dbedtEMI_COD_MUNICIPIO.Style.Font.Color := clRed
    else
      dbedtEMI_COD_MUNICIPIO.Style.Font.Color := clBlack;
    // CEP
    if UpperCase(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CEP.AsString) <> UpperCase(vObjFornecedor.ForCep) then
      dbedtEMI_CEP.Style.Font.Color := clRed
    else
      dbedtEMI_CEP.Style.Font.Color := clBlack;
  end;
  if (vTipoEmitente = 'C') then
  begin
    pgcEmitente.ActivePage := tsCliente;
    lblClienteNaoEncontrado.Visible := (not(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger > 0));
    btnIncluirCliente.Enabled := (not(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger > 0));
    btnAlterarCliente.Enabled := (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_CLIENTE.AsInteger > 0);
  end
  else
  if (vTipoEmitente = 'F') then
  begin
    pgcEmitente.ActivePage := tsFornecedor;
    lblFornecedorNaoEncontrado.Visible := (not(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0));
    btnIncluirFornecedor.Enabled := (not(DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0));
    btnAlterarFornecedor.Enabled := (DMNotaFiscalRecebida.fdmtbXML_EMITENTEEMI_FORNECEDOR.AsInteger > 0);
  end;
  // Colocar Mensagem se Destinatário da NFE não for a Empresa Logada
  lblDestinatarioInvalido.Visible := (TGlobal.GetInstance.EmpCnpj <> DMNotaFiscalRecebida.fdmtbXML_DESTINATARIODEST_CNPJ_CPF.AsString);
  tsFinceiro.TabVisible := (vGeraFinanceiro = 'S');
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnAbrirProdutosClick(
  Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmCadProduto, FrmCadProduto);
  try
    FrmCadProduto.ShowModal
  finally
    FreeAndNil(FrmCadProduto);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.btnAbrirXMLClick(
  Sender: TObject);
begin
  inherited;
  if DirectoryExists(TGlobal.GetInstance.EmpnCaminhoXMLRecebido) then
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
       btnConfirmar.Enabled := True;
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

//    UClassNotaFiscalRecebida.MoverXmlImportado(DMNotaFiscalRecebida.fdmtbXML_CABECALHOXML_CAMINHO_XML.AsString);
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
    UClassFornecedor.IncluirFornecedor(vObjFornecedor);
    MessageDlg('Fornecedor incluído com sucesso', mtInformation, [mbOK], 0);

    if (DMNotaFiscalRecebida.ACBrNFeNota.NotasFiscais.Count > 0) then
      UClassNotaFiscalRecebida.CarregarDadosEmitenteXML
    else
    if (DMNotaFiscalRecebida.ACBrCTe.Conhecimentos.Count > 0) then
      UClassNotaFiscalRecebida.CarregarDadosEmitenteXMLCTe;

    AjustarControlesTela;
  finally
    FreeAndNil(vObjFornecedor);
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
      UClassNotaFiscalRecebida.CarregarDadosProdutoXML;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdmtbXML_ITENS), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.cxGridDBTableView1ITEM_CFOPPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  try
    // Colocar MemoryTable de Itens em Edição
    if not(DMNotaFiscalRecebida.fdmtbXML_ITENS.State in [dsEdit, dsInsert]) then
      DMNotaFiscalRecebida.fdmtbXML_ITENS.Edit;

    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa('E'), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_CFOP.AsString := DMCFOP.fdqryPESQUISA_CFOPCFOP_CODIGO.AsString;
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
  if (Key = VK_F2) and (pgcManutencao.ActivePage = tsItens) then
    btnAbrirProdutosClick(Sender);
end;

procedure TFrmManNotaFiscalRecebidaImportarXML.FormShow(Sender: TObject);
begin
  inherited;
  vTipoEmitente := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopDestinatarioRemetente;
  vGeraFinanceiro := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger).NopGeraFinanceiro;
  btnConfirmar.Caption := 'Importar [F12]';
  pgcManutencao.ActivePage := tsDadosPrincipais;
  btnAbrirXML.Click;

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
