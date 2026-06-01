unit UFtrNotaFiscalEmitida;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls,
  Vcl.ExtCtrls, JvCombobox,
  cxEdit, Vcl.Mask, JvToolEdit,
  cxTextEdit,
  UntPesquisar, UDMCliente, UClassNaturezaOperacao,
  UClassGlobal, UDMFornecedor, UClassCliente, UClassFornecedor,
  UClassNotaFiscalEmitida, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, JvExMask, JvExStdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Variants, Vcl.Menus, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxSkinWXI, dxUIAClasses, dxBarBuiltInMenu, cxPC;

type
  TFrmFtrNotaFiscalEmitida = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpFormaEmissao: TGroupBox;
    cbbFormaEmissao: TJvComboBox;
    grpNumeroNF: TGroupBox;
    edtNumero: TcxTextEdit;
    grpTipoProduto: TGroupBox;
    cbbTipoProduto: TJvComboBox;
    grpDestinatario: TGroupBox;
    cbbDestinatario: TJvComboBox;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    pnl3: TPanel;
    grpFornecedor: TGroupBox;
    edtCodigoFornecedor: TJvComboEdit;
    edtNomeFornecedor: TcxTextEdit;
    pnl4: TPanel;
    grpNaturezaOperação: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtDescricaoNatOp: TcxTextEdit;
    edtCFOP: TcxTextEdit;
    edtNaturezaOp: TJvComboEdit;
    pnl5: TPanel;
    grpChassi: TGroupBox;
    edtChassi: TcxTextEdit;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    tsProdutos: TTabSheet;
    grpSelecao: TGroupBox;
    Label1: TLabel;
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
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    grpDataSaida: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    edtSaidaInicial: TJvDateEdit;
    edtSaidaFinal: TJvDateEdit;
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure edtNaturezaOpButtonClick(Sender: TObject);
    procedure edtEmissaoInicialExit(Sender: TObject);
    procedure btnPerquisaFornecedorClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbbDestinatarioChange(Sender: TObject);
    procedure cbbTipoProdutoChange(Sender: TObject);
    procedure edtNaturezaOpExit(Sender: TObject);
    procedure edtNaturezaOpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoEscolhaExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosNatOp();
    procedure AjustarControleTela();
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosCliente;
    procedure CarregarDadosProduto();

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteProduto(pProduto: integer): Boolean;

  public
    { Public declarations }
  end;

var
  FrmFtrNotaFiscalEmitida: TFrmFtrNotaFiscalEmitida;
  vStatus, vNumero, vNumeroPDV, vDestinatario, vFormaEmissao, vCliente, vFornecedor, vNatOp, vTipoProd, vChassi, vProduto: string;
  vDataInicial, vDataFinal, vSaidaInicial, vSaidaFinal: TDate;

implementation

uses
  UClassProduto, UFrmPesquisarProduto, UDMProduto;

{$R *.dfm}

{ TFrmFtrNotaFiscalEmitida }

procedure TFrmFtrNotaFiscalEmitida.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodigoCliente.Text = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtCodigoCliente.Clear;
      edtNomeCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.CarregarDadosFornecedor;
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

procedure TFrmFtrNotaFiscalEmitida.CarregarDadosNatOp;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  if (edtNaturezaOp.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtNaturezaOp.Text));
  edtCFOP.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;
  if (Acao = 'I') then
  begin
    if (vNaturezaOperacao.NopId = 0) then
    begin
      edtNaturezaOp.Clear;
      edtNaturezaOp.SetFocus;
      raise Exception.Create('Natureza de operação informada não Existe');
    end;
    if (vNaturezaOperacao.NopEmitirReceber = 'R') then
    begin
      edtNaturezaOp.Clear;
      edtCFOP.Clear;
      edtDescricaoNatOp.Clear;
      edtNaturezaOp.SetFocus;
      raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
    end;
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (edtCodigoEscolha.Text = EmptyStr) then
  begin
    edtNomeEscolha.Clear;
    Exit;
  end;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoEscolha.Text));
  try
    edtCodigoEscolha.Text := IntToStr(vProduto.PrdID);
    edtNomeEscolha.Text := vProduto.PrdDescricao;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.cbbDestinatarioChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

