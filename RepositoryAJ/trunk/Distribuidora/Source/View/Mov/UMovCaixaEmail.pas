unit UMovCaixaEmail;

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
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TfrmMovCaixaEmail = class(TFrmMovPadrao)
    gridItensDBTableView1CadastroDBTableView1CXE_ID: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1CXE_DATA_ENVIO: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1CXE_ASSUNTO: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView1USU_NOME: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovCaixaEmail: TfrmMovCaixaEmail;

implementation

uses
  UDMCaixaEmail, UClassCaixaEmail, UFrmManCaixaEmail, UManCaixaEmailConf, UDMHospedagem, UClassHospedagem;

{$R *.dfm}

procedure TfrmMovCaixaEmail.AbrirFormularioManutencao;
begin
  if (DMCaixaEmail.fdqryLISTA_CX_EMAIL.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMCaixaEmail.fdqryLISTA_CX_EMAILCXE_ID.AsInteger;
    frmManCaixaEmail := TfrmManCaixaEmail.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManCaixaEmail.ShowModal;
  finally
    frmManCaixaEmail.Release;
  end;
  DMCaixaEmail.fdqryLISTA_CX_EMAIL.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovCaixaEmail.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovCaixaEmail.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManCaixaEmailConf, FrmManCaixaEmailConf);
  try
    FrmManCaixaEmailConf.ShowModal;
  finally
    FreeAndNil(FrmManCaixaEmailConf);
  end;
end;

procedure TfrmMovCaixaEmail.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovCaixaEmail.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovCaixaEmail.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovCaixaEmail.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Caixa_E_mail';
  inherited;
  Self.Height := 600;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMCaixaEmail.fdqryLISTA_CX_EMAIL.SQL.Text;
  // Criar tela de filtro
  //Application.CreateForm(TFrmFtrAcertoEstoque, FrmFtrAcertoEstoque);

  UClassHospedagem.AbrirQueryConfig;

  if ((DMHospedagem.fdqryTB_HOSP_CONFIG.RecordCount = 0) or
     (DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_EMAIL_HOST.AsString = EmptyStr))
  then
    btnConfiguracaoClick(Self);

  // Abrir a Query que apresenta os dados no GRID
  UClassCaixaEmail.FecharQueryLista;
  UClassCaixaEmail.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
