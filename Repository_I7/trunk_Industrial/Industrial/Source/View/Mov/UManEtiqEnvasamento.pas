unit UManEtiqEnvasamento;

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
  TFrmManEtiqEnvasamento = class(TFrmManPadrao)
    tsEnvasamento: TTabSheet;
    grpGondola: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cbbModelo: TComboBox;
    cbbPorta: TComboBox;
    chkMemoria: TCheckBox;
    cbbDPI: TComboBox;
    edtTemperatura: TEdit;
    grpGondolaImportacaoChipIIEstoque: TGroupBox;
    cxrdgrpOpcoesImpressao: TcxRadioGroup;
    grpGondolaImportacaoChipII1: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    edtAvanco: TEdit;
    cbbTipoEtq: TJvComboBox;
    edtEtiquetasBranco: TEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure GravarConfGondola;
  public
    { Public declarations }
  end;

var
  FrmManEtiqEnvasamento: TFrmManEtiqEnvasamento;

implementation

{$R *.dfm}

uses UClassEtiqueta, UDMEtiqueta, UClassGlobal;

procedure TFrmManEtiqEnvasamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManEtiqEnvasamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Gravar informções de Gondola
    GravarConfGondola();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEtiqEnvasamento.FormShow(Sender: TObject);
begin
  inherited;
  pgcManutencao.ActivePage := tsEnvasamento;
end;

procedure TFrmManEtiqEnvasamento.GravarConfGondola;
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

  UClassEtiqueta.ConfigurarGondolaEnvasamento(vGondola);
end;

end.
