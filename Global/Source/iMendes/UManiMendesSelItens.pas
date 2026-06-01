unit UManiMendesSelItens;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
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
  dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxCalc, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.StdCtrls, JvToolEdit,
  cxTextEdit, Vcl.Mask, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls,
  JvCombobox, Vcl.Menus, cxButtons, dxDateRanges, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  dxLayoutLookAndFeels, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxLayoutContainer, dxLayoutControl, cxImage, cxGridViewLayoutContainer,
  cxGridLayoutView, cxGridDBLayoutView, cxGridCustomLayoutView, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, dxSkinWXI, cxMemo, IniFiles,
  dxUIAClasses;

type
  TfrmManiMendesSelItens = class(TFrmManPadrao)
    pnlPesquisa: TPanel;
    pnlFiltros: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label5: TLabel;
    cbbStatus: TJvComboBox;
    cbbTipo: TJvComboBox;
    edtDescricaoGrupo: TcxTextEdit;
    edtDescricaoGrupoTrib: TcxTextEdit;
    edtDescricaoMarca: TcxTextEdit;
    edtGrupo: TJvComboEdit;
    edtGrupoTrib: TJvComboEdit;
    edtMarca: TJvComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    edtSubGrupo: TJvComboEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_REFERENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_LUCRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_NCM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_CST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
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
    cxgrdCadastroDBTableView1UN_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_NAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_CST_SAI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_ALIQ_SAI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_CST_ENT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_PIS_ALIQ_ENT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_NAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_CST_SAI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_ALIQ_SAI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_CST_ENT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_CONFINS_ALIQ_ENT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ST_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRDT_FCP_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_BALANCA_CODIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_CODIGO_IMENDES: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1PRD_REFEICAO: TcxGridDBColumn;
    btnFiltrar: TcxButton;
    GroupBox3: TGroupBox;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure edtGrupoExit(Sender: TObject);
    procedure edtMarcaExit(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtSubGrupoButtonClick(Sender: TObject);
    procedure edtSubGrupoExit(Sender: TObject);
    procedure edtGrupoButtonClick(Sender: TObject);
    procedure edtMarcaButtonClick(Sender: TObject);
    procedure edtGrupoTribButtonClick(Sender: TObject);
    procedure edtGrupoTribExit(Sender: TObject);
    procedure edtEmpresaExit(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosGrupoTrib;
    procedure CarregarDadosEmpresa;

    procedure LerConfiguracao;

  public
    { Public declarations }
    var
      vConsultou: boolean;
  end;

var
  frmManiMendesSelItens: TfrmManiMendesSelItens;
  vSqlPadrao, vStatus, vQualEstoque, vPosicao: string;
  vGrupo, vMarca, vSubGrupo, vSetor: Integer;
  vEstoque: TDate;
  vConsultar, vSanear: boolean;

implementation

uses
  UntPesquisar, UDMProdGrupo, UClassProdGrupo, UClassGlobal, UDMProdMarca, UClassProdMarca, UDMBase,
  UClassProdSubGrupo, UDMProdSubGrupo, UDMImendesNovo,
  UClassProduto, UClassIMendesApiNovo, UClassProdutoTributacao, UClassEmpresa,
  UClassGrupoTributacao, UDMGrupoTributacao, UDMEmpresa;

{$R *.dfm}

procedure TfrmManiMendesSelItens.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vConsultou := False;
end;

procedure TfrmManiMendesSelItens.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados                     +
    Self.Enabled := False;
    try
      if (DMImendesNovo.fdqryLISTA_PRODUTO.Active) then
      begin
        TIMendesApiNovo.MontarTabelaTemporariaNovo(cxgrdCadastroDBTableView1);
      end;
    finally
      Self.Enabled := True;
    end;

    vConsultou := (cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 0);

    if vConsultar then
      TIMendesApiNovo.ConsultarTributacaoLoteIMendes(cxgrdCadastroDBTableView1);

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMImendesNovo.fdqryLISTA_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManiMendesSelItens.btnFiltrarClick(Sender: TObject);
var
  objProduto: TProduto;
  vCampo, vCodBarras: String;
begin
  inherited;
  objProduto := TProduto.Create;
  try
    objProduto.PrdStatus      := EmptyStr;
    //objProduto.PrdUsarLigacao := EmptyStr;

    vCampo := EmptyStr;

    case (cbbStatus.ItemIndex) of
      0 : objProduto.PrdStatus := EmptyStr;
      1 : objProduto.PrdStatus := 'A';
      2 : objProduto.PrdStatus := 'P';
      3 : objProduto.PrdStatus := 'I';
      //4 : objProduto.PrdUsarLigacao := 'S';
    end;

    case (cbbTipo.ItemIndex) of
      0 : objProduto.PrdTipoProduto := EmptyStr;
      1 : objProduto.PrdTipoProduto := 'N';
      2 : objProduto.PrdTipoProduto := 'T';
      3 : objProduto.PrdTipoProduto := 'B';
      4 : objProduto.PrdTipoProduto := 'S';
      5 : objProduto.PrdTipoProduto := 'M';
      6 : objProduto.PrdTipoProduto := 'E';
      7 : objProduto.PrdTipoProduto := 'U';
      8 : objProduto.PrdTipoProduto := 'R';
      9 : objProduto.PrdTipoProduto := 'P';
      10 : objProduto.PrdTipoProduto := 'C';
      11 : objProduto.PrdTipoProduto := 'K';
      12 : objProduto.PrdTipoProduto := 'A';
      13 : objProduto.PrdTipoProduto := 'D';
      14 : objProduto.PrdTipoProduto := 'I';
      15 : objProduto.PrdTipoProduto := 'O';
      16 : objProduto.PrdTipoProduto := 'V';
      17 : objProduto.PrdTipoProduto := 'G';
    end;

    objProduto.PrdGrupo := StrToIntDef(edtGrupo.Text, 0);
    objProduto.PrdSubGrupo := StrToIntDef(edtSubGrupo.Text, 0);
    objProduto.PrdMarca := StrToIntDef(edtMarca.Text, 0);

    objProduto.PrdCodBarras := vCodBarras;
    //objProduto.PrdEmpresa := StrToIntDef(edtEmpresa.Text, 0);

    cxgrdCadastroDBTableView1.DataController.DataSource := nil;

    TIMendesApiNovo.FiltrarQuery(objProduto, EmptyStr, EmptyStr, vCampo);

    cxgrdCadastroDBTableView1.DataController.DataSource := DMImendesNovo.dsLISTA_PRODUTO;

  finally
    vCodBarras := EmptyStr;
    FreeAndNil(objProduto);
  end;
end;

procedure TfrmManiMendesSelItens.CarregarDadosEmpresa;
begin
end;

procedure TfrmManiMendesSelItens.CarregarDadosGrupo;
var
  vGrupo: TProdGrupo;
begin
  edtDescricaoGrupo.Clear;
  if (edtGrupo.Text = EmptyStr) then
    Exit;
  vGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToIntDef(edtGrupo.Text, 0));
  try
    if (vGrupo.PGruId = 0) then
    begin
      edtGrupo.Clear;
      edtGrupo.SetFocus;
      raise Exception.Create('Grupo informada não Existe');
    end;
    edtDescricaoGrupo.Text := vGrupo.PGruDescricao;
  finally
    FreeAndNil(vGrupo);
  end;
end;

procedure TfrmManiMendesSelItens.CarregarDadosGrupoTrib;
var
  vGrupoTrib: TGrupoTrib;
begin
  edtDescricaoGrupoTrib.Clear;
  if (edtGrupoTrib.Text = EmptyStr) then
    Exit;
  vGrupoTrib := UClassGrupoTributacao.RetornarDadosGrupoTrib(StrToIntDef(edtGrupoTrib.Text, 0));
  try
    if (vGrupoTrib.TrbId = 0) then
    begin
      edtGrupoTrib.Clear;
      edtGrupoTrib.SetFocus;
      raise Exception.Create('Grupo Tributação informada não Existe');
    end;
    edtDescricaoGrupoTrib.Text := vGrupoTrib.TrbDescricao;
  finally
    FreeAndNil(vGrupoTrib);
  end;
end;

procedure TfrmManiMendesSelItens.CarregarDadosMarca;
var
  vMarca: TProdMarca;
begin
  edtDescricaoMarca.Clear;
  if (edtMarca.Text = EmptyStr) then
    Exit;
  vMarca := UClassProdMarca.RetornaDadosMarca(StrToIntDef(edtMarca.Text, 0));
  try
    if (vMarca.PMarId = 0) then
    begin
      edtMarca.Clear;
      edtMarca.SetFocus;
      raise Exception.Create('Marca informada não Existe');
    end;
    edtDescricaoMarca.Text := vMarca.PMarNome;
  finally
    FreeAndNil(vMarca);
  end;
end;

procedure TfrmManiMendesSelItens.edtGrupoExit(Sender: TObject);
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

procedure TfrmManiMendesSelItens.edtMarcaExit(Sender: TObject);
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

procedure TfrmManiMendesSelItens.edtEmpresaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmpresa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManiMendesSelItens.edtGrupoButtonClick(Sender: TObject);
begin
  inherited;
  UClassProdGrupo.AbrirQueryPesquisa();
  FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryPESQUISA_GRUPO, 600, 800);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo Produtos';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtGrupo.Text := DMProdGrupo.fdqryPESQUISA_GRUPOPGRU_ID.AsString;
        CarregarDadosGrupo;
      end;
    finally
      UClassProdGrupo.FecharQueryPesquisa;
      FreeAndNil(FrmPesquisar);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManiMendesSelItens.edtGrupoTribButtonClick(Sender: TObject);
