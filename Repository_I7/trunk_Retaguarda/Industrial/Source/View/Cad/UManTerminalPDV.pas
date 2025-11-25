unit UManTerminalPDV;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit;

type
  TFrmManTerminalPDV = class(TFrmManPadrao)
    Label1: TLabel;
    dbedtTPDV_ID: TcxDBTextEdit;
    Label2: TLabel;
    dbedtTPDV_NOME: TcxDBTextEdit;
    dbedtTPDV_IP: TcxDBTextEdit;
    lblIP: TLabel;
    Label3: TLabel;
    dbedtTPDV_CAMINHO: TcxDBTextEdit;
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
  FrmManTerminalPDV: TFrmManTerminalPDV;

implementation

{$R *.dfm}

uses UClassGlobal, UDMTerminalPDV, UClassComunicaPDV;

procedure TFrmManTerminalPDV.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' nos Terminais de PDV?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassComunicaPDV.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTerminalPDV.fdqryTB_TERMINAL_PDV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTerminalPDV.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Terminal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassComunicaPDV.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTerminalPDV.fdqryTB_TERMINAL_PDV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTerminalPDV.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassComunicaPDV.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtTPDV_NOME.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTerminalPDV.fdqryTB_TERMINAL_PDV), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManTerminalPDV.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtTPDV_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTPDV_NOME.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'IP', dbedtTPDV_IP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTPDV_IP.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAMINHO', dbedtTPDV_CAMINHO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTPDV_CAMINHO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
