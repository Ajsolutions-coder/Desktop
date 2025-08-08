unit URelVendasProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, JvToolEdit,
  Vcl.Mask, JvExMask, JvExStdCtrls, JvCombobox, System.DateUtils, dxSkinsCore,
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
  TfrmRelVendasProdutos = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpRelatorio: TGroupBox;
    cbbTipo: TJvComboBox;
    grpFiltro: TGroupBox;
    cbbEscolha: TJvComboBox;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpOrdem: TGroupBox;
    cbbOrdem: TJvComboBox;
    grpPISCOFINS: TGroupBox;
    cbbPisCofins: TJvComboBox;
    pnl2: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpProduto: TGroupBox;
    edtProduto: TJvComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    pnl3: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpEstado: TGroupBox;
    cbbEstado: TcxLookupComboBox;
    pnl4: TPanel;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpNatOperacao: TGroupBox;
    edtCodigoNatOperacao: TJvComboEdit;
    edtNatOperacaoDescricao: TcxTextEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoNatOperacaoButtonClick(Sender: TObject);
    procedure edtCodigoNatOperacaoExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtProdutoButtonClick(Sender: TObject);
    procedure edtProdutoExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
    procedure ImprimirRelatorioSintetico();
    procedure ImprimirRelatorioAnalitico();
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosCliente;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosProduto;
    procedure CarregarDadosNaturezaOperacao;

  public
    { Public declarations }
  end;

var
  frmRelVendasProdutos: TfrmRelVendasProdutos;
  vSistema, vTitulo, vStatus,vTipo, vFiltro, vProduto, vGrupo, vMarca, vCliente, vVendedor, vCidade, vEstado, vOrdem, vNatOp, vCodAgrupar: string;
  vDataInicial, vDataFinal: TDate;
  vLinha: Integer;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, UDMEmpresa, UClassEmpresa,
  UntPesquisar, UDMVendedor, UClassVendedor, UDMProdMarca, UClassProdMarca,
  UDMProdGrupo, UClassCliente, UDMCliente, UClassProdGrupo, UClassCidade,
  UDMCidade, UClassNaturezaOperacao, UClassProduto, UDMProduto, UClassEstado, UDMEstado;

{ TfrmRelVendasProdutos }

procedure TfrmRelVendasProdutos.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros; //Preencho as variaveis necessarias
      if (cbbTipo.ItemIndex = 0) then
      begin
        UClassPedidoVenda.AbrirQueryRelVendasProdutos(vSistema, vStatus, vFiltro, vGrupo, vMarca, vProduto, vCliente, vVendedor, vCidade, vEstado, vNatOp, vOrdem, vDataInicial, vDataFinal);
        if (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.RecordCount > 0) then
          ImprimirRelatorioSintetico
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      end
      else
      begin
        UClassPedidoVenda.AbrirQueryRelProdutosVendidos(vSistema, vStatus, vFiltro, vGrupo, vMarca, vProduto, vCliente, vVendedor, vCidade, vEstado, vNatOp, vOrdem, vDataInicial, vDataFinal);
        if (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.RecordCount > 0) then
          ImprimirRelatorioAnalitico
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      end;
    finally
      UClassPedidoVenda.FecharQueryRelVendasProdutosItens;
      UClassPedidoVenda.FecharQueryRelVendasProdutos;
      UClassPedidoVenda.FecharQueryRelProdutosVendidos;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutos.CarregarDadosCliente;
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

procedure TfrmRelVendasProdutos.CarregarDadosGrupo;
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

procedure TfrmRelVendasProdutos.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  edtDescricaoMarca.Clear;
  if (edtCodigoMarca.Text = '0') then
  begin
    edtDescricaoMarca.Text := 'SEM MARCA';
    Exit;
  end;
  if (edtCodigoMarca.Text = EmptyStr) then
  begin
    edtDescricaoMarca.Clear;
    Exit;
  end;
  vProdMarca := UClassProdMarca.RetornaDadosMarca(StrToInt(edtCodigoMarca.Text));
  try
    if (vProdMarca.PMarId = 0) then
    begin
      edtDescricaoMarca.Clear;
      edtCodigoMarca.Clear;
      edtCodigoMarca.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TfrmRelVendasProdutos.CarregarDadosNaturezaOperacao;
var
  vNaturezaOperacao: TNaturezaOperacao;
