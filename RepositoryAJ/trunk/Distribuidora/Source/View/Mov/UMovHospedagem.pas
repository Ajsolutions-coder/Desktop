unit UMovHospedagem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, UDMHospedagem, UDMBase, cxImageComboBox,
  dxGDIPlusClasses, Vcl.ComCtrls, cxGridBandedTableView, cxSchedulerStorage,
  cxSchedulerCustomControls, cxSchedulerDateNavigator, cxContainer,
  cxDateNavigator, JvExExtCtrls, JvExtComponent, JvRollOut, cxTextEdit,
  Vcl.Mask, JvExMask, JvToolEdit, UClassGlobal, cxCalendar, cxCheckBox,
  UClassHospedagem, DateUtils, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, UMovPadrao,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxMaskEdit,
  cxDropDownEdit;

type
  TFrmMovHospedagem = class(TFrmCadPadrao)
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
    rolCalendario: TJvRollOut;
    cxgrdCadastroDBTableView1STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1HOS_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TAP_ABREV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AP_ID: TcxGridDBColumn;
    cxdtnvgtrCalendario: TcxDateNavigator;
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
    btnConfiguracao: TBitBtn;
    cxgrdCadastroDBTableView1HOS_CAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CAX_DESCRICAO: TcxGridDBColumn;
    N1: TMenuItem;
    AlterarStatusApartamento1: TMenuItem;
    ListagemdeReserva1: TMenuItem;
    ListagemManuteno1: TMenuItem;
    GroupBox1: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    gridItensDBTableViewCadastroDBTableView1AP_STATUS: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1AP_DESCRICAO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    gridItensDBTableViewCadastroDBTableView1AP_SITUACAO: TcxGridDBColumn;
    ImprimirFichaHspede1: TMenuItem;
    cxgrdValoresCapa: TcxGrid;
    cxgrdbtblvwValoresCapa: TcxGridDBTableView;
    gridItensDBTableViewValoresHOSV_DATA_VALOR: TcxGridDBColumn;
    gridItensDBTableViewValoresHOSV_QTDE_HOSPEDE: TcxGridDBColumn;
    gridItensDBTableViewValoresHOSV_NOVO_VALOR: TcxGridDBColumn;
    cxGridBandedTableView2: TcxGridBandedTableView;
    cxgrdlvlValoresCapa: TcxGridLevel;
    gridItensDBTableView1CadastroDBTableView1HOS_PLACA: TcxGridDBColumn;
    AbriroCaixa1: TMenuItem;
    mniAlterarApartamentoManuteno1: TMenuItem;
    mniN2: TMenuItem;
    mniAlterarRecebimento1: TMenuItem;
    statPrincipal: TStatusBar;
    tmrAtualizar: TTimer;
    lbl1: TLabel;
    Label2: TLabel;
    edtData: TJvDateEdit;
    edtApto: TcxTextEdit;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    lbl7: TLabel;
    pnl1: TPanel;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Image1: TImage;
    Image2: TImage;
    Label4: TLabel;
    Image3: TImage;
    Label5: TLabel;
    Image4: TImage;
    Label6: TLabel;
    Image5: TImage;
    Label7: TLabel;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Image6: TImage;
    Image7: TImage;
    Label8: TLabel;
    Image8: TImage;
    Label9: TLabel;
    pgcDetalhe: TPageControl;
    tsReservas: TTabSheet;
    Panel1: TPanel;
    cxGrid1: TcxGrid;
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
    cxGridLevel1: TcxGridLevel;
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
    cxGridLevel2: TcxGridLevel;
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
    procedure btnFiltrarHospedagemClick(Sender: TObject);
    procedure edtDataEnter(Sender: TObject);
    procedure edtDataExit(Sender: TObject);
    procedure edtAptoEnter(Sender: TObject);
    procedure edtAptoExit(Sender: TObject);
    procedure ImprimirFichaHspede1Click(Sender: TObject);
    procedure AbriroCaixa1Click(Sender: TObject);
    procedure mniAlterarApartamentoManuteno1Click(Sender: TObject);
    procedure mniAlterarRecebimento1Click(Sender: TObject);
    procedure tmrAtualizarTimer(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioManutencaoFecCx();
    procedure AbrirTrocaQuarto();
    procedure Filtrar(pMostrarTudo: string);
    procedure VerificaInicioDia(pVerifica: Boolean);
    procedure ZerarTempo();

  public
    { Public declarations }
  end;

var
  FrmMovHospedagem: TFrmMovHospedagem;
  vMostrarTudo, vAptofiltro: string;
  vDataFiltro: TDate;
  vDiaIniciado: TIniciarDia;
  vCaixaAberto: Boolean;
  vTimePreparacao: TDateTime;

implementation

uses
  UManHospedagem, UFtrHospedagem,
  UManTrocaApto, UManHospedagemConf, UManApto, URelListagemReserva, UDMTipoApto, UClassTipoApto, UDMApto,
  UClassApto, URelOpcaoHospedagem, URelFichaHospedagem, UManFechamentoCxHotel, UManLiberacaoSenha;

{$R *.dfm}

procedure TFrmMovHospedagem.AbrirFormularioManutencao;
begin
  //Verifico se é pra fechar o caixa
  VerificaInicioDia(False);

  if (DMHospedagem.fdqryLISTA_HOSPEDAGEM.RecordCount = 0) and (vAcaoManutencao <> 'I') and (vAcaoManutencao <> 'G') then
    Exit;
  if (vAcaoManutencao = 'I') and (edtData.Date <> getDate) then
  begin
    if (MessageDlg('Atenção, você está prestes a reservar o Apartamento para uma data diferente da Atual.' + sLineBreak + 'Tem certeza que deseja fazer a reserva para data: ' + DateToStr(edtData.Date), mtConfirmation, mbYesNo, 0) <> MrYes ) then
      Exit;
  end;
  if (vAcaoManutencao = 'G') and (edtData.Date <> getDate) then
  begin
    if (MessageDlg('Atenção, você está prestes a indicar uma chegada ao apartamento em uma data diferente da Atual.' + sLineBreak + 'Tem certeza que deseja registrar a chegada na data: ' + DateToStr(edtData.Date), mtConfirmation, mbYesNo, 0) <> MrYes ) then
      Exit;
  end;
  if (vAcaoManutencao = 'I') and (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = 'R') then
  begin
    if (MessageDlg('Atenção, já existe reserva para esse apartamento nesse dia.' + sLineBreak + 'Tem certeza que deseja fazer a reserva para data: ' + DateToStr(edtData.Date), mtConfirmation, mbYesNo, 0) <> MrYes ) then
      Exit;
  end;
  if (vAcaoManutencao = 'I') and (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = 'O') then
  begin
    if (MessageDlg('Atenção, apartamento está ocupado nessa data.' + sLineBreak + 'Tem certeza que deseja fazer a reserva para data: ' + DateToStr(edtData.Date), mtConfirmation, mbYesNo, 0) <> MrYes ) then
      Exit;
  end;

  try
    ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
    ParametroAbertura.pData01 := edtData.Date;
    ParametroAbertura.pData02 := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_OUT.AsDateTime;
    FrmManHospedagem := TFrmManHospedagem.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManHospedagem.ShowModal;
  finally
    FrmManHospedagem.Release;
  end;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovHospedagem.AbrirFormularioManutencaoFecCx();
begin
  try
    try
      ParametroAbertura.pInteger02 := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger;
      ParametroAbertura.pData01 := getDate;
      FrmManFechamentoCxHotel := TFrmManFechamentoCxHotel.Create(Self, 'I', ParametroAbertura);
      FrmManFechamentoCxHotel.ShowModal;
    finally
      FrmManFechamentoCxHotel.Release;
    end;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovHospedagem.AbriroCaixa1Click(Sender: TObject);
begin
  inherited;
  VerificaInicioDia(True);
end;

procedure TFrmMovHospedagem.AbrirTrocaQuarto;
begin
  try
    ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
    frmManTrocaApto := TfrmManTrocaApto.Create(Self, 'T', ParametroAbertura);
    frmManTrocaApto.ShowModal;
  finally
    frmManTrocaApto.Release;
  end;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovHospedagem.AlterarStatusApartamento1Click(Sender: TObject);
begin
  inherited;
  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger > 0) then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger;
    FrmManApto := TFrmManApto.Create(Self, 'A', ParametroAbertura);
    FrmManApto.ShowModal;
  finally
    FrmManApto.Release;
  end;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
