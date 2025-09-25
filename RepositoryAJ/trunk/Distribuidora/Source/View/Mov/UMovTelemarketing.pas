unit UMovTelemarketing;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TFrmMovTelemarketing = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1TMK_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TMK_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TMK_HORA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TMK_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TMK_OBSERVACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TMK_MENSAGEM_ALERTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirImpressaoSuporteTecnico();
  public
    { Public declarations }
  end;

var
  FrmMovTelemarketing: TFrmMovTelemarketing;

implementation

{$R *.dfm}

uses UDMTelemarketing, UClassRegistroUtilizado, UManTelemarketing,
  UClassTelemarketing;

procedure TFrmMovTelemarketing.AbrirFormularioManutencao;
begin
  if (DMTelemarketing.fdqryLISTA_TELEMARKETING.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'TELEMARKETING', DMTelemarketing.fdqryLISTA_TELEMARKETINGTMK_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('TELEMARKETING', DMTelemarketing.fdqryLISTA_TELEMARKETINGTMK_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMTelemarketing.fdqryLISTA_TELEMARKETINGTMK_ID.AsInteger;
    FrmManTelemarketing := TFrmManTelemarketing.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManTelemarketing.ShowModal;
  finally
    FrmManTelemarketing.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('TELEMARKETING', DMTelemarketing.fdqryLISTA_TELEMARKETINGTMK_ID.AsString);
  end;
  DMTelemarketing.fdqryLISTA_TELEMARKETING.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovTelemarketing.AbrirImpressaoSuporteTecnico;
begin
//  try
//    Application.CreateForm(TfrmRelImpressaoSuporteTecnico, frmRelImpressaoSuporteTecnico);
//    frmRelImpressaoSuporteTecnico.ShowModal;
//  finally
//    FreeAndNil(frmRelImpressaoSuporteTecnico);
//  end;
end;

procedure TFrmMovTelemarketing.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTelemarketing.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTelemarketing.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTelemarketing.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  //FrmFtrSuporteTecnico.ShowModal;
end;

procedure TFrmMovTelemarketing.btnImprimirClick(Sender: TObject);
begin
//  inherited;
//  try
//    UClassTelemarketing.AbrirQueryListaConfig;
//    if (DMTelemarketing.fdqryLISTA_SUPORTE_CONFIG.RecordCount > 0) then
//    begin
//      if (DMTelemarketing.fdqryLISTA_SUPORTE_CONFIGSTC_IMPRESSAO.AsString = 'R') then
//        AbrirImpressaoSuporteTecnico()
//      else
//        UClassTelemarketing.GerarRelatorio(DMTelemarketing.fdqryLISTA_TELEMARKETINGTMK_ID.AsInteger, False);
//    end
//    else
//      raise Exception.Create('Impressão não configurada. Configure e tente novamente.');
//  finally
//    UClassTelemarketing.FecharRelChamadoSuporte;
//  end;
end;

procedure TFrmMovTelemarketing.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTelemarketing.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTelemarketing.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassTelemarketing.FecharQueryLista();
  //UClassTelemarketing.FecharRelChamadoSuporte();
  DMTelemarketing.fdqryLISTA_TELEMARKETING.SQL.Text := SqlPadrao;
  //FreeAndNil(FrmFtrSuporteTecnico);
  FrmMovTelemarketing.Release;
  FrmMovTelemarketing := nil;
end;

procedure TFrmMovTelemarketing.FormShow(Sender: TObject);
begin
  vAction:='act_Telemarketing';
  inherited;
  Self.Height := 545;
  Self.Width := 1165;
  // Guarda Sql Query
  SqlPadrao := DMTelemarketing.fdqryLISTA_TELEMARKETING.SQL.Text;
  // Criar tela de filtro
  //Application.CreateForm(TFrmFtrSuporteTecnico, FrmFtrSuporteTecnico);
  // Abrir a Query que apresenta os dados no GRID
  UClassTelemarketing.FecharQueryLista;
  UClassTelemarketing.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
