unit UMovEmprestimo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  Vcl.Menus, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Buttons, Vcl.ExtCtrls,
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
  dxSkinsdxRibbonPainter, cxButtons, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovEmprestimo = class(TFrmMovPadrao)
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovEmprestimo: TFrmMovEmprestimo;

implementation

{$R *.dfm}

uses UDMEmprestimo, UClassGlobal, UClassRegistroUtilizado, UManEmprestimo, UClassEmprestimo;

procedure TFrmMovEmprestimo.AbrirFormularioManutencao;
begin
  if (DMEmprestimo.fdqryLISTA_EMPRESTIMO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'EMPRÉSTIMO', DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('EMPRÉSTIMO', DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_ID.AsInteger;
    FrmManEmprestimo := TFrmManEmprestimo.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManEmprestimo.ShowModal;
  finally
    FrmManEmprestimo.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('EMPRÉSTIMO', DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_ID.AsString);
  end;
  DMEmprestimo.fdqryLISTA_EMPRESTIMO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovEmprestimo.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Empréstimo já Cancelado.');
    AbrirFormularioManutencao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovEmprestimo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'D') then
    // AbrirDevolucao  AbrirFormularioFaturamento
  else
  if (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'A') or (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'O')  then
    AbrirFormularioManutencao;
end;

procedure TFrmMovEmprestimo.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  //FrmFtrPedidoVenda.ShowModal;
end;

procedure TFrmMovEmprestimo.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
//    Application.CreateForm(TFrmManPedidoVendaImprimir, FrmManPedidoVendaImprimir);
//    FrmManPedidoVendaImprimir.ShowModal;
  finally
//    FreeAndNil(FrmManPedidoVendaImprimir);
  end;
end;

procedure TFrmMovEmprestimo.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovEmprestimo.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovEmprestimo.cxgrdCadastroDBTableView1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  //btnFaturar.Enabled :=  (Permissao.pAlterar = 'S') and ((DMEmprestimo.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMEmprestimo.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'G'));
  btnAlterar.Enabled :=  (Permissao.pAlterar = 'S') and (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'O') or (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'A') or (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'F') or (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'B');
  btnCancelar.Enabled := (Permissao.pCancelar = 'S') and (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString <> 'C') and (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString <> 'G');

  if (DMEmprestimo.fdqryLISTA_EMPRESTIMOEMP_STATUS.AsString = 'F') then
    btnCancelar.Caption := 'Cancelar Fatura'
  else
    btnCancelar.Caption := 'Cancelar Pedido';
end;

procedure TFrmMovEmprestimo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassEmprestimo.FecharQueryLista();
  DMEmprestimo.fdqryLISTA_EMPRESTIMO.SQL.Text := SqlPadrao;
  //FreeAndNil(FrmFtrEmprestimo);
  FrmMovEmprestimo.Release;
  FrmMovEmprestimo := nil;
end;

procedure TFrmMovEmprestimo.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
//  if (Key = VK_F9) and (btnFaturar.Enabled) then
//  begin
//    btnFaturar.Click;
//  end;
end;

procedure TFrmMovEmprestimo.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Emprestimo';
  inherited;
  Self.Height := 650;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMEmprestimo.fdqryLISTA_EMPRESTIMO.SQL.Text;
  // Criar tela de filtro
  //Application.CreateForm(TFrmFtrEmprestimo, FrmEmprestimo);
  // Abrir a Query que apresenta os dados no GRID
  UClassEmprestimo.FecharQueryLista;
  UClassEmprestimo.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
