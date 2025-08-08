unit UCadTerminalPDV;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, Vcl.ImgList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadTerminalPDV = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1TPDV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TPDV_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TPDV_IP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TPDV_CAMINHO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadTerminalPDV: TFrmCadTerminalPDV;

implementation

{$R *.dfm}

uses UDMTerminalPDV, UClassRegistroUtilizado, UManTerminalPDV,
  UClassComunicaPDV;

procedure TFrmCadTerminalPDV.AbrirFormularioManutencao;
begin
  if (DMTerminalPDV.fdqryLISTA_TERMINA_PDV.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'TERMINAL PDV', DMTerminalPDV.fdqryLISTA_TERMINA_PDVTPDV_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('TERMINAL PDV', DMTerminalPDV.fdqryLISTA_TERMINA_PDVTPDV_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMTerminalPDV.fdqryLISTA_TERMINA_PDVTPDV_ID.AsInteger;
    FrmManTerminalPDV := TFrmManTerminalPDV.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManTerminalPDV.ShowModal;
  finally
    FrmManTerminalPDV.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('TERMINAL PDV', DMTerminalPDV.fdqryLISTA_TERMINA_PDVTPDV_ID.AsString);
  end;
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadTerminalPDV.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadTerminalPDV.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadTerminalPDV.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadTerminalPDV.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadTerminalPDV.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadTerminalPDV.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'pgru_descricao';
    1: vCampo := 'pgru_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassComunicaPDV.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadTerminalPDV.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassComunicaPDV.FecharQueryLista();
  DMTerminalPDV.fdqryLISTA_TERMINA_PDV.SQL.Text := SqlPadrao;
  FrmCadTerminalPDV.Release;
  FrmCadTerminalPDV := nil;
end;

procedure TFrmCadTerminalPDV.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Terminal_PDV';
  inherited;
  Self.Height := 620;
  Self.Width := 820;
  // Guarda Sql Query
  SqlPadrao := DMTerminalPDV.fdqryLISTA_TERMINA_PDV.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassComunicaPDV.FecharQueryLista;
  UClassComunicaPDV.AbrirQueryLista();
  edtFiltro.SetFocus
end;

end.
