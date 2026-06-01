unit UManImportacaoWGestor;   // teste

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  StrUtils, System.SysUtils, cxGridLevel,
  cxGridDBTableView, cxGrid, cxTextEdit,
  cxDropDownEdit, cxDBLookupComboBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Grids, Vcl.DBGrids, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, JvExGrids, JvStringGrid, ComObj,
  Data.Win.ADODB,

  Windows, Messages, Variants, Graphics,
  Registry, Printers,
  Math, ShlObj, ActiveX, DateUtils, ClipBrd, Shellapi, Winsock, Tlhelp32,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.VCLUI.Wait, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons, JvBaseDlg,
  JvSelectDirectory, dxSkinWXI, dxUIAClasses, Vcl.Mask, JvExMask, JvToolEdit,
  dxBarBuiltInMenu, cxPC;

type
  TfrmImportacaoWgestor = class(TFrmManPadrao)
    pnl1: TPanel;
    dlgOpen1: TOpenDialog;
    lblCaminhoBanco: TLabel;
    lblTotalRegistros: TLabel;
    spbParmasoft: TSpeedButton;
    lblImportando: TLabel;
    btnConectar: TBitBtn;
    edtCaminhoParmasoft: TEdit;
    dlgOpen2: TOpenDialog;
    Label1: TLabel;
    cxLookupComboBox1: TcxLookupComboBox;
    Label2: TLabel;
    gridImportacao: TDBGrid;
    grpImportacaoParmasoft: TGroupBox;
    chkClienteParmasoft: TCheckBox;
    chkFornecedorParmasoft: TCheckBox;
    chkGrupoParmasoft: TCheckBox;
    chkMarcaParmasoft: TCheckBox;
    chkProdutoParmasoft: TCheckBox;
    chkFinanceiroParmasoft: TCheckBox;
    btnImportacaoParmasoft: TButton;
    btnProcessamento: TBitBtn;
    lblStatus: TLabel;
    Label3: TLabel;
    btnLimparParmasoft: TBitBtn;
    dtpDataProcessamento: TDateTimePicker;
    chkLigacaoParmasoft: TCheckBox;
    tsExportacaoCadastros: TTabSheet;
    cbbProcessamento: TcxComboBox;
    pnl2: TPanel;
    Label4: TLabel;
    cxLookupComboBox2: TcxLookupComboBox;
    Label5: TLabel;
    cxLookupComboBox3: TcxLookupComboBox;
    GroupBox1: TGroupBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    btnExportarCadastros: TButton;
    gridExportacao: TDBGrid;
    chkSubGrupo: TCheckBox;
    chkVendedorParmasoft: TCheckBox;
    chkComposicaoParmasoft: TCheckBox;
    tsImportaçãoDigisat: TTabSheet;
    Panel1: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    spbDigisat: TSpeedButton;
    Label9: TLabel;
    Label11: TLabel;
    btnConectarDigisat: TBitBtn;
    edtCaminhoDigisat: TEdit;
    lkpEmpresaParmasoft: TcxLookupComboBox;
    gpbImportacaoDigisat: TGroupBox;
    chkClienteDigisat: TCheckBox;
    chkFornecedorDigisat: TCheckBox;
    chkGrupoDigisat: TCheckBox;
    chkMarcaDigisat: TCheckBox;
    chkProdutoDigisat: TCheckBox;
    btnImportacaoDigisat: TButton;
    btnLimparDigisat: TBitBtn;
    chkVendedorDigisat: TCheckBox;
    gridImportacaoDigisat: TDBGrid;
    Label10: TLabel;
    cbbTipoImportacao: TComboBox;
    lblImportandoDigisat: TLabel;
    Label8: TLabel;
    cbbTipoCliente: TComboBox;
    tsImportacaoGDOR: TTabSheet;
    Panel2: TPanel;
    Label12: TLabel;
    Label13: TLabel;
    spbGDOR: TSpeedButton;
    Label14: TLabel;
    lblStatusGDOR: TLabel;
    lblImportandoGDOR: TLabel;
    Label18: TLabel;
    btnConectarGDOR: TBitBtn;
    edtCaminhoChipII: TEdit;
    lkpEmpresaGDOR: TcxLookupComboBox;
    gpbImportacaoGDOR: TGroupBox;
    chkClienteGDOR: TCheckBox;
    chkFornecedorGDOR: TCheckBox;
    chkGrupoGDOR: TCheckBox;
    chkMarcaGDOR: TCheckBox;
    chkProdutoGDOR: TCheckBox;
    btnImportarGDOR: TButton;
    btnLimparDadosGDOR: TBitBtn;
    chkFinanceiroGDOR: TCheckBox;
    cbbTipoClienteGDOR: TComboBox;
    gridGDOR: TDBGrid;
    tsImportacaoDATAC: TTabSheet;
    Panel3: TPanel;
    Label15: TLabel;
    Label16: TLabel;
    SpeedButton1: TSpeedButton;
    Label17: TLabel;
    lblStatusDATAC: TLabel;
    lblImportandoDATAC: TLabel;
    Label21: TLabel;
    btnConectarDATAC: TBitBtn;
    edtCaminhoDATAC: TEdit;
    lkpEmpresaDATAC: TcxLookupComboBox;
    gpbImportacaoDATAC: TGroupBox;
    ckbClienteDATAC: TCheckBox;
    ckbFornecedorDATAC: TCheckBox;
    ckbGrupoDATAC: TCheckBox;
    ckbVendedorDATAC: TCheckBox;
    ckbProdutoDATAC: TCheckBox;
    btnImportarDATAC: TButton;
    btnLimparDadosDATAC: TBitBtn;
    cbbTipoClienteDATAC: TComboBox;
    dbgrdDATAC: TDBGrid;
    tsImportacaoMOSAICO: TTabSheet;
    pnl3: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lblImportandoMosaico: TLabel;
    lbl6: TLabel;
    btnConectarMosaico: TBitBtn;
    edtServidorMosaico: TEdit;
    cbbEmpresaMosaico: TcxLookupComboBox;
    gpbImportacaoMosaico: TGroupBox;
    ckbClienteMosaico: TCheckBox;
    ckbFornecedorMosaico: TCheckBox;
    ckbGrupoMosaico: TCheckBox;
    ckbVendedorMosaico: TCheckBox;
    ckbProdutoMosaico: TCheckBox;
    btnImportarMosaico: TButton;
    cbbTipoImportacaoMosaico: TComboBox;
    dbgrdMosaico: TDBGrid;
    cbb2: TComboBox;
    cbb3: TComboBox;
    cbb4: TComboBox;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    edtBancoMosaico: TEdit;
    lbl10: TLabel;
    ckbMarcaMosaico: TCheckBox;
    Label19: TLabel;
    cxComboBox1: TcxComboBox;
    btnProcessa: TBitBtn;
    tsImportacaoTecmar: TTabSheet;
    Panel4: TPanel;
    Label20: TLabel;
    SpeedButton2: TSpeedButton;
    Label23: TLabel;
    BitBtn1: TBitBtn;
    edtCaminhoTecmar: TEdit;
    lkpEmpresaTecmar: TcxLookupComboBox;
    gpbImportacaoTECMAR: TGroupBox;
    ckbClienteTECMAR: TCheckBox;
    ckbFornecedorTECMAR: TCheckBox;
    ckbChequeRecebidoTECMAR: TCheckBox;
    ckbContasReceberTECMAR: TCheckBox;
    Button1: TButton;
    dbgrdtecmar: TDBGrid;
    ckbContasPagarTECMAR: TCheckBox;
    chkChequeEmitidoTECMAR: TCheckBox;
    cbbEmpresa: TComboBox;
    tsImportacaoTekSystemMulti: TTabSheet;
    Panel5: TPanel;
    Label22: TLabel;
    SpeedButton3: TSpeedButton;
    BitBtn2: TBitBtn;
    edtCaminhoDECOR: TEdit;
    gpbImportacaoDECOR: TGroupBox;
    ckbCienteDECOR: TCheckBox;
    ckbFornecedorDECOR: TCheckBox;
    Button2: TButton;
    dbgridMultiCamadas: TDBGrid;
    chkTransportadorTECMAR: TCheckBox;
    TabSheet1: TTabSheet;
    Panel6: TPanel;
    Label24: TLabel;
    Label25: TLabel;
    spbChipII: TSpeedButton;
    Label26: TLabel;
    lblStatusChipII: TLabel;
    lblImportandoChipII: TLabel;
    Label29: TLabel;
    btnConectarChipII: TBitBtn;
    edtCaminhoGDOR: TEdit;
    lkpEmpresaChipII: TcxLookupComboBox;
    gpbImportacaoChipII: TGroupBox;
    chkClienteChipII: TCheckBox;
    chkFornecedorChipII: TCheckBox;
    chkGrupoChipII: TCheckBox;
    chkMarcaChipII: TCheckBox;
    chkProdutoChipII: TCheckBox;
    btnImportarChipII: TButton;
    btnLimparDadosChipII: TBitBtn;
    chkFinanceiroChipII: TCheckBox;
    cbbTipoClienteChipII: TComboBox;
    gridChipII: TDBGrid;
    ts1: TTabSheet;
    gpbImportacaoChipII1: TGroupBox;
    btnImportaClienteFornecedorHotel: TButton;
    dlgOpen3: TOpenDialog;
    Memo1: TMemo;
    btnImportaProdutoHotel: TButton;
    ts2: TTabSheet;
    pnl4: TPanel;
    Label27: TLabel;
    Label28: TLabel;
    SpeedButton4: TSpeedButton;
    Label30: TLabel;
    lblStatusPadUbaense: TLabel;
    lblImportandoPadUbaense: TLabel;
    Label33: TLabel;
    btnConectarPadUbaense: TBitBtn;
    edtCaminhoPadUbaense: TEdit;
    lkpEmpresaPadUbaense: TcxLookupComboBox;
    gpbImportacaoPadUbaense: TGroupBox;
    chkClientePadUbaense: TCheckBox;
    chkProdutoPadUbaense: TCheckBox;
    btnImportarPadUbaense: TButton;
    btnLimparDadosPadUbaense: TBitBtn;
    cbbTipoClientePadUbaense: TComboBox;
    dbgrdPadUbaense: TDBGrid;
    lbl5: TLabel;
    CompuFor: TTabSheet;
    pnl5: TPanel;
    lbl11: TLabel;
    lbl12: TLabel;
    SpeedButton5: TSpeedButton;
    lbl13: TLabel;
    lblStatusCompuFor: TLabel;
    lblImportandoCompuFor: TLabel;
    lbl16: TLabel;
    btnConectarCompuFor: TBitBtn;
    edtCaminhoCompuFor: TEdit;
    lkpEmpresaCompuFor: TcxLookupComboBox;
    gpbImportacaoCompuFor: TGroupBox;
    chkClienteCompuFor: TCheckBox;
    chkProdutoCompuFor: TCheckBox;
    btnImportarCompuFor: TButton;
    btnLimparDadosCompuFor: TBitBtn;
    cbbTipoClienteCompuFor: TComboBox;
    dbgrdCompuFor: TDBGrid;
    lbl14: TLabel;
    gpb1: TGroupBox;
    btnImportaClientesAliber: TButton;
    btnImportaFornecedoresAliber: TButton;
    btnImportaProdutosAliber: TButton;
    chkFornecedorCompuFor: TCheckBox;
    grp1: TGroupBox;
    btnImportaClientesRNDistribuidora: TButton;
    btnImportaFornecedoresRNDistribuidora: TButton;
    btnImportaProdutosRNDistribuidora: TButton;
    grp2: TGroupBox;
    btnImportarClientesPadrao: TButton;
    btnImportarFornecedoresPadrao: TButton;
    btnCodigoBarrasPadrao: TButton;
    btnPuxarPrecoColetor: TButton;
    btnCodigoBarras: TButton;
    btnBuscaCnpj: TButton;
    btnDados: TButton;
    tsSimpleSoft: TTabSheet;
    JvSelectDirectory1: TJvSelectDirectory;
    dlgOpen: TOpenDialog;
    pnl6: TPanel;
    GroupBox3: TGroupBox;
    Label31: TLabel;
    Label32: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    edtServidor: TcxTextEdit;
    edtPorta: TcxTextEdit;
    edtDll: TJvComboEdit;
    edtBancoDados: TJvComboEdit;
    btnTestar: TBitBtn;
    grp3: TGroupBox;
    btnImportaProdutosSimpleSoft: TButton;
    btnImportarPagamento: TButton;
    btnImportarFornecedor: TButton;
    btnImportaRecebimentosSimpleSoft: TButton;
    btnImportaClientesSimpleSoft: TButton;
    GroupBox4: TGroupBox;
    btnImportaProdutosSomar: TButton;
    btnImportarFornecedorSomar: TButton;
    btnImportaClientesSomar: TButton;
    pnl7: TPanel;
    gpbImportacaoChipII2: TGroupBox;
    bAbrir: TButton;
    edtArqExcelFiscal: TEdit;
    GroupBox2: TGroupBox;
    btnAbrirNao: TButton;
    edtArqExcelNaoFiscal: TEdit;
    btnImportarProdutosPadrao: TButton;
    btnImportarProdutosFaltaram: TButton;

    procedure spbParmasoftClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConectarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnLimparParmasoftClick(Sender: TObject);
    procedure btnProcessamentoClick(Sender: TObject);
    procedure btnImportacaoParmasoftClick(Sender: TObject);
    procedure btnExportarCadastrosClick(Sender: TObject);
    procedure spbDigisatClick(Sender: TObject);
    procedure btnConectarDigisatClick(Sender: TObject);
    procedure btnImportacaoDigisatClick(Sender: TObject);

    procedure spbGDORClick(Sender: TObject);
    procedure btnConectarGDORClick(Sender: TObject);
    procedure btnImportarGDORClick(Sender: TObject);
    procedure btnConectarDATACClick(Sender: TObject);
    procedure btnImportarDATACClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnConectarMosaicoClick(Sender: TObject);
    procedure cbbEmpresaMosaicoEnter(Sender: TObject);
    procedure btnImportarMosaicoClick(Sender: TObject);
    procedure btnProcessaClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure spbChipIIClick(Sender: TObject);
    procedure btnConectarChipIIClick(Sender: TObject);
    procedure btnImportarChipIIClick(Sender: TObject);
    procedure bAbrirClick(Sender: TObject);
    procedure btnImportaClienteFornecedorHotelClick(Sender: TObject);
    procedure btnImportaProdutoHotelClick(Sender: TObject);
    procedure chk1Click(Sender: TObject);
    procedure chk3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure btnImportarPadUbaenseClick(Sender: TObject);
    procedure btnConectarPadUbaenseClick(Sender: TObject);
    procedure btnImportaClientesAliberClick(Sender: TObject);
    procedure btnImportaFornecedoresAliberClick(Sender: TObject);
    procedure btnImportaProdutosAliberClick(Sender: TObject);
    procedure btnImportaClientesRNDistribuidoraClick(Sender: TObject);
    procedure btnImportaFornecedoresRNDistribuidoraClick(Sender: TObject);
    procedure btnImportaProdutosRNDistribuidoraClick(Sender: TObject);
    procedure btnImportarClientesPadraoClick(Sender: TObject);
    procedure btnImportarFornecedoresPadraoClick(Sender: TObject);
    procedure btnImportarProdutosPadraoClick(Sender: TObject);
    procedure btnCodigoBarrasPadraoClick(Sender: TObject);
    procedure btnPuxarPrecoColetorClick(Sender: TObject);
    procedure btnCodigoBarrasClick(Sender: TObject);
    procedure btnBuscaCnpjClick(Sender: TObject);
    procedure btnDadosClick(Sender: TObject);
    procedure btnImportaProdutosSimpleSoftClick(Sender: TObject);
    procedure edtDllButtonClick(Sender: TObject);
    procedure btnTestarClick(Sender: TObject);
    procedure edtBancoDadosButtonClick(Sender: TObject);
    procedure btnImportaRecebimentosSimpleSoftClick(Sender: TObject);
    procedure btnImportaClientesSimpleSoftClick(Sender: TObject);
    procedure btnImportarPagamentoClick(Sender: TObject);
    procedure btnImportarFornecedorClick(Sender: TObject);
    procedure btnAbrirNaoClick(Sender: TObject);
    procedure btnImportaClientesSomarClick(Sender: TObject);
    procedure btnImportarFornecedorSomarClick(Sender: TObject);
    procedure btnImportarProdutosFaltaramClick(Sender: TObject);

  private
    { Private declarations }
    procedure ImportarDadosParmasoft;
    procedure ImportarDadosDigisat;
    procedure ImportarDadosGDOR;
    procedure ImportarDadosChipII;
    procedure ImportarDadosPadUbaense;
    procedure ImportarDadosCompuFor;
    procedure ImportarDadosDATAC;
    procedure ImportarDadosMOSAICO;
    //function XlsToStringGrid(AGrid: TStringGrid; AXLSFile: string): Boolean;

    procedure SimpleSoft(pTipo: string);

    procedure ImportarPessoa(pTipo: string);

    function ProdutoDuplicadoDescricao(const ANome: string): Integer;

  public
    { Public declarations }
  end;

var
  frmImportacaoWgestor: TfrmImportacaoWgestor;
  vBuscarEmpresa : Integer;

  vCodCli     : string;
  vCodFor     : string;
  vCodPro     : string;
  vNome       : string;
  vStatus     : string;
  vTipo       : string;
  vContador   : Integer;
  vFantasia   : string;
  vNumero     : string;
  vComplemento: string;
  vCidade     : string;
  vCep        : string;
  vFax        : string;
  vTel        : string;
  vCelular    : string;
  vCnpj       : string;
  vInsc       : string;
  vIdentidade : string;
  vProfissao  : string;
  vEstado     : string;
  vEndereco   : string;
  vBairro     : string;
  vEmail      : string;
  vEstoque    : string;
  vEstoqueMin : string;
  vGrupo      : string;
  vSubGrupo   : string;
  vCusto      : string;
  vVenda      : string;
  vBarras     : string;
  vCst        : string;
  vNat        : string;
  vIcms       : string;
  vNcm        : string;
  vUnidade    : string;
  vNascimento : string;
  vObs        : string;
  vLimiteCred : string;
  vLucro      : string;
  vCEST       : string;
  vAntigo     : Integer;
  vVolume     : string;
  vReferencia : string;
  vCadastro   : string;
  vBarras1    : string;
  vBarras2    : string;
  vBarras3    : string;
  vBarras4    : string;
  vBarras5    : string;
  vBarras6    : string;
  vBarras7    : string;
  vBarras8    : string;
  vBarras9    : string;
  vBarras10   : string;

  vFatorConv  : string;
  vCodBalanca : string;

implementation

{$R *.dfm}

uses UClassImportacaoTECMAR, UClassImportacaoTekSystemMultiCamadas,
  UClassImportacaoWGestor, UClassImportacaoChipII, UClassImportacaoDATAC,
  UClassImportacaoDigisat, UClassImportacaoGDOR, UClassImportacaoMosaico,
  UDMImportacaoWGestor, UDMBase,
  UDMImportacaoGDOR, UClassGlobal, UDMImportacaoDATAC,  UDMImportacaoMosaico,
  UDMImportacaoTecmar,
  UDMImportacaoChipII, UClassCliente, UClassImportacaoDados,
  UClassImportacaoCliente, UClassCidade, UClassImportacaoProduto, UClassProduto,
  UClassImportacaoPadUbaense, UDMImportacaoPadUbaense, UClassImportacaoCompuFor,
  UDMImportacaoCompuFor, UClassFornecedor, UClassImportacaoFornecedor,
  UDMProduto, UDMSimple, UClassRecebimento, UClassPagamento;

procedure TfrmImportacaoWgestor.btnImportaClienteFornecedorHotelClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objCliente : Tcliente;
  objCidade  : TCidade;

begin
  inherited;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade  := TCidade.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli       := '';
           vNome         := '';
           vTipo         := '';
           vFantasia     := '';
           vNumero       := '';
           vComplemento  := '';
           vCidade       := '';
           vCep          := '';
           vTel          := '';
           vCelular      := '';
           vCnpj         := '';
           vInsc         := '';
           vIdentidade   := '';
           vProfissao    := '';
           vEstado       := '';
           vEndereco     := '';
           vBairro       := '';
           vNascimento   := '';
           vObs          := '';
           vEmail        := '';

           for r := 1 to NrColunas do
              begin
                 { RangeMatrix[K, r] : Esse objeto te dá acesso ao conteúdo de Linha (k) / Coluna (r). Uma vez de posse dessa informação, sabendo quais são as suas colunas (campos). Você já pode fazer a gravação para o seu banco de dados firebird. - Esse exemplo pega o número de linhas e o número de colunas que a planilha tem preenchido.
                 - Faça uma cópia da sua planilha Excel antes de iniciar a importação, só por precaução. Em alguns testes, o arquivo ficou bloqueado, mesmo depois de finalizado a execução do programa. Para desbloquear nesse caso, basta salvar o arquivo Excel com outro nome. }
                 if k >= 2 then
                    begin
                       case (r) of
//                          // para os Hoteis
                          1  : vCodCli      := VarToStr(RangeMatrix[K, r]);
                          3  : vTipo        := VarToStr(RangeMatrix[K, r]);
                          4  : vNome        := VarToStr(RangeMatrix[K, r]);
                          6  : vComplemento := VarToStr(RangeMatrix[K, r]);
                          8  : vCep         := VarToStr(RangeMatrix[K, r]);
                          9  : vTel         := VarToStr(RangeMatrix[K, r]);
                          10 : vCelular     := VarToStr(RangeMatrix[K, r]);
                          13 : vIdentidade  := VarToStr(RangeMatrix[K, r]);
                          16 : vObs         := VarToStr(RangeMatrix[K, r]);
                          20 : vNascimento  := VarToStr(RangeMatrix[K, r]);
                          24 : vProfissao   := VarToStr(RangeMatrix[K, r]);
                          27 : vEndereco    := VarToStr(RangeMatrix[K, r]);
                          28 : vBairro      := VarToStr(RangeMatrix[K, r]);
                          37 : vCnpj        := VarToStr(RangeMatrix[K, r]);
                          51  : vCidade      := VarToStr(RangeMatrix[K, r]);
                          52 : vEstado      := VarToStr(RangeMatrix[K, r]);
                          //13 : vInsc        := VarToStr(RangeMatrix[K, r]);
                          //5  : vNumero      := VarToStr(RangeMatrix[K, r]);

