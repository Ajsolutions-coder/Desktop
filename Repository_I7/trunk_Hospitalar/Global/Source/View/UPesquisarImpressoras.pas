unit UPesquisarImpressoras;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, Vcl.StdCtrls, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Printers, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.Menus, cxButtons, dxSkinscxPCPainter, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmPesquisarImpressoras = class(TFrmManPadrao)
    fdmtbImpressoras: TFDMemTable;
    fdmtbImpressorasIMP_NOME: TStringField;
    fdmtbImpressorasIMP_LOCAL: TStringField;
    dsImpressoras: TDataSource;
    pnlTopo: TPanel;
    lbllb2: TLabel;
    cxgrdPesquisa: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdbtblvwGridDBPesquisaIMP_NOME: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaIMP_LOCAL: TcxGridDBColumn;
    cxgrdlvlGridLevelPesquisa: TcxGridLevel;
    edtFiltro: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
  TcxGridTableControllerAccess = class (TcxGridTableController);
var
  FrmPesquisarImpressoras: TFrmPesquisarImpressoras;
implementation

{$R *.dfm}

procedure TFrmPesquisarImpressoras.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmPesquisarImpressoras.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmPesquisarImpressoras.edtFiltroPropertiesChange(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text := (edtFiltro.Text);
//  TcxGridTableControllerAccess(cxgrdbtblvwGridDBPesquisa.Controller).ApplyFindFilterText(edtFiltro.Text);
end;

procedure TFrmPesquisarImpressoras.FormShow(Sender: TObject);
var
  I : Integer;
begin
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
