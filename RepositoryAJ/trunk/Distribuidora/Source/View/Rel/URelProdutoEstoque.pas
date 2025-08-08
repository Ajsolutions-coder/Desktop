unit URelProdutoEstoque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TfrmRelProdutoEstoque = class(TFrmRelPadrao)
    Label8: TLabel;
    edtDataEstoque: TJvDateEdit;
    lbl1: TLabel;
    cbbTipoEstoque: TJvComboBox;
    Label2: TLabel;
    cbbStatus: TJvComboBox;
    Label7: TLabel;
    cbbMarca: TcxLookupComboBox;
    btnPesquisarMarca: TSpeedButton;
    Label4: TLabel;
    cbbTipoProduto: TJvComboBox;
    Label5: TLabel;
    cbbGrupo: TcxLookupComboBox;
    btnPesquisarGrupo: TSpeedButton;
    Label3: TLabel;
    cbbSubGrupo: TcxLookupComboBox;
    btnPesquisarSubGrupo: TSpeedButton;
    cbbExibeEstoque: TJvComboBox;
    Label1: TLabel;
    tsTipoProduto: TTabSheet;
    grpSelecao: TGroupBox;
    lbl2: TLabel;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    btnLimpar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1ItensDBTableViewCadastroDBTableView1SEL_NOME: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    cbbEscolhaTipoProduto: TJvComboBox;
    fdmSelecao: TFDMemTable;
    fdqrySelecaoSEL_CODIGO: TIntegerField;
    fdqrySelecaoSEL_NOME: TStringField;
    fdqrySelecaoSEL_CONTATO: TStringField;
    dsSelecao: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnPesquisarMarcaClick(Sender: TObject);
    procedure btnPesquisarGrupoClick(Sender: TObject);
    procedure btnPesquisarSubGrupoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
  private
    { Private declarations }
    linha : Integer;
//    procedure ImprimirRelatorio;
    procedure PreencherFiltros;

    procedure PreparaTabelaSelecao();
    procedure InserirTabelaSelecao(pDescricao: string);
    procedure FecharTabelaSelecao();
    function MontaSqlSelecao(): string;
    function VerificaSeExisteProduto(pDescricao: string): Boolean;

  public
    { Public declarations }
  end;

var
  frmRelProdutoEstoque: TfrmRelProdutoEstoque;
  vStatus, vGrupo, vSubGrupo, vMarca, vEstoque, vTipoProduto, vTipoEstoque, vExibeEstoque: string;
  vDataEstoque: TDate;

implementation

{$R *.dfm}

uses UClassProduto, UClassGlobal, UntPesquisar, UDMProdGrupo, UDMProdMarca,
  UDMProdSubGrupo, UClassProdGrupo, UClassProdSubGrupo, UClassProdMarca,
  UDMProduto;

procedure TfrmRelProdutoEstoque.btnConfirmarClick(Sender: TObject);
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
      UClassProduto.AbrirQueryRelProdEstoque(vStatus,
                                             vGrupo,
                                             vSubGrupo,
                                             vMarca,
                                             vTipoProduto,
                                             vEstoque,
                                             vTipoEstoque,
                                             vDataEstoque);
      //ImprimirRelatorio;
    finally
      UClassProduto.FecharQueryRelProdEstoque;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelProdutoEstoque.btnExcluirRegistroClick(Sender: TObject);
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

procedure TfrmRelProdutoEstoque.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not VerificaSeExisteProduto(cbbEscolhaTipoProduto.Text) then
  begin
    InserirTabelaSelecao(Trim(cbbEscolhaTipoProduto.Text));
    cbbEscolhaTipoProduto.ItemIndex := -1;
  end;
  cbbEscolhaTipoProduto.SetFocus;
end;

procedure TfrmRelProdutoEstoque.btnLimparClick(Sender: TObject);
begin
  inherited;
  PreparaTabelaSelecao;
  fdmSelecao.Refresh;
  cbbEscolhaTipoProduto.SetFocus;
