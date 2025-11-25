unit URelNotaFiscal;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  cxEdit, JvToolEdit, Vcl.Mask,
  cxTextEdit,
  JvCombobox, System.DateUtils, System.StrUtils, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, JvExMask, JvExStdCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvBaseEdits;

type
  TFrmRelNotaFiscal = class(TFrmRelPadrao)
    pnlDiversos: TPanel;
    grpTipoRel: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    grpTipoNfe: TGroupBox;
    cbbTipoNota: TJvComboBox;
    grpTipo: TGroupBox;
    cbbEntradaSaida: TJvComboBox;
    grpStaus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpSerieNFCe: TGroupBox;
    pnlCliente: TPanel;
    grpEscolha: TGroupBox;
    cbbDestinatario: TJvComboBox;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpFornecedor: TGroupBox;
    edtCodigoFornecedor: TJvComboEdit;
    edtNomeFornecedor: TcxTextEdit;
    pnlPeriodo: TPanel;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpNatureza: TGroupBox;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDescricaoNatOp: TcxTextEdit;
    edtCFOP: TcxTextEdit;
    edtNaturezaOp: TJvComboEdit;
    pnlProduto: TPanel;
    grpProduto: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtNomeProduto: TcxTextEdit;
    edtNumeroSerie: TJvComboEdit;
    grpCodigoNfe: TGroupBox;
    edtNumero: TcxTextEdit;
    tsCFOP: TTabSheet;
    pnl2: TPanel;
    grpSelecao: TGroupBox;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnItensDBTableViewCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    lbl81: TLabel;
    lbl91: TLabel;
    lbl101: TLabel;
    edtDescricaoNatOp1: TcxTextEdit;
    edtCFOP1: TcxTextEdit;
    edtNaturezaOp1: TJvComboEdit;
    cxgrdbclmnItensDBTableViewCadastroDBTableView1SEL_CODIGO: TcxGridDBColumn;
    dsSelecao: TDataSource;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    pnlImposto: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpGrupo1: TGroupBox;
    edtImposto: TJvCalcEdit;
    pnlMarca: TPanel;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpQuebra: TGroupBox;
    cbbQuebra: TJvComboBox;
    tsLegendas: TTabSheet;
    Panel1: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl6: TLabel;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbbDestinatarioChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPerquisaFornecedorClick(Sender: TObject);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure edtNaturezaOpButtonClick(Sender: TObject);
    procedure edtNaturezaOpExit(Sender: TObject);
    procedure edtNaturezaOpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbbTipoNotaChange(Sender: TObject);
    procedure edtCodigoFornecedorButtonClick(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoFornecedorExit(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtNumeroSerieButtonClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure edtNaturezaOp1ButtonClick(Sender: TObject);
    procedure edtNaturezaOp1Exit(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure cbbTipoRelatorioChange(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    function RetornarStatus(pStatus: string): string;
    procedure CarregarDadosNatOp;
    procedure CarregarDadosNatOper;
    procedure CarregarDadosFornecedor;
    procedure CarregarDadosCliente;
    procedure CarregarDadosProduto;
    procedure CarregarDadosGrupo();
    procedure CarregarDadosMarca();
    procedure GerarRelatorio;
    procedure HabilitaEmitenteDestinatario;
    procedure HabilitaNaturezaOperacao;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pCFOP, pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteCFOP(pCFOP: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmRelNotaFiscal: TFrmRelNotaFiscal;
  vLinha: Integer;
  vTipoRel, vTipoNota, vEntradaSaida, vStatus, vNumeroNF, vNatOp, vCliente, vFornecedor, vProduto: string;
  vGrupo, vDestReme, vFiltro, vNumeroSerie, vMarca: string;
  vEmissaoInicial, vEmissaoFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente, UClassFornecedor, UClassNotaFiscalEmitida,
  UDMNotaFiscalEmitida, UntPesquisar, UDMFornecedor, UDMCliente,
  UClassNaturezaOperacao, UClassProduto, UDMProduto, UClassProdGrupo,
  UDMProdGrupo, UDMOrcamentoConfig, UClassOrcamentoConfig, UDMProdMarca, UClassProdMarca;

procedure TFrmRelNotaFiscal.btnConfirmarClick(Sender: TObject);
var
  SqlPadrao: string;
  vQuebra: string;
begin
  inherited;
  try
    try
      PreencherFiltros;

      if (vEmissaoInicial <= 0) then
      begin
        pgcManutencao.ActivePage := tsFiltros;
        edtEmissaoFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vEmissaoInicial > vEmissaoFinal) then
      begin
        pgcManutencao.ActivePage := tsFiltros;
        edtEmissaoFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      if (vTipoRel = 'S') then
      begin
        UClassNotaFiscalEmitida.AbrirQueryRelatorioNotaFiscal(vTipoRel, vTipoNota, vEntradaSaida, vStatus, vNumeroNF, MontaSqlSelecao, vDestReme,
                                                              vCliente, vFornecedor, vProduto, vGrupo, vNumeroSerie, vMarca, vEmissaoInicial,
                                                              vEmissaoFinal, cbbTipoRelatorio.ItemIndex);

        if (DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL.RecordCount > 0)  then
        begin
          //Filtrar resumo CFOP
          UClassNotaFiscalEmitida.AbrirQueryRelatorioNotaFiscalResumoCFOP(vTipoRel, vTipoNota, vEntradaSaida, vStatus, vNumeroNF, MontaSqlSelecao,
                                                                          vDestReme, vCliente, vFornecedor, vProduto, vGrupo, vNumeroSerie, vMarca,
                                                                          vEmissaoInicial, vEmissaoFinal);

          //Filtrar resumo PGTO
          UClassNotaFiscalEmitida.AbrirQueryRelatorioNotaFiscalResumoPGTO(vTipoRel, vTipoNota, vEntradaSaida, vStatus, vNumeroNF, MontaSqlSelecao,
                                                                          vDestReme, vCliente, vFornecedor, vProduto, vGrupo, vNumeroSerie, vMarca,
                                                                          vEmissaoInicial, vEmissaoFinal);
          GerarRelatorio;
        end
        else
          MessageDlg('Nenhum registro encontrado.  ', mtInformation, [mbOk], 0);
      end
      else
      if (vTipoRel = 'A') then
      begin
        UClassNotaFiscalEmitida.AbrirQueryRelatorioNotaFiscalItem(vTipoRel, vTipoNota, vEntradaSaida, vStatus, vNumeroNF, MontaSqlSelecao, vDestReme,
                                                                  vCliente, vFornecedor, vProduto, vGrupo, vNumeroSerie, vMarca, vEmissaoInicial,
                                                                  vEmissaoFinal);

        if (DMNotaFiscalEmitida.fdqryREL_NOTA_FISCAL_ITEM.RecordCount > 0)  then
          GerarRelatorio
        else
          MessageDlg('Nenhum registro encontrado.  ', mtInformation, [mbOk], 0);
      end
      else
      if (vTipoRel = 'I') or (vTipoRel = 'N') then
      begin
        if (cbbQuebra.ItemIndex = 0) then
          vQuebra := 'G'
        else
        if (cbbQuebra.ItemIndex = 1) then
          vQuebra := 'M'
        else
        if (cbbQuebra.ItemIndex = 2) then
          vQuebra := 'N'
        else
        if (cbbQuebra.ItemIndex = 3) then
          vQuebra := 'C';

        UClassNotaFiscalEmitida.AbrirQueryRelatorioNotaFiscalItemVendidos(vQuebra, vTipoNota, vEntradaSaida, vStatus, vNumeroNF, MontaSqlSelecao, vDestReme,
                                                                          vCliente, vFornecedor, vProduto, vGrupo, vNumeroSerie, vMarca, vEmissaoInicial,
                                                                          vEmissaoFinal);

        if (DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.RecordCount > 0)  then
          GerarRelatorio
        else
          MessageDlg('Nenhum registro encontrado.  ', mtInformation, [mbOk], 0);
      end;
    finally
      if (vTipoRel = 'S') then
      begin
        UClassNotaFiscalEmitida.FecharQueryRelatorioNotaFiscal;
        DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_CFOP.Close;
        DMNotaFiscalEmitida.fdqryREL_NF_RESUMO_PGTO.Close;
      end
      else
      begin
        UClassNotaFiscalEmitida.FecharQueryRelatorioNotaFiscalItem;
        DMNotaFiscalEmitida.fdqryRel_NF_Vendidos.Close;
      end;

    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelNotaFiscal.btnExcluirRegistroClick(Sender: TObject);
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

procedure TFrmRelNotaFiscal.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteCFOP(edtCFOP1.Text) then
  begin
    InserirTabelaSelecao(edtCFOP1.Text, edtDescricaoNatOp1.Text);
    edtCFOP1.Clear;
    edtDescricaoNatOp1.Clear;
    edtNaturezaOp1.Clear;
  end;
  edtNaturezaOp1.SetFocus;
end;

procedure TFrmRelNotaFiscal.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  edtNaturezaOp1.SetFocus;
end;

procedure TFrmRelNotaFiscal.btnPerquisaFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtcodigoFornecedor.Text := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_RSOCIAL_NOME.AsString;
      edtCodigoFornecedor.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelNotaFiscal.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString;
      edtCodigoCliente.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelNotaFiscal.CarregarDadosCliente;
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

procedure TFrmRelNotaFiscal.CarregarDadosFornecedor;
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

procedure TFrmRelNotaFiscal.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TFrmRelNotaFiscal.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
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
      raise Exception.Create('Marca informado não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TFrmRelNotaFiscal.CarregarDadosNatOp;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  edtCFOP.Text := EmptyStr;
  edtDescricaoNatOp.Text := EmptyStr;
  if (edtNaturezaOp.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtNaturezaOp.Text));
  edtCFOP.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp.Text := vNaturezaOperacao.NopDescricaoNF;
  if (vNaturezaOperacao.NopId = 0) then
  begin
    edtNaturezaOp.Clear;
    edtNaturezaOp.SetFocus;
    raise Exception.Create('Natureza de operação informada não Existe');
  end;
//  if (vNaturezaOperacao.NopEmitirReceber <> vTipoNota) then
//  begin
//    edtNaturezaOp.Clear;
//    edtCFOP.Clear;
//    edtDescricaoNatOp.Clear;
//    edtNaturezaOp.SetFocus;
//    raise Exception.Create('Natureza de operação informada deve ser de ' + TGlobal.GetInstance.iif(vTipoNota = 'E', 'EMISSÃO', 'RECEBIMENTO'));
//  end;
end;

procedure TFrmRelNotaFiscal.CarregarDadosNatOper;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  edtCFOP1.Text := EmptyStr;
  edtDescricaoNatOp1.Text := EmptyStr;
  if (edtNaturezaOp1.Text = EmptyStr) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(StrToInt(edtNaturezaOp1.Text));
  edtCFOP1.Text := vNaturezaOperacao.NopCfop;
  edtDescricaoNatOp1.Text := vNaturezaOperacao.NopDescricaoNF;
  if (vNaturezaOperacao.NopId = 0) then
  begin
    edtNaturezaOp1.Clear;
    edtNaturezaOp1.SetFocus;
    raise Exception.Create('Natureza de operação informada não Existe');
  end;
//  if (vNaturezaOperacao.NopEmitirReceber <> vTipoNota) then
//  begin
//    edtNaturezaOp1.Clear;
//    edtCFOP1.Clear;
//    edtDescricaoNatOp1.Clear;
//    edtNaturezaOp1.SetFocus;
//    raise Exception.Create('Natureza de operação informada deve ser de ' + TGlobal.GetInstance.iif(vTipoNota = 'E', 'EMISSÃO', 'RECEBIMENTO'));
//  end;
end;

procedure TFrmRelNotaFiscal.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtNomeProduto.Clear;
  if (edtCodigoProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoProduto.Text));
  try
    edtNomeProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtNomeProduto.Clear;
      edtCodigoProduto.Clear;
      edtCodigoProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmRelNotaFiscal.cbbDestinatarioChange(Sender: TObject);
begin
  inherited;
  HabilitaEmitenteDestinatario;
end;

procedure TFrmRelNotaFiscal.cbbTipoNotaChange(Sender: TObject);
begin
  inherited;
  HabilitaNaturezaOperacao;
  if (cbbTipoNota.ItemIndex = 3) then
  begin
    cbbStatus.ItemIndex := 0;
    //grpStaus.Enabled := False;
  end
  else
  begin
    grpStaus.Enabled := True;
  end;
end;

procedure TFrmRelNotaFiscal.cbbTipoRelatorioChange(Sender: TObject);
begin
  inherited;
  if (cbbTipoRelatorio.ItemIndex = 4) then
  begin
//    edtCodigoMarca.Clear;
//    edtDescricaoMarca.Clear;
//    grpMarca.Enabled := False;
    grpQuebra.Enabled := False;
    cbbQuebra.ItemIndex := 2;

//    grpTipoNfe.Enabled := True;
//    grpTipo.Enabled := True;
//    grpStaus.Enabled := True;
  end
  else
  begin
    grpQuebra.Enabled := True;
    cbbQuebra.ItemIndex := 0;
  end;
end;

procedure TFrmRelNotaFiscal.edtCodigoClienteButtonClick(Sender: TObject);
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

procedure TFrmRelNotaFiscal.edtCodigoClienteExit(Sender: TObject);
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

procedure TFrmRelNotaFiscal.edtCodigoFornecedorButtonClick(Sender: TObject);
begin
  inherited;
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

procedure TFrmRelNotaFiscal.edtCodigoFornecedorExit(Sender: TObject);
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

procedure TFrmRelNotaFiscal.edtCodigoGrupoButtonClick(Sender: TObject);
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

procedure TFrmRelNotaFiscal.edtCodigoGrupoExit(Sender: TObject);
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

procedure TFrmRelNotaFiscal.edtCodigoMarcaButtonClick(Sender: TObject);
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

procedure TFrmRelNotaFiscal.edtCodigoMarcaExit(Sender: TObject);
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

procedure TFrmRelNotaFiscal.edtCodigoProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtCodigoProduto.SetFocus;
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

procedure TFrmRelNotaFiscal.edtCodigoProdutoExit(Sender: TObject);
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

procedure TFrmRelNotaFiscal.edtNaturezaOp1ButtonClick(Sender: TObject);
begin
  inherited;
  PreencherFiltros;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa(vTipoNota),965, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNaturezaOp1.Text := UClassNaturezaOperacao.RetornarQueryPesquisa(vTipoNota).FieldByName('nop_id').AsString;
        CarregarDadosNatOper;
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

procedure TFrmRelNotaFiscal.edtNaturezaOp1Exit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOper;
    if (Trim(edtNaturezaOp1.Text) <> EmptyStr) then
      btnIncluirRegistro.Click;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelNotaFiscal.edtNaturezaOpButtonClick(Sender: TObject);
begin
  inherited;
  PreencherFiltros;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa(vTipoNota),965, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNaturezaOp.Text := UClassNaturezaOperacao.RetornarQueryPesquisa(vTipoNota).FieldByName('nop_id').AsString;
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

procedure TFrmRelNotaFiscal.edtNaturezaOpExit(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelNotaFiscal.edtNaturezaOpKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
 // if ((Key = VK_RETURN) and (edtNaturezaOp.Text = EmptyStr)) then
 //   edtNaturezaOpButtonClick(self);
end;

procedure TFrmRelNotaFiscal.FecharTabelaSelecao;
begin

end;

procedure TFrmRelNotaFiscal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCliente.FecharQueryPesquisa;
  UClassFornecedor.FecharQueryPesquisa;
end;

procedure TFrmRelNotaFiscal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if (key = vk_F12) then
//    btnConfirmarClick(Sender);
end;

procedure TFrmRelNotaFiscal.FormShow(Sender: TObject);
begin
  inherited;
  // Colocar Filtros de Cliente e Fornecedor Invisiveis
  edtCodigoCliente.Clear;
  edtCodigoFornecedor.Clear;
  edtNaturezaOp.Enabled := False;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtEmissaoInicial.Date := StartOfTheMonth(getNow);
  edtEmissaoFinal.Date := EndOfTheMonth(getNow);
  cbbTipoRelatorio.SetFocus;
  HabilitaNaturezaOperacao;
  HabilitaEmitenteDestinatario;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  // Abrir Query Pesquisa Cliente para Lookup
  UClassCliente.AbrirQueryPesquisa;
  // Abrir Query Pesquisa Fornecedor para Lookup
  UClassFornecedor.AbrirQueryPesquisa;
  //Prepara selecao
  PreparaTabelaSelecao;
  pgcManutencao.ActivePage := tsFiltros;
  cbbTipoRelatorioChange(Self);
end;

procedure TFrmRelNotaFiscal.GerarRelatorio;
begin
  if (cbbTipoRelatorio.ItemIndex = 0) then
  begin
    try
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL.variables['vTituloRelatorio'] := QuotedStr('Listagem de Notas Fiscais');
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL.variables['vImposto']      := QuotedStr(CurrToStr(edtImposto.Value));
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL.variables['vTipoNota']     := QuotedStr(vTipoNota);
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                               '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                               '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));

      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL.ShowReport();
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
      end;
    end;
  end
  else
  if (cbbTipoRelatorio.ItemIndex = 1) then
  begin
    try
      DMNotaFiscalEmitida.frxREL_NOTA_FISCAL2.variables['vTituloRelatorio'] := QuotedStr('Listagem de Notas Fiscais');
      DMNotaFiscalEmitida.frxREL_NOTA_FISCAL2.variables['vImposto']      := QuotedStr(CurrToStr(edtImposto.Value));
      DMNotaFiscalEmitida.frxREL_NOTA_FISCAL2.variables['vTipoNota']     := QuotedStr(vTipoNota);
      DMNotaFiscalEmitida.frxREL_NOTA_FISCAL2.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMNotaFiscalEmitida.frxREL_NOTA_FISCAL2.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMNotaFiscalEmitida.frxREL_NOTA_FISCAL2.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      DMNotaFiscalEmitida.frxREL_NOTA_FISCAL2.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                               '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                               '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));

      DMNotaFiscalEmitida.frxREL_NOTA_FISCAL2.ShowReport();
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
      end;
    end;

  end
  else
  if (vTipoRel = 'A') then
  begin
    try
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL_ITEM.variables['vTituloRelatorio'] := QuotedStr('Listagem de Notas Fiscais');
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL_ITEM.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL_ITEM.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);

      if (vProduto <> EmptyStr) then
        DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL_ITEM.variables['vMostraSoma'] := QuotedStr('S')
      else
        DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL_ITEM.variables['vMostraSoma'] := QuotedStr('N');

      DMNotaFiscalEmitida.frxrprtREL_NOTA_FISCAL_ITEM.ShowReport();
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
      end;
    end;
  end
  else
  if (vTipoRel = 'I') or (vTipoRel = 'N') then
  begin
    try
      DMNotaFiscalEmitida.frxrprtREL_NF_VENDIDOS.variables['vTituloRelatorio'] := QuotedStr('Listagem Itens Vendidos de NF-e');
      DMNotaFiscalEmitida.frxrprtREL_NF_VENDIDOS.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMNotaFiscalEmitida.frxrprtREL_NF_VENDIDOS.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMNotaFiscalEmitida.frxrprtREL_NF_VENDIDOS.variables['vNCM']             := QuotedStr(vTipoRel);
      DMNotaFiscalEmitida.frxrprtREL_NF_VENDIDOS.ShowReport();
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
      end;
    end;
  end;