end;

procedure TFrmMovHospedagem.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger > 0) then
  begin
    MessageDlg('Não existe hospedagem pra ser alterada. Verifique!', mtConfirmation, [mbOK], 0);
    exit;
  end;

  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMSTATUS.AsString <> 'F') then
  begin
    MessageDlg('Hospedagem finalizada! Não pode ser alterada.', mtInformation, [mbOK], 0);
    exit;
  end;

  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger > 0) then
  begin
    MessageDlg('Não existe hospedagem para Cancelar. Verifique!', mtConfirmation, [mbOK], 0);
    exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagem.btnChegadaClick(Sender: TObject);
var
  vApto: TApto;
begin
  inherited;
  if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = 'F') then
  begin
    MessageDlg('Hospedagem já Finalizada. Verifique!', mtInformation, [mbOK], 0);
    exit;
  end;
  vApto := UClassApto.RetornaDadosApto(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger);
  try
    if ((vApto.PAptoStatus = 'O') and (DMHospedagem.fdqryLISTA_HOSPEDAGEM_PERIODOHOS_DT_CHEGADA.AsDateTime > 0)) then
    begin
       MessageDlg('Apartamento esta OCUPADO. Não é possível registrar nova chegada - VERIFIQUE!', mtInformation, [mbOK], 0);
      exit;
    end;
    if (vApto.PAptoStatus = 'M') then
    begin
       MessageDlg('Apartamento esta em MANUTENÇÃO. Não é possível registrar nova chegada - VERIFIQUE!', mtInformation, [mbOK], 0);
      exit;
    end;
  finally
    FreeAndNil(vApto);
  end;
  vAcaoManutencao := 'G';
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagem.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManHospedagemConf, FrmManHospedagemConf);
  try
    FrmManHospedagemConf.ShowModal;
  finally
    FreeAndNil(FrmManHospedagemConf);
  end;
  UClassHospedagem.AbrirQueryConfig;

  if (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_ATUA_PREV_SAIDA.AsString = 'S') then
    UClassHospedagem.AtualizarPrevisaoSaida;

  if (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    tmrAtualizar.Enabled := True;
    statPrincipal.Visible := True;
    ZerarTempo;
  end
  else
    statPrincipal.Visible := True;
end;

procedure TFrmMovHospedagem.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagem.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  if vMostrarTudo = 'N' then
    vMostrarTudo := 'S'
  else
    vMostrarTudo := 'N';

  Filtrar(vMostrarTudo);
end;

procedure TFrmMovHospedagem.btnFiltrarHospedagemClick(Sender: TObject);
begin
  inherited;
  if vMostrarTudo = 'N' then
    vMostrarTudo := 'S'
  else
    vMostrarTudo := 'N';

  Filtrar(vMostrarTudo);
end;

procedure TFrmMovHospedagem.btnImprimirClick(Sender: TObject);
begin
  inherited;
  UClassHospedagem.ImprimirResumoHospedagem;
end;

procedure TFrmMovHospedagem.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagem.btnSaidaClick(Sender: TObject);
begin
  inherited;
  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger > 0) then
  begin
    MessageDlg('Não existe hospedagem para informar saída. Verifique!', mtInformation, [mbOK], 0);
    exit;
  end;
  if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = 'R') then
  begin
    MessageDlg('Apartamento está Reservado não tem hospedagem para informar Saída. Verifique!', mtConfirmation, [mbOK], 0);
    exit;
  end;
