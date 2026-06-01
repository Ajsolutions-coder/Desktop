unit UMovDRE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxControls, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses,
  cxImageComboBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovDRE = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1DRE_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_DT_INICIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_DT_FINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_VALOR_RECEITA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_VALOR_DESPESA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_RESULTADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DRE_DT_EMISSAO: TcxGridDBColumn;
    Label1: TLabel;
    Label3: TLabel;
    Image2: TImage;
    Image4: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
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
  FrmMovDRE: TFrmMovDRE;

implementation

{$R *.dfm}

uses UDMDRE, UClassDRE, UClassRegistroUtilizado, UManDRE, UDMBase;

procedure TFrmMovDRE.AbrirFormularioManutencao;
begin
  if (DMDRE.fdqryLISTA_DRE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'DRE', DMDRE.fdqryLISTA_DREDRE_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('DRE', DMDRE.fdqryLISTA_DREDRE_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMDRE.fdqryLISTA_DREDRE_ID.AsInteger;
    FrmManDRE := TFrmManDRE.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManDRE.ShowModal;
  finally
    FrmManDRE.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('MOVIMENTO CONTA', DMDRE.fdqryLISTA_DREDRE_ID.AsString);
  end;
  DMDRE.fdqryLISTA_DRE.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovDRE.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovDRE.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovDRE.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovDRE.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovDRE.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovDRE.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassDRE.FecharQueryLista();
  DMDRE.fdqryLISTA_DRE.SQL.Text := SqlPadrao;
//  FreeAndNil(FrmFtrMovimentoConta);
  FrmMovDRE.Release;
  FrmMovDRE := nil;
end;

procedure TFrmMovDRE.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_DRE';
  inherited;
  Self.Width := 980;
  Self.Height := 600;

  // Guarda Sql Query
  SqlPadrao := DMDRE.fdqryLISTA_DRE.SQL.Text;
  // Criar tela de filtro
//  Application.CreateForm(TFrmFtrMovimentoConta, FrmFtrMovimentoConta);
  // Abrir a Query que apresenta os dados no GRID
  UClassDRE.FecharQueryLista;
  UClassDRE.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
