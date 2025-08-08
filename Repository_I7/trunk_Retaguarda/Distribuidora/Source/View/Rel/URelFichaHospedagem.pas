unit URelFichaHospedagem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvExStdCtrls, JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelFichaHospedagem = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbbTipoChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente;
    procedure PreencherFiltros;
    procedure GerarRelatorio();
  public
    { Public declarations }
    vHospedagem: Integer;
  end;

var
  frmRelFichaHospedagem: TfrmRelFichaHospedagem;
  vTipo: string;
  vCliente: Integer;

implementation

uses
  UntPesquisar, UDMHospedagem, UClassHospedagem, UClassCliente, UClassGlobal;

{$R *.dfm}

procedure TfrmRelFichaHospedagem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      UClassHospedagem.AbrirQueryRelFichaHospede(vHospedagem, vCliente, vTipo);
      if (DMHospedagem.fdqryREL_FICHA_HOSP.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      DMHospedagem.fdqryREL_FICHA_HOSP.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelFichaHospedagem.CarregarDadosCliente;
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

procedure TfrmRelFichaHospedagem.cbbTipoChange(Sender: TObject);
begin
  inherited;
  if (cbbTipo.ItemIndex = 0) then
    grpCliente.Enabled := False
  else
    grpCliente.Enabled := True;
end;

procedure TfrmRelFichaHospedagem.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassHospedagem.RetornaQueryPesquisaFicha(vHospedagem), 650, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMHospedagem.fdqryPESQUISA_FICHAHHOS_CLIENTE.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      DMHospedagem.fdqryPESQUISA_FICHA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelFichaHospedagem.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmRelFichaHospedagem.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  cbbTipo.SetFocus;
end;

procedure TfrmRelFichaHospedagem.GerarRelatorio;
begin
  try
    DMHospedagem.frxREL_FICHA_HOSP.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMHospedagem.frxREL_FICHA_HOSP.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelFichaHospedagem.PreencherFiltros;
begin
  vTipo    := EmptyStr;
  vCliente := 0;

  case cbbTipo.ItemIndex of
    0 : vTipo := 'T';
    1 : vTipo := 'I';
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente := StrToInt(edtCodigoCliente.Text);
end;

end.
