unit UManOcorrencia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, cxTextEdit, cxDBEdit, JvBaseEdits;

type
  TfrmManOcorrencia = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl8: TLabel;
    dbedtOCO_DESCRICAO: TcxDBTextEdit;
    dbedtOCO_ID: TcxDBTextEdit;
    dbcbbOCO_STATUS: TJvDBComboBox;
    dbcbbOCO_TIPO: TJvDBComboBox;
    lbl2: TLabel;
    dbcbbOCO_FATOR: TJvDBComboBox;
    lbl4: TLabel;
    dbedtOCO_VALOR: TJvDBCalcEdit;
    lbl44: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManOcorrencia: TfrmManOcorrencia;

implementation

{$R *.dfm}

uses UDMOcorrencia, UClassOcorrencia, UClassGlobal;

procedure TfrmManOcorrencia.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtOCO_DESCRICAO.SetFocus;
end;

procedure TfrmManOcorrencia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Ocorrência?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassOcorrencia.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOcorrencia.fdqryTB_OCORRENCIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOcorrencia.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Ocorrência?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOcorrencia.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOcorrencia.fdqryTB_OCORRENCIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOcorrencia.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOcorrencia.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOcorrencia.fdqryTB_OCORRENCIA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManOcorrencia.ValidarCampos(var mensagem: string): Boolean;
begin
  // Validar DESCRIÇÃO
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtOCO_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_DESCRICAO.Clear;
    dbedtOCO_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;

  // Validar TIPO
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO', dbcbbOCO_TIPO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_TIPO.Clear;
    dbcbbOCO_TIPO.SetFocus;
    Result := False;
    Exit;
  end;

  // Validar FATOR
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FATOR', dbcbbOCO_FATOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMOcorrencia.fdqryTB_OCORRENCIAOCO_FATOR.Clear;
    dbcbbOCO_FATOR.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
