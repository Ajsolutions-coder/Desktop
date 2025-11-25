unit UManFCI;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, UDMFCI, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, cxTextEdit, cxDBEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, UClassFCI, UClassGlobal, cxImageComboBox, cxMemo, DateUtils,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCalc, cxButtonEdit, UManProduto;

type
  TFrmManFCI = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    dbedtFCI_ID: TcxDBTextEdit;
    dbedtFCI_DT_EMISSAO: TJvDBDateEdit;
    GroupBox1: TGroupBox;
    lbl6: TLabel;
    dbcbbFCI_VERSAO: TJvDBComboBox;
    Label1: TLabel;
    dbedtFCI_COD_RECEPCAO: TcxDBTextEdit;
    Label2: TLabel;
    dbedtFCI_DT_RECEPCAO: TcxDBTextEdit;
    Label3: TLabel;
    dbedtFCI_DT_VALIDACAO: TcxDBTextEdit;
    Label21: TLabel;
    Label16: TLabel;
    dbcbbFCI_MES: TJvDBComboBox;
    dbedtFCI_ANO: TcxDBTextEdit;
    Label6: TLabel;
    Label7: TLabel;
    dbedtFCI_DT_INICIAL: TJvDBDateEdit;
    dbedtFCI_DT_FINAL: TJvDBDateEdit;
    pnlControlesItens: TPanel;
    btnGerarArquivo: TBitBtn;
    btnLimpar: TBitBtn;
    btnCarregarProdutos: TBitBtn;
    GroupBox2: TGroupBox;
    cxgrdInsumos: TcxGrid;
    cxgrdbtblvwInsumos: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1FCIP_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCIP_NOME_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCIP_NCM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCIP_GTIN: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCIP_UNIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCIP_VALOR_SAIDA_INTERESTADUAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCIP_VALOR_PARCELA_IMPORTACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCIP_CONTEUDO_IMPORTACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCIP_CODIGO_FCI: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbtblvwInsumosFCII_INSUMO: TcxGridDBColumn;
    cxgrdbtblvwInsumosFCII_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwInsumosFCII_ICMS_ORIGEM: TcxGridDBColumn;
    cxgrdbtblvwInsumosFCII_VALOR_COMPRA: TcxGridDBColumn;
    cxgrdbtblvwInsumosFCII_QTDE_COMPRA: TcxGridDBColumn;
    cxgrdbtblvwInsumosFCII_VALOR_MEDIO: TcxGridDBColumn;
    cxgrdbtblvwInsumosFCII_VALOR_IMPORTADO: TcxGridDBColumn;
    cxgrdbtblvwInsumosFCII_IMPORTACAO: TcxGridDBColumn;
    cxgrdbtblvwInsumosFCII_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwInsumosPRD_DESCRICAO: TcxGridDBColumn;
    lbl12: TLabel;
    dbcbbPEV_STATUS: TJvDBComboBox;
    btnRetorno: TBitBtn;
    dlgOpen: TOpenDialog;
    tsArquivo: TTabSheet;
    pnlObservacao: TPanel;
    grp3: TGroupBox;
    dbmmoFCI_ARQUIVO: TcxDBMemo;
    dbedtFCI_CAMINHO_ARQUIVO: TcxDBTextEdit;
    GroupBox3: TGroupBox;
    dbmmoFCI_ARQ_RETORNO: TcxDBMemo;
    dbedtFCI_CAMINHO_ARQ_RETORNO: TcxDBTextEdit;
    cxstylCorEdicao: TcxStyle;
    cxgrdCadastroDBTableView1FCIP_CI_ATUAL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCarregarProdutosClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnGerarArquivoClick(Sender: TObject);
    procedure btnRetornoClick(Sender: TObject);
    procedure dbcbbFCI_MESExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtFCI_ANOExit(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FCIP_VALOR_PARCELA_IMPORTACAOPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdCadastroDBTableView1FCIP_PRODUTOPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure cxgrdbtblvwInsumosFCII_INSUMOPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure cxgrdCadastroDBTableView1FCIP_CONTEUDO_IMPORTACAOPropertiesEditValueChanged(
      Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    procedure PreencherData();
  public
    { Public declarations }
  end;

var
  FrmManFCI: TFrmManFCI;

implementation

{$R *.dfm}

procedure TFrmManFCI.btnCarregarProdutosClick(Sender: TObject);
begin
  inherited;
  // Carregar produtos
  try
    UClassFCI.ExcluirFCIInsumos(DMFCI.fdqryTB_FCIFCI_ID.AsInteger);
    UClassFCI.ExcluirFCIProduto(DMFCI.fdqryTB_FCIFCI_ID.AsInteger);
    UClassFCI.CarregarProdutosFCI;
    DMFCI.fdqryLISTA_FCI_PRODUTO.First;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFCI.fdqryTB_FCI), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFCI.AjustarControleTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  grpCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
  btnCarregarProdutos.Enabled := (Acao = 'I') or (Acao = 'A');
  btnLimpar.Enabled           := (Acao = 'I') or (Acao = 'A');
  btnGerarArquivo.Enabled     := (Acao = 'I') or (Acao = 'A');
  btnRetorno.Enabled          := (Acao = 'I') or (Acao = 'A');
  pnlControlesItens.Visible   := (Acao = 'I') or (Acao = 'A');
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbFCI_MES.Enabled := not(DMFCI.fdqryLISTA_FCI_PRODUTO.RecordCount > 0);
    dbedtFCI_DT_INICIAL.Enabled := not(DMFCI.fdqryLISTA_FCI_PRODUTO.RecordCount > 0);
    dbedtFCI_DT_FINAL.Enabled := not(DMFCI.fdqryLISTA_FCI_PRODUTO.RecordCount > 0);

    if (Acao = 'I') then
      dbcbbFCI_VERSAO.SetFocus
    else
    if (Acao = 'A') then
      grpCabecalho.SetFocus;
  end;
end;

procedure TFrmManFCI.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no FCI?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFCI.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFCI.fdqryTB_FCI), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFCI.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir FCI?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFCI.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFCI.fdqryTB_FCI), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFCI.btnGerarArquivoClick(Sender: TObject);
begin
  inherited;
  try
    if (TGlobal.GetInstance.EmpCaminhoDocFiscais = EmptyStr) then
      raise Exception.Create('Não foi informado o Caminho dos Documento Fiscais na Empresa - VERIFIQUE');
    if (not (DirectoryExists(TGlobal.GetInstance.EmpCaminhoDocFiscais))) then
      raise Exception.Create('Caminho dos Documento Fiscais informado na Empresa não existe - VERIFIQUE');

    UClassFCI.GerarArquivo;
    MessageDlg('Arquivo gerado com sucesso!', mtConfirmation, [mbOk], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFCI.fdqryTB_FCI), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFCI.btnLimparClick(Sender: TObject);
