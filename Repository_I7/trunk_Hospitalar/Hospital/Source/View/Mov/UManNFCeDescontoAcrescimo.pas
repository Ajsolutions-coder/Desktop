unit UManNFCeDescontoAcrescimo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, cxGroupBox,
  cxRadioGroup, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TfrmManNFCeDescontoAcrescimo = class(TFrmManPadrao)
    lblDescricao: TLabel;
    rgTipo: TcxRadioGroup;
    edtValor: TJvCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtValorChange(Sender: TObject);
    procedure edtValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vValor: Currency;
      vIndicador: string;   // '%' - Percentual, '$' - Valor
  end;

var
  frmManNFCeDescontoAcrescimo: TfrmManNFCeDescontoAcrescimo;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

uses UClassGlobal, UFrmProdutoNaoCadastrado, UClassNotaFiscalEmitida, UDMNotaFiscalEmitida, UDMNFCe;

procedure TfrmManNFCeDescontoAcrescimo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmManNFCeDescontoAcrescimo.btnConfirmarClick(Sender: TObject);
var
  vValorItem, vValorCupom, vDescAnterior: Currency;
begin
  inherited;
  if (ParametroAbertura.pString01 = 'Desconto Cupom') then
  begin
    // Se não puder alterar desconto e valor não for zero ou não for igual valor definido na conf apresenta erro
    if (DMNFCe.fdqryTB_NFCeECF_DESCONTO_NFCE.AsString <> 'S') then
    begin
      if (DMNFCe.fdqryTB_NFCeECF_ALTERAR_DESCONTO.AsString = 'N') and not((edtValor.Value = 0) or (edtValor.Value = DMNFCe.fdqryTB_NFCeECF_DESC_PADRAO_VALOR.AsCurrency)) then
      begin
        MessageDlg('Configuração não permite aplicar valor de desconto informado - VERIFIQUE', mtWarning, [mbOk], 0);
        exit;
      end;
    end;
  end;

  vValor := 0;
  vDescAnterior := 0;

  case rgTipo.ItemIndex of
    0: vIndicador := '$';
    1: vIndicador := '%';
    2: vIndicador := 'T';
    3: vIndicador := 'U';
  end;

  if (vIndicador = 'U') then
  begin
    vIndicador := '$';
    vValor := TGlobal.GetInstance.Arredondar((DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsCurrency *
                                             (DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency - edtValor.Value)), 2);
  end
  else
  if (vIndicador = 'T') then
  begin
    vIndicador := '$';
    vDescAnterior := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency -
                      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency);

    if (ParametroAbertura.pString01 = 'Desconto no Item') then
        vValor := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency - edtValor.Value, 2);

    if (ParametroAbertura.pString01 = 'Acréscimo no Item') then
        vValor := TGlobal.GetInstance.Arredondar(edtValor.Value - DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL.AsCurrency, 2);

    if (ParametroAbertura.pString01 = 'Desconto NFC-e') then
        vValor := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency -
                                                 (edtValor.Value + vDescAnterior), 2);
    if (ParametroAbertura.pString01 = 'Acréscimo NFC-e') then
        vValor := TGlobal.GetInstance.Arredondar((edtValor.Value + vDescAnterior) -
                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency, 2);
  end
  else
    vValor := edtValor.Value;

  if (ParametroAbertura.pString03 = 'Item') then
  begin
    //Verifico se o desconto é maior que o valor do produto
    vValorItem := StrToCurr(ParametroAbertura.pString02);
    if (vIndicador = '$') then
    begin
      if (ParametroAbertura.pString01 = 'Desconto no Item') then
      begin
        if (vValor < 0) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Desconto Negativo');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorItem) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
      if (ParametroAbertura.pString01 = 'Acréscimo no Item') then
      begin
        if (vValor < 0) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Acréscimo Negativo.');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorItem) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Acréscimo supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
    end;

    if (vIndicador = '%') then
    begin

      if (ParametroAbertura.pString01 = 'Desconto no Item') then
      begin
        if (vValor > 99.99) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;

      if (ParametroAbertura.pString01 = 'Acréscimo no Item') then
      begin
        if (vValor > 99.99) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;

    end;
  end;

  if (ParametroAbertura.pString03 = 'Cupom') then
  begin
    //Verifico se o desconto é maior que o valor do cupom
    vValorCupom := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PRODUTOS.AsCurrency;
    if (vIndicador = '$') then
    begin
      if (ParametroAbertura.pString01 = 'Desconto Cupom') then
      begin
        if (vValor < 0) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Desconto Negativo.');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorCupom) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Desconto supera Valor do Cupom.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
      if (ParametroAbertura.pString01 = 'Acréscimo Cupom') then
      begin
        if (vValor < 0) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Acréscimo Negativo.');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorCupom) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Acréscimo supera Valor do Cupom.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
    end;

    if (vIndicador = '%') then
    begin
      if (ParametroAbertura.pString01 = 'Desconto Cupom') then
      begin
        if (vValor > 99.99) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Desconto supera Valor do Cupom.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
      if (ParametroAbertura.pString01 = 'Acréscimo Cupom') then
      begin
        if (vValor > 99.99) then
        begin
          UClassNotaFiscalEmitida.MostrarMensagem('Acréscimo supera Valor do Cupom.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
    end;
  end;
  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmManNFCeDescontoAcrescimo.edtValorChange(Sender: TObject);
begin
  inherited;
//  if (edtValor.Text <> EmptyStr) then
//    btnConfirmar.Enabled := (edtValor.Value > 0);
end;

procedure TfrmManNFCeDescontoAcrescimo.edtValorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  vAbertura: TParametro;
begin
  //Desabilita a tecla Menos (-)
  if (Key = VK_SUBTRACT) or (Key = VK_OEM_MINUS) then
  begin
    keybd_event(VK_BACK, 0, 0, 0);
    Exit;
  end;
end;

procedure TfrmManNFCeDescontoAcrescimo.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (rgTipo.Enabled) then
  begin
    if (Key = VK_F2) then
      rgTipo.ItemIndex := 0
    else
    if (Key = VK_F3) then
      rgTipo.ItemIndex := 1
    else
    if (Key = VK_F4) then
    begin
      Key := VK_SHIFT;
      rgTipo.ItemIndex := 2;
    end
    else
    if (Key = VK_F5) then
    begin
      Key := VK_SHIFT;
      rgTipo.ItemIndex := 3;
    end;
  end;
  if (Key = VK_F12) then
  begin
    btnConfirmarClick(Sender);
    Exit;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    btnCancelarClick(Sender);
    Exit;
  end;
end;

procedure TfrmManNFCeDescontoAcrescimo.FormShow(Sender: TObject);
begin
  inherited;
  Self.Height := 358;
  Self.Width  := 300;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  //Tipo da operação
  lblDescricao.Caption := ParametroAbertura.pString01;
  vPodeFechar := False;
  edtValor.SetFocus;
  //btnConfirmar.Enabled := false;
  if (ParametroAbertura.pString01 = 'Desconto Cupom') then
  begin
    if (DMNFCe.fdqryTB_NFCeECF_DESC_PADRAO_TIPO.AsString = '$') then
      rgTipo.ItemIndex := 0
    else
    if (DMNFCe.fdqryTB_NFCeECF_DESC_PADRAO_TIPO.AsString = '%') then
      rgTipo.ItemIndex := 1;

    rgTipo.Enabled := (DMNFCe.fdqryTB_NFCeECF_ALTERAR_DESCONTO.AsString <> 'N');

    edtValor.Value := DMNFCe.fdqryTB_NFCeECF_DESC_PADRAO_VALOR.AsCurrency;
  end;
end;

end.
