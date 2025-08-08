unit UManAgendamentoHorario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit,
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, Vcl.Buttons,
  cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxSpinEdit, cxTimeEdit, JvMaskEdit, JvSpin,
  JvDBSpinEdit, cxMemo, JvExStdCtrls, JvCombobox, JvDBCombobox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TfrmManAgendamentoHorario = class(TFrmManPadrao)
    grp1: TGroupBox;
    lbl2: TLabel;
    dbedtAGD_CLIENTE: TJvDBComboEdit;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    edtNomeCliente: TcxTextEdit;
    lbl3: TLabel;
    dbedtAGD_DT_AGENDAMENTO: TJvDBDateEdit;
    lbl4: TLabel;
    cxdbtmdtAGD_HR_AGENDAMENTO: TcxDBTimeEdit;
    dbedtAGD_MESSAGE: TcxDBMemo;
    lbl6: TLabel;
    Label1: TLabel;
    edtDiaSemana: TcxTextEdit;
    Label21: TLabel;
    dbcbbAGD_STATUS: TJvDBComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtAGD_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtAGD_CLIENTEExit(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure dbedtAGD_DT_AGENDAMENTOChange(Sender: TObject);
    procedure dbedtAGD_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCliente();
    procedure AjustarControlesTela;

  public
    { Public declarations }
  end;

var
  frmManAgendamentoHorario: TfrmManAgendamentoHorario;

implementation

uses
  UDMAgendamento, UClassGlobal, UClassAgendamento, UntPesquisar, UManCliente, UDMCliente, UClassCliente;

{$R *.dfm}

{ TfrmManAgendamentoHorario }

procedure TfrmManAgendamentoHorario.AjustarControlesTela;
begin
  CarregarDadosCliente;
  dbedtAGD_DT_AGENDAMENTOChange(Self);
end;

procedure TfrmManAgendamentoHorario.btnAlterarClienteClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMAgendamento.fdqryTB_AGENDAMENTOAGD_CLIENTE.AsInteger > 0))then
    Exit;
  vAbertura.pInteger01 := DMAgendamento.fdqryTB_AGENDAMENTOAGD_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAbertura);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbedtAGD_CLIENTE.SetFocus;
  end;
end;

procedure TfrmManAgendamentoHorario.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Horário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassAgendamento.FinalizarCadastro('CAN', Acao);
    Self.ModalResult := mrCancel;
    //Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendamento.fdqryTB_AGENDAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAgendamentoHorario.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Horário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassAgendamento.FinalizarCadastro('CON', Acao);
    Self.ModalResult := mrok;
    //Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendamento.fdqryTB_AGENDAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAgendamentoHorario.btnIncluirClienteClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAbertura);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbedtAGD_CLIENTE.SetFocus;
  end;
end;

procedure TfrmManAgendamentoHorario.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (DMAgendamento.fdqryTB_AGENDAMENTOAGD_CLIENTE.AsString = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMAgendamento.fdqryTB_AGENDAMENTOAGD_CLIENTE.AsInteger);
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      DMAgendamento.fdqryTB_AGENDAMENTOAGD_CLIENTE.Clear;
      edtNomeCliente.Clear;
      dbedtAGD_CLIENTE.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManAgendamentoHorario.dbedtAGD_CLIENTEButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMAgendamento.fdqryTB_AGENDAMENTOAGD_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TfrmManAgendamentoHorario.dbedtAGD_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAgendamentoHorario.dbedtAGD_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtAGD_CLIENTE.text = EmptyStr) then
    dbedtAGD_CLIENTEButtonClick(self);
end;

procedure TfrmManAgendamentoHorario.dbedtAGD_DT_AGENDAMENTOChange(Sender: TObject);
const
  vSemana : Array [1..7] of String = ('DOMINGO',
                                      'SEGUNDA-FERIA',
                                      'TERÇA-FEIRA',
                                      'QUARTA-FEIRA',
                                      'QUINTA-FEIRA',
                                      'SEXTA-FEIRA',
                                      'SABADO');
var
    DiaSem : Word;
begin
    DiaSem := DayOfWeek(dbedtAGD_DT_AGENDAMENTO.Date);
    edtDiaSemana.Text := vSemana[DiaSem];
end;

procedure TfrmManAgendamentoHorario.FormShow(Sender: TObject);
begin
  vAction := 'act_Man_Agendamento';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_AGENDAMENTO', 'agd_empresa');

    UClassAgendamento.IniciarCadastro(Acao, ParametroAbertura);

    AjustarControlesTela;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtAGD_DT_AGENDAMENTO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendamento.fdqryTB_AGENDAMENTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManAgendamentoHorario.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
