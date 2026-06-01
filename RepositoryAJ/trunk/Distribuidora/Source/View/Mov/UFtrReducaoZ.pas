unit UFtrReducaoZ;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, dxSkinsCore,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus,
  cxButtons;

type
  TfrmFtrReducaoZ = class(TFrmManPadrao)
    pnl1: TPanel;
    grpCodigo: TGroupBox;
    edtCodigo: TcxTextEdit;
    pnl2: TPanel;
    grpCOO: TGroupBox;
    edtCOO: TcxTextEdit;
    grpCRZ: TGroupBox;
    edtCRZ: TcxTextEdit;
    grpPeriodo: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpECF: TGroupBox;
    edtECF: TJvComboEdit;
    edtImpressora: TcxTextEdit;
    edtNumeroSerie: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtECFButtonClick(Sender: TObject);
    procedure edtECFExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosECF;
  public
    { Public declarations }
  end;

var
  frmFtrReducaoZ: TfrmFtrReducaoZ;
  vCodigo, vCOO, vCRZ, vCodigoECF: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassReducaoZ, UntPesquisar, UDMReducaoZ, UClassECF, UClassGlobal;

procedure TfrmFtrReducaoZ.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassReducaoZ.FecharQueryListaECF;
  Self.Close;
end;

procedure TfrmFtrReducaoZ.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    UClassReducaoZ.FiltrarQueryReducaoZ(vCodigo, vCOO, vCRZ, vCodigoECF, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrReducaoZ.CarregarDadosECF;
var
  vECF: TECF;
begin
  if (edtECF.Text = EmptyStr) then
  begin
    edtImpressora.Clear;
    edtNumeroSerie.Clear;
    Exit;
  end;
  vECF := UClassECF.RetornarDadosECF(StrToInt(edtECF.Text));
  try
    if (vECF.ECFId = 0) then
    begin
      edtImpressora.Clear;
      edtECF.Clear;
      edtNumeroSerie.Clear;
      edtECF.SetFocus;
      raise Exception.Create('ECF informada não existe.');
    end;
    edtImpressora.Text  := vECF.ECFDescricao;
    edtNumeroSerie.Text := vECF.ECFNumeroSerie;
  finally
    FreeAndNil(vECF);
  end;
end;

procedure TfrmFtrReducaoZ.edtECFButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMReducaoZ.fdqryPESQUISA_ECF, 810, 500);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'ECF';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtECF.Text := DMReducaoZ.fdqryPESQUISA_ECFECF_ID.AsString;
      CarregarDadosECF;
      edtECF.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmFtrReducaoZ.edtECFExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosECF;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrReducaoZ.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigo.SetFocus;
  // Abrir Query Lista
  UClassReducaoZ.AbrirQueryLista;
  UClassReducaoZ.AbrirQueryListaECF;
end;

procedure TfrmFtrReducaoZ.PreencherFiltros;
begin
  vCodigo          := EmptyStr;
  vCOO             := EmptyStr;
  vCRZ             := EmptyStr;
  vCodigoECF       := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;
  vCodigo          := edtCodigo.Text;
  vCOO             := edtCOO.Text;
  vCRZ             := edtCRZ.Text;
  vCodigoECF       := edtECF.Text;
  vDataInicial     := edtDataInicial.Date;
  vDataFinal       := edtDataFinal.Date;
end;

end.
