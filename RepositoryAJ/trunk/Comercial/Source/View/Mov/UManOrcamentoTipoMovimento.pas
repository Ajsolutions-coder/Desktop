unit UManOrcamentoTipoMovimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, UClassGlobal;

type
  TFrmManOrcamentoTipoMovimento = class(TFrmManPadrao)
    cbbTipoMovimento: TComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
  var
    vParametroMovimento : TParametro;
    { Public declarations }
  end;
var
  FrmManOrcamentoTipoMovimento: TFrmManOrcamentoTipoMovimento;

implementation

{$R *.dfm}

procedure TFrmManOrcamentoTipoMovimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManOrcamentoTipoMovimento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (cbbTipoMovimento.ItemIndex = 0) then
    vParametroMovimento.pString01 := 'O'
  else
  if (cbbTipoMovimento.ItemIndex = 1) then
    vParametroMovimento.pString01 := 'V';

  ModalResult := mrOk;
end;

procedure TFrmManOrcamentoTipoMovimento.FormShow(Sender: TObject);
begin
  inherited;
  PodeFechar := False;
  //tsDadosPrincipais.TabVisible := False;
  cbbTipoMovimento.SetFocus;
end;

end.
