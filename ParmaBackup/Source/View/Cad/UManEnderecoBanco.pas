unit UManEnderecoBanco;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TFrmManEnderecoBanco = class(TForm)
    edtEndBanco: TEdit;
    lblEndBanco: TLabel;
    edtEndBancoDialog: TOpenDialog;
    btnEndBanco: TButton;
    btnConfirma: TButton;
    procedure btnEndBancoClick(Sender: TObject);
    procedure btnConfirmaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManEnderecoBanco: TFrmManEnderecoBanco;

implementation

{$R *.dfm}

procedure TFrmManEnderecoBanco.btnConfirmaClick(Sender: TObject);
begin
  //teste
end;

procedure TFrmManEnderecoBanco.btnEndBancoClick(Sender: TObject);
  begin
     if edtEndBancoDialog.Execute then
     edtEndBanco.Text := edtEndBancoDialog.FileName;
  end;

end.
