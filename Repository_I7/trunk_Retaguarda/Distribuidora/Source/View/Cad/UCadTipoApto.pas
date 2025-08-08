unit UCadTipoApto;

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
  dxSkinsdxRibbonPainter, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmCadTipoApto = class(TFrmCadPadrao)
    gridItensDBTableViewCadastroDBTableView1TAP_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TAP_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TAP_ABREV: TcxGridDBColumn;
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadTipoApto: TfrmCadTipoApto;

implementation

uses
  UDMTipoApto, UClassTipoApto, UClassRegistroUtilizado, UManTipoApto;


{$R *.dfm}

{ TfrmCadTipoApto }

procedure TfrmCadTipoApto.AbrirFormularioManutencao;
begin
  if (DMTipoApto.fdqryLISTA_TIPO_APTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'TIPO APTO', DMTipoApto.fdqryLISTA_TIPO_APTOTAP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('TIPO APTO', DMTipoApto.fdqryLISTA_TIPO_APTOTAP_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMTipoApto.fdqryLISTA_TIPO_APTOTAP_ID.AsInteger;
    frmManTipoApto := TfrmManTipoApto.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManTipoApto.ShowModal;
  finally
    frmManTipoApto.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('TIPO APTO', DMTipoApto.fdqryLISTA_TIPO_APTOTAP_ID.AsString);
  end;
  DMTipoApto.fdqryLISTA_TIPO_APTO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadTipoApto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTipoApto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTipoApto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTipoApto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadTipoApto.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TfrmCadTipoApto.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'tap_id';
    1: vCampo := 'tap_descricao';
    2: vCampo := 'tap_abrev';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassTipoApto.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadTipoApto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassTipoApto.FecharQueryLista();
  DMTipoApto.fdqryLISTA_TIPO_APTO.SQL.Text := SqlPadrao;
  frmCadTipoApto.Release;
  frmCadTipoApto := nil;
end;

procedure TfrmCadTipoApto.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Tipo_Apto';
  inherited;

  Self.Height := 500;
  Self.Width := 650;

  // Guarda Sql Query
  SqlPadrao := DMTipoApto.fdqryLISTA_TIPO_APTO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassTipoApto.FecharQueryLista;
  UClassTipoApto.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
