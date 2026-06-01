unit UManOrcamentoDescontoAcrescimo;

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
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons,
  JvExExtCtrls, JvShape, dxSkinWXI, dxUIAClasses;

type
  TfrmManOrcamentoDescontoAcrescimo = class(TFrmManPadrao)
    jvshp1: TJvShape;
    lblDescricao: TLabel;
    pnlTipo: TPanel;
    jvshp2: TJvShape;
    rgTipo: TcxRadioGroup;
    jvshp3: TJvShape;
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
      vValor, vExcedente: Currency;
      vIndicador: string;   // '%' - Percentual, '$' - Valor
  end;

var
  frmManOrcamentoDescontoAcrescimo: TfrmManOrcamentoDescontoAcrescimo;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

uses UClassGlobal, UFrmProdutoNaoCadastrado, UClassOrcamento, UDMOrcamento, UDMBase;

procedure TfrmManOrcamentoDescontoAcrescimo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmManOrcamentoDescontoAcrescimo.btnConfirmarClick(Sender: TObject);
var
  vValorItem, vValorCupom, vPercDesconto : Currency;
  vIndicadorPerc: string;
begin
  inherited;
  if (ParametroAbertura.pString01 = 'Desconto Venda') then
  begin
    // Se não puder alterar desconto e valor não for zero ou não for igual valor definido na conf apresenta erro
    if (DMOrcamento.fdqryTB_ECFECF_ALTERAR_DESCONTO.AsString = 'N') and not((edtValor.Value = 0) or (edtValor.Value = DMOrcamento.fdqryTB_ECFECF_DESC_PADRAO_VALOR.AsCurrency)) then
    begin
      MessageDlg('Configuração não permite aplicar valor de desconto informado - VERIFIQUE', mtWarning, [mbOk], 0);
      exit;
    end;
  end;

  vValor := 0;
  vPercDesconto := 0;
