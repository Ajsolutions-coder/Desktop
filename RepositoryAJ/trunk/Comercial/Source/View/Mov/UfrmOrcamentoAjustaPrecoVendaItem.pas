unit UfrmOrcamentoAjustaPrecoVendaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, JvExExtCtrls, JvShape, cxButtons,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits;

type
  TFrmManOrcamentoAjustaPrecoVendaItem = class(TFrmManPadrao)
    jvshp1: TJvShape;
    lblProduto: TLabel;
    jvshp2: TJvShape;
    lblTitPrecoCusto: TLabel;
    JvShape1: TJvShape;
    lbl2: TLabel;
    lblPrecoCusto: TLabel;
    lblPreco: TLabel;
    JvShape2: TJvShape;
    edtValor: TJvCalcEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    vValor : Currency;
  end;

var
  FrmManOrcamentoAjustaPrecoVendaItem: TFrmManOrcamentoAjustaPrecoVendaItem;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassGlobal, UClassProduto;

procedure TFrmManOrcamentoAjustaPrecoVendaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManOrcamentoAjustaPrecoVendaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vValor := edtValor.Value;
  ModalResult := mrOk;
end;

procedure TFrmManOrcamentoAjustaPrecoVendaItem.FormShow(Sender: TObject);
var
  vObjProduto: TProduto;
begin
  inherited;
  vValor := 0;
  lblProduto.Caption := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO.AsString;
  lblPreco.Caption := FormatFloat(',0.0000', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency);

  //Retorna os dados do produto
  vObjProduto := UClassProduto.RetornarDadosProduto(DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO.AsInteger);
  try
    lblTitPrecoCusto.Visible := (TGlobal.GetInstance.UsuVerCustoPreVenda = 'S');
    lblPrecoCusto.Visible := (TGlobal.GetInstance.UsuVerCustoPreVenda = 'S');

    if (TGlobal.GetInstance.UsuVerCustoPreVenda = 'S') then
      lblPrecoCusto.Caption := FormatFloat(',0.0000', vObjProduto.PrdPrecoCusto);
  finally
    FreeAndNil(vObjProduto);
  end;


  edtValor.SetFocus;
end;

end.
