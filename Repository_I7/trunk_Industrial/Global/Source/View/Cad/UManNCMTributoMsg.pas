unit UManNCMTributoMsg;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxMemo, cxDBEdit, cxTextEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, ACBrBase, ACBrEnterTab;

type
  TFrmManNCMTributoMsg = class(TFrmManPadrao)
    Label1: TLabel;
    dbedtNCMG_ID: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    dbmmoNMSG_MESAGEM: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManNCMTributoMsg: TFrmManNCMTributoMsg;

implementation

{$R *.dfm}

uses UDMNCMTributoMsg, UClassNCMTributoMsg, UClassGlobal;

procedure TFrmManNCMTributoMsg.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Mensagem?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNCMTributoMsg.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributoMsg.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Mensagem?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNCMTributoMsg.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributoMsg.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNCMTributoMsg.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtNCMG_ID.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManNCMTributoMsg.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MENSAGEM', DMNCMTributoMsg.fdqryTB_NCM_TRIBUTO_MSGNMSG_MENSAGEM.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmmoNMSG_MESAGEM.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
