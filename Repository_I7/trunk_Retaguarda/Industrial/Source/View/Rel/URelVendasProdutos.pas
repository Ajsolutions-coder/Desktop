unit URelVendasProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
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
  dxSkinXmas2008Blue, FireDAC.Comp.Client, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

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
    pnl2: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpProduto: TGroupBox;
    edtProduto: TJvComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    pnl3: TPanel;
    pnl4: TPanel;
    grpLocalVenda: TGroupBox;
    cbbLocalVenda: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpPISCOFINS: TGroupBox;
    chkValores: TCheckBox;
    chkPisCofins: TCheckBox;
    lblOutrasDespesas: TLabel;
    grpClassificacao: TGroupBox;
    edtCodigoClassificacao: TJvComboEdit;
    edtDescClassificacao: TcxTextEdit;
    Panel1: TPanel;
    GroupBox4: TGroupBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    grpNatOperacao: TGroupBox;
    edtCodigoNatOperacao: TJvComboEdit;
    edtNatOperacaoDescricao: TcxTextEdit;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpDevolucao: TGroupBox;
    chkDevolucao: TCheckBox;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    grpEstado: TGroupBox;
    cbbEstado: TcxLookupComboBox;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    tsClassificacao: TTabSheet;
    Panel2: TPanel;
    grpSelecao: TGroupBox;
    lbl4: TLabel;
    Label9: TLabel;
    edtCodigoEscolha: TJvComboEdit;
    edtNomeEscolha: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    dsSelecao: TDataSource;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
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
    procedure edtCodigoClassificacaoButtonClick(Sender: TObject);
    procedure edtCodigoClassificacaoExit(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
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
    procedure CarregarDadosClassificacao();
    procedure CarregarDadosClassificacaoEscolha();
    function RetornaValorTotalRelatorio(): Currency;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteGrupo(pGrupo: integer): Boolean;

  public
    { Public declarations }
  end;

var
  frmRelVendasProdutos: TfrmRelVendasProdutos;
  vTitulo, vStatus,vTipo, vFiltro, vProduto, vGrupo, vMarca, vCliente, vVendedor, vCidade, vEstado, vOrdem, vNatOp, vCodAgrupar: string;
  vSistema, vLocalVenda, vClassificacao: string;
  vDataInicial, vDataFinal: TDate;
  vLinha: Integer;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, UDMEmpresa, UClassEmpresa,
  UntPesquisar, UDMVendedor, UClassVendedor, UDMProdMarca, UClassProdMarca,
  UDMProdGrupo, UClassCliente, UDMCliente, UClassProdGrupo, UClassCidade,
  UDMCidade, UClassNaturezaOperacao, UClassProduto, UDMProduto, UClassClassificacao, UDMClassificacao, UDMBase;

{ TfrmRelVendasProdutos }

procedure TfrmRelVendasProdutos.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros; //Preencho as variaveis necessarias
      if (cbbTipo.ItemIndex = 0) then
      begin
        UClassPedidoVenda.AbrirQueryRelVendasProdutos(vSistema,
                                                      vLocalVenda,
                                                      vStatus,
                                                      vFiltro,
                                                      vGrupo,
                                                      vMarca,
                                                      vProduto,
                                                      vCliente,
                                                      vVendedor,
                                                      vCidade,
                                                      vEstado,
                                                      vNatOp,
                                                      vClassificacao,
                                                      vOrdem,
                                                      vDataInicial,
                                                      vDataFinal);
        if (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.RecordCount > 0) then
          ImprimirRelatorioSintetico
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      end
      else
      begin
        UClassPedidoVenda.AbrirQueryRelProdutosVendidos(vSistema,
                                                        vLocalVenda,
                                                        vStatus,
                                                        vFiltro,
                                                        vGrupo,
                                                        vMarca,
                                                        vProduto,
                                                        vCliente,
                                                        vVendedor,
                                                        vCidade,
                                                        vEstado,
                                                        vNatOp,
                                                        vClassificacao,
                                                        vOrdem,
                                                        vDataInicial,
                                                        vDataFinal);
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

procedure TfrmRelVendasProdutos.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (fdmSelecao.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      fdmSelecao.Delete;
      fdmSelecao.Refresh;
    end;
  end;
end;

procedure TfrmRelVendasProdutos.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if VerificaSeExisteGrupo(StrToIntDef(edtCodigoEscolha.Text, 0)) then
  begin
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
  end
  else
  begin
    edtCodigoClassificacao.Clear;
    edtDescClassificacao.Clear;
    InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0), Trim(edtNomeEscolha.Text));
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelVendasProdutos.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TfrmRelVendasProdutos.CarregarDadosClassificacao;
var
  vClassificacao: TClassificacao;
