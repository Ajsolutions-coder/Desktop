unit UManPesquisaImpressora;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client,

  Printers, FireDAC.Stan.Async, FireDAC.DApt, dxDateRanges,
  dxLayoutLookAndFeels, dxLayoutContainer, dxLayoutControl, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, cxImage,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, Vcl.Buttons, cxMaskEdit, cxDropDownEdit, cxCheckBox;

type
  TFrmManPesquisaImpressora = class(TFrmManPadrao)
    grpResultado: TGroupBox;
    cxgrdPesquisa: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdlvlGridLevelPesquisa: TcxGridLevel;
    dsImpressoras: TDataSource;
    fdmtbImpressoras: TFDMemTable;
    fdmtbImpressorasIMP_NOME: TStringField;
    fdmtbImpressorasIMP_LOCAL: TStringField;
    cxgrdbtblvwGridDBPesquisaIMP_NOME: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaIMP_LOCAL: TcxGridDBColumn;
    grpFiltro: TGroupBox;
    lbllb2: TLabel;
    lbllb1: TLabel;
    edtPesquisa: TcxTextEdit;
    chkTodaParte: TcxCheckBox;
    cbbFiltro: TcxComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtPesquisaPropertiesChange(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
  TcxGridTableControllerAccess = class (TcxGridTableController);
var
  FrmManPesquisaImpressora: TFrmManPesquisaImpressora;

implementation

{$R *.dfm}

procedure TFrmManPesquisaImpressora.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManPesquisaImpressora.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManPesquisaImpressora.edtPesquisaPropertiesChange(
  Sender: TObject);
begin
  inherited;
  cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text:=(edtPesquisa.Text);
end;

procedure TFrmManPesquisaImpressora.FormDestroy(Sender: TObject);
begin
  inherited;
  fdmtbImpressoras.Close;
end;

procedure TFrmManPesquisaImpressora.FormShow(Sender: TObject);
var
  I : Integer;
begin
  inherited;
  btnConfirmar.Visible := True;
  btnCancelar.Visible := True;
  fdmtbImpressoras.Open;
  for I := 0 to Printer.Printers.Count - 1 do
  begin
   fdmtbImpressoras.Insert;
   fdmtbImpressorasIMP_NOME.AsString := Printer.Printers.Strings[I];
   if Pos('\\',Printer.Printers.Strings[I]) <> 0 then
     fdmtbImpressorasIMP_LOCAL.AsString := 'REDE'
   else
     fdmtbImpressorasIMP_LOCAL.AsString := 'LOCAL';
   fdmtbImpressoras.Post;
  end;
  cxgrdPesquisa.SetFocus;
end;

end.