begin
  edtNatOperacaoDescricao.Clear;
  if (edtCodigoNatOperacao.Text = '0') then
  begin
    edtNatOperacaoDescricao.Text := 'SEM NATUREZA DE OPERAÇÃO';
    Exit;
  end;
  if (edtCodigoNatOperacao.Text = EmptyStr) then
  begin
    edtNatOperacaoDescricao.Clear;
    Exit;
  end;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtCodigoNatOperacao.Text));
  try
    if (vNaturezaOperacao.NopId = 0) then
    begin
      edtCodigoNatOperacao.Clear;
      edtCodigoNatOperacao.SetFocus;
      raise Exception.Create('Natureza Operação informada não existe.');
    end;
    edtCodigoNatOperacao.Text := IntToStr(vNaturezaOperacao.NopId);
    edtNatOperacaoDescricao.Text := vNaturezaOperacao.NopDescricao;
  finally
    FreeAndNil(vNaturezaOperacao);
  end;
end;

procedure TfrmRelVendasProdutos.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (edtProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtProduto.Text));
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtProduto.Clear;
      edtProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmRelVendasProdutos.CarregarDadosVendedor;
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

procedure TfrmRelVendasProdutos.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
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

procedure TfrmRelVendasProdutos.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmRelVendasProdutos.edtCodigoGrupoButtonClick(Sender: TObject);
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

procedure TfrmRelVendasProdutos.edtCodigoGrupoExit(Sender: TObject);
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

procedure TfrmRelVendasProdutos.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelVendasProdutos.edtCodigoMarcaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMarca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutos.edtCodigoNatOperacaoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 970, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza de Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoNatOperacao.Text := UClassNaturezaOperacao.RetornarQueryPesquisa('E').FieldByName('nop_id').AsString;
        CarregarDadosNaturezaOperacao;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoNatOperacao.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutos.edtCodigoNatOperacaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNaturezaOperacao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutos.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TfrmRelVendasProdutos.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelVendasProdutos.edtProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtProduto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutos.edtProdutoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassEstado.FecharQueryLista;
  UClassCidade.FecharQueryLista;
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TfrmRelVendasProdutos.FormShow(Sender: TObject);
begin
  inherited;
   edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipo.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  // Abrir Query Lista Cidade
  UClassCidade.AbrirQueryLista;
  // Abrir Query Lista Estado
  UClassEstado.AbrirQueryLista;
end;

procedure TfrmRelVendasProdutos.ImprimirRelatorioAnalitico;
var
  vTotalFaturado, vTotalCusto, vTotalProduto, vTotalQuebra, vCustoQuebra: Currency;
  vContador, vContadorQuebra: Integer;
  vQuebra: string;
procedure IncrementaLinha();
begin
  if (vLinha = 65) then
    RDprint.Novapagina
  else
    vLinha := vLinha + 1;
