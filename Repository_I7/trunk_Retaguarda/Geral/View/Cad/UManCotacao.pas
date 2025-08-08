unit UManCotacao;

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
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, cxTextEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvBaseEdits;

type
  TFrmManCotacao = class(TFrmManPadrao)
    Label1: TLabel;
    dbedtCTC_ID: TcxDBTextEdit;
    lbl11: TLabel;
    dbedtCTC_DATA: TJvDBDateEdit;
    lbl3: TLabel;
    dbedtCTC_VALOR: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManCotacao: TFrmManCotacao;

implementation

{$R *.dfm}

uses UDMColaborador, UDMCotacao, UClassCotacao, UClassGlobal;

procedure TFrmManCotacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCotacao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCotacao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacao.FormShow(Sender: TObject);
begin
   vAction := 'act_Cad_Cotacao';
  inherited;
  try
    UClassCotacao.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCTC_DATA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManCotacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(DMCotacao.fdqryTB_COTACAOCTC_DATA.AsDateTime > 0) then
  begin
    mensagem := 'O campo obrigatório DATA não foi informado - VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTC_DATA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMCotacao.fdqryTB_COTACAOCTC_VALOR.AsCurrency > 0) then
  begin
    mensagem := 'O campo obrigatório VALOR não foi informado - VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTC_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
