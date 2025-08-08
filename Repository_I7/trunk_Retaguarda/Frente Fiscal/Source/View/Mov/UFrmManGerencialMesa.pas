unit UFrmManGerencialMesa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, UClassGlobal;

type
  TfrmManGerencialMesa = class(TFrmManPadrao)
    lblMenuFiscal: TLabel;
    grpComanda: TGroupBox;
    grpQtdePessoas: TGroupBox;
    edtQtdePessoas: TcxTextEdit;
    edtNumero: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtNumeroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtQtdePessoasKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure VerificaComanda();
  public
    { Public declarations }
  end;

var
  frmManGerencialMesa: TfrmManGerencialMesa;
  vAbertura: TParametro;

implementation

uses
  UClassCupomFiscal;

{$R *.dfm}

procedure TfrmManGerencialMesa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManGerencialMesa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (Trim(edtNumero.Text) = EmptyStr) then
  begin
    edtNumero.SetFocus;
    raise Exception.Create('Digite o número da Mesa/Comanda.');
  end;
  try
    UClassCupomFiscal.ImprimirResumoMesa(StrToInt(edtNumero.Text), StrToInt(edtQtdePessoas.Text));
    Self.Close;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManGerencialMesa.edtNumeroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    VerificaComanda;
    Key := VK_SHIFT;
    Exit;
  end;
end;

procedure TfrmManGerencialMesa.edtQtdePessoasKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    btnConfirmar.SetFocus;
    Exit;
  end;
end;

procedure TfrmManGerencialMesa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, lblMenuFiscal.Enabled);
    Exit;
  end;
end;

procedure TfrmManGerencialMesa.FormShow(Sender: TObject);
begin
  inherited;
  edtNumero.SetFocus;
  btnConfirmar.Enabled := False;
end;

procedure TfrmManGerencialMesa.VerificaComanda;
var
  vObjComanda: TComanda;
  vComanda, vVenda: Integer;
begin
  inherited;
  if (edtNumero.Text = EmptyStr) then
  begin
    edtNumero.SetFocus;
    raise Exception.Create('Digite o número da Mesa/Comanda.');
    Exit;
  end;

  vObjComanda := UClassCupomFiscal.RetornaDadosComanda(StrToInt(edtNumero.Text));
  try
    if (vObjComanda.ComNumero = 0) then
    begin
      MessageDlg(sLineBreak +
                 'Mesa/Comanda: ' + edtNumero.Text +
                 sLineBreak +
                 sLineBreak +
                 'não foi encontrada. Verifique.', mtWarning, [mbOK], 0);
      edtNumero.Clear;
      edtNumero.SetFocus;
    end
    else
    begin
      //Pego o número da comanda digitada
      vComanda := StrToInt(edtNumero.Text);
      //Verifico se existe a comanda digitada
      vVenda := UClassCupomFiscal.VerificaSeExisteComanda(StrToInt(edtNumero.Text));
      if (vVenda = 0) then
      begin
        MessageDlg(sLineBreak +
                   'Mesa/Comanda: ' + edtNumero.Text +
                   sLineBreak +
                   sLineBreak +
                   'não foi encontrada. Verifique.', mtWarning, [mbOK], 0);
        Exit;
      end;
      btnConfirmar.Enabled := True;
      edtQtdePessoas.SetFocus;
    end;
  finally
    FreeAndNil(vObjComanda);
  end;
end;

end.
