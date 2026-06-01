unit UMovViagens;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxButtons,
  Vcl.StdCtrls, Vcl.Buttons, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses;

type
  TfrmMovViagens = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1VGN_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VGN_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VGN_MOTORISTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1MOT_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VGN_ENFERMEIRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ENF_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VGN_VEICULO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VEI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VEI_PLACA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CID_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1EST_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VGN_DT_SAIDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VGN_HORA_SAIDA: TcxGridDBColumn;
    grp1: TGroupBox;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    lbl4: TLabel;
    Image1: TImage;
    Label1: TLabel;
    btnFinalizar: TBitBtn;
    btnImprimir: TBitBtn;
    gridItensDBTableViewCadastroDBTableView1VGN_TIPO_VIAGEM: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure ImprimirViagem();
  public
    { Public declarations }
  end;

var
  frmMovViagens: TfrmMovViagens;

implementation

uses
  UDMViagens, UClassViagens, UDMBase, UFtrViagens, UManViagens, URelViagemMotorista;

{$R *.dfm}

procedure TfrmMovViagens.AbrirFormularioManutencao;
begin
  if (DMViagens.fdqryLISTA_VIAGENS.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMViagens.fdqryLISTA_VIAGENSVGN_ID.AsInteger;
    frmManViagens := TfrmManViagens.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManViagens.ShowModal;
  finally
    frmManViagens.Release;
  end;

  if ((vAcaoManutencao = 'A') and (DMViagens.fdqryLISTA_VIAGENSVGN_STATUS.AsString = 'F')) then
    UClassViagens.AtualizarStatusTFD('F');

  DMViagens.fdqryLISTA_VIAGENS.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovViagens.btnFinalizarClick(Sender: TObject);
begin
  inherited;
  if not(MessageDlg('Deseja finalizar a Viagem?', mtConfirmation, mbYesNo, 0) = mrNo) then
  begin
    vAcaoManutencao := 'F';
    AbrirFormularioManutencao;
    UClassViagens.AtualizarStatusTFD('F');
  end;
end;

procedure TfrmMovViagens.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovViagens.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if not(MessageDlg('Deseja cancelar a Viagem?', mtConfirmation, mbYesNo, 0) = mrNo) then
    AbrirFormularioManutencao;
end;

procedure TfrmMovViagens.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrViagens.ShowModal;
end;

procedure TfrmMovViagens.btnImprimirClick(Sender: TObject);
begin
  inherited;
  ImprimirViagem;
end;

procedure TfrmMovViagens.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovViagens.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovViagens.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  //btnAlterar.Enabled := (DMViagens.fdqryLISTA_VIAGENSVGN_STATUS.AsString = 'D');
  btnCancelar.Enabled := (DMViagens.fdqryLISTA_VIAGENSVGN_STATUS.AsString <> 'C');
  btnFinalizar.Enabled := (DMViagens.fdqryLISTA_VIAGENSVGN_STATUS.AsString = 'D');
end;

procedure TfrmMovViagens.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassViagens.FecharQueryLista();
  DMViagens.fdqryLISTA_VIAGENS.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrViagens);
  frmMovViagens.Release;
  frmMovViagens := nil;
end;

procedure TfrmMovViagens.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) and (btnFinalizar.Enabled) then
  begin
    btnFinalizarClick(Self);
    Exit;
  end
  else
  if (Key = VK_F9) and (btnImprimir.Enabled) then
  begin
    btnImprimirClick(Self);
    Exit;
  end;
end;

procedure TfrmMovViagens.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Viagens';
  inherited;
  Self.Height := 600;
  Self.Width := 1140;
  // Guarda Sql Query
  SqlPadrao := DMViagens.fdqryLISTA_VIAGENS.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrViagens, frmFtrViagens);
  // Abrir a Query que apresenta os dados no GRID
  UClassViagens.FecharQueryLista;
  UClassViagens.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TfrmMovViagens.ImprimirViagem;
begin
  Application.CreateForm(TfrmRelViagemMotorista, frmRelViagemMotorista);
  try
    frmRelViagemMotorista.ShowModal;
  finally
    frmRelViagemMotorista.Release;
  end;
end;

end.
