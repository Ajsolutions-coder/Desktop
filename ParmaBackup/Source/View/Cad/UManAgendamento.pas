unit UManAgendamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxCheckBox, cxDBEdit, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit;

type
  TfrmManAgendamento = class(TFrmManPadrao)
    grp1: TGroupBox;
    pnlTopo: TPanel;
    chckAGE_DOMINGO: TcxDBCheckBox;
    chckAGE_SEGUNDA: TcxDBCheckBox;
    chckAGE_TERCA: TcxDBCheckBox;
    chckAGE_QUARTA: TcxDBCheckBox;
    chckAGE_QUINTA: TcxDBCheckBox;
    chckAGE_SEXTA: TcxDBCheckBox;
    chckAGE_SABADO: TcxDBCheckBox;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwView1: TcxGridDBTableView;
    cxgrdlvlLevel1: TcxGridLevel;
    grp2: TGroupBox;
    btnIncluirRegistro: TBitBtn;
    btnExcluirRegistro: TBitBtn;
    cxgrdbclmnCadastroDBTableView1HOR_HORA: TcxGridDBColumn;
    edtHora: TcxTimeEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirRegistroClick(Sender: TObject);
    procedure btnExcluirRegistroClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManAgendamento: TfrmManAgendamento;

implementation

uses
  UDMBackup, UClassGlobal, UClassBackup;

{$R *.dfm}

procedure TfrmManAgendamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I')) and
       (MessageDlg('Deseja cancelar a ' +
                    TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') +
                    ' do Agendamento?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
        Exit;

    UClassBackup.FinalizarCadastroAgenda('CAN', Acao);

    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBackup.fdqryTB_CONFIGURA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAgendamento.btnConfirmarClick(Sender: TObject);
  var
    vHintCon: THintWindow;
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Agendamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassBackup.FinalizarCadastroAgenda('CON', Acao);

    // CARREGAR PARÂMETROS DO SISTEMA
    vHintCon := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO PARAMETROS DO SISTEMA...', 1000);
    try
      TGlobal.GetInstance.CarregarParametrosSistema();
    finally
      FreeAndNil(vHintCon);
    end;

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBackup.fdqryTB_CONFIGURA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAgendamento.btnExcluirRegistroClick(Sender: TObject);
begin
  inherited;
  if (DMBackup.fdqryLISTA_AGENDA_HORA.RecordCount > 0) then
  begin
    if (MessageDlg('Deseja excluir o registro selecionado?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      DMBackup.fdqryLISTA_AGENDA_HORA.Delete;
      DMBackup.fdqryLISTA_AGENDA_HORA.Refresh;
    end;
  end;
end;

procedure TfrmManAgendamento.btnIncluirRegistroClick(Sender: TObject);
begin
  inherited;
  if not(UClassBackup.VerificaSeExisteHorario(edtHora.Text)) then
  begin
    UClassBackup.InserirTabelaAgenda(edtHora.Text);
    edtHora.Clear;
  end;
  DMBackup.fdqryLISTA_AGENDA_HORA.Refresh;
  edtHora.SetFocus;
end;

procedure TfrmManAgendamento.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  try
    UClassBackup.IniciarCadastroAgenda(Acao, ParametroAbertura);
    edtHora.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBackup.fdqryTB_CONFIGURA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
