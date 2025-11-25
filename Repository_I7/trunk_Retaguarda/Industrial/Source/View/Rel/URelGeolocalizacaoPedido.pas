unit URelGeolocalizacaoPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvToolEdit, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, System.DateUtils,
  UClassCliente, UClassVendedor, UntPesquisar, UClassGlobal, UDMCliente, UDMVendedor, UDMRecepcaoPedido,
  UClassRecepcaoPedido, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmRelGeolocalizacaoPedido = class(TFrmRelPadrao)
    pnl1: TPanel;
    gpbPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    gpbStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    gpbQualData: TGroupBox;
    cbbTipoData: TJvComboBox;
    gpbQuebra: TGroupBox;
    cbbQuebra: TJvComboBox;
    pnl3: TPanel;
    gpbVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    pnl2: TPanel;
    gpbCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente();
    procedure CarregarDadosVendedor();
    procedure PreencherFiltros;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  FrmRelGeolocalizacaoPedido: TFrmRelGeolocalizacaoPedido;
  vFiltro, vVendedor, vCliente, vStatus, vTipoData, vQuebra: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

procedure TFrmRelGeolocalizacaoPedido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    //Preencher as variaveis
    PreencherFiltros;
    if (vDataFinal < vDataInicial) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
      end;
    try
      //Gerar Relatório
      //Abrir Query Filtrando
      UClassRecepcaoPedido.AbrirQueryRelGeolocalizacaoPedido(vDataInicial, vDataFinal, vStatus, vTipoData, vVendedor, vCliente, vQuebra);
      if (DMRecepcaoPedido.fdqryREL_GEOLOCALIZACAO_PEDIDO.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);
    finally
      UClassRecepcaoPedido.FecharQueryRelGeolocalizacaoPedido;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelGeolocalizacaoPedido.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmRelGeolocalizacaoPedido.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (edtCodigoVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmRelGeolocalizacaoPedido.edtCodigoClienteButtonClick(Sender: TObject);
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

procedure TFrmRelGeolocalizacaoPedido.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmRelGeolocalizacaoPedido.edtCodigoVendedorButtonClick(Sender: TObject);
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
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelGeolocalizacaoPedido.edtCodigoVendedorExit(Sender: TObject);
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

procedure TFrmRelGeolocalizacaoPedido.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmRelGeolocalizacaoPedido.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;
  cbbStatus.SetFocus;
end;

procedure TFrmRelGeolocalizacaoPedido.GerarRelatorio;
begin
  with DMRecepcaoPedido.frxrprtREL_GEOLOCALIZACAO_PEDIDO do
  begin
    variables['vDescFiltros']:= QuotedStr(vFiltro);
    Variables['vVendedor']   := QuotedStr(vVendedor);
    variables['vNomeEmpresa']:= TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                TGlobal.GetInstance.EmpEndereco + ', ' +
                                TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                TGlobal.GetInstance.CidNome     + ' - ' +
                                TGlobal.GetInstance.EstSigla    + ' - ' +
                                TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
    ShowReport();
  end;
end;

procedure TFrmRelGeolocalizacaoPedido.PreencherFiltros;
begin
  vStatus       := EmptyStr;
  vTipoData     := EmptyStr;
  vCliente      := EmptyStr;
  vVendedor     := EmptyStr;
  vQuebra       := EmptyStr;

  case cbbTipoData.ItemIndex of
    0 : vTipoData := 'Emissão';
    1 : vTipoData := 'Entrega';
    2 : vTipoData := 'Previsão';
    3 : vTipoData := 'Faturamento';
  end;

  case cbbQuebra.ItemIndex of
    0 : vQuebra := 'C';
    1 : vQuebra := 'V';
  end;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  vFiltro := vTipoData +': ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : begin vStatus := 'A'; vFiltro := vFiltro + ' - Status: ABERTO'; end;
    2 : begin vStatus := 'E'; vFiltro := vFiltro + ' - Status: ENTREGUE'; end;
    3 : begin vStatus := 'F'; vFiltro := vFiltro + ' - Status: FATURADO'; end;
    4 : begin vStatus := 'C'; vFiltro := vFiltro + ' - Status: CANCELADO'; end;
  end;

  //Pego código do cliente
  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := edtCodigoCliente.Text;
    vFiltro := vFiltro + ' - Cliente: ' + edtNomeCliente.Text;
  end;

  //Pego código do vendedor
  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    vFiltro := vFiltro + ' - Vendedor: ' + edtNomeVendedor.Text;
  end;
end;

end.
