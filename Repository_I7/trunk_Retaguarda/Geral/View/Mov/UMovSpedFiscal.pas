unit UMovSpedFiscal;

interface

uses
  System.Classes, System.SysUtils,
  Vcl.Controls, Vcl.Forms, UMovPadrao,
  Data.DB, vcl.Dialogs, cxGridDBTableView, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGrid,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  System.ImageList, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons, cxCheckBox;

type
  TFrmMovSpedFiscal = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1SPF_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_DT_GERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_DT_FIM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPF_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    btnConfNFe: TBitBtn;
    cxgrdCadastroDBTableView1SPF_DT_INVENTARIO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1Column1: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1Column2: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovSpedFiscal: TFrmMovSpedFiscal;

implementation

{$R *.dfm}

uses UDMSpedFiscal, UClassSpedFiscal, UManSpedFiscal, UClassGlobal, UManConfiguraSpedFiscal;

procedure TFrmMovSpedFiscal.AbrirFormularioManutencao;
begin
  if (DMSpedFiscal.fdqryLISTA_SPED_FISCAL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMSpedFiscal.fdqryLISTA_SPED_FISCALSPF_ID.AsInteger;
    FrmManSpedFiscal := TFrmManSpedFiscal.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManSpedFiscal.ShowModal;
  finally
    FrmManSpedFiscal.Release;
  end;
  DMSpedFiscal.fdqryLISTA_SPED_FISCAL.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovSpedFiscal.btnAlterarClick(Sender: TObject);
begin
  inherited;
//  UClassSpedFiscal.CorrigirValorICMSCupomItem;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSpedFiscal.btnConfNFeClick(Sender: TObject);
var
  vAberturaConfig: TParametro;
begin
  inherited;
  UClassSpedFiscal.AbrirQuerySpedFiscalConfig();
  vAberturaConfig.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    if (DMSpedFiscal.fdqrySPED_FISCAL_CONFIG.RecordCount > 0) then
      frmManConfiguraSpedFiscal := TfrmManConfiguraSpedFiscal.Create(Self, 'A', vAberturaConfig)
    else
      frmManConfiguraSpedFiscal := TfrmManConfiguraSpedFiscal.Create(Self, 'I', vAberturaConfig);
    frmManConfiguraSpedFiscal.ShowModal;
  finally
    frmManConfiguraSpedFiscal.Release;
    UClassSpedFiscal.FecharQuerySpedFiscalConfig();
  end;
end;

procedure TFrmMovSpedFiscal.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSpedFiscal.btnIncluirClick(Sender: TObject);
begin
  inherited;
//  UClassSpedFiscal.CorrigirValorICMSCupomItem;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_SPED_FISCAL', 'spf_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovSpedFiscal.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSpedFiscal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassSpedFiscal.FecharQueryLista();
  FrmMovSpedFiscal.Release;
  FrmMovSpedFiscal := nil;
end;

procedure TFrmMovSpedFiscal.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Sped_Fiscal';
  inherited;
  Self.Height := 600;
  Self.Width := 905;
  // Guarda Sql Query
  SqlPadrao := DMSpedFiscal.fdqryLISTA_SPED_FISCAL.SQL.Text;
  UClassSpedFiscal.FecharQueryLista;
  UClassSpedFiscal.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
