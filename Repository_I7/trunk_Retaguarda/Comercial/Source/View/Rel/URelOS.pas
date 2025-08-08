unit URelOS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, JvToolEdit, Vcl.Mask,
  JvExMask, System.DateUtils, JvExStdCtrls, JvCombobox, dxSkinsCore,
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
  dxSkinXmas2008Blue;

type
  TfrmRelOS = class(TFrmRelPadrao)
    pnlTopo: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnlBotton: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    pnlCentro2: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpQualData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpQuebra: TGroupBox;
    cbbQuebra: TJvComboBox;
    pnlCentro: TPanel;
    grpTipoServico: TGroupBox;
    edtTipoServico: TJvComboEdit;
    edtDescricaoServico: TcxTextEdit;
    GroupBox3: TGroupBox;
    cbbFinanceiro: TJvComboBox;
    grpListarItens: TGroupBox;
    chkListarItens: TCheckBox;
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtTipoServicoExit(Sender: TObject);
    procedure edtTipoServicoButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosTipoServico();
    procedure PreencherFiltros;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelOS: TfrmRelOS;
  vFiltro, vVendedor, vCliente, vStatus, vTipoData, vQuebra, vFinanceiro, vTipoServico, vListaItens: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UntPesquisar, UClassCliente, UClassGlobal, UDMCliente, UClassVendedor,
  UDMVendedor, UClassOrdemServico, UDMOrdemServico, UClassTipoServico,
  UDMTipoServico;

procedure TfrmRelOS.btnConfirmarClick(Sender: TObject);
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
      UClassOrdemServico.AbrirQueryRelOS(vDataInicial, vDataFinal, vStatus, vTipoData, vVendedor, vCliente, vQuebra, vTipoServico, vFinanceiro, vListaItens);
      UClassOrdemServico.AbrirQueryRelOSItens(vDataInicial, vDataFinal, vStatus, vTipoData, vVendedor, vCliente, vQuebra, vTipoServico, vFinanceiro);
      if (DMOrdemServico.fdqryREL_OS.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);
    finally
      UClassOrdemServico.FecharQueryRelOS;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelOS.CarregarDadosCliente;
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

procedure TfrmRelOS.CarregarDadosTipoServico;
var
  vTipoServico: TTipoServico;
begin
  edtDescricaoServico.Clear;
  if (edtTipoServico.Text = EmptyStr) then
    Exit;
  vTipoServico := UClassTipoServico.RetornaDadosTipoServico(StrToInt(edtTipoServico.Text));
  try
    if (vTipoServico.TpsID = 0) then
    begin
      edtDescricaoServico.Clear;
      edtTipoServico.SetFocus;
      raise Exception.Create('Tipo Serviço informado não cadastrado');
    end;
    edtDescricaoServico.Text := vTipoServico.TpsDescricao;
  finally
    FreeAndNil(vTipoServico);
  end;
end;

procedure TfrmRelOS.CarregarDadosVendedor;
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

procedure TfrmRelOS.edtCodigoClienteButtonClick(Sender: TObject);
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

procedure TfrmRelOS.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmRelOS.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TfrmRelOS.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelOS.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TfrmRelOS.edtTipoServicoButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTipoServico.RetornarQueryPesquisa(), 600, 500);
  FrmPesquisar.Caption := Self.Caption + 'Tipo Serviço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      edtTipoServico.Text := DMTipoServico.fdqryPESQUISA_TIPO_SERVICOTPS_ID.AsString;
      CarregarDadosTipoServico;
    end;
  finally
    FrmPesquisar.Release;
    UClassTipoServico.FecharQueryPesquisa;
  end;
end;

procedure TfrmRelOS.edtTipoServicoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTipoServico;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelOS.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  tsConfRDPrint.TabVisible := False;
  cbbStatus.SetFocus;
end;

procedure TfrmRelOS.GerarRelatorio;
begin
  with DMOrdemServico.frxREL_OS do
  begin
    variables['vDescFiltros']:= QuotedStr(vFiltro);
    variables['vQuebra']:= QuotedStr(vQuebra);
    Variables['vVendedor']   := QuotedStr(vVendedor);
    Variables['vListaItens']   := QuotedStr(vListaItens);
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

procedure TfrmRelOS.PreencherFiltros;
begin
  vStatus       := EmptyStr;
  vTipoData     := EmptyStr;
  vCliente      := EmptyStr;
  vVendedor     := EmptyStr;
  vQuebra       := EmptyStr;
  vTipoServico  := EmptyStr;
  vFinanceiro   := EmptyStr;
  vListaItens   := 'N';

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

  case cbbFinanceiro.ItemIndex of
    0 : vFinanceiro := EmptyStr;
    1 : vFinanceiro := 'S';
    2 : vFinanceiro := 'M';
    3 : vFinanceiro := 'N';
  end;
  if cbbFinanceiro.Text <> EmptyStr then
    vFiltro := vFiltro + ' - Financeiro: ' + cbbFinanceiro.Text;


  //Pego código do tipo servico
  if (edtTipoServico.Text <> EmptyStr) then
  begin
    vTipoServico := edtTipoServico.Text;
    vFiltro := vFiltro + ' - Tipo: ' + edtDescricaoServico.Text;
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

  if (chkListarItens.Checked = True) then
    vListaItens := 'S';
end;

end.
