unit UMovExportacaoWgestor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.ComCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TFrmManExportacaoWgestor = class(TFrmManPadrao)
    pbExportar: TProgressBar;
    lblCaminhoBanco: TLabel;
    edtCaminhoParmasoft: TEdit;
    spbParmasoft: TSpeedButton;
    dlgOpen2: TOpenDialog;
    procedure spbParmasoftClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManExportacaoWgestor: TFrmManExportacaoWgestor;

implementation

uses
  UClassImportacaoWGestor;

{$R *.dfm}

procedure TFrmManExportacaoWgestor.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmManExportacaoWgestor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassImportacaoWGestor.ExportarProdutoMDB(edtCaminhoParmasoft.Text);
  except
    MessageDlg('Erro na operação!',  mtError, [mbOK], 0);
  end;
end;

procedure TFrmManExportacaoWgestor.spbParmasoftClick(Sender: TObject);
begin
  inherited;
  if dlgOpen2.execute then
  begin
    edtCaminhoParmasoft.Text := dlgOpen2.FileName;
  end;
end;

end.
