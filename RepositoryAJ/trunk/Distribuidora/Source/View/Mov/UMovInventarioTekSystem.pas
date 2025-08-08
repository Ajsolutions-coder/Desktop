unit UMovInventarioTekSystem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, System.ImageList, cxButtons, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TfrmMovInventarioTekSystem = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1ETS_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETS_DATA_INICIAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETS_DATA_GERACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETS_CAMINHO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ETS_TIPO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovInventarioTekSystem: TfrmMovInventarioTekSystem;

implementation

{$R *.dfm}

uses UDMInventarioTekSystem, UClassInventarioTekSystem, UClassRegistroUtilizado,
  UManInventarioTekSystem;

procedure TfrmMovInventarioTekSystem.AbrirFormularioManutencao;
begin
  if (DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'EXPORTAÇÃO INVENTÁRIO', DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TKETS_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('EXPORTAÇÃO INVENTÁRIO', DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TKETS_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TKETS_ID.AsInteger;
    frmManInventarioTekSystem := TfrmManInventarioTekSystem.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManInventarioTekSystem.ShowModal;
  finally
    frmManInventarioTekSystem.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('EXPORTAÇÃO INVENTÁRIO', DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TKETS_ID.AsString);
  end;
  DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.Refresh;
  DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovInventarioTekSystem.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovInventarioTekSystem.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovInventarioTekSystem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassInventarioTekSystem.FecharQueryLista();
  DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.SQL.Text := SqlPadrao;
  frmMovInventarioTekSystem.Release;
  frmMovInventarioTekSystem := nil;
end;

procedure TfrmMovInventarioTekSystem.FormShow(Sender: TObject);
begin
  vAction := 'act_Gerar_Inventario_Tek_System';
  inherited;
  Self.Height := 650;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMInventarioTekSystem.fdqryLISTA_INVENTARIO_TK.SQL.Text;
  // Criar tela de filtro
  //Application.CreateForm(TfrmFtrDevolucao, frmFtrDevolucao);
  // Abrir a Query que apresenta os dados no GRID
  UClassInventarioTekSystem.FecharQueryLista;
  UClassInventarioTekSystem.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
