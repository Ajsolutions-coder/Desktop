unit URelProdutoEstoqueValor;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,
  Vcl.StdCtrls,
  Vcl.Buttons, JvCombobox,


  Data.DB, FireDAC.Comp.DataSet,
  cxContainer,
  cxDBLookupComboBox,
  JvToolEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, Vcl.Mask, JvExMask, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmRelProdutoEstoqueValor = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpValor: TGroupBox;
    cbbTipoValor: TJvComboBox;
    grpEstoque: TGroupBox;
    cbbExibeEstoque: TJvComboBox;
    grpDataEstoque: TGroupBox;
    edtDataEstoque: TJvDateEdit;
    grpTipoEstoque: TGroupBox;
    cbbTipoEstoque: TJvComboBox;
    pnl3: TPanel;
    grpValorPosicao: TGroupBox;
    cbbPosicaoValor: TJvComboBox;
    pnl2: TPanel;
    grpCST: TGroupBox;
    cbbCST: TJvComboBox;
    grpNCM: TGroupBox;
    grpSubGrupo: TGroupBox;
    edtCodigoSubGrupo: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    edtNCM: TJvComboEdit;
    grpTribECF: TGroupBox;
    cbbTribECF: TJvComboBox;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpTipoProduto: TGroupBox;
    cbbTipoProduto: TJvComboBox;
    tsTipoProduto: TTabSheet;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    Panel1: TPanel;
    grpSelecao: TGroupBox;
    lbl2: TLabel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    gridItensDBTableViewCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    cbbEscolhaTipoProduto: TJvComboBox;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoSubGrupoButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoSubGrupoExit(Sender: TObject);
    procedure edtNCMExit(Sender: TObject);
    procedure edtNCMButtonClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
  private
    { Private declarations }
    linha : Integer;
    procedure ImprimirRelatorio;
    procedure PreencherFiltros;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosNCM;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteProduto(pDescricao: string): Boolean;

  public
    { Public declarations }

  end;

var
  FrmRelProdutoEstoqueValor: TFrmRelProdutoEstoqueValor;
  vTipoValor, vStatus, vGrupo, vSubGrupo, vMarca, vTipoProduto, vTipoEstoque, vExibeEstoque, vPosicaoValor, vNCM, vCST, vTribECF: string;
  vDataEstoque: TDate;


implementation

{$R *.dfm}

uses UClassGlobal, UClassProduto, UDMProduto, UDMProdGrupo,
  UDMProdMarca, UDMProdSubGrupo, UClassProdGrupo, UClassProdMarca,
  UClassProdSubGrupo, UntPesquisar, UClassNCM;

procedure TFrmRelProdutoEstoqueValor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (edtDataEstoque.Date = 0) then
      begin
        edtDataEstoque.SetFocus;
        raise Exception.Create('Data Estoque não informada');
      end;
      UClassProduto.AbrirQueryRelProdEstoqueValor(vTipoValor,
                                                  vStatus,
                                                  vGrupo,
                                                  vSubGrupo,
                                                  vMarca,
                                                  vTipoProduto,
                                                  vTipoEstoque,
                                                  vExibeEstoque,
                                                  vNCM,
                                                  vCST,
                                                  vTribECF,
                                                  MontaSqlSelecao,
                                                  vDataEstoque);
      ImprimirRelatorio;
    finally
      UClassProduto.FecharQueryRelProdEstoqueValor;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.btnExcluirRegistroClick(Sender: TObject);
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

procedure TFrmRelProdutoEstoqueValor.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteProduto(cbbEscolhaTipoProduto.Text) then
  begin
    InserirTabelaSelecao(Trim(cbbEscolhaTipoProduto.Text));
    cbbEscolhaTipoProduto.ItemIndex := -1;
  end;
  cbbEscolhaTipoProduto.SetFocus;
end;

procedure TFrmRelProdutoEstoqueValor.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  cbbEscolhaTipoProduto.SetFocus;
end;

procedure TFrmRelProdutoEstoqueValor.CarregarDadosGrupo;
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

