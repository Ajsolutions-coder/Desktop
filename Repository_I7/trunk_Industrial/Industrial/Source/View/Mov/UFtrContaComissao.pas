unit UFtrContaComissao;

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
  JvToolEdit, Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls, JvCombobox;

type
  TfrmFtrContaComissao = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpCodigo: TGroupBox;
    edtCodigoMovimento: TcxTextEdit;
    pnl2: TPanel;
    grpPlanoContas: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    pnl3: TPanel;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicialEmissao: TJvDateEdit;
    edtDataFinalEmissao: TJvDateEdit;
    grpDataAgendamento: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicialAgendamento: TJvDateEdit;
    edtDataFinalAgendamento: TJvDateEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtDataInicialAgendamentoExit(Sender: TObject);
    procedure edtDataInicialEmissaoExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;

  public
    { Public declarations }
  end;

var
  frmFtrContaComissao: TfrmFtrContaComissao;
  vStatus, vTipo, vCodigo, vVendedor: string;
  vDtInicialEmissao, vDtFinalEmissao, vDtInicialAgendamento, vDtFinalAgendamento: TDate;

implementation

uses
  UDMContaComissao, UClassContaComissao, UClassGlobal, UntPesquisar, UDMVendedor, UClassVendedor;

{$R *.dfm}

procedure TfrmFtrContaComissao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrContaComissao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassContaComissao.AbrirQueryFiltro(vStatus, vTipo, vCodigo, vVendedor, vDtInicialEmissao, vDtFinalEmissao, vDtInicialAgendamento, vDtFinalAgendamento);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrContaComissao.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtCodigoVendedor.Text = EmptyStr) then
    Exit;

  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmFtrContaComissao.edtCodigoVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
      end;
      edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrContaComissao.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrContaComissao.edtDataInicialAgendamentoExit(Sender: TObject);
begin
  inherited;
 if ((edtDataInicialAgendamento.Date > 0) and (edtDataFinalAgendamento.Date < edtDataInicialAgendamento.Date)) then
    edtDataFinalAgendamento.Date := edtDataInicialAgendamento.Date;
end;

procedure TfrmFtrContaComissao.edtDataInicialEmissaoExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicialEmissao.Date > 0) and (edtDataFinalEmissao.Date < edtDataInicialEmissao.Date)) then
    edtDataFinalEmissao.Date := edtDataInicialEmissao.Date;
end;

procedure TfrmFtrContaComissao.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
end;

procedure TfrmFtrContaComissao.PreencherFiltros;
begin
  vCodigo   := EmptyStr;
  vVendedor := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'P';
    3 : vStatus := 'C';
  end;

  case cbbTipo.ItemIndex of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'D';
    2 : vTipo := 'C';
  end;

  if (edtCodigoMovimento.Text <> EmptyStr) then
    vCodigo := edtCodigoMovimento.Text;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := edtCodigoVendedor.Text;

  vDtInicialEmissao := edtDataInicialEmissao.Date;
  vDtFinalEmissao   := edtDataFinalEmissao.Date;

  vDtInicialAgendamento := edtDataInicialAgendamento.Date;
  vDtFinalAgendamento   := edtDataFinalAgendamento.Date;
end;

end.
