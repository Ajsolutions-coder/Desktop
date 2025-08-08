unit UManExportaClienteTXT;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, JvBaseDlg, JvSelectDirectory;

type
  TFrmManExportaClienteTXT = class(TFrmManPadrao)
    pnl1: TPanel;
    gridExportaClienteTXT: TDBGrid;
    lbl1: TLabel;
    lbl2: TLabel;
    JvSelectDirectory1: TJvSelectDirectory;
    edtCaminhoTXT: TEdit;
    spbChipII: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure spbChipIIClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  FrmManExportaClienteTXT: TFrmManExportaClienteTXT;

implementation

{$R *.dfm}

uses UClassCliente, UDMCliente, UDMExportaClienteTXT, UClassExportaClienteTXT;

procedure TFrmManExportaClienteTXT.btnCancelarClick(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManExportaClienteTXT.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  UClassExportaClienteTXT.MontandoArquivoTXT(edtCaminhoTXT.Text);
  MessageDlg('Arquivo gerado com sucesso!', mtInformation, [mbOk], 0);
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManExportaClienteTXT.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage.Caption := ' ';
end;

procedure TFrmManExportaClienteTXT.spbChipIIClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    edtCaminhoTXT.Text :=  JvSelectDirectory1.Directory;
end;

end.
