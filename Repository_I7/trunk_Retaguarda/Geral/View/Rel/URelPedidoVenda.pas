unit URelPedidoVenda;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,
  Vcl.StdCtrls, Vcl.ComCtrls, cxDBLookupComboBox, JvToolEdit,
  JvCombobox, Vcl.Mask, UDMPedidoVenda, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvExMask,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons,
  Vcl.ExtCtrls, System.DateUtils, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmRelPedidoVenda = class(TFrmRelPadrao)
    pnlDiversos: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnlVendedor: TPanel;
    pnlCliente: TPanel;
    pnlFormaPgto: TPanel;
    grpFormaPgto: TGroupBox;
    edtCodigoFormaPgto: TJvComboEdit;
    grpNatOperacao: TGroupBox;
    edtCodigoNatOperacao: TJvComboEdit;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    edtDescricaoFormaPgto: TcxTextEdit;
    edtNatOperacaoDescricao: TcxTextEdit;
    grpData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    grpFiltro: TGroupBox;
    cbbQuebra: TJvComboBox;
    pnlClassificacao: TPanel;
    GroupBox2: TGroupBox;
    edtCodigoClassificacao: TJvComboEdit;
    edtDescClassificacao: TcxTextEdit;
    grpGrupoCliente: TGroupBox;
    edtCodigoGrupoCliente: TJvComboEdit;
    edtGrupoCliente: TcxTextEdit;
    tsClassificacao: TTabSheet;
    Panel1: TPanel;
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
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoFormaPgtoButtonClick(Sender: TObject);
    procedure edtCodigoFormaPgtoExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure edtCodigoNatOperacaoExit(Sender: TObject);
    procedure edtCodigoNatOperacaoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoClienteButtonClick(Sender: TObject);
    procedure edtCodigoGrupoClienteExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoClassificacaoButtonClick(Sender: TObject);
    procedure edtCodigoClassificacaoExit(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure edtCodigoEscolhaButtonClick(Sender: TObject);
    procedure edtCodigoEscolhaExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure CarregarDadosCliente;
    procedure CarregarDadosFormaPagamento;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosNaturezaOperacao;
    procedure CarregarClienteGrupo;
    procedure CarregarDadosClassificacao();
    procedure CarregarDadosClassificacaoEscolha();

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCodigo: Integer; pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteGrupo(pGrupo: integer): Boolean;

  public
    { Public declarations }
  end;

var
  FrmRelPedidoVenda: TFrmRelPedidoVenda;
  vTipoData, vStatus, vLocal, vEspecial, vFiltro, vQuebra, vClassificacao: string;
  vDataInicial, vDataFinal: TDate;
  vFormaPgto, vVendedor, vCliente, vNatOperacao, vGrupoCliente: Integer;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente, UClassFormaPagto, UClassVendedor,
  UntPesquisar, UDMCliente, UDMVendedor, UClassPedidoVenda,
  UClassNaturezaOperacao, UClassClienteGrupo, UDMClienteGrupo, UClassClassificacao, UDMClassificacao;


procedure TFrmRelPedidoVenda.btnConfirmarClick(Sender: TObject);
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
      UclassPedidoVenda.AbrirQueryRelatorioPedido(vTipoData, vStatus, vQuebra, vClassificacao, vDataInicial, vDataFinal, vFormaPgto, vVendedor, vCliente, vNatOperacao, vGrupoCliente);
      if (cbbTipo.ItemIndex = 1) then
        UclassPedidoVenda.AbrirQueryRelatorioPedidoItem(vTipoData, vStatus, vQuebra, vClassificacao, vDataInicial, vDataFinal, vFormaPgto, vVendedor, vCliente, vNatOperacao, vGrupoCliente);
      GerarRelatorio;
    finally
      UClassPedidoVenda.FecharQueryRelatorioPedido;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.btnExcluirRegistroClick(Sender: TObject);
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

procedure TFrmRelPedidoVenda.btnIncluirRegistroClick(Sender: TObject);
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

procedure TFrmRelPedidoVenda.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtCodigoEscolha.SetFocus;
end;

procedure TFrmRelPedidoVenda.CarregarClienteGrupo;
var
  vClienteGrupo: TClienteGrupo;
begin
  edtGrupoCliente.Clear;
  if (edtCodigoGrupoCliente.Text = EmptyStr) then
    Exit;
  vClienteGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(edtCodigoGrupoCliente.Text));
  try
    if (vClienteGrupo.CGruId = 0) then
    begin
      edtGrupoCliente.Clear;
      edtCodigoGrupoCliente.Clear;
      edtCodigoGrupoCliente.SetFocus;
      raise Exception.Create('Grupo do Cliente informado não existe.');
    end;
    edtGrupoCliente.Text := vClienteGrupo.CGruDescricao;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TFrmRelPedidoVenda.CarregarDadosClassificacao;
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