//  if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency >= 0) then
//  begin
//    MessageDlg('Saída já informada e valor completamente recebido. Verifique', mtInformation, [mbOK], 0);
//    exit;
//  end;
  vAcaoManutencao := 'F';
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagem.btnTrocarQuartoClick(Sender: TObject);
begin
  inherited;
  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger > 0) then
  begin
    MessageDlg('Não existe hospedagem para Trocar Apartamento. Verifique!', mtConfirmation, [mbOK], 0);
    exit;
  end;
  if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = 'F') then
  begin
    MessageDlg('Hospedagem já Finalizada. Verifique!', mtConfirmation, [mbOK], 0);
    exit;
  end;
  AbrirTrocaQuarto;
end;

procedure TFrmMovHospedagem.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger > 0) then
  begin
    MessageDlg('Apartamento está Livre não tem hospedagem para Visualizar.', mtConfirmation, [mbOK], 0);
    exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovHospedagem.cxdtnvgtrCalendarioClick(Sender: TObject);
begin
  inherited;
  edtData.Date := cxdtnvgtrCalendario.Date;
end;

procedure TFrmMovHospedagem.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;

  btnExcluir.Enabled := DMHospedagem.fdqryLISTA_HOSPEDAGEMSTATUS.AsString = 'R';

  mniAlterarRecebimento1.Enabled := DMHospedagem.fdqryLISTA_HOSPEDAGEMSTATUS.AsString = 'F';

  ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
  UClassHospedagem.AbrirListaHospede(ParametroAbertura);
  DMHospedagem.fdqryLISTA_HOSP_HOSPEDE.Refresh;

  UClassHospedagem.AbrirListaProdutos(ParametroAbertura);
  DMHospedagem.fdqryLISTA_HOSP_PRODUTO.Refresh;

  UClassHospedagem.AbrirQueryListaValores(ParametroAbertura);
  DMHospedagem.fdqryLISTA_HOSP_VALORES.Refresh;

  UClassHospedagem.AbrirQueryHistorico(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_CLIENTE.AsInteger);
  DMHospedagem.fdqryLISTA_HISTORICO.Refresh;

  ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger;
  UClassHospedagem.AbrirListaDatasReservadas(ParametroAbertura);
  DMHospedagem.fdqryLISTA_RESERVADO.Refresh;
