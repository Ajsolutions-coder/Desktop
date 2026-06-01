unit UCadSituacao;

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
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxTextEdit,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls,
  cxColorComboBox, UClassSituacao, UManSituacao, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  UDMBase, cxImageComboBox, cxCheckBox, dxDateRanges, dxBarBuiltInMenu,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxScrollbarAnnotations, dxSkinWXI, cxSchedulerStorage,
  cxSchedulerCustomControls, cxSchedulerDateNavigator, cxDateNavigator,
  JvExExtCtrls, JvExtComponent, JvRollOut, dxUIAClasses, System.ImageList,
  Vcl.ImgList, cxImageList, cxProgressBar, Vcl.Buttons;

type
  TFrmCadSituacao = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1SIT_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIT_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIT_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SIT_COR: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    Action3: TAction;
    act3: TAction;
    cxgrdCadastroDBTableView1SIT_PEDIDO_COMPRA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure Action3Execute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure ImpressoporEmail1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadSituacao: TFrmCadSituacao;

implementation

{$R *.dfm}

uses UDMSituacao, UClassGlobal;

procedure TFrmCadSituacao.AbrirManutencao;
begin
  try
    ParametroAbertura.pInteger01 := DMSituacao.fdqryLISTA_SITUACAOSIT_ID.AsInteger;
    FrmManSituacao := TFrmManSituacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManSituacao.ShowModal;
  finally
    FrmManSituacao.Release;
  end;
  if DMSituacao.fdqryLISTA_SITUACAO.Active then
     DMSituacao.fdqryLISTA_SITUACAO.Refresh;
end;

procedure TFrmCadSituacao.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadSituacao.Action3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmCadSituacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadSituacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadSituacao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSituacao.FiltrarQuery(MontarFiltroGrid, MontarOrderBy)
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmCadSituacao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  AbrirImpressao(DMSituacao.fdqryLISTA_SITUACAOSIT_ID.AsInteger);
end;

procedure TFrmCadSituacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadSituacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadSituacao.FormDestroy(Sender: TObject);
begin
  inherited;
  UClassSituacao.FecharQueryLista();
  DMSituacao.fdqryLISTA_SITUACAO.SQL.Text := SqlPadrao;
end;

procedure TFrmCadSituacao.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Situacao';
  inherited;
   // Guarda Sql Query
  SqlPadrao := DMSituacao.fdqryLISTA_SITUACAO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassSituacao.FecharQueryLista;
  UClassSituacao.AbrirQueryLista();
end;

procedure TFrmCadSituacao.ImpressoporEmail1Click(Sender: TObject);
begin
  inherited;
  EnviarEmailImpressao(DMSituacao.fdqryLISTA_SITUACAOSIT_ID.AsInteger);
end;

end.