end;

procedure TfrmRelProdutoEstoque.btnPesquisarGrupoClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      cbbGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_DESCRICAO.AsString;
      cbbGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelProdutoEstoque.btnPesquisarMarcaClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdMarca.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      cbbMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_DESCRICAO.AsString;
      cbbMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelProdutoEstoque.btnPesquisarSubGrupoClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdSubGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      cbbSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_DESCRICAO.AsString;
      cbbSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelProdutoEstoque.FecharTabelaSelecao;
begin

end;

procedure TfrmRelProdutoEstoque.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdSubGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TfrmRelProdutoEstoque.FormShow(Sender: TObject);
begin
  inherited;
  vStatus          := EmptyStr;
  vGrupo           := EmptyStr;
  vSubGrupo        := EmptyStr;
  vMarca           := EmptyStr;
  vTipoProduto     := EmptyStr;
  vExibeEstoque    := Emptystr;
  edtDataEstoque.Date := getDate;

  edtdataestoque.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  //Prepara selecao
  PreparaTabelaSelecao;
end;

//procedure TfrmRelProdutoEstoque.ImprimirRelatorio;
//var
//  vEstoqueLoja, vEstoqueDeposito : Currency;
//  procedure IncrementaLinha();
//  begin
//    if (Linha = 65) then
//      RDprint.Novapagina
//    else
//      Linha := Linha + 1;
//  end;
//begin
//  //Inicializo Variaveis
//  vEstoqueLoja := 0;
//  vEstoqueDeposito := 0;
//
//  RDprint.Abrir;
//  DMProduto.fdqryRel_Prod_Estoque.First;
//  while not(DMProduto.fdqryRel_Prod_Estoque.Eof) do
//  begin
//    // imprime Cabeçalho das colunas se for o primeiro produto a ser impresso
//    if (DMProduto.fdqryRel_Prod_Estoque.Bof) then
//    begin
//      if (vExibeEstoque = 'A') then
//      begin
//        RDprint.ImpF(linha, 01, 'CODIGO    DESCRICAO DO PRODUTO                        UNID.  ESTOQUE LOJA      ESTOQUE DEPOSITO ', [negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(linha, 01, 96, 0, false);
//        IncrementaLinha;
//      end
//      else
//      if (vExibeEstoque = 'L') then
//      begin
//        RDprint.ImpF(linha, 01, 'CODIGO    DESCRICAO DO PRODUTO                               ESTOQUE LOJA                       ', [negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(linha, 01, 96, 0, false);
//        IncrementaLinha;
//      end
//      else
//      if (vExibeEstoque = 'D') then
//      begin
//        RDprint.ImpF(linha, 01, 'CODIGO    DESCRICAO DO PRODUTO                               ESTOQUE DEPOSITO                   ', [negrito]);
//        IncrementaLinha;
//        RDprint.LinhaH(linha, 01, 96, 0, false);
//        IncrementaLinha;
//      end;
//    end;
//
//    // Imprime Codigo produto
//    RDprint.ImpVal(linha, 01, '00000000',  DMProduto.fdqryRel_Prod_EstoquePRD_ID.AsInteger, []);
//    // Imprime Descrição produto
//    RDprint.ImpF(linha, 11, Copy(DMProduto.fdqryRel_Prod_EstoquePRD_DESCRICAO.AsString, 01, 44), []);
//
//    // Imprime Unidade
//    RDprint.ImpF(linha, 57, Copy(DMProduto.fdqryRel_Prod_EstoquePRD_UN_VENDA.AsString, 01, 02), []);
//
//
//    if (vExibeEstoque = 'A') then
//    begin
//      // Imprime Estoque LOJA
//      RDprint.ImpVal(linha, 61, '##,##0.00', DMProduto.fdqryRel_Prod_EstoqueESTOQUE_PRODUTO_NF.AsCurrency, []);
//      // Imprime Estoque DEPÓSITO
//      RDprint.ImpVal(linha, 81, '###,##0.00', DMProduto.fdqryRel_Prod_EstoqueESTOQUE_PRODUTO.AsCurrency, []);
//      IncrementaLinha;
//    end
//    else
//    if (vExibeEstoque = 'L') then
//    begin
//      // Imprime Estoque LOJA
//      RDprint.ImpVal(linha, 61, '##,##0.00', DMProduto.fdqryRel_Prod_EstoqueESTOQUE_PRODUTO_NF.AsCurrency, []);
//      RDprint.Imp(linha, 82, '__________');
//      IncrementaLinha;
//    end
//    else
//    if (vExibeEstoque = 'D') then
//    begin
//      // Imprime Estoque DEPÓSITO
//      RDprint.ImpVal(linha, 64, '###,##0.00', DMProduto.fdqryRel_Prod_EstoqueESTOQUE_PRODUTO.AsCurrency, []);
//      RDprint.Imp(linha, 83, '__________');
//      IncrementaLinha;
//    end;
//
//    vEstoqueLoja := vEstoqueLoja + DMProduto.fdqryRel_Prod_EstoqueESTOQUE_PRODUTO_NF.AsCurrency;
//    vEstoqueDeposito := vEstoqueDeposito + DMProduto.fdqryRel_Prod_EstoqueESTOQUE_PRODUTO.AsCurrency;
//    DMProduto.fdqryRel_Prod_Estoque.Next;
//  end;
//  RDprint.LinhaH(linha, 01, 96, 0, false);
//  IncrementaLinha;
//
//  if (vExibeEstoque = 'A') then
//  begin
//    RDprint.ImpF(linha, 04, 'TOTALI GERAL ->  QTDE:            ESTOQUE LOJA:               ESTOQUE DEPOSITO:             ', [negrito]);
//    RDprint.ImpVal(linha, 24, '#,###,##0', DMProduto.fdqryRel_Prod_Estoque.RecordCount, []);
//    RDprint.ImpVal(linha, 49, '#,###,##0.00', vEstoqueLoja, []);
//    RDprint.ImpVal(linha, 81, '#,###,##0.00', vEstoqueDeposito, []);
//    IncrementaLinha;
//    RDprint.LinhaH(linha, 01, 96, 0, false);
//  end
//  else
//  if (vExibeEstoque = 'L') then
//  begin
//    RDprint.ImpF(linha, 04, 'TOTALI GERAL ->          QTDE:                        ESTOQUE LOJA:                      ', [negrito]);
//    RDprint.ImpVal(linha, 32, '#,###,##0', DMProduto.fdqryRel_Prod_Estoque.RecordCount, []);
//    RDprint.ImpVal(linha, 69, '#,###,##0.00', vEstoqueLoja, []);
//    IncrementaLinha;
//    RDprint.LinhaH(linha, 01, 96, 0, false);
//  end
//  else
//  if (vExibeEstoque = 'D') then
//  begin
//    RDprint.ImpF(linha, 04, 'TOTALI GERAL ->          QTDE:                        ESTOQUE DEPOSITO:                   ', [negrito]);
//    RDprint.ImpVal(linha, 32, '#,###,##0', DMProduto.fdqryRel_Prod_Estoque.RecordCount, []);
//    RDprint.ImpVal(linha, 73, '#,###,##0.00', vEstoqueDeposito, []);
//    IncrementaLinha;
//    RDprint.LinhaH(linha, 01, 96, 0, false);
//  end;
//
//  RDprint.Fechar;
//
//  vEstoqueLoja := 0;
//  vEstoqueDeposito := 0;
//end;