end;

procedure TFrmMovHospedagem.edtAptoEnter(Sender: TObject);
begin
  inherited;
  vAptofiltro := edtApto.Text;
end;

procedure TFrmMovHospedagem.edtAptoExit(Sender: TObject);
begin
  inherited;
  if (vAptofiltro <> edtApto.Text) then
    vMostrarTudo := 'S';
end;

procedure TFrmMovHospedagem.edtDataEnter(Sender: TObject);
begin
  inherited;
  vDataFiltro := edtData.Date;
end;

procedure TFrmMovHospedagem.edtDataExit(Sender: TObject);
begin
  inherited;
  if (vDataFiltro <> edtData.Date) then
    vMostrarTudo := 'S';
end;

procedure TFrmMovHospedagem.Filtrar(pMostrarTudo: string);
var
  vFiltrarTodos: string;
begin
  try
    cxdtnvgtrCalendario.Date := edtData.Date;

    UClassHospedagem.FiltrarQuery(Trim(edtApto.Text), EmptyStr, edtData.Date, pMostrarTudo);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovHospedagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassHospedagem.FecharQueryLista();
  UClassHospedagem.FecharQueryListaApto();
  DMHospedagem.fdqryTB_HOSP_CONFIG.Close;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Text := SqlPadrao;
  FreeAndNil(vDiaIniciado);
end;

procedure TFrmMovHospedagem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_F5) and (btnTrocarQuarto.Enabled = True)) then
  begin
    Key := VK_SHIFT;
    btnTrocarQuartoClick(Self);
  end
  else
  if ((Key = VK_F7) and (btnChegada.Enabled = True)) then
  begin
    Key := VK_SHIFT;
    btnChegadaClick(Self);
  end
  else
  if ((Key = VK_F9) and (btnSaida.Enabled = True)) then
  begin
    Key := VK_SHIFT;
    btnSaidaClick(Self);
  end;
