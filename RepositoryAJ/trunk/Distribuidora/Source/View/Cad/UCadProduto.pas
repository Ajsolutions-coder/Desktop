unit UCadProduto;

interface

uses
  System.SysUtils, System.Classes, Windows,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer, Data.DB, Vcl.Graphics, cxGridDBTableView,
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
  JvMenus, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits, cxCalc, System.IniFiles, System.StrUtils, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar,
  dxSkinWXI, dxUIAClasses;

type
  TFrmCadProduto = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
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
    cxgrdCadastroDBTableView1PRD_CONTROLA_ESTOQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_NAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_NAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ESTOQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ESTOQUE_NF: TcxGridDBColumn;
    mntmRecalcularEstoque1: TMenuItem;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_LIMITE_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_EXPORTAR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_BC_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_VALOR_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ST_BC_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ST_VALOR_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_VALOR_RET: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ_RET: TcxGridDBColumn;
    AtualizarGrupoRepasseICMS1: TMenuItem;
    cxgrdCadastroDBTableView1NCM_STATUS: TcxGridDBColumn;
    gridItensDBTableView1PRD_CAIXA_MASTER: TcxGridDBColumn;
    chkTabelaPreco: TcxCheckBox;
    gridItensDBTableView1PRD_MARKUP_TABELA: TcxGridDBColumn;
    gridItensDBTableView1PRD_PRECO_TABELA: TcxGridDBColumn;
    pnlTabela: TPanel;
    lblTabela: TLabel;
    edtCodigoTabela: TJvComboEdit;
    edtDescricaoTabelaPreco: TcxTextEdit;
    edtTipoTabela: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    edtPorcentagem: TcxCalcEdit;
    mniEnviartodososprodutosparaGndola1: TMenuItem;
    cxgrdbclmnPRD_ESPECIAL: TcxGridDBColumn;
    cxgrdbclmnPRD_PRECO_VENDA_ATACADO: TcxGridDBColumn;
    cxgrdbclmnPRD_PRECO_VENDA_VAREJO: TcxGridDBColumn;
    cxgrdbclmnPRD_PRECO_VENDA_SHOPPING: TcxGridDBColumn;
    cxgrdbclmnPRD_VALOR_PROM: TcxGridDBColumn;
    cxgrdbclmnPRD_CUSTO1: TcxGridDBColumn;
    cxgrdbclmnPRD_CUSTO2: TcxGridDBColumn;
    cxgrdbclmnPRD_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmnFOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnPRD_PRECO_VENDA_SHOPPING1: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    actPromocao: TAction;
    actLigacao: TAction;
    actTodos: TAction;
    cxgrdbclmnCadastroDBTableView1PRD_CODIGO_IMENDES: TcxGridDBColumn;
    cbbInativo: TcxComboBox;
    Label4: TLabel;
    cbbCampos: TcxComboBox;
    Label3: TLabel;
    cbbTipo: TcxComboBox;
    Label5: TLabel;
    cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO_NF: TcxGridDBColumn;
    btnEstoque: TcxButton;
    procedure FormShow(Sender: TObject);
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
    procedure mntmRecalcularEstoque1Click(Sender: TObject);
    procedure AtualizarGrupoRepasseICMS1Click(Sender: TObject);
    procedure ExportaProdutosSite1Click(Sender: TObject);
    procedure edtCodigoTabelaButtonClick(Sender: TObject);
    procedure gridItensDBTableView1PRD_MARKUP_TABELACustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure chkTabelaPrecoPropertiesChange(Sender: TObject);
    procedure edtCodigoTabelaExit(Sender: TObject);
    procedure mniEnviartodososprodutosparaGndola1Click(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure actPromocaoExecute(Sender: TObject);
    procedure actLigacaoExecute(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btniMendesClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cbbInativoPropertiesChange(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure cbbCamposPropertiesChange(Sender: TObject);
    procedure cxgrdCadastroDBTableView1PRD_ESTOQUECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdCadastroDBTableView1PRD_ESTOQUE_NFCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnEstoqueClick(Sender: TObject);

    protected
      function CampoPermiteHighlight(const ACampo: string): Boolean; override;
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure CarregarDadosTabelaPreco();
    procedure LerConfigConsulta();
    procedure AbrirTelaManutencaoIMendes();

    procedure BuscarNaGrid();
    procedure GravarConfigConsulta;

  public
    { Public declarations }
  end;

var
  FrmCadProduto: TFrmCadProduto;
  vPodeLimpar, vPodeFiltrar: Boolean;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UManProduto, UFtrProduto,
  UClassRegistroUtilizado, UClassGlobal, UDMBase, UClassGondola,
  UManProdutoAlterarVarios, UManExportaProdutoTXT, UDMTabelaPreco,
  UntPesquisar, UClassTabelaPreco, UDMEmpresa, UClassEmpresa, UClassIMendesApiNovo, UManAcertarEstoque,
  UManAcertoEstoque;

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
  cxgrdCadastro.SetFocus;
end;

procedure TFrmCadProduto.AbrirTelaManutencaoIMendes;
var
 vAberturaProduto: TParametro;
begin
  inherited;

  try
    if cxgrdCadastroDBTableView1.OptionsSelection.MultiSelect then
    begin
      if (cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 0) then
      begin
        TIMendesApiNovo.ConsultarTributacaoLoteIMendes(cxgrdCadastroDBTableView1);
      end;
    end;
    TIMendesApiNovo.AbrirManutencao(Self, 'V', vAberturaProduto);
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProduto.act3Execute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             'I',
                             True,
                             cbbInativo.ItemIndex = 1,
                             chkTabelaPreco.Checked,
                             edtCodigoTabela.Text);

end;

procedure TFrmCadProduto.actExecute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             'A',
                             True,
                             cbbInativo.ItemIndex = 1,
                             chkTabelaPreco.Checked,
                             edtCodigoTabela.Text);

end;

procedure TFrmCadProduto.actLigacaoExecute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             'L',
                             True,
                             cbbInativo.ItemIndex = 1,
                             chkTabelaPreco.Checked,
                             edtCodigoTabela.Text);

