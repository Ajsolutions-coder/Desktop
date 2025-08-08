unit URelEstoqueVeiculo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, JvExStdCtrls, JvCombobox,
  Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TfrmRelEstoqueVeiculo = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpValor: TGroupBox;
    cbbTipoValor: TJvComboBox;
    grpTipoRelatorio: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    pnl3: TPanel;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    pnl2: TPanel;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpStatusChassi: TGroupBox;
    cbbStatusChassi: TJvComboBox;
    Panel1: TPanel;
    grpProduto: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    grpDataEstoque: TGroupBox;
    edtDataEstoque: TJvDateEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnPesquisarGrupoClick(Sender: TObject);
    procedure btnPesquisarMarcaClick(Sender: TObject);
    procedure btnPesquisarSubGrupoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure cbbTipoRelatorioChange(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
  private
    { Private declarations }
    linha : Integer;
    procedure ImprimirRelatorio;
    procedure PreencherFiltros;
    procedure HabilitaStatusChassi;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosProduto();

  public
    { Public declarations }
  end;

var
  frmRelEstoqueVeiculo: TfrmRelEstoqueVeiculo;
  vTipoValor, vStatus, vGrupo, vProduto, vMarca, vStatusChassi, vTipoEstoque: string;
  vDataEstoque: TDate;


implementation

{$R *.dfm}

uses UClassGlobal, UClassProduto, UDMProduto, UDMProdGrupo,
  UDMProdMarca, UDMProdSubGrupo, UClassProdGrupo, UClassProdMarca,
  UClassProdSubGrupo, UntPesquisar;

procedure TfrmRelEstoqueVeiculo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if not(vDataEstoque > 0) then
        raise Exception.Create('Informe a data do Estoque.');
      UClassProduto.AbrirQueryRelProdEstoqueVeiculo(vTipoValor, vStatus, vGrupo, vProduto, vMarca, vDataEstoque);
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

procedure TfrmRelEstoqueVeiculo.btnPesquisarGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
//      cbbGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_DESCRICAO.AsString;
//      cbbGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelEstoqueVeiculo.btnPesquisarMarcaClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
//      cbbMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_DESCRICAO.AsString;
//      cbbMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelEstoqueVeiculo.btnPesquisarSubGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
//      cbbSubGrupo.Text := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_DESCRICAO.AsString;
//      cbbSubGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelEstoqueVeiculo.CarregarDadosGrupo;
begin

end;

procedure TfrmRelEstoqueVeiculo.CarregarDadosMarca;
begin

end;

procedure TfrmRelEstoqueVeiculo.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (edtCodigoProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoProduto.Text));
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtDescricaoProduto.Clear;
      edtCodigoProduto.SetFocus;
      raise Exception.Create('Produto informado não cadastrado.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmRelEstoqueVeiculo.CarregarDadosSubGrupo;
begin

end;

procedure TfrmRelEstoqueVeiculo.cbbTipoRelatorioChange(Sender: TObject);
begin
  inherited;
  HabilitaStatusChassi;
end;

procedure TfrmRelEstoqueVeiculo.edtCodigoMarcaButtonClick(Sender: TObject);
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

procedure TfrmRelEstoqueVeiculo.edtCodigoProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 800, 600);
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

procedure TfrmRelEstoqueVeiculo.edtCodigoProdutoExit(Sender: TObject);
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

procedure TfrmRelEstoqueVeiculo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdSubGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TfrmRelEstoqueVeiculo.FormShow(Sender: TObject);
begin
  inherited;
  cbbTipoRelatorio.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista SubGrupo para Lookup
  UClassProdSubGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
  edtDataEstoque.Date := getDate;
  // Habilita e desabilita status chassi
  HabilitaStatusChassi;
end;

procedure TfrmRelEstoqueVeiculo.HabilitaStatusChassi;
begin
  if (cbbTipoRelatorio.ItemIndex = 0) then
  begin
    cbbStatusChassi.Enabled := False;
    edtDataEstoque.Enabled := True;
  end
  else
  begin
    cbbStatusChassi.Enabled := True;
    edtDataEstoque.Date := getDate;
    edtDataEstoque.Enabled := False;
  end;
end;

procedure TfrmRelEstoqueVeiculo.ImprimirRelatorio;
var
  vValorEstoque, vEstoqueTotal, vValorTotal: Currency;
  vQtdeChassiProd, vQtdeChassi: Integer;
  vDispProd, vDemonsProd, vVendProd: Integer;
  vDispGeral, vDemonsGeral, vVendGeral: Integer;
  vImprimiuChassi: Boolean;
