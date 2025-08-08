unit UFtrBorderoComissao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TFrmFtrBorderoComissao = class(TFrmManPadrao)
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFtrBorderoComissao: TFrmFtrBorderoComissao;

implementation

{$R *.dfm}

procedure TFrmFtrBorderoComissao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

end.
