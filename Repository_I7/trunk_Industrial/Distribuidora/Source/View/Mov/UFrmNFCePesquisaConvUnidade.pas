unit UFrmNFCePesquisaConvUnidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  Vcl.StdCtrls, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  cxContainer, cxTextEdit, cxDBEdit, Vcl.Buttons, dxSkinsCore, dxSkinBlack,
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
  dxSkinscxPCPainter;

type
  TFrmNFCePesquisaConvUnidade = class(TForm)
    pnlPesquisa: TPanel;
    cxgrdProdutos: TcxGrid;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxgrdbtblvwGrid1DBTableView1PRDU_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRDU_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRDU_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRDU_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1PRDU_COD_BARRAS: TcxGridDBColumn;
    pnlProduto: TPanel;
    lbl3: TLabel;
    Label1: TLabel;
    dbedtPRDU_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    pnlControles: TPanel;
    btnSair: TBitBtn;
    btnVender: TBitBtn;
    edtDescricaoConversao: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure btnVenderClick(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    procedure VenderProdutoConvUN();
  public
    { Public declarations }
  end;

var
  FrmNFCePesquisaConvUnidade: TFrmNFCePesquisaConvUnidade;

implementation

{$R *.dfm}

uses UDMNFCe, UClassProduto, UManNFCe, UClassNotaFiscalEmitida, UDMNotaFiscalEmitida;

procedure TFrmNFCePesquisaConvUnidade.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmNFCePesquisaConvUnidade.btnVenderClick(Sender: TObject);
begin
  VenderProdutoConvUN;
  ModalResult := mrOk;
end;

procedure TFrmNFCePesquisaConvUnidade.cxgrdbtblvwGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  // Se fator de conversão for Multiplicar então divide para achar o estoque
  if (DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO.AsString = 'M') then
    edtDescricaoConversao.Text := '1 ' + DMNFCe.fdqryPESQUISA_CONV_UNIDADEUN_DESCRICAO.AsString
                                       + ' possui '
                                       + DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE.AsString
                                       + ' ' + DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRD_UN_VENDA.AsString
  else // Se fator de conversão for DIVIDIR então multiplica para achar o estoque
  if (DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO.AsString = 'D') then
    edtDescricaoConversao.Text := '1 ' + DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRD_UN_VENDA.AsString
                                       + ' possui '
                                       + DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE.AsString
                                       + ' ' + DMNFCe.fdqryPESQUISA_CONV_UNIDADEUN_DESCRICAO.AsString;
end;

procedure TFrmNFCePesquisaConvUnidade.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // vender
  if (key = VK_RETURN) then
    btnVender.Click
  else
  if (Key = VK_ESCAPE) then
    btnSair.Click;
end;

procedure TFrmNFCePesquisaConvUnidade.FormShow(Sender: TObject);
begin
  cxgrdProdutos.SetFocus;
end;

procedure TFrmNFCePesquisaConvUnidade.VenderProdutoConvUN;
var
  vObjProduto: TProduto;
  vQtde: Currency;
begin
  vQtde := StrToCurrDef(frmManNFCe.edtQtd.Text, 0);
  vObjProduto := UClassProduto.RetornarDadosProduto(DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO.AsInteger);
  try
    vObjProduto.PrdCodBarras  := DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_COD_BARRAS.AsString;
    vObjProduto.PrdPrecoVenda := DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_PRECO_VENDA.AsCurrency;
    vObjProduto.PrdUNVenda    := DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_UNIDADE.AsString;
    vObjProduto.PrdFatorConv  := DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO.AsString;
    vObjProduto.PrdQtdeConversao  := DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE.AsCurrency;
    if (vObjProduto.PrdFatorConv = 'M') then
      vObjProduto.PrdQtdeEstoque := (vQtde * vObjProduto.PrdQtdeConversao)
    else // Se for Dividir
    if (vObjProduto.PrdFatorConv = 'D') then
      vObjProduto.PrdQtdeEstoque := (vQtde / vObjProduto.PrdQtdeConversao)
    else
      vObjProduto.PrdQtdeEstoque := (vQtde);

    // Vender o Produto
    frmManNFCe.IncluirItemNFCe(vObjProduto,
                               vQtde,
                               DMNFCe.fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO.AsString);

    if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

  finally
    FreeAndNil(vObjProduto);
  end;
end;

end.
