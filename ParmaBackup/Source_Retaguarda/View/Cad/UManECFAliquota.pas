unit UManECFAliquota;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls;

type
  TfrmManECFAliquota = class(TFrmManPadrao)
    dbedtECFA_ID: TcxDBTextEdit;
    lblCodigo: TLabel;
    dbedtECFA_DESCRICAO: TcxDBTextEdit;
    lblDescricao: TLabel;
    dbcbbECFA_STATUS: TJvDBComboBox;
    lblStatus: TLabel;
    lbl11: TLabel;
    dbcbbECFA_ICMS_CST: TJvDBComboBox;
    Label1: TLabel;
    dbedtECFA_INDICE: TcxDBTextEdit;
    dbedtECFA_ICMS_ISS: TJvDBCalcEdit;
    lbl18: TLabel;
    dbcbbECFA_TIPO_ALIQUOTA1: TJvDBComboBox;
    Label2: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
  public
    { Public declarations }
  end;

var
  frmManECFAliquota: TfrmManECFAliquota;

implementation

{$R *.dfm}

uses UDMECFAliquota, UClassECFAliquota, UClassAuditoria, UClassGlobal,
  UDMAuditoria;

procedure TfrmManECFAliquota.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  //tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TfrmManECFAliquota.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Alíquota?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassECFAliquota.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECFAliquota.fdqryTB_ECF_ALIQUOTA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECFAliquota.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Alíquota?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassECFAliquota.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECFAliquota.fdqryTB_ECF_ALIQUOTA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECFAliquota.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassECFAliquota.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbECFA_STATUS.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECFAliquota.fdqryTB_ECF_ALIQUOTA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManECFAliquota.ValidarCampos(var mensagem: string): Boolean;
begin
  // Validar NOME
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtECFA_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMECFAliquota.fdqryTB_ECF_ALIQUOTAECFA_DESCRICAO.Clear;
    dbedtECFA_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
