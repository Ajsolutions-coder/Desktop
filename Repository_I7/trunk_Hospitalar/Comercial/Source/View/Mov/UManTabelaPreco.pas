unit UManTabelaPreco;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,

  cxContainer, cxTextEdit, cxDBEdit, JvCombobox,
  JvDBCombobox, JvBaseEdits, JvDBControls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, JvExStdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManTabelaPreco = class(TFrmManPadrao)
    grpDados: TGroupBox;
    lbl1: TLabel;
    dbedtTBP_ID: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtTBP_DESCRICAO: TcxDBTextEdit;
    lbl44: TLabel;
    dbedtTBP_DESCONTO_ACRESCIMO: TJvDBCalcEdit;
    dbcbbTBP_TIPO: TJvDBComboBox;
    lbl37: TLabel;
    dbcbbTBP_STATUS: TJvDBComboBox;
    Label1: TLabel;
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
  frmManTabelaPreco: TfrmManTabelaPreco;

implementation

{$R *.dfm}

uses UDMTabelaPreco, UClassTabelaPreco, UClassGlobal;

procedure TfrmManTabelaPreco.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Tabela de Preço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassTabelaPreco.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaFormaPagto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os forma pagamento de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Tabela de Preço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTabelaPreco.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Tabela_Preco';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_TABELA_PRECO', 'tbp_empresa');

    UClassTabelaPreco.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtTBP_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManTabelaPreco.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtTBP_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTBP_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO', dbcbbTBP_TIPO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbTBP_TIPO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PORCENTAGEM', dbedtTBP_DESCONTO_ACRESCIMO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTBP_DESCONTO_ACRESCIMO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
