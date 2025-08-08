unit UMovCascalhoMovimento;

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
  TFrmMovCascalhoMovimento = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1CASMOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CASMOV_NUMERO_CONTROLE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CASMOV_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CASMOV_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CASMOV_OBRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OBR_ENDERECO: TcxGridDBColumn;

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
  FrmMovCascalhoMovimento: TFrmMovCascalhoMovimento;

implementation

{$R *.dfm}

uses UDMCascalhoMovimento, UClassCascalhoMovimento, UManCascalhoMovimento,
  UClassRegistroUtilizado;

{ TFrmMovCascalhoMovimento }

procedure TFrmMovCascalhoMovimento.AbrirFormularioManutencao;
begin
  if (DMCascalhoMovimento.fdqryLISTA_CascalhoMovimento.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMCascalhoMovimento.fdqryLISTA_CASCALHOMovimentoCASMOV_ID.AsInteger;
    FrmManCascalhoMovimento := TFrmManCascalhoMovimento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManCascalhoMovimento.ShowModal;
  finally
    FrmManCascalhoMovimento.Release;
  end;
  DMCascalhoMovimento.fdqryLISTA_CascalhoMovimento.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovCascalhoMovimento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovCascalhoMovimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovCascalhoMovimento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovCascalhoMovimento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovCascalhoMovimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCascalhoMovimento.FecharQueryLista();
  frmMovCascalhoMovimento.Release;
  frmMovCascalhoMovimento := nil;
end;

procedure TFrmMovCascalhoMovimento.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Cascalho_Movimento';
  inherited;
  Self.Height := 645;
  Self.Width := 970;
  // Guarda Sql Query
  SqlPadrao := DMCascalhoMovimento.fdqryLISTA_CascalhoMovimento.SQL.Text;

  UClassCascalhoMovimento.FecharQueryLista;
  UClassCascalhoMovimento.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