//                          // para cliente do Chip um outro dia.
//                          1  : vCodCli      := VarToStr(RangeMatrix[K, r]);
//                          17 : vTipo        := 'J'; // VarToStr(RangeMatrix[K, r]);
//                          2  : vNome        := VarToStr(RangeMatrix[K, r]);
//                          3  : vFantasia    := VarToStr(RangeMatrix[K, r]);
//                          9  : vComplemento := VarToStr(RangeMatrix[K, r]);
//                          13 : vCep         := VarToStr(RangeMatrix[K, r]);
//                          16 : vTel         := VarToStr(RangeMatrix[K, r]);
//                          94 : vCelular     :=  ' '; //VarToStr(RangeMatrix[K, r]);
//                          18  : vIdentidade := ' ';  //VarToStr(RangeMatrix[K, r]);
//                          15 : vObs         := VarToStr(RangeMatrix[K, r]);
//                          20 : vNascimento  := ' ';  //VarToStr(RangeMatrix[K, r]);
//                          24 : vProfissao   := ' ';  //VarToStr(RangeMatrix[K, r]);
//                          7  : vEndereco    := VarToStr(RangeMatrix[K, r]);
//                          10 : vBairro      := VarToStr(RangeMatrix[K, r]);
//                          5  : vCnpj        := VarToStr(RangeMatrix[K, r]);
//                          11 : vCidade      := VarToStr(RangeMatrix[K, r]);
//                          12 : vEstado      := VarToStr(RangeMatrix[K, r]);
//                          6  : vInsc        := VarToStr(RangeMatrix[K, r]);
//                          8  : vNumero      := VarToStr(RangeMatrix[K, r]);
//                          4  : vEmail       := VarToStr(RangeMatrix[K, r]);

                       end;
                    end;
                 //if ConteudoLinha.IsEmpty then
                 //   Separador := ''
                 //else
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(Copy(ConteudoLinha, 1, 80));   // Vamos mostrar os 80 primeiros caracteres.
           vContador := vContador + 1;

           //Carregar o objeto
           if k >= 2 then
              begin
                  with objCliente do
                  begin

                     CliId                      := StrToInt(vCodCli);
                     CliRSocialNome             := Trim(Copy(vNome, 0, 100));
                     CliFantasiaApelido         := vFantasia;

                     // Para obter o código correto da cidade
                     if (RetornaMeuCodigoCidadePorNome(vCidade)) < 1 then
                     begin
                        CliObservacao := 'CIDADE: ' + Copy(vCidade, 0, 100);
                     end
                     else
                     begin
                        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(vCidade);
                     end;
                     CliObservacao :=  vObs;     //   Trim(Copy(qryCliente.FieldByName('observacoes').AsString, 0, 100));
                     CliTipoPessoa := vTipo;
                     CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);

                     if (vtipo = 'F') then
                     begin
                        CliIeRg := vIdentidade;
                     end
                     else
                     begin
                        CliIeRg := vInsc;
                     end;

                     CliEndereco        := vEndereco;
                     CliNumero          := vNumero;
                     CliComplemento     := vComplemento;
                     CliCep             := vCep;
                     CliBairro          := vBairro;
                     CliProfissao       := vProfissao;
                     CliTelefone        := Copy(vTel,0, 20);
                     CliCelular         := vCelular;
                     CliEmail           := vEmail;
                     CliObservacao      := vObs;
                     if (Trim(vNascimento) = EmptyStr) then
                       begin
                         CliDtNascimento    := StrToDate('31/12/1899');
                       end
                     else
                       begin
                         CliDtNascimento    := StrToDate(vNascimento);
                       end;

                     //CliStatus;
                     //CliLimiteCredito;
                     //CliFax;
                     //CliDtCadastro;

                     //Incluir o Cliente
                     if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
                     else
                        begin
                           ShowMessage('Erro ao incluir Cliente na base de dados.');
                           Exit;
                       end;

                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objCliente);
     ShowMessage(IntToStr(vContador) + ' : CLIENTES PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

// Agora vamos incluir os produtos.
procedure TfrmImportacaoWgestor.btnImportaProdutoHotelClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objProduto : TProduto;
  objTributo : TProdutoTributo;

begin
  inherited;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto := TProduto.Create;
  objTributo := TProdutoTributo.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli := '';
           vNome := '';
           vTipo := '';

           for r := 1 to NrColunas do
              begin
                 if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
                    begin
                       case (r) of
                          1 : vCodCli := VarToStr(RangeMatrix[K, r]);
                          4 : vNome   := VarToStr(RangeMatrix[K, r]);
                          //3 : vTipo   := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;
           //Carregar o objeto
           if k >= 2 then
              begin
                  with objProduto do
                  begin

                     PrdID             := StrToInt(vCodCli);
                     PrdStatus         := 'A';
                     PrdDescricao      := Trim(Copy(vNome, 0, 100));
                     PrdGrupo          := 1;
                     PrdMarca          := 1;

                     //Incluir o Produto
                     if (UClassImportacaoProduto.IncluirProduto(objProduto, nil) = True) then
                     else
                        begin
                           ShowMessage('Erro ao incluir Produto na base de dados.');
                           Exit;
                       end;
                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objProduto);
     ShowMessage(IntToStr(vContador) + ' : PRODUTOS PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;


end;

procedure TfrmImportacaoWgestor.btnImportaProdutosAliberClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  pCusto, pVenda, pEstoque: Currency;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;

begin
  inherited;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto := TProduto.Create;
  objProdutoTributo := TProdutoTributo.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli := '';
           vNome := '';
           vTipo := '';

           for r := 1 to NrColunas do
              begin
                 if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
                    begin
                       case (r) of
                          // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
                          // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
                          1  : vCodPro := VarToStr(RangeMatrix[K, r]);
                          2  : vNome   := VarToStr(RangeMatrix[K, r]);
                          3  : vUnidade   := VarToStr(RangeMatrix[K, r]);
                          4  : vEstoque   := VarToStr(RangeMatrix[K, r]);
                          5  : vGrupo   := VarToStr(RangeMatrix[K, r]);
                          6  : vCusto   := VarToStr(RangeMatrix[K, r]);
                          7  : vVenda  := VarToStr(RangeMatrix[K, r]);
                          8  : vBarras   := VarToStr(RangeMatrix[K, r]);
                          9  : vCst   := VarToStr(RangeMatrix[K, r]);
                          10 : vIcms   := VarToStr(RangeMatrix[K, r]);
                          11 : vNcm   := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;
           //Carregar o objeto
           if k >= 2 then
              begin
                  with objProduto do
                  begin
                     PrdID                 := StrToInt(vCodPro);
                     PrdStatus             := 'A';
                     PrdDescricao          := Trim(Copy(vNome, 0, 100));
                     PrdGrupo              := 1;
                     PrdMarca              := 1;
                     PrdUNCompra           := vUnidade;
                     PrdUNVenda            := vUnidade;

                     if (vCusto <> EmptyStr) then
                       begin
                         pCusto             := StrToCurr(vCusto);
                         PrdPrecoCusto         := pCusto;
                       end
                     else
                       begin
                         vCusto        := '0';
                         pCusto        := StrToCurr(vCusto);
                         PrdPrecoCusto := pCusto;
                       end;

                     if (vVenda <> EmptyStr) then
                       begin
                         pVenda             := StrToCurr(vVenda);
                         PrdPrecoVenda      := pVenda;
                       end
                     else
                       begin
                         vVenda        := '0';
                         pVenda        := StrToCurr(vCusto);
                         PrdPrecoVenda := pVenda;
                       end;

                     if (vNcm <> EmptyStr) then
                       begin
                         PrdNCM := vNcm;
                       end
                     else
                       begin
                         PrdNCM := '0';
                       end;

                     PrdCodBarras          := vBarras;
                     PrdControlaEstoque    := 'S';

                     if (vEstoque <> EmptyStr) then
                       begin
                        pEstoque           := StrToCurr(vEstoque);
                        PrdEstoque            := pEstoque;
                       end
                     else
                       begin
                        vEstoque    := '0';
                        pEstoque    := StrToCurr(vEstoque);
                        PrdEstoque  := pEstoque;
                       end;

                     PrdTipoProduto        := 'N';
                     PrdPercentualComissao := 0;
                     PrdCalculaComissao    := 'N';
                     PrdAplicaDesconto     := 'N';
                  end;

                  with objProdutoTributo do
                  begin
                     objProdutoTributo.PrdtIcmsCst        := '00';
                     objProdutoTributo.PrdtTributacaoECF  := 'T';
                     objProdutoTributo.PrdtIcmsCsosn      := '102';
                     objProdutoTributo.PrdtProduto        := StrToInt(vCodPro);
                     objProdutoTributo.PrdtTipoProduto    := '00';
                     objProdutoTributo.PrdtIcmsOrigem     := '0';
                     objProdutoTributo.PrdtIpiCst         := '53';
                     objProdutoTributo.PrdtIpiAliq        := 0;
                     objProdutoTributo.PrdtIcmsRedBC      := 0;
                     objProdutoTributo.PrdtIcmsStRedBC    := 0;
                     objProdutoTributo.PrdtIcmsAliq       := 18;
                     objProdutoTributo.PrdtPisCstEnt      := '01';
                     objProdutoTributo.PrdtPisAliqEnt     := 1.65;
                     objProdutoTributo.PrdtPisCstSai      := '01';
                     objProdutoTributo.PrdtPisAliqSai     := 1.65;
                     objProdutoTributo.PrdtConfinsCstEnt  := '01';
                     objProdutoTributo.PrdtConfinsAliqEnt := 7.6;
                     objProdutoTributo.PrdtConfinsCstSai  := '01';
                     objProdutoTributo.PrdtConfinsAliqSai := 7.6;

                  end;
                  //Incluir o Produto
                  if (UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo) = True) then
                  else
                  begin
                     ShowMessage('Erro ao incluir Produto na base de dados.');
                     Exit;
                  end;
                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');

              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objProduto);
     ShowMessage(IntToStr(vContador) + ' : PRODUTOS PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;


end;

procedure TfrmImportacaoWgestor.btnImportaProdutosRNDistribuidoraClick(
  Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  pCusto, pVenda, pEstoque: Currency;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objProduto : TProduto;
  objProdutoTributo : TProdutoTributo;

begin
  inherited;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto := TProduto.Create;
  objProdutoTributo := TProdutoTributo.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli := '';
           vNome := '';
           vTipo := '';

           for r := 1 to NrColunas do
              begin
                 if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
                    begin
                       case (r) of
                          // Precisa entrar no arquivo do Excel e deixar somente estas colunas para que o processo possa
                          // puxar os campos corretamente mediante a numeração colocada aqui. Exemplo: 1 - codigo, 2 - nome, etc.
                          1  : vCst   := VarToStr(RangeMatrix[K, r]);
                          8 : vNcm   := VarToStr(RangeMatrix[K, r]);
                          14 : vCodPro := VarToStr(RangeMatrix[K, r]);
                          17 : vNome   := VarToStr(RangeMatrix[K, r]);
                          18 : vUnidade   := VarToStr(RangeMatrix[K, r]);
                          //4  : vEstoque   := VarToStr(RangeMatrix[K, r]);
                          //5  : vGrupo   := VarToStr(RangeMatrix[K, r]);
                          20 : vCusto   := VarToStr(RangeMatrix[K, r]);
                          22 : vVenda  := VarToStr(RangeMatrix[K, r]);
                          //8  : vBarras   := VarToStr(RangeMatrix[K, r]);
                          //10 : vIcms   := VarToStr(RangeMatrix[K, r]);

                       end;
                    end;
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;
           //Carregar o objeto
           if k >= 2 then
              begin
                  with objProduto do
                  begin
                     PrdID                 := StrToInt(vCodPro);
                     PrdStatus             := 'A';
                     PrdDescricao          := Trim(Copy(vNome, 0, 100));
                     PrdGrupo              := 1;
                     PrdMarca              := 1;
                     PrdUNCompra           := vUnidade;
                     PrdUNVenda            := vUnidade;

                     if (vCusto <> EmptyStr) then
                       begin
                         pCusto             := StrToCurr(vCusto);
                         PrdPrecoCusto         := pCusto;
                       end
                     else
                       begin
                         vCusto        := '0';
                         pCusto        := StrToCurr(vCusto);
                         PrdPrecoCusto := pCusto;
                       end;

                     if (vVenda <> EmptyStr) then
                       begin
                         pVenda             := StrToCurr(vVenda);
                         PrdPrecoVenda      := pVenda;
                       end
                     else
                       begin
                         vVenda        := '0';
                         pVenda        := StrToCurr(vCusto);
                         PrdPrecoVenda := pVenda;
                       end;

                     if (vNcm <> EmptyStr) then
                       begin
                         PrdNCM := vNcm;
                       end
                     else
                       begin
                         PrdNCM := '0';
                       end;

                     PrdCodBarras          := vBarras;
                     PrdControlaEstoque    := 'S';

                     if (vEstoque <> EmptyStr) then
                       begin
                        pEstoque           := StrToCurr(vEstoque);
                        PrdEstoque            := pEstoque;
                       end
                     else
                       begin
                        vEstoque    := '0';
                        pEstoque    := StrToCurr(vEstoque);
                        PrdEstoque  := pEstoque;
                       end;

                     PrdTipoProduto        := 'N';
                     PrdPercentualComissao := 0;
                     PrdCalculaComissao    := 'N';
                     PrdAplicaDesconto     := 'N';
                  end;

                  with objProdutoTributo do
                  begin
                     objProdutoTributo.PrdtIcmsCst        := '00';
                     objProdutoTributo.PrdtTributacaoECF  := 'T';
                     objProdutoTributo.PrdtIcmsCsosn      := '102';
                     objProdutoTributo.PrdtProduto        := StrToInt(vCodPro);
                     objProdutoTributo.PrdtTipoProduto    := '00';
                     objProdutoTributo.PrdtIcmsOrigem     := '0';
                     objProdutoTributo.PrdtIpiCst         := '53';
                     objProdutoTributo.PrdtIpiAliq        := 0;
                     objProdutoTributo.PrdtIcmsRedBC      := 0;
                     objProdutoTributo.PrdtIcmsStRedBC    := 0;
                     objProdutoTributo.PrdtIcmsAliq       := 18;
                     objProdutoTributo.PrdtPisCstEnt      := '01';
                     objProdutoTributo.PrdtPisAliqEnt     := 1.65;
                     objProdutoTributo.PrdtPisCstSai      := '01';
                     objProdutoTributo.PrdtPisAliqSai     := 1.65;
                     objProdutoTributo.PrdtConfinsCstEnt  := '01';
                     objProdutoTributo.PrdtConfinsAliqEnt := 7.6;
                     objProdutoTributo.PrdtConfinsCstSai  := '01';
                     objProdutoTributo.PrdtConfinsAliqSai := 7.6;

                  end;
                  //Incluir o Produto
                  if (UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo) = True) then
                  else
                  begin
                     ShowMessage('Erro ao incluir Produto na base de dados.');
                     Exit;
                  end;
                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');

              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objProduto);
     ShowMessage(IntToStr(vContador) + ' : PRODUTOS PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

procedure TfrmImportacaoWgestor.btnImportaProdutosSimpleSoftClick(
  Sender: TObject);
begin
  inherited;
  SimpleSoft('PRODUTOS');
end;

procedure TfrmImportacaoWgestor.btnImportaClientesAliberClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objCliente : Tcliente;
  objCidade  : TCidade;

begin
  inherited;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade  := TCidade.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli       := '';
           vNome         := '';
           vTipo         := '';
           vFantasia     := '';
           vNumero       := '';
           vComplemento  := '';
           vCidade       := '';
           vCep          := '';
           vTel          := '';
           vCelular      := '';
           vCnpj         := '';
           vInsc         := '';
           vIdentidade   := '';
           vProfissao    := '';
           vEstado       := '';
           vEndereco     := '';
           vBairro       := '';

           for r := 1 to NrColunas do
              begin
                 { RangeMatrix[K, r] : Esse objeto te dá acesso ao conteúdo de Linha (k) / Coluna (r). Uma vez de posse dessa informação, sabendo quais são as suas colunas (campos). Você já pode fazer a gravação para o seu banco de dados firebird. - Esse exemplo pega o número de linhas e o número de colunas que a planilha tem preenchido.
                 - Faça uma cópia da sua planilha Excel antes de iniciar a importação, só por precaução. Em alguns testes, o arquivo ficou bloqueado, mesmo depois de finalizado a execução do programa. Para desbloquear nesse caso, basta salvar o arquivo Excel com outro nome. }
                 if k >= 2 then
                    begin
                       case (r) of
                          1  : vCodCli      := VarToStr(RangeMatrix[K, r]);
                          2  : vTipo        := VarToStr(RangeMatrix[K, r]);
                          3  : vNome        := VarToStr(RangeMatrix[K, r]);
                          4  : vFantasia    := VarToStr(RangeMatrix[K, r]);
                          5 : vEndereco     := VarToStr(RangeMatrix[K, r]);
                          6 : vBairro       := VarToStr(RangeMatrix[K, r]);
                          7  : vCidade      := VarToStr(RangeMatrix[K, r]);
                          8  : vCep         := VarToStr(RangeMatrix[K, r]);
                          9 : vEstado       := VarToStr(RangeMatrix[K, r]);
                          //6  : vComplemento := VarToStr(RangeMatrix[K, r]);
                          //9  : vTel         := VarToStr(RangeMatrix[K, r]);
                          //10 : vCelular     := VarToStr(RangeMatrix[K, r]);
                          //11 : vCnpj        := VarToStr(RangeMatrix[K, r]);
                          //12 : vInsc        := VarToStr(RangeMatrix[K, r]);
                          //13 : vIdentidade  := VarToStr(RangeMatrix[K, r]);
                          //14 : vProfissao   := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 //if ConteudoLinha.IsEmpty then
                 //   Separador := ''
                 //else
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;

           //Carregar o objeto
           if k >= 2 then
              begin
                  with objCliente do
                  begin

                     CliId                      := StrToInt(vCodCli);
                     CliRSocialNome             := Trim(Copy(vNome, 0, 100));

                     objCliente.CliCidade.CidId := 2194;  //StrToInt(vCidade);
                     //      {Para obter o código correto da cidade}
//                     if (RetornaMeuCodigoCidadePorNome(vCidade)) < 1 then
//                     begin
//                        CliObservacao := 'CIDADE: ' + Copy(vCidade, 0, 100);
//                     end
//                     else
//                     begin
//                        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(vCidade);
//                        CliObservacao   := ' ';   //Trim(Copy(qryCliente.FieldByName('observacoes').AsString, 0, 100));
//                     end;

                     CliTipoPessoa              := vTipo;
                     //CliCnpjCpf  := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);

                    // CliCnpjCpf                 := vCnpj;
//                     if (vtipo = 'F') then
//                     begin
//                        CliIeRg                 := vIdentidade;
//                     end
//                     else
//                     begin
//                        CliIeRg                 := vInsc;
//                     end;
                     CliFantasiaApelido         := vFantasia;
                     CliEndereco                := vEndereco;
                     //CliNumero                  := vNumero;
                     //CliComplemento             := vComplemento;
                     CliCep                     := vCep;
                     CliBairro                  := vBairro;
                     //CliProfissao               := vProfissao;
                     //CliTelefone                := vTel;
                     //CliCelular                 := vCelular;
//                     CliEmail;
//                     CliDtCadastro;
//                     CliDtNascimento;
//                     CliStatus;
//                     CliLimiteCredito;
//                     CliFax;
//                     CliObservacao;

                     //Incluir o Cliente
                     if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
                     else
                        begin
                           ShowMessage('Erro ao incluir Cliente na base de dados.');
                           Exit;
                       end;

                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objCliente);
     ShowMessage(IntToStr(vContador) + ' : CLIENTES PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

procedure TfrmImportacaoWgestor.btnImportaClientesRNDistribuidoraClick(
  Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objCliente : Tcliente;
  objCidade  : TCidade;

begin
  inherited;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade  := TCidade.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli       := '';
           vNome         := '';
           vTipo         := '';
           vFantasia     := '';
           vNumero       := '';
           vComplemento  := '';
           vCidade       := '';
           vCep          := '';
           vTel          := '';
           vCelular      := '';
           vCnpj         := '';
           vInsc         := '';
           vIdentidade   := '';
           vProfissao    := '';
           vEstado       := '';
           vEndereco     := '';
           vBairro       := '';

           for r := 1 to NrColunas do
              begin
                 { RangeMatrix[K, r] : Esse objeto te dá acesso ao conteúdo de Linha (k) / Coluna (r). Uma vez de posse dessa informação, sabendo quais são as suas colunas (campos). Você já pode fazer a gravação para o seu banco de dados firebird. - Esse exemplo pega o número de linhas e o número de colunas que a planilha tem preenchido.
                 - Faça uma cópia da sua planilha Excel antes de iniciar a importação, só por precaução. Em alguns testes, o arquivo ficou bloqueado, mesmo depois de finalizado a execução do programa. Para desbloquear nesse caso, basta salvar o arquivo Excel com outro nome. }
                 if k >= 2 then
                    begin
                       case (r) of
                          1  : vCodCli      := VarToStr(RangeMatrix[K, r]);
                          2  : vFantasia    := VarToStr(RangeMatrix[K, r]);
                          3  : vNome        := VarToStr(RangeMatrix[K, r]);
                          4  : vEndereco    := VarToStr(RangeMatrix[K, r]);
                          6  : vComplemento := VarToStr(RangeMatrix[K, r]);
                          8  : vBairro      := VarToStr(RangeMatrix[K, r]);
                          9  : vCep         := VarToStr(RangeMatrix[K, r]);
                          10 : vCidade      := VarToStr(RangeMatrix[K, r]);
                          11 : vEstado      := VarToStr(RangeMatrix[K, r]);
                          12 : vTel         := VarToStr(RangeMatrix[K, r]);
                          17 : vTipo        := VarToStr(RangeMatrix[K, r]);
                          18 : vCnpj        := VarToStr(RangeMatrix[K, r]);
                          19 : vInsc        := VarToStr(RangeMatrix[K, r]);
                          21 : vEmail       := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 //if ConteudoLinha.IsEmpty then
                 //   Separador := ''
                 //else
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;

           //Carregar o objeto
           if k >= 2 then
              begin
                  with objCliente do
                  begin

                     CliId                      := StrToInt(vCodCli);
                     CliRSocialNome             := Trim(Copy(vNome, 0, 100));

                     // Para obter o código correto da cidade
                     if (RetornaMeuCodigoCidadePorNome(vCidade)) < 1 then
                     begin
                        CliObservacao := 'CIDADE: ' + Copy(vCidade, 0, 100);
                     end
                     else
                     begin
                        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(vCidade);
                     end;

                     CliTipoPessoa       := 'J';  //vTipo;
                     CliCnpjCpf          := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);
                     CliIeRg             := Copy(vInsc, 0, 18);

                     CliFantasiaApelido         := vFantasia;
                     CliEndereco                := vEndereco;
                     CliNumero                  := vNumero;
                     //CliComplemento             := vComplemento;
                     CliCep                     := vCep;
                     CliBairro                  := vBairro;
                     //CliProfissao               := vProfissao;
                     CliTelefone                := vTel;
                     //CliCelular                 := vCelular;
                     CliEmail                   := vEmail;
//                     CliDtCadastro;
//                     CliDtNascimento;
//                     CliStatus;
//                     CliLimiteCredito;
//                     CliFax;
//                     CliObservacao;

                     //Incluir o Cliente
                     if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
                     else
                        begin
                           ShowMessage('Erro ao incluir Cliente na base de dados.');
                           Exit;
                       end;

                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objCliente);
     ShowMessage(IntToStr(vContador) + ' : CLIENTES PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

procedure TfrmImportacaoWgestor.btnImportaClientesSimpleSoftClick(
  Sender: TObject);
begin
  inherited;
  SimpleSoft('CLIENTE');
end;

procedure TfrmImportacaoWgestor.btnImportaClientesSomarClick(Sender: TObject);
begin
  inherited;
  ImportarPessoa('CLIENTE');
end;

procedure TfrmImportacaoWgestor.btnImportaFornecedoresAliberClick(
  Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objFornecedor : TFornecedor;
  objCidade  : TCidade;

begin
  inherited;

  {Inicializando Objeto Fornecedor (Instanciado da Classe Cliente)}
  objFornecedor            := TFornecedor.Create;
  objFornecedor.ForCidade  := TCidade.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli       := '';
           vFantasia     := '';
           vEndereco     := '';
           vBairro       := '';
           vCidade       := '';
           vCep          := '';
           vEstado       := '';
           vTel          := '';
           vInsc         := '';
           vCnpj         := '';
           vEmail        := '';
           vNome         := '';
           vNumero       := '';

           for r := 1 to NrColunas do
              begin
                 { RangeMatrix[K, r] : Esse objeto te dá acesso ao conteúdo de Linha (k) / Coluna (r). Uma vez de posse dessa informação, sabendo quais são as suas colunas (campos). Você já pode fazer a gravação para o seu banco de dados firebird. - Esse exemplo pega o número de linhas e o número de colunas que a planilha tem preenchido.
                 - Faça uma cópia da sua planilha Excel antes de iniciar a importação, só por precaução. Em alguns testes, o arquivo ficou bloqueado, mesmo depois de finalizado a execução do programa. Para desbloquear nesse caso, basta salvar o arquivo Excel com outro nome. }
                 if k >= 2 then
                    begin
                       case (r) of
                          1  : vCodFor   := VarToStr(RangeMatrix[K, r]);
                          2  : vFantasia := VarToStr(RangeMatrix[K, r]);
                          3  : vEndereco := VarToStr(RangeMatrix[K, r]);
                          4  : vBairro   := VarToStr(RangeMatrix[K, r]);
                          5  : vCidade   := VarToStr(RangeMatrix[K, r]);
                          6  : vCep      := VarToStr(RangeMatrix[K, r]);
                          7  : vEstado   := VarToStr(RangeMatrix[K, r]);
                          8  : vTel      := VarToStr(RangeMatrix[K, r]);
                          9  : vInsc     := VarToStr(RangeMatrix[K, r]);
                          10 : vCnpj     := VarToStr(RangeMatrix[K, r]);
                          11 : vEmail    := VarToStr(RangeMatrix[K, r]);
                          12 : vNome     := VarToStr(RangeMatrix[K, r]);
                          13 : vNumero   := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 //if ConteudoLinha.IsEmpty then
                 //   Separador := ''
                 //else
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;

           //Carregar o objeto
           if k >= 2 then
              begin
                  with objFornecedor do
                  begin

                     ForId                      := StrToInt(vCodFor);
                     ForRSocialNome             := Trim(Copy(vNome, 0, 100));
                     objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(vCidade);   {Para obter o código correto da cidade}
                     ForCnpjCpf  := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);
                     ForIeRg     := vInsc;
                     ForFantasiaApelido         := vFantasia;
                     ForEndereco                := vEndereco;
                     ForNumero                  := vNumero;
                     ForCep                     := vCep;
                     ForBairro                  := vBairro;
                     ForTelefone                := vTel;
                     ForEmail                   := vEmail;

                     //Incluir o Fornecedor
                     if (UClassImportacaoFornecedor.IncluirFornecedor(objFornecedor) = True) then
                     else
                        begin
                           ShowMessage('Erro ao incluir Fornecedor na base de dados.');
                           Exit;
                        end;
                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.CliId, 'TB_CLIENTE');
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objFornecedor);
     ShowMessage(IntToStr(vContador) + ' : FORNECEDORES PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

procedure TfrmImportacaoWgestor.btnImportaFornecedoresRNDistribuidoraClick(
  Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objFornecedor : TFornecedor;
  objCidade  : TCidade;

begin
  inherited;

  {Inicializando Objeto Fornecedor (Instanciado da Classe Cliente)}
  objFornecedor            := TFornecedor.Create;
  objFornecedor.ForCidade  := TCidade.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli       := '';
           vFantasia     := '';
           vEndereco     := '';
           vBairro       := '';
           vCidade       := '';
           vCep          := '';
           vEstado       := '';
           vTel          := '';
           vInsc         := '';
           vCnpj         := '';
           vEmail        := '';
           vNome         := '';
           vNumero       := '';

           for r := 1 to NrColunas do
              begin
                 { RangeMatrix[K, r] : Esse objeto te dá acesso ao conteúdo de Linha (k) / Coluna (r). Uma vez de posse dessa informação, sabendo quais são as suas colunas (campos). Você já pode fazer a gravação para o seu banco de dados firebird. - Esse exemplo pega o número de linhas e o número de colunas que a planilha tem preenchido.
                 - Faça uma cópia da sua planilha Excel antes de iniciar a importação, só por precaução. Em alguns testes, o arquivo ficou bloqueado, mesmo depois de finalizado a execução do programa. Para desbloquear nesse caso, basta salvar o arquivo Excel com outro nome. }
                 if k >= 2 then
                    begin
                       case (r) of
                          1  : vCodFor   := VarToStr(RangeMatrix[K, r]);
                          2  : vNome     := VarToStr(RangeMatrix[K, r]);
                          3  : vEndereco := VarToStr(RangeMatrix[K, r]);
                          4  : vBairro   := VarToStr(RangeMatrix[K, r]);
                          5  : vCep      := VarToStr(RangeMatrix[K, r]);
                          8  : vTel      := VarToStr(RangeMatrix[K, r]);
                          12 : vInsc     := VarToStr(RangeMatrix[K, r]);
                          13 : vCnpj     := VarToStr(RangeMatrix[K, r]);
                          //5  : vCidade   := VarToStr(RangeMatrix[K, r]);
                          //7  : vEstado   := VarToStr(RangeMatrix[K, r]);
                          //11 : vEmail    := VarToStr(RangeMatrix[K, r]);
                          //13 : vNumero   := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 //if ConteudoLinha.IsEmpty then
                 //   Separador := ''
                 //else
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;

           //Carregar o objeto
           if k >= 2 then
              begin
                  with objFornecedor do
                  begin

                     ForId                      := StrToInt(vCodFor);
                     ForRSocialNome             := Trim(Copy(vNome, 0, 100));
                     ForFantasiaApelido         := Trim(Copy(vNome, 0, 100));

                     // Fixar Ubá, pois, no DBF não tem dados para Cidade.
                     vCidade := 'UBA';
                     objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(vCidade);   {Para obter o código correto da cidade}

                     ForCnpjCpf  := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);
                     ForIeRg     := vInsc;

                     ForEndereco                := vEndereco;
                     //ForNumero                  := vNumero;
                     ForCep                     := vCep;
                     ForBairro                  := vBairro;
                     ForTelefone                := vTel;
                     //ForEmail                   := vEmail;

                     //Incluir o Fornecedor
                     if (UClassImportacaoFornecedor.IncluirFornecedor(objFornecedor) = True) then
                     else
                        begin
                           ShowMessage('Erro ao incluir Fornecedor na base de dados.');
                           Exit;
                        end;
                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.CliId, 'TB_CLIENTE');
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objFornecedor);
     ShowMessage(IntToStr(vContador) + ' : FORNECEDORES PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

procedure TfrmImportacaoWgestor.bAbrirClick(Sender: TObject);
begin
  inherited;
  if not dlgOpen3.Execute then Exit;
  edtArqExcelFiscal.Text := dlgOpen3.FileName;
end;

procedure TfrmImportacaoWgestor.BitBtn1Click(Sender: TObject);
begin
  inherited;
  vBuscarEmpresa := 0;

  if (cbbEmpresa.ItemIndex = 0) then
  begin
    TGlobal.GetInstance.EmpId := 1; //DMImportacaoTECMAR.fdqryEmpresaEMP_ID.AsInteger;
    vBuscarEmpresa := 1;
  end
  else
  if (cbbEmpresa.ItemIndex = 1) then
  begin
    TGlobal.GetInstance.EmpId := 2;
    vBuscarEmpresa := 3;
  end;

  UClassImportacaoTECMAR.AbrirConexaoTecmar(edtCaminhoTecmar.Text, vBuscarEmpresa);

  //DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger := 2;
  gpbImportacaoTECMAR.Enabled := True;
end;

procedure TfrmImportacaoWgestor.BitBtn2Click(Sender: TObject);
begin
  inherited;
  TGlobal.GetInstance.EmpId := 1;
  UClassImportacaoTekSystemMultiCamadas.AbrirConexaoDECOR(edtCaminhoDECOR.Text, 1);
  gpbImportacaoDECOR.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnImportarClientesPadraoClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet   : OLEVariant;
	RangeMatrix    : Variant;
	k, r, Qtde     : Integer;
  vCPF, vApelido : string;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  vObs1, vObs2, vObs3, vObs4, vObs5, vObs6, vObs7, vObs8, vObs9, vObs10, vObs11, vObs12, vObs13, vObs14, vObs15, vObs16: string;

  vNasci, vAno, vMes, vDia : string;

  objCliente : Tcliente;
  objCidade  : TCidade;

begin
  inherited;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade  := TCidade.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli       := '';
           vNome         := '';
           vTipo         := '';
           vFantasia     := '';
           vNumero       := '';
           vComplemento  := '';
           vCidade       := '';
           vCep          := '';
           vTel          := '';
           vCelular      := '';
           vCnpj         := '';
           vInsc         := '';
           vIdentidade   := '';
           vProfissao    := '';
           vEstado       := '';
           vEndereco     := '';
           vBairro       := '';
           vNascimento   := '';
           vObs          := '';
           vEmail        := '';
           vCPF          := '';
           vApelido      := '';
           vLimiteCred   := '';
           vObs1         := '';
           vObs2         := '';
           vObs3         := '';
           vObs4         := '';
           vObs5         := '';
           vObs6         := '';
           vObs7         := '';
           vObs8         := '';
           vObs9         := '';
           vObs10        := '';
           vObs11        := '';
           vObs12        := '';
           vObs13        := '';
           vObs14        := '';
           vObs15        := '';
           vObs16        := '';
           vNasci        := '';
           vAno          := '';
           vDia          := '';
           vMes          := '';
           vCadastro     := '';
           vStatus       := '';

           for r := 1 to NrColunas do
              begin
                 { RangeMatrix[K, r] : Esse objeto te dá acesso ao conteúdo de Linha (k) / Coluna (r). Uma vez de posse dessa informação, sabendo quais são as suas colunas (campos). Você já pode fazer a gravação para o seu banco de dados firebird. - Esse exemplo pega o número de linhas e o número de colunas que a planilha tem preenchido.
                 - Faça uma cópia da sua planilha Excel antes de iniciar a importação, só por precaução. Em alguns testes, o arquivo ficou bloqueado, mesmo depois de finalizado a execução do programa. Para desbloquear nesse caso, basta salvar o arquivo Excel com outro nome. }
                 if k >= 2 then
                    begin
                       case (r) of

                          1  : vCodCli      := VarToStr(RangeMatrix[K, r]);
                          2  : vNome        := VarToStr(RangeMatrix[K, r]);
                          3  : vFantasia    := VarToStr(RangeMatrix[K, r]);
                          4  : vCnpj        := VarToStr(RangeMatrix[K, r]);
                          5  : vNumero      := VarToStr(RangeMatrix[K, r]);

                          //3  : vInsc        := VarToStr(RangeMatrix[K, r]);
                          //6  : vEndereco    := VarToStr(RangeMatrix[K, r]);

                          //8  : vComplemento := VarToStr(RangeMatrix[K, r]);
                          //9  : vBairro      := VarToStr(RangeMatrix[K, r]);
                          //11 : vCep         := VarToStr(RangeMatrix[K, r]);
                          //12 : vCadastro    := VarToStr(RangeMatrix[K, r]);
                          //13 : vObs1        := VarToStr(RangeMatrix[K, r]);
                          //14 : vTel         := VarToStr(RangeMatrix[K, r]);
                          //15 : vEmail       := VarToStr(RangeMatrix[K, r]);
                          //2  : vNascimento  := VarToStr(RangeMatrix[K, r]);
                          //10 : vEstado      := VarToStr(RangeMatrix[K, r]);
                          //13 : vCelular     := VarToStr(RangeMatrix[K, r]);
                          //16 : vLimiteCred  := VarToStr(RangeMatrix[K, r]);
                          //17 : vStatus      := VarToStr(RangeMatrix[K, r]);
                          //18 : vTipo        := VarToStr(RangeMatrix[K, r]);
                          //19 : vObs         := VarToStr(RangeMatrix[K, r]);
                          //16 : vObs1        := VarToStr(RangeMatrix[K, r]);
                          //18 : vObs2        := VarToStr(RangeMatrix[K, r]);
                          //19 : vTel         := VarToStr(RangeMatrix[K, r]);
                          //20 : vObs3        := VarToStr(RangeMatrix[K, r]);
                          //9  : vCPF         := VarToStr(RangeMatrix[K, r]);
                          //10 : vIdentidade  := VarToStr(RangeMatrix[K, r]);
                          //21 : vObs1        := VarToStr(RangeMatrix[K, r]);
                          //22 : vObs2        := VarToStr(RangeMatrix[K, r]);
                          //23 : vObs3        := VarToStr(RangeMatrix[K, r]);
                          //24 : vObs4        := VarToStr(RangeMatrix[K, r]);
                          //25 : vObs5        := VarToStr(RangeMatrix[K, r]);
                          //26 : vObs6        := VarToStr(RangeMatrix[K, r]);
                          //27 : vObs7        := VarToStr(RangeMatrix[K, r]);
                          //28 : vObs8        := VarToStr(RangeMatrix[K, r]);
                          //29 : vObs9        := VarToStr(RangeMatrix[K, r]);
                          //30 : vObs10       := VarToStr(RangeMatrix[K, r]);
                          //31 : vObs11       := VarToStr(RangeMatrix[K, r]);
                          //32 : vObs12       := VarToStr(RangeMatrix[K, r]);
                          //33 : vObs13       := VarToStr(RangeMatrix[K, r]);
                          //34 : vObs14       := VarToStr(RangeMatrix[K, r]);
                          //35 : vObs15       := VarToStr(RangeMatrix[K, r]);
                          //36 : vObs16       := VarToStr(RangeMatrix[K, r]);
                          //16 : vApelido     := VarToStr(RangeMatrix[K, r]);
                          //24 : vProfissao   := VarToStr(RangeMatrix[K, r]);

                       end;
                    end;
                 //if ConteudoLinha.IsEmpty then
                 //   Separador := ''
                 //else
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(Copy(ConteudoLinha, 1, 80));   // Vamos mostrar os 80 primeiros caracteres.
           vContador := vContador + 1;

           //Carregar o objeto
           if k >= 2 then
              begin
                  with objCliente do
                  begin

                     CliId              := StrToInt(vCodCli);  //vContador;   //
                     CliRSocialNome     := Trim(Copy(vNome, 0, 100));
                     CliFantasiaApelido := Trim(Copy(vNome, 0, 100));  // vFantasia;
                     //CliEndereco        := vEndereco;
                     //CliNumero          := vNumero;
                     //CliComplemento     := vComplemento;
                     //CliBairro          := vBairro;

                     //CliObservacao      := vObs; // +

                     //vCidade := StringReplace(vCidade,'MG', '',[rfReplaceAll]);

                     // Para obter o código correto da cidade
//                     if (RetornaMeuCodigoCidadePorNome(vCidade)) < 1 then
//                       begin
//                         //CliObservacao := 'CIDADE: ' + Copy(vCidade, 0, 100) + 'MENSAGEM 01: ' + vObs; //+
//                       end
//                     else
//                     begin
//                        objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(vCidade);
//                     end;

                     vCidade := '2334';

                     //CliCep             := vCep;
                     //CliTelefone        := vObs1 + Copy(vTel,0, 20);


                     // PARA PUXAR DE SIMÃO PEREIRA (MERCADO TREM BÃO).
                        if (vNumero <> '5') then
                        begin
                          CliCnpjCpf         := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 11);
                          CliIeRg            := EmptyStr;
                          CliTipoPessoa      := 'F';
                        end
                        else
                        begin
                          CliCnpjCpf         := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);
                          CliIeRg            := vInsc;
                          CliTipoPessoa      := 'J';
                        end;



                     //vCPF := StringReplace(vCPF,'.', '',[rfReplaceAll]);
                     //vCPF := StringReplace(vCPF,'/', '',[rfReplaceAll]);
                     //vCPF := StringReplace(vCPF,'-', '',[rfReplaceAll]);
                     //Qtde := Length(vCPF);


