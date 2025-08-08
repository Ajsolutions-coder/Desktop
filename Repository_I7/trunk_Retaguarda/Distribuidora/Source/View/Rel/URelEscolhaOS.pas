unit URelEscolhaOS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, frxClass, System.StrUtils;

type
  TfrmRelEscolhaOS = class(TFrmManPadrao)
    grp1: TGroupBox;
    rbAnalitica: TRadioButton;
    rbSintetica: TRadioButton;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelEscolhaOS: TfrmRelEscolhaOS;

implementation

uses
  UDMOrdemServico, UClassGlobal;

{$R *.dfm}

procedure TfrmRelEscolhaOS.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmRelEscolhaOS.btnConfirmarClick(Sender: TObject);
var
  vTipoRelatorio: string;
begin
  inherited;

  vTipoRelatorio := IfThen(rbSintetica.Checked = True, 'S', 'A');

  try
    if FileExists(DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_ARQUIVO_IMPRESSAO.AsString) then
    begin
      with DMOrdemServico.frxrprtIMPRIMIR_OS do
      begin
        // Abro o arquivo para impressão
        Clear;
        LoadFromFile(DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_ARQUIVO_IMPRESSAO.AsString);
        PrintOptions.PrintMode := pmDefault;
        variables['vNomeEmpresa'] := TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone) + sLineBreak +
                                     TGlobal.GetInstance.EmpEndereco + ' ' + TGlobal.GetInstance.EmpNumero + sLineBreak +
                                     TGlobal.GetInstance.EmpBairro + ' - ' + TGlobal.GetInstance.CidNome + ' - ' + TGlobal.GetInstance.EstSigla;
        variables['vTipoRelatorio'] := QuotedStr(vTipoRelatorio);
        ShowReport();
      end;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;


end;

procedure TfrmRelEscolhaOS.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) then
  begin
    rbSintetica.Checked := True;
    btnConfirmar.Click;
  end;

  if (Key = VK_F3) then
  begin
    rbAnalitica.Checked := True;
    btnConfirmar.Click;
  end;
end;

procedure TfrmRelEscolhaOS.FormShow(Sender: TObject);
begin
  inherited;
  if (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString = 'F') or
     (DMOrdemServico.fdqryLISTA_ORDEM_SERVICOOS_STATUS.AsString = 'E')
  then
    rbSintetica.Checked := True
  else
    rbAnalitica.Checked := True;
end;

end.
