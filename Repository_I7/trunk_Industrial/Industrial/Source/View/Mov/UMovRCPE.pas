unit UMovRCPE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxControls, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, UDMRCPE, UClassRCPE, UManRCPE,
  UDMBase, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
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
  dxSkinsdxRibbonPainter, cxImageComboBox, dxGDIPlusClasses, URelRCPE;

type
  TFrmMovRCPE = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1RCPE_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_DT_INICIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_DT_FINAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_TOTAL_ENTRADAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_TOTAL_SAIDAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RCPE_STATUS: TcxGridDBColumn;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl8: TLabel;
    lbl3: TLabel;
    img7: TImage;
    N1: TMenuItem;
    AberturaeFechamentoRCPE1: TMenuItem;
    ImpressoRCPEporPerodo1: TMenuItem;
    RCPEporGrupo1: TMenuItem;
    ReindexarRCPE1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure AberturaeFechamentoRCPE1Click(Sender: TObject);
    procedure ImpressoRCPEporPerodo1Click(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure RCPEporGrupo1Click(Sender: TObject);
    procedure ReindexarRCPE1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovRCPE: TFrmMovRCPE;

implementation

uses
  URelAberturaFechamentoRCPEP3, URelRCPEPorGrupo, UClassGlobal;

{$R *.dfm}

procedure TFrmMovRCPE.AberturaeFechamentoRCPE1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmURelAberturaFechamentoRCPEP3, frmURelAberturaFechamentoRCPEP3);
  try
//    frmURelAberturaFechamentoRCPEP3.edtDataAbertura.Date := DMRCPE.fdqryLISTA_RCPERCPE_DT_EMISSAO.AsDateTime;
//    frmURelAberturaFechamentoRCPEP3.edtDataFechamento.Date := DMRCPE.fdqryLISTA_RCPERCPE_DT_EMISSAO.AsDateTime;
    frmURelAberturaFechamentoRCPEP3.ShowModal;
  finally
    frmURelAberturaFechamentoRCPEP3.Release;
  end;
end;

procedure TFrmMovRCPE.AbrirFormularioManutencao;
begin
  if (DMRCPE.fdqryLISTA_RCPE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMRCPE.fdqryLISTA_RCPERCPE_ID.AsInteger;
    FrmManRCPE := TFrmManRCPE.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManRCPE.ShowModal;
  finally
    FrmManRCPE.Release;
  end;
  DMRCPE.fdqryLISTA_RCPE.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovRCPE.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMRCPE.fdqryLISTA_RCPERCPE_STATUS.AsString = 'C') then
  begin
    MessageDlg('Não é possível alterar RCPE com status CANCELADO', mtInformation, [mbOk], 0);
    Exit;
  end;

  if (DMRCPE.fdqryLISTA_RCPERCPE_STATUS.AsString = 'F') and
  (MessageDlg('RCPE já foi finalizado..' + sLineBreak + 'Tem certeza que deseja alterar?', mtInformation, mbYesNo, 0) <> mrYes) then
    exit;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRCPE.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMRCPE.fdqryLISTA_RCPERCPE_STATUS.AsString = 'C') then
  begin
    MessageDlg('RCPE já foi cancelado', mtInformation, [mbOk], 0);
      Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRCPE.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if not(DMRCPE.fdqryLISTA_RCPERCPE_STATUS.AsString = 'A') then
  begin
    MessageDlg('Só é possível excluir RCPE com status ABERTO', mtInformation, [mbOk], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRCPE.btnImprimirClick(Sender: TObject);
begin
  inherited;
  ImpressoRCPEporPerodo1Click(Self);
end;

procedure TFrmMovRCPE.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRCPE.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovRCPE.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Tecla [CTRL+I] - Impressão RCPE por Período
  if ((Shift = [ssCtrl]) and (Key = Ord('I'))) then
  begin
    ImpressoRCPEporPerodo1Click(Self);
    Exit;
  end;

  //Tecla [CTRL+G] - RCPE por Grupo
  if ((Shift = [ssCtrl]) and (Key = Ord('I'))) then
  begin
    RCPEporGrupo1Click(Self);
    Exit;
  end;

  if (Key = VK_F7) then //Reindexar RCPE
  begin
    ReindexarRCPE1Click(Self);
    Exit;
  end;

  if (Key = VK_F8) then
  begin
    ImpressoRCPEporPerodo1Click(Self);
    Exit;
  end;

  if (Key = VK_F9) then //Abertura e Fechamento RCPE
  begin
    AberturaeFechamentoRCPE1Click(Self);
    Exit;
  end;
end;

procedure TFrmMovRCPE.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_RCPE';
  inherited;
  Self.Height := 600;
  Self.Width := 980;
  // Guarda Sql Query
  SqlPadrao := DMRCPE.fdqryLISTA_RCPE.SQL.Text;
  UClassRCPE.FecharQueryLista;
  UClassRCPE.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovRCPE.ImpressoRCPEporPerodo1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmRelRCPE, FrmRelRCPE);
  try
    FrmRelRCPE.edtDatainicial.Date := DMRCPE.fdqryLISTA_RCPERCPE_DT_INICIAL.AsDateTime;
    FrmRelRCPE.edtDataFinal.Date := DMRCPE.fdqryLISTA_RCPERCPE_DT_FINAL.AsDateTime;
    FrmRelRCPE.ShowModal;
  finally
    FrmRelRCPE.Release;
  end;
end;

procedure TFrmMovRCPE.RCPEporGrupo1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmRelRCPEPorGrupo, frmRelRCPEPorGrupo);
  try
    frmRelRCPEPorGrupo.edtDatainicial.Date := DMRCPE.fdqryLISTA_RCPERCPE_DT_INICIAL.AsDateTime;
    frmRelRCPEPorGrupo.edtDataFinal.Date := DMRCPE.fdqryLISTA_RCPERCPE_DT_FINAL.AsDateTime;
    frmRelRCPEPorGrupo.ShowModal;
  finally
    frmRelRCPEPorGrupo.Release;
  end;
end;

procedure TFrmMovRCPE.ReindexarRCPE1Click(Sender: TObject);
var
  vHint: THintWindow;
begin
  inherited;
  try
    if (MessageDlg('Será carregado apenas os produtos com saldo, mas que não tem movimentação no período.' + sLineBreak + 'Deseja Continuar ?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;

    vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... REINDEXANDO RCPE.', 0);
    UClassRCPE.ReindexarMovimentosRCPE(DMRCPE.fdqryLISTA_RCPERCPE_ID.AsInteger);
    FreeAndNil(vHint);
  except
    on E : Exception do
    begin
      FreeAndNil(vHint);
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
