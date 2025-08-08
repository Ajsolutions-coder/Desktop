unit UCadCotacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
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
  cxControls, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls;

type
  TFrmCadCotacao = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1CTC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTC_DATA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTC_VALOR: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadCotacao: TFrmCadCotacao;

implementation

{$R *.dfm}

uses UDMCotacao, UClassCotacao, UClassRegistroUtilizado, UManCotacao;

procedure TFrmCadCotacao.AbrirManutencao;
begin
  if (DMCotacao.fdqryLISTA_COTACAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'COTACAO', DMCotacao.fdqryLISTA_COTACAOCTC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('COTACAO', DMCotacao.fdqryLISTA_COTACAOCTC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMCotacao.fdqryLISTA_COTACAOCTC_ID.AsInteger;
    FrmManCotacao := TFrmManCotacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManCotacao.ShowModal;
  finally
    FrmManCotacao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('COTACAO', DMCotacao.fdqryLISTA_COTACAOCTC_ID.AsString);
  end;
  DMCotacao.fdqryLISTA_COTACAO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadCotacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadCotacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadCotacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadCotacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmCadCotacao.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'ctc_data';
    1: vCampo := 'ctc_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassCotacao.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadCotacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassCotacao.FecharQueryLista();
  DMCotacao.fdqryLISTA_COTACAO.SQL.Text := SqlPadrao;
  FrmCadCotacao.Release;
  FrmCadCotacao := nil;
end;

procedure TFrmCadCotacao.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Cotacao';
  inherited;

  Self.Height := 650;
  Self.Width := 750;

  // Guarda Sql Query
  SqlPadrao := DMCotacao.fdqryLISTA_COTACAO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassCotacao.FecharQueryLista;
  UClassCotacao.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