//  procedure IncrementaLinha();
//  begin
//    if (Linha = 65) then
//      RDprint.Novapagina
//    else
//      Linha := Linha + 1;
//  end;
begin
//  vEstoqueTotal := 0;
//  vValorTotal := 0;
//  vQtdeChassi := 0;
//  vDispGeral := 0;
//  vDemonsGeral := 0;
//  vVendGeral := 0;
//
//  RDprint.Abrir;
//  DMProduto.fdqryRel_Prod_Estoque_Valor.First;
//  while not(DMProduto.fdqryRel_Prod_Estoque_Valor.Eof) do
//  begin
//    vQtdeChassiProd := 0;
//    vDispProd := 0;
//    vDemonsProd := 0;
//    vVendProd := 0;
//    vValorEstoque := 0;
//    // Calcula o valor em estoque do produto
//    if (vTipoValor = 'V') then
//      vValorEstoque :=  DMProduto.fdqryRel_Prod_Estoque_ValorPRD_VALOR_VENDA.AsCurrency * DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency
//    else
//      vValorEstoque :=  DMProduto.fdqryRel_Prod_Estoque_ValorPRD_VALOR_CUSTO.AsCurrency * DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency;
//    // Imprime Codigo produto
//    try
//      RDprint.ImpVal(linha, 01, '000000',  DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CODIGO.AsInteger, []);
//    except
//      RDprint.Impf(linha, 01, DMProduto.fdqryRel_Prod_Estoque_ValorPRD_CODIGO.AsString, []);
//    end;
//
//    // Imprime Descrição produto
//    RDprint.ImpF(linha, 8, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_DESCRICAO.AsString, 01, 45), []);
//    // NCM
////    RDprint.ImpF(linha, 55, Copy(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_NCM.AsString, 01, 08), []);
//    // Imprime Estoque
//    RDprint.ImpVal(linha, 64, '###,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency, []);
//    // Imprime Valor de venda ou valor de custo de acordo com o selecionado pelo usuário
//    if (vTipoValor = 'V') then
//      RDprint.ImpVal(linha, 75, '###,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorPRD_VALOR_VENDA.AsCurrency, [])
//    else
//      RDprint.ImpVal(linha, 75, '###,##0.00', DMProduto.fdqryRel_Prod_Estoque_ValorPRD_VALOR_CUSTO.AsCurrency, []);
//    // Imprime valor do estoque
//    RDprint.ImpVal(linha, 87, '###,##0.00', vValorEstoque, []);
//    IncrementaLinha;
//
//    // Imprimir Estoque por cor se Tipo do Relatorio for Analitico ou detalhado
//    if (cbbTipoRelatorio.ItemIndex = 1) then
//    begin
//      // Abrir query de cores de produto
//      UClassProduto.AbrirQueryRelProdCorEstoque(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_ID.AsInteger, getDate);
//      DMProduto.fdqryRel_Prod_Cores_Estoque.First;
//      while not(DMProduto.fdqryRel_Prod_Cores_Estoque.Eof) do
//      begin
//        // Abrir Query Chassis dessa Cor
//        UClassProduto.AbrirQueryRelProdChassi(DMProduto.fdqryRel_Prod_Estoque_ValorPRD_ID.AsString, DMProduto.fdqryRel_Prod_Cores_EstoquePRDC_PROD_COR.AsString, vStatusChassi);
//        // Se cor não possuir nenhum chassi pula a cor
//        if not(DMProduto.fdqryRel_Prod_Veic_Chassi.RecordCount > 0) then
//        begin
//          DMProduto.fdqryRel_Prod_Cores_Estoque.Next;
//          Continue;
//        end;
//
//        // imprime Cabeçalho das colunas se for a primeira cor a ser impresso
//        if (DMProduto.fdqryRel_Prod_Cores_Estoque.Bof) then
//        begin
//          RDprint.LinhaH(linha, 01, 96, 0, false);
//          IncrementaLinha;
//        end;
//        // imprime as cores
//        RDprint.ImpF(linha, 01,'COR:                                                    ESTOQUE:           ', [negrito]);
//        RDprint.ImpVal(linha, 06, '0000',  DMProduto.fdqryRel_Prod_Cores_EstoquePRDC_PROD_COR.AsInteger, []);
//        RDprint.ImpF(linha, 11, Copy(' - ' + DMProduto.fdqryRel_Prod_Cores_EstoquePCOR_DESCRICAO.AsString, 01, 39), []);
//        RDprint.ImpVal(linha, 68, '###,##0.00', DMProduto.fdqryRel_Prod_Cores_EstoqueESTOQUE_COR.AsCurrency, []);
//        IncrementaLinha;
//        // Imprime os Chassis daquela cor se relatorio detalhado
//
//        DMProduto.fdqryRel_Prod_Veic_Chassi.First;
//        while not(DMProduto.fdqryRel_Prod_Veic_Chassi.Eof) do
//        begin
//          // imprime Cabeçalho das colunas se for a primeira cor a ser impresso
//          if (DMProduto.fdqryRel_Prod_Veic_Chassi.Bof) then
//          begin
////            RDprint.LinhaH(linha, 01, 57, 0, false);
////            IncrementaLinha;
//            RDprint.ImpF(linha, 03,'CHASSI             STATUS        ENTRADA   NUMERO    DT ENTRADA  SAIDA      NUMERO  DT SAIDA', [negrito]);
//            IncrementaLinha;
////            RDprint.LinhaH(linha, 01, 57, 0, false);
////            IncrementaLinha;
//          end;
//          RDprint.ImpF(linha, 03, Copy(DMProduto.fdqryRel_Prod_Veic_ChassiPVCH_CHASSI.AsString, 01, 21), []);
//          RDprint.ImpF(linha, 22, DMProduto.fdqryRel_Prod_Veic_ChassiPVCH_STATUS.AsString, []);
//          RDprint.ImpF(linha, 36, DMProduto.fdqryRel_Prod_Veic_ChassiPVCH_ORIGEM.AsString, []);
//          RDprint.ImpVal(linha, 46, '###,###', DMProduto.fdqryRel_Prod_Veic_ChassiNF_NUMERO_ENT.AsInteger, []);
//          if (DMProduto.fdqryRel_Prod_Veic_ChassiNF_DT_ENT.AsDateTime > 0) then
//            RDprint.ImpF(linha, 56, FormatDateTime('dd/mm/yyyy', DMProduto.fdqryRel_Prod_Veic_ChassiNF_DT_ENT.AsDateTime), []);
//          RDprint.ImpF(linha, 67, DMProduto.fdqryRel_Prod_Veic_ChassiPVCH_SAIDA.AsString, []);
//          RDprint.ImpVal(linha, 78, '###,###', DMProduto.fdqryRel_Prod_Veic_ChassiNF_NUMERO_SAI.AsInteger, []);
//          if (DMProduto.fdqryRel_Prod_Veic_ChassiNF_DT_SAI.AsDateTime > 0) then
//            RDprint.ImpF(linha, 87, FormatDateTime('dd/mm/yyyy', DMProduto.fdqryRel_Prod_Veic_ChassiNF_DT_SAI.AsDateTime), []);
//
//          IncrementaLinha;
//
//          vQtdeChassiProd := vQtdeChassiProd + 1;
//          vQtdeChassi := vQtdeChassi + 1;
//          if (DMProduto.fdqryRel_Prod_Veic_ChassiPVCH_STATUS.AsString = 'DISPONIVEL') then
//          begin
//            vDispProd := vDispProd + 1;
//            vDispGeral := vDispGeral + 1;
//          end
//          else
//          if (DMProduto.fdqryRel_Prod_Veic_ChassiPVCH_STATUS.AsString = 'DEMONSTRACAO') then
//          begin
//            vDemonsProd := vDemonsProd + 1;
//            vDemonsGeral := vDemonsGeral + 1;
//          end
//          else
//          if (DMProduto.fdqryRel_Prod_Veic_ChassiPVCH_STATUS.AsString = 'VENDIDO') then
//          begin
//            vVendProd := vVendProd + 1;
//            vVendGeral := vVendGeral + 1;
//          end;
//
//          DMProduto.fdqryRel_Prod_Veic_Chassi.Next;
//        end;
//        RDprint.LinhaH(linha, 01, 96, 0, false);
//        IncrementaLinha;
//        UClassProduto.FecharQueryRelProdChassi;
//        DMProduto.fdqryRel_Prod_Cores_Estoque.Next
//      end;
//      // Fechar query de cores de produto
//      UClassProduto.FecharQueryRelProdCorEstoque;
//      if (vQtdeChassiProd = 0) then
//        RDprint.ImpF(linha, 20, 'PRODUTO NAO POSSUI CHASSIS A SEREM IMPRESSOS', [negrito])
//      else
//      begin
//        RDprint.ImpF(linha, 02, 'TOTAL PRODUTO:    QTDE CHASSIS          DISPONIVEIS        DEMONSTRACAO         VENDIDOS', [negrito]);
//        IncrementaLinha;
//        RDprint.ImpVal(linha, 25, '###,##0', vQtdeChassiProd, []);
//        RDprint.ImpVal(linha, 46, '###,##0', vDispProd, []);
//        RDprint.ImpVal(linha, 66, '###,##0', vDemonsProd, []);
//        RDprint.ImpVal(linha, 83, '###,##0', vVendProd, []);
//      end;
//      IncrementaLinha;
//    end;
//    vEstoqueTotal := vEstoqueTotal + DMProduto.fdqryRel_Prod_Estoque_ValorESTOQUE_PRODUTO.AsCurrency;
//    vValorTotal   := vValorTotal + vValorEstoque;
//
//    RDprint.LinhaH(linha, 01, 96, 0, false);
//    IncrementaLinha;
//    DMProduto.fdqryRel_Prod_Estoque_Valor.Next;
//  end;
//  // Imprimir Total Geral
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//  begin
//    RDprint.LinhaH(linha, 01, 96, 0, false);
//    IncrementaLinha;
//    RDprint.ImpF(linha, 04, 'TOTAL GERAL ->                             ESTOQUE:               VALOR ESTOQUE:             ', [negrito]);
//    RDprint.ImpVal(linha, 56, '#,###,##0.00', vEstoqueTotal, []);
//    RDprint.ImpVal(linha, 85, '#,###,##0.00', vValorTotal, []);
//  end
//  else
//  begin
//    RDprint.ImpF(linha, 02, 'TOTAL GERAL:    QTDE CHASSIS     DISPONIVEIS     DEMONSTRACAO     VENDIDOS     TOTAL ESTOQUE ', [negrito]);
//    IncrementaLinha;
//    RDprint.ImpVal(linha, 23, '###,##0', vQtdeChassi, []);
//    RDprint.ImpVal(linha, 39, '###,##0', vDispGeral, []);
//    RDprint.ImpVal(linha, 56, '###,##0', vDemonsGeral, []);
//    RDprint.ImpVal(linha, 69, '###,##0', vVendGeral, []);
//    RDprint.ImpVal(linha, 82, '#,###,##0.00', vValorTotal, []);
//  end;
//
//
//
//
//  IncrementaLinha;
//  RDprint.LinhaH(linha, 01, 96, 0, false);
//
//  RDprint.Fechar;
end;

