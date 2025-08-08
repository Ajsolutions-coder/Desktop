unit UFrmManTransferenciaMesa;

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
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UClassGlobal;

type
  TfrmManTransferenciaMesa = class(TFrmManPadrao)
    pnl1: TPanel;
    grpOrigem: TGroupBox;
    edtMesaOrigem: TcxTextEdit;
    grpDestino: TGroupBox;
    edtMesaDestino: TcxTextEdit;
    lblMenuFiscal: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtMesaOrigemKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtMesaDestinoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure VerificaComandaOrigem();
    procedure VerificaComandaDestino();
  public
    { Public declarations }
  end;

var
  frmManTransferenciaMesa: TfrmManTransferenciaMesa;
  vVenda, vVendaDestino: Integer;
  vExiteComanda: Boolean;
  vAbertura: TParametro;

implementation

uses
  UClassCupomFiscal;

{$R *.dfm}

procedure TfrmManTransferenciaMesa.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    vExiteComanda := False;
    btnConfirmar.Enabled := False;
    grpDestino.Enabled := False;
    edtMesaOrigem.SetFocus;
  end;
end;

procedure TfrmManTransferenciaMesa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManTransferenciaMesa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCupomFiscal.TransferirMesas(vVenda, vVendaDestino, StrToInt(edtMesaOrigem.Text), vExiteComanda);
    Self.Close;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManTransferenciaMesa.edtMesaDestinoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
  begin
    VerificaComandaDestino();
    Exit;
  end;
end;

procedure TfrmManTransferenciaMesa.edtMesaOrigemKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
  begin
    VerificaComandaOrigem();
    Exit;
  end;
end;

procedure TfrmManTransferenciaMesa.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmManTransferenciaMesa.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('SHOW');
end;

procedure TfrmManTransferenciaMesa.VerificaComandaDestino;
var
  vObjComanda: TComanda;
  vComanda: Integer;
begin
  inherited;
  if (edtMesaDestino.Text = EmptyStr) then
  begin
    MessageDlg('Digite o número da Mesa/Comanda.', mtError, [mbOK], 0);
    Exit;
  end;

  vObjComanda := UClassCupomFiscal.RetornaDadosComanda(StrToInt(edtMesaDestino.Text));
  try
    if (vObjComanda.ComNumero = 0) then
    begin
      MessageDlg(sLineBreak +
                 'Mesa/Comanda: ' + edtMesaDestino.Text +
                 sLineBreak +
                 sLineBreak +
                 'não foi encontrada. Verifique.', mtWarning, [mbOK], 0);
      edtMesaDestino.Clear;
      edtMesaDestino.SetFocus;
    end
    else
    begin
      //Pego o número da comanda digitada
      vComanda := StrToInt(edtMesaDestino.Text);
      //Verifico se existe a comanda digitada
      vVendaDestino := UClassCupomFiscal.VerificaSeExisteComanda(StrToInt(edtMesaDestino.Text));
      if (vVendaDestino > 0) then
      begin
        vExiteComanda := True;
        if (MessageDlg(sLineBreak +
                       'Mesa/Comanda: ' + edtMesaDestino.Text +
                       sLineBreak +
                       sLineBreak +
                       'encontra-se em consumo. Deseja continuar?', mtConfirmation, mbYesNo, 1) = mrNo)
        then
        begin
          vExiteComanda := False;
          Exit;
        end;
      end;
      btnConfirmar.Enabled := True;
      btnConfirmar.SetFocus;
    end;
  finally
    FreeAndNil(vObjComanda);
  end;
end;

procedure TfrmManTransferenciaMesa.VerificaComandaOrigem;
var
  vObjComanda: TComanda;
  vComanda: Integer;
begin
  inherited;
  if (edtMesaOrigem.Text = EmptyStr) then
  begin
    MessageDlg('Digite o número da Mesa/Comanda.', mtError, [mbOK], 0);
    Exit;
  end;

  vObjComanda := UClassCupomFiscal.RetornaDadosComanda(StrToInt(edtMesaOrigem.Text));
  try
    if (vObjComanda.ComNumero = 0) then
    begin
      MessageDlg(sLineBreak +
                 'Mesa/Comanda: ' + edtMesaOrigem.Text +
                 sLineBreak +
                 sLineBreak +
                 'não foi encontrada. Verifique.', mtWarning, [mbOK], 0);
      edtMesaOrigem.Clear;
      edtMesaOrigem.SetFocus;
    end
    else
    begin
      //Pego o número da comanda digitada
      vComanda := StrToInt(edtMesaOrigem.Text);
      //Verifico se existe a comanda digitada
      vVenda := UClassCupomFiscal.VerificaSeExisteComanda(StrToInt(edtMesaOrigem.Text));
      if (vVenda = 0) then
      begin
        MessageDlg(sLineBreak +
                   'Mesa/Comanda: ' + edtMesaOrigem.Text +
                   sLineBreak +
                   sLineBreak +
                   'não foi encontrada. Verifique.', mtWarning, [mbOK], 0);
        Exit;
      end;
      grpDestino.Enabled := True;
      edtMesaDestino.SetFocus;
    end;
  finally
    FreeAndNil(vObjComanda);
  end;
end;

end.
