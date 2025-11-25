unit UMovPerda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  Vcl.ImgList, cxTextEdit, cxCalendar, cxDropDownEdit, cxCurrencyEdit,
  Vcl.Menus, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons;

type
  TFrmMovPerda = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_TIPO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    img4: TImage;
    lblAberto: TLabel;
    img5: TImage;
    lblFaturado: TLabel;
    img7: TImage;
    lblCancelado: TLabel;
    ilPerda: TImageList;
    cxgrdbclmnCadastroDBTableView1PRD_VALOR_TOTAL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovPerda: TFrmMovPerda;

implementation

{$R *.dfm}

uses UDMPerda, UClassPerda, UClassRegistroUtilizado, UManPerda, UFtrPerda,
  URelPerda;

procedure TFrmMovPerda.AbrirFormularioManutencao;
begin
  if (DMPerda.fdqryLISTA_PERDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PERDA', DMPerda.fdqryLISTA_PERDAPRD_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PERDA', DMPerda.fdqryLISTA_PERDAPRD_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMPerda.fdqryLISTA_PERDAPRD_ID.AsInteger;
    FrmManPerda := TFrmManPerda.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPerda.ShowModal;
  finally
    FrmManPerda.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PERDA', DMPerda.fdqryLISTA_PERDAPRD_ID.AsString);
  end;
  DMPerda.fdqryLISTA_PERDA.Refresh;
end;

procedure TFrmMovPerda.btnAlterarClick(Sender: TObject);
begin
  inherited;
 // AbrirFormularioManutencao;
end;

procedure TFrmMovPerda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPerda.btnExcluirClick(Sender: TObject);
begin
  inherited;
//  AbrirFormularioManutencao;
end;

procedure TFrmMovPerda.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrPerda.ShowModal;
end;

procedure TFrmMovPerda.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmRelPerda, FrmRelPerda);
  try
    FrmRelPerda.ShowModal
  finally
    FreeAndNil(FrmRelPerda);
  end
end;

procedure TFrmMovPerda.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPerda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPerda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassPerda.FecharQueryLista();
  DMPerda.fdqryLISTA_PERDA.SQL.Text := SqlPadrao;
  FrmMovPerda.Release;
  FrmMovPerda := nil;
end;

procedure TFrmMovPerda.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Mov_Perda';
  inherited;
  Self.Height := 545;
  Self.Width := 1000;
  //// Crde filtroiar tela
  Application.CreateForm(TFrmFtrPerda, FrmFtrPerda);
  // Guarda Sql Query
  SqlPadrao := DMPerda.fdqryLISTA_PERDA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassPerda.FecharQueryLista;
  UClassPerda.AbrirQueryLista();
end;

end.
