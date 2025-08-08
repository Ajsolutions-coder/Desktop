unit UManVeiculoManutencao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, JvDBControls, cxMemo, cxDBEdit, Vcl.Mask,
  JvExMask, JvBaseEdits, cxTextEdit;

type
  TFrmManVeiculoManutencao = class(TFrmManPadrao)
    Label2: TLabel;
    Label9: TLabel;
    lbl45: TLabel;
    lbl46: TLabel;
    dbedtVEIM_DESCRICAO: TcxDBTextEdit;
    dbedtVEIM_SEQUENCIA: TcxDBTextEdit;
    dbedtVEIM_KM_VEICULO: TJvDBCalcEdit;
    dbedtVEIM_VALOR: TJvDBCalcEdit;
    grpObservacao: TGroupBox;
    dbmmoVEIM_OBSERVACAO: TcxDBMemo;
    Label6: TLabel;
    dbedtVEIM_DT_MANUTENCAO: TJvDBDateEdit;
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
  FrmManVeiculoManutencao: TFrmManVeiculoManutencao;

implementation

{$R *.dfm}

uses UDMVeiculo, UClassGlobal, UClassVeiculo;

procedure TFrmManVeiculoManutencao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Manutenção do Veículo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassVeiculo.FinalizarCadastroManutencao('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVeiculo.fdqryTB_VEICULO_MANUTENCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManVeiculoManutencao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Manutenção do Veículo ?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassVeiculo.FinalizarCadastroManutencao('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVeiculo.fdqryTB_VEICULO_MANUTENCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManVeiculoManutencao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassVeiculo.IniciarCadastroManutencao(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtVEIM_DT_MANUTENCAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVeiculo.fdqryTB_VEICULO_MANUTENCAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManVeiculoManutencao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtVEIM_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVEIM_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
