unit UManBorderoPagamentoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmManBorderoPagamentoConf = class(TFrmManPadrao)
    Panel4: TPanel;
    grpPlanoContas: TGroupBox;
    Label2: TLabel;
    dbcbbBPC_LOCAL_PLANO_CONTAS: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManBorderoPagamentoConf: TfrmManBorderoPagamentoConf;

implementation

uses
  UClassBorderoPagamento, UDMBorderoPagamento, UClassGlobal;

{$R *.dfm}

procedure TfrmManBorderoPagamentoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassBorderoPagamento.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoPagamentoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassBorderoPagamento.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoPagamentoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoPagamento.IniciarCadastroConf();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryBORDERO_PAGAMENTO_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
