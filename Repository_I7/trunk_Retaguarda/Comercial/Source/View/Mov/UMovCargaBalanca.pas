unit UMovCargaBalanca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  System.ImageList, Vcl.ImgList, cxButtons;

type
  TFrmMovCargaBalanca = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1CBAL_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBAL_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBAL_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBAL_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBAL_CAMINHO_ARQUIVO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBAL_MODELO_BALANCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovCargaBalanca: TFrmMovCargaBalanca;

implementation

{$R *.dfm}

uses UDMCargaBalanca, UClassCargaBalanca, UManCargaBalanca;

procedure TFrmMovCargaBalanca.AbrirFormularioManutencao;
begin
  if (DMCargaBalanca.fdqryLISTA_PROD_CARGA_BALANCA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMCargaBalanca.fdqryLISTA_PROD_CARGA_BALANCACBAL_ID.AsInteger;
    FrmManCargaBalanca := TFrmManCargaBalanca.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManCargaBalanca.ShowModal;
  finally
    FrmManCargaBalanca.Release;
  end;
  DMCargaBalanca.fdqryLISTA_PROD_CARGA_BALANCA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovCargaBalanca.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovCargaBalanca.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovCargaBalanca.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCargaBalanca.FecharQueryLista();
  FrmMovCargaBalanca.Release;
  FrmMovCargaBalanca := nil;
end;

procedure TFrmMovCargaBalanca.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Carga_Balanca';
  inherited;
  Self.Height := 560;
  Self.Width := 1000;
  // Guarda Sql Query
  SqlPadrao := DMCargaBalanca.fdqryLISTA_PROD_CARGA_BALANCA.SQL.Text;
  UClassCargaBalanca.FecharQueryLista;
  UClassCargaBalanca.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