end;

procedure TFrmRelNotaFiscal.HabilitaEmitenteDestinatario;
begin
  if (cbbDestinatario.ItemIndex = 0) then
  begin
    edtCodigoCliente.Clear;
    edtCodigoFornecedor.Clear;
    edtNomeCliente.Clear;
    edtNomeFornecedor.Clear;
    grpCliente.Visible := True;
    grpCliente.enabled := False;
    grpFornecedor.Visible := False;
  end
  else
  if (cbbDestinatario.ItemIndex = 1) then
  begin
    edtCodigoFornecedor.Clear;
    edtCodigoCliente.Clear;
    edtNomeCliente.Clear;
    edtNomeFornecedor.Clear;
    grpCliente.Visible := True;
    grpCliente.enabled := True;
    grpFornecedor.Visible := False;
  end
  else
  if (cbbDestinatario.ItemIndex = 2) then
  begin
    edtCodigoCliente.Clear;
    edtCodigoFornecedor.Clear;
    edtNomeCliente.Clear;
    edtNomeFornecedor.Clear;
    grpCliente.Visible := False;
    grpFornecedor.Visible := True;
  end;
end;

procedure TFrmRelNotaFiscal.HabilitaNaturezaOperacao;
begin
  if (cbbTipoNota.ItemIndex = 0) then
  begin
    edtNaturezaOp.Text := EmptyStr;
    CarregarDadosNatOp;
    edtNaturezaOp.Enabled := False;
  end
  else
    edtNaturezaOp.Enabled := True;
