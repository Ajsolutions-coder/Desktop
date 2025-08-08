unit UCadLocalPreparo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  cxButtons, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, UDMLocalPreparo,
  UClassLocalPreparo, UClassRegistroUtilizado, UManLocalPreparo, UDMBase,
  cxImageComboBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadLocalPreparo = class(TFrmCadPadrao)
    bvl1: TBevel;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    cxgrdCadastroDBTableView1LOC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1LOC_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1LOC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1LOC_IMPRESSORA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao;
  public
    { Public declarations }
  end;

var
  FrmCadLocalPreparo: TFrmCadLocalPreparo;

implementation

{$R *.dfm}

procedure TFrmCadLocalPreparo.AbrirFormularioManutencao;
begin
  if (DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'LOCAL PREPARO', DMLocalPrepraro.fdqryLISTA_LOCAL_PREPAROLOC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('LOCAL PREPARO', DMLocalPrepraro.fdqryLISTA_LOCAL_PREPAROLOC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMLocalPrepraro.fdqryLISTA_LOCAL_PREPAROLOC_ID.AsInteger;
    FrmManLocalPreparo := TFrmManLocalPreparo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManLocalPreparo.ShowModal;
  finally
    FrmManLocalPreparo.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('LOCAL PREPARO', DMLocalPrepraro.fdqryLISTA_LOCAL_PREPAROLOC_ID.AsString);
  end;
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadLocalPreparo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadLocalPreparo.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadLocalPreparo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadLocalPreparo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadLocalPreparo.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'loc_descricao';
    1: vCampo := 'loc_impressora';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassLocalPreparo.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadLocalPreparo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassLocalPreparo.FecharQueryLista();
  DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.SQL.Text := SqlPadrao;
  FrmCadLocalPreparo.Release;
  FrmCadLocalPreparo := nil;
end;

procedure TFrmCadLocalPreparo.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Local_Preparo';
  inherited;
  Self.Height := 620;
  Self.Width := 750;
  // Guarda Sql Query
  SqlPadrao := DMLocalPrepraro.fdqryLISTA_LOCAL_PREPARO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassLocalPreparo.FecharQueryLista;
  UClassLocalPreparo.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
