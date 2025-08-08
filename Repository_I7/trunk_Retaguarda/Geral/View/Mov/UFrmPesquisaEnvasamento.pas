unit UFrmPesquisaEnvasamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UntPesquisar, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxContainer, cxClasses, ACBrBase,
  ACBrEnterTab, cxMaskEdit, cxDropDownEdit, cxCheckBox, cxTextEdit,
  Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Buttons, Vcl.ExtCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations;

type
  TFrmPesquisarEnvasamento = class(TFrmPesquisar)
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtFiltroExit(Sender: TObject);
    procedure cxgrdbtblvwGridDBPesquisaColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmPesquisarEnvasamento: TFrmPesquisarEnvasamento;
  //vProduto : Integer;

implementation

{$R *.dfm}

uses UClassProduto;

procedure TFrmPesquisarEnvasamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.ModalResult := mrCancel;
end;

procedure TFrmPesquisarEnvasamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.ModalResult := mrok;
end;

procedure TFrmPesquisarEnvasamento.cxgrdbtblvwGridDBPesquisaColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdbtblvwGridDBPesquisa.DataController.DataModeController.GridMode := False;
end;

procedure TFrmPesquisarEnvasamento.edtFiltroExit(Sender: TObject);
begin
  inherited;
  //UClassProduto.FiltrarQueryPesquisaEnvasamento(EmptyStr, True);
  edtFiltroPropertiesChange(sender);
end;

procedure TFrmPesquisarEnvasamento.edtFiltroPropertiesChange(Sender: TObject);
begin
  inherited;
  //TcxGridTableControllerAccess(cxgrdbtblvwGridDBPesquisa.Controller).ClearFindFilterText;
  cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text := (edtFiltro.Text);
  //tmrPesquisa.Enabled := True;
  //vTempo := 0;
end;

procedure TFrmPesquisarEnvasamento.FormCreate(Sender: TObject);
begin
  inherited;
  //vProduto := DM;
end;

procedure TFrmPesquisarEnvasamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F12) then
    btnConfirmarClick(Sender);
  if (Key = VK_ESCAPE) then
    btnCancelarClick(Sender);
end;

procedure TFrmPesquisarEnvasamento.FormShow(Sender: TObject);
begin
  inherited;
//  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
//    cxgrdbtblvwGridDBPesquisa.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
////    .......................................................................................................................
//
//  edtFiltro.SetFocus;
  //tmrPesquisa.Enabled := False;


end;

end.