//                     if (vTipo = 'False') then   // if (Qtde < 12) then
//                     begin
//                        if (Qtde <= 11) then
//                        begin
//                          if (CliCnpjCpf = EmptyStr) then
//                          begin
//                            CliCnpjCpf         := EmptyStr;
//                            CliIeRg            := EmptyStr;
//                            CliTipoPessoa      := 'F';
//                          end
//                          else
//                          begin
//                            CliCnpjCpf         := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 11);
//                            CliIeRg            := vInsc;
//                            CliTipoPessoa      := 'F';
//                          end;
//                        end;
//                     end
//                     else
//                     begin
//                        if (CliCnpjCpf = EmptyStr) then
//                        begin
//                          CliCnpjCpf         := EmptyStr;
//                          CliIeRg            := EmptyStr;
//                          CliTipoPessoa      := 'J';
//                        end
//                        else
//                        begin
//                          CliCnpjCpf         := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);
//                          CliIeRg            := vInsc;
//                          CliTipoPessoa      := 'J';
//                        end;
//                     end;

//                     if (vTipo = 'False') then   // if (Qtde < 12) then
//                       begin
//                         if (CliCnpjCpf = EmptyStr) then
//                           begin
//                             CliCnpjCpf         := EmptyStr;
//                             CliIeRg            := EmptyStr;
//                             CliTipoPessoa      := 'F';
//                           end
//                         else
//                           begin
//                             CliCnpjCpf         := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 11);
//                             CliIeRg            := vInsc;
//                             CliTipoPessoa      := 'F';
//                           end;
//                       end;

                     //if (vTipo = 'True') then   // if (Qtde < 12) then
                     //  begin

                         //if (CliCnpjCpf = EmptyStr) then
                         //  begin
                         //    CliCnpjCpf         := EmptyStr;
                         //    CliIeRg            := EmptyStr;
                         //    CliTipoPessoa      := 'J';
                         //  end
                         //else
                         //  begin
               //              CliCnpjCpf         := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);
               //              CliIeRg            := vInsc;
               //              CliTipoPessoa      := 'J';
                         //end;
                     //  end;

                     CliStatus        := 'A';

                     //vNascimento := Copy(vNascimento, 1, 10);
                     //if (vNascimento = EmptyStr) then
                     //  begin
                     //    CliDtNascimento  := StrToDate('01/01/2000');
                     //  end
                     //else
                     //  begin
                     //    CliDtNascimento  := StrToDate(vNascimento);   // vNasci := Copy(vNascimento, 3, 1);
                     //end;

                     //CliCelular       := vCelular;
                     //CliEmail         := Copy(vEmail, 1, 50);

                     //vCadastro := Copy(vCadastro, 1, 10);
                     //if (vCadastro = EmptyStr) then
                     //  begin
                     //    CliDtCadastro  := StrToDate('01/01/2000');
                     //  end
                     //else
                     //  begin
                     //    CliDtCadastro  := StrToDate(vCadastro);   // vNasci := Copy(vNascimento, 3, 1);
                     //end;

                     //if (vLimiteCred = EmptyStr) then
                     //  begin
                     //    CliLimiteCredito  := 0;
                     //  end
                     //else
                     //  begin
                     //    CliLimiteCredito  := StrToCurr(vLimiteCred);   // vNasci := Copy(vNascimento, 3, 1);
                     //end;

                     //CliProfissao       := vProfissao;
                     //CliFax         := vObs3;

                     //Incluir o Cliente
                     try
                       if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
                       else
                         begin
                             ShowMessage('Erro ao incluir Cliente na base de dados.');
                             Exit;
                         end;
                     except
                       Sleep(0);
                     end;
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objCliente);
     ShowMessage(IntToStr(vContador) + ' : CLIENTES PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

procedure TfrmImportacaoWgestor.btnCodigoBarrasClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet   : OLEVariant;
	RangeMatrix    : Variant;
	k, r           : Integer;
  vEstoque, vCod, vBarras : string;

  VarTXT, VarTXTErro                               : TextFile;
  Linha, vMensagem, vCodigo, vPreco2, vCaminhoNome : string;


  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objProduto        : TProduto;
  objTributo        : TProdutoTributo;
  objProdutoTributo : TProdutoTributo;
  objProdutoMov     : TProdutoItem;

begin
  inherited;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto        := TProduto.Create;
  objTributo        := TProdutoTributo.Create;
  objProdutoTributo := TProdutoTributo.Create;


  vCaminhoNome := ('E:\Dados Clientes\Casa Biscoito' + '\ProdutosNaoEncontrados.txt');      //Coloque o endereço a ser salvo
  AssignFile(VarTXTErro, vCaminhoNome);
  Rewrite(VarTXTErro);


  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');
  vAntigo       := 1;

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vBarras       := '';
           vCod          := '';

           for r := 1 to NrColunas do
              begin
                 if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
                    begin
                       case (r) of
                          1  : vCod        := VarToStr(RangeMatrix[K, r]);
                          2  : vBarras     := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;
           //Carregar o objeto
           if k >= 2 then
              begin
                  with objProduto do
                  begin
                     PrdID           := StrToInt(vCod);    // ID do produto.
                     PrdCodBarras    := vBarras;           // Barras do produto.
                  end;

                  objProduto := UClassProduto.RetornarDadosProduto(StrToInt(vCod));

                  //// Essa rotina é para incluir Código de Barras quando for necessário. Só para lembrar, tinha o banco do Mercado Mundial só com codigo interno e nao tinha código de barras.
                  //// Ela lê o codigo interno e lança na tabela os codigos de barras que estão no TXT.
                  if (objProduto.PrdID > 0) then
                     begin
                        if (objProduto.PrdID <> vAntigo) then
                        begin
                         UClassImportacaoProduto.IncluirCodigosBarras(UClassGlobal.TGlobal.GetInstance.EmpId, objProduto.PrdID, vBarras, '1', 'S', DMBase.fdtrnsBase);
                        end
                        else
                        begin
                         UClassImportacaoProduto.IncluirCodigosBarras(UClassGlobal.TGlobal.GetInstance.EmpId, objProduto.PrdID, vBarras, '1', 'N', DMBase.fdtrnsBase);
                       end;
                        vAntigo := objProduto.PrdID;
                     end
                  else
                  begin
                   // vamos montar um arquivo de erros com os itens que não existem no cadastro.
                   Writeln(VarTXTErro, 'Produto: ' + vCod + ' Codigo de barras: ' + vBarras + ' não encontrado'); // escreve no arquivo e desce uma linha
                  end;

              end;

        end;
  finally
     // Destruir Objetos
     FreeAndNil(objProduto);
     ShowMessage(IntToStr(vContador) + ' : PRODUTOS PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;

     Closefile(VarTXTErro);    //fecha o handle de arquivo

  end;
end;

procedure TfrmImportacaoWgestor.btnCodigoBarrasPadraoClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet   : OLEVariant;
	RangeMatrix    : Variant;
	k, r           : Integer;
  vEstoque, vCod : string;

  VarTXT, VarTXTErro                               : TextFile;
  Linha, vMensagem, vCodigo, vPreco2, vCaminhoNome : string;


  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objProduto        : TProduto;
  objTributo        : TProdutoTributo;
  objProdutoTributo : TProdutoTributo;
  objProdutoMov     : TProdutoItem;
  vobjProdCodBarras: TProdutoCodBarras;

begin
  inherited;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto        := TProduto.Create;
  objTributo        := TProdutoTributo.Create;
  objProdutoTributo := TProdutoTributo.Create;


  vCaminhoNome := ('E:\Dados Clientes\A Banco Vazio' + '\ProdutosNaoEncontrados.txt');      //Coloque o endereço a ser salvo
  AssignFile(VarTXTErro, vCaminhoNome);
  Rewrite(VarTXTErro);


  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');
  vAntigo       := 1;

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vEstoque      := '';
           vCod          := '';

           for r := 1 to NrColunas do
              begin
                 if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
                    begin
                       case (r) of
                          1  : vCod        := VarToStr(RangeMatrix[K, r]);
                          2  : vEstoque    := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;
           //Carregar o objeto
           if k >= 2 then
              begin

                // Aqui quando vou buscar no Excel pelo código interno do produto (ID) que é a maioria das vezes. Quando só tiver Barras (exemplo de Pitangui, tem o processo mais abaixo).
                with objProduto do
                begin
                   // quando for incluir codigo de barras
                   // PrdID           := StrToInt(vCod);    // ID do produto.
                   // PrdCodBarras    := vBarras;           // Qtde em estoque.
                   // quando for incluir Estoque Fiscal
                   PrdID      := StrToInt(vCod);
                   PrdEstoque := StrToCurr(vEstoque);
                end;
                objProduto := UClassProduto.RetornarDadosProduto(StrToInt(vCod));
                // Incluir Movimentação de inclusão. Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
                if (objProduto.PrdID > 0) then
                begin
                  objProdutoMov := TProdutoItem.Create;
                  try
                    objProdutoMov.PrdmProduto          := objProduto.PrdID;
                    objProdutoMov.PrdmTipo             := 'ACE';
                    objProdutoMov.PrdmDtMovimento      := StrToDate('31/10/2021');
                    objProdutoMov.PrdmQuantidade       := StrToCurr(vEstoque);
                    objProdutoMov.PrdmHistorico        := 'IMPORTACAO ESTOQUE SISTEMA ANTIGO';
                    objProdutoMov.PrdmDtLancamento     := getNow();
                    objProdutoMov.PrdmOrigemMovimento  := 'IMPORTACAO';
                    objProdutoMov.PrdmOrigemNumero     := objProduto.PrdID;
                    objProdutoMov.PrdmUsuario          := 1; // TGlobal.GetInstance.UsuId;
                    UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMProduto.fdtrnsProduto);
                  finally
                    FreeAndNil(objProdutoMov);
                  end;
                end
                else
                begin
                 // vamos montar um arquivo de erros com os itens que não existem no cadastro.
                 Writeln(VarTXTErro, 'Produto: ' + vCod + ' Estoque: ' + vEstoque + ' não encontrado'); // escreve no arquivo e desce uma linha
                end;

                  // Aqui é o processo quando é Barras e não ID do produto. Caso de Pitangui que veio no Excel "BARRAS / ESTOQUE".
                  //                  with objProduto do
                  //                  begin
                  //                     // quando for incluir codigo de barras
                  //                     // PrdID           := StrToInt(vCod);    // ID do produto.
                  //                     // PrdCodBarras    := vBarras;           // Qtde em estoque.
                  //                     // quando for incluir Estoque Fiscal
                  //                     //PrdID      := StrToInt(vCod);
                  //                     PrdEstoque := StrToCurr(vEstoque);
                  //                  end;
                  //                  //objProduto := UClassProduto.RetornarDadosProduto(StrToInt(vCod));
                  //                  vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(vCod);
                  //                  // Incluir Movimentação de inclusão. Alimentar Objeto RecebimentoItem para inclusão do registro de Movimentação
                  //                  if  (vobjProdCodBarras.PrdcProduto > 0) then
                  //                  begin
                  //                    objProdutoMov := TProdutoItem.Create;
                  //                    try
                  //                      objProdutoMov.PrdmProduto          := vobjProdCodBarras.PrdcProduto;
                  //                      objProdutoMov.PrdmTipo             := 'ACE';
                  //                      objProdutoMov.PrdmDtMovimento      := StrToDate('31/10/2021');
                  //                      objProdutoMov.PrdmQuantidade       := StrToCurr(vEstoque);
                  //                      objProdutoMov.PrdmHistorico        := 'IMPORTACAO ESTOQUE SISTEMA ANTIGO';
                  //                      objProdutoMov.PrdmDtLancamento     := getNow();
                  //                      objProdutoMov.PrdmOrigemMovimento  := 'IMPORTACAO';
                  //                      objProdutoMov.PrdmOrigemNumero     := vobjProdCodBarras.PrdcProduto;
                  //                      objProdutoMov.PrdmUsuario          := 1; // TGlobal.GetInstance.UsuId;
                  //                      UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMProduto.fdtrnsProduto);
                  //                    finally
                  //                      FreeAndNil(objProdutoMov);
                  //                    end;
                  //                  end
                  //                  else
                  //                  begin
                  //                   // vamos montar um arquivo de erros com os itens que não existem no cadastro.
                  //                   Writeln(VarTXTErro, 'Produto: ' + vCod + ' Estoque: ' + vEstoque + ' não encontrado'); // escreve no arquivo e desce uma linha
                  //                  end;

                  // Fim do processo de Pitangui.

                  //// Essa rotina é para incluir Código de Barras quando for necessário. Só para lembrar, tinha o banco do Mercado Mundial só com codigo interno e nao tinha código de barras.
                  //// Ela lê o codigo interno e lança na tabela os codigos de barras que estão no TXT.
                  ///
                  //if (objProduto.PrdID > 0) then
                  //   begin
                  //      if (objProduto.PrdID <> vAntigo) then
                  //      begin
                  //       UClassImportacaoProduto.IncluirCodigosBarras(UClassGlobal.TGlobal.GetInstance.EmpId, objProduto.PrdID, vBarras, '1', 'S', DMBase.fdtrnsBase);
                  //      end
                  //      else
                  //      begin
                  //       UClassImportacaoProduto.IncluirCodigosBarras(UClassGlobal.TGlobal.GetInstance.EmpId, objProduto.PrdID, vBarras, '1', 'N', DMBase.fdtrnsBase);
                  //     end;
                  //      vAntigo := objProduto.PrdID;
                  //   end;

              end;

        end;
  finally
     // Destruir Objetos
     FreeAndNil(objProduto);
     ShowMessage(IntToStr(vContador) + ' : PRODUTOS PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;

     Closefile(VarTXTErro);    //fecha o handle de arquivo

  end;
end;

procedure TfrmImportacaoWgestor.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.FinalizarTransacoes;
  Self.Close;
end;

procedure TfrmImportacaoWgestor.btnConectarChipIIClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoChipII.AbrirConexaoChipII(edtCaminhoChipII.Text);
  TGlobal.GetInstance.EmpId := DMImportacaochipII.qryEmpresaEMP_ID.AsInteger;
  gpbImportacaoChipII.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.AbrirConexaoMDB(edtCaminhoParmasoft.Text);
  grpImportacaoParmasoft.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarDATACClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoDATAC.AbrirConexaoDATAC(edtCaminhoDATAC.Text);
  TGlobal.GetInstance.EmpId := DMImportacaoDATAC.fdqryEmpresaEMP_ID.AsInteger;
  gpbImportacaoDATAC.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarDigisatClick(Sender: TObject);
begin
  inherited;
  if (cbbTipoImportacao.ItemIndex = 2) then
    UClassImportacaoDigisat.AbrirConexaoSIA
  else
    UClassImportacaoDigisat.AbrirConexaoDIGISAT(edtCaminhoDigisat.Text);

    gpbImportacaoDigisat.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarGDORClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoGDOR.AbrirConexaoGDOR(edtCaminhoGDOR.Text);
  TGlobal.GetInstance.EmpId := DMImportacaoGDOR.qryEmpresaEMP_ID.AsInteger;
  gpbImportacaoGDOR.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarMosaicoClick(Sender: TObject);
begin
  inherited;
  {Conectar MSSQL Server}
  UClassImportacaoMOSAICO.AbrirConexaoMOSAICO(edtServidorMosaico.Text, edtBancoMosaico.Text);
  TGlobal.GetInstance.EmpId := DMImportacaoMOSAICO.fdqryEmpresaEMP_ID.AsInteger;
  gpbImportacaoMosaico.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnConectarPadUbaenseClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoCompuFor.AbrirConexaoCompuFor(edtCaminhoCompuFor.Text);
  TGlobal.GetInstance.EmpId := DMImportacaoCompuFor.fdqryEmpresaEMP_ID.AsInteger;
  gpbImportacaoCompuFor.Enabled := True;
end;

procedure TfrmImportacaoWgestor.btnExportarCadastrosClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.ExportarGrupo(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, DMImportacaoWGestor.qryEmpresaDestrinoEMP_ID.AsInteger, DMBase.fdtrnsBase);
  UClassImportacaoWGestor.ExportarSubGrupo(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, DMImportacaoWGestor.qryEmpresaDestrinoEMP_ID.AsInteger, DMBase.fdtrnsBase);
  UClassImportacaoWGestor.ExportarMarca(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, DMImportacaoWGestor.qryEmpresaDestrinoEMP_ID.AsInteger, DMBase.fdtrnsBase);
  UClassImportacaoWGestor.ExportarProduto(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, DMImportacaoWGestor.qryEmpresaDestrinoEMP_ID.AsInteger, DMBase.fdtrnsBase);
end;

procedure TfrmImportacaoWgestor.btnImportacaoParmasoftClick(Sender: TObject);
begin
  inherited;
  if (chkFinanceiroParmasoft.Checked = True) then
    chkClienteParmasoft.Checked := True;

  if (chkProdutoParmasoft.Checked = True) then
  begin
    chkGrupoParmasoft.Checked := True;
    chkMarcaParmasoft.Checked := True;
    chkLigacaoParmasoft.Checked := True;
  end;

  //LimparTabelasImportacao;
  ImportarDadosParmasoft;
end;

procedure TfrmImportacaoWgestor.btnImportarChipIIClick(Sender: TObject);
begin
  inherited;
  if (chkProdutoChipII.Checked = True) then
  begin
    chkGrupoChipII.Checked := True;
    chkMarcaChipII.Checked := True;
  end;
  //LimparTabelasImportacao;
  ImportarDadosChipII;
end;

procedure TfrmImportacaoWgestor.btnImportarDATACClick(Sender: TObject);
begin
  inherited;
//if (ckbProdutoDATAC.Checked = True) then
//  begin
//    ckbGrupoDATAC.Checked := True;
//  end;
  //LimparTabelasImportacao;
  ImportarDadosDATAC;
end;

procedure TfrmImportacaoWgestor.btnImportaRecebimentosSimpleSoftClick(
  Sender: TObject);
begin
  SimpleSoft('RECEBIMENTO');
end;

procedure TfrmImportacaoWgestor.btnImportarFornecedorClick(Sender: TObject);
begin
  inherited;
  SimpleSoft('FORNECEDOR');
end;

procedure TfrmImportacaoWgestor.btnImportarFornecedoresPadraoClick(
  Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r, Qtde   : Integer;
  vCPF, vCI    : string;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objFornecedor : TFornecedor;
  objCidade  : TCidade;

begin
  inherited;

  {Inicializando Objeto Fornecedor (Instanciado da Classe Cliente)}
  objFornecedor            := TFornecedor.Create;
  objFornecedor.ForCidade  := TCidade.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli       := '';
           vTipo         := '';
           vFantasia     := '';
           vEndereco     := '';
           vBairro       := '';
           vCidade       := '';
           vCep          := '';
           vComplemento  := '';
           vEstado       := '';
           vTel          := '';
           vInsc         := '';
           vCnpj         := '';
           vEmail        := '';
           vNome         := '';
           vNumero       := '';
           vCPF          := '';
           vCI           := '';
           vObs          := '';
           vFax          := '';
           vCelular      := '';
           vCadastro     := '';
           vNascimento   := '';

           for r := 1 to NrColunas do
              begin
                 { RangeMatrix[K, r] : Esse objeto te dá acesso ao conteúdo de Linha (k) / Coluna (r). Uma vez de posse dessa informação, sabendo quais são as suas colunas (campos). Você já pode fazer a gravação para o seu banco de dados firebird. - Esse exemplo pega o número de linhas e o número de colunas que a planilha tem preenchido.
                 - Faça uma cópia da sua planilha Excel antes de iniciar a importação, só por precaução. Em alguns testes, o arquivo ficou bloqueado, mesmo depois de finalizado a execução do programa. Para desbloquear nesse caso, basta salvar o arquivo Excel com outro nome. }
                 if k >= 2 then
                    begin
                       case (r) of
                          1  : vCodFor      := VarToStr(RangeMatrix[K, r]);  //vContador;
                          2  : vTipo        := VarToStr(RangeMatrix[K, r]);
                          3  : vNome        := VarToStr(RangeMatrix[K, r]);
                          4  : vFantasia    := VarToStr(RangeMatrix[K, r]);
                          5 : vCPF         := VarToStr(RangeMatrix[K, r]);
                          6 : vCI          := VarToStr(RangeMatrix[K, r]);
                          7  : vEndereco    := VarToStr(RangeMatrix[K, r]);
                          8  : vComplemento := VarToStr(RangeMatrix[K, r]);
                          9  : vNumero      := VarToStr(RangeMatrix[K, r]);
                          10 : vBairro      := VarToStr(RangeMatrix[K, r]);
                          11 : vCidade      := VarToStr(RangeMatrix[K, r]);
                          12 : vCep         := VarToStr(RangeMatrix[K, r]);
                          13 : vTel         := VarToStr(RangeMatrix[K, r]);
                          14 : vFax         := VarToStr(RangeMatrix[K, r]);
                          15 : vCelular     := VarToStr(RangeMatrix[K, r]);
                          16 : vEmail       := VarToStr(RangeMatrix[K, r]);
                          17 : vObs         := VarToStr(RangeMatrix[K, r]);
                          18 : vCadastro    := VarToStr(RangeMatrix[K, r]);
                          19 : vNascimento  := VarToStr(RangeMatrix[K, r]);

                          //7  : vEstado   := VarToStr(RangeMatrix[K, r]);
                          //14 : vCnpj     := VarToStr(RangeMatrix[K, r]);
                          //15 : vInsc     := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 //if ConteudoLinha.IsEmpty then
                 //   Separador := ''
                 //else
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;

           //Carregar o objeto
           if k >= 2 then
              begin
                  with objFornecedor do
                  begin
                     ForId                         := StrToInt(vCodFor);  //vContador;
                     ForRSocialNome                := Trim(Copy(vNome, 0, 100));
                     ForFantasiaApelido            := Trim(Copy(vFantasia, 0, 80));
                     ForStatus                     := 'A';

                     objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(vCidade);   {Para obter o código correto da cidade}

                     if (vtipo = 'F') then
                     begin
                        ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCPF), 0, 14);
                        ForIeRg       := vCI;
                        ForTipoPessoa := 'F';
                     end
                     else
                     begin
                        ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCPF), 0, 14);
                        ForIeRg       := vCI;
                        ForTipoPessoa := 'J';
                     end;

