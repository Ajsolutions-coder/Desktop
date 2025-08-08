unit UManSintegraSpedFiscal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls,
  Vcl.Samples.Spin, cxStyles, cxClasses, Vcl.AppEvnts,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, ACBrBase, ACBrEnterTab;

type
  TfrmManSintegraSpedFiscal = class(TFrmManPadrao)
    grpOpcao: TGroupBox;
    lblLX: TLabel;
    lblLMF: TLabel;
    seOpcao: TSpinEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManSintegraSpedFiscal: TfrmManSintegraSpedFiscal;

implementation

{$R *.dfm}

uses UManSpedFiscal, UManSintegra;

procedure TfrmManSintegraSpedFiscal.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmManSintegraSpedFiscal.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if seOpcao.Value = 1 then
  begin
    try
      frmManSintegra := TfrmManSintegra.Create(Self, '', ParametroAbertura);
      frmManSintegra.ShowModal;
      Close;
    finally
      FreeAndNil(frmManSintegra);
    end;
  end
  else
  begin
    try
      frmManSpedFiscal := TfrmManSpedFiscal.Create(Self, '', ParametroAbertura);
      frmManSpedFiscal.ShowModal;
      Close;
    finally
      FreeAndNil(frmManSpedFiscal);
    end;
  end;
end;

procedure TfrmManSintegraSpedFiscal.FormShow(Sender: TObject);
begin
  inherited;
  seOpcao.SetFocus;
  seOpcao.Value := 1;
end;

end.
