unit MovSintegra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, Vcl.Menus,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons;

type
  TFrmMovSintegra = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1SIN_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_DT_GERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_DT_FIM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIN_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovSintegra: TFrmMovSintegra;

implementation

{$R *.dfm}

uses UDMSintegra, UManSintegra, UClassSintegra;

{ TFrmMovSintegra }

procedure TFrmMovSintegra.AbrirFormularioManutencao;
begin
  if (DMSintegra.fdqryLISTA_SINTEGRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMSintegra.fdqryLISTA_SINTEGRASIN_MES.AsInteger;
    ParametroAbertura.pInteger02 := DMSintegra.fdqryLISTA_SINTEGRASIN_ANO.AsInteger;
    FrmManSintegra := TFrmManSintegra.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManSintegra.ShowModal;
  finally
    FrmManSintegra.Release;
  end;
  DMSintegra.fdqryLISTA_SINTEGRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovSintegra.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSintegra.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSintegra.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSintegra.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSintegra.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassSintegra.FecharQueryLista();
  FrmMovSintegra.Release;
  FrmMovSintegra := nil;
end;

procedure TFrmMovSintegra.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Sintegra';
  inherited;
  Self.Height := 500;
  Self.Width := 815;
  // Guarda Sql Query
  SqlPadrao := DMSintegra.fdqryLISTA_SINTEGRA.SQL.Text;
  UClassSintegra.FecharQueryLista;
  UClassSintegra.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