procedure TFrmRelProdutoEstoqueValor.CarregarDadosMarca;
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
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TFrmRelProdutoEstoqueValor.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (edtNCM.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(edtNCM.Text);
  try
    if (vNCM.NcmCodigo = EmptyStr) then
    begin
      edtNCM.Clear;
      edtNCM.SetFocus;
      raise Exception.Create('NCM informado não Existe');
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmRelProdutoEstoqueValor.CarregarDadosSubGrupo;
var
  vProdSubGrupo: TProdSubGrupo;
begin
  if (edtCodigoSubGrupo.Text = EmptyStr) then
  begin
    edtDescricaoSubGrupo.Clear;
    Exit;
  end;
  vProdSubGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToInt(edtCodigoSubGrupo.Text));
  try
    if (vProdSubGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoSubGrupo.Clear;
      edtCodigoSubGrupo.Clear;
      edtCodigoSubGrupo.SetFocus;
      raise Exception.Create('Sub Grupo informado não existe.');
    end;
    edtDescricaoSubGrupo.Text := vProdSubGrupo.PSubGrupoNome;
  finally
    FreeAndNil(vProdSubGrupo);
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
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

procedure TFrmRelProdutoEstoqueValor.edtCodigoGrupoExit(Sender: TObject);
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

procedure TFrmRelProdutoEstoqueValor.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 600, 400);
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

procedure TFrmRelProdutoEstoqueValor.edtCodigoMarcaExit(Sender: TObject);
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

procedure TFrmRelProdutoEstoqueValor.edtCodigoSubGrupoButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString;
      CarregarDadosSubGrupo;
      edtCodigoSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtCodigoSubGrupoExit(Sender: TObject);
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

procedure TFrmRelProdutoEstoqueValor.edtNCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNCM.Text := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.edtNCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelProdutoEstoqueValor.FecharTabelaSelecao;
begin

end;

procedure TFrmRelProdutoEstoqueValor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdSubGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TFrmRelProdutoEstoqueValor.FormShow(Sender: TObject);
begin
  inherited;
  vStatus          := EmptyStr;
  vGrupo           := EmptyStr;
  vSubGrupo        := EmptyStr;
  vMarca           := EmptyStr;
  vTipoProduto     := EmptyStr;
  vNCM             := EmptyStr;
  vTribECF         := EmptyStr;
  vCST             := EmptyStr;

  edtDataEstoque.Date := getDate;
  cbbStatus.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  //Prepara selecao
  PreparaTabelaSelecao;
end;