procedure TFrmRelPedidoVenda.CarregarDadosClassificacaoEscolha;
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

procedure TFrmRelPedidoVenda.CarregarDadosCliente;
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

procedure TFrmRelPedidoVenda.CarregarDadosFormaPagamento;
var
  vFormaPgto: TFormaPagto;
begin
  if (edtCodigoFormaPgto.Text = EmptyStr) then
  begin
    edtDescricaoFormaPgto.Clear;
    Exit;
  end;
  vFormaPgto := UClassFormaPagto.RetornarDadosFormaPagto(StrToInt(edtCodigoFormaPgto.Text));
  try
    edtCodigoFormaPgto.Text := IntToStr(vFormaPgto.FpgId);
    edtDescricaoFormaPgto.Text := vFormaPgto.FpgDescricao;
  finally
    FreeAndNil(vFormaPgto);
  end;
end;

procedure TFrmRelPedidoVenda.CarregarDadosNaturezaOperacao;
var
  vNaturezaOperacao: TNaturezaOperacao;
begin
  if (edtCodigoNatOperacao.Text = EmptyStr) then
  begin
    edtNatOperacaoDescricao.Clear;
    Exit;
  end;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtCodigoNatOperacao.Text));
  try
    edtCodigoNatOperacao.Text := IntToStr(vNaturezaOperacao.NopId);
    edtNatOperacaoDescricao.Text := vNaturezaOperacao.NopDescricao;
  finally
    FreeAndNil(vNaturezaOperacao);
  end;
end;

procedure TFrmRelPedidoVenda.CarregarDadosVendedor;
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

