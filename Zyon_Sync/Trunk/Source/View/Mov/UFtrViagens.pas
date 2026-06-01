unit UFtrViagens;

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
  cxTextEdit, JvToolEdit, Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox;

type
  TfrmFtrViagens = class(TFrmManPadrao)
    pnlTitulo: TPanel;
    pnlStatus: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDataSaida: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpVeiculos: TGroupBox;
    edtCodVeiculos: TJvComboEdit;
    edtNomeVeiculo: TcxTextEdit;
    pnlMotorista: TPanel;
    grpMotorista: TGroupBox;
    edtCodMotorista: TJvComboEdit;
    edtNomeMotorista: TcxTextEdit;
    pnlEnfermeiro: TPanel;
    grpEnfermeiro: TGroupBox;
    edtCodEnfermeiro: TJvComboEdit;
    edtNomeEnfermeiro: TcxTextEdit;
    edtPlaca: TcxTextEdit;
    grpCidade: TGroupBox;
    edtCodCidade: TJvComboEdit;
    edtNomeCidade: TcxTextEdit;
    procedure edtCodVeiculosButtonClick(Sender: TObject);
    procedure edtCodVeiculosExit(Sender: TObject);
    procedure edtCodMotoristaExit(Sender: TObject);
    procedure edtCodEnfermeiroExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodMotoristaButtonClick(Sender: TObject);
    procedure edtCodEnfermeiroButtonClick(Sender: TObject);
    procedure edtCodCidadeButtonClick(Sender: TObject);
    procedure edtCodCidadeExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosEnfermeiro;
    procedure CarregarDadosMotorista;
    procedure CarregarDadosVeiculo;
    procedure CarregarDadosCidade;
    procedure PreencherFiltros();

  public
    { Public declarations }
  end;

var
  frmFtrViagens: TfrmFtrViagens;
  vDtInicial, vDtFinal: TDate;
  vStatus, vVeiculo, vMotorista, vEnfermeiro, vCidade: string;

implementation

uses
  UntPesquisar, UClassGlobal, UDMCidade, UClassCidade, UDMEnfermeiro, UClassEnfermeiro, UDMMotorista, UClassMotorista, UClassViagens,
  UClassPaciente;

{$R *.dfm}