//                     vCPF := StringReplace(vCPF,'.', '',[rfReplaceAll]);
//                     vCPF := StringReplace(vCPF,'/', '',[rfReplaceAll]);
//                     vCPF := StringReplace(vCPF,'-', '',[rfReplaceAll]);
//
//                     Qtde := Length(vCPF);
//
//                     if (Qtde < 12) then   //  if (vTipo = 'Física') then   //if (vtipo = 'F') then
//                     begin
//                        ForCnpjCpf         := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCPF), 0, 11);
//                        ForIeRg            := vCI;
//                        ForTipoPessoa      := 'F';
//                     end
//                     else
//                     begin
//                        ForCnpjCpf         := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCPF), 0, 14);
//                        ForIeRg            := vCI;   //vInsc;
//                        ForTipoPessoa      := 'J';
//                     end;

                     ForEndereco                   := vEndereco;
                     ForNumero                     := vNumero;
                     ForCep                        := vCep;
                     ForBairro                     := vBairro;
                     ForTelefone                   := vTel;
                     ForObservacao                 := vObs;
                     ForEmail                      := vEmail;
                     ForComplemento                := vComplemento;
                     ForFax                        := vFax;
                     ForCelular                    := vCelular;

                     if (vCadastro = EmptyStr) then
                       begin
                         ForDtCadastro  := StrToDate('01/01/2000');
                       end
                     else
                       begin
                         ForDtCadastro  := StrToDate(vCadastro);
                     end;

                     if (vNascimento = EmptyStr) then
                       begin
                         ForDtNascimento  := StrToDate('01/01/2000');
                       end
                     else
                       begin
                         ForDtNascimento  := StrToDate(vNascimento);
                     end;

                     //Incluir o Fornecedor
                     if (UClassImportacaoFornecedor.IncluirFornecedor(objFornecedor) = True) then
                     else
                        begin
                           ShowMessage('Erro ao incluir Fornecedor na base de dados.');
                           Exit;
                        end;
                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objFornecedor.CliId, 'TB_CLIENTE');
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objFornecedor);
     ShowMessage(IntToStr(vContador) + ' : FORNECEDORES PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

procedure TfrmImportacaoWgestor.btnImportarFornecedorSomarClick(
  Sender: TObject);
begin
  inherited;
  ImportarPessoa('FORNECEDOR');
end;

procedure TfrmImportacaoWgestor.btnImportarGDORClick(Sender: TObject);
begin
  inherited;
  if (chkProdutoGDOR.Checked = True) then
  begin
    chkGrupoGDOR.Checked := True;
    chkMarcaGDOR.Checked := True;
  end;
  //LimparTabelasImportacao;
  ImportarDadosGDOR;
end;

procedure TfrmImportacaoWgestor.btnImportarMosaicoClick(Sender: TObject);
begin
  inherited;
  if (ckbProdutoMosaico.Checked = True) then
  begin
//    ckbGrupoMosaico.Checked := True;
//    ckbMarcaMosaico.Checked := True;
  end;
  ImportarDadosMosaico;
end;

procedure TfrmImportacaoWgestor.btnImportarPadUbaenseClick(Sender: TObject);
begin
  inherited;
  ImportarDadosCompuFor;
end;

procedure TfrmImportacaoWgestor.btnImportarPagamentoClick(Sender: TObject);
begin
  inherited;
  SimpleSoft('PAGAMENTOS');
end;

procedure TfrmImportacaoWgestor.btnImportarProdutosFaltaramClick(Sender: TObject);
const
  xlCellTypeLastCell = $0000000B;
var
  Excel: OLEVariant;

  function StrToCurrSeguro(const AValor: string): Currency;
  var
    S: string;
    FS: TFormatSettings;
  begin
    Result := 0;
    S := Trim(AValor);
    if S = '' then
      Exit;

    S := StringReplace(S, 'R$', '', [rfReplaceAll, rfIgnoreCase]);
    S := Trim(S);

    FS := TFormatSettings.Create;
    FS.DecimalSeparator := ',';
    FS.ThousandSeparator := '.';
    try
      Result := StrToCurr(S, FS);
      Exit;
    except
    end;

    S := StringReplace(S, '.', '', [rfReplaceAll]);
    S := StringReplace(S, ',', '.', [rfReplaceAll]);

    FS.DecimalSeparator := '.';
    FS.ThousandSeparator := ',';
    try
      Result := StrToCurr(S, FS);
    except
      Result := 0;
    end;
  end;

  function ColunaPorNome(const RangeMatrix: Variant; const NomeCampo: string; NrColunas: Integer): Integer;
  var
    C: Integer;
    NomeColuna: string;
  begin
    Result := 0;
    for C := 1 to NrColunas do
    begin
      NomeColuna := Trim(VarToStr(RangeMatrix[1, C]));
      if SameText(NomeColuna, NomeCampo) then
      begin
        Result := C;
        Exit;
      end;
    end;
  end;

  function ValorColuna(const RangeMatrix: Variant; Linha, Coluna: Integer): string;
  begin
    Result := '';
    if Coluna > 0 then
      Result := Trim(VarToStr(RangeMatrix[Linha, Coluna]));
  end;

  procedure ImportarSomenteNovosPorDescricao(const AArquivo: string);
  var
    Workbook: OLEVariant;
    Sheet: OLEVariant;
    RangeMatrix: Variant;

    NrLinhas: Integer;
    NrColunas: Integer;
    K: Integer;

    ColPCODBARRA: Integer;
    ColPCODFAB: Integer;
    ColPDESC: Integer;
    ColPUND: Integer;
    ColPCOMPRA: Integer;
    ColPRCVENDAV: Integer;
    ColPNCM: Integer;
    ColPCEST: Integer;
    ColPCST: Integer;

    vBarras: string;
    vCodFab: string;
    vNome: string;
    vUnidade: string;
    vCusto: string;
    vVenda: string;
    vNcm: string;
    vCEST: string;
    vCst: string;

    vNovoCodigo: Integer;
    vPrecoVenda: Currency;
    vTotalImportados: Integer;
    vTotalJaExiste: Integer;

    objProduto: TProduto;
    objProdutoTributo: TProdutoTributo;
  begin
    if not FileExists(AArquivo) then
      raise Exception.Create('Arquivo não encontrado: ' + AArquivo);

    vTotalImportados := 0;
    vTotalJaExiste := 0;

    Workbook := Excel.Workbooks.Open(AArquivo);
    try
      Sheet := Workbook.WorkSheets[1];
      Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

      NrLinhas := Excel.ActiveCell.Row;
      NrColunas := Excel.ActiveCell.Column;

      RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

      ColPCODBARRA := ColunaPorNome(RangeMatrix, 'PCODBARRA', NrColunas);
      ColPCODFAB   := ColunaPorNome(RangeMatrix, 'PENDEREC', NrColunas);
      ColPDESC     := ColunaPorNome(RangeMatrix, 'PDESC', NrColunas);
      ColPUND      := ColunaPorNome(RangeMatrix, 'PUND', NrColunas);
      ColPCOMPRA   := ColunaPorNome(RangeMatrix, 'PCOMPRA', NrColunas);
      ColPRCVENDAV := ColunaPorNome(RangeMatrix, 'PRCVENDAV', NrColunas);

      if ColPRCVENDAV = 0 then
        ColPRCVENDAV := ColunaPorNome(RangeMatrix, 'PVENDAAV', NrColunas);

      ColPNCM  := ColunaPorNome(RangeMatrix, 'PNCM', NrColunas);
      ColPCEST := ColunaPorNome(RangeMatrix, 'PCEST', NrColunas);
      ColPCST  := ColunaPorNome(RangeMatrix, 'PCST', NrColunas);

      if ColPDESC = 0 then
        raise Exception.Create('Coluna PDESC não encontrada no arquivo: ' + AArquivo);

      for K := 2 to NrLinhas do
      begin
        vBarras  := ValorColuna(RangeMatrix, K, ColPCODBARRA);
        vCodFab  := ValorColuna(RangeMatrix, K, ColPCODFAB);
        vNome    := ValorColuna(RangeMatrix, K, ColPDESC);
        vUnidade := ValorColuna(RangeMatrix, K, ColPUND);
        vCusto   := ValorColuna(RangeMatrix, K, ColPCOMPRA);
        vVenda   := ValorColuna(RangeMatrix, K, ColPRCVENDAV);
        vNcm     := ValorColuna(RangeMatrix, K, ColPNCM);
        vCEST    := ValorColuna(RangeMatrix, K, ColPCEST);
        vCst     := ValorColuna(RangeMatrix, K, ColPCST);

        if Trim(vNome) = '' then
          Continue;

        // CHECK APENAS PELA DESCRIÇÃO
        if ProdutoDuplicadoDescricao(vNome) > 0 then
        begin
          Inc(vTotalJaExiste);
          Memo1.Lines.Add('JÁ EXISTE (descrição): ' + vNome);
          Continue;
        end;

        vPrecoVenda := StrToCurrSeguro(vVenda);

        objProduto := TProduto.Create;
        objProdutoTributo := TProdutoTributo.Create;
        try
          vNovoCodigo := TGlobal.GetInstance.proximoID('TB_PRODUTO');

          with objProduto do
          begin
            PrdID := vNovoCodigo;
            PrdStatus := 'A';
            PrdDescricao := Trim(Copy(vNome, 1, 100));
            PrdGrupo := 1;
            PrdMarca := 1;
            PrdReferencia := vCodFab;

            if Trim(vBarras) = '' then
              PrdCodBarras := ''
            else
              PrdCodBarras := vBarras;

            if Trim(vUnidade) = '' then
              vUnidade := 'UN';

            PrdUNCompra := vUnidade;
            PrdUNVenda := vUnidade;

            if Trim(vNcm) = '' then
              PrdNCM := '0'
            else
              PrdNCM := vNcm;

            if Trim(vCEST) = '' then
              PrdCEST := '0'
            else
              PrdCEST := vCEST;

            PrdPrecoVenda := vPrecoVenda;
            PrdPrecoCusto := StrToCurrSeguro(vCusto);

            PrdControlaEstoque := 'S';
            PrdTipoProduto := 'N';
            PrdPercentualComissao := 0;
            PrdCalculaComissao := 'N';
            PrdAplicaDesconto := 'N';
          end;

          objProdutoTributo.PrdtProduto := vNovoCodigo;
          objProdutoTributo.PrdtTipoProduto := '00';
          objProdutoTributo.PrdtIcmsOrigem := '0';

          if Trim(vCst) = '' then
          begin
            objProdutoTributo.PrdtIcmsCst := '00';
            objProdutoTributo.PrdtIcmsCsosn := '102';
            objProdutoTributo.PrdtTributacaoECF := 'T';
          end
          else
          begin
            objProdutoTributo.PrdtIcmsCst := vCst;

            if vCst = '500' then
              objProdutoTributo.PrdtIcmsCsosn := '500'
            else
              objProdutoTributo.PrdtIcmsCsosn := '102';

            objProdutoTributo.PrdtTributacaoECF := 'T';
          end;

          objProdutoTributo.PrdtIpiCst := '53';
          objProdutoTributo.PrdtIpiAliq := 0;
          objProdutoTributo.PrdtIcmsRedBC := 0;
          objProdutoTributo.PrdtIcmsStRedBC := 0;

          if Trim(vCEST) = '' then
            objProdutoTributo.PrdtCest := '0'
          else
            objProdutoTributo.PrdtCest := vCEST;

          objProdutoTributo.PrdtPisCstEnt := '01';
          objProdutoTributo.PrdtPisAliqEnt := 1.65;
          objProdutoTributo.PrdtPisCstSai := '01';
          objProdutoTributo.PrdtPisAliqSai := 1.65;

          objProdutoTributo.PrdtConfinsCstEnt := '01';
          objProdutoTributo.PrdtConfinsAliqEnt := 7.60;
          objProdutoTributo.PrdtConfinsCstSai := '01';
          objProdutoTributo.PrdtConfinsAliqSai := 7.60;

          objProdutoTributo.PrdtPisNat := '';
          objProdutoTributo.PrdtConfinsNat := '';

          if not UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo) then
          begin
            ShowMessage('Erro ao incluir produto: ' + IntToStr(vNovoCodigo) + ' - ' + vNome);
            Exit;
          end;

          Inc(vTotalImportados);

          Memo1.Lines.Add(
            'IMPORTADO: ' +
            IntToStr(vNovoCodigo) + ' - ' +
            vCodFab + ' - ' +
            vNome + ' - Preço: ' +
            CurrToStr(vPrecoVenda)
          );
        finally
          FreeAndNil(objProduto);
          FreeAndNil(objProdutoTributo);
        end;
      end;
    finally
      Workbook.Close(False);
      Workbook := Unassigned;
      Sheet := Unassigned;
    end;

    Memo1.Lines.Add('');
    Memo1.Lines.Add('=== RESUMO ===');
    Memo1.Lines.Add('Importados: ' + IntToStr(vTotalImportados));
    Memo1.Lines.Add('Já existiam (descrição): ' + IntToStr(vTotalJaExiste));
  end;