procedure TfrmRelProdutoEstoque.InserirTabelaSelecao(pDescricao: string);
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

function TfrmRelProdutoEstoque.MontaSqlSelecao: string;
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

procedure TfrmRelProdutoEstoque.PreencherFiltros;
var
  vPreparaTipo: string;
begin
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
    0 : vEstoque := 'A';
    1 : vEstoque := 'L';
    2 : vEstoque := 'D';
  end;

  vDataEstoque := edtDataEstoque.Date;

  if (cbbGrupo.Text <> EmptyStr) then
    vGrupo   := cbbGrupo.Properties.ListSource.DataSet.FieldByName('pgru_id').AsString
  else
    vGrupo := EmptyStr;

  if (cbbSubGrupo.Text <> EmptyStr) then
    vSubGrupo   := cbbSubGrupo.Properties.ListSource.DataSet.FieldByName('psgr_id').AsString
  else
    cbbSubGrupo.Text := EmptyStr;

  if (cbbMarca.Text <> EmptyStr) then
    vMarca   := cbbMarca.Properties.ListSource.DataSet.FieldByName('pmar_id').AsString
  else
    cbbMarca.Text := EmptyStr;

  if not(fdmSelecao.RecordCount > 0) then
  begin
    case cbbTipoProduto.ItemIndex of
      0 : vTipoProduto := EmptyStr;
      1 : vTipoProduto := 'N';
      2 : vTipoProduto := 'B';
      3 : vTipoProduto := 'G';
      4 : vTipoProduto := 'V';
      5 : vTipoProduto := 'S';
      6 : vTipoProduto := 'M';
      7 : vTipoProduto := 'U';
      8 : vTipoProduto := 'P';
    end;

    if (vTipoProduto <> EmptyStr) then
      vTipoProduto := ' and (tb_produto.prd_tipo_produto = ' + QuotedStr(vTipoProduto) + ')';

    PreparaTabelaSelecao;
  end
  else
    vTipoProduto := MontaSqlSelecao;

  case cbbExibeEstoque.ItemIndex of
    0 : vExibeEstoque := 'A';
    1 : vExibeEstoque := 'L';
    2 : vExibeEstoque := 'D';
  end;
