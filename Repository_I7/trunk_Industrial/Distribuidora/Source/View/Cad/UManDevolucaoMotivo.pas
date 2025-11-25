unit UManDevolucaoMotivo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls;

type
  TFrmManDevolucaoMotivo = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtDEVM_DESCRICAO: TcxDBTextEdit;
    dbedtDEVM_ID: TcxDBTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    SpeedButton1: TSpeedButton;
    btnIncluirConta: TSpeedButton;
    Label5: TLabel;
    edtDescricaoPlanoContas: TcxTextEdit;
    dbedtDEVM_PLANO_CONTA: TJvDBComboEdit;
    edtCodigoPlanoContas: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirContaClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure dbedtDEVM_PLANO_CONTAButtonClick(Sender: TObject);
    procedure dbedtDEVM_PLANO_CONTAExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosPlanoContas();
  public
    { Public declarations }
  end;

var
  FrmManDevolucaoMotivo: TFrmManDevolucaoMotivo;

implementation

{$R *.dfm}

uses UDMDevolucaoMotivo, UClassDevolucaoMotivo, UClassGlobal, UManPlanoContas,
  UClassPlanoContas, UntPesquisar, UDMPlanoContas;

procedure TFrmManDevolucaoMotivo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Motivo de Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassDevolucaoMotivo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDevolucaoMotivo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Motivo de Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDevolucaoMotivo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDevolucaoMotivo.btnIncluirContaClick(Sender: TObject);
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

procedure TFrmManDevolucaoMotivo.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoPlanoContas.Clear;
  edtDescricaoPlanoContas.Clear;
  if not(DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA.Clear;
        edtCodigoPlanoContas.Clear;
        edtDescricaoPlanoContas.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA.Clear;
        dbedtDEVM_PLANO_CONTA.SetFocus;
        Exit;
      end;
      DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA.AsInteger := vPlanoContas.pId;
    end;
    edtCodigoPlanoContas.Text  := vPlanoContas.pCodigo;
    edtDescricaoPlanoContas.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManDevolucaoMotivo.dbedtDEVM_PLANO_CONTAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContas;
      dbedtDEVM_PLANO_CONTA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManDevolucaoMotivo.dbedtDEVM_PLANO_CONTAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDevolucaoMotivo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDevolucaoMotivo.IniciarCadastro(Acao, ParametroAbertura);
    CarregarDadosPlanoContas;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtDEVM_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManDevolucaoMotivo.SpeedButton1Click(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMDevolucaoMotivo.fdqryTB_DEVOLUCAO_MOTIVODEVM_PLANO_CONTA.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtDEVM_PLANO_CONTA.SetFocus;
  end;
end;

function TFrmManDevolucaoMotivo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtDEVM_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtDEVM_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
