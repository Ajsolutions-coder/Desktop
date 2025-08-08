unit UManFxCaixaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits, JvDBControls;

type
  TfrmManFxCaixaItem = class(TFrmManPadrao)
    lbl10: TLabel;
    Label2: TLabel;
    dbedtFHCI_VALOR_MOEDA: TJvDBCalcEdit;
    dbcbbFHCI_ESPECIE_MOEDA: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManFxCaixaItem: TfrmManFxCaixaItem;

implementation

uses
  UClassFechamentoCaixa, UClassGlobal, UDMFechamentoCaixa;

{$R *.dfm}

procedure TfrmManFxCaixaItem.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage   := tsDadosPrincipais;
    pnlDados.Enabled           := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or ((Acao = 'A'));
    if ((Acao = 'I') or ((Acao = 'A'))) then
      dbcbbFHCI_ESPECIE_MOEDA.SetFocus;
  end;
end;

procedure TfrmManFxCaixaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Tipo da Moeda?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFechamentoCaixa.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFxCaixaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Tipo de Moeda?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFechamentoCaixa.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManFxCaixaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFechamentoCaixa.IniciarCadastroItem(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCaixa.fdqryTB_FECHAMENTO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;


function TfrmManFxCaixaItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR (R$)', dbedtFHCI_VALOR_MOEDA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFHCI_VALOR_MOEDA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
