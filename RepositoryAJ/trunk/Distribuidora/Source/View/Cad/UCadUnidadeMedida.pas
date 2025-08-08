unit UCadUnidadeMedida;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxMaskEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadUnidadeMedida = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1UN_SIGLA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1UN_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1UN_FRACIONADO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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
  FrmCadUnidadeMedida: TFrmCadUnidadeMedida;

implementation

{$R *.dfm}

uses UDMUnidadeMedida, UClassUnidadeMedida, UManUnidadeMedida;

procedure TFrmCadUnidadeMedida.AbrirFormularioManutencao;
begin
  if (DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDAUN_SIGLA.AsString;
    FrmManUnidadeMedida := TFrmManUnidadeMedida.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManUnidadeMedida.ShowModal;
  finally
    FrmManUnidadeMedida.Release;
  end;
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadUnidadeMedida.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadUnidadeMedida.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadUnidadeMedida.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadUnidadeMedida.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadUnidadeMedida.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassUnidadeMedida.FecharQueryLista();
  DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.SQL.Text := SqlPadrao;
end;

procedure TFrmCadUnidadeMedida.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Unidade_Medida';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMUnidadeMedida.fdqryLISTA_UNIDADE_MEDIDA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassUnidadeMedida.FecharQueryLista;
  UClassUnidadeMedida.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
