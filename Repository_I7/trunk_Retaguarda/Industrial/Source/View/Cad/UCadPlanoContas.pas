unit UCadPlanoContas;

interface

uses
  System.Classes, sysutils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxContainer,
  Data.DB, cxGridDBTableView, cxCheckBox, cxTextEdit, cxDropDownEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxImageComboBox,
  cxGridCustomTableView, cxGridTableView, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, Vcl.Menus,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxTL, cxTLdxBarBuiltInMenu,
  cxInplaceContainer, cxDBTL, cxTLData, cxButtons, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  UManPlanoContasConf;

type
  TFrmCadPlanoContas = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PLC_TIPO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_ID: TcxGridDBColumn;
    cxDBTreeList1: TcxDBTreeList;
    cxDBTreeList1PLC_ID: TcxDBTreeListColumn;
    cxDBTreeList1PLC_CODIGO: TcxDBTreeListColumn;
    cxDBTreeList1PLC_DESCRICAO: TcxDBTreeListColumn;
    cxDBTreeList1PLC_TIPO_CONTA: TcxDBTreeListColumn;
    cxDBTreeList1PLC_STATUS: TcxDBTreeListColumn;
    btnConfiguracao: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadPlanoContas: TFrmCadPlanoContas;

implementation

{$R *.dfm}

uses UDMPlanoContas, UClassPlanoContas, UClassRegistroUtilizado,
  UManPlanoContas, UDMBase;

procedure TFrmCadPlanoContas.AbrirFormularioManutencao;
begin
  if (DmPlanoContas.fdqryLISTA_PLANO_CONTAS.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PLANO DE CONTAS', DmPlanoContas.fdqryLISTA_PLANO_CONTASPLC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PLANO DE CONTAS', DmPlanoContas.fdqryLISTA_PLANO_CONTASPLC_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DmPlanoContas.fdqryLISTA_PLANO_CONTASPLC_ID.AsInteger;
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PLANO DE CONTAS', DmPlanoContas.fdqryLISTA_PLANO_CONTASPLC_ID.AsString);
  end;
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadPlanoContas.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadPlanoContas.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPlanoContasConf, FrmManPlanoContasConf);
  try
    FrmManPlanoContasConf.ShowModal;
  finally
   FreeAndNil(FrmManPlanoContasConf);
  end;
end;

procedure TFrmCadPlanoContas.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadPlanoContas.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadPlanoContas.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadPlanoContas.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'plc_descricao';
    1: vCampo := 'plc_codigo';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassPlanoContas.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadPlanoContas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPlanoContas.FecharQueryLista();
  DmPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Text := SqlPadrao;
  FrmCadPlanoContas.Release;
  FrmCadPlanoContas := nil
end;

procedure TFrmCadPlanoContas.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Plano_Contas';
  inherited;
  Self.Height := 500;
  Self.Width := 800;
  // Guarda Sql Query
  SqlPadrao := DmPlanoContas.fdqryLISTA_PLANO_CONTAS.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassPlanoContas.FecharQueryLista;
  UClassPlanoContas.AbrirQueryLista();
  edtFiltro.SetFocus;;

end;

end.
