unit UMovContaComissao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGrid, cxButtons,
  Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses;

type
  TfrmMovContaComissao = class(TFrmMovPadrao)
    gridItensDBTableViewCadastroDBTableView1CTC_STATUS: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CTC_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CTC_VENDEDOR: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CTC_DEBITO_CREDITO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CTC_DT_EMISSAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CTC_DT_AGENDADO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    lbl1: TLabel;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    lblAberto: TLabel;
    img4: TImage;
    gridItensDBTableView1CTC_HISTORICO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovContaComissao: TfrmMovContaComissao;

implementation

uses
  UDMContaComissao, UDMBase, UManContaComissao, UClassContaComissao, UFtrContaComissao, UClassRegistroUtilizado, URelHistoricoComissao;

{$R *.dfm}

procedure TfrmMovContaComissao.AbrirFormularioManutencao;
begin
  if (DMContaComissao.fdqryLISTA_CONTA_COMISSAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') or (vAcaoManutencao = 'C') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'CONTA COMISSÃO', DMContaComissao.fdqryLISTA_CONTA_COMISSAOCTC_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('CONTA COMISSÃO', DMContaComissao.fdqryLISTA_CONTA_COMISSAOCTC_ID.AsString, vAcaoManutencao);
  end;

  try
    ParametroAbertura.pInteger01 := DMContaComissao.fdqryLISTA_CONTA_COMISSAOCTC_ID.AsInteger;
    frmManContaComissao := TfrmManContaComissao.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManContaComissao.ShowModal;
  finally
    frmManContaComissao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('CONTA COMISSÃO', DMContaComissao.fdqryLISTA_CONTA_COMISSAOCTC_ID.AsString);
  end;
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovContaComissao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovContaComissao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovContaComissao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrContaComissao.ShowModal;
end;

procedure TfrmMovContaComissao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TfrmRelHistoricoComissao, frmRelHistoricoComissao);
    frmRelHistoricoComissao.ShowModal;
  finally
    FreeAndNil(frmRelHistoricoComissao);
  end;
end;

procedure TfrmMovContaComissao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovContaComissao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovContaComissao.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := DMContaComissao.fdqryLISTA_CONTA_COMISSAOCTC_STATUS.AsString <> 'C';
  btnAlterar.Enabled := DMContaComissao.fdqryLISTA_CONTA_COMISSAOCTC_STATUS.AsString <> 'C';
end;

procedure TfrmMovContaComissao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassContaComissao.FecharQueryLista();
  DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrContaComissao);
  frmMovContaComissao.Release;
  frmMovContaComissao := nil;
end;

procedure TfrmMovContaComissao.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Conta_Comissao';
  inherited;
  Self.Height := 600;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMContaComissao.fdqryLISTA_CONTA_COMISSAO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrContaComissao, frmFtrContaComissao);
  // Abrir a Query que apresenta os dados no GRID
  UClassContaComissao.FecharQueryLista;
  UClassContaComissao.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
