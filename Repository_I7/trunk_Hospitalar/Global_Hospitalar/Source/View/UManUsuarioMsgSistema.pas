unit UManUsuarioMsgSistema;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, JvExStdCtrls,
  JvMemo, dxGDIPlusClasses, Vcl.ExtCtrls;

type
  TfrmManUsuarioMsgSistema = class(TForm)
    pnlDadosPrincipais: TPanel;
    pnlTitulo: TPanel;
    img2: TImage;
    lbl1: TLabel;
    pnlMsg: TPanel;
    edtDescricao: TJvMemo;
    pnlControles: TPanel;
    btnFechar: TBitBtn;
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManUsuarioMsgSistema: TfrmManUsuarioMsgSistema;

implementation

{$R *.dfm}

procedure TfrmManUsuarioMsgSistema.btnFecharClick(Sender: TObject);
begin
  Self.Close;
end;

end.
