unit UManExportaProdutoTXT;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls, Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, JvBaseDlg,
  JvSelectDirectory;

type
  TFrmManExportaProdutoTXT = class(TFrmManPadrao)
    pnl1: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    spbChipII: TSpeedButton;
    edtCaminhoTXT: TEdit;
    gridExportaProdutoTXT: TDBGrid;
    JvSelectDirectory1: TJvSelectDirectory;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure spbChipIIClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManExportaProdutoTXT: TFrmManExportaProdutoTXT;

implementation

{$R *.dfm}

uses UClassExportaProdutoTXT;

procedure TFrmManExportaProdutoTXT.btnCancelarClick(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManExportaProdutoTXT.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  UClassExportaProdutoTXT.MontandoArquivoTXT(edtCaminhoTXT.Text);
  MessageDlg('Arquivo Gerado Com Sucesso!', mtInformation, [mbOk], 0);
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManExportaProdutoTXT.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage.Caption := ' ';
end;

procedure TFrmManExportaProdutoTXT.spbChipIIClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    edtCaminhoTXT.Text :=  JvSelectDirectory1.Directory;
end;

end.
