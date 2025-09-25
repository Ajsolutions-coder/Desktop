unit UManGrafico;

interface

uses
  UClassGlobal, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, VclTee.TeeGDIPlus,
  VCLTee.Series, VCLTee.TeEngine, VCLTee.TeeProcs, VCLTee.Chart, VCLTee.DBChart,
  Vcl.StdCtrls, JvExStdCtrls, JvCombobox, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxGroupBox,
  cxRadioGroup, Vcl.Buttons, ACBrBase, ACBrEnterTab, Winapi.ShellAPI, FireDAC.Comp.Client,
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
  dxSkinXmas2008Blue, Data.DB, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmManGrafico = class(TForm)
    dbchtGrafico: TDBChart;
    graColuna: TBarSeries;
    graPizza: TPieSeries;
    pnlConfig: TPanel;
    graHorizontal: THorizBarSeries;
    rgTipo: TcxRadioGroup;
    btnImprimir: TBitBtn;
    ACBrEnterTab1: TACBrEnterTab;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure rgTipoPropertiesChange(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    constructor Create(AOwner: TComponent; pTitulo, pSubTitulo: String);

  private
    { Private declarations }
  public
    { Public declarations }
    podeFechar: Boolean;
    ParametroAbertura: TParametro;
  end;

var
  frmManGrafico: TfrmManGrafico;

implementation

{$R *.dfm}

uses UDMGrafico;

procedure TfrmManGrafico.btnImprimirClick(Sender: TObject);
var
  vFigura: string;
begin
  vFigura := ExtractFilePath(Application.ExeName) + 'GRAFICO.JPG';
  dbchtGrafico.SaveToBitmapFile(vFigura);
  ShellExecute(handle, 'open', PChar(vFigura), '','',SW_SHOWMAXIMIZED);
end;

constructor TfrmManGrafico.Create(AOwner: TComponent; pTitulo, pSubTitulo: String);
begin
  inherited Create(AOwner);
  dbchtGrafico.Title.Text.Clear;
  if (pTitulo <> EmptyStr) then
    dbchtGrafico.Title.Text.Add(pTitulo);
  dbchtGrafico.SubTitle.Text.Clear;
  if (pSubTitulo <> EmptyStr) then
    dbchtGrafico.SubTitle.Text.Add(pSubTitulo);
end;

procedure TfrmManGrafico.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := podeFechar;
end;

procedure TfrmManGrafico.FormCreate(Sender: TObject);
begin
  podeFechar := True;
end;

procedure TfrmManGrafico.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
  begin
    podeFechar := True;
    Close;
  end
  else
  if (Key = VK_F10) then
  begin
    btnImprimirClick(Sender);
  end;
end;

procedure TfrmManGrafico.FormShow(Sender: TObject);
begin
  rgTipo.SetFocus;
  rgTipoPropertiesChange(Self);
end;

procedure TfrmManGrafico.rgTipoPropertiesChange(Sender: TObject);
begin
  dbchtGrafico.Series[0].Visible := (rgTipo.ItemIndex = 0);
  dbchtGrafico.Series[1].Visible := (rgTipo.ItemIndex = 1);
  dbchtGrafico.Series[2].Visible := (rgTipo.ItemIndex = 2);
end;

end.
