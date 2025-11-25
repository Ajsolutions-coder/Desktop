unit UMovCarga;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, Winapi.Windows,

  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, System.ImageList, cxButtons,
  UManLiberacaoSenha, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  UManCargaImprimir, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TfrmMovCarga = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1CARG_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_DT_SAIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_HORA_SAIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_QTDE_PEDIDOS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_VOLUMES: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_PLACA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CARG_UF: TcxGridDBColumn;
    img4: TImage;
    img5: TImage;
    lbl1: TLabel;
    lblAberto: TLabel;
    cxgrdCadastroDBTableView1CARG_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRANSP_RSOCIAL_NOME: TcxGridDBColumn;
    img7: TImage;
    lbl2: TLabel;
    btnFaturar: TBitBtn;
    Label1: TLabel;
    img6: TImage;
    lbl5: TLabel;
    img2: TImage;
    btnAcerto: TBitBtn;
    cxgrdCadastroDBTableView1CARG_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_METRAGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CARG_DESCRICAO: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    Image1: TImage;
    Label4: TLabel;
    N1: TMenuItem;
    ImprimirCarregamento1: TMenuItem;
    ImprimirEtiqueta1: TMenuItem;
    ImprimirRomaneio1: TMenuItem;
    ImprimirPedidos1: TMenuItem;
    ImprimirEtiquetaA41: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnAcertoClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure ImprimirCarregamento1Click(Sender: TObject);
    procedure ImprimirPedidos1Click(Sender: TObject);
    procedure ImprimirRomaneio1Click(Sender: TObject);
    procedure rdprntEtiquetaCargaNewPage(Sender: TObject; Pagina: Integer);
    procedure ImprimirEtiqueta1Click(Sender: TObject);
    procedure ImprimirEtiquetaA41Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioManutencaoFaturamento();
    procedure CarregarRelatorioCarregamento();
    procedure GerarRelatorio;

    procedure PreparaEtiqueta();
    procedure PreparaEtiquetaA4();
    procedure ImprimirEtiqueta();
    procedure ImprimirEtiquetaA4();
    procedure ImprimirEtiquetaCarga(pPedido, pCarga: integer);
    procedure ImprimirEtiquetaCargaA4(pPedido, pCarga: integer);
    procedure IncluirTabelaEtiquetaCarga(pOrdem: integer);

  public
    { Public declarations }
  end;

var
  frmMovCarga: TfrmMovCarga;
  vLinha: Integer;

implementation

{$R *.dfm}

uses UDMCarga, UClassCarga, UClassRegistroUtilizado, UManCarga, UClassGlobal,
  UFtrCarga, UManCargaFaturar, UDMBase, UManCargaConfig, UDMPedidoVenda, UClassCliente;

procedure TfrmMovCarga.AbrirFormularioManutencao;
begin
  if (DMCarga.fdqryLISTA_CARGA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger;
    frmManCarga := TfrmManCarga.Create(Self, vAcaoManutencao, ParametroAbertura);       frmManCarga.ShowModal;
  finally

    frmManCarga.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString);
  end;
  DMCarga.fdqryLISTA_CARGA.Refresh;
  if (vAcaoManutencao = 'I') then
    DMCarga.fdqryLISTA_CARGA.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovCarga.AbrirFormularioManutencaoFaturamento;
begin
  try
    if (DMCarga.fdqryLISTA_CARGA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    // Verificar se pode cancelar faturamento
    if (vAcaoManutencao = 'C') then
    begin

    end;
    try
      if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
      begin
        if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString)) then
        begin
          MessageDlg(vMensagem, mtWarning, [mbOK], 0);
          Exit;
        end
        else
          UClassRegistroUtilizado.IncluirRegistroUtilizado('CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString, vAcaoManutencao);
      end;
      UClassCarga.AbrirQueryConf;
      ParametroAbertura.pInteger01 := DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger;
      FrmManCargaFaturar := TFrmManCargaFaturar.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManCargaFaturar.ShowModal;
    finally
      FrmManCargaFaturar.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString);
      UClassCarga.FecharQueryConf;
    end;
    DMCarga.fdqryLISTA_CARGA.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmMovCarga.btnAcertoClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'R'; // ACERTO
  AbrirFormularioManutencaoFaturamento;
