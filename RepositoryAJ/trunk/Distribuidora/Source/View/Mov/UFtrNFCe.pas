unit UFtrNFCe;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Variants, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, dxSkinWXI, dxUIAClasses, dxBarBuiltInMenu, cxPC;

type
  TFrmFtrNFCe = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpFormaEmissao: TGroupBox;
    cbbFormaEmissao: TJvComboBox;
    grpNumeroNF: TGroupBox;
    edtNumero: TcxTextEdit;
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
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    tsRecebimentos: TTabSheet;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    edtCodigoEscolhaRec: TJvComboEdit;
    edtNomeEscolhaRec: TcxTextEdit;
    cxgrdRecebimento: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxgrdbclmnSEL_CODIGO: TcxGridDBColumn;
    cxgrdbclmnSEL_NOME: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    btnIncluirRegistroRec: TBitBtn;
    btnExcluirRegistroRec: TBitBtn;
    btnLimparRec: TBitBtn;
    fdmRecebimento: TFDMemTable;
    fdqryRecebimentoSEL_CODIGO: TIntegerField;
    fdqryRecebimentoSEL_NOME: TStringField;
    fdqryRecebimentoSEL_CONTATO: TStringField;
    dsRecebimento: TDataSource;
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
    procedure edtCodigoEscolhaRecButtonClick(Sender: TObject);
    procedure btnIncluirRegistroRecClick(Sender: TObject);
    procedure btnExcluirRegistroRecClick(Sender: TObject);
    procedure btnLimparRecClick(Sender: TObject);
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

    procedure CarregarDadosFormaPagto();

    procedure PreparaTabelaSelecaoRec();
    procedure InserirTabelaSelecaoRec(pCodigo: Integer; pDescricao, pCodNFe: string);
    procedure FecharTabelaSelecaoRec();
    function MontaSqlSelecaoRec(): string;
    function VerificaSeExisteRecebimento(pRecebimento: integer): Boolean;

  public
    { Public declarations }
  end;

var
  FrmFtrNFCe: TFrmFtrNFCe;
  vStatus, vNumero, vNumeroPDV, vDestinatario, vFormaEmissao, vCliente, vFornecedor: string;
  vNatOp, vTipoProd, vChassi, vProduto, vFormaRecebimento, vSelContato: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassProduto, UFrmPesquisarProduto, UDMProduto, UClassFormaPagto, UDMFormaPagto;

{$R *.dfm}

{ TFrmFtrNFCe }

procedure TFrmFtrNFCe.CarregarDadosCliente;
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

procedure TFrmFtrNFCe.CarregarDadosFormaPagto;
var
  vFormaPagto: TFormaPagto;
begin
  edtNomeEscolhaRec.Clear;
  if (edtCodigoEscolhaRec.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(StrToIntDef(edtCodigoEscolhaRec.Text, 0));
  edtNomeEscolhaRec.Text := vFormaPagto.FpgDescricao;

  if (vFormaPagto.FpgId = 0) then
  begin
    edtCodigoEscolhaRec.Clear;
    edtNomeEscolhaRec.Clear;
    raise Exception.Create('Forma de Pagamento informada não Existe');
  end;

  if (vFormaPagto.FpgStatus = 'I') then
  begin
    edtCodigoEscolhaRec.Clear;
    edtNomeEscolhaRec.Clear;
    raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Nota Fiscal.');
  end;
end;

procedure TFrmFtrNFCe.CarregarDadosFornecedor;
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

procedure TFrmFtrNFCe.CarregarDadosNatOp;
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

procedure TFrmFtrNFCe.CarregarDadosProduto;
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

procedure TFrmFtrNFCe.cbbDestinatarioChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

procedure TFrmFtrNFCe.cbbTipoProdutoChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

procedure TFrmFtrNFCe.edtCodigoClienteButtonClick(Sender: TObject);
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

procedure TFrmFtrNFCe.edtCodigoClienteExit(Sender: TObject);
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


procedure TFrmFtrNFCe.edtCodigoEscolhaButtonClick(Sender: TObject);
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

procedure TFrmFtrNFCe.edtCodigoEscolhaExit(Sender: TObject);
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

procedure TFrmFtrNFCe.edtCodigoEscolhaRecButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa('NFCE'), 640, 400);
    try
      //Mostro os campos necessários
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ENTRADA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_APLICAR_DESPESA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_VALOR_DESPESA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_VALOR_PEDIDO_DESPESA.Visible := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_FORMA_PAGTO_NFE.Visible := False;

      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoEscolhaRec.Text := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_ID.AsString;
        vSelContato := DMFormaPagto.fdqryPESQUISA_FORMA_PAGTOFPG_FORMA_PAGTO_NFE.AsString;
        CarregarDadosFormaPagto;
        if (edtCodigoEscolhaRec.Text <> EmptyStr) then
          btnIncluirRegistroRecClick(Self);
      end
      else
         edtCodigoEscolhaRec.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNFCe.edtCodigoFornecedorButtonClick(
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

procedure TFrmFtrNFCe.edtCodigoFornecedorExit(Sender: TObject);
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

procedure TFrmFtrNFCe.edtEmissaoInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtEmissaoInicial.Date > 0) and (edtEmissaoFinal.Date < edtEmissaoInicial.Date)) then
    edtEmissaoFinal.Date := edtEmissaoInicial.Date;
end;

procedure TFrmFtrNFCe.edtNaturezaOpButtonClick(Sender: TObject);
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

procedure TFrmFtrNFCe.edtNaturezaOpExit(Sender: TObject);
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

procedure TFrmFtrNFCe.edtNaturezaOpKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (edtNaturezaOp.Text = EmptyStr)) then
    edtNaturezaOpButtonClick(self);
