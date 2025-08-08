unit UCadProdSubGrupo;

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
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TFrmCadProdSubGrupo = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PSGR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PSGR_DESCRICAO: TcxGridDBColumn;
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
  FrmCadProdSubGrupo: TFrmCadProdSubGrupo;

implementation

{$R *.dfm}

uses UDMProdSubGrupo, UClassProdSubGrupo, UManProdSubGrupo,
  UClassRegistroUtilizado, UClassGlobal;

procedure TFrmCadProdSubGrupo.AbrirFormularioManutencao;
begin
  if (DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'SUB GRUPO PRODUTO', DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('SUB GRUPO PRODUTO', DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsInteger;
    FrmManProdSubGrupo := TFrmManProdSubGrupo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManProdSubGrupo.ShowModal;
  finally
    FrmManProdSubGrupo.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('SUB GRUPO PRODUTO', DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsString);
  end;
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadProdSubGrupo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdSubGrupo.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdSubGrupo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdSubGrupo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdSubGrupo.chkTodaPartePropertiesChange(Sender: TObject);
begin
  inherited;
  edtFiltroPropertiesChange(Self);
end;

procedure TFrmCadProdSubGrupo.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  if (cbbFiltro.ItemIndex = -1) then
    Exit;
  case cbbFiltro.ItemIndex of
    0: vCampo := 'psgr_descricao';
    1: vCampo := 'pgru_descricao';
    2: vCampo := 'psgr_id';
  end;
  vValor := edtFiltro.Text;
  vTodaParte := chkTodaParte.Checked;
  UClassProdSubGrupo.FiltrarQuery(vCampo, vValor, vTodaParte);
end;

procedure TFrmCadProdSubGrupo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdSubGrupo.FecharQueryLista();
  DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.SQL.Text := SqlPadrao;
  FrmCadProdSubGrupo.Release;
  FrmCadProdSubGrupo := nil;
end;

procedure TFrmCadProdSubGrupo.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Prod_Sub_Grupo';
  inherited;
  Self.Height := 500;
  Self.Width := 800;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMProdSubGrupo.fdqryLISTA_SUB_GRUPO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassProdSubGrupo.FecharQueryLista;
  UClassProdSubGrupo.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
