unit UfrmManTecladoTrocoTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, UClassGlobal,
  dxGDIPlusClasses, cxCurrencyEdit, cxDBEdit;

type
  TfrmManTecladoTrocoTouch = class(TFrmManPadrao)
    pnlNumeros: TPanel;
    pnl5: TPanel;
    pnl2: TPanel;
    pnl3: TPanel;
    pnl4: TPanel;
    pnl6: TPanel;
    btnIncluir: TBitBtn;
    pnlNum8: TPanel;
    pnlNum9: TPanel;
    pnlNum7: TPanel;
    pnlNum4: TPanel;
    pnlNum5: TPanel;
    pnlNum6: TPanel;
    pnlNum1: TPanel;
    pnlNum2: TPanel;
    pnlNum3: TPanel;
    pnlNum0: TPanel;
    pnlLimpar: TPanel;
    pnl1: TPanel;
    lblTitulo: TLabel;
    lbl4: TLabel;
    edtValorFPG: TJvCalcEdit;
    lbl7: TLabel;
    edtdbFC_VALOR_TOTAL: TcxDBCurrencyEdit;
    lbl6: TLabel;
    dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit;
    btnIncluir1: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnNum0Click(Sender: TObject);
    procedure btnNum1Click(Sender: TObject);
    procedure btnNum2Click(Sender: TObject);
    procedure btnNum3Click(Sender: TObject);
    procedure btnNum4Click(Sender: TObject);
    procedure btnNum5Click(Sender: TObject);
    procedure btnNum6Click(Sender: TObject);
    procedure btnNum7Click(Sender: TObject);
    procedure btnNum8Click(Sender: TObject);
    procedure btnNum9Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure pnlNum7Click(Sender: TObject);
    procedure pnlNum8Click(Sender: TObject);
    procedure pnlNum9Click(Sender: TObject);
    procedure pnlNum4Click(Sender: TObject);
    procedure pnlNum5Click(Sender: TObject);
    procedure pnlNum6Click(Sender: TObject);
    procedure pnlNum1Click(Sender: TObject);
    procedure pnlNum2Click(Sender: TObject);
    procedure pnlNum0Click(Sender: TObject);
    procedure pnlNum3Click(Sender: TObject);
    procedure pnlDeleteClick(Sender: TObject);
    procedure pnlLimparClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure NumeroDigitado(pNum: integer);
  private
    { Private declarations }
    function VerificaSeTemPermissao: Boolean;
  public
    { Public declarations }
    vTipoAcao: TParametro;
  end;

var
  frmManTecladoTrocoTouch: TfrmManTecladoTrocoTouch;
  vPodeFechar: Boolean;

implementation

uses
  UClassMesa, UDMOrcamento, UClassOrcamento;

{$R *.dfm}

procedure TfrmManTecladoTrocoTouch.btnCancelarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrCancel;
end;

procedure TfrmManTecladoTrocoTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrOk;
end;

procedure TfrmManTecladoTrocoTouch.btnDeleteClick(Sender: TObject);
var
  vTm: Integer;
begin
  inherited;
  vTm := Length(edtValorFPG.Text) - 1;
  if (vTm >= 0) then
    edtValorFPG.Text := Copy(edtValorFPG.Text, 1, vTm);
end;

procedure TfrmManTecladoTrocoTouch.btnIncluirClick(Sender: TObject);
begin
  inherited;
  btnConfirmarClick(Sender);
end;

procedure TfrmManTecladoTrocoTouch.btnNum0Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '0';
end;

procedure TfrmManTecladoTrocoTouch.btnNum1Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '1';
end;

procedure TfrmManTecladoTrocoTouch.btnNum2Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '2';
end;

procedure TfrmManTecladoTrocoTouch.btnNum3Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '3';
end;

procedure TfrmManTecladoTrocoTouch.btnNum4Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '4';
end;

procedure TfrmManTecladoTrocoTouch.btnNum5Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '5';
end;

procedure TfrmManTecladoTrocoTouch.btnNum6Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '6';
end;

procedure TfrmManTecladoTrocoTouch.btnNum7Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '7';
end;

