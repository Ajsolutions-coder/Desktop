unit UManContaExtrato;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  JvToolEdit, Vcl.Mask, JvExMask, UClassGlobal, cxTL, cxMaskEdit,
  cxImageComboBox, cxTLdxBarBuiltInMenu, cxInplaceContainer, cxDBTL, cxTLData,
  Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinscxPCPainter, cxButtons, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations;

type
  TFrmManContaExtrato = class(TFrmManPadrao)
    pnlFiltro: TPanel;
    btnFiltrar: TBitBtn;
    GroupBox16: TGroupBox;
    Label23: TLabel;
    Label25: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    GroupBox1: TGroupBox;
    lbl11: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    edtConta: TJvComboEdit;
    edtDescricaoConta: TcxTextEdit;
    edtCodigoConta: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CONTRA_PARTIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DESCRICAO_CONTRA_PARTIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SALDO: TcxGridDBColumn;
    btnIncluir: TBitBtn;
    btnAlterar: TBitBtn;
    btnVisualizar: TBitBtn;
    btnExcluir: TBitBtn;
    btnCancelarMov: TBitBtn;
    btnImprimir: TBitBtn;
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarMovClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtContaExit(Sender: TObject);
    procedure edtContaButtonClick(Sender: TObject);
    procedure edtContaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencaoMovimentoConta();
    procedure CarregarDadosConta();
  public
    { Public declarations }
  end;

var
  FrmManContaExtrato: TFrmManContaExtrato;
  vAcaoManutencao: String;

implementation

{$R *.dfm}

uses UClassMovimentoConta, UDMMovimentoConta,
  UClassRegistroUtilizado, UManMovimentoConta, UClassPlanoContas, UntPesquisar,
  UDMPlanoContas;

procedure TFrmManContaExtrato.AbrirManutencaoMovimentoConta;
var
  vMensagem: string;
  vAberturaMovConta: TParametro;
