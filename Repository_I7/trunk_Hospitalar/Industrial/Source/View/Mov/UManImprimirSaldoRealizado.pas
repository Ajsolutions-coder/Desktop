unit UManImprimirSaldoRealizado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons;

type
  TfrmManImprimirSaldoRealizado = class(TFrmManPadrao)
    grpOpcao: TGroupBox;
    rbSintetico: TRadioButton;
    rbAnalitico: TRadioButton;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManImprimirSaldoRealizado: TfrmManImprimirSaldoRealizado;

implementation

uses
  UDMMovContaRealizado, UClassGlobal, UClassMovContaRealizado;

{$R *.dfm}

procedure TfrmManImprimirSaldoRealizado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManImprimirSaldoRealizado.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.RecordCount > 0) then
  begin
    if (rbSintetico.Checked = True) then // Sintetico
    begin
      begin
        DMMovContaRealizado.frxSALDO_PLANO_CONTAS_SINTETICO.variables['vDescFiltros'] := QuotedStr('Período: ' + DateToStr(ParametroAbertura.pData01) + ' até ' + DateToStr(ParametroAbertura.pData02));
        DMMovContaRealizado.frxSALDO_PLANO_CONTAS_SINTETICO.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMMovContaRealizado.frxSALDO_PLANO_CONTAS_SINTETICO.ShowReport();
      end
    end
    else
    begin // Analitico
      if (DMMovContaRealizado.fdqryLISTA_MOV_CONTA_REALIZADO.RecordCount > 0) then
      begin
        DMMovContaRealizado.frxSALDO_PLANO_CONTAS_ANALITICO.variables['vDescFiltros'] := QuotedStr('Período: ' + DateToStr(ParametroAbertura.pData01) + ' até ' + DateToStr(ParametroAbertura.pData02));
        DMMovContaRealizado.frxSALDO_PLANO_CONTAS_ANALITICO.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMMovContaRealizado.frxSALDO_PLANO_CONTAS_ANALITICO.ShowReport();
      end
    end;
  end
  else
    MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
end;

procedure TfrmManImprimirSaldoRealizado.FormShow(Sender: TObject);
begin
  inherited;
  rbSintetico.SetFocus;
end;

end.