end;

procedure TFrmCadProduto.actPromocaoExecute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             'P',
                             True,
                             cbbInativo.ItemIndex = 1,
                             chkTabelaPreco.Checked,
                             edtCodigoTabela.Text);

end;

procedure TFrmCadProduto.actTodosExecute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             emptystr,
                             True,
                             cbbInativo.ItemIndex = 1,
                             chkTabelaPreco.Checked,
                             edtCodigoTabela.Text);

end;

procedure TFrmCadProduto.mntmRecalcularEstoque1Click(Sender: TObject);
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

procedure TFrmCadProduto.btnEstoqueClick(Sender: TObject);
begin
  inherited;
  ParametroAbertura.pInteger02 := DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger;
  try
    FrmManAcertoEstoque := TFrmManAcertoEstoque.Create(Self, 'I', ParametroAbertura);
    FrmManAcertoEstoque.ShowModal;
  finally
    FreeAndNil(FrmManAcertoEstoque);
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
  end;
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

procedure TFrmCadProduto.btniMendesClick(Sender: TObject);
begin
  inherited;
  AbrirTelaManutencaoIMendes;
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

function TFrmCadProduto.CampoPermiteHighlight(const ACampo: string): Boolean;
begin
  Result := True;
end;

procedure TFrmCadProduto.CarregarDadosTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
  edtDescricaoTabelaPreco.Clear;
  if (edtCodigoTabela.Text = EmptyStr) then
    Exit;

  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(StrToIntDef(edtCodigoTabela.Text, 0));

  if (vTabelaPreco.TbpId = 0) then
  begin
    edtCodigoTabela.Clear;
    edtCodigoTabela.SetFocus;
    raise Exception.Create('Tabela de Preço informada não existe.');
  end;
  if (vTabelaPreco.TbpStatus = 'I') then
  begin
    edtCodigoTabela.Clear;
    edtCodigoTabela.SetFocus;
    raise Exception.Create('Tabela de Preço INATIVA não pode ser informada.');
  end;

  edtDescricaoTabelaPreco.Text := vTabelaPreco.TbpDescricao;

  if (vTabelaPreco.TbpTipo = 'A') then
    edtTipoTabela.Text := 'ACRESCIMO'
  else
    edtTipoTabela.Text := 'DESCONTO';

  edtPorcentagem.Text := FormatFloat('##0.00', vTabelaPreco.TbpValor);