begin
  edtDescClassificacao.Clear;
  if (edtCodigoClassificacao.Text = EmptyStr) then
    Exit;
  vClassificacao := UClassClassificacao.RetornaDadosClassificacao(StrToInt(edtCodigoClassificacao.Text));
  try
    if (vClassificacao.ClaId = 0) then
    begin
      MessageDlg('Classificação não encontrada, verifique!', mtWarning, [mbOk], 0);
      edtCodigoClassificacao.Clear;
      edtCodigoClassificacao.SetFocus;
      Exit;
    end;
    edtDescClassificacao.Text := vClassificacao.ClaDescricao;
  finally
    FreeAndNil(vClassificacao);
  end;
end;

procedure TfrmRelVendasProdutos.CarregarDadosClassificacaoEscolha;
var
  vClassificacao: TClassificacao;
begin
  edtNomeEscolha.Clear;
  if (edtCodigoEscolha.Text = EmptyStr) then
    Exit;
  vClassificacao := UClassClassificacao.RetornaDadosClassificacao(StrToInt(edtCodigoEscolha.Text));
  try
    if (vClassificacao.ClaId = 0) then
    begin
      MessageDlg('Classificação não encontrada, verifique!', mtWarning, [mbOk], 0);
      edtCodigoEscolha.Clear;
      edtCodigoEscolha.SetFocus;
      Exit;
    end;
    edtNomeEscolha.Text := vClassificacao.ClaDescricao;
  finally
    FreeAndNil(vClassificacao);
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

procedure TfrmRelVendasProdutos.edtCodigoClassificacaoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClassificacao.RetornarQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Classificação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoClassificacao.Text := DMClassificacao.fdqryPESQUISA_CLASSIFICACAOCLA_ID.AsString;
        CarregarDadosClassificacao;
        edtCodigoClassificacao.SetFocus;
      end
      else
        edtCodigoClassificacao.SetFocus;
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

procedure TfrmRelVendasProdutos.edtCodigoClassificacaoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosClassificacao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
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

procedure TfrmRelVendasProdutos.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClassificacao.RetornarQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Classificação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMClassificacao.fdqryPESQUISA_CLASSIFICACAOCLA_ID.AsString;
        CarregarDadosClassificacaoEscolha;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassClassificacao.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutos.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosClassificacaoEscolha;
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

procedure TfrmRelVendasProdutos.FecharTabelaSelecao;
begin
  fdmSelecao.Close;
end;

procedure TfrmRelVendasProdutos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCidade.FecharQueryLista;
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
  FecharTabelaSelecao;
end;

procedure TfrmRelVendasProdutos.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  PreparaTabelaSelecao;
  pgcManutencao.ActivePage := tsFiltros;
  cbbTipo.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  // Abrir Query Lista Cidade para Lookup
  UClassCidade.AbrirQueryLista;
end;

procedure TfrmRelVendasProdutos.ImprimirRelatorioAnalitico;
var
  vTotalFaturado, vTotalCusto, vTotalProduto, vTotalQuebra, vCustoQuebra, vDevolQuebra, vTotalDevol, vQtdeTotal, vQtdeQuebra, vGeralPrazo: Currency;
  vTotalNormal, vTotalPrevisao, vQuebraNormal, vQuebraPrevisao, vTotalGeral, vGeralNormal, vGeralPrevisao, vGeralQtdeNor, vGeralQtdePre: Currency;
  vContador, vContadorQuebra, vQuebraPrazo, vGeralQuebra : Integer;
  vQuebra, vTituloQuebra: string;
procedure IncrementaLinha();
begin
  if (vLinha = 65) then
    //RDprint.Novapagina
  else
    vLinha := vLinha + 1;
