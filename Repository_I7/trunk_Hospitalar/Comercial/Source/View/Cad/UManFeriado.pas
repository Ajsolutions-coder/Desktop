unit UManFeriado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  JvDBControls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmManFeriado = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtFER_ID: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtFER_DESCRICAO: TcxDBTextEdit;
    dbedtFER_DIA: TJvDBCalcEdit;
    lbl20: TLabel;
    dbedtFER_MES: TJvDBCalcEdit;
    lbl3: TLabel;
    dbedtFER_ANO: TJvDBCalcEdit;
    lbl4: TLabel;
    lbl28: TLabel;
    dbcbbFER_REPETIR_ANOS: TJvDBComboBox;
    dbcbbFER_TIPO: TJvDBComboBox;
    lbl5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbFER_REPETIR_ANOSExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManFeriado: TfrmManFeriado;

implementation

{$R *.dfm}

uses UDMFeriado, UClassFeriado, UClassGlobal;

{ TfrmManFeriado }

procedure TfrmManFeriado.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    if (DMFeriado.fdqryTB_FERIADOSFER_REPETIR_ANOS.AsString = 'N') then
    begin
      dbedtFER_ANO.Enabled := True;
    end
    else
    begin
      dbedtFER_ANO.Enabled := False;
      DMFeriado.fdqryTB_FERIADOSFER_ANO.AsInteger := 0;
    end;
  end;
end;

procedure TfrmManFeriado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Feriado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFeriado.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFeriado.fdqryTB_FERIADOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFeriado.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Feriado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFeriado.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFeriado.fdqryTB_FERIADOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFeriado.dbcbbFER_REPETIR_ANOSExit(Sender: TObject);
begin
  inherited;
  AjustarControleTela('SHOW');
end;

procedure TfrmManFeriado.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFeriado.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      dbedtFER_DESCRICAO.SetFocus;
      AjustarControleTela('SHOW');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFeriado.fdqryTB_FERIADOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManFeriado.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtFER_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFER_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DIA', dbedtFER_DIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFER_DIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MES', dbedtFER_MES.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFER_MES.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
