unit UManMovimentoConta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvDBControls, cxMemo, cxDBEdit, JvToolEdit, cxTextEdit,
  Vcl.Mask, JvExMask, JvBaseEdits, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TFrmManMovimentoConta = class(TFrmManPadrao)
    grpObservacao: TGroupBox;
    dbmmoMOV_OBSERVACAO: TcxDBMemo;
    pnlMovConta: TPanel;
    lbl1: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl6: TLabel;
    lbl13: TLabel;
    btnAlterarContaDebito: TSpeedButton;
    btnIncluirConta: TSpeedButton;
    lbl14: TLabel;
    lblCodigoOrigem: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    btnAlterarContaCredito: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Label3: TLabel;
    Label4: TLabel;
    dbedtMOV_ID: TcxDBTextEdit;
    dbcbbMOV_STATUS: TJvDBComboBox;
    dbedtMOV_VALOR: TJvDBCalcEdit;
    dbedtMOV_HISTORICO: TcxDBTextEdit;
    edtDescricaoContaDebito: TcxTextEdit;
    dbcbbMOV_COMPENSADO: TJvDBComboBox;
    pnlDatas: TPanel;
    lbl5: TLabel;
    lbl4: TLabel;
    lbl2: TLabel;
    dbedtMOV_DT_AGENDADO: TJvDBDateEdit;
    dbedtMOV_DT_COMPENSADO: TJvDBDateEdit;
    dbedtMOV_DT_EMISSAO: TJvDBDateEdit;
    dbedtMOV_DT_LANCAMENTO: TcxDBTextEdit;
    dbedtMOV_ID_ORIGEM: TcxDBTextEdit;
    edtDescricaoContaCredito: TcxTextEdit;
    dbedtMOV_CONTA_DEBITO: TJvDBComboEdit;
    dbedtMOV_CONTA_CREDITO: TJvDBComboEdit;
    edtCodigoContaDebito: TcxTextEdit;
    edtCodigoContaCredito: TcxTextEdit;
    dbedtMOV_ORIGEM: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtMOV_CONTA_DEBITOExit(Sender: TObject);
    procedure dbedtMOV_CONTA_CREDITOExit(Sender: TObject);
    procedure btnIncluirContaClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure btnAlterarContaDebitoClick(Sender: TObject);
    procedure btnAlterarContaCreditoClick(Sender: TObject);
    procedure dbedtMOV_CONTA_DEBITOButtonClick(Sender: TObject);
    procedure dbedtMOV_CONTA_CREDITOButtonClick(Sender: TObject);
    procedure dbedtMOV_CONTA_DEBITOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtMOV_CONTA_CREDITOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbMOV_COMPENSADOExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosPlanoContasDebito();
    procedure CarregarDadosPlanoContasCredito();
    procedure AjustarControlesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManMovimentoConta: TFrmManMovimentoConta;

implementation

{$R *.dfm}

uses UDMMovimentoConta, UClassMovimentoConta, UClassGlobal, UClassPlanoContas,
  UManPlanoContas, UntPesquisar, UDMPlanoContas;

procedure TFrmManMovimentoConta.AjustarControlesTela(pSituacao: string);
begin
   if (pSituacao = 'SHOW') then
  begin
    CarregarDadosPlanoContasDebito;
    CarregarDadosPlanoContasCredito;
    pnlMovConta.Enabled := (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ORIGEM.AsString = 'MANUAL');
    dbedtMOV_VALOR.Enabled := (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ORIGEM.AsString = 'MANUAL');
    dbcbbMOV_COMPENSADO.Enabled := (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ORIGEM.AsString = 'MANUAL');
    dbedtMOV_HISTORICO.Enabled := (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_ORIGEM.AsString = 'MANUAL');
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if (dbedtMOV_CONTA_DEBITO.Enabled) and (pnlMovConta.Enabled) then
        dbedtMOV_CONTA_DEBITO.SetFocus;
    end;
  end
  else
  if (pSituacao = 'COMP') then
  begin
    if (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_COMPENSADO.AsString = 'S') then
    begin
      dbedtMOV_DT_COMPENSADO.Enabled := True;
      dbedtMOV_DT_AGENDADO.Enabled := False;
      dbedtMOV_DT_COMPENSADO.SetFocus;
    end
    else
    begin
      dbedtMOV_DT_COMPENSADO.Enabled := False;
      dbedtMOV_DT_AGENDADO.Enabled := True;
      dbedtMOV_DT_AGENDADO.SetFocus;
    end;
  end;
