unit UManCfopGrupo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit,
  cxDBEdit;

type
  TFrmManCfopGrupo = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtCFOPG_DESCRICAO: TcxDBTextEdit;
    dbedtCFOPG_ID: TcxDBTextEdit;
    Label21: TLabel;
    dbcbbCFOP_ENTRADA_SAIDA: TJvDBComboBox;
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
  FrmManCfopGrupo: TFrmManCfopGrupo;

implementation

{$R *.dfm}

uses UDMCfopGrupo, UClassCFOPGrupo, UClassGlobal;

procedure TFrmManCfopGrupo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Grupo de CFOP?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCFOPGrupo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCFOPGrupo.fdqryTB_CFOP_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCfopGrupo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Grupo de CFOP?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCFOPGrupo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCFOPGrupo.fdqryTB_CFOP_GRUPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCfopGrupo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCFOPGrupo.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCFOPG_ID.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCFOPGrupo.fdqryTB_CFOP_GRUPO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManCfopGrupo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtCFOPG_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCFOPG_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
