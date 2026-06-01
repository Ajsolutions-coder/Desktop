unit UMovHospedagemNovo;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, vcl.Dialogs, System.UITypes,
  Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls, vcl.Graphics, Variants,
  cxStyles, DateUtils, UDMHospedagem, UClassHospedagem,
  Vcl.StdCtrls, cxPC,
  Vcl.Buttons, cxGridLevel, cxGridCustomTableView,
  cxGridDBTableView, cxGrid, cxTextEdit,
  UClassGlobal, Vcl.AppEvnts, ACBrEnterTab,
  cxGraphics, cxControls, cxContainer, cxEdit, cxCustomData,
  Data.DB, cxDBData, ACBrBase, cxClasses, cxGridCustomView,
  cxGridTableView, cxGridCustomPopupMenu, cxGridPopupMenu, cxGridExportLink, Winapi.ShellAPI,
  Vcl.Menus, dxPScxGridLnk, dxPSCore, dxPScxCommon,
  Vcl.ImgList, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan,
  Vcl.ActnMenus, System.ImageList,
  cxButtons, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinscxPCPainter, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxMaskEdit, cxDropDownEdit, cxDBEdit, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, IniFiles,
  Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox,
  UClassImpressoes, UDMImpressoes, UManImpressoesTela, dxCore, UGeradorRelatorio,
  dxDateRanges, dxBarBuiltInMenu, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, ClipBrd , Vcl.HtmlHelpViewer,
  cxImageList, Vcl.ToolWin, Vcl.ActnCtrls, cxCheckBox, cxProgressBar, dxSkinWXI,
  dxUIAClasses, UCadPadrao, cxImageComboBox, cxCalendar, cxImage,
  cxSchedulerStorage, cxSchedulerCustomControls, cxSchedulerDateNavigator,
  cxDateNavigator, JvExExtCtrls, JvExtComponent, JvRollOut,
  cxGridBandedTableView, Vcl.ComCtrls, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView;

const
  // Status da hospedagem / apartamento
  STATUS_RESERVADO   = 'R';
  STATUS_OCUPADO     = 'O';
  STATUS_FINALIZADO  = 'F';
  STATUS_LIVRE       = 'L';
  STATUS_MANUTENCAO  = 'M';

  // Ações de manutenção
  ACAO_INCLUIR  = 'I';
  ACAO_CHEGADA  = 'G';
  ACAO_SAIDA    = 'F';
  ACAO_ALTERAR  = 'A';
  ACAO_TROCA    = 'T';

  // Flags do filtro "mostrar tudo"
  MOSTRAR_TUDO_SIM = 'S';
  MOSTRAR_TUDO_NAO = 'N';

