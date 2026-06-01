unit UMovChequeEmitido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics,

  Data.DB,
  Vcl.StdCtrls,
  cxGridCustomTableView, cxGridDBTableView,
  Vcl.Buttons, Vcl.ExtCtrls, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, cxGridTableView,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxGridLevel,
  cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  Vcl.Menus, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  System.ImageList, cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovChequeEmitido = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1CHE_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_CONTA_BANCARIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_FORNECEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    ilChequeEmitido: TImageList;
    lblAberto: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    cxgrdCadastroDBTableView1CHE_BANCO_AGENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CHE_BANCO: TcxGridDBColumn;
    btnCompensar: TBitBtn;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnCompensarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovChequeEmitido: TFrmMovChequeEmitido;

implementation

{$R *.dfm}

uses UDMChequeEmitido, UClassChequeEmitido, UFtrChequeEmitido,
  UManChequeEmitido, URelChequeEmitido, UClassGlobal;

procedure TFrmMovChequeEmitido.AbrirFormularioManutencao;
begin
  if (DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDOCHE_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;          // Fornecedor
    ParametroAbertura.pString01  := 'MANUAL';   // Origem
    ParametroAbertura.pInteger03 := 0;          // Id Origem
    FrmManChequeEmitido := TFrmManChequeEmitido.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManChequeEmitido.ShowModal;
  finally
    FrmManChequeEmitido.Release;
  end;
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovChequeEmitido.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS.AsString = 'CN') then
  begin
    MessageDlg('Não é possível alterar cheque cancelado.', mtInformation, [mbYes], 0);
    Exit;
  end;
  if (DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS.AsString = 'CP') then
  begin
    MessageDlg('Não é possível alterar cheque compensado.', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeEmitido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS.AsString = 'CN') then
  begin
    MessageDlg('Cheque já foi cancelado.', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeEmitido.btnCompensarClick(Sender: TObject);
begin
  inherited;
   if (DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel Compensar Cheque Emitido com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  vAcaoManutencao := 'CP';
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeEmitido.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel Excluir Cheque Emitido com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeEmitido.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrChequeEmitido.ShowModal;
end;

procedure TFrmMovChequeEmitido.btnImprimirClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelChequeEmitido, frmRelChequeEmitido);
  try
    frmRelChequeEmitido.ShowModal;
  finally
    frmRelChequeEmitido.Release;
  end;
end;

procedure TFrmMovChequeEmitido.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_CHEQUE_EMITIDO', 'che_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovChequeEmitido.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovChequeEmitido.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1CHE_STATUS.Index] = 'AB')
    and (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1CHE_DT_VENCIMENTO.Index] < Date))then
  begin
    ACanvas.Canvas.Font.Color := clRed;
  end;
end;

procedure TFrmMovChequeEmitido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassChequeEmitido.FecharQueryLista();
  DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrChequeEmitido);
  FrmMovChequeEmitido.Release;
  FrmMovChequeEmitido := nil;
end;

procedure TFrmMovChequeEmitido.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F7) then
    btnCompensar.Click;
end;

procedure TFrmMovChequeEmitido.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Cheque_Emitido';
  inherited;
  Self.Height := 500;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMChequeEmitido.fdqryLISTA_CHEQUE_EMITIDO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrChequeEmitido, FrmFtrChequeEmitido);
  // Abrir a Query que apresenta os dados no GRID
  UClassChequeEmitido.FecharQueryLista;
  UClassChequeEmitido.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