procedure TFrmRelProdutoEstoqueValor.ImprimirRelatorio;
//var
//  vValorEstoque, vEstoqueTotal, vValorTotal, vEstoqueTotalGrupo, vValorTotalGrupo, vEstReservado, vEstReservadoGrupo : Currency;
//  vQuebra: string;
//procedure IncrementaLinha();
//begin
//  if (Linha = 65) then
//    RDprint.Novapagina
//  else
//    Linha := Linha + 1;
//end;
begin
//  vEstoqueTotal := 0;
//  vValorTotal := 0;
//  vEstoqueTotalGrupo := 0;
//  vValorTotalGrupo := 0;
//  vEstReservadoGrupo := 0;
//  vEstReservado := 0;
//  RDprint.Abrir;
//  DMProduto.fdqryRel_Prod_Estoque_Valor.First;
//  while not(DMProduto.fdqryRel_Prod_Estoque_Valor.Eof) do
//  begin
//    vValorEstoque := 0;
//    // Calcula o valor em estoque do produto
//
//    if (vPosicaoValor = 'A') then
//    begin
//      if vTipoValor = 'C' then
//        vValorEstoque :=  TGlobal.FInstance.Arredondar(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO.AsCurrency * DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, 2)
//      else
//        vValorEstoque :=  TGlobal.FInstance.Arredondar(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency * DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, 2);
//    end
//    else
//    begin
//      if vTipoValor = 'C' then
//        vValorEstoque :=  TGlobal.FInstance.Arredondar(DMProduto.fdqryRel_Prod_Estoque_ValorCUSTO_MEDIO.AsCurrency * DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, 2)
//      else
//        vValorEstoque :=  TGlobal.FInstance.Arredondar(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_VALOR_VENDA.AsCurrency * DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, 2);
//    end;
//
//    vEstoqueTotalGrupo := vEstoqueTotalGrupo + DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency;
//    vEstReservadoGrupo := vEstReservadoGrupo + DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_RESERVADO.AsCurrency;
//    vValorTotalGrupo   := vValorTotalGrupo + vValorEstoque;
//
//    if (vQuebra <> DMProduto.fdqryRel_Prod_Estoque_ValorPGRU_DESCRICAO.AsString) then
//    begin
//      //Atualizo a variavel
//      vQuebra := DMProduto.fdqryRel_Prod_Estoque_ValorPGRU_DESCRICAO.AsString;
//
//      RDprint.ImpF(linha, 02, 'GRUPO...: ', [comp12, negrito]);
//      RDprint.ImpVal(Linha, 12, '0000', DMProduto.fdqryRel_Prod_Estoque_ValorPRD_GRUPO.AsInteger, [comp12, negrito]);
//      RDprint.ImpF(Linha, 17, ' - ' + DMProduto.fdqryRel_Prod_Estoque_ValorPGRU_DESCRICAO.AsString, [comp12, negrito]);
//      IncrementaLinha;
//
//      RDprint.LinhaH(linha, 01, 96, 0, false);
//      IncrementaLinha;
//    end;
//
//    // Imprime Codigo produto
//    try
//      RDprint.ImpVal(linha, 01, '000000',  DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CODIGO.AsInteger, [comp20]);
//    except
//      RDprint.Impf(linha, 01, DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CODIGO.AsString, [comp20]);
//    end;
//
//    // Imprime Descrição produto
//    RDprint.ImpF(linha, 6, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_DESCRICAO.AsString, 01, 69), [comp20]);
//
//    // UNIDADE
//    RDprint.ImpF(linha, 48, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_UN_VENDA.AsString, 01, 02), [comp20]);
//
//    // CST
//    if (TGlobal.GetInstance.EmpCrt = 1) then
//      RDprint.ImpF(linha, 50, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRDT_ICMS_CSOSN.AsString, 01, 04), [comp20])
//    else
//      RDprint.ImpF(linha, 50, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRDT_ICMS_CST.AsString, 01, 04), [comp20]);
//
//    // NCM
//    RDprint.ImpF(linha, 53, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_NCM.AsString, 01, 08), [comp20]);
//
//    // Imprime Estoque
//    RDprint.ImpVal(linha, 56, '##,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_RESERVADO.AsCurrency, []);
//
//    RDprint.ImpVal(linha, 66, '##,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, []);
//
//    // Imprime Valor de venda ou valor de custo de acordo com o selecionado pelo usuário
//    if (vPosicaoValor = 'A') then
//    begin
//      if vTipoValor = 'C' then
//        RDprint.ImpVal(linha, 76, '##,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_CUSTO.AsCurrency, [])
//      else
//        RDprint.ImpVal(linha, 76, '##,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorPRD_PRECO_VENDA.AsCurrency, []);
//    end
//    else
//    begin
//      if vTipoValor = 'C' then
//        RDprint.ImpVal(linha, 76, '##,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorCUSTO_MEDIO.AsCurrency, [])
//      else
//        RDprint.ImpVal(linha, 76, '##,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorPRD_VALOR_VENDA.AsCurrency, []);
//    end;
//
//    // Imprime valor do estoque
//    RDprint.ImpVal(linha, 87, '###,##0.00', vValorEstoque, []);
//    IncrementaLinha;
//
//    vEstoqueTotal := vEstoqueTotal + DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency;
//    vEstReservado := vEstReservado + DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_RESERVADO.AsCurrency;
//    vValorTotal   := vValorTotal + vValorEstoque;
//    DMProduto.fdqryRel_Prod_Estoque_Valor.Next;
//
//    if ((vQuebra <> DMProduto.fdqryRel_Prod_Estoque_ValorPGRU_DESCRICAO.AsString) or (DMProduto.fdqryRel_Prod_Estoque_Valor.Eof)) then
//    begin
//      RDprint.LinhaH(Linha, 01, 96, 0, false);
//      IncrementaLinha;
//
//      RDprint.ImpF(linha, 02, 'TOTAL GRUPO ->', [negrito]);
//      RDprint.ImpVal(linha, 53, '#,###,##0.00', vEstReservadoGrupo, []);
//      RDprint.ImpVal(linha, 63, '#,###,##0.00', vEstoqueTotalGrupo, []);
//      RDprint.ImpVal(linha, 85, '#,###,##0.00', vValorTotalGrupo, []);
//
//      IncrementaLinha;
//
//      RDprint.LinhaH(Linha, 01, 96, 0, false);
//      IncrementaLinha;
//
//      vEstoqueTotalGrupo := 0;
//      vEstReservadoGrupo := 0;
//      vValorTotalGrupo   := 0;
//    end;
//  end;
//
//  // Imprimir Total Geral
//  RDprint.LinhaH(linha, 01, 96, 0, false);
//  IncrementaLinha;
//
//  //RDprint.ImpF(linha, 02, 'TOTAL GERAL ->                             ESTOQUE:               VALOR ESTOQUE:             ', [negrito]);
//  RDprint.ImpF(linha, 02, 'TOTAL GERAL ->', [negrito]);
//  RDprint.ImpVal(linha, 53, '#,###,##0.00', vEstReservado, []);
//  RDprint.ImpVal(linha, 63, '#,###,##0.00', vEstoqueTotal, []);
//  RDprint.ImpVal(linha, 85, '#,###,##0.00', vValorTotal, []);
//  IncrementaLinha;
//  RDprint.LinhaH(linha, 01, 96, 0, false);
//
//  RDprint.Fechar;
end;