end;

procedure TfrmMovCarga.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Carga com Status CANCELADO.');

    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovCarga.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovCarga.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManCargaConfig, frmManCargaConfig);
  try
    frmManCargaConfig.ShowModal;
  finally
    FreeAndNil(frmManCargaConfig);
  end;
end;

procedure TfrmMovCarga.btnFaturarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'F';
  if (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'N') then
  begin
    Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
    try
      if not(FrmManLiberacaoSenha.ShowModal = mrOk) then
        exit;
    finally
      FreeAndNil(FrmManLiberacaoSenha);
    end;
  end;

  AbrirFormularioManutencaoFaturamento;
end;

procedure TfrmMovCarga.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrCarga.ShowModal;
end;

procedure TfrmMovCarga.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManCargaImprimir, FrmManCargaImprimir);
  try
    FrmManCargaImprimir.ShowModal;
  finally
    FreeAndNil(FrmManCargaImprimir);
  end;
end;

procedure TfrmMovCarga.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_CARGA', 'carg_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovCarga.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  if (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString  = 'A') then
    AbrirFormularioManutencao
  else
    AbrirFormularioManutencaoFaturamento;
end;

procedure TfrmMovCarga.CarregarRelatorioCarregamento;
begin
  try
    try
      UClassCarga.AbrirQueryRelCarregamento(DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
      GerarRelatorio;
    finally
      UClassCarga.FecharQueryRelCarregamento();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovCarga.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnFaturar.Enabled :=  (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'C') and (Permissao.pAlterar = 'S');
  btnAcerto.Enabled :=   ((DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'F') or (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'E')) and (Permissao.pAlterar = 'S');
  btnAlterar.Enabled :=  ((DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'C') and (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'E') and (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString <> 'N')) and (Permissao.pAlterar = 'S');
  btnCancelar.Enabled := (DMCarga.fdqryLISTA_CARGACARG_STATUS.AsString = 'A') and (Permissao.pCancelar = 'S');
end;

procedure TfrmMovCarga.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassCarga.FecharQueryLista();
  DMCarga.fdqryLISTA_CARGA.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrCarga);
  frmMovCarga.Release;
  frmMovCarga := nil;
end;

procedure TfrmMovCarga.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) and (btnFaturar.Enabled) then
  begin
    btnFaturar.Click;
  end;
end;

procedure TfrmMovCarga.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Carga';
  inherited;
  Self.Height := 600;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMCarga.fdqryLISTA_CARGA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrCarga, frmFtrCarga);
  //Abrir a Query que apresenta os dados no GRID
  UClassCarga.FecharQueryLista;
  UClassCarga.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TfrmMovCarga.GerarRelatorio;
begin
//  try
//    DMCarga.frxCarregamento.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
//    DMCarga.frxCarregamento.ShowReport();
//  except
//    on E: Exception do
//    begin
//      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
//    end;
//  end;
end;