begin
  inherited;
  try
    UClassFCI.ExcluirFCIProduto(DMFCI.fdqryTB_FCIFCI_ID.AsInteger);
    DMFCI.fdqryLISTA_FCI_PRODUTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFCI.fdqryTB_FCI), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFCI.btnRetornoClick(Sender: TObject);
begin
  inherited;
  try
    dlgOpen.InitialDir := TGlobal.GetInstance.EmpCaminhoDocFiscais;
    dlgOpen.Title := 'Selecione o Arquivo de Retorno do FCI';
    dlgOpen.DefaultExt := '*.ret';
    dlgOpen.Filter := 'Arquivos Texto (*.txt)|*.txt|Todos os Arquivos (*.*)|*.*';
    if dlgOpen.Execute then
    begin
      UClassFCI.LerArquivoRetorno(dlgOpen.FileName);
      MessageDlg('Arquivo retorno processado com sucesso!', mtConfirmation, [mbOk], 0);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFCI.fdqryTB_FCI), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFCI.cxgrdbtblvwInsumosFCII_INSUMOPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := DMFCI.fdqryLISTA_FCI_INSUMOSFCII_INSUMO.AsInteger;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManFCI.cxgrdCadastroDBTableView1FCIP_CONTEUDO_IMPORTACAOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if DMFCI.fdqryLISTA_FCI_PRODUTO.State in [dsEdit, dsInsert] then
    DMFCI.fdqryLISTA_FCI_PRODUTO.Post;
  DMFCI.fdqryLISTA_FCI_PRODUTO.Edit;
  DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_VALOR_PARCELA_IMPORTACAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_VALOR_SAIDA_INTERESTADUAL.AsCurrency *
                                                                                                          DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_CONTEUDO_IMPORTACAO.AsCurrency / 100), 2);
  DMFCI.fdqryLISTA_FCI_PRODUTO.Post;
