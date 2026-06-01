unit UManBorderoRecebimentoTroco;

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
  dxSkinXmas2008Blue, Vcl.StdCtrls, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit,
  cxGroupBox, cxRadioGroup, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, UDMBorderoRecebimento,
  UClassGlobal, UClassCaixa, UntPesquisar, UDMCaixa, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, cxPC, cxButtons;

type
  TFrmManBorderoRecTroco = class(TFrmManPadrao)
    grp2: TGroupBox;
    rdgrpOpcoes: TcxRadioGroup;
    grpCliente: TGroupBox;
    edtCodigoCaixa: TJvComboEdit;
    edtNomeCaixa: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    lblDiferenca: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodigoCaixaExit(Sender: TObject);
    procedure edtCodigoCaixaButtonClick(Sender: TObject);
    procedure edtCodigoCaixaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rdgrpOpcoesPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCaixa();
  public
    { Public declarations }
  end;

var
  FrmManBorderoRecTroco: TFrmManBorderoRecTroco;

implementation

{$R *.dfm}

procedure TFrmManBorderoRecTroco.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManBorderoRecTroco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    case rdgrpOpcoes.ItemIndex of
      0: begin
         DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString := 'S';
         DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA_TROCO.Clear;
      end;
      1: begin
         if not(StrToIntDef(edtCodigoCaixa.Text, 0) > 0) then
         begin
           edtCodigoCaixa.SetFocus;
           raise Exception.Create('Informe o Caixa de onde saíra o troco.');
         end;
         DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString := 'T';
         DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA_TROCO.AsInteger := StrToIntDef(edtCodigoCaixa.Text, 0);
      end;
      2: begin
         DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_GERA_CREDITO.AsString := 'N';
         DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA_TROCO.Clear;
      end;
    end;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryTB_BORDERO_REC), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoRecTroco.CarregarDadosCaixa;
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

procedure TFrmManBorderoRecTroco.edtCodigoCaixaButtonClick(Sender: TObject);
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

procedure TFrmManBorderoRecTroco.edtCodigoCaixaExit(Sender: TObject);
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

procedure TFrmManBorderoRecTroco.edtCodigoCaixaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoCaixa.text = EmptyStr) then
    edtCodigoCaixaButtonClick(self);
end;

procedure TFrmManBorderoRecTroco.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible    := True;
  lblDiferenca.Caption := 'Diferença de R$ ' + FormatCurr('#,##0.00', DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA.AsCurrency);
  edtCodigoCaixa.Enabled := rdgrpOpcoes.ItemIndex = 1;
end;

procedure TFrmManBorderoRecTroco.rdgrpOpcoesPropertiesChange(Sender: TObject);
begin
  inherited;
  edtCodigoCaixa.Enabled := rdgrpOpcoes.ItemIndex = 1;
  if (rdgrpOpcoes.ItemIndex = 1) then
  begin
    if (DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsInteger > 0) then
    begin
      edtCodigoCaixa.Text := DMBorderoRecebimento.fdqryTB_BORDERO_RECBDR_CAIXA.AsString;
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
