unit UManBorderoNegociacaoAlterar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvBaseEdits, Data.DB;

type
  TfrmManBorderoNegociacaoAlterar = class(TFrmManPadrao)
    dbedtREC_DT_VENCIMENTO: TJvDBDateEdit;
    Label2: TLabel;
    dbedtREC_VALOR: TJvDBCalcEdit;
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
  frmManBorderoNegociacaoAlterar: TfrmManBorderoNegociacaoAlterar;

implementation

uses
  UDMBorderoNegociacao;

{$R *.dfm}

procedure TfrmManBorderoNegociacaoAlterar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.State in [dsEdit, dsInsert]) then
    DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Cancel;
  Close;
end;

procedure TfrmManBorderoNegociacaoAlterar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.State in [dsEdit, dsInsert]) then
    DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Post;
  Close;
end;

procedure TfrmManBorderoNegociacaoAlterar.FormShow(Sender: TObject);
begin
  inherited;
  dbedtREC_DT_VENCIMENTO.SetFocus;
end;

end.