begin
  inherited;
  UClassGrupoTributacao.AbrirQueryPesquisa();
  FrmPesquisar := TFrmPesquisar.Create(Self, DMGrupoTributacao.fdqryPESQUISA_GRUPO_TRIBUTACAO, 600,800);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo Tributação';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtGrupoTrib.Text := DMGrupoTributacao.fdqryPESQUISA_GRUPO_TRIBUTACAOTRB_ID.AsString;
        CarregarDadosGrupoTrib;
      end;
    finally
      UClassGrupoTributacao.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManiMendesSelItens.edtGrupoTribExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupoTrib;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManiMendesSelItens.edtMarcaButtonClick(Sender: TObject);
begin
  inherited;
  UClassProdMarca.AbrirQueryPesquisa();
  FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryPESQUISAR_MARCA, 600, 800);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca Produtos';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtMarca.Text := DMProdMarca.fdqryPESQUISAR_MARCAPMAR_ID.AsString;
        CarregarDadosMarca;
      end;
    finally
      UClassProdMarca.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManiMendesSelItens.edtSubGrupoButtonClick(Sender: TObject);
begin
  inherited;
  UClassProdSubGrupo.AbrirQueryPesquisa(StrToIntDef(edtSubGrupo.Text, 0));
  FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO, 600, 800);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Subgrupos Produtos';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtSubGrupo.Text := DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPOPSGR_ID.AsString;
        CarregarDadosSubGrupo;
      end;
    finally
      UClassProdSubGrupo.FecharQueryPesquisa;
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManiMendesSelItens.edtSubGrupoExit(Sender: TObject);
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

