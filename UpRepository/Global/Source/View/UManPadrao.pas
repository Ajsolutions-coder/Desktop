unit UManPadrao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Buttons, Vcl.ComCtrls,
  Vcl.ExtCtrls, UClassGlobal, ACBrEnterTab, Vcl.AppEvnts, cxStyles, cxClasses,
  ACBrBase, Vcl.StdCtrls, Vcl.Dialogs, System.StrUtils;

type
  TFrmManPadrao = class(TForm)
    pnlControles: TPanel;
    pnlDados: TPanel;
    pgcManutencao: TPageControl;
    tsDadosPrincipais: TTabSheet;
    pnlDadosPrincipais: TPanel;
    ACBrEnterTab: TACBrEnterTab;
    ApplicationEvents: TApplicationEvents;
    btnCancelar: TBitBtn;
    btnConfirmar: TBitBtn;
    btnFechar: TBitBtn;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstylCorSel: TcxStyle;
    constructor Create(AOwner: TComponent; pAcao: String; pAbertura: TParametro);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    Acao: string;
    podeFechar: Boolean;
    ParametroAbertura: TParametro;
    Permissao: TPermissao;
    vAction: string;
  protected
    mensagem: string;
  end;

var
  FrmManPadrao: TFrmManPadrao;

implementation

{$R *.dfm}

procedure TFrmManPadrao.btnCancelarClick(Sender: TObject);
begin
  podeFechar := True;
end;

procedure TFrmManPadrao.btnConfirmarClick(Sender: TObject);
begin
  podeFechar := True;
end;

procedure TFrmManPadrao.btnFecharClick(Sender: TObject);
begin
  btnConfirmar.Click; // Botão fica visivel se ação for VISUALIZAR e chama confirmar
end;

constructor TFrmManPadrao.Create(AOwner: TComponent; pAcao: String; pAbertura: TParametro);
begin
  inherited Create(AOwner);
  Acao := pAcao;
  podeFechar := False;
  ParametroAbertura := pAbertura;
end;

procedure TFrmManPadrao.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := podeFechar;
end;

procedure TFrmManPadrao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12)and(btnConfirmar.Visible)and(btnConfirmar.Enabled) then
  begin
    btnConfirmar.SetFocus;
    btnConfirmar.Click
  end
  else
  if (Key = VK_ESCAPE) and (btnCancelar.Visible) and (btnCancelar.Enabled) then
  begin
    btnCancelar.Click;
  end
  else
  if (Key = VK_ESCAPE) and (btnFechar.Visible) and (btnFechar.Enabled) then
  begin
    btnFechar.SetFocus;
    btnFechar.Click;
  end;
end;

procedure TFrmManPadrao.FormShow(Sender: TObject);
begin
  if (not(TGlobal.GetInstance.UsuarioGerencial)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    if (Permissao.pIncluir = 'N') and (Acao = 'I') then
    begin
      podeFechar := True;
      MessageDlg('Usuário não possui permissão.', mtInformation, [mbOK], 0);
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    if (Permissao.pExcluir = 'N') and (Acao = 'E') then
    begin
      podeFechar := True;
      MessageDlg('Usuário não possui permissão.', mtInformation, [mbOK], 0);
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    if (Permissao.pAlterar = 'N') and (Acao = 'A') then
    begin
      podeFechar := True;
      MessageDlg('Usuário não possui permissão.', mtInformation, [mbOK], 0);
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
  end;

  btnFechar.Visible := (Acao = 'V');
  btnCancelar.Visible := (Acao <> 'V');
  btnConfirmar.Visible := (Acao <> 'V');

  if ((Acao = 'I') or (Acao = 'A')) then
    btnConfirmar.Caption := 'Gravar [F12]'
  else
    btnConfirmar.Caption := 'Confirmar [F12]';

  // configurar controles
  if ((Acao = 'E') or (Acao = 'C') or (Acao = 'P')) then
  begin
    pnlDados.Enabled := False;
    SetFocusedControl(btnConfirmar);
  end
  else
  if (Acao = 'V') then
  begin
    pnlDados.Enabled := False;
    SetFocusedControl(btnFechar);
  end;
  if Acao = 'V' then
    Self.Caption := Self.Caption + ' - VISUALIZAR'
  else
  if  Acao = 'I' then
    Self.Caption := Self.Caption + ' - INCLUIR'
  else
  if  Acao = 'A' then
    Self.Caption := Self.Caption + ' - ALTERAR'
  else
  if  Acao = 'E' then
    Self.Caption := Self.Caption + ' - EXCLUIR'
  else
  if  Acao = 'C' then
    Self.Caption := Self.Caption + ' - CANCELAR';
end;

end.
