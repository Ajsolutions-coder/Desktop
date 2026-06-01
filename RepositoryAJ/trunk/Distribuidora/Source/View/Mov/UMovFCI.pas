unit UMovFCI;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMFCI, UMovPadrao, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxControls, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, System.ImageList, Vcl.ImgList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGrid, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, UClassFCI, UManFCI,
  dxGDIPlusClasses, UDMBase, cxImageComboBox, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxDateRanges, dxScrollbarAnnotations, dxBarBuiltInMenu,
  cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovFCI = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1FCI_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_DT_RECEPCAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_DT_VALIDACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_VERSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_HASH_CODE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_INDICADOR_VALIDACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl8: TLabel;
    Image1: TImage;
    Label4: TLabel;
    cxgrdCadastroDBTableView1FCI_STATUS: TcxGridDBColumn;
    lbl3: TLabel;
    img7: TImage;
    cxgrdCadastroDBTableView1FCI_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_DT_INICIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_DT_FINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FCI_COD_RECEPCAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovFCI: TFrmMovFCI;

implementation

{$R *.dfm}

procedure TFrmMovFCI.AbrirFormularioManutencao;
begin
  if (DMFCI.fdqryLISTA_FCI.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMFCI.fdqryLISTA_FCIFCI_ID.AsInteger;
    FrmManFCI := TFrmManFCI.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManFCI.ShowModal;
  finally
    FrmManFCI.Release;
  end;
  DMFCI.fdqryLISTA_FCI.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovFCI.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFCI.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFCI.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFCI.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFCI.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFCI.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_FCI';
  inherited;
  Self.Height := 600;
  Self.Width := 1200;
  // Guarda Sql Query
  SqlPadrao := DMFCI.fdqryLISTA_FCI.SQL.Text;
  UClassFCI.FecharQueryLista;
  UClassFCI.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
