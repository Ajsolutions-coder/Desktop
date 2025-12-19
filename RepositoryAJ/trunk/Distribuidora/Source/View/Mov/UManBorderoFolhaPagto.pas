unit UManBorderoFolhaPagto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, JvDBControls, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox,
  cxTextEdit, cxCurrencyEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations, cxButtons;

type
  TFrmManBorderoFolhaPagto = class(TFrmManPadrao)
    GroupBox1: TGroupBox;
    pnlControlesItens: TPanel;
    lbl6: TLabel;
    dbedtBFP_VALOR: TcxDBCurrencyEdit;
    pnlCabecalho: TPanel;
    grpCompetencia: TGroupBox;
    lbl12: TLabel;
    Label6: TLabel;
    dbcbbBFP_MES: TJvDBComboBox;
    dbedtBFP_ANO: TcxDBTextEdit;
    grpCabecalho: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    dbcbbBFP_STATUS: TJvDBComboBox;
    dbedtBFP_ID: TcxDBTextEdit;
    dbedtBFP_DT_EMISSAO: TJvDBDateEdit;
    dbedtBFP_DT_PAGAMENTO: TJvDBDateEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1FLP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_DT_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_SALARIO_BASE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_COLABORADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnGerarFolhasPagto: TBitBtn;
    btnLimparFolhasPagto: TBitBtn;
    btnAlterarFolhaPagto: TBitBtn;
    btnExcluirFolhaPagto: TBitBtn;
    grpExportar: TGroupBox;
    lbl37: TLabel;
    lbl39: TLabel;
    lbl40: TLabel;
    edtNomeBanco: TcxTextEdit;
    dbedtBFP_CONF_FOLHA_PAGTO: TJvDBComboEdit;
    edtBanco: TcxTextEdit;
    Label1: TLabel;
    edtConta: TcxTextEdit;
    btnGerarArquivo: TBitBtn;
    Label2: TLabel;
    dbedtBFP_LOTE: TcxDBTextEdit;
    cxgrdCadastroDBTableView1COL_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_AGENCIA_DIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_CONTA_DIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_BANCO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnGerarFolhasPagtoClick(Sender: TObject);
    procedure btnAlterarFolhaPagtoClick(Sender: TObject);
    procedure btnExcluirFolhaPagtoClick(Sender: TObject);
    procedure btnLimparFolhasPagtoClick(Sender: TObject);
    procedure dbedtBFP_CONF_FOLHA_PAGTOExit(Sender: TObject);
    procedure dbedtBFP_CONF_FOLHA_PAGTOButtonClick(Sender: TObject);
    procedure dbedtBFP_CONF_FOLHA_PAGTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGerarArquivoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtBFP_DT_PAGAMENTOExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosConf;
  public
    { Public declarations }
  end;

var
  FrmManBorderoFolhaPagto: TFrmManBorderoFolhaPagto;

implementation

{$R *.dfm}

uses UDMBorderoFolhaPagto, UClassBorderoFolhaPagto, UClassGlobal,
  UManBorderoFolhaPagSelColaborador, UManFolhaPagto, UntPesquisar,
  UClassFolhaPagamento, UDMFolhaPagamento;

procedure TFrmManBorderoFolhaPagto.AjustarControleTela(pSituacao: string);
begin
  CarregarDadosConf;
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    pnlCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnGerarArquivo.Visible      := ((Acao = 'I') or (Acao = 'A'));
    btnGerarFolhasPagto.Visible  := ((Acao = 'I') or (Acao = 'A'));
    btnLimparFolhasPagto.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnAlterarFolhaPagto.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirFolhaPagto.Visible := ((Acao = 'I') or (Acao = 'A'));
  end;
end;

procedure TFrmManBorderoFolhaPagto.btnAlterarFolhaPagtoClick(Sender: TObject);
var
  vAberturaFolha: TParametro;
begin
  inherited;
  if not(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_ID.AsInteger > 0) then
    exit;
  vAberturaFolha.pInteger01 := DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_ID.AsInteger;
  vAberturaFolha.pTransacao := DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto;
  FrmManFolhaPagto := TFrmManFolhaPagto.Create(self, 'A', vAberturaFolha);
  try
    FrmManFolhaPagto.ShowModal;
  finally
    FreeAndNil(FrmManFolhaPagto);
  end;
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.Refresh;
  UClassBorderoFolhaPagto.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoFolhaPagto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Borderô de Folha de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassBorderoFolhaPagto.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Ocorrência?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoFolhaPagto.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagto.btnExcluirFolhaPagtoClick(Sender: TObject);
var
  vAberturaFolha: TParametro;
begin
  inherited;
  if not(DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_ID.AsInteger > 0) then
    exit;
  vAberturaFolha.pInteger01 := DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_ID.AsInteger;
  vAberturaFolha.pTransacao := DMBorderoFolhaPagto.fdtrnsBorderoFolhaPagto;
  FrmManFolhaPagto := TFrmManFolhaPagto.Create(self, 'E', vAberturaFolha);
  try
    FrmManFolhaPagto.ShowModal;
  finally
    FreeAndNil(FrmManFolhaPagto);
  end;
  DMBorderoFolhaPagto.fdqryLISTA_BORDERO_FOLHA_PGTO.Refresh;
  UClassBorderoFolhaPagto.CalcularValorBordero(Acao);