end;

procedure TFrmFtrNFCe.FecharTabelaSelecao;
begin
  //fdmSelecao.Close;
end;

procedure TFrmFtrNFCe.FecharTabelaSelecaoRec;
begin
  //fdmRecebimento.Close;
end;

procedure TFrmFtrNFCe.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FecharTabelaSelecao;
  FecharTabelaSelecaoRec;
end;

procedure TFrmFtrNFCe.FormShow(Sender: TObject);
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

  vDataInicial  := 0;
  vDataFinal    := 0;

  cbbStatus.SetFocus;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query Pesquisa Fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;

  PreparaTabelaSelecao;
  PreparaTabelaSelecaoRec;

  AjustarControleTela;
end;

procedure TFrmFtrNFCe.InserirTabelaSelecao(pCodigo: Integer;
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

procedure TFrmFtrNFCe.InserirTabelaSelecaoRec(pCodigo: Integer; pDescricao, pCodNFe: string);
begin
  fdmRecebimento.Insert;
    fdqryRecebimentoSEL_CODIGO.AsInteger := pCodigo;
    fdqryRecebimentoSEL_NOME.AsString  := pDescricao;
    fdqryRecebimentoSEL_CONTATO.AsString  := pCodNFe;
  fdmRecebimento.Post;
  fdmRecebimento.Refresh;
  fdmRecebimento.Last;
  edtCodigoEscolhaRec.Clear;
  edtNomeEscolha.Clear;
end;

function TFrmFtrNFCe.MontaSqlSelecao: string;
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

function TFrmFtrNFCe.MontaSqlSelecaoRec: string;
var
  vSql: string;
begin
  vSql := EmptyStr;
  if (fdmRecebimento.RecordCount > 0) then
  begin
    fdmRecebimento.First;
    vSql := 'and (';
    while not(fdmRecebimento.Eof) do
    begin
      vSql := vSql + '(tb_nota_fiscal_pgto.nfpg_forma_pgto = ' + QuotedStr(FormatFloat('00', fdqryRecebimentoSEL_CODIGO.AsInteger)) + ')';
      fdmRecebimento.Next;
      if not(fdmRecebimento.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TFrmFtrNFCe.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsProdutos') then
    edtCodigoEscolha.SetFocus
  else
  if (pgcManutencao.ActivePage.Name = 'tsRecebimentos') then
    edtCodigoEscolhaRec.SetFocus;
end;

procedure TFrmFtrNFCe.PreencherFiltros;
begin
  vFormaRecebimento := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'G';
    3 : vStatus := 'P';
    4 : vStatus := 'T';
    5 : vStatus := 'E';
    6 : vStatus := 'C';
  end;

  case cbbFormaEmissao.ItemIndex of
    0 : vFormaEmissao := EmptyStr;
    1 : vFormaEmissao := '1';
    2 : vFormaEmissao := '9';
  end;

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

  //Pego os produtos
  if (fdmSelecao.RecordCount > 0) then
    vProduto := MontaSqlSelecao;

  //Pego os recebimentos
  if (fdmRecebimento.RecordCount > 0) then
    vFormaRecebimento := MontaSqlSelecaoRec;
end;

procedure TFrmFtrNFCe.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

procedure TFrmFtrNFCe.PreparaTabelaSelecaoRec;
begin
  fdmRecebimento.Close;
  fdmRecebimento.Open;
  fdmRecebimento.EmptyDataSet;
end;

function TFrmFtrNFCe.VerificaSeExisteProduto(
  pProduto: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pProduto]), []) then
  begin
    Result := True;
  end;
end;

function TFrmFtrNFCe.VerificaSeExisteRecebimento(pRecebimento: integer): Boolean;
begin
  Result := False;
  If fdmRecebimento.Locate('SEL_CODIGO', VarArrayOf([pRecebimento]), []) then
  begin
    Result := True;
  end;
end;

procedure TFrmFtrNFCe.AjustarControleTela;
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
end;

procedure TFrmFtrNFCe.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  UClassFornecedor.FecharQueryPesquisa;
  Self.Close;
end;

procedure TFrmFtrNFCe.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtEmissaoFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    UClassNotaFiscalEmitida.FiltrarQueryNFCe(vStatus,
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
                                             vFormaRecebimento,
                                             vDataInicial,
                                             vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrNFCe.btnExcluirRegistroClick(Sender: TObject);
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

procedure TFrmFtrNFCe.btnExcluirRegistroRecClick(Sender: TObject);
begin
  inherited;
  if (fdmRecebimento.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      fdmRecebimento.Delete;
      fdmRecebimento.Refresh;
    end;
  end;
end;

procedure TFrmFtrNFCe.btnIncluirRegistroClick(Sender: TObject);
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

procedure TFrmFtrNFCe.btnIncluirRegistroRecClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteRecebimento(StrToIntDef(edtCodigoEscolhaRec.Text, 0)) then
  begin
    InserirTabelaSelecaoRec(StrToIntDef(edtCodigoEscolhaRec.Text, 0),
                            Trim(edtNomeEscolhaRec.Text),
                            vSelContato);
    edtCodigoEscolhaRec.Clear;
    edtNomeEscolhaRec.Clear;
    vSelContato := EmptyStr;
  end;
  edtCodigoEscolhaRec.SetFocus;
end;

procedure TFrmFtrNFCe.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmFtrNFCe.btnLimparRecClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecaoRec;
  fdmRecebimento.Refresh;
  edtCodigoEscolhaRec.SetFocus;
end;

procedure TFrmFtrNFCe.btnPerquisaFornecedorClick(Sender: TObject);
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

procedure TFrmFtrNFCe.btnPesquisarClienteClick(Sender: TObject);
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