begin
  inherited;

  if Trim(edtArqExcelNaoFiscal.Text) = '' then
  begin
    ShowMessage('Informe o arquivo não fiscal.');
    Exit;
  end;

  Excel := CreateOleObject('Excel.Application');
  try
    Excel.Visible := False;
    UClassGlobal.TGlobal.GetInstance.EmpId := 1;

    Memo1.Clear;
    Memo1.Lines.Add('IMPORTANDO PRODUTOS FALTANTES (por descrição)...');

    ImportarSomenteNovosPorDescricao(edtArqExcelNaoFiscal.Text);

    ShowMessage('Importação finalizada! Veja o Memo pra detalhes.');
  finally
    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
    end;
  end;
end;

procedure TfrmImportacaoWgestor.btnImportarProdutosPadraoClick(Sender: TObject);
const
  xlCellTypeLastCell = $0000000B;
var
  Excel: OLEVariant;
  ListaCodFab: TStringList;
  ListaNome: TStringList;

  vTotalFiscal: Integer;
  vTotalNaoFiscal: Integer;
  vTotalPulados: Integer;
  vTotalPrecosAtualizados: Integer;

  function NormalizarTexto(const ATexto: string): string;
  begin
    Result := UpperCase(Trim(ATexto));

    Result := StringReplace(Result, ' ', '', [rfReplaceAll]);
    Result := StringReplace(Result, '.', '', [rfReplaceAll]);
    Result := StringReplace(Result, '-', '', [rfReplaceAll]);
    Result := StringReplace(Result, '/', '', [rfReplaceAll]);
    Result := StringReplace(Result, '\', '', [rfReplaceAll]);
    Result := StringReplace(Result, '_', '', [rfReplaceAll]);
  end;

  function NormalizarCodFab(const ATexto: string): string;
  begin
    Result := NormalizarTexto(ATexto);
  end;

  function StrToCurrSeguro(const AValor: string): Currency;
  var
    S: string;
    FS: TFormatSettings;
  begin
    Result := 0;

    S := Trim(AValor);

    if S = '' then
      Exit;

    S := StringReplace(S, 'R$', '', [rfReplaceAll, rfIgnoreCase]);
    S := Trim(S);

    FS := TFormatSettings.Create;
    FS.DecimalSeparator := ',';
    FS.ThousandSeparator := '.';

    try
      Result := StrToCurr(S, FS);
      Exit;
    except
    end;

    S := StringReplace(S, '.', '', [rfReplaceAll]);
    S := StringReplace(S, ',', '.', [rfReplaceAll]);

    FS.DecimalSeparator := '.';
    FS.ThousandSeparator := ',';

    try
      Result := StrToCurr(S, FS);
    except
      Result := 0;
    end;
  end;

  function ColunaPorNome(const RangeMatrix: Variant; const NomeCampo: string; NrColunas: Integer): Integer;
  var
    C: Integer;
    NomeColuna: string;
  begin
    Result := 0;

    for C := 1 to NrColunas do
    begin
      NomeColuna := Trim(VarToStr(RangeMatrix[1, C]));

      if SameText(NomeColuna, NomeCampo) then
      begin
        Result := C;
        Exit;
      end;
    end;
  end;

  function ValorColuna(const RangeMatrix: Variant; Linha, Coluna: Integer): string;
  begin
    Result := '';

    if Coluna > 0 then
      Result := Trim(VarToStr(RangeMatrix[Linha, Coluna]));
  end;

  procedure AdicionarProdutoNaMemoria(const ACodFab, ANome: string; AProduto: Integer);
  var
    ChaveCodFab: string;
    ChaveNome: string;
  begin
    ChaveCodFab := NormalizarCodFab(ACodFab);
    ChaveNome   := NormalizarTexto(ANome);

    if ChaveCodFab <> '' then
    begin
      if ListaCodFab.IndexOfName(ChaveCodFab) < 0 then
        ListaCodFab.Add(ChaveCodFab + '=' + IntToStr(AProduto));
    end;

    if ChaveNome <> '' then
    begin
      if ListaNome.IndexOfName(ChaveNome) < 0 then
        ListaNome.Add(ChaveNome + '=' + IntToStr(AProduto));
    end;
  end;

  function ProdutoDuplicadoCodigo(const ACodFab, ANome: string): Integer;
  var
    ChaveCodFab: string;
    ChaveNome: string;
    Idx: Integer;
  begin
    Result := 0;

    ChaveCodFab := NormalizarCodFab(ACodFab);
    ChaveNome   := NormalizarTexto(ANome);

    if ChaveCodFab <> '' then
    begin
      Idx := ListaCodFab.IndexOfName(ChaveCodFab);

      if Idx >= 0 then
      begin
        Result := StrToIntDef(ListaCodFab.ValueFromIndex[Idx], 0);
        Exit;
      end;
    end;

    if ChaveNome <> '' then
    begin
      Idx := ListaNome.IndexOfName(ChaveNome);

      if Idx >= 0 then
      begin
        Result := StrToIntDef(ListaNome.ValueFromIndex[Idx], 0);
        Exit;
      end;
    end;
  end;

  procedure AtualizarPrecoVendaProduto(AProduto: Integer; APrecoVenda: Currency);
  var
    Qry: TFDQuery;
  begin
    if AProduto <= 0 then
      Exit;

    if APrecoVenda <= 0 then
      Exit;

    Qry := TFDQuery.Create(nil);
    try
      Qry.Connection := DMBase.fdconBase;
      Qry.Transaction := DMBase.fdtrnsBase;

      Qry.SQL.Text :=
        'update TB_PRODUTO set ' +
        '  PRD_PRECO_VENDA = :PRD_PRECO_VENDA ' +
        'where PRD_EMPRESA = :PRD_EMPRESA ' +
        '  and PRD_ID = :PRD_ID';

      Qry.ParamByName('PRD_PRECO_VENDA').AsCurrency := APrecoVenda;
      Qry.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Qry.ParamByName('PRD_ID').AsInteger := AProduto;

      Qry.ExecSQL;

      if DMBase.fdtrnsBase.Active then
        DMBase.fdtrnsBase.CommitRetaining;
    finally
      FreeAndNil(Qry);
    end;
  end;

procedure ImportarArquivoProduto(const AArquivo: string; AFiscal: Boolean);
  var
    Workbook: OLEVariant;
    Sheet: OLEVariant;
    RangeMatrix: Variant;

    NrLinhas: Integer;
    NrColunas: Integer;
    K: Integer;

    ColPCODIGO: Integer;
    ColPCODBARRA: Integer;
    ColPCODFAB: Integer;
    ColPDESC: Integer;
    ColPUND: Integer;
    ColPCOMPRA: Integer;
    ColPRCVENDAV: Integer;
    ColPNCM: Integer;
    ColPCEST: Integer;
    ColPCST: Integer;

    vCodPro: string;
    vBarras: string;
    vCodFab: string;
    vNome: string;
    vUnidade: string;
    vCusto: string;
    vVenda: string;
    vNcm: string;
    vCEST: string;
    vCst: string;

    vNovoCodigo: Integer;
    vProdutoDuplicado: Integer;
    vPrecoVenda: Currency;

    objProduto: TProduto;
    objProdutoTributo: TProdutoTributo;
  begin
    if not FileExists(AArquivo) then
      raise Exception.Create('Arquivo não encontrado: ' + AArquivo);

    Workbook := Excel.Workbooks.Open(AArquivo);
    try
      Sheet := Workbook.WorkSheets[1];
      Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

      NrLinhas := Excel.ActiveCell.Row;
      NrColunas := Excel.ActiveCell.Column;

      RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

      ColPCODIGO   := ColunaPorNome(RangeMatrix, 'PCODIGO', NrColunas);
      ColPCODBARRA := ColunaPorNome(RangeMatrix, 'PCODBARRA', NrColunas);
      ColPCODFAB   := ColunaPorNome(RangeMatrix, 'PCODFAB', NrColunas);
      ColPDESC     := ColunaPorNome(RangeMatrix, 'PDESC', NrColunas);
      ColPUND      := ColunaPorNome(RangeMatrix, 'PUND', NrColunas);
      ColPCOMPRA   := ColunaPorNome(RangeMatrix, 'PCOMPRA', NrColunas);

      // PREÇO DE VENDA CORRETO
      ColPRCVENDAV := ColunaPorNome(RangeMatrix, 'PRCVENDAV', NrColunas);

      // fallback para planilhas antigas
      if ColPRCVENDAV = 0 then
        ColPRCVENDAV := ColunaPorNome(RangeMatrix, 'PVENDAAV', NrColunas);

      ColPNCM      := ColunaPorNome(RangeMatrix, 'PNCM', NrColunas);
      ColPCEST     := ColunaPorNome(RangeMatrix, 'PCEST', NrColunas);
      ColPCST      := ColunaPorNome(RangeMatrix, 'PCST', NrColunas);

      if ColPDESC = 0 then
        raise Exception.Create('Coluna PDESC não encontrada no arquivo: ' + AArquivo);

      if AFiscal and (ColPCODIGO = 0) then
        raise Exception.Create('Coluna PCODIGO não encontrada no arquivo fiscal: ' + AArquivo);

      if (not AFiscal) and (ColPRCVENDAV = 0) then
        raise Exception.Create('Coluna PRCVENDAV não encontrada no arquivo não fiscal: ' + AArquivo);

      for K := 2 to NrLinhas do
      begin
        vCodPro  := ValorColuna(RangeMatrix, K, ColPCODIGO);
        vBarras  := ValorColuna(RangeMatrix, K, ColPCODBARRA);
        vCodFab  := ValorColuna(RangeMatrix, K, ColPCODFAB);
        vNome    := ValorColuna(RangeMatrix, K, ColPDESC);
        vUnidade := ValorColuna(RangeMatrix, K, ColPUND);
        vCusto   := ValorColuna(RangeMatrix, K, ColPCOMPRA);
        vVenda   := ValorColuna(RangeMatrix, K, ColPRCVENDAV);
        vNcm     := ValorColuna(RangeMatrix, K, ColPNCM);
        vCEST    := ValorColuna(RangeMatrix, K, ColPCEST);
        vCst     := ValorColuna(RangeMatrix, K, ColPCST);

        if Trim(vNome) = '' then
          Continue;

        vPrecoVenda := StrToCurrSeguro(vVenda);

        if not AFiscal then
        begin
          // CORRETO: verifica duplicado pelo código de fabricação e depois pelo nome
          vProdutoDuplicado := ProdutoDuplicadoCodigo(vCodFab, vNome);

          if vProdutoDuplicado > 0 then
          begin
            if vPrecoVenda > 0 then
            begin
              AtualizarPrecoVendaProduto(vProdutoDuplicado, vPrecoVenda);
              Inc(vTotalPrecosAtualizados);

              Memo1.Lines.Add(
                'DUPLICADO - PREÇO ATUALIZADO: Produto ' +
                IntToStr(vProdutoDuplicado) + ' - ' +
                vCodFab + ' - ' +
                vNome + ' - Preço: ' +
                CurrToStr(vPrecoVenda)
              );
            end
            else
            begin
              Memo1.Lines.Add(
                'DUPLICADO - PREÇO ZERADO NO EXCEL: Produto ' +
                IntToStr(vProdutoDuplicado) + ' - ' +
                vCodFab + ' - ' +
                vNome
              );
            end;

            Inc(vTotalPulados);
            Continue;
          end;
        end;

        objProduto := TProduto.Create;
        objProdutoTributo := TProdutoTributo.Create;
        try
          if AFiscal then
          begin
            vNovoCodigo := StrToIntDef(vCodPro, 0);

            if vNovoCodigo <= 0 then
            begin
              Memo1.Lines.Add('PULADO FISCAL SEM CÓDIGO: ' + vNome);
              Continue;
            end;
          end
          else
          begin
            vNovoCodigo := TGlobal.GetInstance.proximoID('TB_PRODUTO');
          end;

          with objProduto do
          begin
            PrdID := vNovoCodigo;
            PrdStatus := 'A';
            PrdDescricao := Trim(Copy(vNome, 1, 100));

            PrdGrupo := 1;
            PrdMarca := 1;

            PrdReferencia := vCodFab;

            if Trim(vBarras) = '' then
              PrdCodBarras := ''
            else
              PrdCodBarras := vBarras;

            if Trim(vUnidade) = '' then
              vUnidade := 'UN';

            PrdUNCompra := vUnidade;
            PrdUNVenda := vUnidade;

            if Trim(vNcm) = '' then
              PrdNCM := '0'
            else
              PrdNCM := vNcm;

            if Trim(vCEST) = '' then
              PrdCEST := '0'
            else
              PrdCEST := vCEST;

            PrdPrecoVenda := vPrecoVenda;
            PrdPrecoCusto := StrToCurrSeguro(vCusto);

            PrdControlaEstoque := 'S';
            PrdTipoProduto := 'N';
            PrdPercentualComissao := 0;
            PrdCalculaComissao := 'N';
            PrdAplicaDesconto := 'N';
          end;

          objProdutoTributo.PrdtProduto := vNovoCodigo;
          objProdutoTributo.PrdtTipoProduto := '00';
          objProdutoTributo.PrdtIcmsOrigem := '0';

          if Trim(vCst) = '' then
          begin
            objProdutoTributo.PrdtIcmsCst := '00';
            objProdutoTributo.PrdtIcmsCsosn := '102';
            objProdutoTributo.PrdtTributacaoECF := 'T';
          end
          else
          begin
            objProdutoTributo.PrdtIcmsCst := vCst;

            if vCst = '500' then
              objProdutoTributo.PrdtIcmsCsosn := '500'
            else
              objProdutoTributo.PrdtIcmsCsosn := '102';

            objProdutoTributo.PrdtTributacaoECF := 'T';
          end;

          objProdutoTributo.PrdtIpiCst := '53';
          objProdutoTributo.PrdtIpiAliq := 0;
          objProdutoTributo.PrdtIcmsRedBC := 0;
          objProdutoTributo.PrdtIcmsStRedBC := 0;

          if Trim(vCEST) = '' then
            objProdutoTributo.PrdtCest := '0'
          else
            objProdutoTributo.PrdtCest := vCEST;

          objProdutoTributo.PrdtPisCstEnt := '01';
          objProdutoTributo.PrdtPisAliqEnt := 1.65;
          objProdutoTributo.PrdtPisCstSai := '01';
          objProdutoTributo.PrdtPisAliqSai := 1.65;

          objProdutoTributo.PrdtConfinsCstEnt := '01';
          objProdutoTributo.PrdtConfinsAliqEnt := 7.60;
          objProdutoTributo.PrdtConfinsCstSai := '01';
          objProdutoTributo.PrdtConfinsAliqSai := 7.60;

          objProdutoTributo.PrdtPisNat := '';
          objProdutoTributo.PrdtConfinsNat := '';

          if not UClassImportacaoProduto.IncluirProduto(objProduto, objProdutoTributo) then
          begin
            ShowMessage('Erro ao incluir produto: ' + IntToStr(vNovoCodigo) + ' - ' + vNome);
            Exit;
          end;

          // Guarda na memória para o segundo arquivo não duplicar
          AdicionarProdutoNaMemoria(vCodFab, vNome, vNovoCodigo);

          if AFiscal then
            Inc(vTotalFiscal)
          else
            Inc(vTotalNaoFiscal);

          Memo1.Lines.Add(
            'IMPORTADO: ' +
            IntToStr(vNovoCodigo) + ' - ' +
            vCodFab + ' - ' +
            vNome + ' - Preço: ' +
            CurrToStr(vPrecoVenda)
          );

        finally
          FreeAndNil(objProduto);
          FreeAndNil(objProdutoTributo);
        end;
      end;

    finally
      Workbook.Close(False);
      Workbook := Unassigned;
      Sheet := Unassigned;
    end;
  end;

begin
  inherited;

  if Trim(edtArqExcelFiscal.Text) = '' then
  begin
    ShowMessage('Informe o arquivo fiscal.');
    Exit;
  end;

  if Trim(edtArqExcelNaoFiscal.Text) = '' then
  begin
    ShowMessage('Informe o arquivo não fiscal.');
    Exit;
  end;

  ListaCodFab := TStringList.Create;
  ListaNome := TStringList.Create;

  Excel := CreateOleObject('Excel.Application');

  try
    ListaCodFab.Sorted := True;
    ListaCodFab.Duplicates := dupIgnore;

    ListaNome.Sorted := True;
    ListaNome.Duplicates := dupIgnore;

    Excel.Visible := False;

    UClassGlobal.TGlobal.GetInstance.EmpId := 1;

    vTotalFiscal := 0;
    vTotalNaoFiscal := 0;
    vTotalPulados := 0;
    vTotalPrecosAtualizados := 0;

    Memo1.Clear;

    Memo1.Lines.Add('IMPORTANDO ARQUIVO FISCAL...');
    ImportarArquivoProduto(edtArqExcelFiscal.Text, True);

    Memo1.Lines.Add('');
    Memo1.Lines.Add('IMPORTANDO ARQUIVO NÃO FISCAL...');
    ImportarArquivoProduto(edtArqExcelNaoFiscal.Text, False);

    ShowMessage(
      'Importação finalizada!' + sLineBreak +
      'Fiscal importados: ' + IntToStr(vTotalFiscal) + sLineBreak +
      'Não fiscal importados: ' + IntToStr(vTotalNaoFiscal) + sLineBreak +
      'Duplicados pulados: ' + IntToStr(vTotalPulados) + sLineBreak +
      'Preços atualizados: ' + IntToStr(vTotalPrecosAtualizados)
    );

  finally
    FreeAndNil(ListaCodFab);
    FreeAndNil(ListaNome);

    if not VarIsEmpty(Excel) then
    begin
      Excel.Quit;
      Excel := Unassigned;
    end;
  end;
end;

procedure TfrmImportacaoWgestor.btnFecharClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.FinalizarTransacoes;
  Self.Close;
end;

procedure TfrmImportacaoWgestor.btnLimparParmasoftClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.LimparTabelasImportacao;
  MessageDlg('Processamento executado com sucesso!',  mtInformation, [mbOK], 0);
end;

procedure TfrmImportacaoWgestor.btnProcessaClick(Sender: TObject);
begin
  inherited;
  if MessageDlg('CERTIFIQUE-SE DE QUE TODAS AS ESTAÇÕES ESTÃO FECHADAS!', mtWarning, mbOKCancel, 0) = mrOk then
  begin
    UClassImportacaoWGestor.AtualizaNutricional();
  end;
end;

procedure TfrmImportacaoWgestor.btnProcessamentoClick(Sender: TObject);
begin
  inherited;
  if MessageDlg('CERTIFIQUE-SE DE QUE TODAS AS ESTAÇÕES ESTÃO FECHADAS!', mtWarning, mbOKCancel, 0) = mrOk then
  begin
    //Atualização de estoque por linha de movimentação:
    if cbbProcessamento.ItemIndex = 0 then
      UClassImportacaoWGestor.CorrigeMovimentacao('R', dtpDataProcessamento.Date) //Real
    else
    if cbbProcessamento.ItemIndex = 1 then
      UClassImportacaoWGestor.CorrigeMovimentacao('F', dtpDataProcessamento.Date) //Fiscal
    else
    //Atualização de data de ultimo movimento Armol (relatório Adriano).
    if cbbProcessamento.ItemIndex = 2 then
      UClassImportacaoWGestor.AtualizaDataUltimaEntrada
    else
    if cbbProcessamento.ItemIndex = 3 then
      UClassImportacaoWGestor.AtualizaQuantidadeCaixaMaster
    else
    if cbbProcessamento.ItemIndex = 4 then
      UClassImportacaoWGestor.AtualizaProdutoLigacao
    else
    if cbbProcessamento.ItemIndex = 5 then
      UClassImportacaoWGestor.AtualizaFinanceiroComercial('E:\Tek-System\Dados\COMERCIAL.FDB')
    else
    if cbbProcessamento.ItemIndex = 6 then
      UClassImportacaoWGestor.AtualizaPrecoVenda;
  end;
end;

procedure TfrmImportacaoWgestor.btnPuxarPrecoColetorClick(Sender: TObject);
var
  Query                                            : TFDQuery;
  VarTXT, VarTXTErro                               : TextFile;
  Linha, vMensagem, vCodigo, vPreco2, vCaminhoNome : string;
  vContador                                        : Integer;
  vPreco                                           : Currency;
  vProduto                                         : Tproduto;
  vObjProdCodBarras                                : TProdutoCodBarras;
begin

  Query := TFDQuery.Create(nil);
  Query.Connection  := DMBase.fdconBase;;
  Query.Transaction := DMProduto.fdtrnsProduto;

  AssignFile(VarTXT, edtArqExcelFiscal.Text);  // CaminhoArq);
  Reset(VarTXT);

  vCaminhoNome := ('C:\Dados Clientes\Mundial\Mundial (1)' + '\ProdutosNaoEncontrados.txt');      //Coloque o endereço a ser salvo
  AssignFile(VarTXTErro, vCaminhoNome);
  Rewrite(VarTXTErro);

    while (not eof(VarTXT)) do  // vamos ler até ser Fim de Arquivo.
    begin
      readln(VarTXT, Linha);

      vCodigo   := '';
      vPreco    := 0;
      vMensagem := '';

      vCodigo := Trim(Copy(Linha, 1, Pos ('-', Linha) - 1));                          // vamos pegar tudo antes do '-'.
      vPreco2  := Copy(Linha , Pos('-', Linha) + 1, Length(Linha));                   // vamos pegar tudo depois do '-'.

      vPreco :=  StrToCurr(vPreco2);

      vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(vCodigo);
      try
        if (vobjProdCodBarras.PrdcProduto > 0) then
          begin
            Query.Close;
            Query.SQL.Clear;
            Query.SQL.Add(' update TB_PRODUTO set PRD_PRECO_VENDA = :PRD_PRECO_VENDA  ');
            Query.SQL.Add(' where (PRD_EMPRESA = 1) and (PRD_ID = :PRD_ID) ');
            Query.ParamByName('PRD_ID').AsInteger := vobjProdCodBarras.PrdcProduto;
            Query.ParamByName('PRD_PRECO_VENDA').AsCurrency := vPreco;
            Query.ExecSQL;

            vMensagem := 'Produto: ' + vCodigo + ' Quantidade: ' + vPreco2 + ' Registro: ';
            Memo1.Lines.Add(vMensagem);         // vamos mostrar na tela.

            if (DMProduto.fdtrnsProduto.Active) then
            DMProduto.fdtrnsProduto.CommitRetaining;
          end
        else
          begin
            // vamos montar um arquivo de erros com os itens que não existem no cadastro.
            Writeln(VarTXTErro, 'Produto: ' + vCodigo + ' e preço de venda igual a: ' + vPreco2 + ' não encontrado'); // escreve no arquivo e desce uma linha
          end;
      finally
        FreeAndNil(vobjProdCodBarras);
      end;

    end;
    FreeAndNil(Query);

    Closefile(VarTXT);        //fecha o handle de arquivo
    Closefile(VarTXTErro);    //fecha o handle de arquivo

    ShowMessage(IntToStr(vContador) + ' : PRODUTOS PROCESSADOS');

end;

procedure TfrmImportacaoWgestor.btnTestarClick(Sender: TObject);
begin
  inherited;

  try
    DMSimple.fdconBase.Params.Values['Database'] := Trim(edtBancoDados.Text);
    DMSimple.fdconBase.Params.Values['Server'] := Trim(edtServidor.Text) + '/' + Trim(edtPorta.Text);
    DMSimple.fdlnkBase.VendorLib := Trim(edtDll.Text);
    try
      DMSimple.fdconBase.Connected := false;
      DMSimple.fdconBase.Connected := true;
    except
      on E:Exception do
      begin
        MessageDlg('NÃO FOI POSSÍVEL ESTABELECER UMA CONEXÃO COM O BANCO DE DADOS.'
        + #13#10#13#10 + 'POR FAVOR, VERIFIQUE: ' + #13#10#13#10 +
        '     - CONEXÕES DE REDE: CABOS NÃO CONECTADOS, ROTEADORES DESLIGADOS, PLACAS DE REDE, SINAL WI-FI.'
        + #13#13#10 + '     - SERVIDOR: VERIFIQUE SE O MESMO ENCONTRA-SE CONECTADO E OPERANTE.'
        + #13#13#10 +
        '     - FIREWALL: CERTIFIQUE-SE DE QUE O FIREWALL ESTEJA CONFIGURADO CORRETAMENTE.'
        + #13#13#10 +
        '     - ANTI-VIRUS: CERTIFIQUE-SE QUE SEU ANTI-VIRUS NÃO ESTEJA BARRANDO CONEXÕES EXTERNAS.'
        + #13#13#10 +
        '     - SOFTWARES DE TERCEIROS: CERTIFIQUE-SE DE QUE NÃO HÁ NENHUM SOFTWARE DE TERCEIROS INTERFERINDO NAS CONEXÕES DE REDE.'
        + #13#10#13#10 +
        'CASO APÓS A VERIFICAÇÃO DOS REFERIDOS ITENS O PROBLEMA PERSISTA, ENTRE EM CONTATO COM O SUPORTE TÉCNICO.',
         mtError, [mbOK], 0);

        MessageDlg('Erro ao conectar no banco de dados.' + e.message, mtError, [mbOK], 0);
      end;
    end;
  finally
    if (DMSimple.fdconBase.Connected) then
    begin
      MessageDlg('Conectado com Sucesso.', mtInformation, [mbOK], 0);

    end;
    DMSimple.fdconBase.Connected := false;
  end;

end;

procedure TfrmImportacaoWgestor.Button1Click(Sender: TObject);
begin
  inherited;
  try
    if (ckbContasReceberTECMAR.Checked = True) then
    begin
      UClassImportacaoTECMAR.ImportarContasReceberTECMAR;
    end;

    if (ckbClienteTECMAR.Checked = True) then
    begin
      UClassImportacaoTECMAR.ImportarClienteTECMAR();
    end;

    if (ckbFornecedorTECMAR.Checked = True) then
    begin
      UClassImportacaoTECMAR.ImportarFornecedorTECMAR;
    end;

    if (ckbContasPagarTECMAR.Checked = True) then
    begin
      UClassImportacaoTECMAR.ImportarContasPagarTECMAR;
    end;

    if (ckbChequeRecebidoTECMAR.Checked = True) then
    begin
      UClassImportacaoTECMAR.ImportarChequesRecebidosTECMAR;
    end;

    if (chkChequeEmitidoTECMAR.Checked = True) then
    begin
      UClassImportacaoTECMAR.ImportarChequesEmitidosTECMAR;
    end;

    if (chkTransportadorTECMAR.Checked = True) then
    begin
      UClassImportacaoTECMAR.ImportarTransportadorTECMAR;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.Button2Click(Sender: TObject);
begin
  inherited;
  try
    if (ckbCienteDECOR.Checked = True) then
    begin
      UClassImportacaoTekSystemMultiCamadas.ImportarClienteDECOR;
    end;

    if (ckbFornecedorDECOR.Checked = True) then
    begin
      //UClassImportacaoTekSystemMultiCamadas.ImportarForncedorDECOR;;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TfrmImportacaoWgestor.btnAbrirNaoClick(Sender: TObject);
begin
  inherited;
  if not dlgOpen3.Execute then Exit;
  edtArqExcelNaoFiscal.Text := dlgOpen3.FileName;

end;

procedure TfrmImportacaoWgestor.btnDadosClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet   : OLEVariant;
	RangeMatrix    : Variant;
	k, r           : Integer;
  vEstoque, vCod, vBarras : string;
  vBruto, vOuro, vFornec  : string;

  VarTXT, VarTXTErro                               : TextFile;
  Linha, vMensagem, vCodigo, vPreco2, vCaminhoNome : string;


  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  vobjProdCodBarras : TProdutoCodBarras;
  objProduto        : TProduto;
  objTributo        : TProdutoTributo;
  objProdutoTributo : TProdutoTributo;
  objProdutoMov     : TProdutoItem;

begin
  inherited;

  {Inicializando Objeto Produto (Instanciado da Classe Produto)}
  objProduto        := TProduto.Create;
  objTributo        := TProdutoTributo.Create;
  objProdutoTributo := TProdutoTributo.Create;

  vCaminhoNome := ('E:\Dados Clientes\Samantha Esser' + '\ProdutosNaoEncontrados.txt');      //Coloque o endereço a ser salvo
  AssignFile(VarTXTErro, vCaminhoNome);
  Rewrite(VarTXTErro);


  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');
  vAntigo       := 1;

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vBarras       := '';
           vCod          := '';
           vBruto        := '';
           vOuro         := '';
           vFornec       := '';

           for r := 1 to NrColunas do
              begin
                 if k >= 2 then   // Precisa ser 2 para que não pegue os Títulos das colunas (nomes).
                    begin
                       case (r) of
                          6  : vBarras     := VarToStr(RangeMatrix[K, r]);
                          7  : vFornec     := VarToStr(RangeMatrix[K, r]);
                          11 : vBruto      := VarToStr(RangeMatrix[K, r]);
                          12 : vOuro       := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;
           //Carregar o objeto
           if k >= 2 then
              begin

                  if (Trim(vFornec) = EmptyStr) then
                    begin
                      vFornec := '1';
                    end;

                  vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(vBarras);

                  //// Essa rotina é para incluir Código de Barras quando for necessário. Só para lembrar, tinha o banco do Mercado Mundial só com codigo interno e nao tinha código de barras.
                  //// Ela lê o codigo interno e lança na tabela os codigos de barras que estão no TXT.
                  if (vobjProdCodBarras.PrdcCodBarras <> EmptyStr) then
                     begin
                       UClassImportacaoProduto.IncluirDadosDiversos(UClassGlobal.TGlobal.GetInstance.EmpId,
                                                                    vBarras,
                                                                    vFornec,
                                                                    StrToCurrDef(vBruto, 0),
                                                                    StrToCurrDef(vOuro, 0),
                                                                    DMBase.fdtrnsBase);  // '1', 'S', DMBase.fdtrnsBase);
                     end
                  else
                  begin
                   // vamos montar um arquivo de erros com os itens que não existem no cadastro.
                   Writeln(VarTXTErro, 'Produto: ' + vCod + ' Codigo de barras: ' + vBarras + ' não encontrado'); // escreve no arquivo e desce uma linha
                  end;

              end;

        end;
  finally
     // Destruir Objetos
     FreeAndNil(vobjProdCodBarras);
     ShowMessage(IntToStr(vContador) + ' : PRODUTOS PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;

     Closefile(VarTXTErro);    //fecha o handle de arquivo

  end;
end;

procedure TfrmImportacaoWgestor.btnBuscaCnpjClick(Sender: TObject);
const
	xlCellTypeLastCell = $0000000B;
var
	Excel, Sheet : OLEVariant;
	RangeMatrix  : Variant;
	k, r         : Integer;

  NrLinhas, NrColunas : Integer;
  AXLSFile, ConteudoLinha, Separador: String;

  objCliente : Tcliente;
  objCidade  : TCidade;

begin
  inherited;

  {Inicializando Objeto Cliente (Instanciado da Classe Cliente)}
  objCliente := TCliente.Create;
  objCliente.CliCidade  := TCidade.Create;

  {Cria Excel- OLE Object}
  Excel := CreateOleObject('Excel.Application');

  try
     UClassGlobal.TGlobal.GetInstance.EmpId := 1;

     {Esconde Excel}
     Excel.Visible := False;

     {Abre o Workbook}
     AXLSFile := edtArqExcelFiscal.Text;
     Excel.Workbooks.Open(AXLSFile);

     Sheet := Excel.Workbooks[ExtractFileName(AXLSFile)].WorkSheets[1];
     Sheet.Cells.SpecialCells(xlCellTypeLastCell, EmptyParam).Activate;

     {Pegar o número da última linha}
     NrLinhas := Excel.ActiveCell.Row;

     {Pegar o número da última coluna}
     NrColunas := Excel.ActiveCell.Column;

     {Associa a variant WorkSheet com a variant do Delphi}
     RangeMatrix := Excel.Range['A1', Excel.Cells.Item[NrLinhas, NrColunas]].Value;

     {Cria o loop para listar os registros no TStringGrid}
     k := 1;
     vContador := 0;

     for k := 1 to NrLinhas do
        begin
           ConteudoLinha := '';
           vCodCli       := '';
           vNome         := '';
           vTipo         := '';
           vFantasia     := '';
           vNumero       := '';
           vComplemento  := '';
           vCidade       := '';
           vCep          := '';
           vTel          := '';
           vCelular      := '';
           vCnpj         := '';
           vInsc         := '';
           vIdentidade   := '';
           vProfissao    := '';
           vEstado       := '';
           vEndereco     := '';
           vBairro       := '';

           for r := 1 to NrColunas do
              begin
                 { RangeMatrix[K, r] : Esse objeto te dá acesso ao conteúdo de Linha (k) / Coluna (r). Uma vez de posse dessa informação, sabendo quais são as suas colunas (campos). Você já pode fazer a gravação para o seu banco de dados firebird. - Esse exemplo pega o número de linhas e o número de colunas que a planilha tem preenchido.
                 - Faça uma cópia da sua planilha Excel antes de iniciar a importação, só por precaução. Em alguns testes, o arquivo ficou bloqueado, mesmo depois de finalizado a execução do programa. Para desbloquear nesse caso, basta salvar o arquivo Excel com outro nome. }
                 if k >= 2 then
                    begin
                       case (r) of
                          3  : vNome        := VarToStr(RangeMatrix[K, r]);
                          5 : vCnpj        := VarToStr(RangeMatrix[K, r]);
                          6 : vInsc        := VarToStr(RangeMatrix[K, r]);
                       end;
                    end;
                 //if ConteudoLinha.IsEmpty then
                 //   Separador := ''
                 //else
                 Separador := ' / ';
                 ConteudoLinha := ConteudoLinha + Separador + VarToStr(RangeMatrix[K, r]);
              end;
           Memo1.Lines.Add(ConteudoLinha);
           vContador := vContador + 1;

           //Carregar o objeto
           if k >= 2 then
              begin
                  with objCliente do
                  begin
                     CliRSocialNome             := Trim(Copy(vNome, 0, 100));

                     CliCnpjCpf          := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpj), 0, 14);
                     CliIeRg             := Copy(vInsc, 0, 18);

                     //Incluir o Cliente
                     if (UClassImportacaoCliente.IncluirCNPJCliente(objCliente) = True) then
                     else
                        begin
                           ShowMessage('Erro ao incluir Cliente na base de dados.');
                           Exit;
                       end;

                     // Atualizar Sequencial
                     //UClassImportacaoDados.AtualizaSequencial(DMImportacaoChipII.qryEmpresa.FieldByName('EMP_ID').AsInteger, objCliente.CliId, 'TB_CLIENTE');
                  end;
              end;
           //RangeMatrix := Unassigned;
        end;
  finally
     // Destruir Objetos
     FreeAndNil(objCliente);
     ShowMessage(IntToStr(vContador) + ' : CLIENTES PROCESSADOS');
     {Fecha o Excel}
     if not VarIsEmpty(Excel) then
        begin
           Excel.Quit;
           Excel := Unassigned;
           Sheet := Unassigned;
        end;
  end;
