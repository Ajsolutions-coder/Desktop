unit UManContaBancaria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  dxPSPDFExportCore, dxPSPDFExport, cxGridExportLink, Winapi.ShellAPI,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvDBControls, JvBaseEdits, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit,
  Vcl.DBCtrls, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  Data.DB, cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, dxGDIPlusClasses,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, Vcl.Menus, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxCheckBox;

type
  TFrmManContaBancaria = class(TFrmManPadrao)
    grpMovimentacoes: TGroupBox;
    pnlMovimentacao: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1CBCM_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_AGENDADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_ID_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBCM_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnlControlesMov: TPanel;
    btnIncluirMov: TBitBtn;
    btnAlterarMov: TBitBtn;
    btnExcluirmov: TBitBtn;
    btnVisualizarmov: TBitBtn;
    grpLegendaCores: TGroupBox;
    lbl6: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    cxgrdbclmnCadastroDBTableView1FC_VALOR: TcxGridDBColumn;
    pnlCabecalho: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl7: TLabel;
    btnAlterarAgencia: TSpeedButton;
    btnIncluirAgencia: TSpeedButton;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    dbedtCBC_NUMERO_CONTA: TcxDBTextEdit;
    dbedtCBC_DT_ABERTURA: TJvDBDateEdit;
    dbcbbCBC_STATUS: TJvDBComboBox;
    dbedtCBC_TITULAR: TcxDBTextEdit;
    dbedtCBC_BANCO_AGENCIA: TJvDBComboEdit;
    dbedtCBC_BANCO: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    dbedtVALOR_SALDO: TJvDBCalcEdit;
    dbedtCBCM_DT_LANCAMENTO: TcxDBTextEdit;
    cxgrdbclmnCadastroDBTableView1CBCM_ID: TcxGridDBColumn;
    lbl11: TLabel;
    img7: TImage;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    Image1: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxGridDBColumn1: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbtblvwCadastroDBTableView1CBCM_COMPENSADO: TcxGridDBColumn;
    tsPlanoContas: TTabSheet;
    Panel1: TPanel;
    grpAVista: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    btnAlterarContaAtivo: TSpeedButton;
    SpeedButton8: TSpeedButton;
    Label20: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    dbedtCBC_PLANO_CONTAS: TcxDBTextEdit;
    dbedtCBC_PLANO_CONTAS_PADRAO: TJvDBCalcEdit;
    edtDescricaoConta: TcxTextEdit;
    dbedtCBC_CONTA_ATIVO: TJvDBComboEdit;
    edtCodigoConta: TcxTextEdit;
    Label5: TLabel;
    Label6: TLabel;
    btnAlterarContaDespesas: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Label7: TLabel;
    edtDescContaDesp: TcxTextEdit;
    dbedtCBC_CONTA_DESPESAS: TJvDBComboEdit;
    edtCodigoContaDesp: TcxTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    btnAlterarDescTitulos: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Label10: TLabel;
    edtDescContaDesc: TcxTextEdit;
    dbedtCBC_CONTA_DESCONTO: TJvDBComboEdit;
    edtCodContaDesc: TcxTextEdit;
    Label11: TLabel;
    Label12: TLabel;
    btnAlterarContaBoletos: TSpeedButton;
    SpeedButton6: TSpeedButton;
    Label13: TLabel;
    edtDescContaBoletos: TcxTextEdit;
    dbedtCBC_CONTA_BOLETOS: TJvDBComboEdit;
    edtCodigoContaBoletos: TcxTextEdit;
    dbedtCBC_ULTIMO_CHEQUE: TcxDBTextEdit;
    Label14: TLabel;
    dbedtCBC_VALOR_CHEQUE: TJvDBCalcEdit;
    Label15: TLabel;
    Panel2: TPanel;
    Label16: TLabel;
    Label17: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    cbbStatus: TJvComboBox;
    Label21: TLabel;
    cbbTipoData: TJvComboBox;
    Label22: TLabel;
    Label23: TLabel;
    edtValorPeriodo: TJvCalcEdit;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    pmOpcoes: TPopupMenu;
    Exportar1: TMenuItem;
    ImprimirDados: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    Label24: TLabel;
    edtSaldoAnterior: TJvCalcEdit;
    chckCBC_SISTEMA: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAlterarAgenciaClick(Sender: TObject);
    procedure btnIncluirAgenciaClick(Sender: TObject);
    procedure btnIncluirMovClick(Sender: TObject);
    procedure btnAlterarMovClick(Sender: TObject);
    procedure btnVisualizarmovClick(Sender: TObject);
    procedure btnExcluirmovClick(Sender: TObject);
    procedure dbedtCBC_BANCO_AGENCIAButtonClick(Sender: TObject);
    procedure dbedtCBC_BANCO_AGENCIAChange(Sender: TObject);
    procedure dbedtCBC_BANCO_AGENCIAExit(Sender: TObject);
    procedure dbedtCBC_BANCO_AGENCIAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvwCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtCBC_CONTA_ATIVOButtonClick(Sender: TObject);
    procedure dbedtCBC_CONTA_ATIVOExit(Sender: TObject);
    procedure btnAlterarContaAtivoClick(Sender: TObject);
    procedure SpeedButton8Click(Sender: TObject);
    procedure dbedtCBC_CONTA_DESPESASExit(Sender: TObject);
    procedure dbedtCBC_CONTA_DESCONTOExit(Sender: TObject);
    procedure dbedtCBC_CONTA_DESPESASButtonClick(Sender: TObject);
    procedure dbedtCBC_CONTA_DESCONTOButtonClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure btnAlterarContaDespesasClick(Sender: TObject);
    procedure btnAlterarDescTitulosClick(Sender: TObject);
    procedure dbedtCBC_CONTA_BOLETOSExit(Sender: TObject);
    procedure dbedtCBC_CONTA_BOLETOSButtonClick(Sender: TObject);
    procedure btnAlterarContaBoletosClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosAgencia();
    procedure CarregarDadosPlanoConta();
    procedure CarregarDadosPlanoContaDesp();
    procedure CarregarDadosPlanoContaDesc();
    procedure CarregarDadosPlanoContaBoleto();
    procedure AjustarControlesTela;
    procedure AbrirTelaManutencaoMov();
  public
    { Public declarations }
  end;

