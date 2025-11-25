unit UManPedidoVendaItemGrade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox,
  cxTextEdit, UClassGlobal, UDMPedidoVenda, cxCalc, UClassPedidoVenda,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxBlobEdit, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManPedidoVendaItemGrade = class(TFrmManPadrao)
    grpFiltro: TGroupBox;
    lbllb2: TLabel;
    edtFiltro: TcxTextEdit;
    chkTodaParte: TcxCheckBox;
    grpResultado: TGroupBox;
    cxgrdPesquisa: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdlvlGridLevelPesquisa: TcxGridLevel;
    cxgrdbtblvwGridDBPesquisaPRDG_GRADE: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRDG_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRDG_REFERENCIA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRDG_QUANTIDADE: TcxGridDBColumn;
    cxstylCor4: TcxStyle;
    cxgrdbtblvwGridDBPesquisaPRDG_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRDG_OBS: TcxGridDBColumn;
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TcxGridTableControllerAccess = class (TcxGridTableController);

var
  FrmManPedidoVendaItemGrade: TFrmManPedidoVendaItemGrade;

implementation

{$R *.dfm}

procedure TFrmManPedidoVendaItemGrade.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManPedidoVendaItemGrade.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.IncluirGradesItemPedido();
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItemGrade.edtFiltroPropertiesChange(
  Sender: TObject);
begin
  inherited;
  try
    cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text := (edtFiltro.Text);
//    TcxGridTableControllerAccess(cxgrdbtblvwGridDBPesquisa.Controller).ApplyFindFilterText(edtFiltro.Text);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaItemGrade.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoVenda.FecharPesquisaGrades();
end;

procedure TFrmManPedidoVendaItemGrade.FormShow(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.AbrirPesquisaGrades();
  edtFiltro.SetFocus;
end;

end.
