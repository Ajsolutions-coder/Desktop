unit UManConfiguraSpedFiscal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.DBCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManConfiguraSpedFiscal = class(TFrmManPadrao)
    grpPerfil: TGroupBox;
    lbl1: TLabel;
    cbbSPFC_PERFIL: TJvDBComboBox;
    grp1: TGroupBox;
    dbchkSPFC_GER_REG_NF: TDBCheckBox;
    dbchkSPFC_GER_REG_CUPONS: TDBCheckBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManConfiguraSpedFiscal: TfrmManConfiguraSpedFiscal;

implementation

{$R *.dfm}

uses UClassSpedFiscal, UClassGlobal, UDMSpedFiscal;

procedure TfrmManConfiguraSpedFiscal.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSpedFiscal.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedFiscal.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSpedFiscal.FinalizarCadastroConfig('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedFiscal.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSpedFiscal.IniciarCadastroConfig(Acao);
    cbbSPFC_PERFIL.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