end;

procedure TFrmMovHospedagem.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Hospedagem';
  inherited;
  //rolCalendario.Collapse;
  // Guarda Sql Query
  SqlPadrao := DMHospedagem.fdqryLISTA_HOSPEDAGEM.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassHospedagem.AbrirQueryLista();
  UClassHospedagem.AbrirQueryListaApto();

  UClassHospedagem.AbrirQueryConfig;
  if ((DMHospedagem.fdqryTB_HOSP_CONFIG.RecordCount = 0) or not(DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_HORA_FEC_CX.AsDateTime > 0)) then
  begin
    if (DMHospedagem.fdqryTB_HOSP_CONFIG.RecordCount = 0) then
    begin
      MessageDlg('Favor efetuar a configuração para hospedagem.', mtInformation, [mbOK], 0);
      btnConfiguraClick(Self);
    end
    else
    if not(DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_HORA_FEC_CX.AsDateTime > 0) then
    begin
      MessageDlg('Favor efetuar a configuração para o horário do fechamento de caixa.', mtInformation, [mbOK], 0);
      btnConfiguraClick(Self);
    end;
  end;

  cxgrdcadastro.SetFocus;
  Self.WindowState := wsMaximized;

  vMostrarTudo := 'N';

  VerificaInicioDia(False);

  if (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    statPrincipal.Visible := True;
    ZerarTempo;
  end;
end;

procedure TFrmMovHospedagem.ImprimirFichaHspede1Click(Sender: TObject);
var
  vImpArquivo: string;
begin
  inherited;
  vImpArquivo := EmptyStr;
  vImpArquivo := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_FICHA_HOSP.AsString;

  if (DMHospedagem.fdqryREL_FICHA_HOSP.RecordCount > 1) then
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

      UClassHospedagem.AbrirQueryRelFichaHospede(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger, 0, 'T');
      if (DMHospedagem.fdqryREL_FICHA_HOSP.RecordCount > 0) then
      begin
        DMHospedagem.frxREL_FICHA_HOSP.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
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

procedure TFrmMovHospedagem.ListagemdeReserva1Click(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TfrmRelListagemReserva, frmRelListagemReserva);
    frmRelListagemReserva.ShowModal;
  finally
    FreeAndNil(frmRelListagemReserva);
  end;
end;

procedure TFrmMovHospedagem.ListagemManuteno1Click(Sender: TObject);
begin
  inherited;
  try
    UClassApto.AbrirQueryRelatorioManutencao;
    if (DMApto.fdqryREL_MANUTENCAO.RecordCount > 0) then
    begin
        DMApto.frxREL_MANUTENCAO.variables['vTituloRelatorio'] := QuotedStr('Listagem Apartamento em Manutenção');
        DMApto.frxREL_MANUTENCAO.variables['vDescFiltros']     := QuotedStr(vFiltro);
        DMApto.frxREL_MANUTENCAO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMApto.frxREL_MANUTENCAO.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmMovHospedagem.mniAlterarApartamentoManuteno1Click(
  Sender: TObject);
begin
  inherited;
  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger > 0) then
    Exit;

  if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = 'O') then
  begin
    if (MessageDlg('Tem certeza que deseja liberar o apartamento para manutenção?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      UClassHospedagem.AtualizarStatusAptoManutencao(DMHospedagem.fdqryLISTA_HOSPEDAGEMAP_ID.AsInteger);

      ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
      ParametroAbertura.pData01 := edtData.Date;
      ParametroAbertura.pData02 := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_HORA_FEC_CX.AsDateTime;
      FrmManHospedagem := TFrmManHospedagem.Create(Self, 'A', ParametroAbertura);
      UClassHospedagem.IniciarCadastro('A', ParametroAbertura);
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_STATUS.AsString := 'F';
      UClassHospedagem.FinalizarCadastro('CON', 'A');
    end;
  end;

  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
end;

procedure TFrmMovHospedagem.mniAlterarRecebimento1Click(Sender: TObject);
begin
  inherited;
  if not(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger > 0) then
  begin
    MessageDlg('Não existe hospedagem para informar saída. Verifique!', mtInformation, [mbOK], 0);
    exit;
  end;
  if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_STATUS.AsString = 'R') then
  begin
    MessageDlg('Apartamento está Reservado não tem hospedagem para informar Saída. Verifique!', mtConfirmation, [mbOK], 0);
    exit;
  end;
  if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency >= 0) then
  begin
    if (Assigned(FrmManLiberacaoSenha)) then
      Exit;

    Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
    try
      if not(FrmManLiberacaoSenha.ShowModal = mrOk) then
      begin
        MessageDlg('Saída já informada e valor completamente recebido. Verifique', mtInformation, [mbOK], 0);
        exit;
      end;
    finally
      FreeAndNil(FrmManLiberacaoSenha);
    end;
  end;

  try
    ParametroAbertura.pInteger01 := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger;
    ParametroAbertura.pData01 := edtData.Date;
    ParametroAbertura.pData02 := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CHECK_OUT.AsDateTime;
    FrmManHospedagem := TFrmManHospedagem.Create(Self, 'F', ParametroAbertura);
    FrmManHospedagem.ShowModal;
  finally
    FrmManHospedagem.Release;
  end;
  DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
  DMHospedagem.fdqryLISTA_APTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovHospedagem.tmrAtualizarTimer(Sender: TObject);
