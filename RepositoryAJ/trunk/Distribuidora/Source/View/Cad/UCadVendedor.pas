unit UCadVendedor;

interface

uses
  System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB,

  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadVendedor = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1VDR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_CNPJ_CPF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_STATUS: TcxGridDBColumn;
    bvl1: TBevel;
    actmgrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadVendedor: TFrmCadVendedor;

implementation

{$R *.dfm}

uses UDMVendedor, UClassVendedor, UManVendedor, UClassRegistroUtilizado,
  UClassGlobal, UFtrVendedor, UDMBase;

procedure TFrmCadVendedor.AbrirFormularioManutencao;
begin
  if (DMVendedor.fdqryLISTA_VENDEDOR.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'VENDEDOR', DMVendedor.fdqryLISTA_VENDEDORVDR_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('VENDEDOR', DMVendedor.fdqryLISTA_VENDEDORVDR_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMVendedor.fdqryLISTA_VENDEDORVDR_ID.AsInteger;
    FrmManVendedor := TFrmManVendedor.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManVendedor.ShowModal;
  finally
    FrmManVendedor.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('VENDEDOR', DMVendedor.fdqryLISTA_VENDEDORVDR_ID.AsString);
  end;
  DMVendedor.fdqryLISTA_VENDEDOR.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadVendedor.actAtivoExecute(Sender: TObject);
begin
  inherited;
  UClassVendedor.FiltrarQuery('VDR_STATUS', 'A', True);
end;

procedure TFrmCadVendedor.actInativoExecute(Sender: TObject);
begin
  inherited;
  UClassVendedor.FiltrarQuery('VDR_STATUS', 'I', True);
end;

procedure TFrmCadVendedor.actTodosExecute(Sender: TObject);
begin
  inherited;
  UClassVendedor.FiltrarQuery('VDR_STATUS', '', True);
end;

procedure TFrmCadVendedor.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadVendedor.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadVendedor.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrVendedor.ShowModal;
end;

procedure TFrmCadVendedor.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadVendedor.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadVendedor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassVendedor.FecharQueryLista();
  DMVendedor.fdqryLISTA_VENDEDOR.SQL.Text := SqlPadrao;
end;

procedure TFrmCadVendedor.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Vendedor';
  inherited;

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaVendedor = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;
  // Guarda Sql Query
  SqlPadrao := DMVendedor.fdqryLISTA_VENDEDOR.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrVendedor, frmFtrVendedor);
  // Abrir a Query que apresenta os dados no GRID
  UClassVendedor.FecharQueryLista;
  UClassVendedor.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