end;

procedure TfrmRelProdutoEstoque.PreparaTabelaSelecao;
begin
  fdmSelecao.Close;
  fdmSelecao.Open;
  fdmSelecao.EmptyDataSet;
end;

procedure TfrmRelProdutoEstoque.RDprintNewPage(Sender: TObject;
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
//CODIGO         DESCRICAO DO PRODUTO                           ESTOQUE LOJA      ESTOQUE DEPOSITO
//------------------------------------------------------------------------------------------------
//12345678901234 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   000.000,00          000.000,00
//
//
//		                   TOTAL:     ESTOQUE LOJA: 0.000.000,00  ESTOQUE DEPOSITO: 0.000.000,00
//-------------------------------------------------------------------------------------------------
//TOTALI GERAL ->  QTDE: 0.000.000  ESTOQUE LOJA: 0.000.000,00  ESTOQUE DEPOSITO: 0.000.000,00
//-------------------------------------------------------------------------------------------------

  vTitulo := ('LISTAGEM DE ESTOQUE DE PRODUTOS - ESTOQUE');
  {Verifica qual coluna será exibido}
  if (vExibeEstoque = 'A') then
    vTitulo := vTitulo + 'S LOJA E DEPOSITO'
  else
  if (vExibeEstoque = 'L') then
    vTitulo := vTitulo + ' LOJA'
  else
  if (vExibeEstoque = 'D') then
    vTitulo := vTitulo + ' DEPOSITO';
  {Verifica qual o tipo do estoque}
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
//  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  linha := 6;
end;

function TfrmRelProdutoEstoque.VerificaSeExisteProduto(
  pDescricao: string): Boolean;
begin
  Result := False;

  If fdmSelecao.Locate('SEL_NOME', pDescricao, []) then
  begin
    Result := True;
  end;
end;

end.
