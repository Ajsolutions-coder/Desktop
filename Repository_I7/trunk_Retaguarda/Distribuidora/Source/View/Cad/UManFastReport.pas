unit UManFastReport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, frxClass, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.ExtDlgs;


type
  TfrmManFastReport = class(TFrmManPadrao)
    pnl2: TPanel;
    grpArquivoImpressao: TGroupBox;
    btnArquivo: TBitBtn;
    edtArquivo: TEdit;
    dlgOpenPicPicture: TOpenPictureDialog;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManFastReport: TfrmManFastReport;

implementation

{$R *.dfm}

procedure TfrmManFastReport.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    edtArquivo.Text := dlgOpenPicPicture.FileName;
end;

procedure TfrmManFastReport.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManFastReport.btnConfirmarClick(Sender: TObject);
Var
  pReport : TfrxReport;
begin
  try
    pReport := TfrxReport.Create(Application);
    pReport.Clear;
    pReport.LoadFromFile(edtArquivo.Text);
    pReport.DesignReport(True, False);
  finally
    FreeAndNil(pReport);
  end;
end;

procedure TfrmManFastReport.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Caption := 'Abrir [F12]';
end;

end.