end;
begin
//  RDprint.Abrir;
//  vQtdeTotal      := 0;
//  vQtdeQuebra      := 0;
//  vTotalQuebra    := 0;
//  vCustoQuebra    := 0;
//  vDevolQuebra    := 0;
//  vContadorQuebra := 0;
//  vTotalFaturado  := 0;
//  vTotalCusto     := 0;
//  vTotalDevol     := 0;
//  vContador       := 0;
//  vTotalNormal    := 0;
//  vTotalPrevisao  := 0;
//  vQuebraNormal   := 0;
//  vQuebraPrevisao := 0;
//  vQuebraPrazo    := 0;
//  vTotalGeral     := RetornaValorTotalRelatorio;
//  vGeralNormal    := 0;
//  vGeralPrazo     := 0;
//  vGeralQuebra    := 0;
//  vGeralPrevisao  := 0;
//  vGeralQtdePre   := 0;
//  vGeralQtdeNor   := 0;
//
//  DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.First;
//  while not(DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Eof) do
//  begin
//    if (chkDevolucao.Checked = True) then
//    begin
//      vQtdeQuebra     := vQtdeQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency -
//                                           DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QTDE_DEV.AsCurrency;
//
//      vQtdeTotal     := vQtdeTotal   + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency -
//                                           DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QTDE_DEV.AsCurrency;
//
//      vTotalFaturado   := vTotalFaturado + (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency -
//                                           DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency);
//
//      vTotalCusto      := vTotalCusto + (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency -
//                                         DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_DEV.AsCurrency);
//
//      vTotalQuebra     := vTotalQuebra + (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency -
//                                          DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency);
//
//      vCustoQuebra     := vCustoQuebra + (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency -
//                                          DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_DEV.AsCurrency);
//
//      if (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_NORMAL.AsCurrency > 0) then
//      begin
//        vQuebraNormal := vQuebraNormal + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_NORMAL.AsCurrency -
//                                           DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QTDE_DEV.AsCurrency;
//
//        vTotalNormal := vTotalNormal + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VLR_NORMAL.AsCurrency;
//      end;
//
//      if (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_PREVISTO.AsCurrency > 0) then
//      begin
//        vQuebraPrevisao  := vQuebraPrevisao + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_PREVISTO.AsCurrency -
//                                             DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QTDE_DEV.AsCurrency;
//
//        vTotalPrevisao := vTotalPrevisao + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VLR_PREVISTO.AsCurrency;
//      end;
//    end
//    else
//    begin
//      vTotalFaturado  := vTotalFaturado + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency;
//      vTotalCusto     := vTotalCusto + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency;
//      vTotalQuebra    := vTotalQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency;
//      vCustoQuebra    := vCustoQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency;
//      vQtdeQuebra     := vQtdeQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency;
//      vQtdeTotal      := vQtdeTotal + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency;
//
//      if (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_NORMAL.AsCurrency > 0) then
//      begin
//        vQuebraNormal   := vQuebraNormal + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_NORMAL.AsCurrency;
//        vTotalNormal    := vTotalNormal + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VLR_NORMAL.AsCurrency;
//      end;
//
//      if (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_PREVISTO.AsCurrency > 0) then
//      begin
//        vQuebraPrevisao   := vQuebraPrevisao + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_PREVISTO.AsCurrency;
//        vTotalPrevisao    := vTotalPrevisao + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VLR_PREVISTO.AsCurrency;
//      end;
//
//      vQuebraPrevisao := vQuebraPrevisao + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_SALDO_PREVISTO.AsCurrency;
//    end;
//
//    vTotalDevol      := vTotalDevol + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency;
//    vDevolQuebra     := vDevolQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency;
//
//    vContador        := vContador + 1;
//    vContadorQuebra  := vContadorQuebra + 1;
//    vQuebraPrazo     := vQuebraPrazo + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_PRAZO_MEDIO.AsInteger;
//
//    if (vQuebra <> DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString) then
//    begin
//      //Atualizo a variavel
//      vQuebra := DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString;
//
//      if (cbbEscolha.ItemIndex = 0) then vTituloQuebra := 'GRUPO: ';
//      if (cbbEscolha.ItemIndex = 1) then vTituloQuebra := 'MARCA: ';
//      if (cbbEscolha.ItemIndex = 2) then vTituloQuebra := 'CIDADE: ';
//      if (cbbEscolha.ItemIndex = 3) then vTituloQuebra := 'CLIENTE: ';
//      if (cbbEscolha.ItemIndex = 4) then vTituloQuebra := 'VENDEDOR: ';
//      if (cbbEscolha.ItemIndex = 5) then vTituloQuebra := 'CLASSIFICACAO: ';
//
//      vTituloQuebra := vTituloQuebra + FormatFloat('000', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_CODIGO.AsInteger);
//      vTituloQuebra := vTituloQuebra + ' - ' + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString;
//
////      RDprint.ImpF(vLinha, 02, vTituloQuebra, [comp12, negrito]);
////      IncrementaLinha;
////
////      RDprint.LinhaH(vLinha, 01, 96, 0, false);
////      IncrementaLinha;
//    end;
//
////    RDprint.ImpVal(vLinha, 02, '000000000', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_PRODUTO.AsInteger, [comp20]);
////    RDprint.ImpF(vLinha, 10, Copy(DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPRD_DESCRICAO.AsString, 01, 54), [comp20]);
////
////    if (chkDevolucao.Checked = True) then
////    begin
////      RDprint.ImpVal(vLinha, 57, '#####0', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency -
////                                           DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QTDE_DEV.AsCurrency, [comp20]);
////    end
////    else
////    begin
////      RDprint.ImpVal(vLinha, 57, '#####0', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency, [comp20]);
////    end;
////
////    if (chkValores.Checked = True) then
////    begin
////      RDprint.ImpVal(vLinha, 62, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency, [comp20]);
////
////      if (chkDevolucao.Checked = True) then
////      begin
////        RDprint.ImpVal(vLinha, 71, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency -
////                                                    DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency, [comp20]);
////
////        RDprint.ImpVal(vLinha, 80, '##,###,##0.00', ((DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency -
////                                                      DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency) /
////                                                      DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency), [comp20]);
////
////        RDprint.ImpVal(vLinha, 89, '##0.000', (((DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency -
////                                                       DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency) * 100) / vTotalGeral)  , [comp20]);
////
////        RDprint.ImpVal(vLinha, 95, '##0', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_PRAZO_MEDIO.AsCurrency, [comp20]);
////      end
////      else
////      begin
////        RDprint.ImpVal(vLinha, 71, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency, [comp20]);
////
////        RDprint.ImpVal(vLinha, 80, '##,###,##0.00', (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency /
////                                                    DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency), [comp20]);
////
////        RDprint.ImpVal(vLinha, 89, '##0.000', ((DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency * 100) / vTotalGeral), [comp20]);
////
////        RDprint.ImpVal(vLinha, 95, '##0', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_PRAZO_MEDIO.AsCurrency, [comp20]);
////      end;
////
////    end;
////    IncrementaLinha;
//
//    DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Next;
//
//    if ((vQuebra <> DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString) or (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Eof)) then
//    begin
//      vGeralQuebra   := vGeralQuebra + 1;
//      vGeralPrazo    := vGeralPrazo + TGlobal.GetInstance.Arredondar((vQuebraPrazo / vContadorQuebra), 0);
//      vGeralQtdeNor  := vGeralQtdeNor + vQuebraNormal;
//      vGeralQtdePre  := vGeralQtdePre + vQuebraPrevisao;
//      vGeralNormal   := vGeralNormal + vTotalNormal;
//      vGeralPrevisao := vGeralPrevisao + vTotalPrevisao;
//
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//
//      RDprint.ImpF(vLinha, 02,'TOTAL REGISTRO(S):', [comp20,  negrito]);
//      RDprint.ImpF(vLinha, 14, IntToStr(vContadorQuebra), [comp20,  negrito]);
//
//      if (chkValores.Checked = True) then
//      begin
//        RDprint.ImpF(vLinha, 39, 'TOTAL..:', [comp20,  negrito]);
//        RDprint.ImpVal(vLinha, 57, '#####0', vQtdeQuebra, [comp20, negrito]);
//        RDprint.ImpVal(vLinha, 62, '##,###,##0.00', vDevolQuebra, [comp20, negrito]);
//        RDprint.ImpVal(vLinha, 71, '##,###,##0.00', vTotalQuebra, [comp20, negrito]);
//        RDprint.ImpVal(vLinha, 89, '##0.000', 100, [comp20, negrito]);
//        RDprint.ImpVal(vLinha, 95, '##0', TGlobal.GetInstance.Arredondar((vQuebraPrazo / vContadorQuebra), 0), [comp20, negrito]);
//      end;
//      IncrementaLinha;
//
//      RDprint.ImpF(vLinha, 35, 'TOTAL NORMAL..:', [comp20,  negrito]);
//      RDprint.ImpVal(vLinha, 57, '#####0', vQuebraNormal, [comp20, negrito]);
//      RDprint.ImpVal(vLinha, 71, '##,###,##0.00', vTotalNormal, [comp20, negrito]);
//
//      if (vTotalNormal > 0) then
//        RDprint.ImpVal(vLinha, 89, '##0.000', ((vTotalNormal * 100) / vTotalQuebra), [comp20, negrito]);
//
//        //RDprint.ImpVal(vLinha, 89, '##0.000', ((vTotalNormal * 100) / vTotalGeral), [comp20, negrito]);
//      IncrementaLinha;
//
//      RDprint.ImpF(vLinha, 35, 'TOTAL PREVISAO:', [comp20,  negrito]);
//      RDprint.ImpVal(vLinha, 57, '#####0', vQuebraPrevisao, [comp20, negrito]);
//      RDprint.ImpVal(vLinha, 71, '##,###,##0.00', vTotalPrevisao, [comp20, negrito]);
//
//      if (vTotalPrevisao > 0) then
//        RDprint.ImpVal(vLinha, 89, '##0.000', ((vTotalPrevisao * 100) / vTotalQuebra), [comp20, negrito]);
//      IncrementaLinha;
//
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//
//      vQtdeQuebra     := 0;
//      vTotalQuebra    := 0;
//      vCustoQuebra    := 0;
//      vDevolQuebra    := 0;
//      vQuebraNormal   := 0;
//      vQuebraPrevisao := 0;
//      vTotalNormal    := 0;
//      vTotalPrevisao  := 0;
//      vContadorQuebra := 0;
//      vQuebraPrazo    := 0;
//    end;
//  end;
//
//  if (chkValores.Checked = True) then
//  begin
//    RDprint.ImpF(vLinha, 35, ' TOTAL GERAL..:', [comp20,  negrito]);
//    RDprint.ImpVal(vLinha, 57, '#####0', vQtdeTotal, [comp20, negrito]);
//    RDprint.ImpVal(vLinha, 62, '##,###,##0.00', vTotalDevol, [comp20, negrito]);
//    RDprint.ImpVal(vLinha, 71, '##,###,##0.00', vTotalFaturado, [comp20, negrito]);
//    RDprint.ImpVal(vLinha, 89, '##0.000', 100, [comp20, negrito]);
//    RDprint.ImpVal(vLinha, 95, '##0', TGlobal.GetInstance.Arredondar((vGeralPrazo / vGeralQuebra), 0), [comp20, negrito]);
//  end;
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 35, 'NORMAL GERAL..:', [comp20,  negrito]);
//  RDprint.ImpVal(vLinha, 57, '#####0', vGeralQtdeNor, [comp20, negrito]);
//  RDprint.ImpVal(vLinha, 71, '##,###,##0.00', vGeralNormal, [comp20, negrito]);
//
//  if (vGeralNormal > 0) then
//    RDprint.ImpVal(vLinha, 89, '##0.000', ((vGeralNormal * 100) / vTotalFaturado), [comp20, negrito]);
//  IncrementaLinha;
//
//  RDprint.ImpF(vLinha, 35, 'PREVISAO GERAL:', [comp20,  negrito]);
//  RDprint.ImpVal(vLinha, 57, '#####0', vGeralQtdePre, [comp20, negrito]);
//  RDprint.ImpVal(vLinha, 71, '##,###,##0.00', vGeralPrevisao, [comp20, negrito]);
//
//  if (vGeralPrevisao > 0) then
//    RDprint.ImpVal(vLinha, 89, '##0.000', ((vGeralPrevisao * 100) / vTotalFaturado), [comp20, negrito]);
//
//  IncrementaLinha;
//
//  RDprint.Fechar;
end;

