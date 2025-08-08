unit UFtrEmpCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvExStdCtrls, JvCombobox, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask,
  JvExMask, JvToolEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, Vcl.Menus, cxButtons;

type
  TfrmFtrEmpCliente = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoPessoa: TGroupBox;
    cbbTipoPessoa: TJvComboBox;
    grpCodigoCliente: TGroupBox;
    edtCodigo: TcxTextEdit;
    grpIeRg: TGroupBox;
    edtIeRg: TcxTextEdit;
    pnl2: TPanel;
    grpCnpjCpf: TGroupBox;
    edtCnpjCpf: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    pnl3: TPanel;
    grpMarca: TGroupBox;
    edtCodigoTabela: TJvComboEdit;
    edtDescricaoTabela: TcxTextEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoTabelaButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoTabelaExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure CarregarDadosVendedor;
    procedure CarregarDadosTabelaPreco;
    procedure PreencherFiltros;
  public
    { Public declarations }
  end;

var
  frmFtrEmpCliente: TfrmFtrEmpCliente;
  vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade, vTabelaPreco, vVendedor: string;

implementation

{$R *.dfm}

uses UClassCidade, UntPesquisar, UClassGlobal,
  UClassTabelaPreco, UDMTabelaPreco, UClassCliente, UDMCidade;

procedure TfrmFtrEmpCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmFtrEmpCliente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    UClassCliente.FiltrarQueryEmpCliente(vCodigo, vStatus, vTipoPessoa, vIeRg, vCnpjCpf, vCidade, vTabelaPreco, vVendedor, 'S');
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrEmpCliente.CarregarDadosTabelaPreco;
var
  vTabelaPreco: TTabelaPreco;
begin
  if (edtCodigoTabela.Text = EmptyStr) then
  begin
    edtDescricaoTabela.Clear;
    Exit;
  end;
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(StrToInt(edtCodigoTabela.Text));
  try
    edtCodigoTabela.Text := IntToStr(vTabelaPreco.TbpId);
    edtDescricaoTabela.Text := vTabelaPreco.TbpDescricao;
  finally
    FreeAndNil(vTabelaPreco);
  end;
end;

procedure TfrmFtrEmpCliente.CarregarDadosVendedor;
begin
end;

procedure TfrmFtrEmpCliente.edtCodigoTabelaButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoTabela.Text := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsString;
      CarregarDadosTabelaPreco;
      edtCodigoTabela.SetFocus;
    end
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmFtrEmpCliente.edtCodigoTabelaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmFtrEmpCliente.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmFtrEmpCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassTabelaPreco.FecharQueryLista;
  UClassCidade.FecharQueryLista;
end;

procedure TfrmFtrEmpCliente.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  UClassCidade.AbrirQueryLista;
end;

procedure TfrmFtrEmpCliente.PreencherFiltros;
begin
  vCodigo      := EmptyStr;
  vStatus      := EmptyStr;
  vTipoPessoa  := EmptyStr;
  vIeRg        := EmptyStr;
  vCnpjCpf     := EmptyStr;
  vCidade      := EmptyStr;
  vTabelaPreco := EmptyStr;
  vVendedor    := EmptyStr;

  vCodigo := edtCodigo.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbTipoPessoa.ItemIndex of
    0 : vTipoPessoa := EmptyStr;
    1 : vTipoPessoa := 'F';
    2 : vTipoPessoa := 'J';
  end;

  vIeRg    := edtIeRg.Text;
  vCnpjCpf := edtCnpjCpf.Text;

  if (cbbCidade.Text <> EmptyStr) then
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsString;

  if (edtCodigoVendedor.Text <> EmptyStr) then
    vVendedor := edtCodigoVendedor.Text;

  if (edtCodigoTabela.Text <> EmptyStr) then
    vTabelaPreco := edtCodigoTabela.Text;
end;

end.