procedure TFrmRelProdutoEstoqueValor.InserirTabelaSelecao(pDescricao: string);
var
  vPegaTipo: string;
begin

  case (cbbEscolhaTipoProduto.ItemIndex) of
    0 : vPegaTipo := 'N';
    1 : vPegaTipo := 'B';
    2 : vPegaTipo := 'G';
    3 : vPegaTipo := 'V';
    4 : vPegaTipo := 'S';
    5 : vPegaTipo := 'M';
    6 : vPegaTipo := 'U';
    7 : vPegaTipo := 'P';
  end;

  if cbbEscolhaTipoProduto.ItemIndex <> -1 then
  begin
    fdmSelecao.Insert;
      fdqrySelecaoSEL_CODIGO.AsInteger := 0;
      fdqrySelecaoSEL_NOME.AsString  := pDescricao;
      fdqrySelecaoSEL_CONTATO.AsString  := vPegaTipo;
    fdmSelecao.Post;
    fdmSelecao.Refresh;
    fdmSelecao.Last;
  end;
  cbbEscolhaTipoProduto.ItemIndex := -1;
end;

function TFrmRelProdutoEstoqueValor.MontaSqlSelecao: string;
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
      vSql := vSql + '(tb_produto.prd_tipo_produto = ' + QuotedStr(fdqrySelecaoSEL_CONTATO.AsString) + ')';
      fdmSelecao.Next;
      if not(fdmSelecao.Eof) then
        vSql := vSql + ' or ';
    end;
    vSql := vSql + ')';
  end;
  Result := vSql;
end;

