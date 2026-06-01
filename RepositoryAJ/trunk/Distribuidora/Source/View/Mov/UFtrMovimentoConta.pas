unit UFtrMovimentoConta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls,
  JvCombobox, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrMovimentoConta = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    grpDataAgendamento: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicialAgendamento: TJvDateEdit;
    edtDataFinalAgendamento: TJvDateEdit;
    grpDataCompensado: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicialCompensado: TJvDateEdit;
    edtDataFinalCompensado: TJvDateEdit;
    GroupBox1: TGroupBox;
    edtContaDebito: TJvComboEdit;
    lbl11: TLabel;
    Label3: TLabel;
    edtDescricaoContaDebito: TcxTextEdit;
    edtCodigoContaDebito: TcxTextEdit;
    Label1: TLabel;
    Panel1: TPanel;
    GroupBox3: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtContaCredito: TJvComboEdit;
    edtDescricaoContaCredito: TcxTextEdit;
    edtCodigoContaCredito: TcxTextEdit;
    Panel2: TPanel;
    GroupBox2: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicialEmissao: TJvDateEdit;
    edtDataFinalEmissao: TJvDateEdit;
    grpCodigo: TGroupBox;
    edtCodigoMovimento: TcxTextEdit;
    cxStyle1: TcxStyle;
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtContaDebitoExit(Sender: TObject);
    procedure edtContaCreditoExit(Sender: TObject);
    procedure edtContaCreditoButtonClick(Sender: TObject);
    procedure edtContaDebitoButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosContaDebito;
    procedure CarregarDadosContaCredito;
  public
    { Public declarations }
  end;

var
  FrmFtrMovimentoConta: TFrmFtrMovimentoConta;
  vStatus, vTipo, vCodigo, vContaDebito, vContaCredito: string;
  vDtInicialEmissao, vDtFinalEmissao, vDtInicialAgendamento, vDtFinalAgendamento,vDtInicialCompensado, vDtFinalCompensado: TDate;

implementation

{$R *.dfm}

uses UClassMovimentoConta, UClassGlobal, UClassPlanoContas, UntPesquisar,
  UDMPlanoContas;

procedure TFrmFtrMovimentoConta.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrMovimentoConta.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassMovimentoConta.AbrirQueryFiltro(vStatus, vCodigo, vContaDebito, vContaCredito, vDtInicialEmissao, vDtFinalEmissao, vDtInicialAgendamento, vDtFinalAgendamento, vDtInicialCompensado, vDtFinalCompensado);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovimentoConta.CarregarDadosContaCredito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoContaCredito.Clear;
  edtDescricaoContaCredito.Clear;
  if (edtContaCredito.Text = EmptyStr) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(StrToInt(edtContaCredito.Text), EmptyStr);

  if (vPlanoContas.pId = 0) then
  begin
    MessageDlg('Plano de contas não existe.', mtWarning, [mbOk], 0);
    edtContaCredito.SetFocus;
    Exit;
  end;
  if (vPlanoContas.pTem_Filho = 'S') then
  begin
    MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
    edtContaCredito.SetFocus;
    Exit;
  end;
  // Testar se não for ultimo nivel não pode ser informado
  edtCodigoContaCredito.Text    := vPlanoContas.pCodigo;
  edtDescricaoContaCredito.Text := vPlanoContas.pDescricao;
end;

procedure TFrmFtrMovimentoConta.CarregarDadosContaDebito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoContaDebito.Clear;
  edtDescricaoContaDebito.Clear;
  if (edtContaDebito.Text = EmptyStr) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(StrToInt(edtContaDebito.Text), EmptyStr);

  if (vPlanoContas.pId = 0) then
  begin
    MessageDlg('Plano de contas não existe.', mtWarning, [mbOk], 0);
    edtContaDebito.SetFocus;
    Exit;
  end;
  if (vPlanoContas.pTem_Filho = 'S') then
  begin
    MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
    edtContaDebito.SetFocus;
    Exit;
  end;
  // Testar se não for ultimo nivel não pode ser informado
  edtCodigoContaDebito.Text    := vPlanoContas.pCodigo;
  edtDescricaoContaDebito.Text := vPlanoContas.pDescricao;
end;

procedure TFrmFtrMovimentoConta.edtContaCreditoButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtContaCredito.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsString;
      CarregarDadosContaCredito;
      edtContaCredito.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmFtrMovimentoConta.edtContaCreditoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCredito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovimentoConta.edtContaDebitoButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtContaDebito.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsString;
      CarregarDadosContaDebito;
      edtContaDebito.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmFtrMovimentoConta.edtContaDebitoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovimentoConta.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'P';
    3 : vStatus := 'C';
  end;

  vCodigo       := edtCodigoMovimento.Text;

  if (edtContaDebito.Text <> EmptyStr) then
    vContaDebito        := edtContaDebito.Text
  else
    vContaDebito := EmptyStr;

  if (edtContaCredito.Text <> EmptyStr) then
    vContaCredito        := edtContaCredito.Text
  else
    vContaCredito := EmptyStr;


  vDtInicialEmissao        := edtDataInicialEmissao.Date;
  vDtFinalEmissao          := edtDataFinalEmissao.Date;

  vDtInicialAgendamento    := edtDataInicialAgendamento.Date;
  vDtFinalAgendamento      := edtDataFinalAgendamento.Date;

  vDtInicialCompensado     := edtDataInicialEmissao.Date;
  vDtFinalCompensado       := edtDataFinalCompensado.Date;
end;

end.
