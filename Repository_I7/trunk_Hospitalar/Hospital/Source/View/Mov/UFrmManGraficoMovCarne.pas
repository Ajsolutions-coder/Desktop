unit UFrmManGraficoMovCarne;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, VclTee.TeeGDIPlus, Data.DB, VCLTee.TeEngine,
  VCLTee.Series, VCLTee.TeeProcs, VCLTee.Chart, VCLTee.DBChart, System.DateUtils;

type
  TfrmManGraficoMovCarne = class(TFrmManPadrao)
    pnl2: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrar: TcxButton;
    dbchrt1: TDBChart;
    brsrsSeries1: TBarSeries;
    lblStatus: TLabel;
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManGraficoMovCarne: TfrmManGraficoMovCarne;

implementation

uses
  UDMRecebimento, UClassRecebimento;

{$R *.dfm}

procedure TfrmManGraficoMovCarne.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManGraficoMovCarne.btnFiltrarClick(Sender: TObject);
var
  vQtdeCli: Integer;
begin
  inherited;
  vQtdeCli := UClassRecebimento.AbrirQueryGraficoMovCarne(edtDataInicial.Date, edtDataFinal.Date);

  lblStatus.Caption := IntToStr(vQtdeCli) + ' clientes do plano preferencial, pagaram no período informado.';
  lblStatus.Refresh;
end;

procedure TfrmManGraficoMovCarne.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMRecebimento.fdqryGRAFICO_CARNE.Close;
end;

procedure TfrmManGraficoMovCarne.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F2) then
    btnFiltrar.Click;
end;

procedure TfrmManGraficoMovCarne.FormShow(Sender: TObject);
var
  DataAtual, PrimeiroDiaAno: TDateTime;
begin
  Acao := 'V';
  inherited;
  pnlDados.Enabled := True;
  DataAtual := Date; // Dia de hoje (sem hora)
  PrimeiroDiaAno := EncodeDate(YearOf(Date), 1, 1); // 1º de janeiro do ano corrente
  edtDataInicial.Date := PrimeiroDiaAno;
  edtDataFinal.Date := DataAtual;
end;

end.