end;

procedure TFrmManFCI.cxgrdCadastroDBTableView1FCIP_PRODUTOPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_PRODUTO.AsInteger;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManFCI.cxgrdCadastroDBTableView1FCIP_VALOR_PARCELA_IMPORTACAOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if DMFCI.fdqryLISTA_FCI_PRODUTO.State in [dsEdit, dsInsert] then
    DMFCI.fdqryLISTA_FCI_PRODUTO.Post;
  DMFCI.fdqryLISTA_FCI_PRODUTO.Edit;
  DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_CONTEUDO_IMPORTACAO.AsCurrency := TGlobal.GetInstance.Arredondar((DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_VALOR_PARCELA_IMPORTACAO.AsCurrency * 100
                                                                                                   / DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_VALOR_SAIDA_INTERESTADUAL.AsCurrency), 2);
  DMFCI.fdqryLISTA_FCI_PRODUTO.Post;
end;

procedure TFrmManFCI.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  // Filtrar Query Insumos
  if (DMFCI.fdqryLISTA_FCI_INSUMOS.Active) then
    UClassFCI.FiltrarQueryInsumos(DMFCI.fdqryLISTA_FCI_PRODUTOFCIP_PRODUTO.AsInteger);
end;

procedure TFrmManFCI.dbcbbFCI_MESExit(Sender: TObject);
begin
  inherited;
  if not(DMFCI.fdqryTB_FCI.Active) then
    exit;
  PreencherData;
end;

procedure TFrmManFCI.dbedtFCI_ANOExit(Sender: TObject);
begin
  inherited;
  if not(DMFCI.fdqryTB_FCI.Active) then
    exit;
  PreencherData;
end;

procedure TFrmManFCI.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (key = VK_F2) and (btnCarregarProdutos.Enabled) then
      btnCarregarProdutos.Click
    else
    if (key = VK_F7) and (btnLimpar.Enabled) then
      btnLimpar.Click
    else
    if (key = VK_F9) and (btnGerarArquivo.Enabled) then
      btnGerarArquivo.Click
    else
    if (key = VK_F8) and (btnRetorno.Enabled) then
      btnRetorno.Click;
  end;
end;

procedure TFrmManFCI.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFCI.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFCI.fdqryTB_FCI), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManFCI.PreencherData;
var
  vDataAtual: TDate;
  vMes, vAno: string;
begin
  try
    vMes := IntToStr(dbcbbFCI_MES.ItemIndex + 1);
    if (dbcbbFCI_MES.Text = EmptyStr) then
      vAno := IntToStr(YearOf(getNow))
    else
      vAno := dbedtFCI_ANO.Text;
    vDataAtual := StrToDate('01/' + TGlobal.GetInstance.PreencherEspacoEsquerda(vMes, '0', 2) + '/' + vAno);
    DMFCI.fdqryTB_FCIFCI_DT_INICIAL.AsDateTime := StartOfTheMonth(vDataAtual);
    DMFCI.fdqryTB_FCIFCI_DT_FINAL.AsDateTime    := EndOfTheMonth(vDataAtual);
  except
    //Silencioso
  end;
end;

end.
