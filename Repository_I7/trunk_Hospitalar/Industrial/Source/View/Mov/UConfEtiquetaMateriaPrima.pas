unit UConfEtiquetaMateriaPrima;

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
  JvExStdCtrls, JvCombobox, cxGroupBox, cxRadioGroup;

type
  TFrmConfEtiquetaMateriaPrima = class(TFrmManPadrao)
    gpbGondolaImportacaoChipIIEstoque: TGroupBox;
    cxrdgrpOpcoesImpressao: TcxRadioGroup;
    gpbGondolaImportacaoChipII1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtAvanco: TEdit;
    cbbTipoEtq: TJvComboBox;
    edtEtiquetasBranco: TEdit;
    lbl4: TLabel;
    cbbModelo: TComboBox;
    lbl5: TLabel;
    cbbPorta: TComboBox;
    lbl6: TLabel;
    cbbDPI: TComboBox;
    lbl7: TLabel;
    edtTemperatura: TEdit;
    chkMemoria: TCheckBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure LerConfiguracaoGondola();
    procedure GravarConfGondola();
  public
    { Public declarations }
  end;

var
  FrmConfEtiquetaMateriaPrima: TFrmConfEtiquetaMateriaPrima;

implementation

{$R *.dfm}

uses UClassGlobal, UClassGondola, UClassEtiqueta;

procedure TFrmConfEtiquetaMateriaPrima.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmConfEtiquetaMateriaPrima.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    GravarConfGondola();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmConfEtiquetaMateriaPrima.FormShow(Sender: TObject);
begin
  inherited;
  try
    LerConfiguracaoGondola();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmConfEtiquetaMateriaPrima.GravarConfGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola.Modelo        := cbbModelo.ItemIndex;
  vGondola.Porta         := cbbPorta.Text;
  vGondola.LimparMemoria := chkMemoria.Checked;
  vGondola.DPI           := cbbDPI.ItemIndex;
  vGondola.Temperatura   := StrToIntDef(edtTemperatura.Text, 0);
  vGondola.Avanco        := StrToIntDef(edtAvanco.Text, 0);
  vGondola.TipoImpressao := cxrdgrpOpcoesImpressao.ItemIndex;
  vGondola.TipoEtiqueta  := cbbTipoEtq.ItemIndex;
  //vGondola.Copias      := StrToIntDef(edtCopias.Text, 0);

  UClassEtiqueta.ConfigurarGondolaMateriaPrima(vGondola);
end;

procedure TFrmConfEtiquetaMateriaPrima.LerConfiguracaoGondola;
var
  vGondola: TGondolaConf;
begin
  vGondola                         := UClassEtiqueta.RetornarConfGondolaMateriaPrima();
  cbbModelo.ItemIndex              := vGondola.Modelo;
  cbbPorta.Text                    := vGondola.Porta;
  chkMemoria.Checked               := vGondola.LimparMemoria;
  cbbDPI.ItemIndex                 := vGondola.DPI;
  edtTemperatura.Text              := IntToStr(vGondola.Temperatura);
  edtAvanco.Text                   := IntToStr(vGondola.Avanco);
  cxrdgrpOpcoesImpressao.ItemIndex := vGondola.TipoImpressao;
  cbbTipoEtq.ItemIndex             := vGondola.TipoEtiqueta;
end;

end.