end;


procedure TFrmRelNotaFiscal.InserirTabelaSelecao(pCFOP, pDescricao: string);
begin
  fdmSelecao.Insert;
    fdqrySelecaoSEL_CODIGO.AsString := pCFOP;
    fdqrySelecaoSEL_NOME.AsString  := pDescricao;
  fdmSelecao.Post;
  fdmSelecao.Refresh;
  fdmSelecao.Last;
end;

function TFrmRelNotaFiscal.MontaSqlSelecao: string;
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
      vSql := vSql + '(tb_nota_fiscal_item.nfi_cfop = ' + QuotedStr(fdqrySelecaoSEL_CODIGO.AsString) + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TFrmRelNotaFiscal.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsCFOP) then
    edtNaturezaOp1.SetFocus;
end;

procedure TFrmRelNotaFiscal.edtNumeroSerieButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassOrcamentoConfig.RetornaQueryPesquisa(True), 500, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'ECF';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
        edtNumeroSerie.Text := DMOrcamentoConfig.fdqryPESQUISA_NFCEECF_NFCE_SERIE.AsString;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelNotaFiscal.PreencherFiltros;
begin
  vTipoNota         := EmptyStr;
  vEntradaSaida     := EmptyStr;
  vStatus           := EmptyStr;
  vNumeroNF         := EmptyStr;
  vNatOp            := EmptyStr;
  vDestReme         := EmptyStr;
  vCliente          := EmptyStr;
  vFornecedor       := EmptyStr;
  vProduto          := EmptyStr;
  vGrupo            := EmptyStr;
  vNumeroSerie      := EmptyStr;
  vEmissaoInicial   := 0;
  vEmissaoFinal     := 0;

  case (cbbTipoRelatorio.ItemIndex) of
    0 : vTipoRel := 'S';
    1 : vTipoRel := 'S';
    2 : vTipoRel := 'A';
    3 : vTipoRel := 'I';
    4 : vTipoRel := 'N';
  end;

  case (cbbTipoNota.ItemIndex) of
    0 : vTipoNota := EmptyStr;
    1 : vTipoNota := 'E';
    2 : vTipoNota := 'R';
    3 : vTipoNota := 'N';
  end;

  case (cbbEntradaSaida.ItemIndex) of
    0 : vEntradaSaida := EmptyStr;
    1 : vEntradaSaida := 'E';
    2 : vEntradaSaida := 'S';
  end;

  case (cbbStatus.ItemIndex) of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'D';
    2 : vStatus := 'G';
    3 : vStatus := 'P';
    4 : vStatus := 'T';
    5 : vStatus := 'E';
    6 : vStatus := 'C';
  end;

  vNumeroNF        := edtNumero.Text;
  vNumeroSerie     := edtNumeroSerie.Text;
  vEmissaoInicial  := edtEmissaoInicial.Date;
  vEmissaoFinal    := edtEmissaoFinal.Date;

  vFiltro := 'Período: ' + edtEmissaoInicial.Text + ' até ' + edtEmissaoFinal.Text;

  if (vNumeroSerie <> EmptyStr) then
    vFiltro := vFiltro + '\ Série: ' + edtNumeroSerie.Text;

  vNatOp           := edtNaturezaOp.Text;

  case (cbbDestinatario.ItemIndex) of
    0 : vDestReme := EmptyStr;
    1 : vDestReme := 'C';
    2 : vDestReme := 'F';
  end;

  if (vDestReme = 'C') and (edtCodigoCliente.Text <> EmptyStr) then
    vCliente   := edtCodigoCliente.Text
  else
    vCliente := EmptyStr;

  if (vDestReme = 'F') and (edtCodigoFornecedor.Text <> EmptyStr) then
    vFornecedor   := edtCodigoFornecedor.Text
  else
    vFornecedor := EmptyStr;

  if (edtCodigoProduto.Text <> EmptyStr) then
    vProduto   := edtCodigoProduto.Text
  else
    vProduto := EmptyStr;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo   := edtCodigoGrupo.Text
  else
    vGrupo   := EmptyStr;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca   := edtCodigoMarca.Text
  else
    vMarca   := EmptyStr;

