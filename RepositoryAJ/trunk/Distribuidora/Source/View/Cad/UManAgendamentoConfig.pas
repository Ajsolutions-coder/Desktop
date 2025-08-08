unit UManAgendamentoConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.Mask, JvExMask, JvSpin, JvDBSpinEdit, cxTextEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfrmManAgendamentoConfig = class(TFrmManPadrao)
    dbedtAGC_HORA_INICIAL: TcxDBTimeEdit;
    dbedtAGC_HORA_FINAL: TcxDBTimeEdit;
    edtAGC_HORA_INTERVALO: TJvDBSpinEdit;
    lblIntervalo: TLabel;
    lblHoraFinal: TLabel;
    lblHoraIni: TLabel;
    lbl1: TLabel;
    dbcbbAGC_TIPO: TJvDBComboBox;
    lbl2: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbAGC_TIPOChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManAgendamentoConfig: TfrmManAgendamentoConfig;

implementation

uses
  UDMAgendamento, UClassAgendamento, UClassGlobal, UPrincipal;

{$R *.dfm}

procedure TfrmManAgendamentoConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Configuração?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassAgendamento.FinalizarCadastroConf('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendamento.fdqryTB_AGENDAMENTO_CONF), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManAgendamentoConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassAgendamento.FinalizarCadastroConf('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendamento.fdqryTB_AGENDAMENTO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAgendamentoConfig.dbcbbAGC_TIPOChange(Sender: TObject);
begin
  inherited;
  if (dbcbbAGC_TIPO.ItemIndex = 0) then
    FrmPrincipal.schAgendamento.ViewDay.Active := True
  else
  if (dbcbbAGC_TIPO.ItemIndex = 1) then
    FrmPrincipal.schAgendamento.ViewWeek.Active := True
  else
  if (dbcbbAGC_TIPO.ItemIndex = 2) then
    FrmPrincipal.schAgendamento.ViewWeeks.Active := True
  else
  if (dbcbbAGC_TIPO.ItemIndex = 3) then
    FrmPrincipal.schAgendamento.ViewYear.Active := True
  else
  if (dbcbbAGC_TIPO.ItemIndex = 4) then
    FrmPrincipal.schAgendamento.ViewTimeGrid.Active := True
  else
  if (dbcbbAGC_TIPO.ItemIndex = 5) then
    FrmPrincipal.schAgendamento.ViewGantt.Active := True;
end;

procedure TfrmManAgendamentoConfig.FormShow(Sender: TObject);
var
  vTipoAcao: string;
begin
  vAction := 'act_Man_Agendamento';
  inherited;
  try
    Acao := UClassAgendamento.RetornarTipoAcao;

    UClassAgendamento.IniciarCadastroConf(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbAGC_TIPO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendamento.fdqryTB_AGENDAMENTO_CONF), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

end.
