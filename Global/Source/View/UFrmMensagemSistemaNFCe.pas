unit UFrmMensagemSistemaNFCe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxGDIPlusClasses,
  Vcl.ExtCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, ACBrBase, ACBrEnterTab;

type
  TFrmMensagemSistemaNFCe = class(TFrmManPadrao)
    imgAbrirGaveta: TImage;
    lblMensagem: TLabel;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    vDescricao: string;
  end;

var
  FrmMensagemSistemaNFCe: TFrmMensagemSistemaNFCe;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

procedure TFrmMensagemSistemaNFCe.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
end;

end.
