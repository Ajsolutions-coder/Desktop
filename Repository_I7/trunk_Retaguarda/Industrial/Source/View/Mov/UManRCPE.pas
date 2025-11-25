unit UManRCPE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, cxTextEdit, cxDBEdit, UDMRCPE, UClassRCPE, UClassGlobal,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCalc, DateUtils, cxImageComboBox,
  UManRCPEMov, cxCalendar;

type
  TFrmManRCPE = class(TFrmManPadrao)
    GroupBox1: TGroupBox;
    cxgrdRCPEMovimentos: TcxGrid;
    cxgrdbtblvwRCPEMov: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    GroupBox2: TGroupBox;
    cxgrdRCPEProduto: TcxGrid;
    cxgrdRCPEProdutoDBTableView1: TcxGridDBTableView;
    cxgrdRCPEProdutoLevel1: TcxGridLevel;
    cxgrdRCPEProdutoDBTableView1RCPEP_PRODUTO: TcxGridDBColumn;
    cxgrdRCPEProdutoDBTableView1RCPEP_TOTAL_ENT: TcxGridDBColumn;
    cxgrdRCPEProdutoDBTableView1RCPEP_TOTAL_SAIDA: TcxGridDBColumn;
    cxgrdRCPEProdutoDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdRCPEProdutoDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_ESP: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_SERIE: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_DATA: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_CFOP: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_SAIDA_ENT: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_COD: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_QTDE: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_VALOR: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_VALOR_IPI: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_ESTOQUE: TcxGridDBColumn;
    cxgrdRCPEProdutoDBTableView1RCPEP_NCM: TcxGridDBColumn;
    cxgrdRCPEProdutoDBTableView1RCPEP_UN: TcxGridDBColumn;
    cxgrdRCPEProdutoDBTableView1RCPEP_ESTOQUE_ANT: TcxGridDBColumn;
    cxgrdRCPEProdutoDBTableView1RCPEP_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvwRCPEMovRCPEM_VALOR_UN: TcxGridDBColumn;
    cxstylCor4: TcxStyle;
    Panel1: TPanel;
    btnCarregarProdutos: TBitBtn;
    btnLimpar: TBitBtn;
    btnFinalizar: TBitBtn;
    pnlControlesItens: TPanel;
    btnExcluirItem: TBitBtn;
    btnIncluirMov: TBitBtn;
    btnExcluirProduto: TBitBtn;
    pnlCabecalho: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label21: TLabel;
    Label16: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label1: TLabel;
    dbedtRCPE_ID: TcxDBTextEdit;
    dbedtRCPE_DT_EMISSAO: TJvDBDateEdit;
    dbcbbRCPE_MES: TJvDBComboBox;
    dbedtRCPE_ANO: TcxDBTextEdit;
    dbedtRCPE_DT_INICIAL: TJvDBDateEdit;
    dbedtRCPE_DT_FINAL: TJvDBDateEdit;
    dbcbbRCPE_STATUS: TJvDBComboBox;
    btnImprimir: TBitBtn;
    btnImprimirProduto: TBitBtn;
    btnRecalcular: TBitBtn;
    BalloonHint1: TBalloonHint;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCarregarProdutosClick(Sender: TObject);
    procedure cxgrdRCPEProdutoDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbcbbRCPE_MESExit(Sender: TObject);
    procedure dbedtRCPE_ANOExit(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
    procedure cxgrdbtblvwRCPEMovRCPEM_QTDEPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnIncluirMovClick(Sender: TObject);
    procedure cxgrdbtblvwRCPEMovFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxgrdbtblvwRCPEMovRCPEM_DATAPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnExcluirProdutoClick(Sender: TObject);
    procedure btnImprimirProdutoClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnRecalcularClick(Sender: TObject);
    procedure btnCarregarProdutosMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure btnRecalcularMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    procedure PreencherData();
  public
    { Public declarations }

  end;

var
  FrmManRCPE: TFrmManRCPE;

implementation

{$R *.dfm}

procedure TFrmManRCPE.AjustarControleTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
  btnCarregarProdutos.Enabled  := (Acao = 'I') or (Acao = 'A');
  btnLimpar.Enabled            := (Acao = 'I') or (Acao = 'A');
  btnIncluirMov.Enabled        := (Acao = 'I') or (Acao = 'A');
  btnExcluirItem.Enabled       := (Acao = 'I') or (Acao = 'A');
  btnFinalizar.Enabled         := (Acao = 'I') or (Acao = 'A');
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage    := tsDadosPrincipais;

    if (Acao = 'I') or (Acao = 'A') then
      pnlCabecalho.SetFocus;
  end;
  dbcbbRCPE_MES.Enabled        := not(DMRCPE.fdqryLISTA_RCPE_PRODUTO.RecordCount > 0);
  dbedtRCPE_ANO.Enabled        := not(DMRCPE.fdqryLISTA_RCPE_PRODUTO.RecordCount > 0);
  dbedtRCPE_DT_INICIAL.Enabled := not(DMRCPE.fdqryLISTA_RCPE_PRODUTO.RecordCount > 0);
  dbedtRCPE_DT_FINAL.Enabled   := not(DMRCPE.fdqryLISTA_RCPE_PRODUTO.RecordCount > 0);
end;

procedure TFrmManRCPE.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Sintegra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassRCPE.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPE.btnCarregarProdutosClick(Sender: TObject);
begin
  inherited;
  // Carregar produtos
  try
    if ((DMRCPE.fdqryLISTA_RCPE_PRODUTO.RecordCount > 0) and (MessageDlg('Será carregado apenas produtos que ainda não se encontram no RCPE.' + sLineBreak + 'Deseja Continuar ?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;
    UClassRCPE.CarregarProdutosRCPE;

    DMRCPE.fdqryLISTA_RCPE_PRODUTO.First;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPE.btnCarregarProdutosMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  btnCarregarProdutos.Hint := 'Busca todos os produtos que estão com flag "RCPE = SIM".' + #13 + 'Caso necessitem de uma nova recarga, virão somente os produtos' + #13 + 'que ainda não fazem parte da seleção existente.';
end;

procedure TFrmManRCPE.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir RCPE?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar RCPE?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;
    UClassRCPE.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPE.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  try
    if (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESP.AsString = 'NF') then
      raise Exception.Create('Não é possível excluir movimento originado por Notas Fiscais');

    if (MessageDlg('Deseja excluir movimento RCPE?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;

    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Delete;
    UClassRCPE.RecalcularValorProdutoRCPE;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPE.btnExcluirProdutoClick(Sender: TObject);
begin
  inherited;
  try
    if ((DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger > 0) and (MessageDlg('Tem certeza que deseja excluir Produto?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      exit;
    UClassRCPE.ExcluirRCPEMovimentos(DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger, DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger);
    UClassRCPE.ExcluirRCPEProduto(DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger, DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger);
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Refresh;
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.Refresh;
    AjustarControleTela('');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPE.btnFinalizarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja finalizar RCPE?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;

    DMRCPE.fdqryTB_RCPERCPE_STATUS.AsString := 'F';
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPE.btnImprimirClick(Sender: TObject);
begin
  inherited;
  UClassRCPE.ImprimirTodosRCPE;
end;

procedure TFrmManRCPE.btnImprimirProdutoClick(Sender: TObject);
begin
  inherited;
  UClassRCPE.ImprimirRCPE;
end;

procedure TFrmManRCPE.btnIncluirMovClick(Sender: TObject);
begin
  inherited;
  UClassRCPE.IncluirMovManual;
  Application.CreateForm(TFrmManRCPEMov, FrmManRCPEMov);
  try
    if (FrmManRCPEMov.ShowModal = mrOk) then
    begin
      if (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.State in [dsInsert, dsEdit]) then
      begin
        DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Post;
      end;
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Refresh;
      UClassRCPE.RecalcularValorProdutoRCPE;
    end
    else
    begin
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Cancel;
    end;
  finally
    FreeAndNil(FrmManRCPEMov);
  end;
end;

procedure TFrmManRCPE.btnLimparClick(Sender: TObject);
begin
  inherited;
  try
    if ((DMRCPE.fdqryLISTA_RCPE_PRODUTO.RecordCount > 0) and (MessageDlg('Tem certeza que deseja Limpar RCPE?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      exit;
    UClassRCPE.ExcluirRCPEMovimentos(DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger);
    UClassRCPE.ExcluirRCPEProduto(DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger);
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Refresh;
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.Refresh;
    AjustarControleTela('');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPE.btnRecalcularClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('O sistema irá recalcular o estoque dos produtos do RCPE.' + sLineBreak +'Deseja Continuar ?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    UClassRCPE.RecalcularEstoqueProduto();
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Refresh;
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.Refresh;
    AjustarControleTela('');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPE.btnRecalcularMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  btnRecalcular.Hint := 'Calcula todos os valores novamente.' + #13 + 'Caso haja algum movimento pronto e necessite lançar uma nova nota no período,' + #13 + 'após o lançamento da mesma, acione este botão para que sejam efetuados todos os cálculos novamente.';
end;

procedure TFrmManRCPE.cxgrdbtblvwRCPEMovFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  cxgrdbtblvwRCPEMovRCPEM_QTDE.Options.Editing := (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESP.AsString = 'OP') and ((Acao = 'I') or (Acao = 'A'));
end;

procedure TFrmManRCPE.cxgrdbtblvwRCPEMovRCPEM_DATAPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.State in [dsEdit, dsInsert] then
  begin
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Post;
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Refresh;
  end;
  UClassRCPE.RecalcularValorProdutoRCPE;
end;

procedure TFrmManRCPE.cxgrdbtblvwRCPEMovRCPEM_QTDEPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.State in [dsEdit, dsInsert] then
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Post;
    UClassRCPE.CalcularValorMovimento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManRCPE.cxgrdRCPEProdutoDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  // Filtrar Query Insumos
  if (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Active) then
    UClassRCPE.FiltrarQueryMovimentos(DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger);
end;

procedure TFrmManRCPE.dbcbbRCPE_MESExit(Sender: TObject);
begin
  inherited;
  if not(DMRCPE.fdqryTB_RCPE.Active) then
    exit;
  PreencherData;
end;

procedure TFrmManRCPE.dbedtRCPE_ANOExit(Sender: TObject);
begin
  inherited;
  if not(DMRCPE.fdqryTB_RCPE.Active) then
    exit;
  PreencherData;
end;

procedure TFrmManRCPE.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (key = VK_F2) and (btnCarregarProdutos.Visible) and (btnCarregarProdutos.Enabled) then
      btnCarregarProdutos.Click
    else
    if (key = VK_F3) and (btnIncluirMov.Visible) and (btnIncluirMov.Enabled) then
      btnIncluirMov.Click
    else
    if (key = VK_F7) and (btnLimpar.Visible) and (btnLimpar.Enabled) then
      btnLimpar.Click
    else
    if (key = VK_F4) and (btnExcluirProduto.Visible) and (btnExcluirProduto.Enabled) then
      btnExcluirProduto.Click
    else
    if (key = VK_F6) and (btnImprimirProduto.Visible) and (btnImprimirProduto.Enabled) then
      btnImprimirProduto.Click
    else
    if (key = VK_F8) and (btnImprimir.Visible) and (btnImprimir.Enabled) then
      btnImprimir.Click
    else
    if (key = VK_F10) and (btnExcluirItem.Visible) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click
    else
    if (key = VK_F9) and (btnFinalizar.Visible) and (btnFinalizar.Enabled) then
      btnFinalizar.Click;
  end;
end;

procedure TFrmManRCPE.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRCPE.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRCPE.fdqryTB_RCPE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManRCPE.PreencherData;
var
  vDataAtual: TDate;
  vMes, vAno: string;
begin
  try
    vMes := IntToStr(dbcbbRCPE_MES.ItemIndex + 1);
    if (dbcbbRCPE_MES.Text = EmptyStr) then
      vAno := IntToStr(YearOf(getNow))
    else
      vAno := dbedtRCPE_ANO.Text;
    vDataAtual := StrToDate('01/' + TGlobal.GetInstance.PreencherEspacoEsquerda(vMes, '0', 2) + '/' + vAno);
    DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime := StartOfTheMonth(vDataAtual);
    DMRCPE.fdqryTB_RCPERCPE_DT_FINAL.AsDateTime    := EndOfTheMonth(vDataAtual);
  except
    //Silencioso
  end;
end;

end.
