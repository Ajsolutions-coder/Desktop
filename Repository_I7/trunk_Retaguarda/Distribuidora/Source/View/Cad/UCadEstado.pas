unit UCadEstado;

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
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu,
  cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmCadEstado = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1EST_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_SIGLA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_REGIAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_ICMS_ALIQ_CONS_FINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EST_FCP_ALIQ: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadEstado: TfrmCadEstado;

implementation

{$R *.dfm}

uses UDMEstado, UClassEstado, UClassRegistroUtilizado, UManEstado;

procedure TfrmCadEstado.AbrirFormularioManutencao;
begin
  if (DMEstado.fdqryLISTA_ESTADO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'ESTADO', DMEstado.fdqryLISTA_ESTADOEST_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('ESTADO', DMEstado.fdqryLISTA_ESTADOEST_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMEstado.fdqryLISTA_ESTADOEST_ID.AsInteger;
    FrmManEstado := TFrmManEstado.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManEstado.ShowModal;
  finally
    FrmManEstado.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('ESTADO', DMEstado.fdqryLISTA_ESTADOEST_ID.AsString);
  end;
  DMEstado.fdqryLISTA_ESTADO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadEstado.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadEstado.btnIncluirClick(Sender: TObject);
begin
  inherited;
    AbrirFormularioManutencao;
end;

procedure TfrmCadEstado.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadEstado.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TfrmCadEstado.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'est_nome';
    1: vCampo := 'est_id';
    2: vCampo := 'est_sigla';
    3: vCampo := 'est_regiao';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassEstado.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadEstado.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassEstado.FecharQueryLista();
  DMEstado.fdqryLISTA_ESTADO.SQL.Text := SqlPadrao;
  frmCadEstado.Release;
  frmCadEstado := nil;
end;

procedure TfrmCadEstado.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Prod_Marca';
  inherited;

  Self.Height := 549;
  Self.Width := 747;

  // Guarda Sql Query
  SqlPadrao := DMEstado.fdqryLISTA_ESTADO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassEstado.FecharQueryLista;
  UClassEstado.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