procedure TfrmMovCarga.ImprimirCarregamento1Click(Sender: TObject);
begin
  inherited;
  UClassCarga.ImprimirCarregamentoCarga(0, DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
end;

procedure TfrmMovCarga.ImprimirEtiqueta;
var
  vTmEtq: Integer;
  procedure IncrementaLinha();
  begin
    if (vLinha = 9) then
    begin
      //rdprntEtiquetaCarga.Novapagina;
    end
    else
      vLinha := vLinha + 1;
  end;
begin
//  //Pode começar a imprimir
//  rdprntEtiquetaCarga.Abrir;
//  try
//    vLinha  := 1;
//    DMPedidoVenda.fdmEtiquetas.First;
//    while not(DMPedidoVenda.fdmEtiquetas.Eof) do
//   begin
//
//      //Linha 1
//      rdprntEtiquetaCarga.ImpF(vLinha, 01, 'Empresa.: ' + TGlobal.GetInstance.EmpRazao_social, []);
//      IncrementaLinha();
//
//      rdprntEtiquetaCarga.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 2
//
//      rdprntEtiquetaCarga.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString, []);
//      IncrementaLinha();
//
//      //Linha 3
//
//      rdprntEtiquetaCarga.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString, []);
//      IncrementaLinha();
//
//      rdprntEtiquetaCarga.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 4
//      rdprntEtiquetaCarga.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString, []);
//      IncrementaLinha();
//
//      rdprntEtiquetaCarga.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      //Linha 5
//      rdprntEtiquetaCarga.ImpF(vLinha, 01, DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString, []);
//      IncrementaLinha();
//
//      //Espaço
//      rdprntEtiquetaCarga.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      rdprntEtiquetaCarga.Imp(vLinha, 01, '     ');
//      IncrementaLinha();
//
//      DMPedidoVenda.fdmEtiquetas.Next;
//    end;
//  finally
//    rdprntEtiquetaCarga.Fechar;
//  end;
end;

procedure TfrmMovCarga.ImprimirEtiqueta1Click(Sender: TObject);
begin
  inherited;
  ImprimirEtiquetaCarga(0, DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
end;

procedure TfrmMovCarga.ImprimirEtiquetaA4;
begin
  try
    DMPedidoVenda.fdmEtiquetas.Refresh;

    if (DMPedidoVenda.fdqryEtiquetasGrade.RecordCount > 0) then
    begin
      // Abro o arquivo para impressão
      DMPedidoVenda.frxEtiquetaA4.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);

      if FileExists(TGlobal.GetInstance.EmpnGeralLogo) then
        DMPedidoVenda.frxEtiquetaA4.variables['vLogoMarca'] := QuotedStr(Trim(TGlobal.GetInstance.EmpnGeralLogo));

      DMPedidoVenda.frxEtiquetaA4.PrepareReport();
      DMPedidoVenda.frxEtiquetaA4.ShowReport();
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;

end;

procedure TfrmMovCarga.ImprimirEtiquetaA41Click(Sender: TObject);
begin
  inherited;
  ImprimirEtiquetaCargaA4(0, DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
end;

procedure TfrmMovCarga.ImprimirEtiquetaCarga(pPedido, pCarga: integer);
begin
  try
    //Abrir query
    UClassCarga.AbrirQueryPedidoVendaEtiquetasCarga(pPedido, pCarga);

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.RecordCount > 0) then
    begin
      PreparaEtiqueta;
      ImprimirEtiqueta;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovCarga.ImprimirEtiquetaCargaA4(pPedido, pCarga: integer);
begin
  try
    //Abrir query
    UClassCarga.AbrirQueryPedidoVendaEtiquetasCargaA4(pPedido, pCarga);

    if (DMPedidoVenda.fdqryEtiquetasGrade.RecordCount > 0) then
    begin
      PreparaEtiquetaA4;
      ImprimirEtiquetaA4;
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);

    DMPedidoVenda.fdqryEtiquetasGrade.close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovCarga.ImprimirPedidos1Click(Sender: TObject);
