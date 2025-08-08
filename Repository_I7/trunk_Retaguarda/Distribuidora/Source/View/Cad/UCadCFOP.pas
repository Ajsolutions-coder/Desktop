unit UCadCFOP;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxImageComboBox,
  cxGridCustomTableView, cxGridTableView, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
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
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadCFOP = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CFOP_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFOP_ENTRADA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFOP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFOP_GRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFOPG_DESCRICAO: TcxGridDBColumn;
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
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
  FrmCadCFOP: TFrmCadCFOP;

implementation

{$R *.dfm}

uses UDMCfop, UManCFOP, UClassCFOP;

{ TFrmCadCFOP }

procedure TFrmCadCFOP.AbrirFormularioManutencao;
begin
  if (DMCFOP.fdqryLISTA_CFOP.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMCFOP.fdqryLISTA_CFOPCFOP_CODIGO.AsString;
    FrmManCFOP := TFrmManCFOP.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManCFOP.ShowModal;
  finally
    FrmManCFOP.Release;
  end;
  DMCFOP.fdqryLISTA_CFOP.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadCFOP.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCFOP.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCFOP.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCFOP.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadCFOP.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadCFOP.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'cfop_descricao';
    1: vCampo := 'cfop_codigo';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassCFOP.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadCFOP.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassCFOP.FecharQueryLista();
  DMCFOP.fdqryLISTA_CFOP.SQL.Text := SqlPadrao;
  FrmCadCFOP.Release;
  FrmCadCFOP := nil;
end;

procedure TFrmCadCFOP.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_CFOP';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMCFOP.fdqryLISTA_CFOP.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassCFOP.FecharQueryLista;
  UClassCFOP.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