end;

procedure TFrmManMovimentoConta.btnAlterarContaCreditoClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtMOV_CONTA_CREDITO.SetFocus;
  end;
end;

procedure TFrmManMovimentoConta.btnAlterarContaDebitoClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtMOV_CONTA_DEBITO.SetFocus;
  end;
end;

procedure TFrmManMovimentoConta.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Movimento de Conta?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassMovimentoConta.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoConta.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Movimento de Conta?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassMovimentoConta.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoConta.btnIncluirContaClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

procedure TFrmManMovimentoConta.CarregarDadosPlanoContasCredito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoContaCredito.Clear;
  edtDescricaoContaCredito.Clear;
  if not(DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.Clear;
        dbedtMOV_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.Clear;
        dbedtMOV_CONTA_CREDITO.SetFocus;
        Exit;
      end;
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoContaCredito.Text := vPlanoContas.pCodigo;
    edtDescricaoContaCredito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManMovimentoConta.CarregarDadosPlanoContasDebito;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoContaDebito.Clear;
  edtDescricaoContaDebito.Clear;
  if not(DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.Clear;
        dbedtMOV_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.Clear;
        dbedtMOV_CONTA_DEBITO.SetFocus;
        Exit;
      end;
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoContaDebito.Text := vPlanoContas.pCodigo;
    edtDescricaoContaDebito.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManMovimentoConta.dbcbbMOV_COMPENSADOExit(Sender: TObject);
begin
  inherited;
  // Se sim status COMPENSADO, DT. Agendamento NULL e informar DT Compensação
  // Se Não Status AGENDADO, Informa DT. Agendamento e Dt Compensação Null
  if (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_COMPENSADO.AsString = 'S') then
  begin
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_STATUS.AsString := 'P';
    if (DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_COMPENSADO.AsDateTime = 0) then
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_COMPENSADO.AsDateTime := getDate;
  end
  else
  begin
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_STATUS.AsString := 'A';
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_AGENDADO.AsDateTime := getDate;
    DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_DT_COMPENSADO.Clear;
  end;
  AjustarControlesTela('COMP');
end;

procedure TFrmManMovimentoConta.dbedtMOV_CONTA_CREDITOButtonClick(
  Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContasCredito;
      dbedtMOV_CONTA_CREDITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManMovimentoConta.dbedtMOV_CONTA_CREDITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContasCredito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoConta.dbedtMOV_CONTA_CREDITOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtMOV_CONTA_CREDITO.Text = EmptyStr) then
    dbedtMOV_CONTA_CREDITOButtonClick(sender);
end;

procedure TFrmManMovimentoConta.dbedtMOV_CONTA_DEBITOButtonClick(
  Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMMovimentoConta.fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContasDebito;
      dbedtMOV_CONTA_DEBITO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManMovimentoConta.dbedtMOV_CONTA_DEBITOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContasDebito;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoConta.dbedtMOV_CONTA_DEBITOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtMOV_CONTA_DEBITO.Text = EmptyStr) then
    dbedtMOV_CONTA_DEBITOButtonClick(sender);
end;

procedure TFrmManMovimentoConta.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassMovimentoConta.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoConta.fdqryTB_MOVIMENTO_CONTA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManMovimentoConta.SpeedButton2Click(Sender: TObject);
begin
  inherited;
  btnIncluirContaClick(Sender);
end;

function TFrmManMovimentoConta.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
