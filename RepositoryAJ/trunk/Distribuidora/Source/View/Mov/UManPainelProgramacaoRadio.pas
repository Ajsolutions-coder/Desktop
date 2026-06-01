unit UManPainelProgramacaoRadio;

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
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.StdCtrls,
  cxButtons, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit, cxLabel, cxDBLabel,
  cxImage, cxDBEdit, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid;

type
  TFrmManPainelProgramacaoRadio = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    grp11: TGroupBox;
    pnl1: TPanel;
    pnlFotoPrograma: TPanel;
    imgGRR_LOGOMARCA: TcxDBImage;
    dblbl1: TcxDBLabel;
    grp1: TGroupBox;
    pnlFotoApresentador: TPanel;
    imgPRD_IMAGEM: TcxDBImage;
    dblbl2: TcxDBLabel;
    dblbl3: TcxDBLabel;
    pnlGrid: TPanel;
    cxgrdHorario: TcxGrid;
    cxgrdbtblvwHorarioDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1BCA_CODIGO_AGENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BCA_NOME_AGENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BCA_CODIGO_BANCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BCO_NOME_BANCO: TcxGridDBColumn;
    cxgrdlvlHorarioLevel1: TcxGridLevel;
    cxgrdHorario1: TcxGrid;
    cxgrdbtblvwHorarioDBTableView11: TcxGridDBTableView;
    cxgrdbclmn: TcxGridDBColumn;
    cxgrdbclmn1: TcxGridDBColumn;
    cxgrdbclmn2: TcxGridDBColumn;
    cxgrdbclmn3: TcxGridDBColumn;
    cxgrdlvlHorarioLevel11: TcxGridLevel;
    cxDBLabel1: TcxDBLabel;
    cxDBLabel2: TcxDBLabel;
    lblHorario: TLabel;
    tmrHorario: TTimer;
    procedure FormShow(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
  public
    { Public declarations }
  end;

var
  FrmManPainelProgramacaoRadio: TFrmManPainelProgramacaoRadio;

implementation

{$R *.dfm}

procedure TFrmManPainelProgramacaoRadio.AjustarControlesTela;
begin

end;

procedure TFrmManPainelProgramacaoRadio.FormResize(Sender: TObject);
begin
  inherited;
  // A primeira grid ocupa metade da altura do painel
  cxgrdHorario.Height := pnlGrid.ClientHeight div 2;
  cxgrdHorario.Align  := alTop;

  // A segunda grid ocupa o resto
  cxgrdHorario1.Align  := alClient;
end;

procedure TFrmManPainelProgramacaoRadio.FormShow(Sender: TObject);
begin
  inherited;
  Acao := 'V';
  //UClassProgramasRadio.AbrirQueryPainelRadio;
  AjustarControlesTela;
end;

end.
