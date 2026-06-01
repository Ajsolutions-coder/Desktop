unit UManGerarEAD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmManGerarEAD = class(TFrmManPadrao)
    lbl1: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManGerarEAD: TfrmManGerarEAD;

implementation

{$R *.dfm}

uses UDMECF, UClassEAD;

procedure TfrmManGerarEAD.btnConfirmarClick(Sender: TObject);
const
priv_key = 'priv_key_Bematech.pem';
pub_key =  'pub_key_Bematech.pem';
var
  cChavePublica, cChavePrivada : AnsiString;
  iRetorno : integer;
  StrArquivo:TStrings;
  strDirPriv,strDirPub:String;
begin
  StrArquivo:=TStringList.Create;
  try
    setlength( cChavePublica, 256 );
    setlength( cChavePrivada, 256 );
    iRetorno := UClassEAD.genkkey((cChavePublica), (cChavePrivada));
    if ( iRetorno = 0 ) then
      Application.MessageBox( 'Erro de execução!', 'ERRO', MB_ICONINFORMATION + MB_OK )
    else
      begin
        strDirPriv:=ExtractFilePath(Application.ExeName)+ priv_key;
        StrArquivo.Text:=cChavePrivada;
        StrArquivo.SaveToFile(StrDirPriv);
        StrArquivo.Text:=cChavePublica;
        strDirPub:=ExtractFilePath(Application.ExeName)+ pub_key;
        StrArquivo.SaveToFile(StrDirPub);
      end;
  finally
     FreeAndNil(StrArquivo);
  end;
end;
end.
