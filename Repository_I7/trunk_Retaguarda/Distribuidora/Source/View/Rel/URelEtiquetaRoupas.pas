unit URelEtiquetaRoupas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, frxClass, frxDBSet,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxGridCustomView, cxGrid, cxContainer, cxTextEdit, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelEtiquetaRoupas = class(TFrmRelPadrao)
    lblTamanho: TLabel;
    lblAlgodao: TLabel;
    lblTamanho1: TLabel;
    lblTamanho2: TLabel;
    lblTamanho3: TLabel;
    edtAlgodao: TJvCalcEdit;
    edtPoliester: TJvCalcEdit;
    edtElastano: TJvCalcEdit;
    edtQuantidade: TJvCalcEdit;
    fdmmtGONDOLA_ZEBRA: TFDMemTable;
    fdqryGONDOLA_ZEBRAPRD_ALGODAO: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_POLIESTER: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_ELASTANO: TIntegerField;
    frxDBdtsGONDOLA_ZEBRA: TfrxDBDataset;
    frxrptGONDOLA_ZEBRA_3COL: TfrxReport;
    fdqryGONDOLA_ZEBRAPRD_DESCRICAO: TStringField;
    lblTamanho4: TLabel;
    edtTamanho: TcxTextEdit;
    edtReferencia: TcxTextEdit;
    fdqryGONDOLA_ZEBRAPRD_REFERENCIA: TStringField;
    fdqryGONDOLA_ZEBRAPRD_TAMANHO: TStringField;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRelEtiquetaRoupas: TfrmRelEtiquetaRoupas;

implementation

uses
  UClassGlobal;

{$R *.dfm}

procedure TfrmRelEtiquetaRoupas.btnConfirmarClick(Sender: TObject);
var
  i, x: Integer;
  vDescricao: string;
begin
  fdmmtGONDOLA_ZEBRA.Close;
  fdmmtGONDOLA_ZEBRA.Open;
  fdmmtGONDOLA_ZEBRA.EmptyDataSet;

  x := StrToIntDef(edtQuantidade.Text, 0);
  vDescricao := EmptyStr;

  for i := 1 to x do
  begin
    vDescricao := EmptyStr;

    if (edtAlgodao.Value > 0) then
      vDescricao := vDescricao + edtAlgodao.Text + '% ALGODÃO' + sLineBreak;

    if (edtPoliester.Value > 0) then
      vDescricao := vDescricao + edtPoliester.Text + '% POLIESTER' + sLineBreak;

    if (edtElastano.Value > 0) then
      vDescricao := vDescricao + edtElastano.Text + '% ELASTANO' + sLineBreak;

    fdmmtGONDOLA_ZEBRA.Insert;
      fdqryGONDOLA_ZEBRAPRD_DESCRICAO.AsString := vDescricao;
      fdqryGONDOLA_ZEBRAPRD_TAMANHO.AsString   := edtTamanho.Text;
      fdqryGONDOLA_ZEBRAPRD_REFERENCIA.AsString   := edtReferencia.Text;
    fdmmtGONDOLA_ZEBRA.Post;
  end;

  fdmmtGONDOLA_ZEBRA.Refresh;

  frxrptGONDOLA_ZEBRA_3COL.variables['vNomeEmpresa'] := ('CNPJ:' + sLineBreak +
                                                         TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj) + sLineBreak +
                                                         'FEITO NO BRASIL');
  frxrptGONDOLA_ZEBRA_3COL.PrepareReport;
  frxrptGONDOLA_ZEBRA_3COL.ShowReport;
end;

procedure TfrmRelEtiquetaRoupas.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  edtTamanho.SetFocus;
end;

end.
