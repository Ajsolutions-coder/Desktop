unit UManBorderoNegociacaoPagAlterar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvBaseEdits, Data.DB;

type
  TfrmManBorderoNegociacaoPagAlterar = class(TFrmManPadrao)
    dbedtPAG_DT_VENCIMENTO: TJvDBDateEdit;
    Label2: TLabel;
    dbedtPAG_VALOR: TJvDBCalcEdit;
    lbl13: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManBorderoNegociacaoPagAlterar: TfrmManBorderoNegociacaoPagAlterar;

implementation

uses
  UDMBorderoNegociacaoPag;

{$R *.dfm}

procedure TfrmManBorderoNegociacaoPagAlterar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoNegociacaoPag.fdqryLISTA_PAGAMENTO.State in [dsEdit, dsInsert]) then
    DMBorderoNegociacaoPag.fdqryLISTA_PAGAMENTO.Cancel;
  Close;
end;

procedure TfrmManBorderoNegociacaoPagAlterar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoNegociacaoPag.fdqryLISTA_PAGAMENTO.State in [dsEdit, dsInsert]) then
    DMBorderoNegociacaoPag.fdqryLISTA_PAGAMENTO.Post;
  Close;
end;

procedure TfrmManBorderoNegociacaoPagAlterar.FormShow(Sender: TObject);
begin
  inherited;
  dbedtPAG_DT_VENCIMENTO.SetFocus;
end;

end.
