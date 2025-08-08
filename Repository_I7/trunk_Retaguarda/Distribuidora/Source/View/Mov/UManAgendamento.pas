unit UManAgendamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxSchedulerRibbonStyleEventEditor,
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
  dxSkinXmas2008Blue, dxSkinscxSchedulerPainter, Vcl.Menus, cxStyles, cxEdit,
  cxScheduler, cxSchedulerStorage, cxSchedulerCustomControls,
  cxSchedulerCustomResourceView, cxSchedulerDayView, cxSchedulerDateNavigator,
  cxSchedulerHolidays, cxSchedulerTimeGridView, cxSchedulerUtils,
  cxSchedulerWeekView, cxSchedulerYearView, cxSchedulerGanttView,
  cxSchedulerRecurrence, cxSchedulerDBStorage, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxLocalization, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxImageComboBox, System.ImageList, Vcl.ImgList, system.DateUtils;

type
  TfrmManAgendamento = class(TFrmManPadrao)
    btnIncluir: TBitBtn;
    pnlAgenda: TPanel;
    ilOpcoes: TcxImageList;
    schAgendamento: TcxScheduler;
    schDBAgendamento: TcxSchedulerDBStorage;
    cxLocalizer1: TcxLocalizer;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1AGD_EMPRESA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_ID_AGE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_CAPTION: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_LOCATION: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_ACTUALSTART: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_ACTUALFINISH: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_RESOURCEID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_PARENTID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_TEMPO_ESTIMADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_START_AGE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_FINISH: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_STATE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_EVENTTYPE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_LABELCOLOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_MESSAGE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_OPTIONS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_RECURRENCEINDEX: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_RECURRENCEINFO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_REMINDERDATE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_REMINDERMINUTESBEFORESTART: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_REMINDERRESOURCESDATA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_TASKCOMPLETEFIELD: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_TASKINDEXFIELD: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_TASKLINKSFIELD: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_TASKSTATUSFIELD: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AGD_TIPO: TcxGridDBColumn;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxgrdbtblvwCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela();
    procedure MostrarAgendaProfissional;
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmManAgendamento: TfrmManAgendamento;

implementation

uses
  UDMAgendamento, UClassAgendamento, UDMBase, UManAgendamentoHorario, UClassRegistroUtilizado,
  UClassGlobal, UPrincipal;

{$R *.dfm}

procedure TfrmManAgendamento.AbrirFormularioManutencao;
begin
  try
    frmManAgendamentoHorario := TfrmManAgendamentoHorario.Create(Self, 'I', ParametroAbertura);
    frmManAgendamentoHorario.ShowModal;
  finally
    frmManAgendamentoHorario.Release;
  end;

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'P') then
    frmPrincipal.CarregarParametrosSistema;
end;

procedure TfrmManAgendamento.AjustarControleTela;
begin
  if (TGlobal.GetInstance.EmpHrAbertura > 0) and (TGlobal.GetInstance.EmpHrFechamento > 0) then
  begin
    schAgendamento.OptionsView.WorkStart := TGlobal.GetInstance.EmpHrAbertura;
    schAgendamento.OptionsView.WorkFinish := IncHour(TGlobal.GetInstance.EmpHrFechamento, 1);
    schAgendamento.ViewDay.TimeScale := TGlobal.GetInstance.EmpHrIntervalo;
    schAgendamento.Refresh;
  end;
end;

procedure TfrmManAgendamento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmManAgendamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManAgendamento.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManAgendamento.cxgrdbtblvwCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  MostrarAgendaProfissional;
end;

procedure TfrmManAgendamento.FormCreate(Sender: TObject);
begin
  inherited;
  // VERIFICA SE EXISTE O ARQUIVO DENTRO DA PASTA
  if FileExists(ExtractFilePath(Application.ExeName)+'\Traducao.ini') then
  begin
    cxLocalizer1.LoadFromFile(ExtractFilePath(Application.ExeName) + '\Traducao.ini');
    cxLocalizer1.LanguageIndex := 1; // MUDA DE LINGUAGEM
    cxLocalizer1.Active := TRUE;     // ATIVA O COMPONENTE
  end;

end;

procedure TfrmManAgendamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) and (btnIncluir.Enabled = True) then
  begin
    btnIncluirClick(Self);
    Exit;
  end;
end;

procedure TfrmManAgendamento.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
  UClassAgendamento.AbrirQueryLista;
end;

procedure TfrmManAgendamento.MostrarAgendaProfissional;
begin
  schAgendamento.Refresh;
  UClassAgendamento.AbrirQueryLista;
end;

end.
