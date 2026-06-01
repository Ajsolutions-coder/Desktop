unit UMovBorderoDeposito;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao,
  Data.DB, Vcl.StdCtrls, cxGridDBTableView,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Winapi.Windows,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovBorderoDeposito = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1BDD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDD_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDD_BANCO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDD_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDD_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDD_QUANTIDADE_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDD_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDD_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    ilBorderoDepositado: TImageList;
    btnDesconto: TBitBtn;
    cxgrdbclmnCadastroDBTableView1BDD_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDD_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDD_VALOR_DINHEIRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDD_CAIXA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDD_VALOR_DEPOSITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDD_VALOR_TOTAL: TcxGridDBColumn;
    lblAberto: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnDescontoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAlterarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure GerarRelatorio();
  public
    { Public declarations }
  end;

var
  FrmMovBorderoDeposito: TFrmMovBorderoDeposito;

implementation

{$R *.dfm}

uses UDMBorderoDeposito, UFtrBorderoDeposito, UClassBorderoDeposito,
  UManBorderoDeposito, UClassGlobal;

procedure TFrmMovBorderoDeposito.AbrirFormularioManutencao;
begin
  if (DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITOBDD_ID.AsInteger;
    FrmManBorderoDeposito := TFrmManBorderoDeposito.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoDeposito.ShowModal;
  finally
    FrmManBorderoDeposito.Release;
  end;
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoDeposito.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoDeposito.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoDeposito.btnDescontoClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'D';
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoDeposito.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoDeposito.ShowModal;
end;

procedure TFrmMovBorderoDeposito.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassBorderoDeposito.AbrirQueryRelatorioBorderoDeposito(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITOBDD_ID.AsInteger);
      //Gerar Relatório
      GerarRelatorio;
    finally
      UClassBorderoDeposito.FecharQueryRelatorioBorderoDeposito;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBorderoDeposito.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoDeposito.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoDeposito.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnAlterar.Enabled  := (Permissao.pAlterar = 'S') and (DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITOBDD_STATUS.AsString = 'D');
  btnCancelar.Enabled := (Permissao.pCancelar = 'S') and (DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITOBDD_STATUS.AsString <> 'C');
  btnDesconto.Enabled := (Permissao.pAlterar = 'S') and (DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITOBDD_STATUS.AsString = 'A')
                          and (DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITOBDD_VALOR_CHEQUE.AsCurrency > 0)
                          and not(DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITOBDD_VALOR_DESCONTO.AsCurrency > 0);
end;

procedure TFrmMovBorderoDeposito.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoDeposito.FecharQueryLista();
  DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrBorderoDeposito);
  FrmMovBorderoDeposito.Release;
  FrmMovBorderoDeposito := nil;
end;

procedure TFrmMovBorderoDeposito.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F7) and (btnDesconto.Enabled) then
  begin
    btnDesconto.Click;
  end;
end;

procedure TFrmMovBorderoDeposito.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Bordero_Deposito';
  inherited;
  Self.Height := 600;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoDeposito, FrmFtrBorderoDeposito);
  // Abrir a Query que apresenta os dados no GRID
  UClassBorderoDeposito.FecharQueryLista;
  UClassBorderoDeposito.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovBorderoDeposito.GerarRelatorio;
begin
  DMBorderoDeposito.frxrprtRELATORIO_BORDERO_DEPOSITO.variables['vTituloRelatorio'] := QuotedStr('Listagem Borderô Depósito');
  DMBorderoDeposito.frxrprtRELATORIO_BORDERO_DEPOSITO.variables['vDescFiltros']     := QuotedStr('Borderô número: ' + DMBorderoDeposito.fdqryLISTA_BORDERO_DEPOSITOBDD_ID.AsString);
  DMBorderoDeposito.frxrprtRELATORIO_BORDERO_DEPOSITO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  DMBorderoDeposito.frxrprtRELATORIO_BORDERO_DEPOSITO.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
  DMBorderoDeposito.frxrprtRELATORIO_BORDERO_DEPOSITO.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                                       '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                                       '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
  DMBorderoDeposito.frxrprtRELATORIO_BORDERO_DEPOSITO.ShowReport();
end;

end.
