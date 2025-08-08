unit UManCancelaItem;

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
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid;

type
  TfrmManCancelaItem = class(TFrmManPadrao)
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
    lblMenuFiscal: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure ImprimirCancelamentoItemNaTela();
  public
    { Public declarations }
  end;

var
  frmManCancelaItem: TfrmManCancelaItem;
  vPodeFechar: Boolean;

implementation

uses
  UDMCupomFiscal, UClassCupomFiscal, UPrincipal, UClassNotaSerieD, UClassProduto, UClassGlobal;

{$R *.dfm}

procedure TfrmManCancelaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmManCancelaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;

  //Abrir query item
  ParametroAbertura.pInteger03 := DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_SEQUENCIAL.AsInteger;

  UClassCupomFiscal.AbrirQueryItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger,
                                   DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_SEQUENCIAL.AsInteger);

  DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM.Refresh;

  //Cancelo o item digitado
  UClassCupomFiscal.CancelarCupomFiscalItem(DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_SEQUENCIAL.AsInteger);

  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
    UClassNotaSerieD.CancelarSerieDItem(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger, DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_SEQUENCIAL.AsInteger);

  ImprimirCancelamentoItemNaTela();

  UClassCupomFiscal.CalcularCupomFiscal;

  // 5 - Aplicar um commit não cíclico
  if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
    DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;

  ParametroAbertura.pInteger03 := 0;
  ModalResult := mrOk;
  vPodeFechar := True;
end;

procedure TfrmManCancelaItem.edtFiltroPropertiesChange(Sender: TObject);
var
  vCampo, vValor: String;
  vTodaParte: Boolean;
begin
  inherited;
  UClassCupomFiscal.FiltrarQuery(Trim(edtFiltro.Text));
end;

procedure TfrmManCancelaItem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMCupomFiscal.fdqryLISTA_CUPOM_ITENS.Close;
  if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
    DMCupomFiscal.fdtrnsCupomFiscal.Commit;
end;

procedure TfrmManCancelaItem.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmManCancelaItem.FormShow(Sender: TObject);
begin
  inherited;
  //Abro a query com os itens do cupom que foi cancelado
  UClassCupomFiscal.AbrirQueryListaItem(ParametroAbertura);
  //Foco
  edtFiltro.SetFocus;
end;

procedure TfrmManCancelaItem.ImprimirCancelamentoItemNaTela();
var
  vLinha: string;
  vObjProduto: TProduto;
begin
  // Busca produto
  vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_PRODUTO.AsInteger);
  try
    // Imprimi item Cancelado
    vLinha := 'Cancela item: ' + FormatFloat('0000', DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_SEQUENCIAL.AsInteger) + ' ' +
                                 TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_PRODUTO_DIGITADO.AsString, '0', 14)  + ' ' +
                                 Copy(Trim(vObjProduto.PrdDescricao),01, 40);

    FrmPrincipal.listaCupomProdutos.Items.Add(vLinha);
    FrmPrincipal.listaCupomProdutos.ItemIndex := FrmPrincipal.listaCupomProdutos.Items.Count-1;

    vLinha := '    ' + CurrToStrF(DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_QUANTIDADE.AsFloat, ffNumber, 3)   + ' x ' +
                       CurrToStrF(DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_VALOR_UNITARIO.AsCurrency, ffNumber, 2) +
                       ' = ' +
                       CurrToStrF(DMCupomFiscal.fdqryLISTA_CUPOM_ITENSCFII_VALOR_TOTAL.AsCurrency, ffNumber, 2);

    FrmPrincipal.listaCupomProdutos.Items.Add(vLinha);
    FrmPrincipal.listaCupomProdutos.ItemIndex := FrmPrincipal.listaCupomProdutos.Items.Count-1;
  finally
    FreeAndNil(vObjProduto);
  end;
end;

end.