procedure TfrmRelVendasProdutos.ImprimirRelatorioSintetico;
var
  vTotalFaturado, vTotalCusto, vTotalProduto, vTotalGeral : Currency;
  vTotalDevolvido, vValorDevolvido, vQtdeDevolvido, vCustoDevolvido, vQtdeTotal: Currency;
  vContadorQuebra, vContadorProduto, i: Integer;
procedure IncrementaLinha();
begin
  if (vLinha = 65) then
//    RDprint.Novapagina
  else
    vLinha := vLinha + 1;
end;
begin
//  i := 0;
//  vQtdeTotal      := 0;
//  vTotalFaturado := 0;
//  vTotalCusto := 0;
//  vTotalProduto := 0;
//  vTotalDevolvido := 0;
//  vValorDevolvido := 0;
//  vQtdeDevolvido := 0;
//  vCustoDevolvido := 0;
//  vContadorQuebra := 0;
//  vContadorProduto := 0;
//  vTotalGeral := RetornaValorTotalRelatorio;
//  RDprint.Abrir;
//  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.First;
//  while not(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Eof) do
//  begin
//    i := i +1;
//    vTotalFaturado   := vTotalFaturado + DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency;
//    vTotalCusto      := (vTotalCusto +
//                        (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency -
//                         DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_DEV.AsCurrency));
//
//    vQtdeTotal :=  vQtdeTotal + DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency -
//                                DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QTDE_DEV.AsCurrency;
//
//    vTotalDevolvido  := vTotalDevolvido + DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_DEVOLVIDO.AsCurrency;
//    vContadorQuebra  := vContadorQuebra + 1;
//
//    vValorDevolvido  := DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_DEVOLVIDO.AsCurrency;
//    vQtdeDevolvido   := DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QTDE_DEV.AsCurrency;
//    vCustoDevolvido  := DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_DEV.AsCurrency;
//
//    RDprint.ImpVal(vLinha, 02, '000000', DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_CODIGO.AsInteger, [comp20]);
//    RDprint.ImpF(vLinha, 07, Copy(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_DESCRICAO.AsString, 01, 28), [comp20]);
//    RDprint.ImpVal(vLinha, 56, '######0.##', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency -
//                                             vQtdeDevolvido), [comp20]);
//    if (chkValores.Checked = True) then
//    begin
//      RDprint.ImpVal(vLinha, 64, '#,###,##0.00', vValorDevolvido, [comp20]);
//
//      if (chkDevolucao.Checked = True) then
//      begin
//        RDprint.ImpVal(vLinha, 73, '#,###,##0.00', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency -
//                                                   vValorDevolvido), [comp20]);
//
//        RDprint.ImpVal(vLinha, 82, '#,###,##0.00', ((DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency - vValorDevolvido) /
//                                                    (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency - vQtdeDevolvido)) , [comp20]);
//
//        RDprint.ImpVal(vLinha, 89, '#,###,##0.000', (((DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency - vValorDevolvido) * 100) / vTotalGeral)  , [comp20]);
//
//      end
//      else
//      begin
//        RDprint.ImpVal(vLinha, 73, '#,###,##0.00', DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency, [comp20]);
//
//        RDprint.ImpVal(vLinha, 82, '#,###,##0.00', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency /
//                                                    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency) , [comp20]);
//        RDprint.ImpVal(vLinha, 89, '#,###,##0.000', (((DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency - vValorDevolvido) * 100) / vTotalGeral)  , [comp20]);
//      end;
//    end;
//
//    IncrementaLinha;
//
//    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Next;
//  end;
//
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//  IncrementaLinha;
//  RDprint.ImpF(vLinha, 02,'TOTAL REGISTRO(S):', [comp20,  negrito]);
//  RDprint.ImpF(vLinha, 14, IntToStr(DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.RecordCount), [comp20, negrito]);
//
//  if (chkValores.Checked = True) then
//  begin
//    RDprint.ImpF(vLinha, 50,'TOTAL GERAL:', [comp20,  negrito]);
//    RDprint.ImpVal(vLinha, 56, '######0.##', vQtdeTotal, [comp20, negrito]);
//    RDprint.ImpVal(vLinha, 63, '##,###,##0.00', vTotalDevolvido, [comp20, negrito]);
//
//    if (chkDevolucao.Checked = True) then
//      RDprint.ImpVal(vLinha, 72, '##,###,##0.00', (vTotalFaturado - vTotalDevolvido), [comp20, negrito])
//    else
//      RDprint.ImpVal(vLinha, 72, '##,###,##0.00', vTotalFaturado, [comp20, negrito]);
//
//    RDprint.ImpVal(vLinha, 82, '#,###,##0.00', (vTotalFaturado / vQtdeTotal), [comp20, negrito]);
//
//    RDprint.ImpF(vLinha, 93, '100,00', [comp20, negrito]);
//  end;
//
//  IncrementaLinha;
//  RDprint.Fechar;
end;