procedure TfrmManiMendesSelItens.CarregarDadosSubGrupo;
var
  vSub: TProdSubGrupo;
begin
  edtDescricaoSubGrupo.Clear;
  if (edtSubGrupo.Text = EmptyStr) then
    Exit;
  vSub := UClassProdSubGrupo.RetornaDadosSubGrupo(StrToIntDef(edtSubGrupo.Text, 0));
  try
    if (vSub.PSubGrupId = 0) then
    begin
      edtSubGrupo.Clear;
      edtSubGrupo.SetFocus;
      raise Exception.Create('Grupo informada não Existe');
    end;
    edtDescricaoSubGrupo.Text := vSub.PSubGrupoNome;
  finally
    FreeAndNil(vSub);
  end;
end;


procedure TfrmManiMendesSelItens.cxButton2Click(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.Controller.SelectAll;
end;

procedure TfrmManiMendesSelItens.cxButton3Click(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.Controller.ClearSelection;
end;

procedure TfrmManiMendesSelItens.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Fechar Query Selecionar Produtos
  ConstruiSplash('Aguarde... Fechando a tabela.', 'V', True);
  try
    DMImendesNovo.fdqryLISTA_PRODUTO.Close;
    DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Text := vSqlPadrao;
    cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  finally
    DestruirSplash;
  end;
end;

procedure TfrmManiMendesSelItens.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_F1) and (btnFiltrar.Enabled)) then
  begin
    btnFiltrarClick(Sender);
    Exit;
  end;
end;

procedure TfrmManiMendesSelItens.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Visible := True;
  btnCancelar.Visible := True;
  // Abrir Query Selecionar
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;

  // Guarda sql
  vSqlPadrao := DMImendesNovo.fdqryLISTA_PRODUTO.SQL.Text;

  LerConfiguracao;
end;

procedure TfrmManiMendesSelItens.LerConfiguracao;
var
  ArquivoINI: TIniFile;
begin
  ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
  try
    vConsultar := ArquivoINI.ReadBool('IMENDES', 'CONSULTAR_SELECIONAR', False);
    vSanear := ArquivoINI.ReadBool('IMENDES', 'SANEAR_SELECIONAR', False);
  finally
    ArquivoINI.Free;
  end;
end;

end.
