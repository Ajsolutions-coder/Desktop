unit UCadProduto;

interface

uses
  System.SysUtils, System.Classes, Windows,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB, Vcl.Graphics,
  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons,
  JvMenus, UManProdConsultarComposicao;

type
  TFrmCadProduto = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    bvl1: TBevel;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    lbl3: TLabel;
    lbl4: TLabel;
    img5: TImage;
    Image1: TImage;
    cxStyle1: TcxStyle;
    cxgrdCadastroDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_NCM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_CST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_GRUPO_TRIB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_GRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_SUBGRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_MARCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_UN_COMPRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRDT_CEST: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_LIGACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLIG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_CST_SAI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_ALIQ_SAI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_CST_ENT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_ALIQ_ENT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_CST_SAI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_ALIQ_SAI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_CST_ENT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_ALIQ_ENT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_BALANCA_TECLA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_BALANCA_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_BALANCA_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1UN_DESCRICAO: TcxGridDBColumn;
    Gondola: TMenuItem;
    AlterarVarios: TMenuItem;
    DuplicarProduto: TMenuItem;
    cxgrdCadastroDBTableView1PRD_METRAGEM_CUBICA: TcxGridDBColumn;
    N1: TMenuItem;
    cxgrdCadastroDBTableView1PRD_REFERENCIA: TcxGridDBColumn;
    chkMostrarInativos: TcxCheckBox;
    cxgrdCadastroDBTableView1PRD_CONTROLA_ESTOQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_NAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_NAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ESTOQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ESTOQUE_NF: TcxGridDBColumn;
    AjustarEstoque1: TMenuItem;
    cxgrdCadastroDBTableView1PRDT_ICMS_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_FATOR_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_CUSTO_PRATELEIRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_CUSTO_REPOSICAO: TcxGridDBColumn;
    AdicionarGradeaosProdutos1: TMenuItem;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn;
    ConsultarComposio1: TMenuItem;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_BC_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_VALOR_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ST_BC_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ST_VALOR_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_VALOR_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ_RET: TcxGridDBColumn;
    AtualizarGrupoRepasseICMS1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1ColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cxgrdCadastroDBTableView1PRD_LUCROCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure GondolaClick(Sender: TObject);
    procedure DuplicarProdutoClick(Sender: TObject);
    procedure AlterarVariosClick(Sender: TObject);
    procedure chkMostrarInativosPropertiesChange(Sender: TObject);
    procedure AjustarEstoque1Click(Sender: TObject);
    procedure AdicionarGradeaosProdutos1Click(Sender: TObject);
    procedure ConsultarComposio1Click(Sender: TObject);
    procedure AtualizarGrupoRepasseICMS1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadProduto: TFrmCadProduto;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UManProduto, UFtrProduto,
  UClassRegistroUtilizado, UClassGlobal, UDMBase, UClassGondola,
  UManProdutoAlterarVarios;

procedure TFrmCadProduto.AbrirFormularioManutencao;
var
  vCodigoProduto: integer;
  vTexto: String;
  vProduto: Tproduto;