//  vExcedente := 0;

  //Não deixar dar desconto a mais do que está na tabela
  //caso o cliente queira dar mais, abrirá a tela para liberar o desconto
  if (ParametroAbertura.pString01 = 'Desconto no Item') then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO.AsString = 'D') and (rgTipo.ItemIndex = 1) then
    begin
      if (edtValor.Value > DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR.AsCurrency) then
      begin
        if not(UClassOrcamento.VerificarPermissao(ParametroAbertura.pString01, 'S')) then
        begin
          UClassOrcamento.MostrarMensagem('Usuário não tem permissão para a operação.');
          Exit;
        end;
      end;
    end;
  end;

  case rgTipo.ItemIndex of
    0: vIndicador := '$';
    1: vIndicador := '%';
    2: vIndicador := 'T';
    3: vIndicador := 'U';
  end;

  //Guardo o indicador original, para fazer o calculo da porcentagem e comparar com o desconto excedente
  vIndicadorPerc := vIndicador;

  if (vIndicador = 'U') then
  begin
    vIndicador := '$';
    vValor := TGlobal.GetInstance.Arredondar((DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE.AsCurrency *
                                             (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency - edtValor.Value)), 2);
  end
  else
  if (vIndicador = 'T') then
  begin
    vIndicador := '$';
    if (ParametroAbertura.pString01 = 'Desconto no Item') then
        vValor := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency - edtValor.Value, 2);
    if (ParametroAbertura.pString01 = 'Acréscimo no Item') then
        vValor := TGlobal.GetInstance.Arredondar(edtValor.Value - DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency, 2);
    if (ParametroAbertura.pString01 = 'Desconto Venda') then
        vValor := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - edtValor.Value, 2);
    if (ParametroAbertura.pString01 = 'Acréscimo Venda') then
        vValor := TGlobal.GetInstance.Arredondar(edtValor.Value - DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency, 2);
  end
  else
    vValor := edtValor.Value;

  if ((vExcedente > 0) and (vValor > 0)) then
  begin
    if (ParametroAbertura.pString01 = 'Desconto Venda') then
    begin
      if (vIndicadorPerc = 'T') or (vIndicadorPerc = '$') then
      begin
        vPercDesconto :=  ((DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency -
                           (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - vValor)) * 100 /
                           (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - vValor));
      end
      else
        vPercDesconto := vValor;

      if (vPercDesconto > vExcedente) then
        raise Exception.Create('Valor de desconto extrapola % máxima da Tabela de Preço. Verifique!');
    end;
  end;

  if (ParametroAbertura.pString03 = 'Item') then
  begin

    if not(DMOrcamento.fdqryTB_ORCAMENTOORC_TABELA_PRECO.AsInteger > 0) then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_DESCONTO_MAXIMO.AsInteger > 0) then
      begin
          if (vIndicadorPerc = 'T') or (vIndicadorPerc = '$') then
          begin
            vPercDesconto :=  ((DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency -
                               (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency - vValor)) * 100 /
                               (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL.AsCurrency - vValor));
          end
          else
            vPercDesconto := vValor;

        if (vPercDesconto > DMOrcamento.fdqryTB_ECFECF_DESCONTO_MAXIMO.AsInteger) then
        begin
          if not(UClassOrcamento.VerificarPermissao('Desconto Item', 'G')) then
          begin
            UClassOrcamento.MostrarMensagem('Usuário não tem permissão para a operação.');
            Exit;
          end;
        end;
      end;
    end;

    //Verifico se o desconto é maior que o valor do produto
    vValorItem := StrToCurr(ParametroAbertura.pString02);
    if (vIndicador = '$') then
    begin
      if (ParametroAbertura.pString01 = 'Desconto no Item') then
      begin
        if (vValor < 0) then
        begin
          UClassOrcamento.MostrarMensagem('Desconto Negativo');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorItem) then
        begin
          UClassOrcamento.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
      if (ParametroAbertura.pString01 = 'Acréscimo no Item') then
      begin
        if (vValor < 0) then
        begin
          UClassOrcamento.MostrarMensagem('Acréscimo Negativo.');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorItem) then
        begin
          UClassOrcamento.MostrarMensagem('Acréscimo supera Valor do Item.');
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
          UClassOrcamento.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;

      if (ParametroAbertura.pString01 = 'Acréscimo no Item') then
      begin
        if (vValor > 99.99) then
        begin
          UClassOrcamento.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;

    end;
  end;

  if (ParametroAbertura.pString03 = 'Cupom') then
  begin
    //Verifico se o desconto é maior que o valor do cupom
    vValorCupom := DMOrcamento.fdqryTB_ORCAMENTOFC_SUB_TOTAL.AsCurrency;
    if (vIndicador = '$') then
    begin
      if (ParametroAbertura.pString01 = 'Desconto Venda') then
      begin
        if (vValor < 0) then
        begin
          UClassOrcamento.MostrarMensagem('Desconto Negativo.');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorCupom) then
        begin
          UClassOrcamento.MostrarMensagem('Desconto supera Valor da Venda.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
      if (ParametroAbertura.pString01 = 'Acréscimo Venda') then
      begin
        if (vValor < 0) then
        begin
          UClassOrcamento.MostrarMensagem('Acréscimo Negativo.');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorCupom) then
        begin
          UClassOrcamento.MostrarMensagem('Acréscimo supera Valor da Venda.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
    end;

    if (vIndicador = '%') then
    begin
      if (ParametroAbertura.pString01 = 'Desconto Venda') then
      begin
        if (vValor > 99.99) then
        begin
          UClassOrcamento.MostrarMensagem('Desconto supera Valor da Venda.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
      if (ParametroAbertura.pString01 = 'Acréscimo Venda') then
      begin
        if (vValor > 99.99) then
        begin
          UClassOrcamento.MostrarMensagem('Acréscimo supera Valor da Venda.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
    end;
  end;
  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmManOrcamentoDescontoAcrescimo.edtValorChange(Sender: TObject);
begin
  inherited;
//  if (edtValor.Text <> EmptyStr) then
//    btnConfirmar.Enabled := (edtValor.Value > 0);
end;

procedure TfrmManOrcamentoDescontoAcrescimo.edtValorKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmManOrcamentoDescontoAcrescimo.FormKeyDown(Sender: TObject;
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

procedure TfrmManOrcamentoDescontoAcrescimo.FormShow(Sender: TObject);
begin
  inherited;
//  Self.Height := 380;
//  Self.Width  := 300;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  //Tipo da operação
  lblDescricao.Caption := ParametroAbertura.pString01;
  vPodeFechar := False;
  edtValor.SetFocus;
  //btnConfirmar.Enabled := false;

  //aparecer o desconto unitário
  if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_DESCONTO_UNITARIO.AsString = 'S') then
  begin
    rgTipo.Properties.Items.Add;
    rgTipo.Properties.Items[rgTipo.Properties.Items.Count -1].Caption := '[F5] - Valor Unitário';
  end;

  if (ParametroAbertura.pString01 = 'Desconto Venda') then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_DESC_PADRAO_TIPO.AsString = '$') then
      rgTipo.ItemIndex := 0
    else
    if (DMOrcamento.fdqryTB_ECFECF_DESC_PADRAO_TIPO.AsString = '%') then
      rgTipo.ItemIndex := 1;

    rgTipo.Enabled := (DMOrcamento.fdqryTB_ECFECF_ALTERAR_DESCONTO.AsString <> 'N');

    edtValor.Value := DMOrcamento.fdqryTB_ECFECF_DESC_PADRAO_VALOR.AsCurrency;
  end;
end;

end.
