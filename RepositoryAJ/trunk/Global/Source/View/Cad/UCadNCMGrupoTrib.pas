unit UCadNCMGrupoTrib;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadNCMGrupoTrib = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1NCMG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NCMG_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NCMG_NCM: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadNCMGrupoTrib: TFrmCadNCMGrupoTrib;

implementation

{$R *.dfm}

uses UDMNCMGrupo, UClassNCMGrupo, UManNCMGrupo;

procedure TFrmCadNCMGrupoTrib.AbrirFormularioManutencao;
begin
  if (DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIBNCMG_ID.AsInteger;
    FrmManNCMGrupo := TFrmManNCMGrupo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNCMGrupo.ShowModal;
  finally
    FrmManNCMGrupo.Release;
  end;
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadNCMGrupoTrib.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNCMGrupoTrib.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNCMGrupoTrib.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNCMGrupoTrib.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadNCMGrupoTrib.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassNCMGrupo.FecharQueryLista();
  DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.SQL.Text := SqlPadrao;
  FrmCadNCMGrupoTrib.Release;
  FrmCadNCMGrupoTrib := nil;
end;

procedure TFrmCadNCMGrupoTrib.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Grupo_Tributos';
  inherited;
  Self.Height := 600;
  Self.Width := 800;
  // Guarda Sql Query
  SqlPadrao := DMNCMGrupo.fdqryLISTA_NCM_GRUPO_TRIB.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassNCMGrupo.FecharQueryLista;
  UClassNCMGrupo.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