procedure TfrmManTecladoTrocoTouch.btnNum8Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '8';
end;

procedure TfrmManTecladoTrocoTouch.btnNum9Click(Sender: TObject);
begin
  inherited;
  edtValorFPG.Text := edtValorFPG.Text + '9';
end;

procedure TfrmManTecladoTrocoTouch.btnSairClick(Sender: TObject);
begin
  inherited;
  btnCancelarClick(Sender);
end;

procedure TfrmManTecladoTrocoTouch.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  inherited;
  CanClose := vPodeFechar;
end;

procedure TfrmManTecladoTrocoTouch.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_NUMPAD0) then
  begin
    btnNum0Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD1) then
  begin
    btnNum1Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD2) then
  begin
    btnNum2Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD3) then
  begin
    btnNum3Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD4) then
  begin
    btnNum4Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD5) then
  begin
    btnNum5Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD6) then
  begin
    btnNum6Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD7) then
  begin
    btnNum7Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD8) then
  begin
    btnNum8Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_NUMPAD9) then
  begin
    btnNum9Click(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_DELETE) then
  begin
    btnDeleteClick(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_RETURN) then
  begin
    btnIncluirClick(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    btnSairClick(Sender);
    Key := 0;
    Exit;
  end
end;

procedure TfrmManTecladoTrocoTouch.FormResize(Sender: TObject);
begin
  inherited;
  pnlNumeros.Left := (ClientWidth - pnlNumeros.Width) div 2;
  pnlNumeros.Top  := (ClientHeight - pnlNumeros.Height) div 2;
end;

procedure TfrmManTecladoTrocoTouch.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
  pnlNumeros.Left := (ClientWidth - pnlNumeros.Width) div 2;
  pnlNumeros.Top  := (ClientHeight - pnlNumeros.Height) div 2;

  vPodeFechar := False;
end;

procedure TfrmManTecladoTrocoTouch.NumeroDigitado(pNum: integer);
var
  ValorAtual: Currency;
  Digito: Integer;
  vTroco: Currency;

begin
  // Captura o número do Caption do painel
  Digito := pNum;

  // Converte o texto atual para número
  ValorAtual := StrToCurrDef(StringReplace(edtValorFPG.Text, ',', '', [rfReplaceAll]), 0);

  // Multiplica por 10 e soma o novo dígito
  ValorAtual := ValorAtual * 10 + Digito;

  // Divide por 100 para voltar para formato monetário
  edtValorFPG.Text := FormatFloat('0.00', ValorAtual / 100);

  vTroco := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency + edtValorFPG.Value, 2) - TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency ,2);
  if  (vTroco > 0) then
  begin
    dbedtFC_VALOR_TROCO.Value := vTroco;
    DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency := vTroco;
  end
  else
  begin
    DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_TROCO.AsCurrency := 0;
    dbedtFC_VALOR_TROCO.Value := 0;
  end;
end;

procedure TfrmManTecladoTrocoTouch.pnlDeleteClick(Sender: TObject);
var
  vTm: Integer;
begin
  inherited;
  vTm := Length(edtValorFPG.Text) - 1;
  if (vTm >= 0) then
    edtValorFPG.Text := Copy(edtValorFPG.Text, 1, vTm);
end;

procedure TfrmManTecladoTrocoTouch.pnlLimparClick(Sender: TObject);
begin
  inherited;
  edtValorFPG.Clear;
  dbedtFC_VALOR_TROCO.Clear;
  dbedtFC_VALOR_TROCO.Value := 0;
end;

procedure TfrmManTecladoTrocoTouch.pnlNum0Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(0);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum1Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(1);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum2Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(2);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum3Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(3);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum4Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(4);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum5Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(5);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum6Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(6);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum7Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(7);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum8Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(8);
end;

procedure TfrmManTecladoTrocoTouch.pnlNum9Click(Sender: TObject);
begin
  inherited;
  Self.NumeroDigitado(9);
end;

function TfrmManTecladoTrocoTouch.VerificaSeTemPermissao: Boolean;
begin
  Result := True;
end;

end.
