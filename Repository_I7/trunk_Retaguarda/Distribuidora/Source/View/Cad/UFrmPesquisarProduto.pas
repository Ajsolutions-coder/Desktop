unit UFrmPesquisarProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxContainer, cxClasses,
  ACBrBase, ACBrEnterTab, cxMaskEdit, cxDropDownEdit, cxCheckBox, cxTextEdit,
  Vcl.StdCtrls, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Buttons, Vcl.ExtCtrls,
  cxImageComboBox, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmPesquisarProdutos = class(TForm)
    pnlControles: TPanel;
    btnConfirmar: TBitBtn;
    btnCancelar: TBitBtn;
    pnlResultado: TPanel;
    grpResultado: TGroupBox;
    grpFiltro: TGroupBox;
    lbllb2: TLabel;
    edtFiltro: TcxTextEdit;
    ACBrEnterTab: TACBrEnterTab;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    tmrPesquisa: TTimer;
    cxStyle1: TcxStyle;
    cxgrdPesquisa: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdbtblvwGridDBPesquisaPRD_STATUS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_ID: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_REFERENCIA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_LUCRO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_UN_COMPRA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE_MINIMO: TcxGridDBColumn;
    cxgrdlvlGridLevelPesquisa: TcxGridLevel;
    pmOpcoes: TPopupMenu;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_ESTOQUE_NF: TcxGridDBColumn;
    gridItensDBTableView1PRD_NCM: TcxGridDBColumn;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvwGridDBPesquisaColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure cxgrdbtblvwGridDBPesquisaPRD_LUCROCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cbbFiltroExit(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtFiltroKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    vTipoEstoque: string;
  end;

  TcxGridTableControllerAccess = class (TcxGridTableController);

var
  FrmPesquisarProdutos: TFrmPesquisarProdutos;
  vTempo: Integer;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMProduto, UDMBase, UClassProduto, UClassGlobal;

procedure TFrmPesquisarProdutos.btnCancelarClick(Sender: TObject);
begin
  Self.ModalResult := mrCancel;
end;

procedure TFrmPesquisarProdutos.btnConfirmarClick(Sender: TObject);
begin
  Self.ModalResult := mrok;
end;

procedure TFrmPesquisarProdutos.cbbFiltroExit(Sender: TObject);
begin
  UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
  edtFiltroPropertiesChange(sender);
end;

procedure TFrmPesquisarProdutos.cxgrdbtblvwGridDBPesquisaColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  cxgrdbtblvwGridDBPesquisa.DataController.DataModeController.GridMode := False;
end;

procedure TFrmPesquisarProdutos.cxgrdbtblvwGridDBPesquisaPRD_LUCROCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if ((AViewInfo.GridRecord.Values[cxgrdbtblvwGridDBPesquisaPRD_LUCRO.Index]) > TGlobal.GetInstance.EmpcMarkupMin) and
       ((AViewInfo.GridRecord.Values[cxgrdbtblvwGridDBPesquisaPRD_LUCRO.Index]) <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= (AViewInfo.GridRecord.Values[cxgrdbtblvwGridDBPesquisaPRD_LUCRO.Index])) then
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $009F9FFF;
    end
    else
    begin
      ACanvas.Canvas.Font.Color := clBlack;
      ACanvas.Canvas.Font.Style := [fsBold];
      ACanvas.Canvas.Brush.Color := $00C1FF84;
    end;
  end;
end;

procedure TFrmPesquisarProdutos.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 40 then
    cxgrdPesquisa.SetFocus;
end;

procedure TFrmPesquisarProdutos.edtFiltroKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Ord(Key) = 40 then
    cxgrdPesquisa.SetFocus;
end;

procedure TFrmPesquisarProdutos.edtFiltroPropertiesChange(Sender: TObject);
begin
  cxgrdbtblvwGridDBPesquisa.DataController.FindCriteria.text := (edtFiltro.Text);
  //TcxGridTableControllerAccess(cxgrdbtblvwGridDBPesquisa.Controller).ClearFindFilterText;
  tmrPesquisa.Enabled := True;
  vTempo := 0;
end;

procedure TFrmPesquisarProdutos.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) then
    btnConfirmarClick(Sender);
  if (Key = VK_ESCAPE) then
    btnCancelarClick(Sender);
end;

procedure TFrmPesquisarProdutos.FormShow(Sender: TObject);
begin
  cxgrdbtblvwGridDBPesquisaPRD_PRECO_CUSTO.VisibleForCustomization := (TGlobal.GetInstance.UsuVerCusto <> 'N');
  cxgrdbtblvwGridDBPesquisaPRD_PRECO_CUSTO.Visible                 := (TGlobal.GetInstance.UsuVerCusto <> 'N');
  cxgrdbtblvwGridDBPesquisaPRD_LUCRO.VisibleForCustomization       := (TGlobal.GetInstance.UsuVerCusto <> 'N');
  cxgrdbtblvwGridDBPesquisaPRD_LUCRO.Visible                       := (TGlobal.GetInstance.UsuVerCusto <> 'N');
// Abrir layout Grade Salva
  if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdbtblvwGridDBPesquisa.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
//    .......................................................................................................................

  edtFiltro.SetFocus;
  tmrPesquisa.Enabled := False;
end;

procedure TFrmPesquisarProdutos.RestaurarGradeDefault1Click(Sender: TObject);
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmPesquisarProdutos.SalvarGrade1Click(Sender: TObject);
begin
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdbtblvwGridDBPesquisa.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmPesquisarProdutos.tmrPesquisaTimer(Sender: TObject);
begin
  vTempo := vTempo + 1;
  if (vTempo = 1) then
  begin
    try
      DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.DisableControls;
      // Pesquiso o produto
      UClassProduto.FiltrarQueryPesquisaProduto(Trim(edtFiltro.Text));
      DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.EnableControls;
      tmrPesquisa.Enabled := False;
      if (DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUE.RecordCount = 0) then
        edtFiltro.SetFocus;
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

end.