begin
  if (DMProduto.fdqryLISTA_PRODUTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PRODUTO', DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PRODUTO', DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString, vAcaoManutencao);
  end;

  ParametroAbertura.pInteger01 := DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger;
  try
    FrmManProduto := TFrmManProduto.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PRODUTO', DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString);
  end;
  DMProduto.fdqryLISTA_PRODUTO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadProduto.AdicionarGradeaosProdutos1Click(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja adicionar as grades a todos os produtos que estão filtrados na tela?', mtConfirmation, mbYesNo, 0) <> mrYes) then
    exit;
  try
    UClassProduto.IncluirGradesListaProdutos;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProduto.AjustarEstoque1Click(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja ajustar Estoque dos Produtos?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    UClassProduto.AtualizarEstoqueProdutos;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProduto.AlterarVariosClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPodutoAlterarVarios, FrmManPodutoAlterarVarios);
  try
    FrmManPodutoAlterarVarios.ShowModal;
  finally
    FreeAndNil(FrmManPodutoAlterarVarios);
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
  end;
end;

procedure TFrmCadProduto.AtualizarGrupoRepasseICMS1Click(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja atualizar Grupo Repasse ICMS dos produtos?', mtInformation, mbYesNo, 0) = mrYes) then
    begin
      UClassProduto.AtualizarGrupoRepasseICMSProdutos;
      MessageDlg('Grupo Remasse ICMS dos produtos atualizado com sucesso!', mtInformation, [mbOK], 0)
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProduto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProduto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProduto.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrProduto.ShowModal;
end;

procedure TFrmCadProduto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProduto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProduto.chkMostrarInativosPropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadProduto.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadProduto.ConsultarComposio1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManProdConsultarComposicao, FrmManProdConsultarComposicao);
  try
    FrmManProdConsultarComposicao.ShowModal;
  finally
    FreeAndNil(FrmManProdConsultarComposicao);
  end;
end;

procedure TFrmCadProduto.cxgrdCadastroDBTableView1ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.DataModeController.GridMode := False;
end;

procedure TFrmCadProduto.cxgrdCadastroDBTableView1PRD_LUCROCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if ((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_LUCRO.Index]) > TGlobal.GetInstance.EmpcMarkupMin) and
       ((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_LUCRO.Index]) <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_LUCRO.Index])) then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $009F9FFF;
    end
    else
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $00C1FF84;
    end;
  end;
end;

procedure TFrmCadProduto.DuplicarProdutoClick(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
  try
    if not(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger > 0)then
      exit;
    if (MessageDlg('Tem certeza que deseja duplicar o produto: ' + sLineBreak + DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString + ' - ' + DMProduto.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString + '?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    vIdNovo := UClassProduto.DuplicarProduto(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger);

    // Abrir Produto
    ParametroAbertura.pInteger01 := vIdNovo;
    UClassRegistroUtilizado.IncluirRegistroUtilizado('PRODUTO', IntToStr(vIDNovo), 'A');
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', ParametroAbertura);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('PRODUTO', DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString);
    end;
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
    DMProduto.fdqryLISTA_PRODUTO.Locate('prd_id', vIdNovo);
//    MessageDlg('Produto duplicado com sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProduto.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'prd_descricao';
    1: vCampo := 'prd_id';
    2: vCampo := 'prd_cod_barras';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassProduto.FiltrarQuery(vCampo, vValor, vTodaParte, chkMostrarInativos.Checked);
end;

procedure TFrmCadProduto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassProduto.FecharQueryLista();
  DMProduto.fdqryLISTA_PRODUTO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrProduto);
  FrmCadProduto.Release;
  FrmCadProduto := nil;
  FreeAndNil(FrmCadProduto);
end;

procedure TFrmCadProduto.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Produto';
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  inherited;
  AlterarVarios.Visible := btnAlterar.Enabled;
  DuplicarProduto.Visible := btnIncluir.Enabled;
  Self.Height := 600;
  Self.Width := 1100;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  cxgrdCadastroDBTableView1PRD_PRECO_CUSTO.VisibleForCustomization := (TGlobal.GetInstance.UsuVerCusto <> 'N');
  cxgrdCadastroDBTableView1PRD_PRECO_CUSTO.Visible                 := (TGlobal.GetInstance.UsuVerCusto <> 'N');
  cxgrdCadastroDBTableView1PRD_LUCRO.VisibleForCustomization       := (TGlobal.GetInstance.UsuVerCusto <> 'N');
  cxgrdCadastroDBTableView1PRD_LUCRO.Visible                       := (TGlobal.GetInstance.UsuVerCusto <> 'N');

  // Guarda Sql Query
  SqlPadrao := DMProduto.fdqryLISTA_PRODUTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrProduto, FrmFtrProduto);
  // Abrir a Query que apresenta os dados no GRID
  UClassProduto.FecharQueryLista;
  UClassProduto.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

procedure TFrmCadProduto.GondolaClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger > 0)then
      Exit;
    UClassProduto.EnviarProdutoGondola(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger);
    MessageDlg('Produto enviado para Gôndola com Sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
