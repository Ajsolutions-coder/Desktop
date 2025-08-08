unit UManProcedimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxTextEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, Vcl.Menus, cxButtons;

type
  TfrmManProcedimento = class(TFrmManPadrao)
    lbl2: TLabel;
    dbedtPRO_NO_PROCEDIMENTO: TcxDBTextEdit;
    dbcbbPRO_STATUS: TJvDBComboBox;
    lbl17: TLabel;
    lbl3: TLabel;
    dbcbbPRO_TP_COMPLEXIBILIDADE: TJvDBComboBox;
    lbl4: TLabel;
    dbedtPRO_CO_PROCEDIMENTO: TcxDBTextEdit;
    dbcbbPRO_TP_SEXO: TJvDBComboBox;
    lbl5: TLabel;
    dbedtPRO_QT_MAXIMA_EXECUCAO: TcxDBTextEdit;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtPRO_QT_DIAS_PERMANENCIA: TcxDBTextEdit;
    lbl8: TLabel;
    dbedtPRO_QT_PONTOS: TcxDBTextEdit;
    lbl9: TLabel;
    dbedtPRO_VL_IDADE_MINIMA: TcxDBTextEdit;
    dbedtPRO_VL_IDADE_MAXIMA: TcxDBTextEdit;
    lbl10: TLabel;
    lbl44: TLabel;
    dbedtPRO_VL_SH: TJvDBCalcEdit;
    lbl11: TLabel;
    dbedtPRO_VL_SA: TJvDBCalcEdit;
    lbl12: TLabel;
    dbedtPRO_VL_SP: TJvDBCalcEdit;
    lbl13: TLabel;
    dbcbbPRO_CO_FINANCIAMENTO: TJvDBComboBox;
    dbedtPRO_CO_RUBRICA: TcxDBTextEdit;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtDT_COMPETENCIA: TcxDBTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManProcedimento: TfrmManProcedimento;

implementation

uses
  UDMProcedimento, UClassGlobal, UClassProcedimento;

{$R *.dfm}

{ TfrmManProcedimento }

procedure TfrmManProcedimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Procedimento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProcedimento.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProcedimento.fdqryTB_PROCEDIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProcedimento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Procedimento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProcedimento.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProcedimento.fdqryTB_PROCEDIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProcedimento.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Procedimento';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PROCEDIMENTO', 'pro_empresa');

    UClassProcedimento.IniciarCadastro(Acao, ParametroAbertura);

    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));

    if (Acao = 'I') then
      dbedtPRO_CO_PROCEDIMENTO.SetFocus;

    if (Acao = 'A') then
    begin
      dbedtPRO_CO_PROCEDIMENTO.Enabled := False;
      dbcbbPRO_STATUS.SetFocus;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProcedimento.fdqryTB_PROCEDIMENTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;

end;

function TfrmManProcedimento.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
