unit UntPesquisar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,
  cxStyles,
  Data.DB, ACBrEnterTab, cxGridLevel,
  cxGridDBTableView,
  cxGrid, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, FireDAC.Comp.Client,
  cxContainer,
  cxTextEdit, cxGraphics, cxControls,
  cxDBData,
  cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView,
  Vcl.Menus, cxButtons, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, ACBrBase,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxDateRanges, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TFrmPesquisar = class(TForm)
    pnlControles: TPanel;
    dsPesquisa: TDataSource;
    ACBrEnterTab: TACBrEnterTab;
    pnlResultado: TPanel;
    grpResultado: TGroupBox;
    cxgrdPesquisa: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdlvlGridLevelPesquisa: TcxGridLevel;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    btnConfirmar: TcxButton;
    btnCancelar: TcxButton;
    edtPesquisa: TcxTextEdit;
    lblCaption: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPesquisarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxgrdbtblvwGridDBPesquisaColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure edtPesquisaPropertiesChange(Sender: TObject);
    procedure cxgrdbtblvwGridDBPesquisaCellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxgrdbtblvwGridDBPesquisaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtPesquisaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
    procedure CarregarLayout();
    var
      vHint: THintWindow;
  public
    largura, altura: Integer;
    vIDCliente: Integer;
    vFiltro: String;
    { Public declarations }
    constructor Create(AOwner: TComponent; Query: TDataSet; Largura: Integer = 0; Altura: Integer= 0); reintroduce;
  end;

  TcxGridTableControllerAccess = class (TcxGridTableController);
var
  FrmPesquisar: TFrmPesquisar;

implementation
// ************************* IMPORTANTE **********************************************


uses UClassGlobal;
// Para a tela de pesquisa funcionar de forma dinamica para todas as querys do projeto
// é importante que os fields sigam uma ordem dentro das querya que são passadas por parametro para a pesquisa
// essa ordem é a seguinte:
// o combobox de filtro sempre irá se posicionar no segundo field da query exemplo:
// Query Cliente fields: CLI_ID, CLI_NOME, CLI_TELEFONE
// o Combobox irá se posicionar como padrão para filtrar por CLI_NOME  (cbbFiltro.itemindex := 1)
// Outra coisa importante, os fields que estiverem com a propriedade VISIBLE setadas para false devem ficar após os demais fields
// pois esses não serão mostrados na combobox filtro.

{$R *.dfm}
procedure TFrmPesquisar.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmPesquisar.btnConfirmarClick(Sender: TObject);
begin
  ModalResult := mrok;
end;

procedure TFrmPesquisar.btnPesquisarClick(Sender: TObject);
begin
  dsPesquisa.DataSet.Open;
end;

procedure TFrmPesquisar.CarregarLayout;
begin

end;

constructor TFrmPesquisar.Create(AOwner: TComponent; Query: TDataSet; Largura: Integer = 0; Altura: Integer= 0);
begin
  inherited Create(AOwner);
  Self.DoubleBuffered := True;
  self.Position := poMainFormCenter;
  DsPesquisa.DataSet := Query;
  if Altura > 0 then
    Self.Height := altura
  else
    Self.Height := 600;
  if Largura > 0 then
    Self.Width :=  largura
  else
    Self.Width := 900;
end;

procedure TFrmPesquisar.cxgrdbtblvwGridDBPesquisaCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btnConfirmar.Click;
end;

procedure TFrmPesquisar.cxgrdbtblvwGridDBPesquisaColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  cxgrdbtblvwGridDBPesquisa.DataController.DataModeController.GridMode := False;
end;

procedure TFrmPesquisar.cxgrdbtblvwGridDBPesquisaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    btnConfirmar.SetFocus;
end;

procedure TFrmPesquisar.edtPesquisaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    cxgrdPesquisa.SetFocus;
end;

procedure TFrmPesquisar.edtPesquisaPropertiesChange(Sender: TObject);
begin
  cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text:=(edtPesquisa.Text);
end;

procedure TFrmPesquisar.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) then
    btnConfirmarClick(Sender)
  else
  if (Key = VK_ESCAPE) then
    btnCancelarClick(Sender)
  else
  if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
    edtPesquisa.SetFocus;
end;

procedure TFrmPesquisar.FormShow(Sender: TObject);
var
  vArquivoGrid: TMemoryStream;
  vTitulo: TStringList;
begin
  lblCaption.Caption := Self.Caption;
  vFiltro := EmptyStr;
  ACBrEnterTab.EnterAsTab := False;
  dsPesquisa.DataSet.Open;
  cxgrdbtblvwGridDBPesquisa.DataController.CreateAllItems(true);

  if (largura > 0) then
    Self.Width := largura;
  if (altura > 0) then
    Self.Height := altura;

  edtPesquisa.SetFocus;
end;

end.
