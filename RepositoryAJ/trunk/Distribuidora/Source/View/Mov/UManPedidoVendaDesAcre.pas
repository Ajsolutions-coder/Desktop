unit UManPedidoVendaDesAcre;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Winapi.Windows, Vcl.ExtCtrls, cxRadioGroup,
  JvBaseEdits, System.StrUtils, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit,
  cxGroupBox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TfrmManPedidoVendaDesAcre = class(TFrmManPadrao)
    pnl1: TPanel;
    grpEstoque: TGroupBox;
    cxrdgrpOpcoesDesconto: TcxRadioGroup;
    grpValor: TGroupBox;
    edtValor: TJvCalcEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vTipo: string;
      vValor: Currency;
  end;

var
  frmManPedidoVendaDesAcre: TfrmManPedidoVendaDesAcre;

implementation

{$R *.dfm}

uses UDMPedidoVenda, UClassGlobal;

procedure TfrmManPedidoVendaDesAcre.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TfrmManPedidoVendaDesAcre.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    case cxrdgrpOpcoesDesconto.ItemIndex of
      0: vTipo := 'V';
      1: vTipo := 'P';
      2: vTipo := 'T';
    end;

    vValor := edtValor.Value;

    ModalResult := mrOk;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManPedidoVendaDesAcre.edtValorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  //Desabilita a tecla Menos (-)
  if (Key = VK_SUBTRACT) or (Key = VK_OEM_MINUS) then
  begin
    keybd_event(VK_BACK, 0, 0, 0);
    Exit;
  end;
end;

procedure TfrmManPedidoVendaDesAcre.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) then
    cxrdgrpOpcoesDesconto.ItemIndex := 0
  else
  if (Key = VK_F3) then
    cxrdgrpOpcoesDesconto.ItemIndex := 1
  else
  if (Key = VK_F4) then
  begin
    if (ParametroAbertura.pString01 = 'D') then
      cxrdgrpOpcoesDesconto.ItemIndex := 2
    else
    begin
      MessageDlg('OPÇÃO NÃO DISPONÍVEL PARA ACRÉSCIMO' + #13#10, mtInformation, [mbOK], 0);
      Exit;
    end
  end;
end;

procedure TfrmManPedidoVendaDesAcre.FormShow(Sender: TObject);
begin
  inherited;
  edtValor.SetFocus;
  if (ParametroAbertura.pString01 = 'A') then
  begin
    Self.Caption := 'Pedido de Venda - ACRÉSCIMO.';
    cxrdgrpOpcoesDesconto.Controls[2].Enabled := False;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency > 0) then
    begin
      cxrdgrpOpcoesDesconto.ItemIndex := AnsiIndexStr(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_ACRESCIMO.AsString, ['V', 'P', 'T']);
      edtValor.Value := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ACRESCIMO.AsCurrency;
    end;
  end;

  if (ParametroAbertura.pString01 = 'D') then
  begin
    Self.Caption := 'Pedido de Venda - DESCONTO.';
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency > 0) then
    begin
      cxrdgrpOpcoesDesconto.ItemIndex := AnsiIndexStr(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO.AsString, ['V', 'P', 'T']);
      edtValor.Value := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency;
    end;
  end;
end;

end.
