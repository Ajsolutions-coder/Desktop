unit UFtrColaboradorOcorrencia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  Vcl.StdCtrls, JvExStdCtrls, JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvToolEdit,
  Vcl.Mask, JvExMask, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons;

type
  TfrmFtrColaboradorOcorrencia = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpNumero: TGroupBox;
    edtNumero: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    pnl3: TPanel;
    grpFornecedor: TGroupBox;
    edtCodigoColaborador: TJvComboEdit;
    edtNomeColaborador: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodigoColaboradorExit(Sender: TObject);
    procedure edtCodigoColaboradorButtonClick(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosColaborador;
  public
    { Public declarations }
  end;

var
  frmFtrColaboradorOcorrencia: TfrmFtrColaboradorOcorrencia;
  vStatus, vNumero,vColaborador: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassColaborador, UClassGlobal, UntPesquisar, UClassColaboradorOcorrencia;

procedure TfrmFtrColaboradorOcorrencia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassColaborador.FecharQueryPesquisa;
  Self.Close;
end;

procedure TfrmFtrColaboradorOcorrencia.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassColaboradorOcorrencia.FiltrarQueryVales(vStatus, vNumero, vColaborador, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrColaboradorOcorrencia.CarregarDadosColaborador;
var
  vColaborador: TColaborador;
begin
  if (edtCodigoColaborador.Text = EmptyStr) then
  begin
    edtNomeColaborador.Clear;
    Exit;
  end;
  vColaborador := UClassColaborador.RetornarDadosColaborador(StrToInt(edtCodigoColaborador.Text));
  try
    edtNomeColaborador.Text := vColaborador.ColNome;
    if (vColaborador.ColId = 0) then
    begin
      edtCodigoColaborador.Clear;
      edtNomeColaborador.Clear;
      edtCodigoColaborador.SetFocus;
      raise Exception.Create('Colaborador informado não existe.');
    end;
  finally
    FreeAndNil(vColaborador);
  end;
end;

procedure TfrmFtrColaboradorOcorrencia.edtCodigoColaboradorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa, 750, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaboradores';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoColaborador.Text := UClassColaborador.RetornaQueryPesquisa.FieldByName('col_id').AsString;
        CarregarDadosColaborador;
      end;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrColaboradorOcorrencia.edtCodigoColaboradorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosColaborador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrColaboradorOcorrencia.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TfrmFtrColaboradorOcorrencia.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  // Abrir Query Pesquisa
  UClassColaborador.AbrirQueryPesquisa;
end;

procedure TfrmFtrColaboradorOcorrencia.PreencherFiltros;
begin
  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vNumero          := EmptyStr;
  vColaborador     := EmptyStr;
  vDataInicial  := 0;
  vDataFinal    := 0;
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
    3 : vStatus := 'C';
  end;
  vNumero      := edtNumero.Text;
  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;
  if (edtCodigoColaborador.Text <> EmptyStr) then
    vColaborador := edtCodigoColaborador.Text
end;

end.