begin
  inherited;
  //Mostra horas
  //statPrincipal.Panels[0].Text := 'Data: ' + DateToStr(getDate) + '  -  Hora: ' + TimeToStr(getNow);
  //Se atualização estiver configurado
  if (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    if (vTimePreparacao > STrToTime('00:00:00')) then
    begin
      vTimePreparacao := vTimePreparacao - StrToTime('00:00:01');
      statPrincipal.Panels[0].Text := 'Próxima atualização ' + TimeToStr(vTimePreparacao);
      if (TimeToStr(vTimePreparacao) = '00:00:00') then
      begin
        DMHospedagem.fdqryLISTA_HOSPEDAGEM.Refresh;
        ZerarTempo;
      end;
    end;
  end;
end;

procedure TFrmMovHospedagem.VerificaInicioDia(pVerifica: Boolean);
var
  vDataMovimento: TDate;
  vTimeCx, vTimeNow, vDtFechar: TDateTime;
  vDiferencaData: integer;
begin
  //Verifico se posso iniciar o dia

  if (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_ATUA_PREV_SAIDA.AsString = 'S') then
    UClassHospedagem.AtualizarPrevisaoSaida;

  vCaixaAberto := False;
  vDiaIniciado := UClassHospedagem.VerificaSeDiaIniciado(DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger);
  vTimeNow := getDate + GetTime;
  vDtFechar := vDiaIniciado.DtCaixa + DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_HORA_FEC_CX.AsDateTime;
  vDiferencaData := HoursBetween(vTimeNow, vDtFechar);

  if (vDiferencaData >= 24) then
  begin
    if (MessageDlg('O caixa não foi fechado. Deseja fechar?', mtConfirmation, mbYesNo, 0) = mrYes)
    then
    begin
      AbrirFormularioManutencaoFecCx;
      vCaixaAberto := True;
    end;
  end
  else
  begin
    if (pVerifica = True) then
      MessageDlg('Caixa do dia já está aberto.', mtInformation, [mbOK], 0);
    vCaixaAberto := True;
  end;

  if (vCaixaAberto = False) then
    btnSaida.Enabled := False
  else
    btnSaida.Enabled := True;
end;

procedure TFrmMovHospedagem.ZerarTempo;
begin
  vTimePreparacao := StrToTime('00:00:' + FormatFloat('00', DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_TEMPO_ATUALIZACAO.AsInteger));
end;

end.