end;
begin
  RDprint.Abrir;
  vTotalQuebra    := 0;
  vCustoQuebra    := 0;
  vContadorQuebra := 0;
  vTotalFaturado  := 0;
  vTotalCusto     := 0;
  vContador       := 0;
  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.First;
  while not(DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Eof) do
  begin
    vTotalFaturado   := vTotalFaturado + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency;
    vTotalCusto      := vTotalCusto + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency;
    vTotalQuebra     := vTotalQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency;
    vCustoQuebra     := vCustoQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency;
    vContador        := vContador + 1;
    vContadorQuebra  := vContadorQuebra + 1;

    if (vQuebra <> DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString) then
    begin
      //Atualizo a variavel
      vQuebra := DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString;

      if (cbbEscolha.ItemIndex = 0) then RDprint.ImpF(vLinha, 02, 'GRUPO...: ', [comp12, negrito]);
      if (cbbEscolha.ItemIndex = 1) then RDprint.ImpF(vLinha, 02, 'MARCA...: ', [comp12, negrito]);
      if (cbbEscolha.ItemIndex = 2) then RDprint.ImpF(vLinha, 02, 'CIDADE..: ', [comp12, negrito]);
      if (cbbEscolha.ItemIndex = 3) then RDprint.ImpF(vLinha, 02, 'CLIENTE..: ', [comp12, negrito]);
      if (cbbEscolha.ItemIndex = 4) then RDprint.ImpF(vLinha, 02, 'VENDEDOR: ', [comp12, negrito]);

      RDprint.ImpVal(vLinha, 12, '0000', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_CODIGO.AsInteger, [comp12, negrito]);
      RDprint.ImpF(vLinha, 17, ' - ' + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString, [comp12, negrito]);
      IncrementaLinha;

      RDprint.LinhaH(vLinha, 01, 96, 0, false);
      IncrementaLinha;
    end;

    RDprint.ImpVal(vLinha, 02, '000000000', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_PRODUTO.AsInteger, [comp20]);
    RDprint.ImpF(vLinha, 10, Copy(DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPRD_DESCRICAO.AsString, 01, 60), [comp20]);

    if (cbbPisCofins.ItemIndex = 1) then
    begin
      RDprint.ImpVal(vLinha, 40, '##,##0.00', (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPRD_PIS.AsCurrency * DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency /100), [comp20]);
      RDprint.ImpVal(vLinha, 50, '##,##0.00', (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPRD_COFINS.AsCurrency * DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency /100), [comp20]);
    end;

    RDprint.ImpVal(vLinha, 61, '#####0', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency, [comp20]);
    RDprint.ImpVal(vLinha, 70, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency, [comp20]);
    RDprint.ImpVal(vLinha, 81, '#,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency, [comp20]);
    RDprint.ImpVal(vLinha, 90, '######0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_MARGEM.AsCurrency, [comp20]);
    IncrementaLinha;

    DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Next;

    if ((vQuebra <> DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString) or (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Eof)) then
    begin
      RDprint.LinhaH(vLinha, 01, 96, 0, false);
      IncrementaLinha;
      RDprint.ImpF(vLinha, 02,'TOTAL REGISTRO(S):', [comp20,  negrito]);
      RDprint.ImpF(vLinha, 14, IntToStr(vContadorQuebra), [comp20,  negrito]);
      RDprint.ImpF(vLinha, 55, 'VALOR TOTAL:', [comp20,  negrito]);
      RDprint.ImpVal(vLinha, 70, '##,###,##0.00', vTotalQuebra, [comp20, negrito]);
      RDprint.ImpVal(vLinha, 80, '##,###,##0.00', vCustoQuebra, [comp20, negrito]);
      RDprint.ImpVal(vLinha, 90, '######0.00', (((vTotalQuebra - vCustoQuebra) * 100) / vTotalQuebra), [comp20, negrito]);
      IncrementaLinha;
      RDprint.LinhaH(vLinha, 01, 96, 0, false);
      IncrementaLinha;
      vTotalQuebra := 0;
      vCustoQuebra := 0;
      vContadorQuebra := 0;
    end;
  end;

  RDprint.ImpF(vLinha, 55, 'TOTAL GERAL:', [comp20,  negrito]);
  RDprint.ImpVal(vLinha, 70, '##,###,##0.00', vTotalFaturado, [comp20, negrito]);
  RDprint.ImpVal(vLinha, 80, '##,###,##0.00', vTotalCusto, [comp20, negrito]);
  RDprint.ImpVal(vLinha, 90, '######0.00', (((vTotalFaturado - vTotalCusto) * 100) / vTotalFaturado), [comp20, negrito]);
  IncrementaLinha;

  RDprint.Fechar;
end;

procedure TfrmRelVendasProdutos.ImprimirRelatorioSintetico;
var
  vTotalFaturado, vTotalCusto, vTotalProduto: Currency;
  vContadorQuebra, vContadorProduto, i: Integer;
procedure IncrementaLinha();
begin
  if (vLinha = 65) then
    RDprint.Novapagina
  else
    vLinha := vLinha + 1;
end;
begin
  vTotalFaturado  := 0;
  vTotalCusto     := 0;
  vContadorQuebra := 0;
  i               := 0;
  vContadorProduto := 0;
  RDprint.Abrir;
  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.First;
  while not(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Eof) do
  begin
    i                := i +1;
    vTotalFaturado   := vTotalFaturado + DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency;
    vTotalCusto      := vTotalCusto + DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency;
    vContadorQuebra  := vContadorQuebra + 1;

    RDprint.ImpVal(vLinha, 02, '000000', DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_CODIGO.AsInteger, [comp12]);
    RDprint.ImpF(vLinha, 10, Copy(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_DESCRICAO.AsString, 01, 28), [comp12]);
    if (cbbPisCofins.ItemIndex = 1) then
    begin
      RDprint.ImpVal(vLinha, 38, '##,##0.00', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_PIS.AsCurrency * DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency /100), [comp12]);
      RDprint.ImpVal(vLinha, 48, '##,##0.00', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_COFINS.AsCurrency * DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency /100), [comp12]);
    end;
    RDprint.ImpVal(vLinha, 58, '#####0', DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency, [comp12]);
    RDprint.ImpVal(vLinha, 65, '#,###,##0.00', DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency, [comp12]);
    RDprint.ImpVal(vLinha, 78, '#,###,##0.00', DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency, [comp12]);
    RDprint.ImpVal(vLinha, 91, '##0.00', (((DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency - DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency) * 100) / DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency), [comp12]);
    IncrementaLinha;

    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Next;

  end;

  RDprint.LinhaH(vLinha, 01, 96, 0, false);
  IncrementaLinha;
  RDprint.ImpF(vLinha, 02,'TOTAL REGISTRO(S):', [comp20,  negrito]);
  RDprint.ImpF(vLinha, 14, IntToStr(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.RecordCount), [comp20, negrito]);

  RDprint.ImpF(vLinha, 50,'TOTAL GERAL:', [comp12,  negrito]);
  RDprint.ImpVal(vLinha, 64, '##,###,##0.00', vTotalFaturado, [comp12, negrito]);
  RDprint.ImpVal(vLinha, 78, '#,###,##0.00', vTotalCusto, [comp12, negrito]);
  RDprint.ImpVal(vLinha, 91, '##0.00', (((vTotalFaturado - vTotalCusto) * 100) / vTotalFaturado), [comp12, negrito]);
  IncrementaLinha;
  RDprint.Fechar;