end;

procedure TFrmManBorderoFolhaPagto.btnGerarArquivoClick(Sender: TObject);
var
  vHint : THintWindow;
begin
  inherited;
  try
    if not(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO.AsInteger > 0) then
    begin
      dbedtBFP_CONF_FOLHA_PAGTO.SetFocus;
      raise Exception.Create('Para gerar aqeuivo de exportação é necessario escolher uma configuração.');
    end;
    if not(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_PAGAMENTO.AsDateTime > 0) then
    begin
      dbedtBFP_DT_PAGAMENTO.SetFocus;
      raise Exception.Create('Para gerar aqeuivo de exportação é necessario informar a data de pagamento.');
    end;

    vHint := TGlobal.GetInstance.MensagemAviso('GERANDO ARQUIVO...', 1000);
    try
      UClassBorderoFolhaPagto.GerarArquivo;
    finally
      FreeAndNil(vHint);
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManBorderoFolhaPagto.btnGerarFolhasPagtoClick(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManBorderoFolhaPagSelColaborador, FrmManBorderoFolhaPagSelColaborador);
    try
      FrmManBorderoFolhaPagSelColaborador.ShowModal;
    finally
      FreeAndNil(FrmManBorderoFolhaPagSelColaborador);
      UClassBorderoFolhaPagto.AlterarStatusBordero();
      DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Refresh;
      UClassBorderoFolhaPagto.CalcularValorBordero(Acao);
    end;
    AjustarControleTela('');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagto.btnLimparFolhasPagtoClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoFolhaPagto.ExcluirFolhaPagto(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_ID.AsInteger);
    UClassBorderoFolhaPagto.CalcularValorBordero(Acao);
    DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAG.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagto.CarregarDadosConf;
begin
  edtBanco.Clear;
  edtNomeBanco.Clear;
  edtConta.Clear;
  if not(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO.AsInteger > 0) then
    exit;
  UClassBorderoFolhaPagto.AbrirQueryConf(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO.AsInteger);
  if (DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONF.RecordCount > 0) then
  begin
    edtBanco.Text := DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString;
    edtNomeBanco.Text := DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFBCO_NOME_BANCO.AsString;
    edtConta.Text := DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_CONTA.AsString;
    if ((Acao = 'I') or (Acao = 'A')) and not(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_LOTE.AsInteger > 0) then
      DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_LOTE.AsInteger := DMBorderoFolhaPagto.fdqryTB_FOLHA_PAG_CONFFLC_LOTE.AsInteger + 1;
  end
  else
  begin
    if ((Acao = 'I') or (Acao = 'A')) and not(DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO.AsInteger > 0) then
    begin
      DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO.Clear;
      dbedtBFP_CONF_FOLHA_PAGTO.SetFocus;
      raise Exception.Create('Configuração informada não existe.');
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagto.dbedtBFP_CONF_FOLHA_PAGTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFolhaPagamento.RetornarQueryPesquisaConf(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Configurações';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO.AsInteger := DMFolhaPagamento.fdqryPESQUISA_FOLHA_PAG_CONFFLC_ID.AsInteger;
        CarregarDadosConf;
      end;
      dbedtBFP_CONF_FOLHA_PAGTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFolhaPagamento.FecharQueryPesquisaConf;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagto.dbedtBFP_CONF_FOLHA_PAGTOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConf;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagto.dbedtBFP_CONF_FOLHA_PAGTOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtBFP_CONF_FOLHA_PAGTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtBFP_CONF_FOLHA_PAGTOButtonClick(Sender);
end;

procedure TFrmManBorderoFolhaPagto.dbedtBFP_DT_PAGAMENTOExit(Sender: TObject);
begin
  inherited;
  UClassBorderoFolhaPagto.AlterarStatusBordero();
end;

procedure TFrmManBorderoFolhaPagto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F1) and (btnGerarArquivo.Enabled) and (btnGerarArquivo.Visible) then
      btnGerarArquivo.Click
    else
    if (Key = VK_F2) and (btnGerarFolhasPagto.Enabled) and (btnGerarFolhasPagto.Visible) then
      btnGerarFolhasPagto.Click
    else
    if (Key = VK_F7) and (btnLimparFolhasPagto.Enabled) and (btnLimparFolhasPagto.Visible) then
      btnLimparFolhasPagto.Click
    else
    if (Key = VK_F3) and (btnAlterarFolhaPagto.Enabled) and (btnAlterarFolhaPagto.Visible) then
      btnAlterarFolhaPagto.Click
    else
    if (Key = VK_F10) and (btnExcluirFolhaPagto.Enabled) and (btnExcluirFolhaPagto.Visible) then
      btnExcluirFolhaPagto.Click;
  end;
end;

procedure TFrmManBorderoFolhaPagto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoFolhaPagto.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManBorderoFolhaPagto.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