procedure TfrmRelVendasProdutos.InserirTabelaSelecao(pCodigo: Integer;
  pDescricao: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsInteger := pCodigo;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
  edtCodigoEscolha.Clear;
  edtNomeEscolha.Clear;
end;

function TfrmRelVendasProdutos.MontaSqlSelecao: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmSelecao.RecordCount > 0) then
  begin
    fdmSelecao.First;
    vSql := 'and (';
    while not(fdmSelecao.Eof) do
    begin
      vSql := vSql + '(tb_pedido_venda.pev_classificacao = ' + fdqrySelecaoSEL_CODIGO.AsString + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TfrmRelVendasProdutos.PreencherFiltros;
begin
  vStatus        := EmptyStr;
  vTipo          := EmptyStr;
  vFiltro        := EmptyStr;
  vTitulo        := EmptyStr;
  vProduto       := EmptyStr;
  vGrupo         := EmptyStr;
  vMarca         := EmptyStr;
  vCliente       := EmptyStr;
  vVendedor      := EmptyStr;
  vCidade        := EmptyStr;
  vEstado        := EmptyStr;
  vNatOp         := EmptyStr;
  vOrdem         := EmptyStr;
  vSistema       := EmptyStr;
  vLocalVenda    := EmptyStr;
  vClassificacao := EmptyStr;
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vTitulo := 'PERIODO: ' + edtDataInicial.Text + ' ATE ' + edtDataFinal.Text;

  case (cbbEscolha.ItemIndex) of
    0 : vFiltro := 'GRUPO';
    1 : vFiltro := 'MARCA';
    2 : vFiltro := 'CIDADE';
    3 : vFiltro := 'CLIENTE';
    4 : vFiltro := 'VENDEDOR';
    5 : vFiltro := 'CLASSIFICACAO';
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

  case (cbbLocalVenda.ItemIndex) of
    0 : vLocalVenda := 'T';
    1 : vLocalVenda := 'P';
    2 : vLocalVenda := 'O';
    3 : vLocalVenda := 'C';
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

  if (edtCodigoClassificacao.Text <> EmptyStr) then
  begin
    vClassificacao := ' and (tb_pedido_venda.pev_classificacao = ' + edtCodigoClassificacao.Text + ')';
    PreparaTabelaSelecao;
  end
  else
  begin
    if (fdmSelecao.RecordCount > 0) then
      vClassificacao := MontaSqlSelecao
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
    vEstado := DMCidade.fdqryLISTA_ESTADOEST_ID.AsString;
    vTitulo   := vTitulo + ' - ESTADO: ' + DMCidade.fdqryLISTA_ESTADOEST_SIGLA.AsString;
  end;
