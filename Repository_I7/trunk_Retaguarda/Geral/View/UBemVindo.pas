unit UBemVindo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxGDIPlusClasses, Vcl.ExtCtrls,
  JvExControls, JvGradient, Vcl.StdCtrls, cxButtons;

type
  TFrmBemVindo = class(TForm)
    pnlLogin: TPanel;
    lblLogin: TLabel;
    jvgrdnt2: TJvGradient;
    btnAtivacao: TcxButton;
    btnDemonstracao: TcxButton;
    btnSair: TcxButton;
    procedure btnAtivacaoClick(Sender: TObject);
    procedure btnDemonstracaoClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBemVindo: TFrmBemVindo;

implementation

uses
  UClassGlobal;

{$R *.dfm}

procedure TFrmBemVindo.btnAtivacaoClick(Sender: TObject);
begin
  ModalResult := mrRetry;
end;

procedure TFrmBemVindo.btnDemonstracaoClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TFrmBemVindo.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.