end;

procedure TfrmImportacaoWgestor.cbbEmpresaMosaicoEnter(Sender: TObject);
begin
  inherited;
  UClassImportacaoMosaico.CarregarEmpresas;
end;

procedure TfrmImportacaoWgestor.chk1Click(Sender: TObject);
begin
  inherited;
//  if chk1.checked = true then
//     begin
//        b1.Enabled := True;
//        b2.Enabled := false;
//        chk3.checked := false;
//     end;
end;

procedure TfrmImportacaoWgestor.chk3Click(Sender: TObject);
begin
  inherited;
//  if chk3.checked = true then
//     begin
//        b1.Enabled := False;
//        b2.Enabled := True;
//        chk1.checked := false;
//     end;
end;

procedure TfrmImportacaoWgestor.edtBancoDadosButtonClick(Sender: TObject);
begin
  inherited;
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione o Arquivo do Banco de Dados';
  dlgOpen.DefaultExt := '*.fdb';
  dlgOpen.Filter := 'Arquivos (*.fdb)|*.fdb|';
  if dlgOpen.Execute then
  begin
   edtBancoDados.Text := dlgOpen.FileName;
  end;
end;

procedure TfrmImportacaoWgestor.edtDllButtonClick(Sender: TObject);
begin
  inherited;
  dlgOpen.InitialDir := ExtractFilePath(Application.ExeName);
  dlgOpen.Title := 'Selecione a dll do banco de dados';
  dlgOpen.DefaultExt := '*.dll';
  dlgOpen.Filter := 'Arquivos (*.dll)|*.dll|';
  if dlgOpen.Execute then
    edtDll.Text := dlgOpen.FileName;

end;