end;

procedure TfrmRelVendasProdutos.PreencherFiltros;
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
  vDataInicial := 0;
  vDataFinal   := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := 'PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text;

  case (cbbEscolha.ItemIndex) of
    0 : vFiltro := 'GRUPO';
    1 : vFiltro := 'MARCA';
    2 : vFiltro := 'CIDADE';
    3 : vFiltro := 'CLIENTE';
    4 : vFiltro := 'VENDEDOR';
  end;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := 'F';
    1 : vStatus := 'A';
    2 : vStatus := 'T';
  end;

  case (cbbTipo.ItemIndex) of
    0 : vTipo := 'S';
    1 : vTipo := 'A';
  end;

  case (cbbSistema.ItemIndex) of
    0 : vSistema := 'T';
    1 : vSistema := 'S';
    2 : vSistema := 'N';
  end;

  vTitulo := vTitulo + ' - SISTEMA: ' + cbbSistema.Text;
  vTitulo := vTitulo + ' - STATUS: ' + cbbStatus.Text;

  if (edtProduto.Text <> EmptyStr) then
  begin
    vProduto  := edtProduto.Text;
    vTitulo := vTitulo + ' - PRODUTO: ' + edtDescricaoProduto.Text;
  end;

  if (edtCodigoGrupo.Text <> EmptyStr) then
  begin
    vGrupo  := edtCodigoGrupo.Text;
    vTitulo := vTitulo + ' - GRUPO: ' + edtDescricaoGrupo.Text;
  end;

  if (edtCodigoMarca.Text <> EmptyStr) then
  begin
    vMarca  := edtCodigoMarca.Text;
    vTitulo := vTitulo + ' - MARCA: ' + edtDescricaoMarca.Text;
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := edtCodigoCliente.Text;
    vTitulo  := vTitulo + ' - CLIENTE: ' + edtNomeCliente.Text;
  end;

  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := edtCodigoVendedor.Text;
    vTitulo   := vTitulo + ' - VENDEDOR: ' + edtNomeVendedor.Text;
  end;

  if (edtCodigoNatOperacao.Text <> EmptyStr) then
  begin
    vNatOp  := edtCodigoNatOperacao.Text;
    vTitulo := vTitulo + ' - NAT. OPERACAO: ' + edtNatOperacaoDescricao.Text;
  end;

  case (cbbOrdem.ItemIndex) of
    0 : vOrdem := 'CUSTO';
    1 : vOrdem := 'MARGEM';
    2 : vOrdem := 'QTDE';
    3 : vOrdem := 'VENDA';
  end;

  if (cbbCidade.Text <> EmptyStr) then
  begin
    vCidade := DMCidade.fdqryLISTA_CIDADECID_ID.AsString;
    vTitulo   := vTitulo + ' - CIDADE: ' + DMCidade.fdqryLISTA_CIDADECID_NOME.AsString;
  end;

  if (cbbEstado.Text <> EmptyStr) then
  begin
    vEstado := DMEstado.fdqryLISTA_ESTADOEST_ID.AsString;
    vTitulo   := vTitulo + ' - UF: ' + DMEstado.fdqryLISTA_ESTADOEST_SIGLA.AsString;
  end;
