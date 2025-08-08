unit UManOrcamentoInformarVendedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmManOrcamentoInformarVendedor = class(TFrmManPadrao)
    cbbVendedor: TcxLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure cbbVendedorExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManOrcamentoInformarVendedor: TFrmManOrcamentoInformarVendedor;

implementation

{$R *.dfm}

uses UDMVendedor, UClassVendedor, UDMOrcamento;

procedure TFrmManOrcamentoInformarVendedor.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManOrcamentoInformarVendedor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManOrcamentoInformarVendedor.cbbVendedorExit(Sender: TObject);
begin
  inherited;
  if (cbbVendedor.Text <> EmptyStr) then
  begin
    btnConfirmar.Enabled := True;
    btnConfirmar.SetFocus;
  end;
end;

procedure TFrmManOrcamentoInformarVendedor.FormShow(Sender: TObject);
begin
  inherited;
  PodeFechar := False;
  cbbVendedor.SetFocus;
  btnConfirmar.Enabled := False;
end;

end.
