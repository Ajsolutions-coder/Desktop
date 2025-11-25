unit UFtrBoleto;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.ExtCtrls, JvCombobox,
  cxTextEdit, JvToolEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Mask, JvExMask, JvExStdCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmFtrBoleto = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDocumento: TGroupBox;
    edtDocumento: TcxTextEdit;
    grpOrigem: TGroupBox;
    cbbOrigem: TJvComboBox;
    pnl2: TPanel;
    grpData: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpRemessa: TGroupBox;
    edtRemessa: TcxTextEdit;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpCodigoOrigem: TGroupBox;
    edtOrigemID: TcxTextEdit;
    Panel1: TPanel;
    grpCliente: TGroupBox;
    edtCodCliente: TJvComboEdit;
    edtCli_Nome_RazaoSocial: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodClienteButtonClick(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  FrmFtrBoleto: TFrmFtrBoleto;
  vDocumento, vStatus, vRemessa, vOrigem, vOrigemID, vTipo, vCliente: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassBoleto, UClassGlobal, UClassCliente, UntPesquisar, UDMCliente;

{ TFrmFtrBoleto }

procedure TFrmFtrBoleto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrBoleto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Data Documento Final não pode ser menor que a Data Documento Inicial - VERIFIQUE!!!');
    end;
    UClassBoleto.FiltrarQueryListaBoletos(vDocumento,
                                          vStatus,
                                          vRemessa,
                                          vOrigem,
                                          vOrigemID,
                                          vTipo,
                                          EmptyStr,
                                          vDataInicial,
                                          vDataFinal,
                                          0,
                                          StrToIntDef(vCliente,0));
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBoleto.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodCliente.Text = EmptyStr) then
  begin
    edtCli_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodCliente.Text));
  try
    edtCli_Nome_RazaoSocial.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodCliente.Clear;
      edtCli_Nome_RazaoSocial.Clear;
      edtCodCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrBoleto.edtCodClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa('T'), 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrBoleto.edtCodClienteExit(Sender: TObject);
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

procedure TFrmFtrBoleto.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vDocumento       := EmptyStr;
  vRemessa         := EmptyStr;
  vOrigem          := EmptyStr;
  vOrigemID        := EmptyStr;
  vTipo            := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;
  cbbStatus.SetFocus;
end;

procedure TFrmFtrBoleto.PreencherFiltros;
begin
  case (cbbStatus.ItemIndex) of
    0: vStatus := EmptyStr;
    1: vStatus := 'A';
    2: vStatus := 'B';
    3: vStatus := 'E';
    4: vStatus := 'T';
    5: vStatus := 'C';
  end;
  vDocumento := Trim(edtDocumento.Text);
  vRemessa := Trim(edtRemessa.Text);

  case (cbbOrigem.ItemIndex) of
    0: vOrigem := EmptyStr;
    1: vOrigem := 'VENDA';
    2: vOrigem := 'PDV';
  end;

  case (cbbTipoData.ItemIndex) of
    0: vTipo := 'B';
    1: vTipo := 'D';
    2: vTipo := 'V';
  end;

  vOrigemID := Trim(edtOrigemID.Text);
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;
  vCliente := Trim(edtCodCliente.Text);
end;

end.
