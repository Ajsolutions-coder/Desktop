unit UManDescartaValorRecebimento;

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
  dxSkinXmas2008Blue, cxCheckBox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, UClassGlobal;

type
  TfrmManDescartaValorRecebimento = class(TFrmManPadrao)
    chkJuros: TcxCheckBox;
    chkResiduo: TcxCheckBox;
    dbedtREC_VALOR_JUROS: TJvDBCalcEdit;
    dbedtREC_VALOR_MULTA: TJvDBCalcEdit;
    dbedtVALOR_ABERTO: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManDescartaValorRecebimento: TfrmManDescartaValorRecebimento;

implementation

uses
  UDMRecebimento, UClassRecebimento;

{$R *.dfm}

procedure TfrmManDescartaValorRecebimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManDescartaValorRecebimento.btnConfirmarClick(Sender: TObject);
var
  objRecebimentoItem: TRecebimentoItem;
begin
  inherited;
  if chkJuros.Checked = True then
  begin
    DMRecebimento.fdqryDESCARTAR_VALOR.Edit;
      DMRecebimento.fdqryDESCARTAR_VALORREC_COBRAR_JUROS.AsString := 'N';
      DMRecebimento.fdqryDESCARTAR_VALORREC_STATUS.AsString := 'BX';
    DMRecebimento.fdqryDESCARTAR_VALOR.Post;
  end;

  if chkResiduo.Checked = True then
  begin
    DMRecebimento.fdqryDESCARTAR_VALOR.Edit;
      DMRecebimento.fdqryDESCARTAR_VALORREC_STATUS.AsString := 'BX';
    DMRecebimento.fdqryDESCARTAR_VALOR.Post;

   // Incluir Movimentação Recebimento
    objRecebimentoItem := TRecebimentoItem.Create;
    try
      objRecebimentoItem.RitRecebimento     := DMRecebimento.fdqryDESCARTAR_VALORREC_ID.AsInteger;
      objRecebimentoItem.RitAcao            := 'RC';
      objRecebimentoItem.RitDtAcao          := getNow;
      objRecebimentoItem.RitValor           := DMRecebimento.fdqryDESCARTAR_VALORVALOR_ABERTO.AsCurrency;
      objRecebimentoItem.RitHistorico       := 'VALOR DESCARTADO';
      objRecebimentoItem.RitDtLancamento    := getNow;
      objRecebimentoItem.RitOrigemMovimento := 'BD.RESIDUO';
      objRecebimentoItem.RitOrigemNumero    := DMRecebimento.fdqryDESCARTAR_VALORREC_ID.AsInteger;
      objRecebimentoItem.RitEspecieMoeda    := 'IN';
      objRecebimentoItem.RitUsuario         := TGlobal.GetInstance.UsuId;
      //objRecebimentoItem.RitCaixa           := pObjRecebimento.RecCaixa;
      UClassRecebimento.IncluirMovimentacaoRecebimento(objRecebimentoItem, DMRecebimento.fdtrnsRecebimento);
    finally
      FreeAndNil(objRecebimentoItem);
    end;
  end;
  Self.Close;
end;

procedure TfrmManDescartaValorRecebimento.FormShow(Sender: TObject);
begin
  inherited;
  ParametroAbertura.pInteger01 := DMRecebimento.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
  UClassRecebimento.AbrirQueryListaDescartarValor(ParametroAbertura);
  chkJuros.SetFocus;
end;

end.