end;

procedure TFrmRelNotaFiscal.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

procedure TFrmRelNotaFiscal.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
//                                     RAZAO SOCIAL DA EMPRESA
// LISTAGEM DE NOTAS FISCAIS - EMITIDAS - ANALITICO
// PERIODO DE DD/MM/AAAA A DD/MM/AAAA                         EMISSAO: 01/01/9999         PAG: 999
//-------------------------------------  SAÍDAS  -------------------------------------------------
//------------------------------------------------------------------------------------------------
//STATUS CODIGO  DT EMISSÃO NUMERO   DESTINATARIO                                     VALOR TOTAL
//------------------------------------------------------------------------------------------------
//CANC.  0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//GERADA 0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//EMAIL  0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//PEND.  0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//TRANS. 0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00

//-------------------------------------  ENTRADAS  -----------------------------------------------
//------------------------------------------------------------------------------------------------
//STATUS CODIGO  DT ENTRADA NUMERO   REMETENTE                                        VALOR TOTAL
//------------------------------------------------------------------------------------------------
//CANC.  0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//GERADA 0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//EMAIL  0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//PEND.  0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//TRANS. 0000002 DD/MM/AAAA 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                  1.000.000.00
//TOTAL GERAL - >     QTDE NOTAS        TOTAL ENTRADA       TOTAL CANCELADAS         TOTAL SAIDA
//                       100.000        1.000.000,00           1.000.000,00          1.000.000,00
//------------------------------------------------------------------------------------------------
//STATUS  CODIGO  NUMERO   DESTINATARIO  / REMETENTE                                  VALOR TOTAL
//------------------------------------------------------------------------------------------------
//CANC.   0000002 9999999  CLI: 1 - DIEGO DAVI DE OLIVEIRA                            1.000.000.00
//   ------------------------------------------------------------------------------------------
//   SEQ PRODUTO  DESCRIÇÃO ITEM                       CFOP CST QUANT.    VLR UNIT. VALOR TOTAL
//   ------------------------------------------------------------------------------------------
//   001 00000001 DESCRICAO DO PRODUTO                 5101 260 00.000,00 0.000,00 0.000.000,00
//   002 00000001 DESCRICAO DO PRODUTO                 5101 260 00.000,00 0.000,00 0.000.000,00
//   003 00000001 DESCRICAO DO PRODUTO                 5101 260 00.000,00 0.000,00 0.000.000,00
//   004 00000001 DESCRICAO DO PRODUTO                 5101 260 00.000,00 0.000,00 0.000.000,00
//
// TOTAL DA NOTA - >                 VALOR PRODUTOS    VALOR DESC.    VALOR ACRESC.  VALOR TOTAL
//                                    1.000.000,00     1.000.000,00   1.000.000,00   1.000.000,00
//-----------------------------------------------------------------------------------------------
  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
  RDprint.ImpF(03, 02, 'LISTAGEM DE NOTAS FISCAIS ' +TGlobal.GetInstance.iif(vTipoNota <> EmptyStr, TGlobal.GetInstance.iif(vTipoNota = 'E', 'EMITIDAS', 'RECEBIDAS'), '') + ' - ' + TGlobal.GetInstance.iif(cbbTipoRelatorio.ItemIndex = 0, 'SINTETICO', 'ANALITICO'), [negrito]);
  RDprint.ImpF(04, 02, 'PERIODO DE ' + FormatDateTime('dd/mm/yyyy', edtEmissaoInicial.Date) + ' A ' + FormatDateTime('dd/mm/yyyy', edtEmissaoFinal.Date), []);

  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
  RDprint.LinhaH(05, 01, 96, 0, false);
  vLinha := 06;
end;

function TFrmRelNotaFiscal.RetornarStatus(pStatus: string): string;
begin
  case AnsiIndexStr(UpperCase(pStatus), ['D', 'G','A', 'V', 'P', 'T', 'E', 'C']) of
    0: Result := 'DIGIT.';
    1: Result := 'GERADA';
    2: Result := 'PEND.';
    3: Result := 'PEND.';
    4: Result := 'PEND.';
    5: Result := 'TRANS.';
    6: Result := 'EMAIL';
    7: Result := 'CANC.';
  end;
end;

function TFrmRelNotaFiscal.VerificaSeExisteCFOP(pCFOP: string): Boolean;
begin
  Result := False;

  If fdmSelecao.Locate('SEL_CODIGO', pCFOP, []) then
  begin
    Result := True;
  end;
end;

end.