var
  FrmManContaBancaria: TFrmManContaBancaria;
  vAcaoMov: string;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMContaBancaria, UClassGlobal, UClassContaBancaria, UClassAgencia,
  UManMovimentoContaBancaria, UManAgencia, UntPesquisar, UDMBase,
  UClassAuditoria, UDMAuditoria, UClassPlanoContas, UDMPlanoContas,
  UManPlanoContas;

{ TFrmManContaBancaria }

procedure TFrmManContaBancaria.AbrirTelaManutencaoMov;
var
  vAberturaMov: TParametro;
begin
  if (Acao = 'I') then
  begin
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA.State in [dsEdit, dsInsert]) then
      DMContaBancaria.fdqryTB_CONTA_BANCARIA.Post;
    if (DMContaBancaria.fdtrnsContaBancaria.Active) then
      DMContaBancaria.fdtrnsContaBancaria.CommitRetaining;

    ParametroAbertura.pString01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString;
    ParametroAbertura.pString02 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
    ParametroAbertura.pString03 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;

    ParametroAbertura.pInteger03 :=  0;
    ParametroAbertura.pInteger04 :=  0;
    ParametroAbertura.pInteger05 :=  0;

    UClassContaBancaria.AbrirQuery(ParametroAbertura);
    DMContaBancaria.fdqryTB_CONTA_BANCARIA.Edit;
  end;

  if (DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0) and (vAcaoMov <> 'I') then
    Exit;
  try
    vAberturaMov.pInteger01 := DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
    vAberturaMov.pString01  := 'MANUAL';
    vAberturaMov.pString02  := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString;
    vAberturaMov.pString03  := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
    vAberturaMov.pString04  := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
    vAberturaMov.pInteger02 :=  0;
    vAberturaMov.pInteger03 :=  0;
    vAberturaMov.pInteger04 :=  0;
    vAberturaMov.pInteger05 :=  0;

    FrmManMovimentoContaBancaria := TFrmManMovimentoContaBancaria.Create(Self, vAcaoMov, vAberturaMov);
    FrmManMovimentoContaBancaria.ShowModal;
  finally
    FrmManMovimentoContaBancaria.Release;
  end;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.Refresh;
  if (vAcaoMov <> 'V') then
  begin
    DMContaBancaria.fdqryTB_CONTA_BANCARIA.Refresh;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA.Edit;
  end;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmManContaBancaria.AjustarControlesTela;
