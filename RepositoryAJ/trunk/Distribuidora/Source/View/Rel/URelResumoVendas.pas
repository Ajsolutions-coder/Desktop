unit URelResumoVendas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, JvToolEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils, JvDockGlobals, UClassGlobal,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxUIAClasses,
  dxSkinWXI;

type
  TfrmRelResumoVendas = class(TFrmRelPadrao)
    pnlOpcoes: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    pnlVendedor: TPanel;
    GroupBox1: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpOpcao: TGroupBox;
    cbbOpcao: TJvComboBox;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosCliente;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmRelResumoVendas: TfrmRelResumoVendas;
  vTitulo, vTipo, vFiltro, vVendedor, vCliente: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassVendedor, UDMVendedor, UntPesquisar, UDMCliente, UClassCliente;


{$R *.dfm}

procedure TfrmRelResumoVendas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros; //Preencho as variaveis necessarias

    if (cbbOpcao.ItemIndex = 0) then
    begin
      try
        UClassVendedor.AbrirQueryRelResumoVendas(vTipo,
                                                 vVendedor,
                                                 vCliente,
                                                 vDataInicial,
                                                 vDataFinal);
        if (DMVendedor.fdqryREL_RESUMO_VENDAS.RecordCount > 0) then
          GerarRelatorio
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      finally
        DMVendedor.fdqryREL_RESUMO_VENDAS.Close;
      end;
    end
    else
    if (cbbOpcao.ItemIndex = 1) then
    begin
      try
        UClassVendedor.AbrirQueryRelResumoVendasAnalitico(vTipo,
                                                          vVendedor,
                                                          vCliente,
                                                          vDataInicial,
                                                          vDataFinal);
        if (DMVendedor.fdqryREL_RESUMO_ANALITICO.RecordCount > 0) then
          GerarRelatorio
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      finally
        DMVendedor.fdqryREL_RESUMO_ANALITICO.Close;
      end;
    end
    else
    if (cbbOpcao.ItemIndex = 2) then
    begin
      try
        UClassVendedor.AbrirQueryRelResumoVendasAnaliticoItem(vTipo,
                                                              vVendedor,
                                                              vCliente,
                                                              vDataInicial,
                                                              vDataFinal);

        if (DMVendedor.fdqryREL_RESUMO_ITENS.RecordCount > 0) then
          GerarRelatorio
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      finally
        DMVendedor.fdqryREL_RESUMO_ANALITICO.Close;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelResumoVendas.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = '0') then
  begin
    edtNomeCliente.Text := 'SEM CLIENTE';
    Exit;
  end;
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    if (vCliente.CliId = 0) then
    begin
      edtCodigoCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
    edtCodigoCliente.Text := IntToStr(vCliente.CliId);
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmRelResumoVendas.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtCodigoVendedor.Text = '0') then
  begin
    edtNomeVendedor.Text := 'SEM VENDEDOR';
    Exit;
  end;
  if (edtCodigoVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    if (vVendedor.VdrId = 0) then
    begin
      edtCodigoVendedor.Clear;
      edtCodigoVendedor.SetFocus;
      raise Exception.Create('Vendedor informado não existe.');
    end;
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelResumoVendas.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa(), 970, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosVendedor;
        edtCodigoCliente.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelResumoVendas.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmRelResumoVendas.edtCodigoVendedorButtonClick(Sender: TObject);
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
        edtCodigoVendedor.SetFocus;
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

procedure TfrmRelResumoVendas.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelResumoVendas.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbOpcao.SetFocus;
end;

procedure TfrmRelResumoVendas.GerarRelatorio;
var
  vVlrDevol, vVlrComDev: currency;
begin
  try
    //Valor devolvido
    vVlrDevol := 0;
    vVlrComDev := 0;
    vVlrDevol := UClassVendedor.RetornaResumoVendasDevolvido('TOTAL', vVendedor, vCliente, vDataInicial, vDataFinal);
    vVlrComDev := UClassVendedor.RetornaResumoVendasDevolvido('COMISSAO', vVendedor, vCliente, vDataInicial, vDataFinal);

    if (cbbOpcao.ItemIndex = 0) then
    begin
      DMVendedor.frxREL_RESUMO_VENDAS.variables['vTituloRelatorio'] := QuotedStr('Resumo de Vendas(Pré-venda/Pedidos) Resumido');
      DMVendedor.frxREL_RESUMO_VENDAS.variables['vDescFiltros']     := QuotedStr(vTitulo);
      DMVendedor.frxREL_RESUMO_VENDAS.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMVendedor.frxREL_RESUMO_VENDAS.variables['vDevolucao']       := QuotedStr(FormatFloat('##,##0.00', vVlrDevol));
      DMVendedor.frxREL_RESUMO_VENDAS.variables['vComissao']        := QuotedStr(FormatFloat('##,##0.00', vVlrComDev));
      DMVendedor.frxREL_RESUMO_VENDAS.ShowReport();
    end
    else
    if (cbbOpcao.ItemIndex = 1) then
    begin
      DMVendedor.frxREL_RESUMO_ANALITICO.variables['vTituloRelatorio'] := QuotedStr('Resumo de Vendas(Pré-venda/Pedidos) Sintético');
      DMVendedor.frxREL_RESUMO_ANALITICO.variables['vDescFiltros']     := QuotedStr(vTitulo);
      DMVendedor.frxREL_RESUMO_ANALITICO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMVendedor.frxREL_RESUMO_ANALITICO.variables['vDevolucao']       := QuotedStr(FormatFloat('##,##0.00', vVlrDevol));
      DMVendedor.frxREL_RESUMO_ANALITICO.variables['vComissao']        := QuotedStr(FormatFloat('##,##0.00', vVlrComDev));
      DMVendedor.frxREL_RESUMO_ANALITICO.ShowReport();
    end
    else
    if (cbbOpcao.ItemIndex = 2) then
    begin
      DMVendedor.frxREL_RESUMO_ITENS.variables['vTituloRelatorio'] := QuotedStr('Resumo de Vendas(Pré-venda/Pedidos) Analítico');
      DMVendedor.frxREL_RESUMO_ITENS.variables['vDescFiltros']     := QuotedStr(vTitulo);
      DMVendedor.frxREL_RESUMO_ITENS.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
//      DMVendedor.frxREL_RESUMO_ITENS.variables['vDevolucao']       := QuotedStr(FormatFloat('##,##0.00', vVlrDevol));
//      DMVendedor.frxREL_RESUMO_ITENS.variables['vComissao']        := QuotedStr(FormatFloat('##,##0.00', vVlrComDev));
      DMVendedor.frxREL_RESUMO_ITENS.ShowReport();
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelResumoVendas.PreencherFiltros;
begin
  vTipo          := EmptyStr;
  vFiltro        := EmptyStr;
  vTitulo        := EmptyStr;
  vVendedor      := EmptyStr;
  vCliente       := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (cbbTipo.ItemIndex = 0) then
    vTitulo := 'Vendas Emitidas: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text
  else
    vTitulo := 'Vendas Faturadas: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  case (cbbTipo.ItemIndex) of
    0 : vTipo := 'E';
    1 : vTipo := 'F';
  end;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    vTitulo   := vTitulo + ' / VENDEDOR: ' + edtNomeVendedor.Text;
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := edtCodigoCliente.Text;
    vTitulo   := vTitulo + ' / CLIENTE: ' + edtNomeVendedor.Text;
  end;

end;

end.