procedure TfrmImportacaoWgestor.btnImportacaoDigisatClick(Sender: TObject);
begin
  inherited;
  //if (chkProdutoDigisat.Checked = True) then
  begin
    chkGrupoDigisat.Checked := True;
    chkMarcaDigisat.Checked := True;
  end;
  //LimparTabelasImportacao;
  ImportarDadosDigisat;
end;

procedure TfrmImportacaoWgestor.FormShow(Sender: TObject);
begin
  inherited;

  UClassImportacaoWGestor.CarregarEmpresas;

  btnCancelar.Enabled := False;
  btnCancelar.Visible := False;
  btnConfirmar.Enabled := False;
  btnConfirmar.Visible := False;
  btnFechar.Enabled := True;
  btnFechar.Visible := True;
  //Parmasoft
  grpImportacaoParmasoft.Enabled := False;
  //Digisat
  gpbImportacaoDigisat.Enabled := False;

  tsDadosPrincipais.TabVisible := False;
  tsExportacaoCadastros.TabVisible := False;
  tsImportaçãoDigisat.TabVisible := False;
  tsImportacaoGDOR.TabVisible := False;

  tsImportacaoDATAC.TabVisible := False;
  tsImportacaoMOSAICO.TabVisible := False;
  tsImportacaoTecmar.TabVisible := False;
  tsImportacaoTekSystemMulti.TabVisible := False;
  TabSheet1.TabVisible := False;
  ts2.TabVisible := False;
  CompuFor.TabVisible := False;

end;

procedure TfrmImportacaoWgestor.ImportarDadosPadUbaense;
begin
  try
    if (chkClientePadUbaense.Checked = True) then
    begin
      UClassImportacaoPadUbaense.ImportarClientePadUbaense();
    end;

    if (chkProdutoPadUbaense.Checked = True) then
    begin
      UClassImportacaoPadUbaense.ImportarProdutoPadUbaense();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosCompuFor;
begin
  try
    if (chkProdutoCompuFor.Checked = True) then
    begin
      UClassImportacaoCompuFor.ImportarProdutoCompuFor();
    end;
    if (chkClienteCompuFor.Checked = True) then
    begin
      UClassImportacaoCompuFor.ImportarClienteCompuFor();
    end;
    if (chkFornecedorCompuFor.Checked = True) then
    begin
      UClassImportacaoCompuFor.ImportarFornecedorCompuFor();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TfrmImportacaoWgestor.ImportarDadosParmasoft;
begin
  try
    if (chkClienteParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarClienteMDB;
    end;

    if (chkFornecedorParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarFornecedorMDB;
    end;

    if (chkGrupoParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarGrupoMDB;
    end;

    if (chkMarcaParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarMarcaMDB;
    end;

    if (chkLigacaoParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarLigacaoMDB;
    end;

    if (chkProdutoParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarProdutoMDB;
    end;

    if (chkFinanceiroParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarFinanceiroMDB;
    end;

    if (chkVendedorParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarVendedorMDB;
    end;

    if (chkComposicaoParmasoft.Checked = True) then
    begin
      UClassImportacaoWGestor.ImportarComposicaoMDB;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;


procedure TfrmImportacaoWgestor.ImportarPessoa(pTipo: string);
var
  vUltimoValido : Integer;

  qryCliente : TFDQuery;
  objCliente : TCliente;

  qryFornecedor : TFDQuery;
  objFornecedor : TFornecedor;

  vCnpjCpf : string;
  vIeRg    : string;
  vTipoPes : string;
begin
  // ============================================================
  // CLIENTES
  // ============================================================
  if (pTipo = 'CLIENTE') then
  begin
    vUltimoValido := 0;

    qryCliente := TFDQuery.Create(nil);
    qryCliente.Connection := DMSimple.fdconBase;
    qryCliente.Transaction := DMSimple.fdtrnsBase;

    objCliente := TCliente.Create;
    objCliente.CliCidade := TCidade.Create;

    with qryCliente do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT P.*                                                ');
      SQL.Add(' FROM TBPESSOA P                                           ');
      SQL.Add(' WHERE (P.PES_CLIENTE = ''S'' OR P.PES_TIPO = ''C'')       ');
      SQL.Add(' ORDER BY P.PES_CODIGO                                     ');
      Open;
    end;

    qryCliente.First;

    while not qryCliente.Eof do
    begin
      //Carregar o objeto
      with objCliente do
      begin
        if (qryCliente.FieldByName('PES_CODIGO').AsInteger > vUltimoValido) then
        begin
          vUltimoValido := qryCliente.FieldByName('PES_CODIGO').AsInteger;

          CliId := qryCliente.FieldByName('PES_CODIGO').AsInteger;

          {Tipo de pessoa: PES_JURIDICA = 'S' -> Juridica, 'N' -> Fisica}
          if (qryCliente.FieldByName('PES_JURIDICA').AsString = 'S') then
          begin
            CliTipoPessoa := 'J';
            vCnpjCpf := qryCliente.FieldByName('PES_CNPJ').AsString;
            vIeRg    := qryCliente.FieldByName('PES_INSCESTAD').AsString;
          end
          else
          begin
            CliTipoPessoa := 'F';
            vCnpjCpf := qryCliente.FieldByName('PES_CPF').AsString;
            vIeRg    := qryCliente.FieldByName('PES_RG').AsString;
          end;

          CliCnpjCpf := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpjCpf), 0, 14);
          CliIeRg    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vIeRg), 0, 18);

          CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('PES_NOME').AsString, 0, 100));
          CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('PES_FANTASIA').AsString, 0, 100));
          CliEndereco        := Trim(Copy(qryCliente.FieldByName('PES_ENDERECO').AsString, 0, 100));
          CliNumero          := Trim(Copy(qryCliente.FieldByName('PES_NUMRUA').AsString, 0, 10));
          CliComplemento     := Trim(Copy(qryCliente.FieldByName('PES_COMPLEMENTO').AsString, 0, 80));
          CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('PES_CEP').AsString), 0, 10));
          CliBairro          := Trim(Copy(qryCliente.FieldByName('PES_BAIRRO').AsString, 0, 50));

          {Para obter o codigo correto da cidade}
          if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('PES_CIDADE').AsString)) < 1 then
          begin
            objCliente.CliCidade.CidId := 0;
            CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('PES_CIDADE').AsString, 0, 100) + #13 + ' ' +
                             'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('PES_OBS').AsString + ' ' +
                                                          qryCliente.FieldByName('PES_HISTORICO').AsString, 0, 500));
          end
          else
          begin
            objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('PES_CIDADE').AsString);
            CliObservacao := 'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('PES_OBS').AsString + ' ' +
                                                          qryCliente.FieldByName('PES_HISTORICO').AsString, 0, 500));
          end;

          CliLimiteCredito := qryCliente.FieldByName('PES_LIMITE').AsCurrency;
          CliTelefone      := Trim(qryCliente.FieldByName('PES_TELEFONE1').AsString);
          CliCelular       := Trim(qryCliente.FieldByName('PES_CELULAR').AsString);
          CliEmail         := Trim(Copy(qryCliente.FieldByName('PES_EMAIL').AsString, 0, 100));

          CliContato       := Trim(Copy(qryCliente.FieldByName('PES_CONTATO').AsString, 0, 100));

          if (qryCliente.FieldByName('PES_DATACADASTRO').IsNull) then
            CliDtCadastro := getNow
          else
            CliDtCadastro := qryCliente.FieldByName('PES_DATACADASTRO').AsDateTime;

          {Status: no sistema origem vem 'ATIVO', 'INATIVO' etc em PES_POSICAO}
          if (UpperCase(Trim(qryCliente.FieldByName('PES_POSICAO').AsString)) = 'ATIVO') then
            CliStatus := 'A'
          else
            CliStatus := 'I';

          {Incluir o Cliente}
          if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
          begin
            qryCliente.Next;
          end
          else
          begin
            ShowMessage('Erro ao incluir Cliente na base de dados.');
            Exit;
          end;
        end
        else
          qryCliente.Next;
      end;
    end;
    // Atualizar Sequencial
    UClassImportacaoDados.AtualizaSequencial(TGlobal.GetInstance.EmpId, objCliente.CliId, 'TB_CLIENTE');
    // Destruir Objetos
    FreeAndNil(objCliente);
    FreeAndNil(qryCliente);
  end;

  // ============================================================
  // FORNECEDORES
  // ============================================================
  if (pTipo = 'FORNECEDOR') then
  begin
    vUltimoValido := 0;

    qryFornecedor := TFDQuery.Create(nil);
    qryFornecedor.Connection := DMSimple.fdconBase;
    qryFornecedor.Transaction := DMSimple.fdtrnsBase;

    objFornecedor := TFornecedor.Create;
    objFornecedor.ForCidade := TCidade.Create;

    with qryFornecedor do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT P.*                                                  ');
      SQL.Add(' FROM TBPESSOA P                                             ');
      SQL.Add(' WHERE (P.PES_FORNECEDOR = ''S'' OR P.PES_TIPO = ''F'')      ');
      SQL.Add(' ORDER BY P.PES_CODIGO                                       ');
      Open;
    end;

    qryFornecedor.First;

    while not qryFornecedor.Eof do
    begin
      //Carregar o objeto
      with objFornecedor do
      begin
        if (qryFornecedor.FieldByName('PES_CODIGO').AsInteger > vUltimoValido) then
        begin
          vUltimoValido := qryFornecedor.FieldByName('PES_CODIGO').AsInteger;

          ForId := qryFornecedor.FieldByName('PES_CODIGO').AsInteger;

          {Tipo de pessoa: PES_JURIDICA = 'S' -> Juridica, 'N' -> Fisica}
          if (qryFornecedor.FieldByName('PES_JURIDICA').AsString = 'S') then
          begin
            ForTipoPessoa := 'J';
            vCnpjCpf := qryFornecedor.FieldByName('PES_CNPJ').AsString;
            vIeRg    := qryFornecedor.FieldByName('PES_INSCESTAD').AsString;
          end
          else
          begin
            ForTipoPessoa := 'F';
            vCnpjCpf := qryFornecedor.FieldByName('PES_CPF').AsString;
            vIeRg    := qryFornecedor.FieldByName('PES_RG').AsString;
          end;

          ForCnpjCpf := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vCnpjCpf), 0, 14);
          ForIeRg    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(vIeRg), 0, 18);

          ForRSocialNome     := Trim(Copy(qryFornecedor.FieldByName('PES_NOME').AsString, 0, 100));
          ForFantasiaApelido := Trim(Copy(qryFornecedor.FieldByName('PES_FANTASIA').AsString, 0, 100));
          ForEndereco        := Trim(Copy(qryFornecedor.FieldByName('PES_ENDERECO').AsString, 0, 100));
          ForNumero          := Trim(Copy(qryFornecedor.FieldByName('PES_NUMRUA').AsString, 0, 10));
          ForComplemento     := Trim(Copy(qryFornecedor.FieldByName('PES_COMPLEMENTO').AsString, 0, 80));
          ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('PES_CEP').AsString), 0, 10));
          ForBairro          := Trim(Copy(qryFornecedor.FieldByName('PES_BAIRRO').AsString, 0, 50));

          {Para obter o codigo correto da cidade}
          if (RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('PES_CIDADE').AsString)) < 1 then
          begin
            objFornecedor.ForCidade.CidId := 0;
            ForObservacao := 'CIDADE: ' + Copy(qryFornecedor.FieldByName('PES_CIDADE').AsString, 0, 100) + #13 + ' ' +
                             'OBSERVACOES: ' + Trim(Copy(qryFornecedor.FieldByName('PES_OBS').AsString + ' ' +
                                                          qryFornecedor.FieldByName('PES_HISTORICO').AsString, 0, 500));
          end
          else
          begin
            objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('PES_CIDADE').AsString);
            ForObservacao := 'OBSERVACOES: ' + Trim(Copy(qryFornecedor.FieldByName('PES_OBS').AsString + ' ' +
                                                          qryFornecedor.FieldByName('PES_HISTORICO').AsString, 0, 500));
          end;

          ForTelefone      := Trim(qryFornecedor.FieldByName('PES_TELEFONE1').AsString);
          ForCelular       := Trim(qryFornecedor.FieldByName('PES_CELULAR').AsString);
          ForEmail         := Trim(Copy(qryFornecedor.FieldByName('PES_EMAIL').AsString, 0, 100));

          ForContato       := Trim(Copy(qryFornecedor.FieldByName('PES_CONTATO').AsString, 0, 100));

          if (qryFornecedor.FieldByName('PES_DATACADASTRO').IsNull) then
            ForDtCadastro := getNow
          else
            ForDtCadastro := qryFornecedor.FieldByName('PES_DATACADASTRO').AsDateTime;

          {Status: no sistema origem vem 'ATIVO', 'INATIVO' etc em PES_POSICAO}
          if (UpperCase(Trim(qryFornecedor.FieldByName('PES_POSICAO').AsString)) = 'ATIVO') then
            ForStatus := 'A'
          else
            ForStatus := 'I';

          {Incluir o Fornecedor}
          if (UClassImportacaoFornecedor.IncluirFornecedor(objFornecedor) = True) then
          begin
            qryFornecedor.Next;
          end
          else
          begin
            ShowMessage('Erro ao incluir Fornecedor na base de dados.');
            Exit;
          end;
        end
        else
          qryFornecedor.Next;
      end;
    end;
    // Atualizar Sequencial
    UClassImportacaoDados.AtualizaSequencial(TGlobal.GetInstance.EmpId, objFornecedor.ForId, 'TB_FORNECEDOR');
    // Destruir Objetos
    FreeAndNil(objFornecedor);
    FreeAndNil(qryFornecedor);
  end;
end;

function TfrmImportacaoWgestor.ProdutoDuplicadoDescricao(const ANome: string): Integer;
var
  qry: TFDQuery;
begin
  Result := 0;
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := DMBase.fdconBase; // <<< AJUSTE pra sua conexão
    qry.SQL.Text :=
      'SELECT FIRST 1 PRD_ID FROM TB_PRODUTO ' +
      'WHERE UPPER(TRIM(PRD_DESCRICAO)) = UPPER(TRIM(:NOME))';
    qry.ParamByName('NOME').AsString := Trim(ANome);
    qry.Open;
    if not qry.IsEmpty then
      Result := qry.FieldByName('PRD_ID').AsInteger;
  finally
    qry.Free;
  end;
end;

procedure TfrmImportacaoWgestor.SimpleSoft(pTipo: string);
var
  vUltimoValido : Integer;
  qryCliente : TFDQuery;
  objCliente : TCliente;

  qryFornecedor : TFDQuery;
  objFornecedor : TFornecedor;

  objCidade : TCidade;

  qryRec : TFDQuery;
  objRec : TRecebimento;

  qryPag : TFDQuery;
  objPag : TPagamento;


  objProduto: TProduto;
  objTributo: TProdutoTributo;
  objBarras: TProdutoCodBarras;
  qryProdutos : TFDQuery;
  qryGrupo : TFDQuery;
  qryGrupoList : TFDQuery;
  qryBarras : TFDQuery;
  vProduto: TProduto;