procedure TfrmFtrViagens.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrViagens.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDtFinal < vDtInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Viagem Final não pode ser menor que a Data Viagem Inicial - VERIFIQUE!!!');
    end;
    UClassViagens.FiltrarQueryListaViagens(vStatus,
                                           vVeiculo,
                                           vMotorista,
                                           vEnfermeiro,
                                           vCidade,
                                           vDtInicial,
                                           vDtFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrViagens.CarregarDadosCidade;
Var
  vDadosCid: TCidade;
begin
  edtNomeCidade.Clear;
  vDadosCid := TCidade.Create;
  try
    if (edtCodCidade.Text = EmptyStr) then
      exit;
    vDadosCid := UClassCidade.RetornarDadosCidade(StrToIntDef(edtCodCidade.Text, 0), EmptyStr);
    edtNomeCidade.Text := vDadosCid.CidNome + ' - ' + vDadosCid.CidUF;

    // se Não encontrar CIDADE para o ID informado
    if (vDadosCid.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      edtCodCidade.Clear;
      edtCodCidade.SetFocus;
    end;
  finally
    vDadosCid.Free;
  end;
end;

procedure TfrmFtrViagens.CarregarDadosEnfermeiro;
var
  vDadosEnf: TEnfermeiro;
begin
  edtNomeEnfermeiro.Clear;
  if (edtCodEnfermeiro.Text = EmptyStr) then
    Exit;
  vDadosEnf := UClassEnfermeiro.RetornaDadosEnfermeiro(StrToIntDef(edtCodEnfermeiro.Text, 0));
  edtNomeEnfermeiro.Text := vDadosEnf.PEnfNome;
  if (vDadosEnf.PEnfId = 0) then
  begin
    edtCodEnfermeiro.Clear;
    edtCodEnfermeiro.SetFocus;
    raise Exception.Create('Enfermeiro informado não existe.');
  end;
end;

procedure TfrmFtrViagens.CarregarDadosMotorista;
var
  vDadosMot: TMotorista;
begin
  edtNomeMotorista.Clear;
  if (edtCodMotorista.Text = EmptyStr) then
    Exit;
  vDadosMot := UClassMotorista.RetornaDadosMotorista(StrToIntDef(edtCodMotorista.Text, 0));
  edtNomeMotorista.Text := vDadosMot.PMotNome;
  if (vDadosMot.PMotId = 0) then
  begin
    edtCodMotorista.Clear;
    edtCodMotorista.SetFocus;
    raise Exception.Create('Motorista informado não existe.');
  end;
end;

procedure TfrmFtrViagens.CarregarDadosVeiculo;
var
  vDadosVei: TVeiculo;
begin
  edtPlaca.Clear;
  edtNomeVeiculo.Clear;
  if (edtCodVeiculos.Text = EmptyStr) then
    Exit;
  vDadosVei := UClassVeiculo.RetornarDadosVeiculo(StrToIntDef(edtCodVeiculos.Text, 0));
  edtNomeVeiculo.Text := vDadosVei.PVeiDescricao;
  edtPlaca.Text := vDadosVei.PVeiPlaca;
  if (vDadosVei.PVeiId = 0) then
  begin
    edtCodVeiculos.Clear;
    edtCodVeiculos.SetFocus;
    raise Exception.Create('Veículo informado não existe.');
  end;
end;

procedure TfrmFtrViagens.edtCodCidadeButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCidade.RetornaQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cidades';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCidade.Text := DMCidade.fdqryPESQUISA_CIDADECID_ID.AsString;
        CarregarDadosCidade;
        edtCodCidade.SetFocus;
      end
      else
        edtCodCidade.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCidade.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrViagens.edtCodCidadeExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrViagens.edtCodEnfermeiroButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassEnfermeiro.RetornaQueryPesquisa, 1050, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Enfermeiros';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodEnfermeiro.Text := DMEnfermeiro.fdqryPESQUISA_ENFERMEIROENF_ID.AsString;
        CarregarDadosEnfermeiro;
        edtCodEnfermeiro.SetFocus;
      end
      else
        edtCodEnfermeiro.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassEnfermeiro.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrViagens.edtCodEnfermeiroExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEnfermeiro;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrViagens.edtCodMotoristaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassMotorista.RetornaQueryPesquisa, 1080, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Motoristas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodMotorista.Text := DMMotorista.fdqryPESQUISA_MOTORISTAMOT_ID.AsString;
        CarregarDadosMotorista;
        edtCodMotorista.SetFocus;
      end
      else
        edtCodMotorista.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassMotorista.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrViagens.edtCodMotoristaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMotorista;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrViagens.edtCodVeiculosButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 820, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodVeiculos.Text := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsString;
        CarregarDadosVeiculo;
        edtCodVeiculos.SetFocus;
      end
      else
        edtCodVeiculos.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrViagens.edtCodVeiculosExit(Sender: TObject);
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

procedure TfrmFtrViagens.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
end;

procedure TfrmFtrViagens.PreencherFiltros;
begin
  vStatus     := EmptyStr;
  vVeiculo    := EmptyStr;
  vMotorista  := EmptyStr;
  vEnfermeiro := EmptyStr;
  vCidade     := EmptyStr;
  vDtInicial  := 0;
  vDtFinal    := 0;

  case (cbbStatus.ItemIndex) of
    0: vStatus := EmptyStr;
    1: vStatus := 'D';
    2: vStatus := 'F';
    3: vStatus := 'C';
  end;

  vDtInicial  := edtDataInicial.Date;
  vDtFinal    := edtDataFinal.Date;

  if (edtCodVeiculos.Text <> EmptyStr) then
    vVeiculo := edtCodVeiculos.Text;

  if (edtCodMotorista.Text <> EmptyStr) then
    vMotorista := edtCodMotorista.Text;

  if (edtCodEnfermeiro.Text <> EmptyStr) then
    vEnfermeiro := edtCodEnfermeiro.Text;

  if (edtCodCidade.Text <> EmptyStr) then
    vCidade := edtCodCidade.Text;
end;

end.
