unit UManEstado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls;

type
  TfrmManEstado = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtEST_ID: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtEST_NOME: TcxDBTextEdit;
    dbedtEST_SIGLA: TcxDBTextEdit;
    dbcbbEST_REGIAO: TJvDBComboBox;
    lbl3: TLabel;
    lbl4: TLabel;
    dbcbbEST_PAIS: TcxDBLookupComboBox;
    lbl5: TLabel;
    dbedtEST_ICMS_ALIQ: TJvDBCalcEdit;
    lbl64: TLabel;
    dbedtEST_ICMS_ALIQ_CONS_FINAL: TJvDBCalcEdit;
    lbl6: TLabel;
    dbedtEST_FCP_ALIQ: TJvDBCalcEdit;
    lbl7: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManEstado: TfrmManEstado;

implementation

{$R *.dfm}

uses UClassEstado, UDMEstado, UClassGlobal;

{ TfrmManEstado }

procedure TfrmManEstado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+ TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Estado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassEstado.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEstado.fdqryTB_ESTADO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManEstado.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Estado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassEstado.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEstado.fdqryTB_ESTADO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManEstado.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassEstado.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtEST_NOME.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEstado.fdqryTB_ESTADO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManEstado.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtEST_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEST_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SIGLA', dbedtEST_SIGLA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEST_SIGLA.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'REGIAO', dbcbbEST_REGIAO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbcbbEST_REGIAO.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PAIS', dbcbbEST_PAIS.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbEST_PAIS.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
