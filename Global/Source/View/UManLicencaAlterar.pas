unit UManLicencaAlterar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox,
  UClassGlobal, UDMLicencas, UClassLicencas;

type
  TFrmManLicencaAlterar = class(TFrmManPadrao)
    cbbStatus: TJvComboBox;
    lbl1: TLabel;
    edtValidade: TJvDateEdit;
    Label1: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManLicencaAlterar: TFrmManLicencaAlterar;

implementation

{$R *.dfm}

procedure TFrmManLicencaAlterar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManLicencaAlterar.btnConfirmarClick(Sender: TObject);
var
  vStatus: String;
  vDataValidade: TDate;
begin
  inherited;
  try
    if not(cbbStatus.ItemIndex > 0) then
    begin
      cbbStatus.SetFocus;
      raise Exception.Create('Informe o Status a ser aplicado às licenças.');
    end;

    if (cbbStatus.ItemIndex = 1) and not(edtValidade.Date > 0) then
    begin
      edtValidade.SetFocus;
      raise Exception.Create('Informe a Data de Validade da licença.');
    end;
    case cbbStatus.ItemIndex of
      1: vStatus := 'V';
      2: vStatus := 'A';
      3: vStatus := 'B';
      4: vStatus := 'I';
    end;
    vDataValidade := edtValidade.Date;
    UClassLicencas.AlterarStatusLicencas(vStatus, vDataValidade);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMLicencas.fdqryLISTA_CLIENTES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManLicencaAlterar.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  cbbStatus.SetFocus;
end;

end.
