unit UManReducaoZItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit, cxDBEdit;

type
  TfrmManReducaoZItem = class(TFrmManPadrao)
    lbl10: TLabel;
    edtRDZI_ID: TcxDBTextEdit;
    cbbRDZI_TIPO: TJvDBComboBox;
    edtRDZI_ALIQUOTA: TJvDBCalcEdit;
    edtRDZI_TOTAL: TJvDBCalcEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbedtRDZI_INDICE: TcxDBTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbRDZI_TIPOExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarcontrolesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  frmManReducaoZItem: TfrmManReducaoZItem;

implementation

{$R *.dfm}

uses UClassReducaoZ, UDMReducaoZ, UClassGlobal;

procedure TfrmManReducaoZItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    if (Acao = 'I') then
      cbbRDZI_TIPO.SetFocus
    else
    if (Acao = 'A') then
      cbbRDZI_TIPO.SetFocus;
  end;
end;

procedure TfrmManReducaoZItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Imposto da Redução Z?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassReducaoZ.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManReducaoZItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Imposto da Redução Z?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassReducaoZ.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMReducaoZ.fdqryLISTA_REDUCAO_Z_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManReducaoZItem.cbbRDZI_TIPOExit(Sender: TObject);
begin
  inherited;
  if (DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString = 'Substituicao') then
  begin
    dbedtRDZI_INDICE.Enabled := False;
    edtRDZI_ALIQUOTA.Enabled := False;
    edtRDZI_TOTAL.SetFocus;
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString := 'FF';
  end
  else
  if (DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString = 'Isento') then
  begin
    dbedtRDZI_INDICE.Enabled := False;
    edtRDZI_ALIQUOTA.Enabled := False;
    edtRDZI_TOTAL.SetFocus;
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString := 'II';
  end
  else
  if (DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString = 'Nao Tributado') then
  begin
    dbedtRDZI_INDICE.Enabled := False;
    edtRDZI_ALIQUOTA.Enabled := False;
    edtRDZI_TOTAL.SetFocus;
    DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE.AsString := 'NN';
  end
  else
  if (DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO.AsString = 'T') then
  begin
    dbedtRDZI_INDICE.Enabled := True;
    edtRDZI_ALIQUOTA.Enabled := True;
    dbedtRDZI_INDICE.SetFocus;
  end;
end;

procedure TfrmManReducaoZItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassReducaoZ.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMReducaoZ.fdqryTB_REDUCAO_Z_ITEMRDZI_ID.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMReducaoZ.fdqryTB_REDUCAO_Z_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManReducaoZItem.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
