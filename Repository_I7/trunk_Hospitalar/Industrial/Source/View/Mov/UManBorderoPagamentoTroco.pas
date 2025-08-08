unit UManBorderoPagamentoTroco;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, cxGroupBox, cxRadioGroup,
  UClassGlobal, UDMBorderoPagamento, UClassCaixa, UntPesquisar, UDMCaixa;

type
  TFrmManBorderoPagamentoTroco = class(TFrmManPadrao)
    lblDiferenca: TLabel;
    grp2: TGroupBox;
    rdgrpOpcoes: TcxRadioGroup;
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtCodigoCaixa: TJvComboEdit;
    edtNomeCaixa: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodigoCaixaExit(Sender: TObject);
    procedure edtCodigoCaixaButtonClick(Sender: TObject);
    procedure edtCodigoCaixaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rdgrpOpcoesPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCaixa();
  public
    { Public declarations }
  end;

var
  FrmManBorderoPagamentoTroco: TFrmManBorderoPagamentoTroco;

implementation

{$R *.dfm}

procedure TFrmManBorderoPagamentoTroco.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManBorderoPagamentoTroco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    case rdgrpOpcoes.ItemIndex of
      0: begin
         DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString := 'S';
         DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA_TROCO.Clear;
      end;
      1: begin
         if not(StrToIntDef(edtCodigoCaixa.Text, 0) > 0) then
         begin
           edtCodigoCaixa.SetFocus;
           raise Exception.Create('Informe o Caixa de onde saíra o troco.');
         end;
         DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString := 'T';
         DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA_TROCO.AsInteger := StrToIntDef(edtCodigoCaixa.Text, 0);
      end;
      2: begin
         DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_GERA_CREDITO.AsString := 'N';
         DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA_TROCO.Clear;
      end;
    end;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoPagamento.fdqryTB_BORDERO_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamentoTroco.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (edtCodigoCaixa.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(edtCodigoCaixa.Text));
  try
    edtCodigoCaixa.Text := IntToStr(vCaixa.PCaxId);
    edtNomeCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManBorderoPagamentoTroco.edtCodigoCaixaButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa('T'), 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCaixa.Text := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsString;
      CarregarDadosCaixa;
      edtCodigoCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManBorderoPagamentoTroco.edtCodigoCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoPagamentoTroco.edtCodigoCaixaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoCaixa.text = EmptyStr) then
    edtCodigoCaixaButtonClick(self);
end;

procedure TFrmManBorderoPagamentoTroco.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible    := True;
  lblDiferenca.Caption := 'Diferença de R$ ' + CurrToStr(TGlobal.GetInstance.Arredondar(DMBorderoPagamento.fdqryTB_BORDERO_PAGFC_TOTAL_DIFERENCA.AsCurrency, 2));
  edtCodigoCaixa.Enabled := rdgrpOpcoes.ItemIndex = 1;
end;

procedure TFrmManBorderoPagamentoTroco.rdgrpOpcoesPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edtCodigoCaixa.Enabled := rdgrpOpcoes.ItemIndex = 1;
  if (rdgrpOpcoes.ItemIndex = 1) then
  begin
    if (DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsInteger > 0) then
    begin
      edtCodigoCaixa.Text := DMBorderoPagamento.fdqryTB_BORDERO_PAGBDP_CAIXA.AsString;
      CarregarDadosCaixa;
    end;
  end
  else
  begin
    edtCodigoCaixa.Clear;
    edtNomeCaixa.Clear;
  end;
end;

end.
