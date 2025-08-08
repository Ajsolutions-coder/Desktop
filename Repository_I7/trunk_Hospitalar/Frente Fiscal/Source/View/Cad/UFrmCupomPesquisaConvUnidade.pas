unit UFrmCupomPesquisaConvUnidade;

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
  TFrmCupomPesquisaConvUnidade = class(TForm)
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
    pnlControles: TPanel;
    btnSair: TBitBtn;
    btnVender: TBitBtn;
    grpProduto: TGroupBox;
    dbedtPRDU_PRODUTO: TcxDBTextEdit;
    grpDescricaoProduto: TGroupBox;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    lblMenuFiscal: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure btnVenderClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure VenderProdutoConvUN();
  public
    { Public declarations }
  end;

var
  FrmCupomPesquisaConvUnidade: TFrmCupomPesquisaConvUnidade;

implementation

{$R *.dfm}

uses UClassProduto, UDMCupomFiscal, UPrincipal, UClassCupomFiscal;

procedure TFrmCupomPesquisaConvUnidade.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmCupomPesquisaConvUnidade.btnVenderClick(Sender: TObject);
begin
  VenderProdutoConvUN;
  ModalResult := mrOk;
end;

procedure TFrmCupomPesquisaConvUnidade.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // vender
  if (key = VK_RETURN) then
    btnVender.Click
  else
  if (Key = VK_ESCAPE) then
    btnSair.Click;
end;

procedure TFrmCupomPesquisaConvUnidade.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    if (lblMenuFiscal.Enabled = True) then
      UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end;
end;

procedure TFrmCupomPesquisaConvUnidade.FormShow(Sender: TObject);
begin
  cxgrdProdutos.SetFocus;
end;

procedure TFrmCupomPesquisaConvUnidade.VenderProdutoConvUN;
var
  vObjProduto: TProduto;
  vQtde, vQtdeConv: Currency;
begin
  vQtdeConv := StrToCurr(FrmPrincipal.edtQtd.Text);
  FrmPrincipal.VenderProduto('CONV.UN',
                             DMCupomFiscal.fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO.AsString,
                             'N',
                             vQtdeConv,
                             False,
                             DMCupomFiscal.fdqryPESQUISA_CONV_UNIDADEPRDU_SEQUENCIA.AsInteger);
end;

end.
