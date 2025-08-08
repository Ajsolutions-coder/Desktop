unit UManNotaFiscalRecebidaListarXMLs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxGridCustomView, cxGrid, cxContainer, cxTextEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManNotaRecebidaListaXMLs = class(TFrmManPadrao)
    grpFiltro: TGroupBox;
    edtFiltro: TcxTextEdit;
    grpResultado: TGroupBox;
    cxgrdXMLs: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1XML_CHAVE_ACESSO: TcxGridDBColumn;
    cxGridDBTableView1XML_MODELO: TcxGridDBColumn;
    cxGridDBTableView1XML_SERIE: TcxGridDBColumn;
    cxGridDBTableView1XML_NUMERO: TcxGridDBColumn;
    cxGridDBTableView1XML_VALOR_TOTAL: TcxGridDBColumn;
    cxGridDBTableView1EMI_NOME: TcxGridDBColumn;
    cxGridDBTableView1EMI_CNPJ_CPF: TcxGridDBColumn;
    cxGridDBTableView1EMI_CIDADE: TcxGridDBColumn;
    cxGridDBTableView1EMI_UF: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManNotaRecebidaListaXMLs: TFrmManNotaRecebidaListaXMLs;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMNotaFiscalRecebida, UClassNotaFiscalRecebida, UClassGlobal;

procedure TFrmManNotaRecebidaListaXMLs.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManNotaRecebidaListaXMLs.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManNotaRecebidaListaXMLs.edtFiltroPropertiesChange(
  Sender: TObject);
begin
  inherited;
  // Filtrar
  try
    UClassNotaFiscalRecebida.FiltrarListaXMLs(edtFiltro.Text);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaRecebidaListaXMLs.FormShow(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('Buscando XMLs - AGUARDE...', 0);
    try
      UClassNotaFiscalRecebida.ListarXmlsImportacao;
      edtFiltro.SetFocus;
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
