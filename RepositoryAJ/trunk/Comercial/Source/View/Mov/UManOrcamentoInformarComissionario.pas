unit UManOrcamentoInformarComissionario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmManOrcamentoInformarComissionario = class(TFrmManPadrao)
    cbbComissionado: TcxLookupComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure cbbComissionadoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManOrcamentoInformarComissionario: TFrmManOrcamentoInformarComissionario;

implementation

{$R *.dfm}

uses UDMComissionado;

procedure TFrmManOrcamentoInformarComissionario.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManOrcamentoInformarComissionario.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManOrcamentoInformarComissionario.cbbComissionadoExit(Sender: TObject);
begin
  inherited;
  if (cbbComissionado.Text <> EmptyStr) then
  begin
    btnConfirmar.Enabled := True;
    btnConfirmar.SetFocus;
  end;
end;

procedure TFrmManOrcamentoInformarComissionario.FormShow(Sender: TObject);
begin
  inherited;
  PodeFechar := False;
  cbbComissionado.SetFocus;
  btnConfirmar.Enabled := False;
end;

end.
