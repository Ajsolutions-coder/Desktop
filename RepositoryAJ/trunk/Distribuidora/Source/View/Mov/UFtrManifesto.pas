unit UFtrManifesto;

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
  TfrmFtrManifesto = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpFormaEmissao: TGroupBox;
    grpNumeroNF: TGroupBox;
    edtNumero: TcxTextEdit;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCondutor: TJvComboEdit;
    edtCondutorNome: TcxTextEdit;
    pnl3: TPanel;
    grpFornecedor: TGroupBox;
    edtVeiculo: TJvComboEdit;
    edtVeiculoNome: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    cbbFormaEmissao: TJvComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCondutorButtonClick(Sender: TObject);
    procedure edtCondutorExit(Sender: TObject);
    procedure edtVeiculoButtonClick(Sender: TObject);
    procedure edtVeiculoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCondutor;
    procedure CarregarDadosVeiculo;
  public
    { Public declarations }
  end;

var
  frmFtrManifesto: TfrmFtrManifesto;
  vStatus, vNumero, vFormaEmissao, vCondutor, vVeiculo: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassManifestoEletronico, UClassGlobal, UntPesquisar, UClassTransportador,
  UClassVeiculo, UDMTransportador, UDMVeiculo;

procedure TfrmFtrManifesto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrManifesto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassManifestoEletronico.FiltrarQueryListaManifesto(vStatus, vFormaEmissao, vNumero, vCondutor, vVeiculo, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrManifesto.CarregarDadosCondutor;
var
  vCondutor: TTransportador;
begin
  if (edtCondutor.Text = EmptyStr) then
  begin
    edtCondutorNome.Clear;
    Exit;
  end;
  vCondutor := UClassTransportador.RetornarDadosTransportador(StrToInt(edtCondutor.Text));
  try
    edtCondutorNome.Text := vCondutor.TranspRSocialNome;
    if (vCondutor.TranspId = 0) then
    begin
      edtCondutor.Clear;
      edtCondutorNome.Clear;
      edtCondutor.SetFocus;
      raise Exception.Create('Condutor informado não existe.');
    end;
  finally
    FreeAndNil(vCondutor);
  end;
end;

procedure TfrmFtrManifesto.CarregarDadosVeiculo;
var
  vVeiculo: TVeiculo;
begin
  if (edtVeiculo.Text = EmptyStr) then
  begin
    edtVeiculoNome.Clear;
    Exit;
  end;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(StrToInt(edtVeiculo.Text));
  try
    edtVeiculoNome.Text := vVeiculo.VeiDescricao;
    if (vVeiculo.VeiId = 0) then
    begin
      edtVeiculo.Clear;
      edtVeiculoNome.Clear;
      edtVeiculo.SetFocus;
      raise Exception.Create('Veículo informado não existe.');
    end;
  finally
    FreeAndNil(vVeiculo);
  end;
end;

procedure TfrmFtrManifesto.edtCondutorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransportador.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Condutor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCondutor.Text := UClassTransportador.RetornaQueryPesquisa.FieldByName('TRANSP_ID').AsString;
        CarregarDadosCondutor;
        edtCondutor.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassTransportador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransportador.fdqryTB_TRANSPORTADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrManifesto.edtCondutorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCondutor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrManifesto.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TfrmFtrManifesto.edtVeiculoButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículo';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtVeiculo.Text := UClassVeiculo.RetornarQueryPesquisa.FieldByName('VEI_ID').AsString;
        CarregarDadosVeiculo;
        edtVeiculo.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVeiculo.fdqryTB_VEICULO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrManifesto.edtVeiculoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrManifesto.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
end;

procedure TfrmFtrManifesto.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vNumero          := EmptyStr;
  vCondutor        := EmptyStr;
  vVeiculo         := EmptyStr;
  vFormaEmissao    := EmptyStr;
  vDataInicial  := 0;
  vDataFinal    := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'G';
    3 : vStatus := 'V';
    4 : vStatus := 'A';
    5 : vStatus := 'T';
    6 : vStatus := 'E';
    7 : vStatus := 'C';
    8 : vStatus := 'R';
  end;

  if (cbbFormaEmissao.ItemIndex > 0) then
    vFormaEmissao := IntToStr(cbbFormaEmissao.ItemIndex)
  else
    vFormaEmissao := EmptyStr;

  vNumero      := edtNumero.Text;

  if (edtCondutor.Text <> EmptyStr) then
    vCondutor  := edtCondutor.Text
  else
    vCondutor := EmptyStr;

  if (edtVeiculo.Text <> EmptyStr) then
    vVeiculo   := edtVeiculo.Text
  else
    edtVeiculo.Text := EmptyStr;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
end;

end.
