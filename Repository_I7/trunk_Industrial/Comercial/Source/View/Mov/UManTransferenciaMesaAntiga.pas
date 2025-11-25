unit UManTransferenciaMesaAntiga;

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
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  UClassGlobal;

type
  TfrmManTransferenciaMesaAntiga = class(TFrmManPadrao)
    pnl1: TPanel;
    grpOrigem: TGroupBox;
    edtMesaOrigem: TcxTextEdit;
    grpDestino: TGroupBox;
    edtMesaDestino: TcxTextEdit;
    procedure edtMesaOrigemKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtMesaDestinoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure VerificaComandaOrigem();
    procedure VerificaComandaDestino();
  public
    { Public declarations }
  end;

var
  frmManTransferenciaMesaAntiga: TfrmManTransferenciaMesaAntiga;
  vVenda, vVendaDestino: Integer;
  vExiteComanda: Boolean;
  vAbertura: TParametro;

implementation

uses
  UClassOrcamento;

{$R *.dfm}

procedure TfrmManTransferenciaMesaAntiga.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    vExiteComanda := False;
    btnConfirmar.Enabled := False;
    grpDestino.Enabled := False;
    edtMesaOrigem.SetFocus;
  end;
end;

procedure TfrmManTransferenciaMesaAntiga.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManTransferenciaMesaAntiga.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.TransferirMesas(vVenda,
                                    vVendaDestino,
                                    StrToInt(edtMesaOrigem.Text),
                                    'C',
                                    vExiteComanda);
    Self.Close;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManTransferenciaMesaAntiga.edtMesaDestinoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
  begin
    VerificaComandaDestino();
    Exit;
  end;
end;

procedure TfrmManTransferenciaMesaAntiga.edtMesaOrigemKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) then
  begin
    VerificaComandaOrigem();
    Exit;
  end;
end;

procedure TfrmManTransferenciaMesaAntiga.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('SHOW');
end;

procedure TfrmManTransferenciaMesaAntiga.VerificaComandaDestino;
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

  vObjComanda := UClassOrcamento.RetornaDadosComanda(StrToInt(edtMesaDestino.Text));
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
      vVendaDestino := UClassOrcamento.VerificaSeExisteComanda(StrToInt(edtMesaDestino.Text));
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

procedure TfrmManTransferenciaMesaAntiga.VerificaComandaOrigem;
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

  vObjComanda := UClassOrcamento.RetornaDadosComanda(StrToInt(edtMesaOrigem.Text));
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
      vVenda := UClassOrcamento.VerificaSeExisteComanda(StrToInt(edtMesaOrigem.Text));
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
