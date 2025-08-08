unit UCadProdGrupo;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxMaskEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxExtEditorProducers,
  dxPScxEditorProducers, Vcl.ImgList, dxPSCore, dxPScxCommon, Vcl.Menus,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadProdGrupo = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PGRU_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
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
  FrmCadProdGrupo: TFrmCadProdGrupo;

implementation

{$R *.dfm}

uses UDMProdGrupo, UClassProdGrupo, UManProdGrupo, UClassRegistroUtilizado,
  UClassGlobal;

{ TFrmCadProdGrupo }

procedure TFrmCadProdGrupo.AbrirFormularioManutencao;
begin
  if (DMProdGrupo.fdqryLISTA_GRUPO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'GRUPO PRODUTO', DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('GRUPO PRODUTO', DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('GRUPO PRODUTO', DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString);
  end;
  DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadProdGrupo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdGrupo.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdGrupo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdGrupo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdGrupo.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadProdGrupo.edtFiltroPropertiesChange(Sender: TObject);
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
  UClassProdGrupo.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadProdGrupo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista();
  DMProdGrupo.fdqryLISTA_GRUPO.SQL.Text := SqlPadrao;
  FrmCadProdGrupo.Release;
  FrmCadProdGrupo := nil;
end;

procedure TFrmCadProdGrupo.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Prod_Grupo';
  inherited;

  Self.Height := 620;
  Self.Width := 720;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMProdGrupo.fdqryLISTA_GRUPO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassProdGrupo.FecharQueryLista;
  UClassProdGrupo.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
