unit UMovOrdemProducao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  cxButtons, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, UMovPadrao, cxContainer, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, dxSkinWXI,
  dxUIAClasses, cxProgressBar;

type
  TFrmMovOrdemProducao = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1OP_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_ID_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_COLABORADOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1OP_DT_PRODUCAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OP_NR_CONTROLE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1OP_DESCRICAO: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    btnProducao: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnProducaoClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovOrdemProducao: TFrmMovOrdemProducao;

implementation

{$R *.dfm}

uses UDMOrdemProducao, UDMBase, UFtrOrdemProducao, UClassOrdemProducao,
  UManOrdemProducao, UClassGlobal, UFrmManOrdemProducaoConf;

procedure TFrmMovOrdemProducao.AbrirFormularioManutencao;
begin
  if (DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAOOP_ID.AsInteger;
    ParametroAbertura.pString01  := 'MANUAL';
    ParametroAbertura.pInteger02 := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAOOP_ID.AsInteger;
    FrmManOrdemProducao := TFrmManOrdemProducao.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManOrdemProducao.ShowModal;
  finally
    FrmManOrdemProducao.Release;
  end;
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.Refresh;
  if (vAcaoManutencao = 'I') then
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.First;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovOrdemProducao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemProducao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemProducao.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManOrdemProducaoConf, frmManOrdemProducaoConf);
  try
    frmManOrdemProducaoConf.ShowModal;
  finally
    FreeAndNil(frmManOrdemProducaoConf);
  end;
  UClassOrdemProducao.AbrirQueryConf;
end;

procedure TFrmMovOrdemProducao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemProducao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrOrdemProducao.ShowModal;
end;

procedure TFrmMovOrdemProducao.btnImprimirClick(Sender: TObject);
begin
  inherited;
//  try
//    UClassOrdemProducao.ImprimirOrdemProducao(DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAOOP_ID.AsInteger);
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovOrdemProducao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_ORDEM_PRODUCAO', 'op_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrdemProducao.btnProducaoClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'P';
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemProducao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrdemProducao.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;

  btnAlterar.Enabled  := (Permissao.pAlterar = 'S') and (DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAOOP_STATUS.AsString = 'A');
  btnCancelar.Enabled := (Permissao.pCancelar = 'S') and (DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAOOP_STATUS.AsString <> 'C');
  btnExcluir.Enabled  := (Permissao.pExcluir = 'S') and(DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAOOP_STATUS.AsString = 'A') or (DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAOOP_STATUS.AsString = 'E');
end;

procedure TFrmMovOrdemProducao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassOrdemProducao.FecharQueryLista();
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrOrdemProducao);
  FrmMovOrdemProducao.Release;
  FrmMovOrdemProducao := nil;
end;

procedure TFrmMovOrdemProducao.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Ordem_Producao';
  inherited;
  Self.Height := 650;
  Self.Width := 1150;
  // Guarda Sql Query
  SqlPadrao := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrOrdemProducao, FrmFtrOrdemProducao);

  // Abrir a Query que apresenta os dados no GRID
  UClassOrdemProducao.FecharQueryLista;
  UClassOrdemProducao.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
