unit UManEnviarNFeGondola;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, Vcl.StdCtrls, Vcl.ExtCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, cxButtons, cxControls,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxCalc;

type
  TfrmManEnviarNFeGondola = class(TFrmManPadrao)
    pnlTopo: TPanel;
    rdgrpTipo: TRadioGroup;
    cxgrdItensNotaFiscal: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensNFI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensNFI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_CFOP: TcxGridDBColumn;
    cxgrdbclmnItensNFI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensNFI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensNFI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbclmnNFI_QTDE_GONDOLA: TcxGridDBColumn;
    cxgrdbclmnItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPRD_ID: TcxGridDBColumn;
    cxgrdbclmnItensPRD_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmnItensPRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmnItensNF_PEDIDO_VENDA: TcxGridDBColumn;
    cxgrdbclmnItensNFI_NOTA_FISCAL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure rdgrpTipoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManEnviarNFeGondola: TfrmManEnviarNFeGondola;

implementation

uses
  UClassNotaFiscalEmitida, UClassGlobal, UDMBase, UDMNotaFiscalEmitida, UClassProduto;

{$R *.dfm}

procedure TfrmManEnviarNFeGondola.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close
end;

procedure TfrmManEnviarNFeGondola.btnConfirmarClick(Sender: TObject);
var
  vQtde: Integer;
begin
  inherited;
  try
    if not(cxgrdbtblvwItens.Controller.SelectedRecordCount > 0) then
      raise Exception.Create('Nenhum produto foi selecionado');
    if (MessageDlg('Tem certeza que deseja enviar os produtos selecionados para gôndola?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    vQtde := UClassProduto.EnviarProdutosGondola(cxgrdbtblvwItens, True);
    MessageDlg(IntToStr(vQtde) + ' produtos enviados para gôndola com sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
  Self.Close
end;

procedure TfrmManEnviarNFeGondola.FormShow(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.AbrirQueryListaItens(ParametroAbertura);
  rdgrpTipo.SetFocus;
  UClassNotaFiscalEmitida.EnviarQtdeGondola(rdgrpTipo.ItemIndex, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
end;

procedure TfrmManEnviarNFeGondola.rdgrpTipoClick(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.EnviarQtdeGondola(rdgrpTipo.ItemIndex, DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida);
end;

end.
