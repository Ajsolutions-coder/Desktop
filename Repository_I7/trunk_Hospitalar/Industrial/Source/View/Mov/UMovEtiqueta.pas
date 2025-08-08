unit UMovEtiqueta;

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
  Vcl.Buttons, Vcl.ExtCtrls;

type
  TFrmMovEtiqueta = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1ETIQ_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETIQ_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETIQ_PONTOS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COST_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETIQ_EMISSAO: TcxGridDBColumn;
    btn1: TBitBtn;
    btn2: TBitBtn;
    Label2: TLabel;

    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);

    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnImprimirClick(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject); private
    { Private declarations }
     procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovEtiqueta: TFrmMovEtiqueta;

implementation

{$R *.dfm}

uses UDMEtiqueta, UManEtiqueta, UClassEtiqueta, UManEtiqCostureiro,
  URelEtiquetasCostureiros, UFrmGraficoEtiquetaCostureiro;

procedure TFrmMovEtiqueta.AbrirFormularioManutencao;
begin
  if (DMEtiqueta.fdqryLISTA_Etiqueta.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_ID.AsInteger;
    FrmManEtiqueta := TFrmManEtiqueta.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManEtiqueta.ShowModal;
  finally
    FrmManEtiqueta.Release;
  end;
  DMEtiqueta.fdqryLISTA_ETIQUETA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovEtiqueta.btn1Click(Sender: TObject);
begin
   FrmRelEtiquetasCostureiro := TFrmRelEtiquetasCostureiro.Create(Self);
   FrmRelEtiquetasCostureiro.Show;
   FrmRelEtiquetasCostureiro.WindowState := wsNormal;
end;

procedure TFrmMovEtiqueta.btn2Click(Sender: TObject);
begin
  inherited;
  FrmGraficoEtiquetaCostureiro := TFrmGraficoEtiquetaCostureiro.Create(Self);
  FrmGraficoEtiquetaCostureiro.Show;
  FrmGraficoEtiquetaCostureiro.WindowState := wsNormal;
end;

procedure TFrmMovEtiqueta.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovEtiqueta.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovEtiqueta.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_ID.AsInteger;
    ParametroAbertura.pString01  := DMEtiqueta.fdqryLISTA_ETIQUETAETIQ_IMPRESSAO.AsString;
    vAcaoManutencao := 'I';
    FrmManEtiqCostureiro := TFrmManEtiqCostureiro.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManEtiqCostureiro.ShowModal;
  finally
    FrmManEtiqCostureiro.Release;
  end;

end;

procedure TFrmMovEtiqueta.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovEtiqueta.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovEtiqueta.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassEtiqueta.FecharQueryLista();
  FrmMovEtiqueta.Release;
  FrmMovEtiqueta := nil;
end;

procedure TFrmMovEtiqueta.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Etq_Costureiro'; // 'act_Mov_Etiqueta';
  inherited;
  Self.Height := 545;
  Self.Width := 846;
  // Guarda Sql Query
  SqlPadrao := DMEtiqueta.fdqryLISTA_ETIQUETA.SQL.Text;
  UClassEtiqueta.FecharQueryLista;
  UClassEtiqueta.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