procedure TFrmRelPedidoVenda.edtCodigoNatOperacaoButtonClick(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoNatOperacaoExit(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoClassificacaoButtonClick(Sender: TObject);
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
      UClassClassificacao.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoClassificacaoExit(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoClienteButtonClick(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoEscolhaButtonClick(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoEscolhaExit(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoFormaPgtoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma de Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoFormaPgto.Text := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsString;
        CarregarDadosFormaPagamento;
        edtCodigoFormaPgto.SetFocus;
      end
      else
        edtCodigoFormaPgto.SetFocus;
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

procedure TFrmRelPedidoVenda.edtCodigoFormaPgtoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoGrupoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoGrupoCliente.Text := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTECLIG_ID.AsString;
        CarregarClienteGrupo;
        edtCodigoGrupoCliente.SetFocus;
      end;
    finally
      UClassClienteGrupo.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoGrupoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtCodigoVendedorExit(Sender: TObject);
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

procedure TFrmRelPedidoVenda.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmRelPedidoVenda.FecharTabelaSelecao;
begin
  fdmSelecao.Close;
end;

procedure TFrmRelPedidoVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassClienteGrupo.FecharQueryLista;
  FecharTabelaSelecao;
end;

procedure TFrmRelPedidoVenda.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheDay(Date);
  edtDataFinal.Date   := EndOfTheDay(Date);
  tsConfRDPrint.TabVisible := False;
  PreparaTabelaSelecao;
  pgcManutencao.ActivePage := tsFiltros;
  cbbTipo.SetFocus;
end;

procedure TFrmRelPedidoVenda.GerarRelatorio;
begin
  try
    if (DMPedidoVenda.fdqryIMPRIME_PEDIDO_VENDA.RecordCount > 0) then
    begin
      if (cbbTipo.ItemIndex = 0) then
      begin
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO.variables['vTituloRelatorio'] := QuotedStr('Listagem de vendas');
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO.variables['vDescFiltros']     := QuotedStr(vFiltro);
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO.ShowReport();
      end
      else
      begin
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO_ITEM.variables['vTituloRelatorio'] := QuotedStr('Listagem de vendas analítico');
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO_ITEM.variables['vDescFiltros']     := QuotedStr(vFiltro);
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO_ITEM.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO_ITEM.variables['vTipoData']        := QuotedStr(vTipoData);
        DMPedidoVenda.frxrprtRELATORIO_PEDIDO_ITEM.ShowReport();
      end;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmRelPedidoVenda.InserirTabelaSelecao(pCodigo: Integer;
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

function TFrmRelPedidoVenda.MontaSqlSelecao: string;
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

procedure TFrmRelPedidoVenda.PreencherFiltros;
begin
  vTipoData      := EmptyStr;
  vStatus        := EmptyStr;
  vLocal         := EmptyStr;
  vEspecial      := EmptyStr;
  vQuebra        := EmptyStr;
  vCliente       := 0;
  vVendedor      := 0;
  vFormaPgto     := 0;
  vNatOperacao   := 0;
  vGrupoCliente  := 0;
  vClassificacao := EmptyStr;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
  vFiltro := vFiltro + ' \\ Status: ' + cbbStatus.Text;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
    3 : vStatus := 'C';
    4 : vStatus := 'G';
    5 : vStatus := 'F';
    6 : vStatus := 'O';
  end;

  case (cbbTipoData.ItemIndex) of
    0 : vTipoData := 'E';
    1 : vTipoData := 'F';
  end;

  case (cbbQuebra.ItemIndex) of
    0 : vQuebra := 'C';
    1 : vQuebra := 'S';
    2 : vQuebra := 'E';
    3 : vQuebra := 'F';
    4 : vQuebra := 'P';
    5 : vQuebra := 'N';
    6 : vQuebra := 'R';
    7 : vQuebra := 'V';
  end;

  //Pego código do cliente
  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := StrToInt(edtCodigoCliente.Text);
    vFiltro := vFiltro + ' \\ Cliente: ' + edtNomeCliente.Text;
  end;

  //Pego código do vendedor
  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vFiltro := vFiltro + ' \\ Vendedor: ' + edtNomeVendedor.Text;
  end;

  //Pego código da forma de pagamento
  if (edtCodigoFormaPgto.Text <> EmptyStr) then
  begin
    vFormaPgto := StrToInt(edtCodigoFormaPgto.Text);
    vFiltro := vFiltro + ' \\ Forma Pgto: ' + edtDescricaoFormaPgto.Text;
  end;

  //Pego código da natureza de operação
  if (edtCodigoNatOperacao.Text <> EmptyStr) then
  begin
    vNatOperacao := StrToInt(edtCodigoNatOperacao.Text);
    vFiltro := vFiltro + ' \\ Natureza: ' + edtNatOperacaoDescricao.Text;
  end;

  //Pego código do grupo do cliente
  if (edtCodigoGrupoCliente.Text <> EmptyStr) then
  begin
    vGrupoCliente := StrToInt(edtCodigoGrupoCliente.Text);
    vFiltro := vFiltro + ' \\ Grupo: ' + edtGrupoCliente.Text;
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
end;

procedure TFrmRelPedidoVenda.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

function TFrmRelPedidoVenda.VerificaSeExisteGrupo(pGrupo: integer): Boolean;
begin
  Result := False;
  If fdmSelecao.Locate('SEL_CODIGO', VarArrayOf([pGrupo]), []) then
  begin
    Result := True;
  end;
end;

end.
