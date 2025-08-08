unit UManSelecionarCuponsIncluir;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvBaseEdits;

type
  TfrmManSelecionarCuponsIncluir = class(TFrmManPadrao)
    lbl1: TLabel;
    dbedtNFC_ID: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtNFC_NUMERO_CUPOM: TJvDBCalcEdit;
    dbedtNFC_DT_VENDA: TJvDBDateEdit;
    lbl3: TLabel;
    lblNumeroSerie: TLabel;
    dbcbbNFC_ECF: TJvDBComboEdit;
    edtDescricaoNatOp: TcxTextEdit;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl7: TLabel;
    edt1: TcxTextEdit;
    edtValorCupom: TJvCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManSelecionarCuponsIncluir: TfrmManSelecionarCuponsIncluir;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassGlobal, UClassSelecionarCupons;

procedure TfrmManSelecionarCuponsIncluir.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtNFC_NUMERO_CUPOM.SetFocus;
end;

procedure TfrmManSelecionarCuponsIncluir.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Cupom?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSelecionarCupons.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_CUPONS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCuponsIncluir.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cupom?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSelecionarCupons.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_CUPONS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSelecionarCuponsIncluir.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSelecionarCupons.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_CUPONS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManSelecionarCuponsIncluir.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO COO', dbedtNFC_NUMERO_CUPOM.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMNotaFiscalEmitida.fdqryTB_CUPONSNFC_NUMERO_CUPOM.Clear;
    dbedtNFC_NUMERO_CUPOM.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA VENDA', dbedtNFC_DT_VENDA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMNotaFiscalEmitida.fdqryTB_CUPONSNFC_DT_VENDA.Clear;
    dbedtNFC_DT_VENDA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓD. ECF', dbcbbNFC_ECF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMNotaFiscalEmitida.fdqryTB_CUPONSNFC_ECF.Clear;
    dbcbbNFC_ECF.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
