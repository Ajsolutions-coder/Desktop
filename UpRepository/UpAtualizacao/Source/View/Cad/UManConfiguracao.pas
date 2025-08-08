unit UManConfiguracao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  TfrmManConfiguracao = class(TForm)
    pnl1: TPanel;
    lbl1: TLabel;
    pnl2: TPanel;
    pnl3: TPanel;
    btnCancelar: TBitBtn;
    btnConfirmar: TBitBtn;
    lbl2: TLabel;
    edtWinrar: TEdit;
    lbl3: TLabel;
    edtEndereco: TEdit;
    btn1: TBitBtn;
    dlgOpen1: TOpenDialog;
    lbl4: TLabel;
    edtExe: TEdit;
    btn2: TBitBtn;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManConfiguracao: TfrmManConfiguracao;

implementation

uses
  UClassIni;

{$R *.dfm}

procedure TfrmManConfiguracao.btn1Click(Sender: TObject);
begin
  if dlgOpen1.Execute then
    edtWinrar.Text := dlgOpen1.FileName;
end;

procedure TfrmManConfiguracao.btn2Click(Sender: TObject);
begin
  if dlgOpen1.Execute then
    edtExe.Text := ExtractFileName(dlgOpen1.FileName);
end;

procedure TfrmManConfiguracao.btnCancelarClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmManConfiguracao.btnConfirmarClick(Sender: TObject);
begin
  UClassIni.GravarIni(Trim(edtEndereco.Text),
                      Trim(edtWinrar.Text),
                      Trim(edtExe.Text));
  Self.Close;
end;

procedure TfrmManConfiguracao.FormShow(Sender: TObject);
var
  vConfigIni: TConfigIni;
begin
  edtEndereco.SetFocus;
  //Busco configuração
  vConfigIni := UClassIni.CarregarConfiguracao;
  try
    edtEndereco.Text := vConfigIni.pUrl;
    edtWinrar.Text := vConfigIni.pWinRar;
    edtExe.Text := vConfigIni.pExe;
  finally
    FreeAndNil(vConfigIni);
  end;
end;

end.