begin
  if (DMMovimentoConta.fdqryEXTRATO_CONTA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'MOVIMENTO CONTA', DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('MOVIMENTO CONTA', DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ID.AsString, vAcaoManutencao);
  end;

  try
    vAberturaMovConta.pInteger01 := DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ID.AsInteger;
    vAberturaMovConta.pInteger02 := 0;
    vAberturaMovConta.pInteger03 := 0;
    vAberturaMovConta.pTransacao := nil;
    FrmManMovimentoConta := TFrmManMovimentoConta.Create(Self, vAcaoManutencao, vAberturaMovConta);
    FrmManMovimentoConta.ShowModal;
  finally
    FrmManMovimentoConta.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('MOVIMENTO CONTA', DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ID.AsString);
  end;
  if (DMMovimentoConta.fdqryEXTRATO_CONTA.Active) then
    DMMovimentoConta.fdqryEXTRATO_CONTA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmManContaExtrato.btnAlterarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'A';
//  if (DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ORIGEM.AsString <> 'MANUAL') then
//  begin
//    MessageDlg('Não é possivel ALTERAR movimentação de origem: ' + DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ORIGEM.AsString, mtInformation, [mbOK], 0);
//    Exit;
//  end;
  AbrirManutencaoMovimentoConta;
end;

procedure TFrmManContaExtrato.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManContaExtrato.btnCancelarMovClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'C';
  if (DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ORIGEM.AsString <> 'MANUAL') then
  begin
    MessageDlg('Não é possivel CANCELAR movimentação de origem: ' + DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ORIGEM.AsString, mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirManutencaoMovimentoConta;
end;

procedure TFrmManContaExtrato.btnExcluirClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'E';
  if (DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ORIGEM.AsString <> 'MANUAL') then
  begin
    MessageDlg('Não é possivel EXCLUIR movimentação de origem: ' + DMMovimentoConta.fdqryEXTRATO_CONTAMOV_ORIGEM.AsString, mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirManutencaoMovimentoConta;
end;

procedure TFrmManContaExtrato.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManContaExtrato.btnFiltrarClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  try
    if (edtConta.Text = EmptyStr) then
    begin
      edtConta.SetFocus;
      raise Exception.Create('Informe a Conta para tirar o Extrato.');
    end;
    if (edtDataFinal.Date < edtDataInicial.Date) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que Data Inicial.');
    end;
    vAbertura.pInteger01 := StrToIntDef(edtConta.Text, 0);
    vAbertura.pData01 := edtDataInicial.Date;
    vAbertura.pData02 := edtDataFinal.Date;
    UClassMovimentoConta.AbrirQueryEstratoConta(vAbertura);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaExtrato.btnImprimirClick(Sender: TObject);
var
  vConta: String;
begin
  inherited;
  try
    vConta := edtConta.Text + ' - ' + edtDescricaoConta.Text;
    if (DMMovimentoConta.fdqryEXTRATO_CONTA.RecordCount > 0) then
    begin
      UClassMovimentoConta.ImprimirExtratoPlanoContas(vConta, edtDataInicial.Date, edtDataFinal.Date);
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

procedure TFrmManContaExtrato.btnIncluirClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'I';
  AbrirManutencaoMovimentoConta;
end;

procedure TFrmManContaExtrato.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'V';
  AbrirManutencaoMovimentoConta;
end;

procedure TFrmManContaExtrato.CarregarDadosConta;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoConta.Clear;
  edtDescricaoConta.Clear;
  if (edtConta.Text = EmptyStr) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(StrToInt(edtConta.Text), EmptyStr);

  if (vPlanoContas.pId = 0) then
  begin
    MessageDlg('Plano de contas não existe.', mtWarning, [mbOk], 0);
    edtConta.SetFocus;
    Exit;
  end;
  // Testar se não for ultimo nivel não pode ser informado
  edtCodigoConta.Text    := vPlanoContas.pCodigo;
  edtDescricaoConta.Text := vPlanoContas.pDescricao;
end;

procedure TFrmManContaExtrato.edtContaButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtConta.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsString;
      CarregarDadosConta;
      edtConta.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManContaExtrato.edtContaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConta;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaExtrato.edtContaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtConta.text = EmptyStr) then
    edtContaButtonClick(self);
end;

procedure TFrmManContaExtrato.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassMovimentoConta.FecharQueryExtratoConta;
end;

procedure TFrmManContaExtrato.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F4)and(btnVisualizar.Enabled) then
    btnVisualizar.Click
  else
  if (Key = VK_F2)and(btnIncluir.Enabled) then
    btnIncluir.Click
  else
  if (Key = VK_F3)and(btnAlterar.Enabled) then
    btnAlterar.Click
  else
  if (Key = VK_F10)and(btnExcluir.Enabled) then
    btnExcluir.Click
  else
  if (Key = VK_F11)and(btnCancelarMov.Enabled) then
    btnCancelarMov.Click
  else
  if (Key = VK_F1)and(btnFiltrar.Enabled) then
    btnFiltrar.Click
  else
  if (Key = VK_F8)and(btnImprimir.Enabled) then
    btnImprimir.Click;
end;

procedure TFrmManContaExtrato.FormShow(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  btnCancelar.Visible  := False;
  btnConfirmar.Visible := False;
  btnFechar.Visible    := True;
  btnFechar.Left := 3000;

  if (not(TGlobal.GetInstance.UsuarioSistema)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Conta_Extrato');
    btnIncluir.Visible := (Permissao.pIncluir = 'S');
    btnExcluir.Visible := (Permissao.pExcluir = 'S');
    btnAlterar.Visible := (Permissao.pAlterar = 'S');
    btnCancelarMov.Visible := (Permissao.pCancelar = 'S');

    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelarMov.Enabled := (Permissao.pCancelar = 'S');
  end;
  if (ParametroAbertura.pInteger01 > 0) then
  begin
    edtConta.Text       := IntToStr(ParametroAbertura.pInteger01);
    CarregarDadosConta;
  end;
  if (ParametroAbertura.pData01 > 0) then
    edtDataInicial.Date := ParametroAbertura.pData01
  else
    edtDataInicial.Date := getDate;
  if (ParametroAbertura.pData02 > 0) then
    edtDataFinal.Date   := ParametroAbertura.pData02
  else
    edtDataFinal.Date := getDate;
  if (edtConta.Text <> EmptyStr) and (edtDataInicial.Text <> EmptyStr) and (edtDataFinal.Text <> EmptyStr) then
  begin
    btnFiltrar.Click;
    cxgrdCadastro.SetFocus;
  end
  else
    edtDataInicial.SetFocus;
end;

end.