end;

procedure TfrmRelVendasProdutos.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
{SINTETICO
                               RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 RELATORIO DE VENDAS POR XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX           EMISSAO: 01/01/9999   PAG: 999
------------------------------------------------------------------------------------------------
 CODIGO DESCRICAO XXXXXXXXXXXXXXXXXXXXXXXX               QTDE  VLR FATURADO     VLR CUSTO MARGEM
------------------------------------------------------------------------------------------------
 XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9999999 99.999.999,99 99.999.999,99 999,99
------------------------------------------------------------------------------------------------
                                                 TOTAL GERAL: 99.999.999,99 99.999.999,99 100,00
}
{ANALITICO
                              RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 RELATORIO DE VENDAS POR XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX           EMISSAO: 01/01/9999   PAG: 999
------------------------------------------------------------------------------------------------
 PRODUTO DESCRICAO PRODUTO                  PIS   COFINS    QTDE    VLR VENDA   VLR CUSTO MARGEM
------------------------------------------------------------------------------------------------
 GRUPO: XXXX - XXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
 XXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXX   99.999,99 99.999,99 999999 9.999.999,99 999.999,99 999,99
------------------------------------------------------------------------------------------------
 TOTAL REGISTRO(S): 999999                       TOTAL GRUPO: 99.999.999,99 99.999.999,99 999,99
------------------------------------------------------------------------------------------------
 TOTAL REGISTRO(S): 999999                       TOTAL GERAL: 99.999.999,99 99.999.999,99 999,99
}
  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
  RDprint.ImpF(03, 02, vTitulo, [comp20, negrito]);
  RDprint.ImpF(04, 02, ('RELATORIO PRODUTOS VENDIDOS POR ' + vFiltro + ' ' + cbbTipo.Text), [comp12, negrito]);
  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12,  negrito]);
  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12,  negrito]);
  RDprint.LinhaH(05, 01, 96, 0, false);
  if (cbbTipo.ItemIndex = 0) then
  begin
    RDprint.ImpF(06, 02, 'CODIGO', [comp12, negrito]);
    if (cbbEscolha.ItemIndex <> 3) then
      RDprint.ImpF(06, 10, 'DESCRICAO ' + cbbEscolha.Text, [comp12, negrito])
    else
      RDprint.ImpF(06, 10, 'NOME ' + cbbEscolha.Text, [comp12, negrito]);
    if (cbbPisCofins.ItemIndex = 1) then
    begin
      RDprint.ImpF(06, 44, 'PIS', [comp12, negrito]);
      RDprint.ImpF(06, 50, 'COFINS', [comp12, negrito]);
    end;
    RDprint.ImpF(06, 60, 'QTDE', [comp12, negrito]);
    RDprint.ImpF(06, 65, 'VLR FATURADO', [comp12, negrito]);
    RDprint.ImpF(06, 80, 'VLR CUSTO', [comp12, negrito]);
    RDprint.ImpF(06, 91, 'MARGEM', [comp12, negrito]);
  end
  else
  begin
    RDprint.ImpF(06, 02, 'PRODUTO', [comp12, negrito]);
    if (cbbPisCofins.ItemIndex = 1) then
    begin
      RDprint.ImpF(06, 45, 'PIS', [comp12, negrito]);
      RDprint.ImpF(06, 51, 'COFINS', [comp12, negrito]);
    end;
    RDprint.ImpF(06, 10, 'DECRICAO PRODUTO', [comp12, negrito]);
    RDprint.ImpF(06, 61, 'QTDE', [comp12, negrito]);
    RDprint.ImpF(06, 69, 'VLR VENDA', [comp12, negrito]);
    RDprint.ImpF(06, 80, 'VLR CUSTO', [comp12, negrito]);
    RDprint.ImpF(06, 90, 'MARGEM', [comp12, negrito]);
  end;
  RDprint.LinhaH(07, 01, 96, 0, false);
  vLinha := 8;
end;

end.
