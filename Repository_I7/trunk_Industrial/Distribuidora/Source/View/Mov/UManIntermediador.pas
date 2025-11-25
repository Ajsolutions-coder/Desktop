unit UManIntermediador;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxMaskEdit, cxDBEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManIntermediador = class(TFrmManPadrao)
    grpDados: TGroupBox;
    Label1: TLabel;
    dbedtINT_ID: TcxDBTextEdit;
    dbcbbINT_STATUS: TJvDBComboBox;
    Label21: TLabel;
    Label4: TLabel;
    dbedtINT_CNPJ_CPF: TcxDBMaskEdit;
    Label3: TLabel;
    dbedtINT_RAZAO_SOCIAL: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManIntermediador: TfrmManIntermediador;

implementation

uses
  UDMIntermediador, UClassGlobal, UClassIntermediador, UDMAuditoria;

{$R *.dfm}

procedure TfrmManIntermediador.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar a '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+'?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassIntermediador.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMIntermediador.fdqryTB_INTERMEDIADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManIntermediador.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Intermediador?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassIntermediador.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMIntermediador.fdqryTB_INTERMEDIADOR), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManIntermediador.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManIntermediador.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassIntermediador.IniciarCadastro(Acao, ParametroAbertura);
    if (Acao = 'I') then
      dbedtINT_CNPJ_CPF.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMIntermediador.fdqryTB_INTERMEDIADOR), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManIntermediador.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CNPJ', dbedtINT_CNPJ_CPF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtINT_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL', dbedtINT_RAZAO_SOCIAL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtINT_RAZAO_SOCIAL.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
