unit UManComissionado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit;

type
  TFrmManComissionado = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtCOM_ID: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtCOM_NOME_DESC: TcxDBTextEdit;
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
  FrmManComissionado: TFrmManComissionado;

implementation

{$R *.dfm}

uses UClassGlobal, UClassComissionado, UDMComissionado;

procedure TFrmManComissionado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' nos Comissionados?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassComissionado.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMComissionado.fdqryTB_COMISSIONADO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManComissionado.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Comissionado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassComissionado.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMComissionado.fdqryTB_COMISSIONADO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManComissionado.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassComissionado.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCOM_NOME_DESC.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMComissionado.fdqryTB_COMISSIONADO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManComissionado.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME / DESCRICAO', dbedtCOM_NOME_DESC.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOM_NOME_DESC.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
