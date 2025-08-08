unit UCadComissionado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxExtEditorProducers, dxPScxEditorProducers, Vcl.ImgList, dxPSCore,
  dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  System.ImageList, cxButtons;

type
  TFrmCadComissionado = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1COM_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COM_NOME_DESC: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadComissionado: TFrmCadComissionado;

implementation

{$R *.dfm}

uses UDMComissionado, UClassRegistroUtilizado, UManComissionado,
  UClassComissionado;

procedure TFrmCadComissionado.AbrirFormularioManutencao;
begin
  if (DMComissionado.fdqryLISTA_COMISSIONADO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'COMISSIONADO', DMComissionado.fdqryLISTA_COMISSIONADOCOM_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('COMISSIONADO', DMComissionado.fdqryLISTA_COMISSIONADOCOM_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMComissionado.fdqryLISTA_COMISSIONADOCOM_ID.AsInteger;
    FrmManComissionado := TFrmManComissionado.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManComissionado.ShowModal;
  finally
    FrmManComissionado.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('COMISSIONADO', DMComissionado.fdqryLISTA_COMISSIONADOCOM_ID.AsString);
  end;
  DMComissionado.fdqryLISTA_COMISSIONADO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadComissionado.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComissionado.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComissionado.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComissionado.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComissionado.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadComissionado.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'com_nome_desc';
    1: vCampo := 'com_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassComissionado.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadComissionado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassComissionado.FecharQueryLista();
  DMComissionado.fdqryLISTA_COMISSIONADO.SQL.Text := SqlPadrao;
  FrmCadComissionado.Release;
  FrmCadComissionado := nil;
end;

procedure TFrmCadComissionado.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Comissionado';
  inherited;

  Self.Height := 620;
  Self.Width := 800;

  // Guarda Sql Query
  SqlPadrao := DMComissionado.fdqryLISTA_COMISSIONADO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassComissionado.FecharQueryLista;
  UClassComissionado.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
