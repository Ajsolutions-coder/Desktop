unit UProdNaoCadastrado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmProdNaoCadastrado = class(TForm)
    pnl1: TPanel;
    lblMensagem: TLabel;
    lbl2: TLabel;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProdNaoCadastrado: TfrmProdNaoCadastrado;

implementation

{$R *.dfm}

procedure TfrmProdNaoCadastrado.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
    ModalResult := mrOk;
end;

end.
