unit UMovOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses,
  cxContainer, cxTextEdit, cxCurrencyEdit, cxDBEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxExtEditorProducers, dxPScxEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList,
  system.IniFiles, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxButtons;

type
  TFrmMovOrcamento = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_STATUS: TcxGridDBColumn;
    lblAberto: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    Label5: TLabel;
    Image2: TImage;
    cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    btnFecharCaixa: TBitBtn;
    btnExportar: TBitBtn;
    grpTroco: TGroupBox;
    dbedtORC_VALOR_TROCO: TcxDBCurrencyEdit;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DESCONTO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ACRESCIMO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_PERC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_TIPO_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_NF: TcxGridDBColumn;
    btnPromissoria: TBitBtn;
    btnConsultarPreco: TBitBtn;
    procedure btnIncluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnFecharCaixaClick(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
    procedure btnPromissoriaClick(Sender: TObject);
    procedure btnConsultarPrecoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();

  public
    { Public declarations }
    vAbrirVenda: Boolean;
  end;

var
  FrmMovOrcamento: TFrmMovOrcamento;

implementation

{$R *.dfm}

uses UDMOrcamento, UManOrcamento, UClassGlobal, UClassOrcamento,
  UClassRegistroUtilizado, UDMBase, UFtrOrcamento, UManFechamentoCaixa,
  UManOrcamentoExportar, UManOrcamentoTipoMovimento, UManConsultaProduto;

{ TFrmMovOrcamento }

procedure TFrmMovOrcamento.AbrirFormularioManutencao;
begin
  try
    if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
    begin
      if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString)) then
      begin
        MessageDlg(vMensagem, mtWarning, [mbOK], 0);
        Exit;
      end
      else
        UClassRegistroUtilizado.IncluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString, vAcaoManutencao);
    end;

    if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString <> 'C') then
    begin
      try
        ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
        FrmManOrcamento := TFrmManOrcamento.Create(Self, vAcaoManutencao, ParametroAbertura);
        FrmManOrcamento.ShowModal;
      finally
        FrmManOrcamento.Release;
        UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
      end;
    end
    else
    begin
      try
        if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'D') then
          vAcaoManutencao := 'A';
        vAbrirVenda := True;
        ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
        FrmManOrcamento := TFrmManOrcamento.Create(Self, vAcaoManutencao, ParametroAbertura);
        FrmManOrcamento.ShowModal;
        if (FrmManOrcamento.vAbrirVenda = True) then
          keybd_event(VK_F2, 0, 0, 0);
      finally
        FrmManOrcamento.Release;
        UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
      end;
    end;

    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;

    if (vAcaoManutencao = 'I') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.first;

    cxgrdCadastro.SetFocus;

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrcamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrcamento.btnConsultarPrecoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManConsultaProduto, FrmManConsultaProduto);
  try
    FrmManConsultaProduto.ShowModal;
  finally
    FreeAndNil(FrmManConsultaProduto);
  end;
end;

procedure TFrmMovOrcamento.btnExportarClick(Sender: TObject);
var
  vParametroExportar: TParametro;
begin
  inherited;
  try
    vParametroExportar.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
    FrmManOrcamentoExportar := TFrmManOrcamentoExportar.Create(Self, 'I', vParametroExportar);
    FrmManOrcamentoExportar.ShowModal;
  finally
    FrmManOrcamentoExportar.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovOrcamento.btnFecharCaixaClick(Sender: TObject);
var
  vParametroFechamento: TParametro;
begin
  inherited;
  try
    vParametroFechamento.pInteger01 := 0;
    vParametroFechamento.pInteger02 := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    vParametroFechamento.pString01 := 'N';
    FrmManFechamentoCaixa := TFrmManFechamentoCaixa.Create(Self, 'I', vParametroFechamento);
    FrmManFechamentoCaixa.ShowModal;
  finally
    FrmManFechamentoCaixa.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  if (vAcaoManutencao = 'I') then
    DMOrcamento.fdqryLISTA_ORCAMENTO.first;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovOrcamento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  if not(UClassOrcamento.VerificarPermissao('Filtrar Orçamento')) then
    exit;
  FrmFtrOrcamento.ShowModal;
end;

procedure TFrmMovOrcamento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.ImprimirTicketOrcamento(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger, True);
end;

procedure TFrmMovOrcamento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_ORCAMENTO', 'orc_empresa');
    if (DMOrcamento.fdqryTB_ECFECF_SOLICITA_TIPO_MOVIMENTO.AsString = 'S') then
    try
      begin
        Application.CreateForm(TFrmManOrcamentoTipoMovimento, FrmManOrcamentoTipoMovimento);
        FrmManOrcamentoTipoMovimento.ShowModal;
      end;
      if (FrmManOrcamentoTipoMovimento.ModalResult = mrOk) then
      begin
        ParametroAbertura.pString01 := FrmManOrcamentoTipoMovimento.vParametroMovimento.pString01;
        AbrirFormularioManutencao;
      end
      else
      begin
        ParametroAbertura.pString01 := EmptyStr;
        Exit;
      end;
    finally
      FrmManOrcamentoTipoMovimento.Release;
      FreeAndNil(FrmManOrcamentoTipoMovimento);
    end
    else
    begin
      ParametroAbertura.pString01 := 'V';
      AbrirFormularioManutencao;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.btnPromissoriaClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.ImprimirPromissoriasRazao(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
end;

procedure TFrmMovOrcamento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrcamento.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString <> 'C');
  btnExportar.Enabled := (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'F');
  btnAlterar.Enabled  := (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'D');
end;

procedure TFrmMovOrcamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassOrcamento.FecharQueryECF;
  UClassOrcamento.FecharQueryLista();
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrOrcamento);
  FrmMovOrcamento.Release;
  FrmMovOrcamento := nil;
end;

procedure TFrmMovOrcamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Tecla [CTRL+G] - Abrir Gaveta
  if ((Shift = [ssCtrl]) and (Key = Ord('G'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Abrir Gaveta')) then
    begin
      UClassOrcamento.AbrirGaveta;
    end;
    Exit;
  end;
  if ((Key = VK_F7) and (btnFecharCaixa.Enabled)) then
    btnFecharCaixa.Click;
  if ((Key = VK_F9) and (btnPromissoria.Enabled)) then
    btnPromissoria.Click
  else
  if ((Key = VK_F5) and (btnConsultarPreco.Enabled)) then
    btnConsultarPreco.Click
  else
  if ((Key = VK_F12) and (btnExportar.Enabled)) then
    btnExportar.Click;
end;

procedure TFrmMovOrcamento.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Orcamento';

  inherited;
  Self.Height := 734;
  Self.Width := 1150;

//  // Guarda Sql Query
  SqlPadrao := DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Text;

  UClassOrcamento.CarregarConfiguracaoECF;
//  // Criar tela de filtro
  Application.CreateForm(TFrmFtrOrcamento, FrmFtrOrcamento);
//  // Abrir a Query que apresenta os dados no GRID
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
  cxgrdcadastro.SetFocus;

  if not(DMOrcamento.fdqryTB_ECF.Active) then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExportar.Enabled := False;
    btnFecharCaixa.Enabled := False;
    btnCancelar.Enabled := False;
    btnImprimir.Enabled := False;
  end;

  //Venda Continua
  if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
    keybd_event(VK_F2, 0, 0, 0);
end;

end.
