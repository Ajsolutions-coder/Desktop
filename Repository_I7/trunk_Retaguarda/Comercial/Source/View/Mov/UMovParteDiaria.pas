unit UMovParteDiaria;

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
  TFrmMovParteDiaria = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1PTD_NR_CONTROLE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_OBRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_VEICULO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VEI_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_TRANSPORTADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_DATA_BAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_HORA_BAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PTD_STATUS: TcxGridDBColumn;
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
  FrmMovParteDiaria: TFrmMovParteDiaria;

implementation

{$R *.dfm}

uses UDMParteDiaria, UClassParteDiaria, UManParteDiaria;

procedure TFrmMovParteDiaria.AbrirFormularioManutencao;
begin
  if (DMParteDiaria.fdqryLISTA_ParteDiaria.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMParteDiaria.fdqryLISTA_ParteDiariaPTD_ID.AsInteger;
    FrmManParteDiaria := TFrmManParteDiaria.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManParteDiaria.ShowModal;
  finally
    FrmManParteDiaria.Release;
  end;
  DMParteDiaria.fdqryLISTA_ParteDiaria.Refresh;
  cxgrdCadastro.SetFocus;
end;


procedure TFrmMovParteDiaria.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovParteDiaria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovParteDiaria.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovParteDiaria.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovParteDiaria.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassParteDiaria.FecharQueryLista();
  frmMovParteDiaria.Release;
  frmMovParteDiaria := nil;
end;

procedure TFrmMovParteDiaria.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Cascalho_Movimento';
  inherited;
  Self.Height := 645;
  Self.Width := 970;
  // Guarda Sql Query
  SqlPadrao := DMParteDiaria.fdqryLISTA_ParteDiaria.SQL.Text;

  UClassParteDiaria.FecharQueryLista;
  UClassParteDiaria.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;


end.
