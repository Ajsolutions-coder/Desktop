unit UFtrHospedagem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit,
  JvExStdCtrls, JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, IdGlobal, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TfrmFtrHospedagem = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCodigo: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cbbData: TJvComboBox;
    pnlDatas: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpApto: TGroupBox;
    edtApto: TcxTextEdit;
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoConvenioButtonClick(Sender: TObject);
    procedure edtCodigoConvenioExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente;
    procedure CarregarDadosConvenio;
    procedure PreencherFiltros;
    { Public declarations }
  end;

var
  frmFtrHospedagem: TfrmFtrHospedagem;
  vStatus, vTipoData, vHospedagem, vApartamento, vCliente, vConvenio: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassCliente, UntPesquisar, UDMCliente, UClassGlobal, UClassHospedagem;

{$R *.dfm}

procedure TfrmFtrHospedagem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrHospedagem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassHospedagem.FiltrarQueryHospedagem(vStatus, vTipoData, vHospedagem, vApartamento, vCliente, vConvenio, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrHospedagem.CarregarDadosCliente;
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

procedure TfrmFtrHospedagem.CarregarDadosConvenio;
//var
//  vConvenio: TConvenio;
begin
//  edtNomeConvenio.Clear;
//  if (edtCodigoConvenio.Text = EmptyStr) then
//  begin
//    edtNomeConvenio.Clear;
//    Exit;
//  end;
//  vConvenio := UClassConvenio.RetornaDadosConvenio(StrToIntDef(edtCodigoConvenio.Text, 0));
//  try
//    edtNomeConvenio.Text := vConvenio.PConNome;
//    if (vConvenio.PConId = 0) then
//    begin
//      edtCodigoConvenio.Clear;
//      edtNomeConvenio.Clear;
//      edtCodigoConvenio.SetFocus;
//      raise Exception.Create('Convênio informado não existe.');
//    end;
//  finally
//    FreeAndNil(vConvenio);
//  end;
end;

procedure TfrmFtrHospedagem.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := UClassCliente.RetornaQueryPesquisa.FieldByName('CLI_ID').AsString;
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
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrHospedagem.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmFtrHospedagem.edtCodigoConvenioButtonClick(Sender: TObject);
begin
  inherited;
//  try
//    FrmPesquisar := TFrmPesquisar.Create(Self, UClassConvenio.RetornarQueryPesquisa, 890, 600);
//    try
//      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Convênios';
//      if (FrmPesquisar.ShowModal = mrOk) then
//      begin
//        edtCodigoConvenio.Text := DMConvenio.fdqryPESQUISA_CONVENIOCON_ID.AsString;
//        CarregarDadosConvenio;
//        edtCodigoConvenio.SetFocus;
//      end;
//    finally
//      FrmPesquisar.Release;
//      UClassConvenio.FecharQueryPesquisa;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TfrmFtrHospedagem.edtCodigoConvenioExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvenio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrHospedagem.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vTipoData    := EmptyStr;
  vHospedagem  := EmptyStr;
  vApartamento := EmptyStr;
  vCliente     := EmptyStr;
  vConvenio    := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'R';
    3 : vStatus := 'F';
    4 : vStatus := 'C';
  end;

  if (edtCodigo.Text <> EmptyStr) then
    vHospedagem := edtCodigo.Text;

  if (edtApto.Text <> EmptyStr) then
    vApartamento := edtApto.Text;

  case cbbData.ItemIndex of
    0 : vTipoData := 'RESERVA';
    1 : vTipoData := 'HOSPEDAGEM';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := edtCodigoCliente.Text;

//  if (edtCodigoConvenio.Text <> EmptyStr) then
//    vConvenio := edtCodigoConvenio.Text;
end;

end.