begin
  inherited;
  UClassCarga.ImprimirPedidosCarga(0, DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
end;

procedure TfrmMovCarga.ImprimirRomaneio1Click(Sender: TObject);
begin
  inherited;
  UClassCarga.ImprimirRomaneioCarga(0, DMCarga.fdqryLISTA_CARGACARG_ID.AsInteger);
end;

procedure TfrmMovCarga.IncluirTabelaEtiquetaCarga(pOrdem: integer);
begin
  DMPedidoVenda.fdmEtiquetas.Insert;
    DMPedidoVenda.fdqryEtiquetasETQ_CLIENTE.AsString := DMPedidoVenda.fdqryEtiquetasGradeCLI_RSOCIAL_NOME.AsString;

    if (DMPedidoVenda.fdqryEtiquetasGradePEVI_UTILIZAR_GRADE.AsString = 'S') then
      DMPedidoVenda.fdqryEtiquetasETQ_PRODUTO.AsString := DMPedidoVenda.fdqryEtiquetasGradePEVI_PRODUTO.AsString +
                                                          ' ' +
                                                          DMPedidoVenda.fdqryEtiquetasGradePEVI_DESCRICAO.AsString +
                                                          ' - ' +
                                                          DMPedidoVenda.fdqryEtiquetasGradeGRA_DESCRICAO.AsString
    else
      DMPedidoVenda.fdqryEtiquetasETQ_PRODUTO.AsString := DMPedidoVenda.fdqryEtiquetasGradePEVI_DESCRICAO.AsString;

    DMPedidoVenda.fdqryEtiquetasETQ_VOLUME_DESCRICAO.AsString := DMPedidoVenda.fdqryEtiquetasGradePRDC_MATERIA_PRIMA.AsString +
                                                                 ' ' +
                                                                 DMPedidoVenda.fdqryEtiquetasGradePRD_DESCRICAO.AsString;

    DMPedidoVenda.fdqryEtiquetasETQ_PEDIDO.AsString := DMPedidoVenda.fdqryEtiquetasGradePEV_ID.AsString;

    DMPedidoVenda.fdqryEtiquetasETQ_VOLUME.AsString := FormatFloat('00', pOrdem) +
                                                       '/' +
                                                       FormatFloat('00', DMPedidoVenda.fdqryEtiquetasGradePEVI_VOLUME.AsInteger);

    DMPedidoVenda.fdqryEtiquetasETQ_CARGA.AsString := DMPedidoVenda.fdqryEtiquetasGradePEV_CARGA.AsString;
    DMPedidoVenda.fdqryEtiquetasETQ_COR_ACABAMENTO.AsString := DMPedidoVenda.fdqryEtiquetasGradeGRA_DESCRICAO.AsString;
    DMPedidoVenda.fdqryEtiquetasETQ_SEQUENCIA.AsString := DMPedidoVenda.fdqryEtiquetasGradePEV_CARGA_ORDEM.AsString;
  DMPedidoVenda.fdmEtiquetas.Post;
end;

procedure TfrmMovCarga.PreparaEtiquetaA4;
var
  i, y, x, z: Integer;
  vQtdeEtiqueta, vQtdeQuantidade, vQtdeComposicao, vQtdeGradeSemComposicao: Integer;
  vQuebraAtual, vQuebraAnterior: string;
  vQuebraMatAtual, vQuebraMatAnterior: string;
begin
  i := 0;
  y := 0;
  x := 0;
  z := 0;
  vQtdeEtiqueta := 0;
  vQtdeQuantidade := 0;
  vQtdeComposicao := 0;
  vQtdeGradeSemComposicao := 0;
  vQuebraAtual := EmptyStr;
  vQuebraAnterior := EmptyStr;

  DMPedidoVenda.fdmEtiquetas.Close;
  DMPedidoVenda.fdmEtiquetas.Open;
  DMPedidoVenda.fdmEtiquetas.EmptyDataSet;
  DMPedidoVenda.fdqryEtiquetasGrade.First;

  while not(DMPedidoVenda.fdqryEtiquetasGrade.Eof) do
  begin
    vQuebraAtual := DMPedidoVenda.fdqryEtiquetasGradePEV_ID.AsString + '-' +
                    DMPedidoVenda.fdqryEtiquetasGradePEVI_PRODUTO.AsString + '-' +
                    DMPedidoVenda.fdqryEtiquetasGradePEVG_GRADE.AsString;

    vQuebraMatAtual := DMPedidoVenda.fdqryEtiquetasGradePRDC_MATERIA_PRIMA.AsString;

    if (vQuebraAtual = vQuebraAnterior) then
    begin
      if (vQuebraMatAtual <> vQuebraMatAnterior)  then
        i := i + 1
      else
        i := 1;
    end
    else
      i := 1;

    vQtdeQuantidade := DMPedidoVenda.fdqryEtiquetasGradePEVG_QUANTIDADE.AsInteger;

    x := i;

    if (vQtdeQuantidade > 0) then
    begin
      //Repetir quantidade
      For y := 1 to vQtdeQuantidade do
      begin

        i := x;

        vQtdeComposicao := DMPedidoVenda.fdqryEtiquetasGradeQTDE_COMPOSICAO.AsInteger;

        if (vQtdeComposicao > 0) then // Quando tem composição
        begin
          For z := 1 to vQtdeComposicao do
          begin

            if (z > 1) then
              i := i + 1;
            // Incluo os registros na tabela temporária
            IncluirTabelaEtiquetaCarga(i);
          end;
        end
        else
          // Incluo os registros na tabela temporária
          IncluirTabelaEtiquetaCarga(i);
      end;
    end
    else
    begin // Se não houver grade, mas, tem composicao

      vQtdeGradeSemComposicao := DMPedidoVenda.fdqryEtiquetasGradePEVI_QUANTIDADE.AsInteger;

      x := i;

      if (vQtdeGradeSemComposicao > 0) then
      begin

        For y := 1 to vQtdeGradeSemComposicao do
        begin

          i := x;

          vQtdeComposicao := DMPedidoVenda.fdqryEtiquetasGradeQTDE_COMPOSICAO.AsInteger;

          if (vQtdeComposicao > 0) then // Quando tem composição
          begin
            For z := 1 to vQtdeComposicao do
            begin

              if (z > 1) then
                i := i + 1;
              // Incluo os registros na tabela temporária
              IncluirTabelaEtiquetaCarga(i);
            end;
          end
          else
          begin
            // Incluo os registros na tabela temporária
            IncluirTabelaEtiquetaCarga(i);
          end;

        end;

      end;

    end;

    vQuebraAnterior := DMPedidoVenda.fdqryEtiquetasGradePEV_ID.AsString + '-' +
                       DMPedidoVenda.fdqryEtiquetasGradePEVI_PRODUTO.AsString + '-' +
                       DMPedidoVenda.fdqryEtiquetasGradePEVG_GRADE.AsString;

    vQuebraMatAnterior := DMPedidoVenda.fdqryEtiquetasGradePRDC_MATERIA_PRIMA.AsString;

    DMPedidoVenda.fdqryEtiquetasGrade.Next;
  end;

  DMPedidoVenda.fdmEtiquetas.Refresh;
end;

procedure TfrmMovCarga.PreparaEtiqueta;
var
  vQtdeEtiqueta, i: Integer;
  vPedido: string;
begin
  vQtdeEtiqueta := 0;
  i := 0;
  DMPedidoVenda.fdmEtiquetas.Close;
  DMPedidoVenda.fdmEtiquetas.Open;
  DMPedidoVenda.fdmEtiquetas.EmptyDataSet;

  DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.First;

  while not(DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Eof) do
  begin

    vQtdeEtiqueta := DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsInteger;

    if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger > 0) then
      vPedido := 'Nota Fiscal: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEV_NOTA_FISCAL.AsInteger)
    else
      vPedido := 'Pedido: ' + FormatFloat('000000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_PEDIDO_VENDA.AsInteger);

    //for i := 1 to vQtdeEtiqueta do
    For i := 1 to vQtdeEtiqueta do
    begin
      DMPedidoVenda.fdmEtiquetas.Insert;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha01.AsString := 'Cliente: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCLI_RSOCIAL_NOME.AsString;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha02.AsString := 'Cidade.: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasCID_NOME.AsString +
                                                              ' - ' +
                                                              DMPedidoVenda.fdqryRelPedidoVendaEtiquetasEST_SIGLA.AsString;
        DMPedidoVenda.fdqryEtiquetasCol01_Linha03.AsString := 'Produto.: ' + DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPRD_DESCRICAO.AsString;

        if (DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME.AsInteger > 0) then
        begin
          DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := FormatFloat('000', i) +
                                                                '/' +
                                                                FormatFloat('000', DMPedidoVenda.fdqryRelPedidoVendaEtiquetasPEVI_VOLUME_ITEM.AsFloat) +
                                                                StringOfChar(' ', 20) +
                                                                vPedido;
        end
        else
        begin
          DMPedidoVenda.fdqryEtiquetasCol01_Linha04.AsString := '001/001' +
                                                                StringOfChar(' ', 10) +
                                                                vPedido;
        end;

      DMPedidoVenda.fdmEtiquetas.Post;

    end;

    DMPedidoVenda.fdqryRelPedidoVendaEtiquetas.Next;
  end;
end;


procedure TfrmMovCarga.rdprntEtiquetaCargaNewPage(Sender: TObject;
  Pagina: Integer);
begin
  vLinha := 0;
end;

end.
