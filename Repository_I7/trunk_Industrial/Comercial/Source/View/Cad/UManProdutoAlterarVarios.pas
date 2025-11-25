unit UManProdutoAlterarVarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxImageComboBox, cxContainer, cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  JvToolEdit, JvExStdCtrls, JvCombobox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxCheckBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, Winapi.ShellAPI, cxGridExportLink,
  System.ImageList, Vcl.ImgList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter;

type
  TFrmManPodutoAlterarVarios = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoProduto: TGroupBox;
    cbbTipoProduto: TJvComboBox;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpData: TGroupBox;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    btnFiltrar: TBitBtn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PRD_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_NCM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_CST: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRDT_CEST: TcxGridDBColumn;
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
    cxgrdbclmnCadastroDBTableView1PRD_LIGACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLIG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    btnAlterar: TBitBtn;
    pmOpcoes: TPopupMenu;
    Exportar1: TMenuItem;
    ImprimirDados: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    cxgrdCadastroDBTableView1PRDT_TRIBUTACAO_ECF: TcxGridDBColumn;
    ilImagem: TImageList;
    cxgrdCadastroDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
    grpNCM: TGroupBox;
    edtNCM: TJvComboEdit;
    edtDataMov: TJvDateEdit;
    btnExcluirItem: TBitBtn;
    cxgrdCadastroDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ: TcxGridDBColumn;
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtNcmExit(Sender: TObject);
    procedure edtNcmButtonClick(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosNCM();

  public
    { Public declarations }
  end;

var
  FrmManPodutoAlterarVarios: TFrmManPodutoAlterarVarios;
  vStatus, vTipoProduto, vGrupo, vMarca, vNCM: string;
  vData: TDate;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UManProdutoAlterar,
  UClassProdGrupo, UClassProdMarca, UClassProdSubGrupo, UClassNCM, UntPesquisar,
  UDMProdGrupo, UDMProdMarca;

procedure TFrmManPodutoAlterarVarios.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if not (DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Active) then
    exit;
  Application.CreateForm(TFrmManProdutoAlterar, FrmManProdutoAlterar);
  try
    FrmManProdutoAlterar.ShowModal;
  finally
    FreeAndNil(FrmManProdutoAlterar);
  end;
  DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Refresh;
end;

procedure TFrmManPodutoAlterarVarios.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.AlterarSelecaoProdutos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPodutoAlterarVarios.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  try
    if not (DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Active) then
      exit;
    if (MessageDlg('Tem certeza que deseja excluir os produtos selecionados?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;
    UClassProduto.ExcluirProdutosSelecionados();
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPodutoAlterarVarios.btnFecharClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassProduto.DesmarcarTodos(DMProduto.fdtrnsProduto);
    DMProduto.fdqryLISTA_PRODUTO_ALTERAR.Close;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPodutoAlterarVarios.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassProduto.DesmarcarTodos(DMProduto.fdtrnsProduto);
    UClassProduto.AbrirQueryAlterarVarios(vStatus, vGrupo, vMarca, vTipoProduto, vNCM, vData);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPodutoAlterarVarios.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.AlterarSelecaoProdutos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPodutoAlterarVarios.CarregarDadosGrupo;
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

procedure TFrmManPodutoAlterarVarios.CarregarDadosMarca;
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

procedure TFrmManPodutoAlterarVarios.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (edtNcm.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(edtNCM.Text);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        edtNCM.Clear;
        edtNCM.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;


procedure TFrmManPodutoAlterarVarios.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdGrupo.AbrirQueryLista;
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
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TFrmManPodutoAlterarVarios.edtCodigoGrupoExit(Sender: TObject);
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

procedure TFrmManPodutoAlterarVarios.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdMarca.AbrirQueryLista;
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
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TFrmManPodutoAlterarVarios.edtCodigoMarcaExit(Sender: TObject);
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

procedure TFrmManPodutoAlterarVarios.edtNcmButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNcm.Text := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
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

procedure TFrmManPodutoAlterarVarios.edtNcmExit(Sender: TObject);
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

procedure TFrmManPodutoAlterarVarios.ExpandirAgrupamentos1Click(
  Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Groups.FullExpand;
end;

procedure TFrmManPodutoAlterarVarios.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML(Self.Caption + '.html', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(Self.Caption + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManPodutoAlterarVarios.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel(Self.Caption + '.xls', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(Self.Caption + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManPodutoAlterarVarios.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText(Self.Caption + '.txt', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar(Self.Caption + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManPodutoAlterarVarios.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;
end;

procedure TFrmManPodutoAlterarVarios.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManPodutoAlterarVarios.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click
  else
  if (Key = VK_F3) then
    btnAlterar.Click
  else
  if (Key = VK_F10) then
    btnExcluirItem.Click;
end;

procedure TFrmManPodutoAlterarVarios.FormShow(Sender: TObject);
begin
  inherited;
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdCadastroDBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  btnFechar.Visible    := True;
  btnFechar.Left := 0;
  btnAlterar.Left := 0;
  btnExcluirItem.Left := 0;
  btnCancelar.Visible  := False;
  btnConfirmar.Visible := False;
end;

procedure TFrmManPodutoAlterarVarios.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := Self.Caption;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := Self.Caption;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManPodutoAlterarVarios.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vGrupo           := EmptyStr;
  vMarca           := EmptyStr;
  vTipoProduto     := EmptyStr;
  vNCM             := EmptyStr;

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo := edtCodigoGrupo.Text;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca := edtCodigoMarca.Text;

  if (edtNcm.Text <> EmptyStr) then
    vNCM := edtNcm.Text;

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
  vNCM := edtNCM.Text;

  vData := edtDataMov.Date;
end;

procedure TFrmManPodutoAlterarVarios.RestaurarGradeDefault1Click(
  Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManPodutoAlterarVarios.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdCadastroDBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

end.