procedure TFrmFtrNotaFiscalEmitida.cbbTipoProdutoChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

procedure TFrmFtrNotaFiscalEmitida.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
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

procedure TFrmFtrNotaFiscalEmitida.edtCodigoClienteExit(Sender: TObject);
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


procedure TFrmFtrNotaFiscalEmitida.edtCodigoEscolhaButtonClick(Sender: TObject);
begin
  inherited;
  // Tirei Try Except para não disparar erro ao lançar manualmente item da nota  ass: Diego
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        edtCodigoEscolha.Text := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsString;
        CarregarDadosProduto;
        edtCodigoEscolha.SetFocus;
      end
      else
        edtCodigoEscolha.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.edtCodigoEscolhaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
    if (Trim(edtCodigoEscolha.Text) <> EmptyStr) then
      btnIncluirRegistro.Click;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.edtCodigoFornecedorButtonClick(
  Sender: TObject);
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 840, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFornecedor.Text := UClassFornecedor.RetornaQueryPesquisa.FieldByName('FOR_ID').AsString;
        CarregarDadosFornecedor;
        edtCodigoFornecedor.SetFocus;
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

procedure TFrmFtrNotaFiscalEmitida.edtCodigoFornecedorExit(Sender: TObject);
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

procedure TFrmFtrNotaFiscalEmitida.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrNotaFiscalEmitida.edtNaturezaOpButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNaturezaOp.Text := UClassNaturezaOperacao.RetornarQueryPesquisa('E').FieldByName('nop_id').AsString;
        CarregarDadosNatOp;
      end;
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

procedure TFrmFtrNotaFiscalEmitida.edtNaturezaOpExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.edtNaturezaOpKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (edtNaturezaOp.Text = EmptyStr)) then
    edtNaturezaOpButtonClick(self);
end;

procedure TFrmFtrNotaFiscalEmitida.FecharTabelaSelecao;
begin
  //fdmSelecao.Close;
end;

procedure TFrmFtrNotaFiscalEmitida.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FecharTabelaSelecao;
end;

procedure TFrmFtrNotaFiscalEmitida.FormShow(Sender: TObject);
begin
  inherited;
  // Criar Objeto para passar dados por parametro
  vStatus          := EmptyStr;
  vNumero          := EmptyStr;
  vNumeroPDV       := EmptyStr;
  vDestinatario    := EmptyStr;
  vCliente         := EmptyStr;
  vFornecedor      := EmptyStr;
  vNatOp           := EmptyStr;
  vFormaEmissao    := EmptyStr;
  vTipoProd        := EmptyStr;
  vChassi          := EmptyStr;
  vProduto         := EmptyStr;

  vDataInicial   := 0;
  vDataFinal     := 0;
  vSaidaInicial  := 0;
  vSaidaFinal    := 0;

  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query Pesquisa Fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;

  PreparaTabelaSelecao;

  AjustarControleTela;
end;

