unit URelVendasProdutosUsuario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxTextEdit, JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvExStdCtrls, JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmRelVendasProdutosUsuario = class(TFrmRelPadrao)
    pnl6: TPanel;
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
    grpLocalVenda: TGroupBox;
    cbbLocalVenda: TJvComboBox;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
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
    grpSubGrupo: TGroupBox;
    edtSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    pnl3: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpCidade: TGroupBox;
    cbbCidade: TcxLookupComboBox;
    grpEstado: TGroupBox;
    cbbEstado: TcxLookupComboBox;
    pnl5: TPanel;
    grpNatOperacao: TGroupBox;
    edtCodigoNatOperacao: TJvComboEdit;
    edtNatOperacaoDescricao: TcxTextEdit;
    grpDevolucao: TGroupBox;
    chkDevolucao: TCheckBox;
    grpPISCOFINS: TGroupBox;
    chkValores: TCheckBox;
    chkPisCofins: TCheckBox;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    pnl4: TPanel;
    grp1: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    grp2: TGroupBox;
    edtCodigoGrupoCliente: TJvComboEdit;
    edtNomeGrupoCliente: TcxTextEdit;
    cxTextEdit1: TcxTextEdit;
    pnl7: TPanel;
    grp4: TGroupBox;
    grp3: TGroupBox;
    edtCodigoRede: TJvComboEdit;
    edtNomeRede: TcxTextEdit;
    edtBairro: TcxTextEdit;
    grpCusto: TGroupBox;
    cbbCusto: TJvComboBox;
    procedure edtProdutoButtonClick(Sender: TObject);
    procedure edtProdutoExit(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtSubGrupoButtonClick(Sender: TObject);
    procedure edtSubGrupoExit(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoGrupoClienteButtonClick(Sender: TObject);
    procedure edtCodigoGrupoClienteExit(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
    procedure edtCodigoNatOperacaoButtonClick(Sender: TObject);
    procedure edtCodigoNatOperacaoExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure edtCodigoRedeButtonClick(Sender: TObject);
    procedure edtCodigoRedeExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorioSintetico();
    procedure ImprimirRelatorioAnalitico();
    procedure ImprimirRelatorio40Colunas();
    procedure PreencherFiltros;
    procedure CarregarDadosVendedor;
    procedure CarregarDadosCliente;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosProduto;
    procedure CarregarDadosNaturezaOperacao;
    procedure CarregarDadosGrupoCliente;
    procedure CarregarDadosRedeCliente;

  public
    { Public declarations }
  end;

var
  frmRelVendasProdutosUsuario: TfrmRelVendasProdutosUsuario;
  vTitulo, vStatus,vTipo, vFiltro, vProduto, vGrupo, vSubGrupo, vMarca, vCliente, vVendedor, vCidade, vEstado, vOrdem, vNatOp, vCodAgrupar: string;
  vSistema, vLocalVenda, vGrupoCliente, vRedeCliente, vBairroCliente, vPiscofins, vQualCusto, vRegiao: string;
  vDataInicial, vDataFinal: TDate;
  vLinha: Integer;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UDMPedidoVenda, UClassGlobal, UntPesquisar,
  UClassCliente, UDMCliente, UDMProdGrupo, UClassClienteGrupo, UDMClienteGrupo,
  UDMProdMarca, UClassNaturezaOperacao, UClassVendedor, UDMVendedor,
  UClassProduto, UDMProduto, UDMProdSubGrupo, UDMCidade, UClassProdGrupo,
  UClassProdMarca, UClassProdSubGrupo, UClassClienteRede, UDMClienteRede,
  UDMClienteBairro, UClassCidade;

procedure TfrmRelVendasProdutosUsuario.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros; //Preencho as variaveis necessarias
      if (cbbTipo.ItemIndex = 0) then
      begin
        UClassPedidoVenda.AbrirQueryRelVendasProdutos(vSistema,
                                                      vStatus,
                                                      vFiltro,
                                                      vGrupo,
                                                      vSubGrupo,
                                                      vMarca,
                                                      vProduto,
                                                      vCliente,
                                                      vVendedor,
                                                      vCidade,
                                                      vEstado,
                                                      vNatOp,
                                                      vOrdem,
                                                      vGrupoCliente,
                                                      vRedeCliente,
                                                      vBairroCliente,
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
          ImprimirRelatorioSintetico
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      end
      else
      begin
        UClassPedidoVenda.AbrirQueryRelProdutosVendidos(vSistema,
                                                        vStatus,
                                                        vFiltro,
                                                        vGrupo,
                                                        vSubGrupo,
                                                        vMarca,
                                                        vProduto,
                                                        vCliente,
                                                        vVendedor,
                                                        vCidade,
                                                        vEstado,
                                                        vNatOp,
                                                        vOrdem,
                                                        vGrupoCliente,
                                                        vRedeCliente,
                                                        vBairroCliente,
                                                        vPiscofins,
                                                        vQualCusto,
                                                        vRegiao,
                                                        'S',
                                                        'S',
                                                        'S',
                                                        'S',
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

procedure TfrmRelVendasProdutosUsuario.CarregarDadosCliente;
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

procedure TfrmRelVendasProdutosUsuario.CarregarDadosGrupo;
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

procedure TfrmRelVendasProdutosUsuario.CarregarDadosGrupoCliente;
var
  vClienteGrupo: TClienteGrupo;
begin
  edtNomeGrupoCliente.Clear;
  if (edtCodigoGrupoCliente.Text = EmptyStr) then
  begin
    edtNomeGrupoCliente.Clear;
    Exit;
  end;
  vClienteGrupo := UClassClienteGrupo.RetornaDadosGrupoCliente(StrToInt(edtCodigoGrupoCliente.Text));
  try
    if (vClienteGrupo.CGruId = 0) then
    begin
      edtCodigoGrupoCliente.Clear;
      edtCodigoGrupoCliente.SetFocus;
      raise Exception.Create('Grupo do Cliente informado não existe.');
    end;
    edtNomeGrupoCliente.Text := vClienteGrupo.CGruDescricao;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TfrmRelVendasProdutosUsuario.CarregarDadosMarca;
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

procedure TfrmRelVendasProdutosUsuario.CarregarDadosNaturezaOperacao;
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

procedure TfrmRelVendasProdutosUsuario.CarregarDadosProduto;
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

procedure TfrmRelVendasProdutosUsuario.CarregarDadosRedeCliente;
var
  vClienteRede: TClienteRede;
begin
  edtNomeRede.Clear;
  if (edtCodigoRede.Text = EmptyStr) then
  begin
    edtNomeRede.Clear;
    Exit;
  end;
  vClienteRede := UClassClienteRede.RetornaDadosRedeCliente(StrToInt(edtCodigoRede.Text));
  try
    if (vClienteRede.CRedId = 0) then
    begin
      edtCodigoRede.Clear;
      edtCodigoRede.SetFocus;
      raise Exception.Create('Rede do Cliente informado não existe.');
    end;
    edtNomeRede.Text := vClienteRede.CRedDescricao;
  finally
    FreeAndNil(vClienteRede);
  end;
end;

procedure TfrmRelVendasProdutosUsuario.CarregarDadosSubGrupo;
var
  vSubGrupo: TProdSubGrupo;
begin
  edtDescricaoSubGrupo.Clear;
  if (edtSubGrupo.Text = EmptyStr) then
    Exit;
  vSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtSubGrupo.Text));
  try
    edtDescricaoProduto.Text := vSubGrupo.PSubGrupoNome;
    if (vSubGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtProduto.Clear;
      edtProduto.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
  finally
    FreeAndNil(vSubGrupo);
  end;
end;

procedure TfrmRelVendasProdutosUsuario.CarregarDadosVendedor;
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoClienteButtonClick(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoClienteExit(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoGrupoButtonClick(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoGrupoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteGrupo.RetornaQueryPesquisa, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo Cliente';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoGrupoCliente.Text := DMClienteGrupo.fdqryPESQUISA_GRUPO_CLIENTECLIG_ID.AsString;
        CarregarDadosGrupoCliente;
        edtCodigoGrupoCliente.SetFocus
      end
      else
        edtCodigoGrupoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassClienteGrupo.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutosUsuario.edtCodigoGrupoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupoCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutosUsuario.edtCodigoGrupoExit(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoMarcaButtonClick(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoMarcaExit(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoNatOperacaoButtonClick(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoNatOperacaoExit(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoRedeButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassClienteRede.RetornaQueryPesquisa, 740, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Rede Cliente';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoRede.Text := DMClienteRede.fdqryPESQUISA_REDE_CLIENTECLIR_ID.AsString;
        CarregarDadosRedeCliente;
        edtCodigoRede.SetFocus
      end
      else
        edtCodigoRede.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassClienteRede.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutosUsuario.edtCodigoRedeExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRedeCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutosUsuario.edtCodigoVendedorButtonClick(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtCodigoVendedorExit(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtProdutoButtonClick(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtProdutoExit(Sender: TObject);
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

procedure TfrmRelVendasProdutosUsuario.edtSubGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo;
      edtSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelVendasProdutosUsuario.edtSubGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelVendasProdutosUsuario.FormShow(Sender: TObject);
begin
  inherited;
   edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipo.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Grupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  // Abrir Query Lista Cidade para Lookup
  UClassCidade.AbrirQueryLista;

  //Observação
  //lblOutrasDespesas.Caption := ' Os Valores de Outras Despesas Acessórias não entra no relatório.' + sLineBreak +
  //                             ' * [Aberto/Todos] - Filtro por Data de Emissão' + sLineBreak +
  //                             ' * [Faturado] - Filtro por Data de Faturamento';

end;

procedure TfrmRelVendasProdutosUsuario.ImprimirRelatorio40Colunas;
begin

end;

procedure TfrmRelVendasProdutosUsuario.ImprimirRelatorioAnalitico;
var
  vTotalFaturado, vTotalCusto, vTotalProduto, vTotalQuebra, vCustoQuebra, vDevolQuebra, vTotalDevol, vQtdeTotal, vQtdeQuebra: Currency;
  vContador, vContadorQuebra: Integer;
  vQuebra: string;
//procedure IncrementaLinha();
//begin
//  if (vLinha = 65) then
//    RDprint.Novapagina
//  else
//    vLinha := vLinha + 1;
//end;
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
//    end
//    else
//    begin
//      vTotalFaturado   := vTotalFaturado + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency;
//      vTotalCusto      := vTotalCusto + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency;
//      vTotalQuebra     := vTotalQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency;
//      vCustoQuebra     := vCustoQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency;
//      vQtdeQuebra      := vQtdeQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency;
//      vQtdeTotal       := vQtdeTotal + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency;
//    end;
//
//    vTotalDevol      := vTotalDevol + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency;
//    vDevolQuebra     := vDevolQuebra + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency;
//
//    vContador        := vContador + 1;
//    vContadorQuebra  := vContadorQuebra + 1;
//
//    if (vQuebra <> DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString) then
//    begin
//      //Atualizo a variavel
//      vQuebra := DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString;
//
//      if (cbbEscolha.ItemIndex = 0) then RDprint.ImpF(vLinha, 02, 'GRUPO...: ', [comp12, negrito]);
//      if (cbbEscolha.ItemIndex = 1) then RDprint.ImpF(vLinha, 02, 'MARCA...: ', [comp12, negrito]);
//      if (cbbEscolha.ItemIndex = 2) then RDprint.ImpF(vLinha, 02, 'CIDADE..: ', [comp12, negrito]);
//      if (cbbEscolha.ItemIndex = 3) then RDprint.ImpF(vLinha, 02, 'CLIENTE..: ', [comp12, negrito]);
//      if (cbbEscolha.ItemIndex = 4) then RDprint.ImpF(vLinha, 02, 'VENDEDOR: ', [comp12, negrito]);
//
//      RDprint.ImpVal(vLinha, 12, '0000', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_CODIGO.AsInteger, [comp12, negrito]);
//      RDprint.ImpF(vLinha, 17, ' - ' + DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString, [comp12, negrito]);
//      IncrementaLinha;
//
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//    end;
//
//    RDprint.ImpVal(vLinha, 02, '000000000', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_PRODUTO.AsInteger, [comp20]);
//    RDprint.ImpF(vLinha, 10, Copy(DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPRD_DESCRICAO.AsString, 01, 60), [comp20]);
//
//    if (chkPisCofins.Checked = True) then
//    begin
//      RDprint.ImpVal(vLinha, 40, '##,##0.00', (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPRD_PIS.AsCurrency * DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency /100), [comp20]);
//      RDprint.ImpVal(vLinha, 50, '##,##0.00', (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPRD_COFINS.AsCurrency * DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency /100), [comp20]);
//    end;
//
//    if (chkDevolucao.Checked = True) then
//    begin
//      RDprint.ImpVal(vLinha, 60, '#####0', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency -
//                                           DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QTDE_DEV.AsCurrency, [comp20]);
//    end
//    else
//    begin
//      RDprint.ImpVal(vLinha, 60, '#####0', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_QUANTIDADE.AsCurrency, [comp20]);
//    end;
//
//    if (chkValores.Checked = True) then
//    begin
//      RDprint.ImpVal(vLinha, 65, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency, [comp20]);
//
//      if (chkDevolucao.Checked = True) then
//      begin
//        RDprint.ImpVal(vLinha, 74, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency -
//                                                    DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_DEVOLVIDO.AsCurrency, [comp20]);
//
//        //RDprint.ImpVal(vLinha, 83, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency -
//        //                                            DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_DEV.AsCurrency, [comp20]);
//      end
//      else
//      begin
//        RDprint.ImpVal(vLinha, 74, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_VALOR_TOTAL.AsCurrency, [comp20]);
//
//        //RDprint.ImpVal(vLinha, 83, '##,###,##0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_CUSTO_TOTAL.AsCurrency, [comp20]);
//      end;
//
//      //RDprint.ImpVal(vLinha, 92, '####0.00', DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSPEVI_MARGEM.AsCurrency, [comp20]);
//    end;
//    IncrementaLinha;
//
//    DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Next;
//
//    if ((vQuebra <> DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOSAGRUPAR_DESCRICAO.AsString) or (DMPedidoVenda.fdqryREL_PRODUTOS_VENDIDOS.Eof)) then
//    begin
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//      RDprint.ImpF(vLinha, 02,'TOTAL REGISTRO(S):', [comp20,  negrito]);
//      RDprint.ImpF(vLinha, 14, IntToStr(vContadorQuebra), [comp20,  negrito]);
//
//      if (chkValores.Checked = True) then
//      begin
//        RDprint.ImpF(vLinha, 40, 'VALOR TOTAL:', [comp20,  negrito]);
//        RDprint.ImpVal(vLinha, 60, '#####0', vQtdeQuebra, [comp20, negrito]);
//        RDprint.ImpVal(vLinha, 65, '##,###,##0.00', vDevolQuebra, [comp20, negrito]);
//        RDprint.ImpVal(vLinha, 74, '##,###,##0.00', vTotalQuebra, [comp20, negrito]);
//        //RDprint.ImpVal(vLinha, 83, '##,###,##0.00', vCustoQuebra, [comp20, negrito]);
//        //RDprint.ImpVal(vLinha, 92, '####0.00', (((vTotalQuebra - vCustoQuebra) * 100) / vCustoQuebra), [comp20, negrito]);
//      end;
//
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//      vQtdeQuebra  := 0;
//      vTotalQuebra := 0;
//      vCustoQuebra := 0;
//      vDevolQuebra := 0;
//      vContadorQuebra := 0;
//    end;
//  end;
//
//  if (chkValores.Checked = True) then
//  begin
//    RDprint.ImpF(vLinha, 02,'TOTAL REGISTRO(S):', [comp20,  negrito]);
//    RDprint.ImpF(vLinha, 14, IntToStr(vContador), [comp20,  negrito]);
//    RDprint.ImpF(vLinha, 40, 'TOTAL GERAL:', [comp20,  negrito]);
//    RDprint.ImpVal(vLinha, 60, '#####0', vQtdeTotal, [comp20, negrito]);
//    RDprint.ImpVal(vLinha, 65, '##,###,##0.00', vTotalDevol, [comp20, negrito]);
//    RDprint.ImpVal(vLinha, 74, '##,###,##0.00', vTotalFaturado, [comp20, negrito]);
//    //RDprint.ImpVal(vLinha, 83, '##,###,##0.00', vTotalCusto, [comp20, negrito]);
//    //RDprint.ImpVal(vLinha, 92, '####0.00', (((vTotalFaturado - vTotalCusto) * 100) / vTotalCusto), [comp20, negrito]);
//  end;
//  IncrementaLinha;
//
//  RDprint.Fechar;
end;

procedure TfrmRelVendasProdutosUsuario.ImprimirRelatorioSintetico;
var
  vTotalFaturado, vTotalCusto, vTotalProduto : Currency;
  vTotalDevolvido, vValorDevolvido, vQtdeDevolvido, vCustoDevolvido, vQtdeTotal: Currency;
  vContadorQuebra, vContadorProduto, i: Integer;
//procedure IncrementaLinha();
//begin
//  if (vLinha = 65) then
//    RDprint.Novapagina
//  else
//    vLinha := vLinha + 1;
//end;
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
//
//    if (chkPisCofins.Checked = True) then
//    begin
//      RDprint.ImpVal(vLinha, 38, '#,###,##0.00', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_PIS.AsCurrency *
//                                                  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency /100), [comp20]);
//
//      RDprint.ImpVal(vLinha, 47, '#,###,##0.00', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPRD_COFINS.AsCurrency *
//                                                  DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency /100), [comp20]);
//    end;
//
//    RDprint.ImpVal(vLinha, 56, '######0.##', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_QUANTIDADE.AsCurrency -
//                                             vQtdeDevolvido), [comp20]);
//
//
//    if (chkValores.Checked = True) then
//    begin
//      RDprint.ImpVal(vLinha, 64, '#,###,##0.00', vValorDevolvido, [comp20]);
//
//      if (chkDevolucao.Checked = True) then
//      begin
//        RDprint.ImpVal(vLinha, 73, '#,###,##0.00', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency -
//                                                   vValorDevolvido), [comp20]);
//
//        //RDprint.ImpVal(vLinha, 82, '#,###,##0.00', (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency -
//        //                                            DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_DEV.AsCurrency), [comp20]);
//
//        //RDprint.ImpVal(vLinha, 91, '##0.00', (((DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency -
//        //                                        (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency -
//        //                                         DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_DEV.AsCurrency)) * 100) /
//        //                                         (DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency -
//        //                                         DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_DEV.AsCurrency)), [comp20]);
//      end
//      else
//      begin
//        RDprint.ImpVal(vLinha, 73, '#,###,##0.00', DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency, [comp20]);
//
//        //RDprint.ImpVal(vLinha, 82, '#,###,##0.00', DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency, [comp20]);
//
//        //RDprint.ImpVal(vLinha, 91, '##0.00', (((DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_ITEM_TOTAL.AsCurrency -
//        //                                        DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency) * 100) /
//        //                                        DMPedidoVenda.fdqryREL_VENDAS_PRODUTOSPEVI_CUSTO_TOTAL.AsCurrency), [comp20]);
//      end;
//    end;
//
//    IncrementaLinha;
//
//    DMPedidoVenda.fdqryREL_VENDAS_PRODUTOS.Next;
//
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
//    RDprint.ImpVal(vLinha, 56, '######0.##', (vQtdeTotal), [comp20]);
//    RDprint.ImpVal(vLinha, 63, '##,###,##0.00', vTotalDevolvido, [comp20, negrito]);
//    if (chkDevolucao.Checked = True) then
//      RDprint.ImpVal(vLinha, 72, '##,###,##0.00', (vTotalFaturado - vTotalDevolvido), [comp20, negrito])
//    else
//      RDprint.ImpVal(vLinha, 72, '##,###,##0.00', vTotalFaturado, [comp20, negrito]);
//    //RDprint.ImpVal(vLinha, 82, '#,###,##0.00', (vTotalCusto), [comp20, negrito]);
//    //RDprint.ImpVal(vLinha, 91, '##0.00', (((vTotalFaturado - vTotalCusto) * 100) / vTotalCusto), [comp20, negrito]);
//  end;
//
//  IncrementaLinha;
//  RDprint.Fechar;
end;

procedure TfrmRelVendasProdutosUsuario.PreencherFiltros;
begin
  vStatus        := EmptyStr;
  vTipo          := EmptyStr;
  vFiltro        := EmptyStr;
  vTitulo        := EmptyStr;
  vProduto       := EmptyStr;
  vGrupo         := EmptyStr;
  vSubGrupo      := EmptyStr;
  vMarca         := EmptyStr;
  vCliente       := EmptyStr;
  vVendedor      := EmptyStr;
  vCidade        := EmptyStr;
  vEstado        := EmptyStr;
  vNatOp         := EmptyStr;
  vOrdem         := EmptyStr;
  vSistema       := EmptyStr;
  vLocalVenda    := EmptyStr;
  vGrupoCliente  := EmptyStr;
  vRedeCliente   := EmptyStr;
  vBairroCliente := EmptyStr;
  vRegiao        := EmptyStr;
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
  end;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := 'F';
    1 : vStatus := 'A';
    2 : vStatus := 'T';
  end;

  case (cbbCusto.ItemIndex) of
    0 : vQualCusto := 'N';
    1 : vQualCusto := 'M';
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
    0 : vLocalVenda := 'T';   //TODOS
    1 : vLocalVenda := 'P';   //PEDIDOS
    2 : vLocalVenda := 'O';   //ORCAMENTOS
    3 : vLocalVenda := 'C';   //CUPOM FISCAL
    4 : vLocalVenda := 'N';   //NFC-E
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

  if (edtSubGrupo.Text <> EmptyStr) then
  begin
    vSubGrupo  := edtSubGrupo.Text;
    vTitulo := vTitulo + ' - SUBGRUPO: ' + edtDescricaoSubGrupo.Text;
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

  if (edtCodigoRede.Text <> EmptyStr) then
  begin
    vRedeCliente := edtCodigoRede.Text;
    vTitulo := vTitulo + ' - REDE: ' + edtNomeRede.Text;
  end;

  if (edtBairro.Text <> EmptyStr) then
  begin
    vBairroCliente := edtBairro.Text;
    vTitulo := vTitulo + ' - Bairro: ' + edtBairro.Text;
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

  if (edtCodigoGrupoCliente.Text <> EmptyStr) then
  begin
    vGrupoCliente := edtCodigoGrupoCliente.Text;
    vTitulo  := vTitulo + ' - GRUPO CLIENTE: ' + edtNomeGrupoCliente.Text;
  end;
end;

procedure TfrmRelVendasProdutosUsuario.RDprintNewPage(Sender: TObject;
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
//  if (cbbTipo.ItemIndex = 0) then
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
//      RDprint.ImpF(06, 64, 'VLR DEVOLVIDO', [comp20, negrito]);
//      RDprint.ImpF(06, 73, 'VLR FATURADO', [comp20, negrito]);
//      //RDprint.ImpF(06, 84, 'VLR CUSTO', [comp20, negrito]);
//      //RDprint.ImpF(06, 91, 'MARGEM', [comp20, negrito]);
//    end;
//  end
//  else
//  begin
//    RDprint.ImpF(06, 02, 'PRODUTO', [comp20, negrito]);
//
//    if (chkPisCofins.Checked = True) then
//    begin
//      RDprint.ImpF(06, 45, 'PIS', [comp20, negrito]);
//      RDprint.ImpF(06, 51, 'COFINS', [comp20, negrito]);
//    end;
//
//    RDprint.ImpF(06, 10, 'DECRICAO PRODUTO', [comp20, negrito]);
//    RDprint.ImpF(06, 61, 'QTDE', [comp20, negrito]);
//
//    if (chkValores.Checked = True) then
//    begin
//      RDprint.ImpF(06, 67, 'VLR DEVOL', [comp20, negrito]);
//      RDprint.ImpF(06, 76, 'VLR VENDA', [comp20, negrito]);
//      //RDprint.ImpF(06, 86, 'VLR CUSTO', [comp20, negrito]);
//      //RDprint.ImpF(06, 93, 'MARGEM', [comp20, negrito]);
//    end;
//  end;
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  vLinha := 8;
end;

end.
