unit UMovAgendamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses, cxCalendar;

type
  TfrmMovAgendamento = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1AGD_ID_AGE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_ACTUALSTART: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_ACTUALFINISH: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_MESSAGE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_STATUS: TcxGridDBColumn;
    lblAberto: TLabel;
    lbl1: TLabel;
    img1: TImage;
    img2: TImage;
    cxgrdbclmnCadastroDBTableView1AGD_CAPTION: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovAgendamento: TfrmMovAgendamento;

implementation

uses
  UClassGlobal, UDMAgendamento, UManAgendamentoHorario, UClassAgendamento, UDMBase, UFtrAgendamento;

{$R *.dfm}

procedure TfrmMovAgendamento.AbrirFormularioManutencao;
begin
  if (DMAgendamento.fdqryLISTA_AGENDAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMAgendamento.fdqryLISTA_AGENDAMENTOAGD_ID_AGE.AsInteger;
    frmManAgendamentoHorario := TfrmManAgendamentoHorario.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManAgendamentoHorario.ShowModal;
  finally
    frmManAgendamentoHorario.Release;
  end;
  DMAgendamento.fdqryLISTA_AGENDAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovAgendamento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMAgendamento.fdqryLISTA_AGENDAMENTOAGD_STATUS.AsString = 'F') then
  begin
    MessageDlg('Só é possivel ALTERAR agendamento com status de ATENDIDO.', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TfrmMovAgendamento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovAgendamento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrAgendamento.ShowModal;
end;

procedure TfrmMovAgendamento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_AGENDAMENTO', 'agd_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovAgendamento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovAgendamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  // Abrir a Query que apresenta os dados no GRID
  UClassAgendamento.FecharQueryLista;
end;

procedure TfrmMovAgendamento.FormShow(Sender: TObject);
begin
  vAction:='act_Man_Agendamento';
  inherited;
  Self.Height := 600;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMAgendamento.fdqryLISTA_AGENDAMENTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrAgendamento, frmFtrAgendamento);
  // Abrir a Query que apresenta os dados no GRID
  UClassAgendamento.FecharQueryLista;
  UClassAgendamento.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