procedure TFrmRelProdutoEstoqueValor.PreencherFiltros;
begin
  case cbbTipoValor.ItemIndex of
    0 : vTipoValor := 'V';
    1 : vTipoValor := 'C';
  end;

  case cbbPosicaoValor.ItemIndex of
    0 : vPosicaoValor := 'A';
    1 : vPosicaoValor := 'R';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbTipoEstoque.ItemIndex of
    0 : vTipoEstoque := EmptyStr;
    1 : vTipoEstoque := 'P';
    2 : vTipoEstoque := 'Z';
    3 : vTipoEstoque := 'N';
    4 : vTipoEstoque := 'M';
  end;

  case cbbExibeEstoque.ItemIndex of
    0 : vExibeEstoque := 'L';
    1 : vExibeEstoque := 'D';
  end;

  case cbbCST.ItemIndex of
    0 : vCST := EmptyStr;
  else
    vCST := cbbCST.Text;
  end;

  case cbbTribECF.ItemIndex of
    0 : vTribECF := EmptyStr;
    1 : vTribECF := 'T';
    2 : vTribECF := 'F';
    3 : vTribECF := 'I';
    4 : vTribECF := 'N';
    5 : vTribECF := 'S';
  end;

  case cbbTipoProduto.ItemIndex of
    0 : vTipoProduto := EmptyStr;
    1 : vTipoProduto := '00';
    2 : vTipoProduto := '01';
    3 : vTipoProduto := '02';
    4 : vTipoProduto := '03';
    5 : vTipoProduto := '04';
    6 : vTipoProduto := '05';
    7 : vTipoProduto := '06';
    8 : vTipoProduto := '07';
    9 : vTipoProduto := '08';
    10 : vTipoProduto := '09';
    11 : vTipoProduto := '10';
    12 : vTipoProduto := '99';
  end;

  case cbbExibeEstoque.ItemIndex of
    0 : vExibeEstoque := 'L';
    1 : vExibeEstoque := 'D';
  end;

  vDataEstoque := edtDataEstoque.Date;

  if (edtNCM.Text <> EmptyStr) then
    vNCM   := edtNCM.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo   := edtCodigoGrupo.Text;

  if (edtCodigoSubGrupo.Text <> EmptyStr) then
    vSubGrupo   := edtCodigoSubGrupo.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca   := edtCodigoMarca.Text;
end;

procedure TFrmRelProdutoEstoqueValor.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

procedure TFrmRelProdutoEstoqueValor.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
var
  vTitulo: string;
begin
  inherited;
//         10        20        30        40        50        60        70        80        90    96
//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
//                               RAZAO SOCIAL DA EMPRESA
// LISTAGEM PRODUTOS EM ESTOQUE - ANALITICO
// ESTOQUE NO DIA 01/01/9999                                  EMISSAO: 01/01/9999         PAG: 999
//------------------------------------------------------------------------------------------------
//CODIGO DESCRICAO DO PRODUTO               CST  NCM     RESERVADO   ESTOQUE PRC VENDA VLR ESTOQUE
//------------------------------------------------------------------------------------------------
//000000 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 060 12345678 00.000,00 00.000,00 00.000,00  000.000,00
//-------------------------------------------------------------------------------------------------
//	 TOTAL GERAL ->                             ESTOQUE: 0.000.000,00  VALOR ESTOQUE: 0.000.000,00
//-------------------------------------------------------------------------------------------------

  vTitulo := 'LISTAGEM DE ESTOQUE DE PRODUTOS';
  if (vTipoEstoque = 'P') then
    vTitulo := vTitulo + ' - COM ESTOQUE'
  else
  if (vTipoEstoque = 'Z') then
    vTitulo := vTitulo + ' - SEM ESTOQUE'
  else
  if (vTipoEstoque = 'N') then
    vTitulo := vTitulo + ' - ESTOQUE NEGATIVO';

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [negrito]);
//  RDprint.ImpF(04, 02, 'ESTOQUE NO DIA: ' + FormatDateTime('dd/mm/yyyy', vDataEstoque), []);
//
//  RDprint.ImpF(04, 60, 'DATA EMISSÃO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  if (cbbPosicaoValor.ItemIndex = 1) and (cbbTipoValor.ItemIndex = 1) then
//    RDprint.ImpF(06, 01, 'COD DESCRICAO DO PRODUTO                      UN CST NCM RESERVADO ESTOQUE CUSTO MED VLR ESTOQUE', [negrito])
//  else
//    RDprint.ImpF(06, 01, 'COD DESCIRCAO DO PRODUTO                      UN CST NCM RESERVADO ESTOQUE ' + cbbTipoValor.Text + ' VLR ESTOQUE', [negrito]);
//
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  linha := 8;
end;

function TFrmRelProdutoEstoqueValor.VerificaSeExisteProduto(pDescricao: string): Boolean;
begin
  Result := False;

  If fdmSelecao.Locate('SEL_NOME', pDescricao, []) then
  begin
    Result := True;
  end;
end;

end.
