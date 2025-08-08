unit UManMensagemTEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls,
  dxGDIPlusClasses, Vcl.ExtCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons;

type
  TfrmManMensagemTEF = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    lMensagemCliente: TLabel;
    imgInf: TImage;
    lValor: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManMensagemTEF: TfrmManMensagemTEF;

implementation

{$R *.dfm}

end.
