unit UManHospedagemConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseDlg,
  JvSelectDirectory, Vcl.ExtDlgs, cxDBEdit, cxSpinEdit, cxTimeEdit, JvDBControls,
  cxCheckBox, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons, cxImage;

type
  TFrmManHospedagemConf = class(TFrmManPadrao)
    btnAlterarConta: TSpeedButton;
    btnIncluirConta: TSpeedButton;
    lblConta: TLabel;
    Label37: TLabel;
    edtNomeCaixa: TcxTextEdit;
    dlgOpenPicPicture: TOpenPictureDialog;
    JvSelectDirectory1: TJvSelectDirectory;
    btnArquivo: TBitBtn;
    Label1: TLabel;
    lbl1: TLabel;
    Label2: TLabel;
    dbedtHSPC_CAIXA: TJvDBComboEdit;
    dbedtHSPC_CAMINHO_ARQUIVO: TcxDBTextEdit;
    dbedtHSPC_CHECK_IN: TcxDBTimeEdit;
    dbedtHSPC_CHECK_OUT: TcxDBTimeEdit;
    Label3: TLabel;
    dbedtHSPC_CAMINHO_ARQUIVO_LIGACAO: TcxDBTextEdit;
    btnLigacao: TBitBtn;
    dlgOpenLigacoes: TOpenPictureDialog;
    dbedtHSPC_HORA_FEC_CX: TcxDBTimeEdit;
    Label4: TLabel;
    chckHSPC_ATUA_PREV_SAIDA: TcxDBCheckBox;
    Label5: TLabel;
    dbedtHSPC_CAMINHO_FEC_CX: TcxDBTextEdit;
    btnCaixa: TBitBtn;
    Label6: TLabel;
    dbedtHSPC_CAMINHO_FICHA_HOSP: TcxDBTextEdit;
    btnFicha: TBitBtn;
    cxDBCheckBox1: TcxDBCheckBox;
    tsImagens: TTabSheet;
    GroupBox3: TGroupBox;
    Label13: TLabel;
    dbimgPGRU_IMAGEM: TcxDBImage;
    GroupBox1: TGroupBox;
    Label7: TLabel;
    imgHSPC_IMAGEM_RESERVADO: TcxDBImage;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    dbimgHSPC_IMAGEM_OCUPADO: TcxDBImage;
    GroupBox4: TGroupBox;
    Label9: TLabel;
    dbimgHSPC_IMAGEM_MANUTENCAO: TcxDBImage;
    GroupBox5: TGroupBox;
    Label10: TLabel;
    dbimgHSPC_IMAGEM_FINALIZADO: TcxDBImage;
    GroupBox6: TGroupBox;
    Label11: TLabel;
    cxDBImage1: TcxDBImage;
    procedure btnIncluirContaClick(Sender: TObject);
    procedure btnAlterarContaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure dbedtHSPC_CAIXAButtonClick(Sender: TObject);
    procedure dbedtHSPC_CAIXAExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnLigacaoClick(Sender: TObject);
    procedure btnCaixaClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCaixa();
  public
    { Public declarations }
  end;

var
  FrmManHospedagemConf: TFrmManHospedagemConf;

implementation

{$R *.dfm}

uses UClassCaixa, UClassGlobal, UntPesquisar, UDMCaixa, UManCaixa,
  UClassHospedagem, UDMHospedagem, UManHospedagemValores;

{ TFrmManHospedagemConf }

procedure TFrmManHospedagemConf.btnAlterarContaClick(Sender: TObject);
var
  vAberturaApto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not(DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger > 0))then
    Exit;
  vAberturaApto.pInteger01 := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger;
  try
    FrmManCaixa := TFrmManCaixa.Create(Self, 'A', vAberturaApto);
    FrmManCaixa.ShowModal;
  finally
    FrmManCaixa.Release;
  end;
  CarregarDadosCaixa;
end;

procedure TFrmManHospedagemConf.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO.AsString := dlgOpenPicPicture.FileName;
end;

procedure TFrmManHospedagemConf.btnCaixaClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_FEC_CX.AsString := dlgOpenPicPicture.FileName;
end;

procedure TFrmManHospedagemConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração da Hospedagem?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassHospedagem.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagemConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração da Hospedagem?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassHospedagem.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagemConf.btnIncluirContaClick(Sender: TObject);
var
  vAberturaApto: TParametro;
begin
  inherited;
  vAberturaApto.pInteger01 := 0;
  try
    FrmManCaixa := TFrmManCaixa.Create(Self, 'I', vAberturaApto);
    FrmManCaixa.ShowModal;
  finally
    FrmManCaixa.Release;
  end;
end;

procedure TFrmManHospedagemConf.btnLigacaoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenLigacoes.Execute then
    DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO_LIGACAO.AsString := dlgOpenLigacoes.FileName;
end;

procedure TFrmManHospedagemConf.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  edtNomeCaixa.Clear;
  if (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsString = EmptyStr) then
    Exit;

  vCaixa := UClassCaixa.RetornaDadosCaixa(DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger);
  try
    if (Acao = 'F') then
    begin
      if (vCaixa.PCaxId = 0) then
      begin
        MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.Clear;
        dbedtHSPC_CAIXA.SetFocus;
        Exit;
      end;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManHospedagemConf.dbedtHSPC_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtHSPC_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManHospedagemConf.dbedtHSPC_CAIXAExit(Sender: TObject);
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

procedure TFrmManHospedagemConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.IniciarCadastroConf();
    CarregarDadosCaixa;
    dbedtHSPC_CAIXA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
