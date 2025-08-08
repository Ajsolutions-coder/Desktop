unit UMovFinanceiroTekSystem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, System.ImageList,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList;

type
  TfrmMovFinanceiroTekSystem = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1ETS_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ETS_DATA_INICIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ETS_DATA_FINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ETS_DATA_GERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ETS_CAMINHO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ETS_TIPO: TcxGridDBColumn;
    btnConfNFe: TBitBtn;
    cxgrdCadastroDBTableView1ETS_SITUACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ETS_TIPO_BAIXA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovFinanceiroTekSystem: TfrmMovFinanceiroTekSystem;

implementation

{$R *.dfm}

uses UDMFinanceiroTekSystem, UClassFinanceiroTekSystem, UManFinanceiroTekSystem,
  UClassRegistroUtilizado, UClassGlobal, UManEmpresa,
  UFrmManTekSystemConfiguracao;

procedure TfrmMovFinanceiroTekSystem.AbrirFormularioManutencao;
begin
  if (DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'EXPORTAÇÃO CONTABILIDADE', DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAOETS_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('EXPORTAÇÃO CONTABILIDADE', DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAOETS_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAOETS_ID.AsInteger;
    frmManFinanceiroTekSystem := TfrmManFinanceiroTekSystem.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManFinanceiroTekSystem.ShowModal;
  finally
    frmManFinanceiroTekSystem.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('EXPORTAÇÃO CONTABILIDADE', DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAOETS_ID.AsString);
  end;
  DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.Refresh;
  DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovFinanceiroTekSystem.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovFinanceiroTekSystem.btnConfNFeClick(Sender: TObject);
var
  vAberturaConfig: TParametro;
begin
  inherited;
  vAberturaConfig.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    frmManTekSystemConfiguracao := TfrmManTekSystemConfiguracao.Create(Self, 'A', vAberturaConfig);
    frmManTekSystemConfiguracao.ShowModal;
  finally
    frmManTekSystemConfiguracao.Release;
  end;
end;

procedure TfrmMovFinanceiroTekSystem.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovFinanceiroTekSystem.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovFinanceiroTekSystem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFinanceiroTekSystem.FecharQueryLista();
  DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.SQL.Text := SqlPadrao;
  frmMovFinanceiroTekSystem.Release;
  frmMovFinanceiroTekSystem := nil;
end;

procedure TfrmMovFinanceiroTekSystem.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Gerar_Financeiro_Tek_System';
  inherited;
  Self.Height := 650;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMFinanceiroTekSystem.fdqryLISTA_EXPORTACAO.SQL.Text;
  // Criar tela de filtro
  //Application.CreateForm(TfrmFtrDevolucao, frmFtrDevolucao);
  // Abrir a Query que apresenta os dados no GRID
  UClassFinanceiroTekSystem.FecharQueryLista;
  UClassFinanceiroTekSystem.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
