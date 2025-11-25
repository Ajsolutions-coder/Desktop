unit UMovObras;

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
  TfrmMovObras = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1OBR_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OBR_CONTATO01: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OBR_CONTATO02: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OBR_ENDERECO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OBR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1Column1: TcxGridDBColumn;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovObras: TfrmMovObras;

implementation

{$R *.dfm}

uses UClassObras, UDMObras, UManObras;

{ TfrmMovObras }

procedure TfrmMovObras.AbrirFormularioManutencao;
begin
if (DMObras.fdqryLISTA_OBRAS.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMObras.fdqryLISTA_OBRASOBR_ID.AsInteger;
    FrmManObras := TFrmManObras.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManObras.ShowModal;
  finally
    FrmManObras.Release;
  end;
  DMObras.fdqryLISTA_OBRAS.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovObras.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovObras.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovObras.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovObras.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovObras.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassObras.FecharQueryLista();
  frmMovObras.Release;
  frmMovObras := nil;
end;

procedure TfrmMovObras.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Obras';
  inherited;
  Self.Height := 645;
  Self.Width := 970;
  // Guarda Sql Query
  SqlPadrao := DMObras.fdqryLISTA_OBRAS.SQL.Text;
  UClassObras.FecharQueryLista;
  UClassObras.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
