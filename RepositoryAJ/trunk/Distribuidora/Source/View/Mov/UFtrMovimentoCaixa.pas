unit UFtrMovimentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, UClassPlanoContas, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrMovimentoCaixa = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl2: TPanel;
    pnl3: TPanel;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicialEmissao: TJvDateEdit;
    edtDataFinalEmissao: TJvDateEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    pnl4: TPanel;
    grpDataCompensado: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicialCompensado: TJvDateEdit;
    edtDataFinalCompensado: TJvDateEdit;
    grpCodigo: TGroupBox;
    edtCodigoMovimento: TcxTextEdit;
    grpPlanoContas: TGroupBox;
    edtCodigoPlano: TJvComboEdit;
    grpCaixa: TGroupBox;
    edtCodigoCaixa: TJvComboEdit;
    grpDataAgendamento: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicialAgendamento: TJvDateEdit;
    edtDataFinalAgendamento: TJvDateEdit;
    edtDescricaoPlano: TcxTextEdit;
    edtNomeCaixa: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtDataInicialEmissaoExit(Sender: TObject);
    procedure edtDataInicialAgendamentoExit(Sender: TObject);
    procedure edtDataInicialCompensadoExit(Sender: TObject);
    procedure edtCodigoCaixaButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoCaixaExit(Sender: TObject);
    procedure edtCodigoPlanoButtonClick(Sender: TObject);
    procedure edtCodigoPlanoClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodigoPlanoExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosCaixa;
    procedure CarregarDadosPlanoContas;
  public
    { Public declarations }
  end;

var
  FrmFtrMovimentoCaixa: TFrmFtrMovimentoCaixa;
  vPlanoContas: TPlanoConta;
  vStatus, vTipo, vCodigo, vPlano, vCaixa: string;
  vDtInicialEmissao, vDtFinalEmissao, vDtInicialAgendamento, vDtFinalAgendamento,vDtInicialCompensado, vDtFinalCompensado: TDate;

implementation

{$R *.dfm}

uses UClassMovimentoCaixa, UClassGlobal, UDMMovimentoCaixa, UntPesquisar,
  UClassCaixa, UDMCaixa, UDMPlanoContas;

procedure TFrmFtrMovimentoCaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrMovimentoCaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassMovimentoCaixa.AbrirQueryFiltro(vStatus,
                                          vTipo,
                                          vCodigo,
                                          vPlano,
                                          vCaixa,
                                          vDtInicialEmissao,
                                          vDtFinalEmissao,
                                          vDtInicialAgendamento,
                                          vDtFinalAgendamento,
                                          vDtInicialCompensado,
                                          vDtFinalCompensado);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovimentoCaixa.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (edtCodigoCaixa.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(edtCodigoCaixa.Text));
  try
    edtCodigoCaixa.Text := IntToStr(vCaixa.PCaxId);
    edtNomeCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmFtrMovimentoCaixa.CarregarDadosPlanoContas;
begin
  if (edtCodigoPlano.Text = EmptyStr) and not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger > 0) then
  begin
    edtDescricaoPlano.Clear;
    Exit;
  end;
  if (edtCodigoPlano.Text <> EmptyStr) then
    vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(0, edtCodigoPlano.Text)
  else
    vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger, EmptyStr);

  if (vPlanoContas.pId = 0) then
  begin
    MessageDlg('Plano de contas não existe.', mtWarning, [mbOk], 0);
    edtCodigoPlano.Clear;
    edtCodigoPlano.SetFocus;
    Exit;
  end;
  if (vPlanoContas.pTem_Filho = 'S') then
  begin
    MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
    edtCodigoPlano.Clear;
    edtCodigoPlano.SetFocus;
    Exit;
  end;
  // Testar se não for ultimo nivel não pode ser informado
  edtCodigoPlano.Text := vPlanoContas.pCodigo;
  edtDescricaoPlano.Text := vPlanoContas.pDescricao;
end;

procedure TFrmFtrMovimentoCaixa.edtCodigoCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa('T'), 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCaixa.Text := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsString;
      CarregarDadosCaixa;
      edtCodigoCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmFtrMovimentoCaixa.edtCodigoCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovimentoCaixa.edtCodigoPlanoButtonClick(Sender: TObject);
var
  vTipoPlano: string;
begin
  inherited;
  PreencherFiltros;
  if (cbbTipo.Text = 'TODOS') then
  begin
    MessageDlg('Informe primeiro o Tipo Movimento.', mtWarning, [mbOk], 0);
    cbbTipo.SetFocus;
    Exit;
  end;
  try
    if (vTipo = 'D') then
      vTipoPlano := 'D'
    else
      vTipoPlano := 'R';
    UClassPlanoContas.AbrirQueryPesquisa(vTipoPlano, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoPlano.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarDadosPlanoContas;
      edtCodigoPlano.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;

end;

procedure TFrmFtrMovimentoCaixa.edtCodigoPlanoClick(Sender: TObject);
begin
  inherited;
  if (cbbTipo.Text = 'TODOS') then
  begin
    MessageDlg('Informe primeiro o Tipo Movimento.', mtWarning, [mbOk], 0);
    cbbTipo.SetFocus;
    Exit;
  end;
end;

procedure TFrmFtrMovimentoCaixa.edtCodigoPlanoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovimentoCaixa.edtDataInicialAgendamentoExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicialAgendamento.Date > 0) and (edtDataFinalAgendamento.Date < edtDataInicialAgendamento.Date)) then
    edtDataFinalAgendamento.Date := edtDataInicialAgendamento.Date;
end;

procedure TFrmFtrMovimentoCaixa.edtDataInicialCompensadoExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicialCompensado.Date > 0) and (edtDataFinalCompensado.Date < edtDataInicialCompensado.Date)) then
    edtDataFinalCompensado.Date := edtDataInicialCompensado.Date;
end;

procedure TFrmFtrMovimentoCaixa.edtDataInicialEmissaoExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicialEmissao.Date > 0) and (edtDataFinalEmissao.Date < edtDataInicialEmissao.Date)) then
    edtDataFinalEmissao.Date := edtDataInicialEmissao.Date;
end;

procedure TFrmFtrMovimentoCaixa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //Fechar query
  UClassCaixa.FecharQueryLista;
end;

procedure TFrmFtrMovimentoCaixa.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  //Abrir query Caixa
  UClassCaixa.AbrirQueryLista;
  //Abrir query plano
end;

procedure TFrmFtrMovimentoCaixa.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'P';
    3 : vStatus := 'C';
  end;

  case cbbTipo.ItemIndex of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'D';
    2 : vTipo := 'C';
  end;

  vCodigo       := edtCodigoMovimento.Text;
  if (vPlanoContas.pId > 0) then
    vPlano        := IntToStr(vPlanoContas.pId)
  else
    vPlano := EmptyStr;

  vCaixa        := edtCodigoCaixa.Text;

  vDtInicialEmissao        := edtDataInicialEmissao.Date;
  vDtFinalEmissao          := edtDataFinalEmissao.Date;

  vDtInicialAgendamento    := edtDataInicialAgendamento.Date;
  vDtFinalAgendamento      := edtDataFinalAgendamento.Date;

  vDtInicialCompensado     := edtDataInicialCompensado.Date;
  vDtFinalCompensado       := edtDataFinalCompensado.Date;
end;

end.
