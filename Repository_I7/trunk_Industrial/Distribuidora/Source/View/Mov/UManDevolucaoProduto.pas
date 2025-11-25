unit UManDevolucaoProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, dxGDIPlusClasses, Vcl.ExtCtrls, cxTextEdit, Vcl.StdCtrls, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, cxCurrencyEdit, cxDBEdit, UClassGlobal;

type
  TfrmManDevolucaoProduto = class(TFrmManPadrao)
    pnlVendaItem: TPanel;
    lbl1: TLabel;
    edtProdutoID: TcxTextEdit;
    edtQtd: TcxTextEdit;
    pnlCupom: TPanel;
    Panel1: TPanel;
    pnlFundo: TPanel;
    pgcFotoObservacao: TPageControl;
    tsFoto: TTabSheet;
    pnlFotoProduto: TPanel;
    imgProduto: TImage;
    gridItens: TcxGrid;
    gridItensDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1ORCI_STATUS: TcxGridDBColumn;
    gridItensDBTableView1ORCI_SEQUENCIAL: TcxGridDBColumn;
    gridItensDBTableView1ORCI_PRODUTO_DIGITADO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_PRODUTO: TcxGridDBColumn;
    gridItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_TOTAL: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_DESCONTO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VALOR_ACRESCIMO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_OBS_ITEM: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORCI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORCI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORCI_TRIBUTACAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORCI_ALIQUOTA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PRD_APLICA_DESCONTO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_DESCONTO_RATEADO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_ACRESCIMO_RATEADO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_COMISSAO: TcxGridDBColumn;
    gridItensDBTableView1PRD_COMISSAO_PERC: TcxGridDBColumn;
    gridItensDBTableView1PRD_CALCULA_COMISSAO: TcxGridDBColumn;
    gridItensDBTableView1ORCI_VENDEDOR: TcxGridDBColumn;
    gridItensDBTableView1PRDT_ICMS_CSOSN: TcxGridDBColumn;
    gridItensLevel1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl3: TLabel;
    lbl2: TLabel;
    dbedtORC_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtORC_NR_ITENS: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  frmManDevolucaoProduto: TfrmManDevolucaoProduto;

implementation

uses
  UDMDevolucao, UClassDevolucao;

{$R *.dfm}

procedure TfrmManDevolucaoProduto.AjustarControlesTela(pSituacao: string);
begin
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  pnlDados.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    if (Acao = 'I') or (Acao = 'A') then
    begin
      // Limpar campos para incluir novo item
      edtProdutoID.Clear;
      edtQtd.Text := '1,000';

      if (edtProdutoID.Enabled) then
        edtProdutoID.SetFocus;
    end;
  end;

  if (pSituacao = 'LIMPA FILTRO') or (pSituacao = 'CANCELADO') then
  begin
    edtQtd.Text := '1,000';
    edtProdutoID.Enabled := True;
    edtProdutoID.Clear;
    btnConfirmar.Enabled := True;
    btnFechar.Enabled := True;
    if (Acao = 'I') then
      edtProdutoID.SetFocus;
  end;
end;

procedure TfrmManDevolucaoProduto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDevolucao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMDevolucao.fdqryTB_DEVOLUCAODEV_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

end.
