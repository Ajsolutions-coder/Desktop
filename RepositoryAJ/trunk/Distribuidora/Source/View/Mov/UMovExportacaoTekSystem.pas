unit UMovExportacaoTekSystem;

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
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox, Vcl.Menus,
  Vcl.ImgList, System.ImageList, cxButtons, dxSkinsCore, dxSkinBasic,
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
  cxImageList;

type
  TfrmMovExportacaoTekSystem = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1ETS_DATA_INICIAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETS_DATA_FINAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETS_DATA_GERACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETS_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETS_CAMINHO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ETS_ID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovExportacaoTekSystem: TfrmMovExportacaoTekSystem;

implementation

{$R *.dfm}

uses UDMExportacaoTekSystem, UDMBase, UClassExportacaoTekSystem,
  UManExportacaoTekSystem, UClassRegistroUtilizado;

procedure TfrmMovExportacaoTekSystem.AbrirFormularioManutencao;
begin
  if (DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'EXPORTAÇÃO CONTABILIDADE', DMExportacaoTekSystem.fdqryLISTA_EXPORTACAOETS_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('EXPORTAÇÃO CONTABILIDADE', DMExportacaoTekSystem.fdqryLISTA_EXPORTACAOETS_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMExportacaoTekSystem.fdqryLISTA_EXPORTACAOETS_ID.AsInteger;
    frmManExportacaoTekSystem := TfrmManExportacaoTekSystem.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManExportacaoTekSystem.ShowModal;
  finally
    frmManExportacaoTekSystem.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('EXPORTAÇÃO CONTABILIDADE', DMExportacaoTekSystem.fdqryLISTA_EXPORTACAOETS_ID.AsString);
  end;
  DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.Refresh;
  DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovExportacaoTekSystem.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovExportacaoTekSystem.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovExportacaoTekSystem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassExportacaoTekSystem.FecharQueryLista();
  DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.SQL.Text := SqlPadrao;
  frmMovExportacaoTekSystem.Release;
  frmMovExportacaoTekSystem := nil;
end;

procedure TfrmMovExportacaoTekSystem.FormShow(Sender: TObject);
begin
  vAction := 'act_Gerar_Arquivo_Tek_System';
  inherited;
  Self.Height := 650;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMExportacaoTekSystem.fdqryLISTA_EXPORTACAO.SQL.Text;
  // Criar tela de filtro
  //Application.CreateForm(TfrmFtrDevolucao, frmFtrDevolucao);
  // Abrir a Query que apresenta os dados no GRID
  UClassExportacaoTekSystem.FecharQueryLista;
  UClassExportacaoTekSystem.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