procedure TFrmFtrNotaFiscalEmitida.InserirTabelaSelecao(pCodigo: Integer;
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

function TFrmFtrNotaFiscalEmitida.MontaSqlSelecao: string;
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
      vSql := vSql + '(tb_nota_fiscal_item.nfi_produto = ' + fdqrySelecaoSEL_CODIGO.AsString + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TFrmFtrNotaFiscalEmitida.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsProdutos') then
    edtCodigoEscolha.SetFocus;
end;

procedure TFrmFtrNotaFiscalEmitida.PreencherFiltros;
begin
  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'G';
    3 : vStatus := 'V';
    4 : vStatus := 'A';
    5 : vStatus := 'T';
    6 : vStatus := 'E';
    7 : vStatus := 'C';
  end;

  if (cbbFormaEmissao.ItemIndex > 0) then
    vFormaEmissao := IntToStr(cbbFormaEmissao.ItemIndex)
  else
    vFormaEmissao := EmptyStr;

  vNumero      := edtNumero.Text;

  vNatOp := edtNaturezaOp.Text;

  case cbbDestinatario.ItemIndex of
    0 : vDestinatario := EmptyStr;
    1 : vDestinatario := 'C';
    2 : vDestinatario := 'F';
  end;

  if (edtCodigoCliente.Text <> EmptyStr) then
    vCliente   := edtCodigoCliente.Text
  else
    vCliente := EmptyStr;

  if (edtCodigoFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodigoFornecedor.Text
  else
    edtCodigoFornecedor.Text := EmptyStr;

  vDataInicial  := edtEmissaoInicial.Date;
  vDataFinal    := edtEmissaoFinal.Date;

  vSaidaInicial  := edtSaidaInicial.Date;
  vSaidaFinal    := edtSaidaFinal.Date;

  case cbbTipoProduto.ItemIndex of
    0 : vTipoProd := EmptyStr;
    1 : vTipoProd := 'S';
    2 : vTipoProd := 'V';
  end;

  vChassi := edtChassi.Text;

  //Pego os produtos
  if (fdmSelecao.RecordCount > 0) then
    vProduto := MontaSqlSelecao;
end;

procedure TFrmFtrNotaFiscalEmitida.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TFrmFtrNotaFiscalEmitida.VerificaSeExisteProduto(
  pProduto: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pProduto]), []) then
  begin
    Result := True;
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.AjustarControleTela;
begin
  if (cbbDestinatario.ItemIndex = 0) then
  begin
    edtCodigoCliente.Clear;
    edtCodigoFornecedor.Clear;
    edtNomeCliente.Clear;
    edtNomeFornecedor.Clear;
    grpCliente.Enabled := False;
    grpFornecedor.Enabled := False;
  end
  else
  if (cbbDestinatario.ItemIndex = 1) then
  begin
    edtCodigoFornecedor.Clear;
    edtNomeFornecedor.Clear;
    grpCliente.Enabled := True;
    grpFornecedor.Enabled := False;
  end
  else
  if (cbbDestinatario.ItemIndex = 2) then
  begin
    edtCodigoCliente.Clear;
    edtNomeCliente.Clear;
    grpCliente.Enabled := False;
    grpFornecedor.Enabled := True;
  end;
  grpChassi.Enabled := cbbTipoProduto.ItemIndex = 2;
end;

procedure TFrmFtrNotaFiscalEmitida.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  UClassFornecedor.FecharQueryPesquisa;
  Self.Close;
end;

procedure TFrmFtrNotaFiscalEmitida.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    if (vSaidaFinal < vSaidaInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Saída Final não pode ser menor que a Data Saída Inicial - VERIFIQUE!!!');
    end;

    UClassNotaFiscalEmitida.FiltrarQueryNotaFiscal(vStatus,
                                                   vFormaEmissao,
                                                   vNumero,
                                                   vNumeroPDV,
                                                   vNatOp,
                                                   vDestinatario,
                                                   vCliente,
                                                   vFornecedor,
                                                   vTipoProd,
                                                   vChassi,
                                                   vProduto,
                                                   vDataInicial,
                                                   vDataFinal,
                                                   vSaidaInicial,
                                                   vSaidaFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.btnExcluirRegistroClick(Sender: TObject);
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

procedure TFrmFtrNotaFiscalEmitida.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteProduto(StrToIntDef(edtCodigoEscolha.Text, 0)) then
  begin
    InserirTabelaSelecao(StrToIntDef(edtCodigoEscolha.Text, 0), Trim(edtNomeEscolha.Text));
    edtCodigoEscolha.Clear;
    edtNomeEscolha.Clear;
  end;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmFtrNotaFiscalEmitida.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmFtrNotaFiscalEmitida.btnPerquisaFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoFornecedor.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_RSOCIAL_NOME.AsString;
      CarregarDadosFornecedor;
      edtCodigoFornecedor.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmFtrNotaFiscalEmitida.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString;
      CarregarDadosCliente;
      edtCodigoCliente.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

end.
