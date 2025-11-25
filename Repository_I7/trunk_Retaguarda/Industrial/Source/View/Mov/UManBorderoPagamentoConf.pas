unit UManBorderoPagamentoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, UDMBorderoPagamento,
  UClassBorderoPagamento, UClassGlobal;

type
  TFrmManBorderoPagamentoConf = class(TFrmManPadrao)
    lbl5: TLabel;
    dbcbbBPC_TIPO_TROCO: TJvDBComboBox;
    dbcbbBPC_ORDEM_RELATORIO: TJvDBComboBox;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManBorderoPagamentoConf: TFrmManBorderoPagamentoConf;

implementation

{$R *.dfm}

procedure TFrmManBorderoPagamentoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Borderô de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassBorderoPagamento.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamentoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração do Borderô de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassBorderoPagamento.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamentoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoPagamento.IniciarCadastroConf();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryBORDERO_PAG_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