end;

procedure TFrmCadProduto.cbbCamposPropertiesChange(Sender: TObject);
begin
  inherited;
  cbbTipo.Enabled := not(cbbCampos.ItemIndex = 0);
end;

procedure TFrmCadProduto.cbbInativoPropertiesChange(Sender: TObject);
begin
  inherited;
  if vPodeFiltrar then
    UClassProduto.FiltrarQuery(emptystr,
                               emptystr,
                               True,
                               cbbInativo.ItemIndex = 1,
                               chkTabelaPreco.Checked,
                               edtCodigoTabela.Text);
end;

procedure TFrmCadProduto.chkTabelaPrecoPropertiesChange(Sender: TObject);
begin
  inherited;
  if (chkTabelaPreco.Checked) then
  begin
    pnlTabela.Visible := True;
    edtCodigoTabela.SetFocus;
    gridItensDBTableView1PRD_PRECO_TABELA.Visible := True;
    gridItensDBTableView1PRD_MARKUP_TABELA.Visible := True;
  end
  else
  begin
    pnlTabela.Visible := False;
    edtCodigoTabela.Clear;
    gridItensDBTableView1PRD_PRECO_TABELA.Visible := False;
    gridItensDBTableView1PRD_MARKUP_TABELA.Visible := False;
  end;
end;

procedure TFrmCadProduto.cxgrdCadastroDBTableView1ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.DataModeController.GridMode := False;
end;

procedure TFrmCadProduto.cxgrdCadastroDBTableView1PRD_ESTOQUECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE.Index] > AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO.Index]) then
  begin
    // Maior que o minimo deposito
    ACanvas.Canvas.Brush.Color := $00D1FFA4;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
  else
  if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE.Index] = AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO.Index]) then
  begin
    // Igual o minimo deposito
    ACanvas.Canvas.Brush.Color := $0000EAEA;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
  else
  if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE.Index] < AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO.Index]) then
  begin
    // Menor que o minimo deposito
    ACanvas.Canvas.Brush.Color := $00CECEFF;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
end;

procedure TFrmCadProduto.cxgrdCadastroDBTableView1PRD_ESTOQUE_NFCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_NF.Index] > AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO_NF.Index]) then
  begin
    // Maior que o minimo deposito
    ACanvas.Canvas.Brush.Color := $00D1FFA4;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
  else
  if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_NF.Index] = AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO_NF.Index]) then
  begin
    // Igual o minimo deposito
    ACanvas.Canvas.Brush.Color := $0000EAEA;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end
  else
  if (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_NF.Index] < AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PRD_ESTOQUE_MINIMO_NF.Index]) then
  begin
    // Menor que o minimo deposito
    ACanvas.Canvas.Brush.Color := $00CECEFF;
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
  end;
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
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('PRODUTO', IntToStr(vIDNovo));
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

procedure TFrmCadProduto.edtCodigoTabelaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPreco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tabela de Preço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoTabela.Text := DMTabelaPreco.fdqryPESQUISA_TABELA_PRECOTBP_ID.AsString;
        CarregarDadosTabelaPreco;
        edtCodigoTabela.SetFocus;
      end
      else
        edtCodigoTabela.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassTabelaPreco.FecharQueryPesquisa
    end;
    UClassProduto.FiltrarQuery(emptystr,
                               emptystr,
                               True,
                               cbbInativo.ItemIndex = 1,
                               chkTabelaPreco.Checked,
                               edtCodigoTabela.Text);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProduto.edtCodigoTabelaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProduto.edtFiltroPropertiesChange(Sender: TObject);
begin
  if (cbbCampos.ItemIndex = 0) then
  begin
    if vPodeLimpar then
    begin
      DMProduto.fdqryLISTA_PRODUTO.Filtered := False;
      DMProduto.fdqryLISTA_PRODUTO.Filter   := '';
      vPodeLimpar := False;
    end;

    inherited
  end
  else
  begin
    BuscarNaGrid;
    vPodeLimpar := True;
  end;
