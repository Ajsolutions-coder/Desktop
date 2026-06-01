unit UMovConhecimentoTransporte;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  cxButtons, cxCheckBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, JvBaseDlg,
  JvSelectDirectory, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovConhecimentoTransporte = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1CTE_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MODALIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_REMETENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_IND_TOMADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TOMARDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_IND_LOTACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TIPO_SERV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RETIRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CFOP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_NAT_OP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_EXPEDIDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RECEBEDOR: TcxGridDBColumn;
    lblAberto: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    Image1: TImage;
    Label5: TLabel;
    Image2: TImage;
    img1: TImage;
    lbl1: TLabel;
    btnImportar: TBitBtn;
    cxgrdCadastroDBTableView1CTE_EMITIR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VEICULO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RNTRC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_BC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_RED_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CRED_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CRED_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_BC_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_INTER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_PARTILHA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DIFAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FCP_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FCP_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_PROD_PRED: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_OUT_CAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FORMA_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REM_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEST_NOME: TcxGridDBColumn;
    btnCTE: TcxButton;
    pmCTe: TPopupMenu;
    Transmitir: TMenuItem;
    Inutilizar: TMenuItem;
    cxgrdCadastroDBTableView1CTE_SELECIONADO: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    EnviarEmail1: TMenuItem;
    cxgrdCadastroDBTableView1CTE_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CARGA_ORDEM: TcxGridDBColumn;
    SalvarXML1: TMenuItem;
    jvsdPastaSalvarXml: TJvSelectDirectory;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnCTeClick(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure InutilizarClick(Sender: TObject);
    procedure TransmitirClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure EnviarEmail1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirClick(Sender: TObject);
    procedure SalvarXML1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovConhecimentoTransporte: TFrmMovConhecimentoTransporte;

implementation

{$R *.dfm}

uses UDMConhecimentoTransporte, UFtrConhecimentoTransp,
  UClassConhecimentoTransp, UManConhecimentoTransp, UDMBase,
  UManConhecimentoTranspImpNFe, UManConhecimentoTranspInutilizado, UClassGlobal,
  UManConhecTranspEmail, UClassCTE;

procedure TFrmMovConhecimentoTransporte.AbrirFormularioManutencao;
begin
  if (DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID.AsInteger;
    FrmManConhecimentoTransp := TFrmManConhecimentoTransp.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManConhecimentoTransp.ShowModal;
  finally
    FrmManConhecimentoTransp.Release;
  end;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovConhecimentoTransporte.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovConhecimentoTransporte.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovConhecimentoTransporte.btnCTeClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'CTE';
  AbrirFormularioManutencao;
end;

procedure TFrmMovConhecimentoTransporte.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.AlterarSelecaoCTes('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovConhecimentoTransporte.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovConhecimentoTransporte.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrConhecimentoTransp.ShowModal;
end;

procedure TFrmMovConhecimentoTransporte.btnImportarClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManConhecimentoTranspImpNF, FrmManConhecimentoTranspImpNF);
  try
    if (FrmManConhecimentoTranspImpNF.ShowModal = mrOk) then
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
  finally
    FreeAndNil(FrmManConhecimentoTranspImpNF);
  end;
end;

procedure TFrmMovConhecimentoTransporte.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.VerificarSelecao;
    UClassConhecimentoTransp.AdicionarCTeSelecionadas;
    UClassCTE.ImprimeDacte();
    UClassCTe.LimparComponenteCTe;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovConhecimentoTransporte.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovConhecimentoTransporte.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.AlterarSelecaoCTes('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovConhecimentoTransporte.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovConhecimentoTransporte.EnviarEmail1Click(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.VerificarSelecao;
    Application.CreateForm(TFrmManConhecTranspEmail, FrmManConhecTranspEmail);
    try
      FrmManConhecTranspEmail.ShowModal;
    finally
      FreeAndNil(FrmManConhecTranspEmail);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovConhecimentoTransporte.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassConhecimentoTransp.DesmarcarTodosCTes(DMConhecimentoTransp.fdtrnsConhecimentoTransp);
  UClassConhecimentoTransp.FecharQueryLista();
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrConhecimentoTransp);
  FrmMovConhecimentoTransporte.Release;
  FrmMovConhecimentoTransporte := nil;
end;

procedure TFrmMovConhecimentoTransporte.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F7) and (btnImportar.Enabled) and (btnImportar.Visible) then
    btnImportar.Click;
end;

procedure TFrmMovConhecimentoTransporte.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Conhecimento_Transporte';
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  inherited;
  Self.Height := 600;
  Self.Width := 1200;
  // Guarda Sql Query
  SqlPadrao := DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrConhecimentoTransp, FrmFtrConhecimentoTransp);
  // Abrir a Query que apresenta os dados no GRID
  UClassConhecimentoTransp.FecharQueryLista;
  UClassConhecimentoTransp.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovConhecimentoTransporte.InutilizarClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManConhecimentoTranspInutilizado, FrmManConhecimentoTranspInutilizado);
  try
    FrmManConhecimentoTranspInutilizado.ShowModal;
  finally
    FreeAndNil(FrmManConhecimentoTranspInutilizado);
  end;
  DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
end;

procedure TFrmMovConhecimentoTransporte.SalvarXML1Click(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.VerificarSelecao;
    if (jvsdPastaSalvarXml.Execute) then
    begin
      UClassConhecimentoTransp.SalvarXmlCTeSelecionadas(jvsdPastaSalvarXml.Directory);
      MessageDlg('Xml''s salvos com sucesso!', mtInformation, [mbOk], 0);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovConhecimentoTransporte.TransmitirClick(Sender: TObject);
begin
  try
    UClassConhecimentoTransp.TransmitirCTeSelecionado(True);
    DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;


end.
