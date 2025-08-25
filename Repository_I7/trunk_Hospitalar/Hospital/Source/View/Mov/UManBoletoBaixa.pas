unit UManBoletoBaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, Vcl.Mask, JvExMask,
  JvToolEdit, cxTextEdit, cxDBEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmManBoletoBaixa = class(TFrmManPadrao)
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
    dbedtBOL_SACADO_NOME: TcxDBTextEdit;
    dbedtBOL_SACADO_CNPJ_CPF: TcxDBTextEdit;
    Label10: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label11: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label12: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label13: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label14: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label15: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    grpDadosBaixa: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    edtVALOR_RECEBIDO: TJvCalcEdit;
    edtDataBaixa: TJvDateEdit;
    cbbFormaPgto: TcxLookupComboBox;
    lbl1: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure LancarMovimentacaoCaixa();
    function ExtrairNumero(const ATexto: string): integer;
  public
    { Public declarations }
  end;

var
  FrmManBoletoBaixa: TFrmManBoletoBaixa;

implementation

{$R *.dfm}

uses UDMBoleto, UClassGlobal, UClassBoleto, UDMFormaPagto, UClassFormaPagto, UClassMovimentoCaixa,
  UClassRecebimento, UDMRecebimento;

procedure TFrmManBoletoBaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBoletoBaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBoleto.fdqryLISTA_BOLETOVALOR_ABERTO.AsCurrency > edtVALOR_RECEBIDO.Value) then
    begin
      edtVALOR_RECEBIDO.SetFocus;
      raise Exception.Create('Valor recebido não pode ser menor que valor do Boleto - VERIFIQUE!');
    end;

    if (DMBoleto.fdqryLISTA_BOLETOVALOR_ABERTO.AsCurrency < edtVALOR_RECEBIDO.Value) then
    begin
      if not(MessageDlg('Valor recebido maior que valor do Boleto. ' + sLineBreak + 'Confirma recebimento no valor informado?', mtConfirmation, mbYesNo, 0) = mrYes) then
        Exit;
    end
    else
    if not(MessageDlg('Confirma baixa do boleto?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;

    try
      UClassBoleto.BaixarBoletoManual(DMBoleto.fdqryLISTA_BOLETOBOL_RECEBIMENTO.AsInteger,
                                      edtDataBaixa.Date,
                                      edtVALOR_RECEBIDO.Value);
      LancarMovimentacaoCaixa;


      UClassRecebimento.ImprimirRecibo('',
                                      'MENSALIDADE',
                                      DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString,
                                      edtVALOR_RECEBIDO.Value);
    except

    end;

    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := False;
    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Close;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManBoletoBaixa.ExtrairNumero(const ATexto: string): integer;
var
  P1, P2: Integer;
  S: string;
begin
  Result := 0; // valor padrão
  P1 := Pos('C', ATexto);
  if P1 > 0 then
  begin
    P2 := Pos('-', ATexto);
    if P2 > P1 then
    begin
      S := Copy(ATexto, P1 + 1, P2 - P1 - 1);
      Result := StrToIntDef(S, 0); // converte ou retorna 0 se falhar
    end;
  end;
end;

procedure TFrmManBoletoBaixa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBoleto.FecharQueryBoletoConf;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := False;
end;

procedure TFrmManBoletoBaixa.FormShow(Sender: TObject);
var
  vAberturaConf: TParametro;
begin
  inherited;
  vAberturaConf.pInteger01 := DMBoleto.fdqryLISTA_BOLETOBOL_BOLETO_CONF.AsInteger;
  UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  UClassFormaPagto.AbrirQueryPesquisa;
  edtDataBaixa.Date := getDate;
  cbbFormaPgto.SetFocus;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := False;
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filter := '(FPG_ESPECIE_MOEDA <> ''BL'')';
  DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := True;
end;

procedure TFrmManBoletoBaixa.LancarMovimentacaoCaixa;
  procedure MovimentarCaixa(pMoeda: string; pValor: Currency);
  var
    ObjMovCaixa : TMovimentoCaixa;
    vDescMoeda: string;
  begin
    if (pMoeda = 'PX') then
      vDescMoeda := 'PIX'
    else
    if (pMoeda = 'DN') then
      vDescMoeda := 'DINHEIRO'
    else
    if (pMoeda = 'CC') then
      vDescMoeda := 'CARTAO CRE'
    else
    if (pMoeda = 'CD') then
      vDescMoeda := 'CARTAO DEB';

    ObjMovCaixa := TMovimentoCaixa.Create;
    try
      // Alimentar Objeto para passar por parametro
      ObjMovCaixa.MovCaixa         := Tglobal.GetInstance.EmpcRecCaixa;
      ObjMovCaixa.MovDebitoCredito := 'C';
      ObjMovCaixa.MovDtEmissao     := getDate;
      ObjMovCaixa.MovValor         := pValor;
      ObjMovCaixa.MovCompensado    := 'S';
      ObjMovCaixa.MovStatus        := 'P';
      ObjMovCaixa.MovDtCompensado  := edtDataBaixa.Date;
      ObjMovCaixa.MovDtAgendado    := dmBoleto.fdqryLISTA_BOLETOBOL_DT_DOCUMENTO.AsDateTime;
      ObjMovCaixa.MovUsuario       := TGlobal.GetInstance.UsuId;
      ObjMovCaixa.MovDtLancamento  := getNow;
      ObjMovCaixa.MovHistorico     := Copy('CREDITO REF ' +  vDescMoeda +
                                           ' BX MANUAL: ' + dmBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString +
                                           ' ' + dbedtBOL_SACADO_NOME.Text, 1, 100);
      ObjMovCaixa.MovObservacao    := EmptyStr;
      ObjMovCaixa.MovOrigem        := 'BOLETO';
      ObjMovCaixa.MovEspecieMoeda  := pMoeda;
      ObjMovCaixa.MovIdOrigem      := dmBoleto.fdqryLISTA_BOLETOBOL_ID_ORIGEM.AsInteger;
      ObjMovCaixa.MovCliente       := dmBoleto.fdqryLISTA_BOLETOREC_CLIENTE.AsInteger;

      // Lançar movimentação conta bancária
      UClassMovimentoCaixa.IncluirMovimentacaoCaixa(ObjMovCaixa, DMBoleto.fdtrnsBoleto);
    finally
      FreeAndnil(ObjMovCaixa);
    end;
  end;
begin
  // Dinheiro
  if (cbbFormaPgto.EditValue = 'PX') then
    MovimentarCaixa('PX', edtVALOR_RECEBIDO.Value);

  if (cbbFormaPgto.EditValue = 'DN') then
    MovimentarCaixa('DN', edtVALOR_RECEBIDO.Value);
  // Cartao CREDITO
  if (cbbFormaPgto.EditValue = 'CC') then
    MovimentarCaixa('CC', edtVALOR_RECEBIDO.Value);

  if (cbbFormaPgto.EditValue = 'CD') then
    MovimentarCaixa('CD', edtVALOR_RECEBIDO.Value);

end;

end.
