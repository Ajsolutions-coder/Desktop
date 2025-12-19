unit UVisualizarXML;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.OleCtrls, SHDocVw;

type
  TFrmVisualizarXML = class(TForm)
    wbXML: TWebBrowser;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmVisualizarXML: TFrmVisualizarXML;

implementation

{$R *.dfm}

uses UDMNFe, UClassNFe;

procedure TFrmVisualizarXML.FormShow(Sender: TObject);
begin
  if (UClassNFe.VisualizarXML <> EmptyStr) then
  begin
    UClassNFe.LoadXML(UClassNFe.VisualizarXML, wbXML);
  end;
end;

end.
