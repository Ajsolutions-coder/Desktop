unit UCadDevolucaoMotivo;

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
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, System.ImageList, Vcl.ImgList, dxPSCore,
  dxPScxCommon, Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel, cxGridCustomView, cxGrid,
  cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmCadDevolucaoMotivo = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1DEVM_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEVM_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadDevolucaoMotivo: TfrmCadDevolucaoMotivo;

implementation

{$R *.dfm}

uses UDMDevolucaoMotivo, UManDevolucaoMotivo, UClassDevolucaoMotivo;

procedure TfrmCadDevolucaoMotivo.AbrirFormularioManutencao;
begin
  if (DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVODEVM_ID.AsInteger;
    FrmManDevolucaoMotivo := TFrmManDevolucaoMotivo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManDevolucaoMotivo.ShowModal;
  finally
    FrmManDevolucaoMotivo.Release;
  end;
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadDevolucaoMotivo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDevolucaoMotivo.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDevolucaoMotivo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDevolucaoMotivo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadDevolucaoMotivo.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TfrmCadDevolucaoMotivo.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'devm_id';
    1: vCampo := 'devm_descricao';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassDevolucaoMotivo.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadDevolucaoMotivo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassDevolucaoMotivo.FecharQueryLista();
  DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.SQL.Text := SqlPadrao;
  frmCadDevolucaoMotivo.Release;
  frmCadDevolucaoMotivo := nil;
end;

procedure TfrmCadDevolucaoMotivo.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Devolucao_Motivo';
  inherited;
  Self.Height := 500;
  Self.Width := 800;
  // Guarda Sql Query
  SqlPadrao := DMDevolucaoMotivo.fdqryLISTA_DEVOLUCAO_MOTIVO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassDevolucaoMotivo.FecharQueryLista;
  UClassDevolucaoMotivo.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
