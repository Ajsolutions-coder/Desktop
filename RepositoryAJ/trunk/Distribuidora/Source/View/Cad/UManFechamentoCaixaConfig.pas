unit UManFechamentoCaixaConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.ExtDlgs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxCheckBox, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, cxPC, cxButtons;

type
  TfrmManFechamentoCaixaConfig = class(TFrmManPadrao)
    grpImpressao: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    dbcbbFCG_TIPO_IMPRESSAO: TJvDBComboBox;
    dbedtFCG_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    lbl11: TLabel;
    dbcbbFCG_MOSTRAR_PREVIEW: TJvDBComboBox;
    dbcbbFCG_MOSTRAR_IMP: TJvDBComboBox;
    lbl12: TLabel;
    dlgOpenPicPicture: TOpenPictureDialog;
    dbcbbFCG_TIPO_CX: TJvDBComboBox;
    Label1: TLabel;
    chckFCG_INFORMAR_CX_SUPRIMENTO: TcxDBCheckBox;
    chckFCG_MOVIMENTAR_CAIXA: TcxDBCheckBox;
    chckFCG_INFORMAR_CX_SANGRIA: TcxDBCheckBox;
    lbl2: TLabel;
    dbedtFCG_CX_PADRAO_SANGRIA: TJvDBComboEdit;
    edtNomeCxSan: TcxTextEdit;
    chckFCG_CONTROLAR_SALDO_INICIAL: TcxDBCheckBox;
    dbedtFCG_CX_PADRAO_SUPRIMENTO: TJvDBComboEdit;
    edtNomeCxSup: TcxTextEdit;
    Label3: TLabel;
    chckFCG_SOMAR_PRE_VENDA: TcxDBCheckBox;
    chckFCG_SOMAR_OS: TcxDBCheckBox;
    chckFCG_POR_DATA: TcxDBCheckBox;
    lbl1: TLabel;
    chckFCG_ABRIR_GAVETA: TcxDBCheckBox;
    Label2: TLabel;
    dbedtFCG_CONTA_CAIXA: TJvDBComboEdit;
    edtNomeContaCx: TcxTextEdit;
    chckFCG_CAIXA_FILIAL: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure dbedtFCG_CX_PADRAO_SUPRIMENTOButtonClick(Sender: TObject);
    procedure dbedtFCG_CX_PADRAO_SUPRIMENTOExit(Sender: TObject);
    procedure dbedtFCG_CX_PADRAO_SANGRIAExit(Sender: TObject);
    procedure dbedtFCG_CX_PADRAO_SANGRIAButtonClick(Sender: TObject);
    procedure dbedtFCG_CONTA_CAIXAButtonClick(Sender: TObject);
    procedure dbedtFCG_CONTA_CAIXAExit(Sender: TObject);

  private
    { Private declarations }
    procedure CarregarDadosCaixaSuprimento();
    procedure CarregarDadosCaixaSangria();
    procedure CarregarDadosContaCaixa();
  public
    { Public declarations }
  end;

var
  frmManFechamentoCaixaConfig: TfrmManFechamentoCaixaConfig;

implementation

{$R *.dfm}

uses UDMBase, UClassGlobal, UDMFechamentoCaixa, UClassFechamentoCaixa, UntPesquisar, UClassCaixa, UDMCaixa;

procedure TfrmManFechamentoCaixaConfig.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManFechamentoCaixaConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Fechamento de Caixa?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassFechamentoCaixa.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração do Fechamento de Caixa?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassFechamentoCaixa.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.CarregarDadosCaixaSangria;
var
  vCaixa: TCaixa;
begin
  if (dbedtFCG_CX_PADRAO_SANGRIA.Text = EmptyStr) then
  begin
    edtNomeCxSan.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtFCG_CX_PADRAO_SANGRIA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrado, verifique!', mtWarning, [mbOk], 0);
      dbedtFCG_CX_PADRAO_SANGRIA.Clear;
      dbedtFCG_CX_PADRAO_SANGRIA.SetFocus;
      Exit;
    end;
    edtNomeCxSan.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TfrmManFechamentoCaixaConfig.CarregarDadosCaixaSuprimento;
var
  vCaixa: TCaixa;
begin
  if (dbedtFCG_CX_PADRAO_SUPRIMENTO.Text = EmptyStr) then
  begin
    edtNomeCxSup.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtFCG_CX_PADRAO_SUPRIMENTO.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrado, verifique!', mtWarning, [mbOk], 0);
      dbedtFCG_CX_PADRAO_SUPRIMENTO.Clear;
      dbedtFCG_CX_PADRAO_SUPRIMENTO.SetFocus;
      Exit;
    end;
    edtNomeCxSup.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TfrmManFechamentoCaixaConfig.CarregarDadosContaCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtFCG_CONTA_CAIXA.Text = EmptyStr) then
  begin
    edtNomeContaCx.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtFCG_CONTA_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrado, verifique!', mtWarning, [mbOk], 0);
      dbedtFCG_CONTA_CAIXA.Clear;
      dbedtFCG_CONTA_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeContaCx.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TfrmManFechamentoCaixaConfig.dbedtFCG_CONTA_CAIXAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa('T'), 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTA_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosContaCaixa;
      dbedtFCG_CONTA_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;

end;

procedure TfrmManFechamentoCaixaConfig.dbedtFCG_CONTA_CAIXAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.dbedtFCG_CX_PADRAO_SANGRIAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa('T'), 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SANGRIA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaSangria;
      dbedtFCG_CX_PADRAO_SANGRIA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.dbedtFCG_CX_PADRAO_SANGRIAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaSangria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.dbedtFCG_CX_PADRAO_SUPRIMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa('T'), 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaSuprimento;
      dbedtFCG_CX_PADRAO_SUPRIMENTO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.dbedtFCG_CX_PADRAO_SUPRIMENTOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaSuprimento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFechamentoCaixaConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFechamentoCaixa.IniciarCadastroConf();
    dbcbbFCG_TIPO_IMPRESSAO.SetFocus;
    CarregarDadosCaixaSuprimento;
    CarregarDadosCaixaSangria;
    CarregarDadosContaCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
