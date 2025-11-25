unit UFrmManTekSystemConfiguracao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, cxTextEdit,
  cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  TfrmManTekSystemConfiguracao = class(TFrmManPadrao)
    dbedtETSC_CONTA_CAIXA: TcxDBTextEdit;
    lbl1: TLabel;
    dbedtETSC_JUROS_REC: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtETSC_JUROS_REC_PADRAO: TJvDBCalcEdit;
    lbl4: TLabel;
    dbedtETSC_JUROS_PGTO: TcxDBTextEdit;
    dbedtETSC_JUROS_PGTO_PADRAO: TJvDBCalcEdit;
    lbl6: TLabel;
    dbedtETSC_DESC_REC: TcxDBTextEdit;
    dbedtETSC_DESC_REC_PADRAO: TJvDBCalcEdit;
    lbl8: TLabel;
    dbedtETSC_DESC_CONCEDIDOS: TcxDBTextEdit;
    dbedtETSC_DESC_CONCEDIDOS_PADRAO: TJvDBCalcEdit;
    lbl5: TLabel;
    dbedtETSC_DUPLICATAS_REC_PADRAO: TJvDBCalcEdit;
    dbedtETSC_DUPLICATAS_REC: TcxDBTextEdit;
    lbl9: TLabel;
    dbedtETSC_DUPLICATAS_PGTO: TcxDBTextEdit;
    dbedtETSC_DUPLICATAS_PGTO_PADRAO: TJvDBCalcEdit;
    dbedtETSC_VENDA_VISTA_PADRAO: TJvDBCalcEdit;
    dbedtETSC_VENDA_VISTA: TcxDBTextEdit;
    lbl10: TLabel;
    lbl11: TLabel;
    dbedtETSC_COMPRA_VISTA: TcxDBTextEdit;
    dbedtETSC_COMPRA_VISTA_PADRAO: TJvDBCalcEdit;
    dbedtETSC_CONTA_DESCONTADAS: TcxDBTextEdit;
    lbl7: TLabel;
    lbl12: TLabel;
    dbedtETSC_CONTA_DESCONTADAS_PADRAO: TJvDBCalcEdit;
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
  frmManTekSystemConfiguracao: TfrmManTekSystemConfiguracao;

implementation

{$R *.dfm}

uses UDMFinanceiroTekSystem, UClassGlobal, UClassFinanceiroTekSystem;

procedure TfrmManTekSystemConfiguracao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Configuração?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFinanceiroTekSystem.FinalizarCadastroConfig('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTekSystemConfiguracao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    UClassFinanceiroTekSystem.FinalizarCadastroConfig('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTekSystemConfiguracao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFinanceiroTekSystem.IniciarCadastroConfig(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtETSC_CONTA_CAIXA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFinanceiroTekSystem.fdqryTB_CONFIGURACAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManTekSystemConfiguracao.ValidarCampos(
  var mensagem: string): Boolean;
begin
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA CAIXA', dbedtETSC_CONTA_CAIXA.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtETSC_CONTA_CAIXA.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'JUROS RECEBIDOS', dbedtETSC_CONTA_CAIXA.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtETSC_CONTA_CAIXA.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA CAIXA', dbedtETSC_CONTA_CAIXA.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtETSC_CONTA_CAIXA.SetFocus;
//    Result := False;
//    Exit;
//  end;
  Result := True;
end;

end.
