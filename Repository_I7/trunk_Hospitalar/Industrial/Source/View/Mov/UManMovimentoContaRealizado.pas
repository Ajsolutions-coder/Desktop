unit UManMovimentoContaRealizado;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxMemo,
  cxDBEdit, JvDBControls, JvToolEdit, cxTextEdit, Vcl.Mask, JvExMask,
  JvBaseEdits, JvExStdCtrls, JvCombobox, JvDBCombobox, UDMMovContaRealizado,
  UClassMovContaRealizado, UClassGlobal, UClassPlanoContas, UntPesquisar,
  UDMPlanoContas;

type
  TFrmManMovimentoContaRealizado = class(TFrmManPadrao)
    pnlMovConta: TPanel;
    lbl1: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    btnAlterarContaDebito: TSpeedButton;
    btnIncluirConta: TSpeedButton;
    Label3: TLabel;
    dbedtMOVR_SEQUENCIA: TcxDBTextEdit;
    dbcbbMOVR_TIPO: TJvDBComboBox;
    dbedtMOVR_VALOR: TJvDBCalcEdit;
    edtDescricaoContaDebito: TcxTextEdit;
    dbedtMOVR_PLANO_CONTAS: TJvDBComboEdit;
    edtCodigoContaDebito: TcxTextEdit;
    lbl2: TLabel;
    dbedtMOVR_DT_EMISSAO: TJvDBDateEdit;
    Label1: TLabel;
    dbcbbMOVR_DOC_ORIGEM: TJvDBComboBox;
    Label2: TLabel;
    dbedtMOVR_DOC_ID_ORIGEM: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtMOVR_PLANO_CONTASExit(Sender: TObject);
    procedure dbedtMOVR_PLANO_CONTASButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosPlanoContas;
    procedure AjustarControlesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManMovimentoContaRealizado: TFrmManMovimentoContaRealizado;

implementation

{$R *.dfm}

procedure TFrmManMovimentoContaRealizado.AjustarControlesTela(
  pSituacao: string);
begin

end;

procedure TFrmManMovimentoContaRealizado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Movimento de Conta?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassMovContaRealizado.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaRealizado.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Movimento de Conta?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassMovContaRealizado.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaRealizado.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoContaDebito.Clear;
  edtDescricaoContaDebito.Clear;
  if not(DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS.Clear;
        dbedtMOVR_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS.Clear;
        dbedtMOVR_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoContaDebito.Text := vPlanoContas.pCodigo;
    edtDescricaoContaDebito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManMovimentoContaRealizado.dbedtMOVR_PLANO_CONTASButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContas;
      dbedtMOVR_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManMovimentoContaRealizado.dbedtMOVR_PLANO_CONTASExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaRealizado.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassMovContaRealizado.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManMovimentoContaRealizado.ValidarCampos(
  var mensagem: string): Boolean;
begin
  Result := False;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PLANO CONTAS', DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_PLANO_CONTAS.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtMOVR_PLANO_CONTAS.SetFocus;
    Exit;
  end;
  if not(DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_DT_EMISSAO.AsDateTime > 0) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := ' O campo obrigatório DT. EMISSÃO está em branco! - VERIFIQUE';
    dbedtMOVR_DT_EMISSAO.SetFocus;
    Exit;
  end;
  if not(DMMovContaRealizado.fdqryTB_MOV_CONTA_REALIZADOMOVR_VALOR.AsCurrency > 0) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := ' O campo obrigatório VALOR deve ser maior que zero! - VERIFIQUE';
    dbedtMOVR_VALOR.SetFocus;
    Exit;
  end;
  Result := True;
end;

end.