end;

procedure TfrmRelVendasProdutos.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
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
//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [comp20, negrito]);
//  RDprint.ImpF(04, 02, ('RELATORIO PRODUTOS VENDIDOS POR ' + vFiltro + ' ' + cbbTipo.Text), [comp12, negrito]);
//  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12,  negrito]);
//  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12,  negrito]);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//
//  if (cbbTipo.ItemIndex = 0) then   //Sintetico
//  begin
//    RDprint.ImpF(06, 02, 'CODIGO', [comp20, negrito]);
//
//    if (cbbEscolha.ItemIndex <> 3) then
//      RDprint.ImpF(06, 07, 'DESCRICAO ' + cbbEscolha.Text, [comp20, negrito])
//    else
//      RDprint.ImpF(06, 07, 'NOME ' + cbbEscolha.Text, [comp20, negrito]);
//
//    if (chkPisCofins.Checked = True) then
//    begin
//      RDprint.ImpF(06, 41, 'VLR PIS', [comp20, negrito]);
//      RDprint.ImpF(06, 48, 'VLR COFINS', [comp20, negrito]);
//    end;
//
//    RDprint.ImpF(06, 56, 'QUANTIDADE', [comp20, negrito]);
//
//    if (chkValores.Checked = True) then
//    begin
//      RDprint.ImpF(06, 66, 'VLR DEVOL', [comp20, negrito]);
//      RDprint.ImpF(06, 75, 'VLR VENDA', [comp20, negrito]);
//      RDprint.ImpF(06, 86, 'MEDIA', [comp20, negrito]);
//      RDprint.ImpF(06, 95, '(%)', [comp20, negrito]);
//    end;
//  end
//  else
//  begin // Analitico
//    RDprint.ImpF(06, 02, 'PRODUTO', [comp20, negrito]);
//    RDprint.ImpF(06, 10, 'DECRICAO PRODUTO', [comp20, negrito]);
//    RDprint.ImpF(06, 58, 'QTDE', [comp20, negrito]);
//
//    if (chkValores.Checked = True) then
//    begin
//      RDprint.ImpF(06, 64, 'VLR DEVOL', [comp20, negrito]);
//      RDprint.ImpF(06, 73, 'VLR VENDA', [comp20, negrito]);
//      RDprint.ImpF(06, 85, 'MEDIA', [comp20, negrito]);
//      RDprint.ImpF(06, 91, '(%)', [comp20, negrito]);
//      RDprint.ImpF(06, 93, ' PRAZO', [comp20, negrito]);
//    end;
//  end;
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;
end;

