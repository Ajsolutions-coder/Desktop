unit UManSpedPISCOFINSPlanoContas;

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
  dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, Vcl.Menus, cxButtons;

type
  TfrmManSpedPisCofinsPlanoContas = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtSPCP_ID: TcxDBTextEdit;
    dbedtSPCP_NOME_CTA: TcxDBTextEdit;
    dbedtSPCP_COD_CTA: TcxDBTextEdit;
    lbl3: TLabel;
    dbcbbSPCP_IND_CTA: TJvDBComboBox;
    lbl5: TLabel;
    dbcbbSPCP_COD_NAT_CC: TJvDBComboBox;
    Label1: TLabel;
    dbedtSPCP_NIVEL: TcxDBTextEdit;
    Label2: TLabel;
    dbedtSPCP_COD_CTA_REF: TcxDBTextEdit;
    lbl4: TLabel;
    dbedtSPCP_DT_ALT: TJvDBDateEdit;
    lbl65: TLabel;
    dbcbbSPCP_STATUS: TJvDBComboBox;
    lbl6: TLabel;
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
  frmManSpedPisCofinsPlanoContas: TfrmManSpedPisCofinsPlanoContas;

implementation

uses
  UDMSpedPisCofinsPlanoContas, UClassGlobal, UClassSpedPisCofinsPlanoContas;

{$R *.dfm}

procedure TfrmManSpedPisCofinsPlanoContas.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Plano de Contas?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSpedPisCofinsPlanoContas.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSpedPisCofinsPlanoContas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Plano de Contas?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSpedPisCofinsPlanoContas.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSpedPisCofinsPlanoContas.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSpedPisCofinsPlanoContas.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      dbcbbSPCP_STATUS.SetFocus;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedPisCofinsPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManSpedPisCofinsPlanoContas.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO PLANO', dbedtSPCP_COD_CTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSPCP_COD_CTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtSPCP_NOME_CTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSPCP_NOME_CTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NATUREZA', dbcbbSPCP_COD_NAT_CC.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbSPCP_COD_NAT_CC.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO', dbcbbSPCP_IND_CTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbSPCP_IND_CTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÍVEL', dbedtSPCP_NIVEL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSPCP_NIVEL.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
