unit UFrmMensagemSistema;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxGDIPlusClasses,
  Vcl.ExtCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, ACBrBase, ACBrEnterTab;

type
  TfrmMensagemSistema = class(TFrmManPadrao)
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
  frmMensagemSistema: TfrmMensagemSistema;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

procedure TfrmMensagemSistema.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
end;

end.
