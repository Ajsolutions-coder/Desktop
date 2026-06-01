unit UntPesquisar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UClassGlobal,
  cxStyles,
  Data.DB, ACBrEnterTab, cxGridLevel,
  cxGridDBTableView,
  cxGrid, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, FireDAC.Comp.Client,
  cxContainer, cxDropDownEdit, cxCheckBox,
  cxTextEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxDataStorage, cxEdit, cxNavigator, cxDBData,
  cxClasses, cxMaskEdit, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  cxCustomData, cxFilter, cxData, ACBrBase, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, Vcl.Menus,
  cxButtons, dxSkinWXI, dxUIAClasses;

type
  TFrmPesquisar = class(TForm)
    pnlControles: TPanel;
    dsPesquisa: TDataSource;
    ACBrEnterTab: TACBrEnterTab;
    pnlResultado: TPanel;
    grpFiltro: TGroupBox;
    lbllb2: TLabel;
    lbllb1: TLabel;
    edtFiltro: TcxTextEdit;
    chkTodaParte: TcxCheckBox;
    cbbFiltro: TcxComboBox;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstylCorSel: TcxStyle;
    cxgrdPesquisa: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdlvlGridLevelPesquisa: TcxGridLevel;
    btnCancelar: TcxButton;
    btnConfirmar: TcxButton;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPesquisarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkTodaPartePropertiesChange(Sender: TObject);
    procedure cbbFiltroExit(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdbtblvwGridDBPesquisaColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure edtFiltroKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwGridDBPesquisaCellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);

  private
    { Private declarations }
    procedure AlimentarComboboxFiltro();
     procedure FiltrarQuery(pCampo, pValor: string; pTodaParte: Boolean);
  public
    largura, altura: Integer;
    vParametro: TParametro;
    { Public declarations }
    constructor Create(AOwner: TComponent; Query: TFDQuery; Largura, Altura: Integer); reintroduce;
  end;

  TcxGridTableControllerAccess = class (TcxGridTableController);
var
  FrmPesquisar: TFrmPesquisar;

implementation
// ************************* IMPORTANTE **********************************************


// Para a tela de pesquisa funcionar de forma dinamica para todas as querys do projeto
// é importante que os fields sigam uma ordem dentro das querya que são passadas por parametro para a pesquisa
// essa ordem é a seguinte:
// o combobox de filtro sempre irá se posicionar no segundo field da query exemplo:
// Query Cliente fields: CLI_ID, CLI_NOME, CLI_TELEFONE
// o Combobox irá se posicionar como padrão para filtrar por CLI_NOME  (cbbFiltro.itemindex := 1)
// Outra coisa importante, os fields que estiverem com a propriedade VISIBLE setadas para false devem ficar após os demais fields
// pois esses não serão mostrados na combobox filtro.

{$R *.dfm}

procedure TFrmPesquisar.AlimentarComboboxFiltro;
var
  i: Integer;
begin
  for I := 0 to Pred(dsPesquisa.DataSet.FieldCount) do
  begin
    if dsPesquisa.DataSet.FieldList.Fields[i].Visible then
      cbbFiltro.Properties.Items.Add(dsPesquisa.DataSet.FieldList.Fields[i].DisplayName);
  end;
  cbbFiltro.ItemIndex := 1;
end;

procedure TFrmPesquisar.btnCancelarClick(Sender: TObject);
begin
  Self.ModalResult := mrCancel;
end;

procedure TFrmPesquisar.btnConfirmarClick(Sender: TObject);
begin
  Self.ModalResult := mrok;
end;

procedure TFrmPesquisar.btnPesquisarClick(Sender: TObject);
begin
  dsPesquisa.DataSet.Open;
end;

procedure TFrmPesquisar.cbbFiltroExit(Sender: TObject);
begin
  try
    if (cbbFiltro.Text = EmptyStr) then
    begin
      cbbFiltro.SetFocus;
      raise Exception.Create('Escolha o campo pelo qual deseja pesquisar.');
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmPesquisar.chkTodaPartePropertiesChange(Sender: TObject);
begin
  edtFiltroPropertiesChange(self);
end;

constructor TFrmPesquisar.Create(AOwner: TComponent; Query: TFDQuery; Largura, Altura: Integer);
begin
  inherited Create(AOwner);
  self.Position := poMainFormCenter;
  DsPesquisa.DataSet := Query;
  Self.Height := altura;
  Self.Width :=  largura;
  AlimentarComboboxFiltro();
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

procedure TFrmPesquisar.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
//  inherited;
  if Ord(Key) = 40 then
    cxgrdPesquisa.SetFocus;

//  begin
//    try
//
//      // pega o nome do field a ser filtrado através do indice do combobox
//      // obs: Fields e itens combobox devem possuir indices equivalentes
//      vCampo := dsPesquisa.DataSet.FieldList.Fields[cbbFiltro.ItemIndex].FieldName;
//      vValor := edtFiltro.Text;
//      vTodaParte := chkTodaParte.Checked;
//      FiltrarQuery(vCampo, vValor, vTodaParte);
//      edtFiltro.SetFocus;
//    except
//      on E : Exception do
//      begin
//        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//      end;
//    end;
//  end;
end;

procedure TFrmPesquisar.edtFiltroKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 40 then
    cxgrdPesquisa.SetFocus;
end;

procedure TFrmPesquisar.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  try

//    cxgrdPesquisa.BeginUpdate();
//    // pega o nome do field a ser filtrado através do indice do combobox
//    // obs: Fields e itens combobox devem possuir indices equivalentes
//    vCampo := dsPesquisa.DataSet.FieldList.Fields[cbbFiltro.ItemIndex].FieldName;
//    vValor := edtFiltro.Text;
//    vTodaParte := chkTodaParte.Checked;
//    FiltrarQuery(vCampo, vValor, vTodaParte);
//    cxgrdPesquisa.EndUpdate();
    //TcxGridTableControllerAccess(cxgrdbtblvwGridDBPesquisa.Controller).ApplyFindFilterText(edtFiltro.Text);
    cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text := (edtFiltro.Text);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmPesquisar.FiltrarQuery(pCampo, pValor: string;
  pTodaParte: Boolean);
var
  SqlPadrao: String;
begin
  dsPesquisa.DataSet.Filtered := False;
  if pValor <> EmptyStr then
  begin
    dsPesquisa.DataSet.FilterOptions := [foCaseInsensitive];
    dsPesquisa.DataSet.Filter :=  pCampo + ' like ' + QuotedStr(Trim(TGlobal.GetInstance.iif(pTodaParte, '%'+pValor, pValor))+ '%');
    dsPesquisa.DataSet.Filtered := True;
  end;
end;

procedure TFrmPesquisar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dsPesquisa.DataSet.Filtered := False;
end;

procedure TFrmPesquisar.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) then
    btnConfirmarClick(Sender);
  if (Key = VK_ESCAPE) then
    btnCancelarClick(Sender);
end;

procedure TFrmPesquisar.FormShow(Sender: TObject);
begin
  dsPesquisa.DataSet.Open;
  cxgrdbtblvwGridDBPesquisa.DataController.CreateAllItems(true);
  edtFiltro.SetFocus;
  if (largura > 0) then
    Self.Width := largura;
  if (altura > 0) then
    Self.Height := altura;
end;

end.

