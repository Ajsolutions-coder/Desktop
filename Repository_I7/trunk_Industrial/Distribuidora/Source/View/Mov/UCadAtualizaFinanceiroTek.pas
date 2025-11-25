unit UCadAtualizaFinanceiroTek;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Data.DB;

type
  TfrmAtualizaFinanceiroTek = class(TFrmManPadrao)
    dbgrdRecebimentos: TDBGrid;
    edtCaminho: TEdit;
    Label1: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAtualizaFinanceiroTek: TfrmAtualizaFinanceiroTek;

implementation

{$R *.dfm}

uses UClassImportacaoWGestor;

procedure TfrmAtualizaFinanceiroTek.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  UClassImportacaoWGestor.AtualizaFinanceiroComercial('E:\DADOS\SR Farinha\COMERCIAL.FDB');
end;

end.
