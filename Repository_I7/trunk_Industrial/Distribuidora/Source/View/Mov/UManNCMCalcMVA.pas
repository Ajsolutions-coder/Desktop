unit UManNCMCalcMVA;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls;

type
  TFrmManNCMCalcMVA = class(TFrmManPadrao)
    lbl12: TLabel;
    dbedtNCMT_MVA_ICMS_INTERESTADUAL: TJvDBCalcEdit;
    Label1: TLabel;
    dbedtNCMT_MVA_ICMS_INTERNO: TJvDBCalcEdit;
    Label2: TLabel;
    dbedtNCMT_MVA_ORIGINAL: TJvDBCalcEdit;
    Label3: TLabel;
    dbedtNCMT_MVA_AJUSTADO: TJvDBCalcEdit;
    procedure dbedtNCMT_MVA_ICMS_INTERESTADUALExit(Sender: TObject);
    procedure dbedtNCMT_MVA_ICMS_INTERNOExit(Sender: TObject);
    procedure dbedtNCMT_MVA_ORIGINALExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure CalcularMVAAjustado;
  public
    { Public declarations }
  end;

var
  FrmManNCMCalcMVA: TFrmManNCMCalcMVA;

implementation

{$R *.dfm}

uses UDMNCMGrupo, UClassGlobal, UClassEstado, UClassCidade;

{ TFrmManNCMCalcMVA }

procedure TFrmManNCMCalcMVA.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManNCMCalcMVA.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_AJUSTADO.AsCurrency > 0) then
    begin
      dbedtNCMT_MVA_ICMS_INTERESTADUAL.SetFocus;
      raise Exception.Create('MVA Ajustado deve ser maior que zero.');
    end;

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMCalcMVA.CalcularMVAAjustado;
var
  vSTOriginal, vIcmsInterno, vICMSInterestadual: Double;
begin
  // “MVA ajustada = {[(1+ MVA-ST original) x (1 - ALQ interestadual) / (1 - ALQ interna)] -1}x 100”

  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_AJUSTADO.AsCurrency := 0;

  if (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ORIGINAL.AsCurrency > 0) and
     (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERESTADUAL.AsCurrency > 0) and
     (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERNO.AsCurrency > 0) then
  begin
    vSTOriginal := TGLobal.GetInstance.Arredondar((DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ORIGINAL.AsFloat / 100), 6);
    vICMSInterestadual := TGLobal.GetInstance.Arredondar((DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERESTADUAL.AsFloat / 100), 6);
    vIcmsInterno := TGLobal.GetInstance.Arredondar((DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERNO.AsFloat / 100), 6);
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_AJUSTADO.AsCurrency := TGLobal.GetInstance.Arredondar((
                                                                    (
                                                                       (
                                                                          (1 + vSTOriginal) *
                                                                          (1 - vICMSInterestadual) /
                                                                          (1 - vIcmsInterno)
                                                                        )
                                                                     -1) * 100), 2);
  end;
end;

procedure TFrmManNCMCalcMVA.dbedtNCMT_MVA_ICMS_INTERESTADUALExit(
  Sender: TObject);
begin
  inherited;
  try
    CalcularMVAAjustado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMCalcMVA.dbedtNCMT_MVA_ICMS_INTERNOExit(Sender: TObject);
begin
  inherited;
  try
    CalcularMVAAjustado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMCalcMVA.dbedtNCMT_MVA_ORIGINALExit(Sender: TObject);
begin
  inherited;
  try
    CalcularMVAAjustado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMCalcMVA.FormShow(Sender: TObject);
var
  vEstado: TEstado;
begin
  inherited;
  if not(DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERESTADUAL.AsFloat > 0) then
    DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERESTADUAL.AsFloat := DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_ALIQ.AsFloat;

  if not(DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERNO.AsFloat > 0) then
  begin
    vEstado := UClassCidade.RetornaDadosEstado(DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ESTADO.AsInteger);
    try
      DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_ICMS_INTERNO.AsFloat := vEstado.EstICMSAliqConsFinal;
    finally
      FreeAndNil(vEstado);
    end;
  end;

  dbedtNCMT_MVA_ICMS_INTERESTADUAL.SetFocus;
end;

end.
