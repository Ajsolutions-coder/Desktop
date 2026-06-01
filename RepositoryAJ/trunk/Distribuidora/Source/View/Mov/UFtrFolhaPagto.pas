unit UFtrFolhaPagto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, JvExStdCtrls, JvCombobox, cxTextEdit,
  Vcl.Mask, JvExMask, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrFolhaPagto = class(TFrmManPadrao)
    pnl3: TPanel;
    grpFornecedor: TGroupBox;
    edtColaborador: TJvComboEdit;
    edtNomeColaborador: TcxTextEdit;
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpDataEmissao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    Label1: TLabel;
    edtDtInicial: TJvDateEdit;
    edtDtFinal: TJvDateEdit;
    cbbTipoData: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  FrmFtrFolhaPagto: TFrmFtrFolhaPagto;
  vTipoData, vColaborador, vStatus: string;
  vDtInicial, vDtFinal: TDate;

implementation

{$R *.dfm}

uses UClassFolhaPagamento, UClassGlobal, UDMFolhaPagamento;

procedure TFrmFtrFolhaPagto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDtFinal < vDtInicial) then
    begin
      edtDtFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassFolhaPagamento.FiltrarQueryFolhaPagto(vStatus, vColaborador, vTipoData, vDtInicial, vDtFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryLISTA_FOLHA_PAG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrFolhaPagto.PreencherFiltros;
begin
  if (edtColaborador.Text <> EmptyStr) then
    vColaborador := edtColaborador.Text
  else
    vColaborador := EmptyStr;


  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'B';
    3 : vStatus := 'C';
  end;

  vDtInicial  := edtDtInicial.Date;
  vDtFinal    := edtDtFinal.Date;
end;

end.
