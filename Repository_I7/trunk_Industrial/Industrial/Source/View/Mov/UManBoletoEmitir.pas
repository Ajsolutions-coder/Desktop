unit UManBoletoEmitir;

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
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGroupBox,
  cxRadioGroup, UClassBoleto, UClassGlobal, UntPesquisar, UDMBoleto;

type
  TFrmManBoletoEmitir = class(TFrmManPadrao)
    grp2: TGroupBox;
    rdgrpOpcoes: TcxRadioGroup;
    grpDadosConta: TGroupBox;
    Label6: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    edtBanco: TcxTextEdit;
    edtAgencia: TcxTextEdit;
    edtConta: TcxTextEdit;
    Label3: TLabel;
    edtConvenio: TcxTextEdit;
    edtConfBoleto: TJvComboEdit;
    procedure FormShow(Sender: TObject);
    procedure edtConfBoletoExit(Sender: TObject);
    procedure edtConfBoletoButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure rdgrpOpcoesPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosConvenio();
  public
    { Public declarations }
    var
      vOpcaoConta, vConta, vContaFormaPagto: Integer;
      vValidarConta: Boolean;
  end;

var
  FrmManBoletoEmitir: TFrmManBoletoEmitir;

implementation

{$R *.dfm}

procedure TFrmManBoletoEmitir.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManBoletoEmitir.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((vValidarConta) or (rdgrpOpcoes.ItemIndex = 1)) and not(StrToIntDef(edtConfBoleto.Text, 0) > 0) then
      raise Exception.Create('Conta bancária não informada - VERIFIQUE');

    vOpcaoConta := (rdgrpOpcoes.ItemIndex + 1);
    vConta      := StrToIntDef(edtConfBoleto.Text, 0);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoEmitir.CarregarDadosConvenio;
var
  vBoletoConfig: TBoletoConfig;
  vAberturaConf: TParametro;
begin
  if not(StrToIntDef(edtConfBoleto.Text, 0) > 0) then
  begin
    edtBanco.Clear;
    edtConvenio.Clear;
    edtAgencia.Clear;
    edtConta.Clear;
    Exit;
  end;
  vBoletoConfig := UClassBoleto.RetornarDadosBoletoConfig(StrToInt(edtConfBoleto.Text), TGlobal.GetInstance.EmpId);
  try
    edtBanco.Text := vBoletoConfig.BolBoletoBanco + ' - ' + vBoletoConfig.BolBoletoNomeBanco;
    edtConvenio.Text          := vBoletoConfig.BolBoletoConvenio;
    edtAgencia.Text           := vBoletoConfig.BolBoletoAgencia;
    edtConta.Text             := vBoletoConfig.BolBoletoConta;
    if (vBoletoConfig.BolBoletoConf = 0) then
    begin
      edtConfBoleto.Clear;
      edtBanco.Clear;
      edtConvenio.Clear;
      edtAgencia.Clear;
      edtConta.Clear;
      edtConfBoleto.SetFocus;
      raise Exception.Create('Convênio informado não existe.');
    end;
  finally
    FreeAndNil(vBoletoConfig);
  end;
end;

procedure TFrmManBoletoEmitir.edtConfBoletoButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassBoleto.RetornaQueryPesquisaConfig, 990, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Convênios';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtConfBoleto.Text := DMBoleto.fdqryPESQUISA_BOL_CONFBOLC_ID.AsString;
        CarregarDadosConvenio;
        edtConfBoleto.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassBoleto.FecharQueryPesquisaConfig;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoEmitir.edtConfBoletoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvenio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoEmitir.FormShow(Sender: TObject);
begin
  inherited;
  vOpcaoConta := 0;
  vConta := 0;

  if (vContaFormaPagto > 0) then
  begin
    edtConfBoleto.Text := IntToStr(vContaFormaPagto);
    CarregarDadosConvenio;
  end;
  edtConfBoleto.Enabled := False;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
end;

procedure TFrmManBoletoEmitir.rdgrpOpcoesPropertiesChange(Sender: TObject);
begin
  inherited;
  edtConfBoleto.Enabled := (rdgrpOpcoes.ItemIndex > 0);
  if (rdgrpOpcoes.ItemIndex = 0) then
  begin
    edtConfBoleto.Text := IntToStr(vContaFormaPagto);
    CarregarDadosConvenio;
  end;
end;

end.
