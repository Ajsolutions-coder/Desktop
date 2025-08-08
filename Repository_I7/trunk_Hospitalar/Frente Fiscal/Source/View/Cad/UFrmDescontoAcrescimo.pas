unit UFrmDescontoAcrescimo;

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
  Vcl.StdCtrls, JvExMask, JvToolEdit, JvBaseEdits,
  cxRadioGroup, cxStyles, cxClasses, Vcl.AppEvnts,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  Vcl.Mask, cxGroupBox, ACBrBase, ACBrEnterTab;

type
  TfrmDescontoAcrescimo = class(TFrmManPadrao)
    lblDescricao: TLabel;
    rgTipo: TcxRadioGroup;
    edtValor: TJvCalcEdit;
    lblMenuFiscal: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtValorChange(Sender: TObject);
    procedure edtValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vValor: Currency;
      vIndicador: string;   // '%' - Percentual, '$' - Valor
  end;

var
  frmDescontoAcrescimo: TfrmDescontoAcrescimo;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

uses UClassGlobal, UDMCupomFiscal, UClassCupomFiscal;

procedure TfrmDescontoAcrescimo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmDescontoAcrescimo.btnConfirmarClick(Sender: TObject);
var
  vValorItem, vValorCupom, vQtde : Currency;
begin
  inherited;

  case rgTipo.ItemIndex of
    0: vIndicador := '$';
    1: vIndicador := '%';
    2: vIndicador := '$';
    3: vIndicador := 'U';
  end;

  if rgTipo.ItemIndex = 3 then
  begin
    vValorItem := StrToCurr(ParametroAbertura.pString05);
    vQtde      := StrToCurr(ParametroAbertura.pString04);
  end
  else
    vValorItem := StrToCurr(ParametroAbertura.pString02);

  if rgTipo.ItemIndex = 3 then
  begin
    vIndicador := '$';
    if (ParametroAbertura.pString01 = 'Desconto no Item') then
      vValor := TGlobal.GetInstance.Arredondar((vQtde * (vValorItem - edtValor.Value)), 2)
    else
      vValor := TGlobal.GetInstance.Arredondar((vQtde * (edtValor.Value - vValorItem)), 2)
  end
  else
  if (rgTipo.ItemIndex = 2) then
  begin
    if (ParametroAbertura.pString01 = 'Desconto no Item') then
      vValor := TGlobal.GetInstance.Arredondar((vValorItem - edtValor.Value), 2)
    else
      vValor := TGlobal.GetInstance.Arredondar((edtValor.Value - vValorItem), 2);
  end
  else
    vValor := edtValor.Value;

  if (ParametroAbertura.pString03 = 'Item') then
  begin
    if (vIndicador = '$') then
    begin
      if (ParametroAbertura.pString01 = 'Desconto no Item') then
      begin
        if (vValor <= 0) then
        begin
          UClassCupomFiscal.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorItem) then
        begin
          UClassCupomFiscal.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
      if (ParametroAbertura.pString01 = 'Acréscimo no Item') then
      begin
        if (vValor <= 0) then
        begin
          UClassCupomFiscal.MostrarMensagem('Acréscimo supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
        if (vValor > vValorItem) then
        begin
          UClassCupomFiscal.MostrarMensagem('Acréscimo supera Valor do Item.');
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
          UClassCupomFiscal.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
      if (ParametroAbertura.pString01 = 'Acréscimo no Item') then
      begin
        if (vValor > 99.99) then
        begin
          UClassCupomFiscal.MostrarMensagem('Desconto supera Valor do Item.');
          edtValor.SetFocus;
          Exit;
        end;
      end;
    end;
  end;

  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmDescontoAcrescimo.edtValorChange(Sender: TObject);
begin
  inherited;
  if (edtValor.Text <> EmptyStr) then
    btnConfirmar.Enabled := (edtValor.Value > 0);
end;

procedure TfrmDescontoAcrescimo.edtValorKeyDown(Sender: TObject; var Key: Word;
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
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, lblMenuFiscal.Enabled);
    Exit;
  end
  else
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
  end
  else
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

procedure TfrmDescontoAcrescimo.FormShow(Sender: TObject);
begin
  inherited;
  Self.Height := 416;
  Self.Width  := 300;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  //Tipo da operação
  lblDescricao.Caption := ParametroAbertura.pString01;
  vPodeFechar := False;
  edtValor.SetFocus;
  btnConfirmar.Enabled := false;
end;

end.
