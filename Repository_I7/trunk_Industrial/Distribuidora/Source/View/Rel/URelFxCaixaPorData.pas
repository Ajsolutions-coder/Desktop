unit URelFxCaixaPorData;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, System.DateUtils;

type
  TfrmRelFxCaixaPorData = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpPeriodo: TGroupBox;
    edtDataInicial: TJvDateEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelFxCaixaPorData: TfrmRelFxCaixaPorData;

implementation

uses
  UClassFechamentoCaixa, UClassGlobal;

{$R *.dfm}

procedure TfrmRelFxCaixaPorData.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  UClassFechamentoCaixa.ImprimirFechamentoCaixa(0, edtDataInicial.Date);
end;

procedure TfrmRelFxCaixaPorData.FormShow(Sender: TObject);
begin
  inherited;
 // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := getNow;
  edtDataInicial.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

end.