procedure TfrmRelEstoqueVeiculo.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vGrupo           := EmptyStr;
  vProduto         := EmptyStr;
  vMarca           := EmptyStr;
  vStatusChassi    := EmptyStr;
  vDataEstoque := edtDataEstoque.Date;


  case cbbTipoValor.ItemIndex of
    0 : vTipoValor := 'V';
    1 : vTipoValor := 'C';
  end;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;


  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo   := edtCodigoGrupo.Text;

  if (edtCodigoProduto.Text <> EmptyStr) then
    vProduto   := edtCodigoProduto.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca   := edtCodigoMarca.Text;

  case cbbStatusChassi.ItemIndex of
    0 : vStatusChassi := EmptyStr;
    1 : vStatusChassi := 'D';
    2 : vStatusChassi := 'V';
    3 : vStatusChassi := 'M';
  end;
end;

procedure TfrmRelEstoqueVeiculo.RDprintNewPage(Sender: TObject;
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
//CODIGO DESCRICAO DO PRODUTO                                       NCM       PRC VENDA    ESTOQUE
//------------------------------------------------------------------------------------------------
//123456 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  12345678 000.000,00  00.000,00
//---------------------------------------------------------
//COR   DESCRICAO DA COR                         QUANTIDADE
//---------------------------------------------------------
//0001  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX           00.000,00
//---------------------------------------------------------
//CHASSI                 STATUS      DT ENTRADA    DT SAIDA
//---------------------------------------------------------
//XXXXXXXXXXXXXXXXXXXXX  DISPONIVEL  99/99/9999  99/99/9999
//------------------------------------------------------------------------------------------------
//                                                                     TOTAL ESTOQUE: 0.000.000,00
  vTitulo := 'LISTAGEM DE ESTOQUE DE PRODUTOS - ' + TGlobal.GetInstance.iif(cbbTipoRelatorio.ItemIndex = 0, 'SINTETICO', 'ANALITICO');

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, vTitulo, [negrito]);
//  RDprint.ImpF(04, 02, 'ESTOQUE NO DIA: ' + FormatDateTime('dd/mm/yyyy', vDataEstoque), []);
//
//  RDprint.ImpF(04, 60, 'DATA EMISSÃO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  RDprint.ImpF(06, 01, 'CODIGO DESCRICAO DO PRODUTO                                       ESTOQUE  ' + cbbTipoValor.Text + ' VLR ESTOQUE', [negrito]);
//  RDprint.LinhaH(07, 01, 96, 0, false);
//  linha := 8;
//  end;
end;

end.