end;

procedure TFrmCadProduto.ExportaProdutosSite1Click(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManExportaProdutoTXT, FrmManExportaProdutoTXT);
    FrmManExportaProdutoTXT.ShowModal;
  finally
    FrmManExportaProdutoTXT.Release;
  end;
end;

procedure TFrmCadProduto.FormDestroy(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassProduto.FecharQueryLista();
  UClassProduto.FecharQueryLista;
  FreeAndNil(FrmFtrProduto);
  GravarConfigConsulta;
end;

procedure TFrmCadProduto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = vk_F7 then
  begin
    btnEstoque.Click;
  end;
end;

procedure TFrmCadProduto.FormShow(Sender: TObject);
var
  vHint: THintWindow;
begin
  vAction:='act_Cad_Produto';
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  inherited;

  vPodeFiltrar := False;

  ConstruiSplash('Aguarde. Preparando os dados...', 'V');

  Try
    AlterarVarios.Visible := btnAlterar.Enabled;
    DuplicarProduto.Visible := btnIncluir.Enabled;

    //Leio o Ini
    LerConfigConsulta;

    //fetch remote server products
    //Configurar servidor remoto
    ParametroAbertura.pInteger01 := TGlobal.GetInstance.EmpId;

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

    if (TGlobal.GetInstance.EmpcUsarPrecoPrazoProduto = 'S') then
    begin
      cxgrdbclmnPRD_PRECO_VENDA_SHOPPING1.Visible := True
    end
    else
    begin
      cxgrdbclmnPRD_PRECO_VENDA_SHOPPING1.Visible := False;
    end;

    // Guarda Sql Query
    DefinirQueryPadrao(DMProduto.fdqryLISTA_PRODUTO);

    // Criar tela de filtro
    Application.CreateForm(TFrmFtrProduto, FrmFtrProduto);

    // Abrir a Query que apresenta os dados no GRID
    UClassProduto.FecharQueryLista;
    UClassProduto.AbrirQueryLista();
    edtCodigoTabela.Clear;
    gridItensDBTableView1PRD_PRECO_TABELA.Visible := False;
    gridItensDBTableView1PRD_MARKUP_TABELA.Visible := False;
    edtFiltro.SetFocus;
    vPodeFiltrar := True;
    //cbbInativoPropertiesChange(Self);
    //cbbCamposPropertiesChange(Self);
  finally
    DestruirSplash;
  end;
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

procedure TFrmCadProduto.GravarConfigConsulta;
Var
  ArqINI, vCaminho: String ;
  INI : TIniFile ;
begin
  vCaminho := ExtractFilePath(Application.ExeName) + 'Consulta\';

  if not DirectoryExists(vCaminho) then
    MkDir(vCaminho);

  ArqINI := vCaminho + Self.Name + '.Ini';

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteInteger('PRODUTOS','INATIVOS', cbbInativo.ItemIndex);
     INI.WriteInteger('PRODUTOS','CAMPOS', cbbCampos.ItemIndex);
     INI.WriteInteger('PRODUTOS','PADRAO', cbbTipo.ItemIndex);
  finally
     INI.Free ;
  end ;
end;

procedure TFrmCadProduto.gridItensDBTableView1PRD_MARKUP_TABELACustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if ((AViewInfo.GridRecord.Values[gridItensDBTableView1PRD_PRECO_TABELA.Index]) > TGlobal.GetInstance.EmpcMarkupMin) and
       ((AViewInfo.GridRecord.Values[gridItensDBTableView1PRD_MARKUP_TABELA.Index]) <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= (AViewInfo.GridRecord.Values[gridItensDBTableView1PRD_MARKUP_TABELA.Index])) then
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

procedure TFrmCadProduto.LerConfigConsulta;
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
  vInativo, vCampos, vTipo: integer;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'Consulta\' + Self.Name + '.Ini';

  vInativo := 0;
  vCampos := 0;
  vTipo := 0;

  if not FileExists(vCaminhoINI) then
    exit;

  vArquivoINI := TIniFile.Create(vCaminhoINI);
  try
    cbbInativo.ItemIndex := vArquivoINI.ReadInteger ('PRODUTOS','INATIVOS', 0);
    cbbCampos.ItemIndex := vArquivoINI.ReadInteger ('PRODUTOS','CAMPOS', 0);
    cbbTipo.ItemIndex := vArquivoINI.ReadInteger ('PRODUTOS','PADRAO', 0);
  finally
    FreeAndNil(vArquivoINI);
  end;
end;

procedure TFrmCadProduto.mniEnviartodososprodutosparaGndola1Click(Sender: TObject);
var
  registro: TBookmark;
  vHint: THintWindow;
begin
  inherited;
  try
    if not(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger > 0)then
      Exit;

    registro := DMProduto.fdqryLISTA_PRODUTO.GetBookmark;
    DMProduto.fdqryLISTA_PRODUTO.DisableControls;
    try
      DMProduto.fdqryLISTA_PRODUTO.First;
      while not(DMProduto.fdqryLISTA_PRODUTO.Eof) do
      begin
        if ((Trim(DMProduto.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString) <> EmptyStr) and
           (DMProduto.fdqryLISTA_PRODUTOPRD_PRECO_VENDA.AsCurrency > 0))
        then
        begin
          try
            vHint := TGlobal.GetInstance.MensagemAviso('Enviando o produto: ' +
                                                       DMProduto.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString +
                                                       ' para gôndola.', 0);
            UClassProduto.EnviarProdutoGondola(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger);
          finally
            FreeAndNil(vHint);
          end;
        end;
       DMProduto.fdqryLISTA_PRODUTO.Next;
      end;
    finally
      if (Registro <> nil) and (DMProduto.fdqryLISTA_PRODUTO.RecordCount > 0) then
      begin
        DMProduto.fdqryLISTA_PRODUTO.GotoBookmark(Registro);
        DMProduto.fdqryLISTA_PRODUTO.FreeBookmark(Registro);
      end;
      DMProduto.fdqryLISTA_PRODUTO.EnableControls;
    end;

    MessageDlg('Produtos enviados para Gôndola com Sucesso!', mtInformation, [mbOK], 0);

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProduto.BuscarNaGrid;
var
  Campo, Padrao, TextoBusca: string;
begin
  TextoBusca := Trim(edtFiltro.Text);

  if TextoBusca = '' then
  begin
    DMProduto.fdqryLISTA_PRODUTO.Filtered := False;
    DMProduto.fdqryLISTA_PRODUTO.Filter   := '';

    cxgrdCadastroDBTableView1.FindPanel.HighlightSearchResults := True;
    cxgrdCadastroDBTableView1.FindPanel.UseExtendedSyntax := False;
    cxgrdCadastroDBTableView1.DataController.FindCriteria.Text := '';
    Exit;
  end;

  // Escolhe o campo
  case cbbCampos.ItemIndex of
    1: Campo := 'PRD_ID';
    2: Campo := 'PRD_DESCRICAO';
    3: Campo := 'PRD_BALANCA_CODIGO';
    4: Campo := 'PGRU_DESCRICAO';
    5: Campo := 'PMAR_DESCRICAO';
  else
    Campo := 'PRD_DESCRICAO';
  end;

  // Escolhe o padrão
  case cbbTipo.ItemIndex of
    0: Padrao := Format('%%%s%%', [TextoBusca]); // em toda parte
    1: Padrao := Format('%s%%',   [TextoBusca]); // começa com
  else
    Padrao := Format('%%%s%%', [TextoBusca]);
  end;

  // Aplica filtro no dataset
  DMProduto.fdqryLISTA_PRODUTO.Filter := Format('%s LIKE ''%s''', [Campo, Padrao]);
  DMProduto.fdqryLISTA_PRODUTO.Filtered := True;

  // Aplica highlight na grid também
  cxgrdCadastroDBTableView1.FindPanel.HighlightSearchResults := True;
  cxgrdCadastroDBTableView1.FindPanel.UseExtendedSyntax := False;
  cxgrdCadastroDBTableView1.DataController.FindCriteria.Text := TextoBusca;
end;

procedure TFrmCadProduto.tmrPesquisaTimer(Sender: TObject);
begin
  inherited;

  tmrPesquisa.Enabled := False;
end;

end.
