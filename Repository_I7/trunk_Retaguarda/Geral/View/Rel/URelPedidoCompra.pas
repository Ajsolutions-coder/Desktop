unit URelPedidoCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  JvCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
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
  cxTextEdit, System.DateUtils, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelPedidoCompra = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpRelatorio: TGroupBox;
    cbbTipo: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    grpLocalVenda: TGroupBox;
    cbbLocalVenda: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnl4: TPanel;
    grpPISCOFINS: TGroupBox;
    chkValores: TCheckBox;
    chkPisCofins: TCheckBox;
    grpCliente: TGroupBox;
    edtCodigoFornecedor: TJvComboEdit;
    edtNomeFornecedor: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosFornecedor;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelPedidoCompra: TfrmRelPedidoCompra;
  vDataInicial, vDataFinal: TDate;
  vStatus, vFornecedor, vTipo, vFiltro: string;

implementation

uses
  UClassGlobal, UDMPedidoCompra, UClassPedidoCompra, UntPesquisar, UDMFornecedor, UClassFornecedor;

{$R *.dfm}

procedure TfrmRelPedidoCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;

    try
      UClassPedidoCompra.AbrirQueryRelatorioPedidoCompra(vStatus, vTipo, vFornecedor, vDataInicial, vDataFinal);

      if (DMPedidoCompra.fdqryREL_PED_COMPRA.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
    finally

    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelPedidoCompra.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (edtCodigoFornecedor.Text = EmptyStr) then
  begin
    edtNomeFornecedor.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(edtCodigoFornecedor.Text));
  try
    edtNomeFornecedor.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      edtCodigoFornecedor.Clear;
      edtNomeFornecedor.Clear;
      edtCodigoFornecedor.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TfrmRelPedidoCompra.edtCodigoFornecedorButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelPedidoCompra.edtCodigoFornecedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelPedidoCompra.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  pgcManutencao.ActivePage := tsFiltros;
  cbbTipo.SetFocus;
end;

procedure TfrmRelPedidoCompra.GerarRelatorio;
begin
  try
    DMPedidoCompra.frxREL_PED_COMPRA.variables['vTituloRelatorio'] := QuotedStr('Listagem Pedido de Compra');
    DMPedidoCompra.frxREL_PED_COMPRA.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMPedidoCompra.frxREL_PED_COMPRA.variables['vTipoRel']         := QuotedStr(vTipo);
    DMPedidoCompra.frxREL_PED_COMPRA.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMPedidoCompra.frxREL_PED_COMPRA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelPedidoCompra.PreencherFiltros;
begin
  vStatus        := EmptyStr;
  vTipo          := EmptyStr;
  vFiltro        := EmptyStr;
  vDataInicial   := edtDataInicial.Date;
  vDataFinal     := edtDataFinal.Date;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'E';
    3 : vStatus := 'P';
    4 : vStatus := 'R';
    5 : vStatus := 'C';
  end;

  case (cbbTipo.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  vFiltro := vFiltro + ' - Status: ' + cbbStatus.Text;

  if (edtCodigoFornecedor.Text <> EmptyStr) then
  begin
    vFornecedor := edtCodigoFornecedor.Text;
    vFiltro  := vFiltro + ' - Fornecedor: ' + edtNomeFornecedor.Text;
  end;

end;

end.
