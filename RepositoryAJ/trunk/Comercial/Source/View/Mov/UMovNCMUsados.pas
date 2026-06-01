unit UMovNCMUsados;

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
  dxSkinsdxRibbonPainter, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TfrmMovNCMUsados = class(TFrmMovPadrao)
    gridItensDBTableViewInventarioDBTableView1CadastroDBTableView1PRD_QTDE: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1CadastroDBTableView1PRD_NCM: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1CadastroDBTableView1NCM_STATUS: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1CadastroDBTableView1NCM_DESCRICAO: TcxGridDBColumn;
    img2: TImage;
    img1: TImage;
    lbl2: TLabel;
    lbl1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovNCMUsados: TfrmMovNCMUsados;

implementation

uses
  UDMNcm, UClassNCM, UClassGlobal, UDMBase, UManAlteracaoNCM;

{$R *.dfm}

procedure TfrmMovNCMUsados.AbrirFormularioManutencao;
begin
  if (DMNCM.fdqryLISTA_NCM_USADOS.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := DMNCM.fdqryLISTA_NCM_USADOSPRD_NCM.AsString;
    frmManAlteracaoNCM := TfrmManAlteracaoNCM.Create(Self, 'A', ParametroAbertura);
    frmManAlteracaoNCM.ShowModal;
  finally
    frmManAlteracaoNCM.Release;
  end;
  DMNCM.fdqryLISTA_NCM_USADOS.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovNCMUsados.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovNCMUsados.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_NCM';
  inherited;
  Self.Height := 545;
  Self.Width := 850;
  // Abrir a Query que apresenta os dados no GRID
  UClassNCM.FecharQueryListaUsados;
  UClassNCM.AbrirQueryListaUsados();
  cxgrdcadastro.SetFocus;
end;

end.