begin
  CarregarDadosAgencia;
  CarregarDadosPlanoConta;
  CarregarDadosPlanoContaDesp;
  CarregarDadosPlanoContaDesc;
  CarregarDadosPlanoContaBoleto;
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlCabecalho.Enabled  := (Acao = 'I') or (Acao = 'A');
  btnIncluirMov.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarMov.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirmov.Enabled := (Acao = 'I') or (Acao = 'A');
  btnCancelar.Visible :=  (Acao = 'I') or (Acao = 'E');
  btnCancelar.Enabled := btnCancelar.Visible;

  dbedtCBC_NUMERO_CONTA.Enabled  := (DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0);
  dbedtCBC_BANCO_AGENCIA.Enabled := (DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0);

  btnExcluirmov.Enabled := (DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');

  if ((Acao = 'I') and (dbedtCBC_NUMERO_CONTA.Enabled)) then
    dbedtCBC_NUMERO_CONTA.SetFocus
  else
    cxgrdCadastro.SetFocus;
end;

procedure TFrmManContaBancaria.btnAlterarAgenciaClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  CarregarDadosAgencia;
  if ((DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString = EmptyStr)
      or (DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString = EmptyStr)) then
    Exit;
  vAberturaBanco.pString01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString;
  vAberturaBanco.pString02 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
  try
    FrmManAgencia := TFrmManAgencia.Create(Self, 'A', vAberturaBanco);
    FrmManAgencia.ShowModal;
  finally
    FrmManAgencia.Release;
  end;
end;

procedure TFrmManContaBancaria.btnAlterarMovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'A';
  AbrirTelaManutencaoMov;
end;

procedure TFrmManContaBancaria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Conta Bancária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassContaBancaria.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Conta Bancária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassContaBancaria.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.btnExcluirmovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'E';
  AbrirTelaManutencaoMov;
end;

procedure TFrmManContaBancaria.btnFiltrarClick(Sender: TObject);
var
  vStatus, vTipoData: string;
begin
  inherited;
  try
    if (edtDataFinal.Date < edtDataInicial.Date) then
      raise Exception.Create('Data Final não pode ser menor que Data inicial - VERIFIQUE!');

    case cbbStatus.ItemIndex of
      0: vStatus := EmptyStr;
      1: vStatus := 'P';
      2: vStatus := 'A';
      3: vStatus := 'C';
    end;

    case cbbTipoData.ItemIndex of
      0: vTipoData := 'E';
      1: vTipoData := 'P';
      2: vTipoData := 'A';
    end;

    ParametroAbertura.pString01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString;
    ParametroAbertura.pString02 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
    ParametroAbertura.pString03 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
    UClassContaBancaria.FiltrarQueryMov(ParametroAbertura, vStatus, vTipoData, edtDataInicial.Date, edtDataFinal.Date);

    edtValorPeriodo.Value := UClassContaBancaria.RetornarSaldoConta(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString,
                                                                    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString,
                                                                    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString,
                                                                    edtDataFinal.Date);
    edtSaldoAnterior.Value := UClassContaBancaria.RetornarSaldoConta(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString,
                                                                    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString,
                                                                    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString,
                                                                    (edtDataInicial.Date - 1));

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.btnIncluirAgenciaClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pString01 := EmptyStr;
  try
    FrmManAgencia := TFrmManAgencia.Create(Self, 'I', vAberturaBanco);
    FrmManAgencia.ShowModal;
  finally
    FrmManAgencia.Release;
  end;
end;

procedure TFrmManContaBancaria.btnIncluirMovClick(Sender: TObject);
begin
  inherited;
  try
    vAcaoMov := 'I';
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    AbrirTelaManutencaoMov;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.btnVisualizarmovClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'V';
  AbrirTelaManutencaoMov;
end;

procedure TFrmManContaBancaria.CarregarDadosAgencia;
Var
  vAgencia: TAgencia;
begin
  edtNomeBanco.Text := EmptyStr;
  // Se agencia em branco não pesquisa
  if (dbedtCBC_BANCO_AGENCIA.Text = EmptyStr) then
    exit;
  // Carrega Agencia
  vAgencia := UClassAgencia.RetornarDadosAgencia(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString, dbedtCBC_BANCO_AGENCIA.Text);
  try
    if (vAgencia.BcaCodigoAgencia <> EmptyStr) then
    begin
      edtNomeBanco.Text := vAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString         := vAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString := vAgencia.BcaCodigoAgencia;
      end;
    end
    else
    begin
      MessageDlg('Não existe Agência Bancária Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.Clear;
      dbedtCBC_TITULAR.SetFocus;
    end;
  finally
    FreeAndNil(vAgencia);
  end;
end;

procedure TFrmManContaBancaria.CarregarDadosPlanoConta;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoConta.Clear;
  edtDescricaoConta.Clear;
  if not(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        pgcManutencao.ActivePage := tsPlanoContas;
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.Clear;
        Exit;
      end;
      if (vPlanoContas.pTipoConta <> 'A') then
      begin
        MessageDlg('Contas deve ser do Tipo ATIVO, verifique!', mtWarning, [mbOk], 0);
        pgcManutencao.ActivePage := tsPlanoContas;
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.Clear;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.Clear;
          pgcManutencao.ActivePage := tsPlanoContas;
          dbedtCBC_CONTA_ATIVO.SetFocus;
        Exit;
      end;
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoConta.Text  := vPlanoContas.pCodigo;
    edtDescricaoConta.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManContaBancaria.CarregarDadosPlanoContaBoleto;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoContaBoletos.Clear;
  edtDescContaBoletos.Clear;
  if not(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_BOLETOS.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_BOLETOS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_BOLETOS.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_BOLETOS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTipoConta <> 'A') then
      begin
        MessageDlg('Contas deve ser do Tipo ATIVO, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_BOLETOS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_BOLETOS.SetFocus;
        Exit;
      end;
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_BOLETOS.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoContaBoletos.Text  := vPlanoContas.pCodigo;
    edtDescContaBoletos.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManContaBancaria.CarregarDadosPlanoContaDesc;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDesc.Clear;
  edtDescContaDesc.Clear;
  if not(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_DESCONTO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTipoConta <> 'P') then
      begin
        MessageDlg('Contas deve ser do Tipo PASSIVO, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_DESCONTO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_DESCONTO.SetFocus;
        Exit;
      end;
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDesc.Text  := vPlanoContas.pCodigo;
    edtDescContaDesc.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManContaBancaria.CarregarDadosPlanoContaDesp;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoContaDesp.Clear;
  edtDescContaDesp.Clear;
  if not(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_DESPESAS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTipoConta <> 'D') then
      begin
        MessageDlg('Contas deve ser do Tipo ATIVO, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_DESPESAS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.Clear;
        pgcManutencao.ActivePage := tsPlanoContas;
        dbedtCBC_CONTA_DESPESAS.SetFocus;
        Exit;
      end;
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoContaDesp.Text  := vPlanoContas.pCodigo;
    edtDescContaDesp.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManContaBancaria.cxgrdbtblvwCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnExcluirmov.Enabled := (DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');
end;

procedure TFrmManContaBancaria.dbedtCBC_BANCO_AGENCIAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassAgencia.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Agência Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString := UClassAgencia.RetornarQueryPesquisa.FieldByName('bca_codigo_agencia').AsString;
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString := UClassAgencia.RetornarQueryPesquisa.FieldByName('bca_codigo_banco').AsString;
        CarregarDadosAgencia;
        dbedtCBC_BANCO_AGENCIA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassAgencia.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_BANCO_AGENCIAChange(Sender: TObject);
begin
  inherited;
  if (DMContaBancaria.fdqryTB_CONTA_BANCARIA.State in [dsEdit, dsInsert]) then
  begin
    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.Clear;
    edtNomeBanco.Clear;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_BANCO_AGENCIAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosAgencia;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_BANCO_AGENCIAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCBC_BANCO_AGENCIA.Text = EmptyStr)) then
    dbedtCBC_BANCO_AGENCIAButtonClick(self);
end;

procedure TFrmManContaBancaria.dbedtCBC_CONTA_ATIVOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('A', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoConta;
      dbedtCBC_CONTA_ATIVO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_CONTA_ATIVOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoConta;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_CONTA_BOLETOSButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('A', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_BOLETOS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContaBoleto;
      dbedtCBC_CONTA_BOLETOS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_CONTA_BOLETOSExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContaBoleto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_CONTA_DESCONTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('P', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContaDesc;
      dbedtCBC_CONTA_DESCONTO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_CONTA_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContaDesc;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_CONTA_DESPESASButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('D', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContaDesp;
      dbedtCBC_CONTA_DESPESAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManContaBancaria.dbedtCBC_CONTA_DESPESASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContaDesp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwCadastroDBTableView1.DataController.Groups.FullExpand;
  cxgrdbtblvwCadastroDBTableView1.ViewData.Expand(True);
end;

procedure TFrmManContaBancaria.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML('Movimentação bancária: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString + '.html', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar('Movimentação bancária: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManContaBancaria.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Movimentação bancária: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString + '.xls', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar('Movimentação Bancária: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManContaBancaria.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('Movimentação Bancária: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString + '.txt', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar('Movimentação Bancária: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManContaBancaria.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwCadastroDBTableView1.DataController.Groups.FullCollapse;
  cxgrdbtblvwCadastroDBTableView1.ViewData.Collapse(True);
end;

procedure TFrmManContaBancaria.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManContaBancaria.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F4) and (btnVisualizarmov.Enabled) then
      btnVisualizarmov.Click
    else
    if (Key = VK_F2) and (btnIncluirMov.Enabled) then
      btnIncluirMov.Click
    else
    if (Key = VK_F3) and (btnAlterarMov.Enabled) then
      btnAlterarMov.Click
    else
    if (Key = VK_F10) and (btnExcluirMov.Enabled) then
      btnExcluirMov.Click;
  end;
end;

procedure TFrmManContaBancaria.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Conta_Bancaria';
  inherited;
  // Abrir layout Grade Salva
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdbtblvwCadastroDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  //.......................................................................................................................
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CONTA_BANCARIA', 'cbc_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
  try
    UClassContaBancaria.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);

    end;
  end;
end;

procedure TFrmManContaBancaria.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := 'Cobranca: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := 'Movimentações Bancárias: ' + DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManContaBancaria.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CONTA_BANCARIA', DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_NUMERO_CONTA.AsString, DMContaBancaria.fdtrnsContaBancaria, False);
  end;
end;

procedure TFrmManContaBancaria.RestaurarGradeDefault1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManContaBancaria.btnAlterarContaDespesasClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESPESAS.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtCBC_CONTA_DESPESAS.SetFocus;
  end;
end;

procedure TFrmManContaBancaria.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdbtblvwCadastroDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManContaBancaria.SpeedButton2Click(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

procedure TFrmManContaBancaria.btnAlterarDescTitulosClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_DESCONTO.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtCBC_CONTA_DESCONTO.SetFocus;
  end;
end;

procedure TFrmManContaBancaria.SpeedButton4Click(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

procedure TFrmManContaBancaria.btnAlterarContaAtivoClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_ATIVO.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtCBC_CONTA_ATIVO.SetFocus;
  end;
end;

procedure TFrmManContaBancaria.btnAlterarContaBoletosClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_BOLETOS.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_CONTA_BOLETOS.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtCBC_CONTA_BOLETOS.SetFocus;
  end;
end;

procedure TFrmManContaBancaria.SpeedButton8Click(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

function TFrmManContaBancaria.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO CONTA', dbedtCBC_NUMERO_CONTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_NUMERO_CONTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO AGÊNCIA', dbedtCBC_BANCO_AGENCIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_BANCO_AGENCIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO BANCO', dbedtCBC_BANCO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TITULAR', dbedtCBC_TITULAR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_TITULAR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
