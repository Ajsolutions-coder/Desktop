unit UManConfiguraSpedFiscal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.DBCtrls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, JvBaseEdits, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxDBEdit;

type
  TfrmManConfiguraSpedFiscal = class(TFrmManPadrao)
    grpPerfil: TGroupBox;
    lbl1: TLabel;
    cbbSPFC_PERFIL: TJvDBComboBox;
    grp1: TGroupBox;
    dbchkSPFC_GER_REG_NF: TDBCheckBox;
    dbchkSPFC_GER_REG_CUPONS: TDBCheckBox;
    dbedtSPFC_CFOP_ST: TJvDBComboEdit;
    grp2: TGroupBox;
    grpE111: TGroupBox;
    lbl2: TLabel;
    dbedtSPFC_CODIGO_AJUSTE_E111: TcxDBTextEdit;
    grpE116: TGroupBox;
    Label2: TLabel;
    dbedtSPFC_CODIGO_ICMS_E116: TcxDBTextEdit;
    Label3: TLabel;
    dbedtSPFC_CODIGO_RECEITA_E116: TcxDBTextEdit;
    grp1900: TGroupBox;
    Label4: TLabel;
    dbedtSPFC_INDICADOR_APURACAO_1900: TcxDBTextEdit;
    Label5: TLabel;
    dbedtSPFC_DESCRICAO_APURACAO_1900: TcxDBTextEdit;
    grpGeral: TGroupBox;
    lbl44: TLabel;
    lbl3: TLabel;
    dbedtSPFC_ALIQUOTA_APURACAO: TJvDBCalcEdit;
    dbedtSPFC_VENCIMENTO_APURACAO: TJvDBCalcEdit;
    grp1921: TGroupBox;
    Label1: TLabel;
    dbedtSPFC_CODIGO_AJUSTE_1921: TcxDBTextEdit;
    grp1926: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    dbedtSPFC_CODIGO_ICMS_1926: TcxDBTextEdit;
    dbedtSPFC_CODIGO_RECEITA_1926: TcxDBTextEdit;
    dbchkSPFC_CONVERTER_CST: TDBCheckBox;
    grpNatureza: TGroupBox;
    chkSPFC_NATUREZA_OPERACAO: TDBCheckBox;
    chkSPFC_INFORMAR_DEVOLUCAO: TDBCheckBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtSPFC_CFOP_STButtonClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManConfiguraSpedFiscal: TfrmManConfiguraSpedFiscal;

implementation

{$R *.dfm}

uses UClassSpedFiscal, UClassGlobal, UDMSpedFiscal, UntPesquisar, UClassCFOP;

procedure TfrmManConfiguraSpedFiscal.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSpedFiscal.FinalizarCadastroConfig('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedFiscal.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassSpedFiscal.FinalizarCadastroConfig('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConfiguraSpedFiscal.dbedtSPFC_CFOP_STButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa('S'), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMSpedFiscal.fdqrySPED_FISCAL_CONFIGSPFC_CFOP_ST.AsString := UClassCFOP.RetornarQueryPesquisa('S').FieldByName('cfop_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqrySPED_FISCAL_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManConfiguraSpedFiscal.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSpedFiscal.IniciarCadastroConfig(Acao);
    cbbSPFC_PERFIL.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
