unit UAvisoCertificado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, Vcl.ExtCtrls,
  Vcl.StdCtrls, UDMNotaFiscalEmitida;

type
  TFrmAvisoCertificado = class(TForm)
    lblAviso: TLabel;
    imgAviso: TImage;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAvisoCertificado: TFrmAvisoCertificado;

implementation

{$R *.dfm}

procedure TFrmAvisoCertificado.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
    Self.Close;
end;

procedure TFrmAvisoCertificado.FormShow(Sender: TObject);
begin
  lblAviso.Caption := 'Certificado vence em: ' + DateToStr(DMNotaFiscalEmitida.ACBrNFeNota.SSL.CertDataVenc);
end;

end.
