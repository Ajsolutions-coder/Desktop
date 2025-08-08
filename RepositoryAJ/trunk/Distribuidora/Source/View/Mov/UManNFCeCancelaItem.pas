unit UManNFCeCancelaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  cxTextEdit, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.Menus, cxButtons;

type
  TfrmManNFCeCancelaItem = class(TFrmManPadrao)
    pnlFiltro: TPanel;
    edtFiltro: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1CFII_SEQUENCIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFII_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFII_UNIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFII_QUANTIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFII_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CFII_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManNFCeCancelaItem: TfrmManNFCeCancelaItem;
  vPodeFechar: Boolean;

implementation

uses
  UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassProduto, UClassGlobal, UDMNFCe, UManNotaFiscalEmitidaItem;

{$R *.dfm}

procedure TfrmManNFCeCancelaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmManNFCeCancelaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;

  ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  ParametroAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEMNFI_SEQUENCIA.AsInteger;
  UClassNotaFiscalEmitida.IniciarCadastroItem(Acao, ParametroAbertura);
  UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'E');

  //Cancelar Item
  UClassProduto.ExcluirMovimentacaoEstoqueNF('NFC-E',
                                             ParametroAbertura.pInteger01,
                                             ParametroAbertura.pInteger02,
                                             DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);

  UClassNotaFiscalEmitida.AtualizarQueryListaItens(ParametroAbertura);
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');

  // 5 - Aplicar um commit não cíclico
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.CommitRetaining;

  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmManNFCeCancelaItem.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  UClassNotaFiscalEmitida.FiltrarQueryCancelarItemNFCe(Trim(edtFiltro.Text));
end;

procedure TfrmManNFCeCancelaItem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMNotaFiscalEmitida.fdqryPESQUISA_NFCE_ITEM.Close;
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;
end;

procedure TfrmManNFCeCancelaItem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TfrmManNFCeCancelaItem.FormShow(Sender: TObject);
begin
  inherited;
  //Abro a query com os itens do cupom que foi cancelado
  //UClassCupomFiscal.AbrirQueryListaItem(ParametroAbertura);
  //Foco
  edtFiltro.SetFocus;
end;

end.


