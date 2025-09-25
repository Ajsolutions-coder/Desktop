unit UCadSpedPisCofinsPlanoContas;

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
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls,
  cxImageComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmCadSpedPisCofinsPlanoContas = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1SPCP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPCP_DT_ALT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPCP_COD_NAT_CC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPCP_IND_CTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPCP_NIVEL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPCP_COD_CTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPCP_NOME_CTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SPCP_STATUS: TcxGridDBColumn;
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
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
  frmCadSpedPisCofinsPlanoContas: TfrmCadSpedPisCofinsPlanoContas;

implementation

uses
  UDMSpedPisCofinsPlanoContas, UClassSpedPisCofinsPlanoContas, UManSpedPISCOFINSPlanoContas, UClassRegistroUtilizado, UDMBase;

{$R *.dfm}

procedure TfrmCadSpedPisCofinsPlanoContas.AbrirFormularioManutencao;
begin
  if (DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PLANO CONTAS 0500', DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTASSPCP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PLANO CONTAS 0500', DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTASSPCP_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTASSPCP_ID.AsInteger;
    frmManSpedPisCofinsPlanoContas := TfrmManSpedPisCofinsPlanoContas.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManSpedPisCofinsPlanoContas.ShowModal;
  finally
    frmManSpedPisCofinsPlanoContas.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PLANO CONTAS 0500', DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTASSPCP_ID.AsString);
  end;
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadSpedPisCofinsPlanoContas.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSpedPisCofinsPlanoContas.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSpedPisCofinsPlanoContas.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadSpedPisCofinsPlanoContas.edtFiltroPropertiesChange(
  Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'spcp_id';
    1: vCampo := 'spcp_nome_cta';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassSpedPisCofinsPlanoContas.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TfrmCadSpedPisCofinsPlanoContas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassSpedPisCofinsPlanoContas.FecharQueryLista();
  DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Text := SqlPadrao;
  frmCadSpedPisCofinsPlanoContas.Release;
  frmCadSpedPisCofinsPlanoContas := nil;
end;

procedure TfrmCadSpedPisCofinsPlanoContas.FormShow(Sender: TObject);
begin
  vAction:= 'act_Cad_Plano_Contas';
  inherited;
  Self.Height := 488;
  Self.Width := 900;
  // Guarda Sql Query
  SqlPadrao := DMSpedPisCofinsPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassSpedPisCofinsPlanoContas.FecharQueryLista;
  UClassSpedPisCofinsPlanoContas.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
