unit UManOrcamentoAlterarParcela;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Buttons, JvBaseEdits, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit, Vcl.ExtCtrls, Vcl.ComCtrls, ACBrBase, ACBrEnterTab;

type
  TfrmManOrcamentoAlterarParcela = class(TForm)
    pgcManutencao: TPageControl;
    tsDadosPrincipais: TTabSheet;
    pnlDadosPrincipais: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl13: TLabel;
    edtRecDocumento: TcxTextEdit;
    edtDtVencimento: TJvDateEdit;
    edtRecValor: TJvCalcEdit;
    edtRecValorEditado: TJvCalcEdit;
    edtRecId: TcxTextEdit;
    pnlControles: TPanel;
    btnCancelar: TBitBtn;
    btnConfirmar: TBitBtn;
    ACBrEnterTab: TACBrEnterTab;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManOrcamentoAlterarParcela: TfrmManOrcamentoAlterarParcela;
  vPodeFechar: Boolean;

implementation

uses
  UClassGlobal;

{$R *.dfm}

procedure TfrmManOrcamentoAlterarParcela.btnCancelarClick(Sender: TObject);
begin
  vPodeFechar := True;
  ModalResult := mrCancel;
  Self.Close;
end;

procedure TfrmManOrcamentoAlterarParcela.btnConfirmarClick(Sender: TObject);
begin
  try
    if (edtDtVencimento.Date = 0) then
      raise Exception.Create('NÃO É POSSÍVEL CONFIRMAR SEM SELECIONAR INFORMAR A DATA DE VENCIMENTO!');

    if (edtRecValorEditado.Value <= 0) then
      raise Exception.Create('NÃO É POSSÍVEL CONFIRMAR SEM INFORMAR UM VALOR VÁLIDO!');

    vPodeFechar := True;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoAlterarParcela.FormShow(Sender: TObject);
begin
  edtRecValor.SetFocus;
end;

end.
