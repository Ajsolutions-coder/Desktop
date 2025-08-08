unit UFrmManImportarPreVendaMapa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls,
  JvExMask, JvToolEdit, JvBaseEdits, cxStyles, cxClasses, Vcl.AppEvnts,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, ACBrBase, ACBrEnterTab, Vcl.Mask;

type
  TfrmManImportarPreVendaMapa = class(TFrmManPadrao)
    edtNumero: TJvComboEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtNumeroKeyPress(Sender: TObject; var Key: Char);
    procedure edtNumeroButtonClick(Sender: TObject);
  private
    { Private declarations }
    function Ret_Numero(Key: Char; Texto: string; EhDecimal: Boolean = False): Char;
  public
    { Public declarations }
    vIDOrcamento, vIDComanda: Integer;
  end;

var
  frmManImportarPreVendaMapa: TfrmManImportarPreVendaMapa;
  vPodeFechar: Boolean;
  vAbertura: TParametro;

implementation

{$R *.dfm}

uses UntPesquisar, UDMOrcamento, UClassOrcamento;

procedure TfrmManImportarPreVendaMapa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  vPodeFechar := True;
  ModalResult := mrCancel;
end;

procedure TfrmManImportarPreVendaMapa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vIDOrcamento := 0;
  vIDComanda := 0;
  if (Trim(edtNumero.Text) = EmptyStr) then
    Exit;
  try
    if (DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString = 'S') then
    begin
      vIDOrcamento := UClassOrcamento.BuscaDadosComanda(StrToIntDef(edtNumero.Text, 0), 'F');
      vIDComanda := StrToIntDef(edtNumero.Text, 0);
    end
    else
      vIDOrcamento := StrToInt(edtNumero.Text);

    UClassOrcamento.AbrirQueryPesquisaOrcamento(vIDOrcamento);

    if (DMOrcamento.fdqryPESQUISA_ORCAMENTO.RecordCount > 0) then
    begin
      vPodeFechar := True;
      ModalResult := mrOk;
    end
    else
    begin
      MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      edtNumero.SetFocus;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManImportarPreVendaMapa.edtNumeroButtonClick(Sender: TObject);
begin
  inherited;
//  try
//    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNotaFiscalEmitida.RetornaQueryPesquisaPreVenda, 940, 600);
//    try
//      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pré-Venda';
//      if (FrmPesquisar.ShowModal = mrOk) then
//        //edtNumero.Text := DMNFCe.fdqryPESQUISA_PRE_VENDAORC_ID.AsString;   Jorginho
//    finally
//      FrmPesquisar.Release;
//      //DMNFCe.fdqryPESQUISA_PRE_VENDA.Close;    Jorginho
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TfrmManImportarPreVendaMapa.edtNumeroKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  Key := Ret_Numero(Key, edtNumero.Text );
end;

procedure TfrmManImportarPreVendaMapa.FormShow(Sender: TObject);
begin
  inherited;
  vPodeFechar := False;
  edtNumero.SetFocus;
end;

function TfrmManImportarPreVendaMapa.Ret_Numero(Key: Char; Texto: string;
  EhDecimal: Boolean): Char;
var
  DecimalSeparator: Char;
begin
  if  not EhDecimal then
  begin
    if not(Key in ['0'..'9', Chr(8)]) then
        Key := #0;
  end
  else
  begin
    if  Key = #46 then
      Key := DecimalSeparator;
    if  not(Key in ['0'..'9', Chr(8), DecimalSeparator]) then
      Key := #0
    else
    if (Key = DecimalSeparator) and (Pos(Key, Texto) > 0 ) then
      Key := #0;
  end;
  Result := Key;
end;

end.