begin
  if (pTipo = 'CLIENTE') then
  begin
    vUltimoValido := 0;

    qryCliente := TFDQuery.Create(nil);
    qryCliente.Connection := DMSimple.fdconBase;
    qryCliente.Transaction := DMSimple.fdtrnsBase;

    objCliente := TCliente.Create;
    objCliente.CliCidade := TCidade.Create;

    with qryCliente do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT PARCEIROS.*,                                                                                  ');
      SQL.Add('        CIDADES.*,                                                                                    ');
      SQL.Add('        PARCEIROS_CTO.*                                                                               ');
      SQL.Add(' FROM PARCEIROS                                                                                       ');
      SQL.Add('   LEFT OUTER JOIN CIDADES ON (PARCEIROS.CIDADES_CONTROLE = CIDADES.CIDADES_CONTROLE)                 ');
      SQL.Add('   LEFT OUTER JOIN PARCEIROS_CTO ON (PARCEIROS.PARCEIROS_CONTROLE = PARCEIROS_CTO.PARCEIROS_CONTROLE) ');
      SQL.Add(' ORDER BY PARCEIROS.PARCEIROS_CONTROLE                                                                ');
      Open;
    end;

    qryCliente.First;

    while not qryCliente.Eof do
    begin
      //Carregar o objeto
      with objCliente do
      begin
        if (qryCliente.FieldByName('PARCEIROS_CONTROLE').AsInteger > vUltimoValido) then
        begin
          vUltimoValido := qryCliente.FieldByName('PARCEIROS_CONTROLE').AsInteger;

          CliId := qryCliente.FieldByName('PARCEIROS_CONTROLE').AsInteger;

          if (qryCliente.FieldByName('PARCEIROS_TIPOPESSOA').AsString = 'F') then
            CliTipoPessoa := 'F';

          if (qryCliente.FieldByName('PARCEIROS_TIPOPESSOA').AsString = 'J') then
            CliTipoPessoa := 'J';

          CliCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('PARCEIROS_CNPJ_CPF').AsString), 0, 14);
          CliIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('PARCEIROS_IESTADUAL').AsString), 0, 18);


          CliRSocialNome     := Trim(Copy(qryCliente.FieldByName('PARCEIROS_NOME').AsString, 0, 100));
          CliFantasiaApelido := Trim(Copy(qryCliente.FieldByName('PARCEIROS_FANTASIA').AsString, 0, 100));
          CliEndereco        := Trim(Copy(qryCliente.FieldByName('PARCEIROS_END_ENDERECO').AsString, 0, 100));
          CliNumero          := Trim(Copy(qryCliente.FieldByName('PARCEIROS_END_NUMERO').AsString, 0, 10));
          CliComplemento     := Trim(Copy(qryCliente.FieldByName('PARCEIROS_END_COMPLEMENTO').AsString + ' ' + qryCliente.FieldByName('PARCEIROS_END_REFERENCIA').AsString , 0, 80));
          CliCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryCliente.FieldByName('PARCEIROS_END_CEP').AsString), 0, 10));
          CliBairro          := Trim(Copy(qryCliente.FieldByName('BAIRROS_NOME').AsString, 0, 50));

          {Para obter o código correto da cidade}
          if (RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('CIDADES_NOME').AsString)) < 1 then
          begin
            objCliente.CliCidade.CidId := 0;
            CliObservacao := 'CIDADE: ' + Copy(qryCliente.FieldByName('CIDADES_NOME').AsString, 0, 100) + #13 + ' ' +
                             'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('PARCEIROS_OBSERVACAO_GERAL').AsString, 0, 500));
          end
          else
          begin
            objCliente.CliCidade.CidId := RetornaMeuCodigoCidadePorNome(qryCliente.FieldByName('CIDADES_NOME').AsString);
            CliObservacao := 'OBSERVACOES: ' + Trim(Copy(qryCliente.FieldByName('PARCEIROS_OBSERVACAO_GERAL').AsString, 0, 500));
          end;

          CliLimiteCredito := 0;
          CliTelefone      := Trim(qryCliente.FieldByName('PARCEIROS_CTO_TELEFONE').AsString);
          CliCelular       := Trim(qryCliente.FieldByName('PARCEIROS_CTO_CELULAR').AsString);
          CliEmail         := Trim(Copy(qryCliente.FieldByName('PARCEIROS_CTO_EMAIL').AsString, 0, 100));

          CliContato       := Trim(Copy(qryCliente.FieldByName('PARCEIROS_CTO_NOME').AsString, 0, 100));

          CliDtCadastro := getNow;

          CliStatus := Trim(qryCliente.FieldByName('PARCEIROS_SITUACAO').AsString);


          {Incluir o Cliente}
          if (UClassImportacaoCliente.IncluirCliente(objCliente) = True) then
          begin
            qryCliente.Next;
          end
          else
          begin
            ShowMessage('Erro ao incluir Cliente na base de dados.');
            Exit;
          end;
        end
        else
          qryCliente.Next;
      end;
    end;
    // Atualizar Sequencial
    UClassImportacaoDados.AtualizaSequencial(TGlobal.GetInstance.EmpId, objCliente.CliId, 'TB_CLIENTE');
    // Destruir Objetos
    FreeAndNil(objCliente);
  end;

  if (pTipo = 'FORNECEDOR') then
  begin
    vUltimoValido := 0;

    qryFornecedor := TFDQuery.Create(nil);
    qryFornecedor.Connection := DMSimple.fdconBase;
    qryFornecedor.Transaction := DMSimple.fdtrnsBase;

    objFornecedor := TFornecedor.Create;
    objFornecedor.ForCidade := TCidade.Create;

    with qryFornecedor do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT PARCEIROS.*,                                                                                  ');
      SQL.Add('        CIDADES.*,                                                                                    ');
      SQL.Add('        PARCEIROS_CTO.*                                                                               ');
      SQL.Add(' FROM PARCEIROS                                                                                       ');
      SQL.Add('   LEFT OUTER JOIN CIDADES ON (PARCEIROS.CIDADES_CONTROLE = CIDADES.CIDADES_CONTROLE)                 ');
      SQL.Add('   LEFT OUTER JOIN PARCEIROS_CTO ON (PARCEIROS.PARCEIROS_CONTROLE = PARCEIROS_CTO.PARCEIROS_CONTROLE) ');
      SQL.Add(' ORDER BY PARCEIROS.PARCEIROS_CONTROLE                                                                ');
      Open;
    end;

    qryFornecedor.First;

    while not qryFornecedor.Eof do
    begin
      //Carregar o objeto
      with objFornecedor do
      begin
        if (qryFornecedor.FieldByName('PARCEIROS_CONTROLE').AsInteger > vUltimoValido) then
        begin
          vUltimoValido := qryFornecedor.FieldByName('PARCEIROS_CONTROLE').AsInteger;

          forId := qryFornecedor.FieldByName('PARCEIROS_CONTROLE').AsInteger;

          if (qryFornecedor.FieldByName('PARCEIROS_TIPOPESSOA').AsString = 'F') then
            ForTipoPessoa := 'F';

          if (qryFornecedor.FieldByName('PARCEIROS_TIPOPESSOA').AsString = 'J') then
            ForTipoPessoa := 'J';

          ForCnpjCpf    := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('PARCEIROS_CNPJ_CPF').AsString), 0, 14);
          ForIeRg       := Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('PARCEIROS_IESTADUAL').AsString), 0, 18);


          ForRSocialNome     := Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_NOME').AsString, 0, 100));
          ForFantasiaApelido := Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_FANTASIA').AsString, 0, 100));
          ForEndereco        := Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_END_ENDERECO').AsString, 0, 100));
          ForNumero          := Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_END_NUMERO').AsString, 0, 10));
          ForComplemento     := Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_END_COMPLEMENTO').AsString + ' ' + qryFornecedor.FieldByName('PARCEIROS_END_REFERENCIA').AsString , 0, 80));
          ForCep             := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryFornecedor.FieldByName('PARCEIROS_END_CEP').AsString), 0, 10));
          ForBairro          := Trim(Copy(qryFornecedor.FieldByName('BAIRROS_NOME').AsString, 0, 50));

          {Para obter o código correto da cidade}
          if (RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('CIDADES_NOME').AsString)) < 1 then
          begin
            objFornecedor.ForCidade.CidId := 0;
            ForObservacao := 'CIDADE: ' + Copy(qryFornecedor.FieldByName('CIDADES_NOME').AsString, 0, 100) + #13 + ' ' +
                             'OBSERVACOES: ' + Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_OBSERVACAO_GERAL').AsString, 0, 500));
          end
          else
          begin
            objFornecedor.ForCidade.CidId := RetornaMeuCodigoCidadePorNome(qryFornecedor.FieldByName('CIDADES_NOME').AsString);
            ForObservacao := 'OBSERVACOES: ' + Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_OBSERVACAO_GERAL').AsString, 0, 500));
          end;

          ForTelefone      := Trim(qryFornecedor.FieldByName('PARCEIROS_CTO_TELEFONE').AsString);
          ForCelular       := Trim(qryFornecedor.FieldByName('PARCEIROS_CTO_CELULAR').AsString);
          ForEmail         := Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_CTO_EMAIL').AsString, 0, 100));

          ForContato       := Trim(Copy(qryFornecedor.FieldByName('PARCEIROS_CTO_NOME').AsString, 0, 100));

          ForDtCadastro := getNow;

          ForStatus := Trim(qryFornecedor.FieldByName('PARCEIROS_SITUACAO').AsString);


          {Incluir o Cliente}
          if (UClassImportacaoFornecedor.IncluirFornecedor(objFornecedor) = True) then
          begin
            qryFornecedor.Next;
          end
          else
          begin
            ShowMessage('Erro ao incluir Cliente na base de dados.');
            Exit;
          end;
        end
        else
          qryFornecedor.Next;
      end;
    end;
    // Atualizar Sequencial
    UClassImportacaoDados.AtualizaSequencial(TGlobal.GetInstance.EmpId, objFornecedor.ForId, 'TB_FORNECEDOR');
    // Destruir Objetos
    FreeAndNil(objCliente);
  end;

  if (pTipo = 'RECEBIMENTO') then
  begin
    qryRec := TFDQuery.Create(nil);
    qryRec.Connection := DMSimple.fdconBase;
    qryRec.Transaction := DMSimple.fdtrnsBase;

    objRec := TRecebimento.Create;

    with qryRec do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT L.*                          ');
      SQL.Add(' FROM LANCFIN L                      ');
      SQL.Add(' WHERE                               ');
      SQL.Add('  (L.LANCFIN_CARACTERISTICA = 2)     ');
      SQL.Add(' ORDER BY L.LANCFIN_CONTROLE         ');
      Open;
    end;

    qryRec.First;

    while not qryRec.Eof do
    begin
      if (qryRec.FieldByName('LANCFIN_TOTAL_LIQ_VLR').AsCurrency > 0) then
      begin
        //Carregar o objeto
        with objRec do
        begin
            RecId            := qryRec.FieldByName('LANCFIN_CONTROLE').AsInteger;
            RecTipo          := 'DP';
            RecStatus        := 'AB';
            RecCliente       := qryRec.FieldByName('PARCEIROS_CONTROLE').AsInteger;
            RecDtEmissao     := qryRec.FieldByName('LANCFIN_EMISSAO').AsDateTime;
            RecDtVencimento  := qryRec.FieldByName('LANCFIN_VENCIMENTO').AsDateTime;
            RecDtLancamento  := qryRec.FieldByName('LANCFIN_DATA_LANC').AsDateTime;
            RecDocumento     := qryRec.FieldByName('LANCFAT_CONTROLE').AsString;
            RecValor         := qryRec.FieldByName('LANCFIN_TOTAL_VLR').AsCurrency;
            RecPercComissao  := 0;
            RecValorComissao := 0;
            RecVendedor      := 0;
            RecAberto        := 'S';
            RecUsuario       := TGlobal.GetInstance.UsuId;
            RecOrigem        := 'IMP';
            RecIdOrigem      := qryRec.FieldByName('LANCFAT_CONTROLE').AsInteger;
            RecObservacao    := 'INCLUSÃO IMPORTACAO DE DADOS: ' + qryRec.FieldByName('LANCFIN_CONTROLE').AsString;
            RecSistema       := 'N';
            RecPagoCartao    := 'N';

          {Incluir o Cliente}
          if (UClassImportacaoCliente.IncluirContasReceber(objRec) = True) then
          begin
            qryRec.Next;
          end
          else
          begin
            ShowMessage('Erro ao incluir Recebimento na base de dados.');
            Exit;
          end;
        end;
      end
      else
        qryRec.Next;
    end;
    // Atualizar Sequencial
    UClassImportacaoDados.AtualizaSequencial(TGlobal.GetInstance.EmpId, objRec.RecId, 'TB_RECEBIMENTO');
    // Destruir Objetos
    FreeAndNil(objRec);
  end;

  if (pTipo = 'PAGAMENTOS') then
  begin
    qryPag := TFDQuery.Create(nil);
    qryPag.Connection := DMSimple.fdconBase;
    qryPag.Transaction := DMSimple.fdtrnsBase;

    objPag := TPagamento.Create;

    with qryPag do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT L.*                          ');
      SQL.Add(' FROM LANCFIN L                      ');
      SQL.Add(' WHERE                               ');
      SQL.Add('  (L.LANCFIN_CARACTERISTICA = 1)     ');
      SQL.Add(' ORDER BY L.LANCFIN_CONTROLE         ');
      Open;
    end;

    qryPag.First;

    while not qryPag.Eof do
    begin
      if (qryPag.FieldByName('LANCFIN_TOTAL_LIQ_VLR').AsCurrency > 0) then
      begin
        //Carregar o objeto
        with objPag do
        begin
          PagId            := qryPag.FieldByName('LANCFIN_CONTROLE').AsInteger;
          PagTipo          := 'DP';
          PagStatus        := 'AB';
          PagFornecedor    := qryPag.FieldByName('PARCEIROS_CONTROLE').AsInteger;
          PagDtEmissao     := qryPag.FieldByName('LANCFIN_EMISSAO').AsDateTime;
          PagDtVencimento  := qryPag.FieldByName('LANCFIN_VENCIMENTO').AsDateTime;
          PagDtLancamento  := qryPag.FieldByName('LANCFIN_DATA_LANC').AsDateTime;
          PagDocumento     := qryPag.FieldByName('LANCFAT_CONTROLE').AsString;
          PagValor         := qryPag.FieldByName('LANCFIN_TOTAL_VLR').AsCurrency;
          PagAberto        := 'S';
          PagUsuario       := TGlobal.GetInstance.UsuId;
          PagOrigem        := 'IMP';
          PagIdOrigem      := qryPag.FieldByName('LANCFAT_CONTROLE').AsInteger;
          PagObservacao    := 'INCLUSÃO IMPORTACAO DE DADOS: ' + qryPag.FieldByName('LANCFIN_CONTROLE').AsString;
          PagSistema       := 'N';

          {Incluir o Cliente}
          if (UClassImportacaoFornecedor.IncluirContasPagar(objPag) = True) then
          begin
            qryPag.Next;
          end
          else
          begin
            ShowMessage('Erro ao incluir Pagamento na base de dados.');
            Exit;
          end;
        end;
      end
      else
        qryPag.Next;
    end;
    // Atualizar Sequencial
    UClassImportacaoDados.AtualizaSequencial(TGlobal.GetInstance.EmpId, objPag.PagId, 'TB_PAGAMENTO');
    // Destruir Objetos
    FreeAndNil(objPag);
  end;

  if (pTipo = 'PRODUTOS') then
  begin
    qryProdutos := TFDQuery.Create(nil);
    qryProdutos.Connection := DMSimple.fdconBase;
    qryProdutos.Transaction := DMSimple.fdtrnsBase;

    qryGrupoList := TFDQuery.Create(nil);
    qryGrupoList.Connection := DMSimple.fdconBase;
    qryGrupoList.Transaction := DMSimple.fdtrnsBase;

    qryGrupo := TFDQuery.Create(nil);
    qryGrupo.Connection := DMBase.fdconBase;
    qryGrupo.Transaction := DMBase.fdtrnsBase;

    {Inicializando Objeto Produto (Instanciado da Classe Produto)}
    objProduto := TProduto.Create;
    objTributo := TProdutoTributo.Create;
    objBarras  := TProdutoCodBarras.Create;

    with qryGrupoList do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT G.*                        ');
      SQL.Add('  FROM GRUPOITENS G                ');
      SQL.Add('  WHERE                            ');
      SQL.Add('    (G.GRUPOITENS_CONTROLE > 0)    ');
      SQL.Add('  ORDER BY G.GRUPOITENS_CONTROLE   ');
      Open;
    end;

    qryGrupoList.First;

    while not qryGrupoList.Eof do
    begin

      with qryGrupo do
      begin
        //Carregar o objeto
        Close;
        SQL.Clear;
        SQL.Add(' update or insert into TB_PROD_GRUPO (PGRU_EMPRESA, PGRU_ID, PGRU_DESCRICAO)         ');
        SQL.Add('                              values (:PGRU_EMPRESA, :PGRU_ID, :PGRU_DESCRICAO)      ');
        SQL.Add('                            matching (PGRU_EMPRESA, PGRU_ID)                         ');

        ParamByName('PGRU_EMPRESA').AsInteger  := UClassGlobal.TGlobal.GetInstance.EmpId;
        ParamByName('PGRU_ID').AsInteger       := qryGrupoList.FieldByName('GRUPOITENS_CONTROLE').AsInteger;
        ParamByName('PGRU_DESCRICAO').AsString := qryGrupoList.FieldByName('GRUPOITENS_NOME').AsString;

        ExecSQL;

        UClassImportacaoDados.AtualizaSequencial(UClassGlobal.TGlobal.GetInstance.EmpId, qryGrupoList.FieldByName('GRUPOITENS_CONTROLE').AsInteger, 'TB_PROD_GRUPO');
      end;

      qryGrupoList.Next;

    end;

    with qryProdutos do
    begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT I.*                      ');
      SQL.Add(' FROM ITEMSERV I                 ');
      SQL.Add(' WHERE                           ');
      SQL.Add('   (I.itemserv_controle > 0)     ');
      SQL.Add(' ORDER BY I.ITEMSERV_CONTROLE    ');
      Open;
    end;

    qryProdutos.First;

    while not qryProdutos.Eof do
    begin
      //Carregar o objeto
      with objProduto do
      begin
        PrdID                 := qryProdutos.FieldByName('ITEMSERV_CONTROLE').AsInteger;
        PrdStatus             := 'A';
        PrdDescricao          := Trim(Copy(qryProdutos.FieldByName('ITEMSERV_NOME').AsString, 0, 100));

        if qryProdutos.FieldByName('GRUPOITENS_CONTROLE').AsInteger > 0 then
          PrdGrupo := qryProdutos.FieldByName('GRUPOITENS_CONTROLE').AsInteger;

        PrdReferencia := qryProdutos.FieldByName('ITEMSERV_REFERENCIA').AsString;

        PrdControlaEstoque    := 'S';

        if (qryProdutos.FieldByName('ITEMSERV_BALANCA').AsString = 'S') then
        begin
          PrdCodBalanca :=  qryProdutos.FieldByName('ITEMSERV_BALANCA_COD_ITEM').AsInteger;
          PrdTipoProduto := 'B'
        end
        else
          PrdTipoProduto := 'N';

        PrdPercentualComissao := 0;
        PrdCalculaComissao    := 'N';
        PrdAplicaDesconto     := 'S';


         {Tributação}
         objTributo.PrdtIcmsCst       := '00';
         objTributo.PrdtTributacaoECF := 'T';
         objTributo.PrdtIcmsCsosn     := '102';

         objTributo.PrdtProduto        := PrdID;
         objTributo.PrdtTipoProduto    := '00';
         objTributo.PrdtIcmsOrigem     := '0';
         objTributo.PrdtIpiCst         := '53';
         objTributo.PrdtIpiAliq        := 0;
         objTributo.PrdtIcmsRedBC      := 0;
         objTributo.PrdtIcmsStRedBC    := 0;
         objTributo.PrdtCest           := vCEST;

         objTributo.PrdtPisCstEnt      := '01';
         objTributo.PrdtPisAliqEnt     := 1.65;
         objTributo.PrdtPisCstSai      := '01';
         objTributo.PrdtPisAliqSai     := 1.65;
         objTributo.PrdtConfinsCstEnt  := '01';
         objTributo.PrdtConfinsAliqEnt := 7.60;
         objTributo.PrdtConfinsCstSai  := '01';
         objTributo.PrdtConfinsAliqSai := 7.60;
         objTributo.PrdtPisNat         := vNat;
         objTributo.PrdtConfinsNat     := vNat;

         try
           vProduto := UClassProduto.RetornarDadosProduto(qryProdutos.FieldByName('ITEMSERV_CONTROLE').AsInteger);

           //Incluir o Produto
           if (UClassImportacaoProduto.IncluirProdutoSimpleSoft(objProduto, objTributo) = True) then
           begin
              UClassImportacaoDados.AtualizaSequencial(UClassGlobal.TGlobal.GetInstance.EmpId, qryProdutos.FieldByName('ITEMSERV_CONTROLE').AsInteger, 'TB_PRODUTO');
             qryProdutos.Next;
           end
           else
           begin
              ShowMessage('Erro ao incluir Produto na base de dados.');
              Exit;
           end

         finally
           FreeAndNil(vProduto);
         end;


//             try
//               vProduto := UClassProduto.RetornarDadosProduto(StrToInt(vCodPro));
//
//               if not(vProduto.PrdId = 0) then
//               begin
//                //Incluir o Produto
//                 if (UClassImportacaoProduto.IncluirProdutoSimpleSoftUnidade(objProduto) = True) then
//                 else
//                 begin
//                    ShowMessage('Erro ao incluir Produto na base de dados.');
//                    Exit;
//                 end;
//
//               end;
//             finally
//
//             end;
//
//             try
//               vProdutoBarras := UClassProduto.RetonarProdutoCodBarras(Trim(vBarras1), True);
//
//
//
//
//               try
//                 Query.Close;
//                 Query.SQL.Clear;
//                 Query.SQL.Add('update or insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_COD_BARRAS, PRDC_SEQUENCIA, ');
//                 Query.SQL.Add('                                             PRDC_PRINCIPAL)                                              ');
//                 Query.SQL.Add('values (:PRDC_EMPRESA, :PRDC_PRODUTO, :PRDC_COD_BARRAS, :PRDC_SEQUENCIA, :PRDC_PRINCIPAL)                 ');
//                 Query.SQL.Add('matching (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_COD_BARRAS)');
//
//                 Query.ParamByName('PRDC_EMPRESA').AsInteger   := 1;
//                 Query.ParamByName('PRDC_PRODUTO').AsInteger   := objProduto.PrdID;
//                 Query.ParamByName('PRDC_COD_BARRAS').AsString := vBarras1;
//                 Query.ParamByName('PRDC_SEQUENCIA').AsInteger := UClassProduto.SequencialProdutoCodBarras(objProduto.PrdID, DMBase.fdtrnsBase);
//
//                 if UClassProduto.SequencialProdutoCodBarras(objProduto.PrdID, DMBase.fdtrnsBase) = 1 then
//                   Query.ParamByName('PRDC_PRINCIPAL').AsString  := 'S'
//                 else
//                   Query.ParamByName('PRDC_PRINCIPAL').AsString  := 'N';
//
//                 Query.ExecSQL;
//                 Query.Close;
//
//                 if DMBase.fdtrnsBase.Active then
//                   dmbase.fdtrnsBase.CommitRetaining;
//
//
//               finally
//                  FreeAndNil(Query);
//               end;
//             finally
//               FreeAndNil(vProdutoBarras);
//             end;


      end;
    end;

  end;

end;

procedure TfrmImportacaoWgestor.ImportarDadosChipII;
begin
  try
    if (chkClienteChipII.Checked = True) then
    begin
      UClassImportacaoChipII.ImportarClienteChipII();
    end;

    if (chkFornecedorChipII.Checked = True) then
    begin
      UClassImportacaoChipII.ImportarForncedorChipII();
    end;

    if (chkProdutoChipII.Checked = True) then
    begin
      UClassImportacaoChipII.ImportarProdutoChipII;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosDATAC;
begin
  try
    if (ckbVendedorDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarVendedorDATAC;
    end;

    if (ckbClienteDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarClienteDATAC();
    end;

    if (ckbFornecedorDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarFornecedorDATAC;
    end;

    if (ckbGrupoDATAC.Checked = True) then
    begin
      UClassImportacaoDATAC.ImportarGrupoDATAC;
    end;

    if (ckbProdutoDATAC.Checked = True) then
    begin
      //UClassImportacaoDATAC.ImportarProdutoDATAC;
      UClassImportacaoDATAC.ImportarProdutoMichel;
    end;

//    if (ckFinanceiroGDOR.Checked = True) then
//    begin
//      UClassImportacaoGDOR.ImportarContasReceberGDOR;
//    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosDigisat;
var
  vVersaoDigisat, vTipoCliente : string;
begin
  vTipoCliente := EmptyStr;
  vVersaoDigisat := EmptyStr;

  case (cbbTipoImportacao.ItemIndex) of
    0 : vVersaoDigisat := 'G4';
    1 : vVersaoDigisat := 'G5';
    2 : vVersaoDigisat := 'SIA';
    3 : vVersaoDigisat := 'DJ';
  end;

  case (cbbTipoCliente.ItemIndex) of
    0 : vTipoCliente := 'C';
    1 : vTipoCliente := 'M';
    2 : vTipoCliente := 'I';
    3 : vTipoCliente := 'S';
    4 : vTipoCliente := 'P';
    5 : vTipoCliente := 'N';
  end;

  try
    if (chkClienteDigisat.Checked = True) then
    begin
      UClassImportacaoDigisat.ImportarClienteDigisat(vVersaoDigisat, vTipoCliente);
    end;

    if (chkFornecedorDigisat.Checked = True) then
    begin
      UClassImportacaoDigisat.ImportarFornecedorDigisat(vVersaoDigisat);
    end;

    if (chkGrupoDigisat.Checked = True) then
    begin
      //UClassImportacaoDigisat.ImportarGrupoSIA;
    end;

    if (chkMarcaDigisat.Checked = True) then
    begin
      //UClassImportacaoDigisat.ImportarMarcaDigisat;
    end;

    if (chkProdutoDigisat.Checked = True) then
    begin
      UClassImportacaoDigisat.ImportarProdutoDigisat(vVersaoDigisat);
    end;

    if (chkVendedorDigisat.Checked = True) then
    begin
      //UClassImportacaoWGestor.ImportarVendedorDigisat;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosGDOR;
begin
  try
    if (chkClienteGDOR.Checked = True) then
    begin
      UClassImportacaoGDOR.ImportarClienteGDOR();
    end;

    if (chkFornecedorGDOR.Checked = True) then
    begin
      UClassImportacaoGDOR.ImportarForncedorGDOR();
    end;

    if (chkGrupoGDOR.Checked = True) then
    begin
      //UClassImportacaoDigisat.ImportarGrupoDigisat;
    end;

    if (chkMarcaGDOR.Checked = True) then
    begin
      //UClassImportacaoDigisat.ImportarMarcaDigisat;
    end;

    if (chkProdutoGDOR.Checked = True) then
    begin
      UClassImportacaoGDOR.ImportarProdutoGDOR;
    end;

    if (chkFinanceiroGDOR.Checked = True) then
    begin
      UClassImportacaoGDOR.ImportarContasReceberGDOR;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.ImportarDadosMOSAICO;
begin
  try
    if (ckbClienteMOSAICO.Checked = True) then
    begin
      UClassImportacaoMOSAICO.ImportarClienteMOSAICO();
    end;

    if (ckbFornecedorMOSAICO.Checked = True) then
    begin
      UClassImportacaoMOSAICO.ImportarFornecedorMOSAICO();
    end;

    if (ckbVendedorMosaico.Checked = True) then
    begin
      UClassImportacaoMosaico.ImportarVendedorMOSAICO;
    end;

    if (ckbGrupoMOSAICO.Checked = True) then
    begin
      UClassImportacaoMosaico.ImportarGrupoMOSAICO;
    end;

    if (ckbMarcaMOSAICO.Checked = True) then
    begin
      UClassImportacaoMosaico.ImportarMarcaMOSAICO;
    end;

    if (ckbProdutoMOSAICO.Checked = True) then
    begin
      UClassImportacaoMOSAICO.ImportarProdutoMOSAICO;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmImportacaoWgestor.spbChipIIClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoChipII.CarregarEmpresas;

  if dlgOpen2.execute then
  begin
    edtCaminhoChipII.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados válido!');
end;

procedure TfrmImportacaoWgestor.spbDigisatClick(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminhoDigisat.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados FDB válido!');
end;

procedure TfrmImportacaoWgestor.spbGDORClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoGDOR.CarregarEmpresas;

  if dlgOpen2.execute then
  begin
    edtCaminhoGDOR.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados válido!');
end;

procedure TfrmImportacaoWgestor.spbParmasoftClick(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminhoParmasoft.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo válido!');
end;

procedure TfrmImportacaoWgestor.SpeedButton1Click(Sender: TObject);
begin
  inherited;
  UClassImportacaoDATAC.CarregarEmpresas;

  if dlgOpen2.execute then
  begin
    edtCaminhoDATAC.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados válido!');
end;

procedure TfrmImportacaoWgestor.SpeedButton2Click(Sender: TObject);
begin
  inherited;
  UClassImportacaoTECMAR.CarregarEmpresas;

  if dlgOpen2.execute then
  begin
    edtCaminhoTecmar.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados válido!');
end;

procedure TfrmImportacaoWgestor.SpeedButton3Click(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminhoDECOR.Text := dlgOpen2.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados válido!');
end;

procedure TfrmImportacaoWgestor.SpeedButton4Click(Sender: TObject);
begin
  inherited;
  UClassImportacaoCompuFor.CarregarEmpresas;

  if dlgOpen3.execute then
  begin
    edtCaminhoCompuFor.Text := dlgOpen3.FileName;
  end
  else
  ShowMessage('Favor selecionar um arquivo de banco de dados válido!');
end;

end.
