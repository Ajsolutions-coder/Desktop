unit URelGraficoVendasGeral;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, System.DateUtils, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelGraficoVendasGeral = class(TFrmRelPadrao)
    pnl4: TPanel;
    pnl3: TPanel;
    pnlGrupo: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    pnlSistema: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    grpLocalVenda: TGroupBox;
    cbbLocalVenda: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpRelatorio: TGroupBox;
    cbbTipo: TJvComboBox;
    grpDevolucao: TGroupBox;
    chkDevolucao: TCheckBox;
    grpOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpFiltro: TGroupBox;
    cbbEscolha: TJvComboBox;
    grpCusto: TGroupBox;
    cbbCusto: TJvComboBox;
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure CarregarDadosGrupo;
    procedure CarregarDadosVendedor;
    procedure PreencherFiltros;
  public
    { Public declarations }
  end;

var
  frmRelGraficoVendasGeral: TfrmRelGraficoVendasGeral;
  vTitulo, vStatus,vTipo, vFiltro, vProduto, vGrupo, vMarca, vCliente, vVendedor, vCidade, vEstado, vOrdem, vNatOp, vCodAgrupar: string;
  vSistema, vLocalVenda, vGrupoCliente, vPiscofins, vQualCusto, vRegiao: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UntPesquisar, UDMProdGrupo, UClassProdGrupo, UClassGlobal, UDMPedidoVenda, UClassPedidoVenda, UDMGrafico, UManGrafico, UClassGrafico, UDMVendedor, UClassVendedor;

{$R *.dfm}

procedure TfrmRelGraficoVendasGeral.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros; //Preencho as variaveis necessarias
    UClassPedidoVenda.AbrirQueryRelVendasProdutos(vSistema,
                                                  vStatus,
                                                  vFiltro,
                                                  vGrupo,
                                                  EmptyStr,
                                                  vMarca,
                                                  vProduto,
                                                  vCliente,
                                                  vVendedor,
                                                  vCidade,
                                                  vEstado,
                                                  vNatOp,
                                                  vOrdem,
                                                  vGrupoCliente,
                                                  EmptyStr,
                                                  EmptyStr,
                                                  vPiscofins,
                                                  vQualCusto,
                                                  vRegiao,
                                                  'S',
                                                  'S',
                                                  'S',
                                                  'S',
                                                  vDataInicial,
                                                  vDataFinal);

    if (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.RecordCount > 0) then
    begin
      //Preparo a tabela do grafico
      UClassGrafico.Grafico_AbrirQuery;
      try
        DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.First;
        while not(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Eof) do
        begin
          if (cbbOrdem.ItemIndex = 0) then
          begin
            UClassGrafico.Grafico_Acrescentar_Dados(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_CODIGO.AsString + ' - ' +
                                                    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_DESCRICAO.AsString,
                                                    (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency -
                                                    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QTDE_DEV.AsCurrency),
                                                    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency,
                                                    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency);
          end
          else
          begin
          UClassGrafico.Grafico_Acrescentar_Dados(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_CODIGO.AsString + ' - ' +
                                                  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_DESCRICAO.AsString,
                                                  (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency -
                                                  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_DEVOLVIDO.AsCurrency),
                                                  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency,
                                                  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency);
          end;
          DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Next;
        end;
        DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.First;
        try
          frmManGrafico := TfrmManGrafico.Create(Self, 'Análise de quantidade vendida Por Grupo', 'Período de ' + edtDataInicial.Text + ' à ' + edtDataFinal.Text);
          //frmManGrafico.rgTipo.ItemIndex := 2;
          frmManGrafico.ShowModal;
        finally
          frmManGrafico.Release;
        end;
      finally
        UClassGrafico.Grafico_FecharQuery;
      end;
    end
    else
      MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelGraficoVendasGeral.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  edtDescricaoGrupo.Clear;
  if (edtCodigoGrupo.Text = '0') then
  begin
    edtDescricaoGrupo.Text := 'SEM GRUPO';
    Exit;
  end;
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmRelGraficoVendasGeral.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtCodigoVendedor.Text = '0') then
  begin
    edtNomeVendedor.Text := 'SEM GRUPO';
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
    edtNomeVendedor.Text := vVendedor.VdrRSocialNome;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TfrmRelGraficoVendasGeral.edtCodigoGrupoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelGraficoVendasGeral.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelGraficoVendasGeral.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TfrmRelGraficoVendasGeral.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelGraficoVendasGeral.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassVendedor.FecharQueryLista;
end;

procedure TfrmRelGraficoVendasGeral.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbSistema.SetFocus;
  tsConfRDPrint.TabVisible := False;
  UClassProdGrupo.AbrirQueryLista;
  UClassVendedor.AbrirQueryLista;
end;

procedure TfrmRelGraficoVendasGeral.PreencherFiltros;
begin
  vStatus      := EmptyStr;
  vTipo        := EmptyStr;
  vFiltro      := EmptyStr;
  vTitulo      := EmptyStr;
  vProduto     := EmptyStr;
  vGrupo       := EmptyStr;
  vMarca       := EmptyStr;
  vCliente     := EmptyStr;
  vVendedor    := EmptyStr;
  vCidade      := EmptyStr;
  vEstado      := EmptyStr;
  vNatOp       := EmptyStr;
  vOrdem       := EmptyStr;
  vSistema     := EmptyStr;
  vLocalVenda  := EmptyStr;
  vRegiao      := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := 'PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text;
  vStatus := 'F';

  case (cbbTipo.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  case (cbbSistema.ItemIndex) of
    0 : vSistema := 'S';
    1 : vSistema := 'N';
  end;

  case (cbbSistema.ItemIndex) of
    0 : vLocalVenda := 'C';
    1 : vLocalVenda := 'O';
  end;

  case (cbbCusto.ItemIndex) of
    0 : vQualCusto := 'N';
    1 : vQualCusto := 'M';
  end;

  case (cbbOrdem.ItemIndex) of
    0 : vOrdem := 'QTDE';
    1 : vOrdem := 'VENDA';
  end;

  case (cbbEscolha.ItemIndex) of
    0 : vFiltro := 'GRUPO';
    1 : vFiltro := 'VENDEDOR';
  end;

  vTitulo := vTitulo + ' - SISTEMA: ' + cbbSistema.Text;
  vTitulo := vTitulo + ' - STATUS: ' + cbbStatus.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupo  := edtCodigoGrupo.Text;
    vTitulo := vTitulo + ' - GRUPO: ' + edtDescricaoGrupo.Text;
  end;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor  := edtCodigoVendedor.Text;
    vTitulo := vTitulo + ' - Vendedor: ' + edtNomeVendedor.Text;
  end;
end;

end.
