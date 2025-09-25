unit UCadImpressora;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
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
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.ExtCtrls,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxTextEdit, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, cxButtons,
  cxImageComboBox, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, dxDateRanges,
  dxBarBuiltInMenu, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxScrollbarAnnotations, System.ImageList, Vcl.ImgList, cxImageList,
  cxProgressBar, Vcl.Buttons, dxPScxPivotGridLnk, cxCheckBox;

type
  TFrmCadImpressora = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1IMP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_CAMINHO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_STATUS: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    Action3: TAction;
    act3: TAction;
    procedure Action3Execute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure ImpressoporEmail1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadImpressora: TFrmCadImpressora;

implementation

{$R *.dfm}

uses UDMImpressora, UDMBase, UClassGlobal, UClassImpressoras, UManImpressora;

procedure TFrmCadImpressora.AbrirManutencao;
begin
  if (DMImpressora.fdqryLISTA_IMPRESSORA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMImpressora.fdqryLISTA_IMPRESSORAIMP_ID.AsInteger;
    FrmManImpressora := TFrmManImpressora.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManImpressora.ShowModal;
  finally
    FrmManImpressora.Release;
  end;
  if DMImpressora.fdqryLISTA_IMPRESSORA.Active then
     DMImpressora.fdqryLISTA_IMPRESSORA.Refresh;
end;

procedure TFrmCadImpressora.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadImpressora.Action3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadImpressora.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadImpressora.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadImpressora.btnImprimirClick(Sender: TObject);
begin
  inherited;
//  AbrirImpressao(DMImpressora.fdqryLISTA_IMPRESSORAIMP_ID.AsInteger);
end;

procedure TFrmCadImpressora.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadImpressora.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadImpressora.FormDestroy(Sender: TObject);
begin
  inherited;
  UClassImpressoras.FecharQueryLista();
  DMImpressora.fdqryLISTA_IMPRESSORA.SQL.Text := SqlPadrao;
end;

procedure TFrmCadImpressora.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Impressora';
  SqlPadrao := DMImpressora.fdqryLISTA_IMPRESSORA.SQL.Text;
  //vMostrarPDVOFF := true;
  inherited;
  // Abrir a Query que apresenta os dados no GRID
  UClassImpressoras.FecharQueryLista;
  UClassImpressoras.AbrirQueryLista();
end;

procedure TFrmCadImpressora.ImpressoporEmail1Click(Sender: TObject);
begin
  inherited;
  //EnviarEmailImpressao(DMImpressora.fdqryLISTA_IMPRESSORAIMP_ID.AsInteger);
end;

end.
