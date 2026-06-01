unit UFtrOSBalanca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls,
  JvCombobox, UClassTecnico, UClassCliente, UClassGlobal, UntPesquisar,
  UDMTecnico, UDMCliente, UClassOSBalanca, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrOsBalanca = class(TFrmManPadrao)
    pnl1: TPanel;
    grpQualData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpCodigoOrdem: TGroupBox;
    edtCodigoServico: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    pnl3: TPanel;
    grpFornecedor: TGroupBox;
    edtCodigoTecnico: TJvComboEdit;
    edtNomeTecnico: TcxTextEdit;
    procedure edtCodigoTecnicoExit(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoTecnicoButtonClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosTecnico;
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  FrmFtrOsBalanca: TFrmFtrOsBalanca;
  vStatus, vCodigo, vCliente, vTecnico, vQualData: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

{ TFrmFtrOsBalanca }

procedure TFrmFtrOsBalanca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrOsBalanca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassOSBalanca.FiltrarQueryOrdemServico(vStatus, vCodigo, vCliente, vTecnico, vQualData, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrOsBalanca.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigoCliente.Clear;
      edtNomeCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrOsBalanca.CarregarDadosTecnico;
var
  vTecnico: TTecnico;
begin
  if (edtCodigoTecnico.Text = EmptyStr) then
  begin
    edtNomeTecnico.Clear;
    Exit;
  end;
  vTecnico := UClassTecnico.RetornarDadosTecnico(StrToInt(edtCodigoTecnico.Text));
  try
    edtNomeTecnico.Text := vTecnico.TeclNome;
    if (vTecnico.TecId = 0) then
    begin
      edtCodigoTecnico.Clear;
      edtNomeTecnico.Clear;
      edtCodigoTecnico.SetFocus;
      raise Exception.Create('Técnico informado não existe.');
    end;
  finally
    FreeAndNil(vTecnico);
  end;
end;

procedure TFrmFtrOsBalanca.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        edtCodigoCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrOsBalanca.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrOsBalanca.edtCodigoTecnicoButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTecnico.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Técnico';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoTecnico.Text := DMTecnico.fdqryPESQUISA_TECNICOTEC_ID.AsString;
        CarregarDadosTecnico;
        edtCodigoTecnico.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassTecnico.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrOsBalanca.edtCodigoTecnicoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTecnico;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrOsBalanca.PreencherFiltros;
begin
    // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vCodigo          := EmptyStr;
  vCliente         := EmptyStr;
  vTecnico         := EmptyStr;
  vQualData        := EmptyStr;

  vDataInicial  := 0;
  vDataFinal    := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'E';
    3 : vStatus := 'F';
    4 : vStatus := 'C';
  end;

  vCodigo := edtCodigoServico.Text;

  case cbbTipoData.ItemIndex of
    0 : vQualData := 'EMISSAO';
    1 : vQualData := 'FECHADA';
    2 : vQualData := 'FATURADA';
  end;

  vDataInicial  := edtDataInicial.Date;
  vDataFinal    := edtDataFinal.Date;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente   := edtCodigoCliente.Text
  else
    vCliente := EmptyStr;

  if (edtCodigoTecnico.Text <> EmptyStr) then
    vTecnico   := edtCodigoTecnico.Text
  else
    vTecnico := EmptyStr;
end;

end.
