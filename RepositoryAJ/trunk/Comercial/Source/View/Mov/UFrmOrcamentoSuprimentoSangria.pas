unit UFrmOrcamentoSuprimentoSangria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxMaskEdit, cxCalc, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons,
  dxSkinWXI, dxUIAClasses;

type
  TFrmOrcamentoSuprimentoSangria = class(TFrmManPadrao)
    pnl1: TPanel;
    lblDescricao: TLabel;
    pnl2: TPanel;
    lbl1: TLabel;
    Label1: TLabel;
    edtValor: TcxCalcEdit;
    cbbEspecieMoeda: TcxComboBox;
    grpDescricao: TGroupBox;
    edtDescricao: TEdit;
    lblCaixaDestino: TLabel;
    grpCaixaDestino: TGroupBox;
    edtNomeCaixaDestino: TcxTextEdit;
    edtFHC_CAIXA: TJvComboEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtValorExit(Sender: TObject);
    procedure edtFHC_CAIXAButtonClick(Sender: TObject);
    procedure edtFHC_CAIXAExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCaixaDestino();
  public
    { Public declarations }
  end;

var
  FrmOrcamentoSuprimentoSangria: TFrmOrcamentoSuprimentoSangria;
  vPodeFechar: Boolean;
  vValor: Currency;
  vEspecieMoeda: string;
  vAbertura: TParametro;
  vTipo: String;
  vCaixaPadrao: Integer;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal, UClassOrcamento, UDMOrcamento, UntPesquisar, UDMFechamentoCaixa, UDMCaixa, UClassCaixa, UClassFechamentoCaixa;

procedure TFrmOrcamentoSuprimentoSangria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmOrcamentoSuprimentoSangria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  btnConfirmar.Enabled := False;

  try
    //Gero o arquivo para saber se inicei o dia
    vValor := edtValor.Value;
    case (cbbEspecieMoeda.ItemIndex) of
      0: vEspecieMoeda := 'DN';
      1: vEspecieMoeda := 'CC';
      2: vEspecieMoeda := 'CD';
      3: vEspecieMoeda := 'CH';
      4: vEspecieMoeda := 'PX';
      5: vEspecieMoeda := 'PS';
    end;

    if (edtFHC_CAIXA.Text <> EmptyStr) then
      vCaixaPadrao := StrToIntDef(edtFHC_CAIXA.Text, 0);

    if (ParametroAbertura.pString01 = 'Suprimento') then
    begin
      vTipo := 'S';
      if not(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_INFORMAR_CX_SUPRIMENTO.AsString = 'S') then
        vCaixaPadrao := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsInteger;
    end
    else
    if (ParametroAbertura.pString01 = 'Sangria') then
    begin
      vTipo := 'R';
      if not(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_INFORMAR_CX_SANGRIA.AsString = 'S') then
        vCaixaPadrao := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SANGRIA.AsInteger;

    end;

    UClassOrcamento.IncluirSuprimentoSagria(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger,
                                            vTipo,
                                            vEspecieMoeda,
                                            Copy(Trim(edtDescricao.Text), 1, 96),
                                            vValor,
                                            vCaixaPadrao);

    //Se for no fast
    if (MessageDlg('Deseja imprimir o comprovante?', mtConfirmation, mbYesNo, 0) = mrYes) then
      UClassOrcamento.ImprimirSuprimentoSangria(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger,
                                                vTipo,
                                                cbbEspecieMoeda.Text,
                                                Copy(Trim(edtDescricao.Text), 1, 96),
                                                vValor);

    ModalResult := mrOk;
    vPodeFechar := True;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmOrcamentoSuprimentoSangria.CarregarDadosCaixaDestino;
var
  vCaixa: TCaixa;
begin
  if (edtFHC_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixaDestino.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(edtFHC_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      edtFHC_CAIXA.Clear;
      edtFHC_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixaDestino.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmOrcamentoSuprimentoSangria.edtFHC_CAIXAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa('T'), 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtFHC_CAIXA.Text := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsString;
      CarregarDadosCaixaDestino;
      edtFHC_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmOrcamentoSuprimentoSangria.edtFHC_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaDestino;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmOrcamentoSuprimentoSangria.edtValorExit(Sender: TObject);
begin
  inherited;
  if (edtValor.Value > 0) then
  begin
    btnConfirmar.Enabled := True;
    //btnConfirmar.SetFocus;
  end;
end;

procedure TFrmOrcamentoSuprimentoSangria.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  //Tipo da operação
  lblDescricao.Caption := ParametroAbertura.pString01;
  vPodeFechar := False;
//  cbbMoeda.SetFocus;
  keybd_event(VK_DOWN, 0, 0, 0);
  keybd_event(VK_UP, 0, 0, 0);
  btnConfirmar.Enabled := False;
  cbbEspecieMoeda.SetFocus;

  vCaixaPadrao := 0;

  //abrir configuração caixa pdv
  UClassFechamentoCaixa.AbrirQueryConf;

  if (ParametroAbertura.pString01 = 'Suprimento') then
  begin
    grpCaixaDestino.Caption := '| Caixa de Origem |';
  end
  else
    grpCaixaDestino.Caption := '| Caixa de Destino |';

  if not(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_INFORMAR_CX_SUPRIMENTO.AsString = 'S') then
  begin
    grpCaixaDestino.Enabled := False;
    grpCaixaDestino.Visible := False;
    Self.Height := 370;
  end
  else
  if not(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_INFORMAR_CX_SANGRIA.AsString = 'S') then
  begin
    grpCaixaDestino.Enabled := False;
    grpCaixaDestino.Visible := False;
    Self.Height := 370;
  end;

  if (ParametroAbertura.pString01 = 'Suprimento') then
  begin
    if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsInteger > 0) then
    begin
      edtFHC_CAIXA.Text := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsString;
      CarregarDadosCaixaDestino;
      lblCaixaDestino.Caption := 'Caixa de Origem: ' +
                                 DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsString +
                                 ' - ' +
                                 edtNomeCaixaDestino.Text;
      lblCaixaDestino.Refresh;
    end;
  end;

  if (ParametroAbertura.pString01 = 'Sangria') then
  begin
    if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SANGRIA.AsInteger > 0) then
    begin
      edtFHC_CAIXA.Text := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SANGRIA.AsString;
      CarregarDadosCaixaDestino;
      lblCaixaDestino.Caption := 'Caixa de Destino: ' +
                                 DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SANGRIA.AsString +
                                 ' - ' +
                                 edtNomeCaixaDestino.Text;
      lblCaixaDestino.Refresh;
    end;
  end;
end;

end.

