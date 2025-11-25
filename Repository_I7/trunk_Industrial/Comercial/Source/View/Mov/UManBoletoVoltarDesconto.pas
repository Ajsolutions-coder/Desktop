unit UManBoletoVoltarDesconto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, JvBaseEdits, JvDBControls, Vcl.Mask,
  JvExMask, cxTextEdit, cxDBEdit;

type
  TFrmManBoletoVoltarDesconto = class(TFrmManPadrao)
    grpBoleto: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dbedtBOL_DOCUMENTO: TcxDBTextEdit;
    dbedtBOL_RECEBIMENTO: TcxDBTextEdit;
    dbedtBOL_DT_DOCUMENTO: TJvDBDateEdit;
    dbedtBOL_DT_VENCIMENTO: TJvDBDateEdit;
    dbedtBOL_VALOR_DOCUMENTO: TJvDBCalcEdit;
    grpDadosSacado: TGroupBox;
    Label3: TLabel;
    Label7: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtBOL_SACADO_NOME: TcxDBTextEdit;
    dbedtBOL_SACADO_CNPJ_CPF: TcxDBTextEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    grpDadosBaixa: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    edtVALOR_DOCUMENTO: TJvCalcEdit;
    edtDATA_RETORNO: TJvDateEdit;
    Label16: TLabel;
    edtVALOR_DEBITADO: TJvCalcEdit;
    Label17: TLabel;
    edtJUROS_COBRADO: TJvCalcEdit;
    Label18: TLabel;
    dbedtBOL_ID: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtVALOR_DEBITADOExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManBoletoVoltarDesconto: TFrmManBoletoVoltarDesconto;

implementation

{$R *.dfm}

uses UDMBoleto, UClassGlobal, UClassBoleto;

procedure TFrmManBoletoVoltarDesconto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBoletoVoltarDesconto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  // Retornar Desconto
  try
    if (DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency > edtVALOR_DEBITADO.Value) then
    begin
      edtVALOR_DEBITADO.SetFocus;
      raise Exception.Create('Valor debitado não pode ser menor que valor do Boleto - VERIFIQUE!');
    end;
    if (DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency < edtVALOR_DEBITADO.Value) then
    begin
      if not(MessageDlg('Valor recebido maior que valor do Boleto. ' + sLineBreak + 'Confirma recebimento no valor informado?', mtConfirmation, mbYesNo, 0) = mrYes) then
        Exit;
    end
    else
    if not(MessageDlg('Confirma Retorno do Boleto da Carteira de Desconto?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;
    UClassBoleto.RetornarBoletoDescontado(DMBoleto.fdqryLISTA_BOLETOBOL_RECEBIMENTO.AsInteger, edtDATA_RETORNO.Date, edtVALOR_DOCUMENTO.Value, edtJUROS_COBRADO.Value);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoVoltarDesconto.edtVALOR_DEBITADOExit(Sender: TObject);
begin
  inherited;
  if (edtVALOR_DEBITADO.Value > 0) then
    edtJUROS_COBRADO.Value := edtVALOR_DEBITADO.Value - edtVALOR_DOCUMENTO.Value;
end;

procedure TFrmManBoletoVoltarDesconto.FormShow(Sender: TObject);
var
  vAberturaConf: TParametro;
begin
  inherited;
  vAberturaConf.pInteger01 := DMBoleto.fdqryLISTA_BOLETOBOL_BOLETO_CONF.AsInteger;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  edtDATA_RETORNO.Date := getDate;
  edtVALOR_DOCUMENTO.Value := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency;
  edtDATA_RETORNO.SetFocus;
end;

end.