type
  TFrmMovHospedagemNovo = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1HOS_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_PESSOA_RESERVOU: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_TELEFONE_RESERVOU: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_HR_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_TERMINO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_HR_TERMINO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_HR_CHEGADA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_HR_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DT_CHEGADA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TAP_ABREV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AP_ID: TcxGridDBColumn;
    cxstylcalendar: TcxStyle;
    cxstyltitulo: TcxStyle;
    cxgrdCadastroDBTableView1HOS_TOTAL_DIARIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_TOTAL_PRODUTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_VALOR_DIFERENCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_DIAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_CAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    N1: TMenuItem;
    AlterarStatusApartamento1: TMenuItem;
    ListagemdeReserva1: TMenuItem;
    ListagemManuteno1: TMenuItem;
    gridItensDBTableViewCadastroDBTableView1AP_SITUACAO: TcxGridDBColumn;
    ImprimirFichaHspede1: TMenuItem;
    gridItensDBTableView1CadastroDBTableView1HOS_PLACA: TcxGridDBColumn;
    AbriroCaixa1: TMenuItem;
    mniAlterarApartamentoManuteno1: TMenuItem;
    mniN2: TMenuItem;
    mniAlterarRecebimento1: TMenuItem;
    rolCalendario: TJvRollOut;
    cxdtnvgtrCalendario: TcxDateNavigator;
    pnl1: TPanel;
    cxgrdPagamentos: TcxGrid;
    cxgrdblytvwPgtoEfetuados: TcxGridDBLayoutView;
    cxgrdblytvwtmPgtoEfetuadosIMAGEM: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosItemHOS_ID: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosItemAP_ID: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosItemCLI_RSOCIAL_NOME: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosItemHOS_DT_INICIO: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosItemHOS_DT_SAIDA: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosItemHOS_PLACA: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmPgtoEfetuadosItemHOS_VALOR_TOTAL: TcxGridDBLayoutViewItem;
    dxLayoutGroup1: TdxLayoutGroup;
    cxgrdlytmPgtoEfetuadosLayoutItem11: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem1: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem12: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem13: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem14: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem15: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem16: TcxGridLayoutItem;
    cxgrdlytmPgtoEfetuadosLayoutItem17: TcxGridLayoutItem;
    dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup11: TdxLayoutAutoCreatedGroup;
    cxGridLevel5: TcxGridLevel;
    tmrAbertura: TTimer;
    dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup1: TdxLayoutAutoCreatedGroup;
    dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup4: TdxLayoutAutoCreatedGroup;
    dxlytcrtdgrpPgtoEfetuadosAutoCreatedGroup5: TdxLayoutAutoCreatedGroup;
    pgcDetalhe: TPageControl;
    tsReservas: TTabSheet;
    Panel1: TPanel;
    cxGrid4: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1GridDBTableView1HOS_DT_CHEGADA: TcxGridDBColumn;
    gridItensDBTableView1GridDBTableView1HOS_HR_CHEGADA: TcxGridDBColumn;
    gridItensDBTableView1GridDBTableView1HOS_DT_SAIDA: TcxGridDBColumn;
    gridItensDBTableView1GridDBTableView1HOS_HR_SAIDA: TcxGridDBColumn;
    gridItensDBTableView1GridDBTableView1HOS_CLIENTE: TcxGridDBColumn;
    gridItensDBTableView1GridDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableView1GridDBTableView1HOS_PESSOA_RESERVOU: TcxGridDBColumn;
    gridItensDBTableView1GridDBTableView1HOS_TELEFONE_RESERVOU: TcxGridDBColumn;
    gridItensDBTableView1GridDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn;
    cxGridBandedTableView3: TcxGridBandedTableView;
    cxGridLevel4: TcxGridLevel;
    tsHospedes: TTabSheet;
    pnlHospedes: TPanel;
    cxgrdHospedes: TcxGrid;
    cxgrdbtblvwHospedes: TcxGridDBTableView;
    cxgrdbtblvwHospedesHHOS_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwHospedesCLI_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableViewHospedesHHOS_PLACA: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_DATA_CHEGADA: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_HORA_CHEGADA: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_DATA_SAIDA: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_HORA_SAIDA: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwHospedesUSU_NOME: TcxGridDBColumn;
    cxgrdbtblvwHospedesHHOS_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView;
    cxgrdlvl1: TcxGridLevel;
    tsProdutosConsumidos: TTabSheet;
    Panel2: TPanel;
    cxgrdProdutos: TcxGrid;
    cxgrdbtblvwProdutos: TcxGridDBTableView;
    cxgrdbtblvwProdutosHPRD_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_DATA: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_HORA: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwProdutosPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwProdutosUSU_NOME: TcxGridDBColumn;
    cxgrdbtblvwProdutosHPRD_DT_LANCAMENTO: TcxGridDBColumn;
    cxGridBandedTableView1: TcxGridBandedTableView;
    cxGridLevel6: TcxGridLevel;
    tsHistorico: TTabSheet;
    pnl2: TPanel;
    cxgrdHistorico: TcxGrid;
    cxgrdbtblvwHistorico: TcxGridDBTableView;
    cxgrdbclmnItensDBTableViewHistoricoHOS_APARTAMENTO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewHistoricoHOS_ID: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewHistoricoHOS_DT_CHEGADA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewHistoricoHOS_HR_CHEGADA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewHistoricoHOS_DT_SAIDA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewHistoricoHOS_HR_SAIDA: TcxGridDBColumn;
    cxgrdbclmnHOS_VALOR_DIARIA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableViewHistoricoHOS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbndtblvw1: TcxGridBandedTableView;
    cxgrdlvlHistorico: TcxGridLevel;
    pnl3: TPanel;
    GroupBox1: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    gridItensDBTableViewCadastroDBTableView1AP_STATUS: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    grp2: TGroupBox;
    cxgrdValoresCapa: TcxGrid;
    cxgrdbtblvwValoresCapa: TcxGridDBTableView;
    gridItensDBTableViewValoresHOSV_DATA_VALOR: TcxGridDBColumn;
    gridItensDBTableViewValoresHOSV_QTDE_HOSPEDE: TcxGridDBColumn;
    gridItensDBTableViewValoresHOSV_NOVO_VALOR: TcxGridDBColumn;
    cxGridBandedTableView2: TcxGridBandedTableView;
    cxgrdlvlValoresCapa: TcxGridLevel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxstylGrid: TcxStyle;
    pnl5: TPanel;
    GroupBox2: TGroupBox;
    cxGrid3: TcxGrid;
    cxGridDBLayoutView2: TcxGridDBLayoutView;
    cxGridDBLayoutViewItem1: TcxGridDBLayoutViewItem;
    cxGridDBLayoutViewItem2: TcxGridDBLayoutViewItem;
    dxLayoutGroup3: TdxLayoutGroup;
    cxGridLayoutItem2: TcxGridLayoutItem;
    cxGridLayoutItem3: TcxGridLayoutItem;
    cxGridLevel2: TcxGridLevel;
    grp1: TGroupBox;
    cxGrid1: TcxGrid;
    cxGridDBLayoutView1: TcxGridDBLayoutView;
    cxgrdblytvwtmGridDBLayoutView1HSPC_IMAGEM_BLOCO: TcxGridDBLayoutViewItem;
    cxgrdblytvwtmGridDBLayoutView1IBAP_DESCRICAO: TcxGridDBLayoutViewItem;
    dxLayoutGroup2: TdxLayoutGroup;
    cxGridLayoutItem1: TcxGridLayoutItem;
    cxgrdlytmGridDBLayoutView1LayoutItem1: TcxGridLayoutItem;
    cxGridLevel1: TcxGridLevel;
    pnl4: TPanel;
    lbl1: TLabel;
    edtData: TJvDateEdit;
    edtApto: TcxTextEdit;
    Label2: TLabel;
    mntmN2: TMenuItem;
    mntmConfiguraes1: TMenuItem;
    btnFiltrar1: TcxButton;
    btnTrocarQuarto: TcxButton;
    btnChegada: TcxButton;
    btnSaida: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxdtnvgtrCalendarioClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnChegadaClick(Sender: TObject);
    procedure btnTrocarQuartoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnSaidaClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure AlterarStatusApartamento1Click(Sender: TObject);
    procedure ListagemdeReserva1Click(Sender: TObject);
    procedure ListagemManuteno1Click(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure edtDataEnter(Sender: TObject);
    procedure edtDataExit(Sender: TObject);
    procedure edtAptoEnter(Sender: TObject);
    procedure edtAptoExit(Sender: TObject);
    procedure ImprimirFichaHspede1Click(Sender: TObject);
    procedure AbriroCaixa1Click(Sender: TObject);
    procedure mniAlterarApartamentoManuteno1Click(Sender: TObject);
    procedure mniAlterarRecebimento1Click(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxGridDBLayoutView2CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tmrAberturaTimer(Sender: TObject);
    procedure cxGridDBLayoutView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGridDBLayoutView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGridDBLayoutView2CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGridDBLayoutView2DblClick(Sender: TObject);
    procedure cxGridDBLayoutView2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGridDBLayoutView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxGridDBLayoutView1DblClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mntmConfiguraes1Click(Sender: TObject);
    procedure cxgrdblytvwPgtoEfetuadosCellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    FStyleFocused: TcxStyle;
    FStyleNormal:  TcxStyle;
    FMostrarTudo: string;
    FAptoFiltro: string;
    FDataFiltro: TDate;
    FDiaIniciado: TIniciarDia;
    FCaixaAberto: Boolean;

    procedure AbrirFormularioManutencao;
    procedure AbrirFormularioManutencaoFecCx;
    procedure AbrirTrocaQuarto;

    procedure Filtrar(const pMostrarTudo: string = MOSTRAR_TUDO_NAO;
                      const pFiltroStatus: string = '';
                      const pFiltroAndar: Integer = 0);

    procedure FiltrarPorBloco;
    procedure FiltrarPorStatus;

    procedure VerificaInicioDia(pVerifica: Boolean);

    function HospedagemSelecionada(const pMensagem: string;
                                   pTipoMsg: TMsgDlgType = mtInformation): Boolean;
    function ConfirmarDataDiferente(const pMensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmMovHospedagemNovo: TFrmMovHospedagemNovo;

implementation

uses
  UManHospedagem, UFtrHospedagem,
  UManTrocaApto, UManHospedagemConf, UManApto, URelListagemReserva, UDMTipoApto, UClassTipoApto, UDMApto,
  UClassApto, URelOpcaoHospedagem, URelFichaHospedagem, UManFechamentoCxHotel, UManLiberacaoSenha;


{$R *.dfm}

{ Helpers }

function TFrmMovHospedagemNovo.HospedagemSelecionada(const pMensagem: string;
  pTipoMsg: TMsgDlgType): Boolean;
begin
  Result := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger > 0;
  if (not Result) and (pMensagem <> '') then
    MessageDlg(pMensagem, pTipoMsg, [mbOK], 0);
end;

function TFrmMovHospedagemNovo.ConfirmarDataDiferente(const pMensagem: string): Boolean;
begin
  Result := True;
  if (edtData.Date <> getDate) then
    Result := MessageDlg(pMensagem + DateToStr(edtData.Date),
                         mtConfirmation, mbYesNo, 0) = mrYes;
end;

{ Abertura de formulários auxiliares }

procedure TFrmMovHospedagemNovo.AbrirFormularioManutencao;
var
  vStatus: string;
begin
  // Verifico se é pra fechar o caixa
  VerificaInicioDia(False);

  if (DMHospedagem.fdqryLISTA_HOSPEDAGEM.RecordCount = 0)
     and (vAcaoManutencao <> ACAO_INCLUIR)
     and (vAcaoManutencao <> ACAO_CHEGADA) then
    Exit;

  if (vAcaoManutencao = ACAO_INCLUIR)
     and (not ConfirmarDataDiferente(
         'Atenção, você está prestes a reservar o Apartamento para uma data diferente da Atual.' + sLineBreak +
         'Tem certeza que deseja fazer a reserva para data: ')) then
    Exit;

  if (vAcaoManutencao = ACAO_CHEGADA)
     and (not ConfirmarDataDiferente(
         'Atenção, você está prestes a indicar uma chegada ao apartamento em uma data diferente da Atual.' + sLineBreak +
         'Tem certeza que deseja registrar a chegada na data: ')) then
    Exit;

  vStatus := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString;
  if (vAcaoManutencao = ACAO_INCLUIR) and (vStatus = STATUS_RESERVADO) then
  begin
    if MessageDlg('Atenção, já existe reserva para esse apartamento nesse dia.' + sLineBreak +
                  'Tem certeza que deseja fazer a reserva para data: ' + DateToStr(edtData.Date),
                  mtConfirmation, mbYesNo, 0) <> mrYes then
      Exit;
  end;

  if (vAcaoManutencao = ACAO_INCLUIR) and (vStatus = STATUS_OCUPADO) then
  begin
    if MessageDlg('Atenção, apartamento está ocupado nessa data.' + sLineBreak +
                  'Tem certeza que deseja fazer a reserva para data: ' + DateToStr(edtData.Date),
                  mtConfirmation, mbYesNo, 0) <> mrYes then
      Exit;
  end;

  ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
  ParametroAbertura.pData01    := edtData.Date;
  ParametroAbertura.pData02    := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_OUT.AsDateTime;

  FrmManHospedagem := TFrmManHospedagem.Create(Self, vAcaoManutencao, ParametroAbertura);
  try
    FrmManHospedagem.ShowModal;
  finally
    FreeAndNil(FrmManHospedagem);
  end;

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
  cxgrdPagamentos.SetFocus;
end;

procedure TFrmMovHospedagemNovo.AbrirFormularioManutencaoFecCx;
begin
  try
    ParametroAbertura.pInteger02 := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger;
    ParametroAbertura.pData01    := getDate;

    FrmManFechamentoCxHotel := TFrmManFechamentoCxHotel.Create(Self, ACAO_INCLUIR, ParametroAbertura);
    try
      FrmManFechamentoCxHotel.ShowModal;
    finally
      FreeAndNil(FrmManFechamentoCxHotel);
    end;

    cxgrdPagamentos.SetFocus;
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
  end;
end;

procedure TFrmMovHospedagemNovo.AbrirTrocaQuarto;
begin
  ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
  frmManTrocaApto := TfrmManTrocaApto.Create(Self, ACAO_TROCA, ParametroAbertura);
  try
    frmManTrocaApto.ShowModal;
  finally
    FreeAndNil(frmManTrocaApto);
  end;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
  cxgrdPagamentos.SetFocus;
end;

{ Eventos dos botões }

procedure TFrmMovHospedagemNovo.AbriroCaixa1Click(Sender: TObject);
begin
  inherited;
  VerificaInicioDia(True);
end;

procedure TFrmMovHospedagemNovo.AlterarStatusApartamento1Click(Sender: TObject);
begin
  inherited;
  if DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger <= 0 then
    Exit;

  ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger;
  FrmManApto := TFrmManApto.Create(Self, ACAO_ALTERAR, ParametroAbertura);
  try
    FrmManApto.ShowModal;
  finally
    FreeAndNil(FrmManApto);
  end;

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
end;

procedure TFrmMovHospedagemNovo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if not HospedagemSelecionada('Não existe hospedagem pra ser alterada. Verifique!') then
    Exit;

  if DMHospedagem.fdqryLISTA_HOSPEDAGEMSTATUS.AsString = STATUS_FINALIZADO then
  begin
    MessageDlg('Hospedagem finalizada! Não pode ser alterada.', mtInformation, [mbOK], 0);
    Exit;
  end;

  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagemNovo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if not HospedagemSelecionada('Não existe hospedagem para Cancelar. Verifique!') then
    Exit;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagemNovo.btnChegadaClick(Sender: TObject);
var
  vApto: TApto;
begin
  inherited;
  if DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = STATUS_FINALIZADO then
  begin
    MessageDlg('Hospedagem já Finalizada. Verifique!', mtInformation, [mbOK], 0);
    Exit;
  end;

  vApto := UClassApto.RetornaDadosApto(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger);
  try
    if (vApto.PAptoStatus = STATUS_OCUPADO)
       and (DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DT_CHEGADA.AsDateTime > 0) then
    begin
      MessageDlg('Apartamento esta OCUPADO. Não é possível registrar nova chegada - VERIFIQUE!',
                 mtInformation, [mbOK], 0);
      Exit;
    end;

    if vApto.PAptoStatus = STATUS_MANUTENCAO then
    begin
      MessageDlg('Apartamento esta em MANUTENÇÃO. Não é possível registrar nova chegada - VERIFIQUE!',
                 mtInformation, [mbOK], 0);
      Exit;
    end;
  finally
    FreeAndNil(vApto);
  end;

  vAcaoManutencao := ACAO_CHEGADA;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagemNovo.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagemNovo.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  if FMostrarTudo = MOSTRAR_TUDO_NAO then
    FMostrarTudo := MOSTRAR_TUDO_SIM
  else
    FMostrarTudo := MOSTRAR_TUDO_NAO;

  Filtrar(FMostrarTudo);
end;

procedure TFrmMovHospedagemNovo.btnImprimirClick(Sender: TObject);
begin
  inherited;
  UClassHospedagem.ImprimirResumoHospedagem;
end;

procedure TFrmMovHospedagemNovo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagemNovo.btnSaidaClick(Sender: TObject);
begin
  inherited;
  if not HospedagemSelecionada('Não existe hospedagem para informar saída. Verifique!') then
    Exit;

  if DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = STATUS_RESERVADO then
  begin
    MessageDlg('Apartamento está Reservado não tem hospedagem para informar Saída. Verifique!',
               mtInformation, [mbOK], 0);
    Exit;
  end;

  vAcaoManutencao := ACAO_SAIDA;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagemNovo.btnTrocarQuartoClick(Sender: TObject);
begin
  inherited;
  if not HospedagemSelecionada('Não existe hospedagem para Trocar Apartamento. Verifique!') then
    Exit;

  if DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = STATUS_FINALIZADO then
  begin
    MessageDlg('Hospedagem já Finalizada. Verifique!', mtInformation, [mbOK], 0);
    Exit;
  end;

  AbrirTrocaQuarto;
end;

procedure TFrmMovHospedagemNovo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  if not HospedagemSelecionada('Apartamento está Livre não tem hospedagem para Visualizar.') then
    Exit;
  AbrirFormularioManutencao;
end;

{ Eventos do calendário e edits }

procedure TFrmMovHospedagemNovo.cxdtnvgtrCalendarioClick(Sender: TObject);
begin
  inherited;
  edtData.Date := cxdtnvgtrCalendario.Date;
end;

procedure TFrmMovHospedagemNovo.edtAptoEnter(Sender: TObject);
begin
  inherited;
  FAptoFiltro := edtApto.Text;
end;

procedure TFrmMovHospedagemNovo.edtAptoExit(Sender: TObject);
begin
  inherited;
  if FAptoFiltro <> edtApto.Text then
    FMostrarTudo := MOSTRAR_TUDO_SIM;
end;

procedure TFrmMovHospedagemNovo.edtDataEnter(Sender: TObject);
begin
  inherited;
  FDataFiltro := edtData.Date;
end;

procedure TFrmMovHospedagemNovo.edtDataExit(Sender: TObject);
begin
  inherited;
  if FDataFiltro <> edtData.Date then
    FMostrarTudo := MOSTRAR_TUDO_SIM;
end;

{ Eventos dos grids - consolidados }

procedure TFrmMovHospedagemNovo.cxgrdblytvwPgtoEfetuadosCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  vStatus: string;
begin
  inherited;
  vStatus := DMHospedagem.fdqryLISTA_HOSPEDAGEMSTATUS.AsString;

  if (vStatus = STATUS_RESERVADO) or (vStatus = STATUS_LIVRE) then
    btnChegadaClick(Sender)
  else
  if vStatus = STATUS_OCUPADO then
    btnAlterarClick(Sender);
end;

procedure TFrmMovHospedagemNovo.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;

  btnExcluir.Enabled := DMHospedagem.fdqryLISTA_HOSPEDAGEMSTATUS.AsString = STATUS_RESERVADO;
  mniAlterarRecebimento1.Enabled := DMHospedagem.fdqryLISTA_HOSPEDAGEMSTATUS.AsString = STATUS_FINALIZADO;

  ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
  UClassHospedagem.AbrirListaHospede(ParametroAbertura);
  UClassHospedagem.AbrirListaProdutos(ParametroAbertura);
  UClassHospedagem.AbrirQueryListaValores(ParametroAbertura);
  UClassHospedagem.AbrirQueryHistorico(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_CLIENTE.AsInteger);

  ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger;
  UClassHospedagem.AbrirListaDatasReservadas(ParametroAbertura);
end;

procedure TFrmMovHospedagemNovo.FiltrarPorBloco;
begin
  Filtrar(FMostrarTudo, '', DMHospedagem.fdqryLISTA_BLOCOAP_BLOCO.AsInteger);
end;

procedure TFrmMovHospedagemNovo.FiltrarPorStatus;
begin
  Filtrar(FMostrarTudo,
          DMHospedagem.fdqryLISTA_STATUSSTATUS.AsString,
          DMHospedagem.fdqryLISTA_BLOCOAP_BLOCO.AsInteger);
end;

procedure TFrmMovHospedagemNovo.cxGridDBLayoutView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  FiltrarPorBloco;
end;

procedure TFrmMovHospedagemNovo.cxGridDBLayoutView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  FiltrarPorBloco;
end;

procedure TFrmMovHospedagemNovo.cxGridDBLayoutView1DblClick(Sender: TObject);
begin
  inherited;
  FiltrarPorBloco;
end;

procedure TFrmMovHospedagemNovo.cxGridDBLayoutView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    FiltrarPorBloco;
end;

procedure TFrmMovHospedagemNovo.cxGridDBLayoutView2CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  FiltrarPorStatus;
end;

procedure TFrmMovHospedagemNovo.cxGridDBLayoutView2CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  FiltrarPorStatus;
end;

procedure TFrmMovHospedagemNovo.cxGridDBLayoutView2DblClick(Sender: TObject);
begin
  inherited;
  FiltrarPorStatus;
end;

procedure TFrmMovHospedagemNovo.cxGridDBLayoutView2KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    FiltrarPorStatus;
end;

{ Filtro principal }

procedure TFrmMovHospedagemNovo.Filtrar(const pMostrarTudo: string;
  const pFiltroStatus: string; const pFiltroAndar: Integer);
begin
  try
    cxdtnvgtrCalendario.Date := edtData.Date;

    UClassHospedagem.FiltrarQuery(Trim(edtApto.Text),
                                  EmptyStr,
                                  edtData.Date,
                                  pMostrarTudo,
                                  pFiltroStatus,
                                  pFiltroAndar);
  except
    on E: Exception do
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
  end;
end;

{ Ciclo de vida do formulário }

procedure TFrmMovHospedagemNovo.FormCreate(Sender: TObject);
begin
  inherited;
  FMostrarTudo := MOSTRAR_TUDO_NAO;
  FCaixaAberto := False;

  // ===== Estilo padrão (registros NÃO focados) =====
  FStyleNormal := TcxStyle.Create(Self);
  FStyleNormal.Color      := clWhite;
  FStyleNormal.TextColor  := clWindowText;
  FStyleNormal.Font.Style := [];
  FStyleNormal.Font.Name  := 'Tahoma';
  FStyleNormal.Font.Size  := 9;

  // ===== Estilo de destaque (registro FOCADO - Azul Windows) =====
  FStyleFocused := TcxStyle.Create(Self);
  FStyleFocused.Color      := RGB(0, 120, 215);
  FStyleFocused.TextColor  := clWhite;
  FStyleFocused.Font.Style := [fsBold];
  FStyleFocused.Font.Name  := 'Tahoma';
  FStyleFocused.Font.Size  := 10;

  // Aplica APENAS o Selection (que funcionou antes)
  cxGridDBLayoutView1.Styles.Selection := FStyleFocused;
  cxGridDBLayoutView2.Styles.Selection := FStyleFocused;
  cxgrdblytvwPgtoEfetuados.Styles.Selection := FStyleFocused;
end;

procedure TFrmMovHospedagemNovo.FormDestroy(Sender: TObject);
begin
  inherited;
  inherited;
  FreeAndNil(FStyleFocused);
  FreeAndNil(FStyleNormal);
  FreeAndNil(FDiaIniciado);
end;

procedure TFrmMovHospedagemNovo.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Hospedagem';
  inherited;
end;

procedure TFrmMovHospedagemNovo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassHospedagem.FecharQueryLista;
  UClassHospedagem.FecharQueryListaApto;
  DMHospedagem.fdqryTB_HOSP_CONFIG.Close;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Text := SqlPadrao;

  Action := caFree;
  FrmMovHospedagemNovo := nil;
end;

procedure TFrmMovHospedagemNovo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F5) and btnTrocarQuarto.Enabled then
  begin
    Key := VK_SHIFT;
    btnTrocarQuartoClick(Self);
  end
  else
  if (Key = VK_F7) and btnChegada.Enabled then
  begin
    Key := VK_SHIFT;
    btnChegadaClick(Self);
  end
  else
  if (Key = VK_F9) and btnSaida.Enabled then
  begin
    Key := VK_SHIFT;
    btnSaidaClick(Self);
  end;
end;

procedure TFrmMovHospedagemNovo.FormResize(Sender: TObject);
begin
  inherited;
end;

{ Relatórios e itens de menu }

procedure TFrmMovHospedagemNovo.ImprimirFichaHspede1Click(Sender: TObject);
var
  vImpArquivo: string;
begin
  inherited;
  vImpArquivo := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_FICHA_HOSP.AsString;

  if DMHospedagem.fdqryREL_FICHA_HOSP.RecordCount > 1 then
  begin
    try
      Application.CreateForm(TfrmRelFichaHospedagem, frmRelFichaHospedagem);
      frmRelFichaHospedagem.vHospedagem := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
      frmRelFichaHospedagem.ShowModal;
    finally
      FreeAndNil(frmRelFichaHospedagem);
    end;
  end
  else
  begin
    try
      if FileExists(vImpArquivo) then
      begin
        DMHospedagem.frxREL_FICHA_HOSP.Clear;
        DMHospedagem.frxREL_FICHA_HOSP.LoadFromFile(vImpArquivo);
      end;

      UClassHospedagem.AbrirQueryRelFichaHospede(
        DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger, 0, 'T');

      if DMHospedagem.fdqryREL_FICHA_HOSP.RecordCount > 0 then
      begin
        DMHospedagem.frxREL_FICHA_HOSP.variables['vNomeEmpresa'] :=
          QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMHospedagem.frxREL_FICHA_HOSP.PrepareReport(True);
        DMHospedagem.frxREL_FICHA_HOSP.ShowReport(True);
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      DMHospedagem.fdqryREL_FICHA_HOSP.Close;
    end;
  end;
end;

procedure TFrmMovHospedagemNovo.ListagemdeReserva1Click(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TfrmRelListagemReserva, frmRelListagemReserva);
    frmRelListagemReserva.ShowModal;
  finally
    FreeAndNil(frmRelListagemReserva);
  end;
end;

procedure TFrmMovHospedagemNovo.ListagemManuteno1Click(Sender: TObject);
begin
  inherited;
  try
    UClassApto.AbrirQueryRelatorioManutencao;
    if DMApto.fdqryREL_MANUTENCAO.RecordCount > 0 then
    begin
      DMApto.frxREL_MANUTENCAO.variables['vTituloRelatorio'] := QuotedStr('Listagem Apartamento em Manutenção');
      DMApto.frxREL_MANUTENCAO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMApto.frxREL_MANUTENCAO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMApto.frxREL_MANUTENCAO.ShowReport;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
  end;
end;

procedure TFrmMovHospedagemNovo.mniAlterarApartamentoManuteno1Click(
  Sender: TObject);
begin
  inherited;
  if DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger <= 0 then
    Exit;

  if DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = STATUS_OCUPADO then
  begin
    if MessageDlg('Tem certeza que deseja liberar o apartamento para manutenção?',
                  mtConfirmation, mbYesNo, 0) = mrYes then
    begin
      UClassHospedagem.AtualizarStatusAptoManutencao(
        DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger);

      ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
      ParametroAbertura.pData01    := edtData.Date;
      ParametroAbertura.pData02    := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_HORA_FEC_CX.AsDateTime;

      FrmManHospedagem := TFrmManHospedagem.Create(Self, ACAO_ALTERAR, ParametroAbertura);
      try
        UClassHospedagem.IniciarCadastro(ACAO_ALTERAR, ParametroAbertura);
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString := STATUS_FINALIZADO;
        UClassHospedagem.FinalizarCadastro('CON', ACAO_ALTERAR);
      finally
        FreeAndNil(FrmManHospedagem);
      end;
    end;
  end;

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
end;

procedure TFrmMovHospedagemNovo.mniAlterarRecebimento1Click(Sender: TObject);
begin
  inherited;
  if not HospedagemSelecionada('Não existe hospedagem para informar saída. Verifique!') then
    Exit;

  if DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = STATUS_RESERVADO then
  begin
    MessageDlg('Apartamento está Reservado não tem hospedagem para informar Saída. Verifique!',
               mtInformation, [mbOK], 0);
    Exit;
  end;

  if DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency >= 0 then
  begin
    if Assigned(FrmManLiberacaoSenha) then
      Exit;

    Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
    try
      if FrmManLiberacaoSenha.ShowModal <> mrOk then
      begin
        MessageDlg('Saída já informada e valor completamente recebido. Verifique',
                   mtInformation, [mbOK], 0);
        Exit;
      end;
    finally
      FreeAndNil(FrmManLiberacaoSenha);
    end;
  end;

  ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
  ParametroAbertura.pData01    := edtData.Date;
  ParametroAbertura.pData02    := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_OUT.AsDateTime;

  FrmManHospedagem := TFrmManHospedagem.Create(Self, ACAO_SAIDA, ParametroAbertura);
  try
    FrmManHospedagem.ShowModal;
  finally
    FreeAndNil(FrmManHospedagem);
  end;

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
  cxgrdPagamentos.SetFocus;
end;

procedure TFrmMovHospedagemNovo.mntmConfiguraes1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManHospedagemConf, FrmManHospedagemConf);
  try
    FrmManHospedagemConf.ShowModal;
  finally
    FreeAndNil(FrmManHospedagemConf);
  end;

  UClassHospedagem.AbrirQueryConfig;
  UClassHospedagem.AbrirQueryListaBloco;

  if DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_ATUA_PREV_SAIDA.AsString = 'S' then
    UClassHospedagem.AtualizarPrevisaoSaida;
end;

procedure TFrmMovHospedagemNovo.tmrAberturaTimer(Sender: TObject);
begin
  inherited;
  tmrAbertura.Enabled := False;

  //rolCalendario.Collapse;

  // Guarda Sql Query
  SqlPadrao := DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Text;

  // Abrir as Queries que apresentam os dados nos GRIDs
  UClassHospedagem.AbrirQueryLista;
  UClassHospedagem.AbrirQueryListaApto;
  UClassHospedagem.AbrirQueryListaBloco;
  UClassHospedagem.AbrirQueryConfig;

  // Valida configuração mínima do módulo de hospedagem
  if DMHospedagem.fdqryTB_HOSP_CONFIG.RecordCount = 0 then
  begin
    MessageDlg('Favor efetuar a configuração para hospedagem.', mtInformation, [mbOK], 0);
    mntmConfiguraes1Click(Self);
  end
  else
  if DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_HORA_FEC_CX.AsDateTime <= 0 then
  begin
    MessageDlg('Favor efetuar a configuração para o horário do fechamento de caixa.',
               mtInformation, [mbOK], 0);
    mntmConfiguraes1Click(Self);
  end;

  FMostrarTudo := MOSTRAR_TUDO_NAO;
  pnlTitulo.Enabled := False;

  cxGrid1.SetFocus;

  Filtrar(FMostrarTudo, '', DMHospedagem.fdqryLISTA_BLOCOAP_BLOCO.AsInteger);

  Self.WindowState := wsMaximized;

  VerificaInicioDia(False);
end;

{ Verificação de início do dia / caixa }

procedure TFrmMovHospedagemNovo.VerificaInicioDia(pVerifica: Boolean);
var
  vTimeNow, vDtFechar: TDateTime;
  vDiferencaHoras: Integer;
begin
  // Verifico se posso iniciar o dia
  if DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_ATUA_PREV_SAIDA.AsString = 'S' then
    UClassHospedagem.AtualizarPrevisaoSaida;

  FCaixaAberto := False;

  // Libera instância anterior antes de criar nova
  FreeAndNil(FDiaIniciado);
  FDiaIniciado := UClassHospedagem.VerificaSeDiaIniciado(
    DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger);

  vTimeNow := getDate + GetTime;
  vDtFechar := FDiaIniciado.DtCaixa +
               DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_HORA_FEC_CX.AsDateTime;
  vDiferencaHoras := HoursBetween(vTimeNow, vDtFechar);

  if vDiferencaHoras >= 24 then
  begin
    if MessageDlg('O caixa não foi fechado. Deseja fechar?',
                  mtConfirmation, mbYesNo, 0) = mrYes then
    begin
      AbrirFormularioManutencaoFecCx;
      FCaixaAberto := True;
    end;
  end
  else
  begin
    if pVerifica then
      MessageDlg('Caixa do dia já está aberto.', mtInformation, [mbOK], 0);
    FCaixaAberto := True;
  end;

  btnSaida.Enabled := FCaixaAberto;
end;

end.
