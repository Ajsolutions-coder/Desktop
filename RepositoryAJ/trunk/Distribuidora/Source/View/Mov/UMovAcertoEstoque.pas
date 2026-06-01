unit UMovAcertoEstoque;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao, vcl.Dialogs,

  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, System.ImageList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Winapi.Windows,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, UMovPadrao, cxContainer,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ToolWin, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  dxSkinWXI, dxUIAClasses, cxProgressBar;

type
  TFrmMovAcertoEstoque = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1ACE_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ACE_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ACE_ESTOQUE_NOVO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ACE_ESTOQUE_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ACE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GRA_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ACE_STATUS: TcxGridDBColumn;
    ilAcertoEstoque: TImageList;
    cxgrdbclmnCadastroDBTableView1ACE_HISTORICO: TcxGridDBColumn;
    btnAcertarEstoque: TBitBtn;
    actnmngrLegenda: TActionManager;
    actTodos: TAction;
    actAtivo: TAction;
    actInativo: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnAcertarEstoqueClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovAcertoEstoque: TFrmMovAcertoEstoque;

implementation

{$R *.dfm}

uses UDMAcertoEstoque, UFtrAcertoEstoque, UClassAcertoEstoque,
  UManAcertoEstoque, URelAcertoEstoque, UManAcertarEstoque, UClassGlobal;

procedure TFrmMovAcertoEstoque.AbrirFormularioManutencao;
begin
  if (DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUEACE_ID.AsInteger;
    FrmManAcertoEstoque := TFrmManAcertoEstoque.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManAcertoEstoque.ShowModal;
  finally
    FrmManAcertoEstoque.Release;
  end;
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovAcertoEstoque.btnAcertarEstoqueClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManAcertarEstoque, FrmManAcertarEstoque);
  try
    FrmManAcertarEstoque.ShowModal;
  finally
    FreeAndNil(FrmManAcertarEstoque);
  end;
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.Refresh;
end;

procedure TFrmMovAcertoEstoque.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovAcertoEstoque.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrAcertoEstoque.ShowModal;
end;

procedure TFrmMovAcertoEstoque.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmRelAcertoEstoque, FrmRelAcertoEstoque);
  try
    FrmRelAcertoEstoque.ShowModal
  finally
    FreeAndNil(FrmRelAcertoEstoque);
  end
end;

procedure TFrmMovAcertoEstoque.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_ACERTO_ESTOQUE', 'ace_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovAcertoEstoque.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovAcertoEstoque.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassAcertoEstoque.FecharQueryLista();
  DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrAcertoEstoque);
  FrmMovAcertoEstoque.Release;
  FrmMovAcertoEstoque := nil;
end;

procedure TFrmMovAcertoEstoque.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F5) then
  begin
    btnAcertarEstoque.Click;
  end;
end;

procedure TFrmMovAcertoEstoque.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Acerto_Estoque';
  inherited;
  Self.Height := 600;
  Self.Width := 1205;
  // Guarda Sql Query
  SqlPadrao := DMAcertoEstoque.fdqryLISTA_ACERTO_ESTOQUE.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrAcertoEstoque, FrmFtrAcertoEstoque);
  // Abrir a Query que apresenta os dados no GRID
  UClassAcertoEstoque.FecharQueryLista;
  UClassAcertoEstoque.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
