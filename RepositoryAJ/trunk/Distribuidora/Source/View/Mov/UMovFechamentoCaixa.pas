unit UMovFechamentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, UMovPadrao,
  cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmMovFechamentoCaixa = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1FHC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_ECF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_DT_FECHAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_SISTEMA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_VALOR_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_QTDE_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_VALOR_GAVETA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FHC_VALOR_DIFERENCA: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    Panel1: TPanel;
    ActionToolBar1: TActionToolBar;
    actnmngrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnImprimirClick(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure actAtivoExecute(Sender: TObject);
    procedure actInativoExecute(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovFechamentoCaixa: TFrmMovFechamentoCaixa;

implementation

{$R *.dfm}

uses UDMFechamentoCaixa, UClassFechamentoCaixa, UFtrFechamentoCaixa,
  UManFechamentoCaixa, UClassGlobal, UDMBase, UManFechamentoCaixaConfig;

procedure TFrmMovFechamentoCaixa.AbrirFormularioManutencao();
begin
  try
    try
      ParametroAbertura.pInteger01 := DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXAFHC_ID.AsInteger;
      FrmManFechamentoCaixa := TFrmManFechamentoCaixa.Create(Self, vAcaoManutencao, ParametroAbertura);
      FrmManFechamentoCaixa.ShowModal;
    finally
      FrmManFechamentoCaixa.Release;
    end;
    DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovFechamentoCaixa.actAtivoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovFechamentoCaixa.actInativoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovFechamentoCaixa.actTodosExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovFechamentoCaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCaixa.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManFechamentoCaixaConfig, frmManFechamentoCaixaConfig);
  try
    frmManFechamentoCaixaConfig.ShowModal;
  finally
    FreeAndNil(frmManFechamentoCaixaConfig);
  end;

  // Abrir Query Configuração
  UClassFechamentoCaixa.AbrirQueryConf;
end;

procedure TFrmMovFechamentoCaixa.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrFechamentoCaixa.ShowModal;
end;

procedure TFrmMovFechamentoCaixa.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if (DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXAFHC_ID.AsInteger > 0) then
  begin
    UClassFechamentoCaixa.ImprimirFechamentoCaixa(DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXAFHC_ID.AsInteger);
  end;
end;

procedure TFrmMovFechamentoCaixa.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovFechamentoCaixa.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[8] < 0)then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TFrmMovFechamentoCaixa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassFechamentoCaixa.FecharQueryLista();
  DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrFechamentoCaixa);
  UClassFechamentoCaixa.FecharQueryConf;
end;

procedure TFrmMovFechamentoCaixa.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Fechamento_Caixa';
  inherited;

//  // Guarda Sql Query
  SqlPadrao := DMFechamentoCaixa.fdqryLISTA_FECHAMENTO_CAIXA.SQL.Text;

//  // Criar tela de filtro
  Application.CreateForm(TFrmFtrFechamentoCaixa, FrmFtrFechamentoCaixa);
//  // Abrir a Query que apresenta os dados no GRID
  UClassFechamentoCaixa.FecharQueryLista;
  UClassFechamentoCaixa.AbrirQueryLista();
  cxgrdcadastro.SetFocus;

  UClassFechamentoCaixa.AbrirQueryConf;

  btnCancelar.Enabled := not(DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL.AsString = 'S');
end;

end.
