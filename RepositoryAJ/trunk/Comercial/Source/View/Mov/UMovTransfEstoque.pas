unit UMovTransfEstoque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons;

type
  TFrmMovTransfEstoque = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1TRE_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRE_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRE_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRE_EMPRESA_DESTINADA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_FANTASIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TRE_DT_LANCAMENTO: TcxGridDBColumn;
    Label1: TLabel;
    Label3: TLabel;
    Image2: TImage;
    Image4: TImage;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovTransfEstoque: TFrmMovTransfEstoque;

implementation

{$R *.dfm}

uses UDMTransfEstoque, UFtrTransfEstoque, UClassTransfEstoque,
  UClassRegistroUtilizado, UManTransfEstoque, UDMBase;

procedure TFrmMovTransfEstoque.AbrirFormularioManutencao;
begin
  if (DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') or (vAcaoManutencao = 'R') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'TRANSF.ESTOQUE', DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUETRE_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('TRANSF.ESTOQUE', DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUETRE_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUETRE_ID.AsInteger;
    FrmManTransfEstoque := TFrmManTransfEstoque.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManTransfEstoque.ShowModal;
  finally
    FrmManTransfEstoque.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('TRANSF.ESTOQUE', DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUETRE_ID.AsString);
  end;
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovTransfEstoque.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTransfEstoque.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTransfEstoque.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTransfEstoque.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrTransfEstoque.ShowModal;
end;

procedure TFrmMovTransfEstoque.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTransfEstoque.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovTransfEstoque.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := (Permissao.pCancelar = 'S') and (DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUETRE_STATUS.AsString <> 'C');

end;

procedure TFrmMovTransfEstoque.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassTransfEstoque.FecharQueryLista();
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrTransfEstoque);
  FrmMovTransfEstoque.Release;
  FrmMovTransfEstoque := nil;
end;

procedure TFrmMovTransfEstoque.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Transf_Estoque';
  inherited;
  Self.Height := 600;
  Self.Width := 980;
  // Guarda Sql Query
  SqlPadrao := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrTransfEstoque, FrmFtrTransfEstoque);
  // Abrir a Query que apresenta os dados no GRID
  UClassTransfEstoque.FecharQueryLista;
  UClassTransfEstoque.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