function TfrmRelVendasProdutos.RetornaValorTotalRelatorio(): Currency;
var
  Query: TFDQuery;
  proximo_id: Integer;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMPedidoVenda.fdtrnsPedidoVenda;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                                                                                                            ');
    Query.SQL.Add('   (sum(sp_relatorio_produtos_vendidos.venda_total) - sum(sp_relatorio_produtos_vendidos.vlr_devolvido)) as pevi_total                                                                                             ');
    Query.SQL.Add(' from sp_relatorio_produtos_vendidos(:sistema, :localvenda, :status, :tipo, :ordem, :empresa, :grupo, :marca, :produto, :cliente, :vendedor, :cidade, :estado, :natop, :classificacao, :data_inicial, :data_final) ');
    Query.ParamByName('empresa').AsInteger       := TGlobal.GetInstance.EmpId;
    Query.ParamByName('Sistema').AsString        := vSistema;
    Query.ParamByName('LocalVenda').AsString     := vLocalVenda;
    Query.ParamByName('Status').AsString         := vStatus;
    Query.ParamByName('Tipo').AsString           := vFiltro;
    Query.ParamByName('Ordem').AsString          := vOrdem;
    Query.ParamByName('grupo').AsInteger         := StrToIntDef(vGrupo, -1);
    Query.ParamByName('marca').AsInteger         := StrToIntDef(vMarca, -1);
    Query.ParamByName('produto').AsInteger       := StrToIntDef(vProduto, -1);
    Query.ParamByName('cliente').AsInteger       := StrToIntDef(vCliente, -1);
    Query.ParamByName('vendedor').AsInteger      := StrToIntDef(vVendedor, -1);
    Query.ParamByName('cidade').AsInteger        := StrToIntDef(vCidade, -1);
    Query.ParamByName('estado').AsInteger        := StrToIntDef(vEstado, -1);
    Query.ParamByName('natop').AsInteger         := StrToIntDef(vNatOp, -1);
    Query.ParamByName('classificacao').AsString  := vClassificacao;
    Query.ParamByName('data_inicial').AsDate     := vDataInicial;
    Query.ParamByName('data_final').AsDate       := vDataFinal;
    Query.Open;
    Result := Query.FieldByName('pevi_total').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function TfrmRelVendasProdutos.VerificaSeExisteGrupo(pGrupo: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pGrupo]), []) then
  begin
    Result := True;
  end;
end;

end.
