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
  cxImageComboBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter;

type
  TFrmPesquisarProdutos = class(TForm)
    pnlControles: TPanel;
    btnConfirmar: TBitBtn;
    btnCancelar: TBitBtn;
    pnlResultado: TPanel;
    grpResultado: TGroupBox;
    cxgrdPesquisa: TcxGrid;
    cxgrdbtblvwGridDBPesquisa: TcxGridDBTableView;
    cxgrdlvlGridLevelPesquisa: TcxGridLevel;
    grpFiltro: TGroupBox;
    lbllb2: TLabel;
    lbllb1: TLabel;
    edtFiltro: TcxTextEdit;
    chkTodaParte: TcxCheckBox;
    cbbFiltro: TcxComboBox;
    ACBrEnterTab: TACBrEnterTab;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxgrdbtblvwGridDBPesquisaPRD_ID: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaESTOQUE_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_STATUS: TcxGridDBColumn;
    cxgrdbtblvwGridDBPesquisaPRD_PRECO_VENDA: TcxGridDBColumn;
    tmrPesquisa: TTimer;
    cxgrdbtblvwGridDBPesquisaPRD_LUCRO: TcxGridDBColumn;
    cxStyle1: TcxStyle;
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
  private
    { Private declarations }
    function RetornarCampo(): string;
  public
    { Public declarations }
    vTipoEstoque: string;
  end;

var
  FrmPesquisarProdutos: TFrmPesquisarProdutos;
  vTempo: Integer;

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

procedure TFrmPesquisarProdutos.edtFiltroPropertiesChange(Sender: TObject);
begin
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
  cxgrdbtblvwGridDBPesquisa.DataController.DataModeController.GridMode := True;
  cbbFiltro.ItemIndex := 0;
  edtFiltro.SetFocus;
  tmrPesquisa.Enabled := False;
end;

function TFrmPesquisarProdutos.RetornarCampo: string;
begin
  case (cbbFiltro.ItemIndex) of
    0: result := 'prd_descricao';
    1: result := 'prd_id';
    2: result := 'prd_codigo_barras';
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
      UClassProduto.FiltrarQueryPesquisaProduto(Trim(edtFiltro.Text), True);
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
