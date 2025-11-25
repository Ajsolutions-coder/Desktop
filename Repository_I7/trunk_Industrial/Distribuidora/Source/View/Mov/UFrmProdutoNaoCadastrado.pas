unit UFrmProdutoNaoCadastrado;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvExControls, JvGradient, Winapi.Windows, Winapi.Messages, MMSystem, UClassGlobal;

type
  TFrmProdutoNaoCadastrado = class(TForm)
    jvgrdnt2: TJvGradient;
    pnl1: TPanel;
    lblDescricao: TLabel;
    Label1: TLabel;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    procedure SomProdutoNaoCadastrado();
  public
    { Public declarations }
    vDescricao: string;
  end;

var
  FrmProdutoNaoCadastrado: TFrmProdutoNaoCadastrado;
  vPodeFechar: Boolean;
  vAbertura: TParametro;


implementation

{$R *.dfm}

procedure TFrmProdutoNaoCadastrado.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmProdutoNaoCadastrado.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_ESCAPE) then
  begin
    vPodeFechar := True;
    Self.Close;
  end;
end;

procedure TFrmProdutoNaoCadastrado.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  lblDescricao.Caption := vDescricao;
end;

procedure TFrmProdutoNaoCadastrado.SomProdutoNaoCadastrado;
var
  arquivo : string;
begin
  arquivo := ExtractFilePath(Application.ExeName);
  try
    if FileExists(arquivo) then
      PlaySound(PChar(arquivo), 0, SND_ASYNC);
  except
    raise Exception.Create('Arquivo de som não encontrado!');
  end;
end;

end.
