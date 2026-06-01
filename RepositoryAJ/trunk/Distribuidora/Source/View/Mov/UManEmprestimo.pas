unit UManEmprestimo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxMemo, cxDBEdit, cxCurrencyEdit, cxTextEdit, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB,
  cxDBData, cxCheckBox, cxImageComboBox, cxGridLevel, cxGridBandedTableView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinBasic,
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
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManEmprestimo = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl20: TLabel;
    lbl5: TLabel;
    lbl35: TLabel;
    dbedtPEV_DT_ENTREGA: TJvDBDateEdit;
    dbcbbPEV_STATUS: TJvDBComboBox;
    dbedtPEV_ID: TcxDBTextEdit;
    dbedtPEV_DT_EMISSAO: TJvDBDateEdit;
    dbedtPEV_DT_FATURAMENTO: TJvDBDateEdit;
    grpCliente: TGroupBox;
    lbl17: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl1: TLabel;
    lbl2: TLabel;
    edtCNPJCPF: TcxTextEdit;
    edtIERG: TcxTextEdit;
    edtNomeFantasiaApelido: TcxTextEdit;
    edtEndereco: TcxTextEdit;
    edtNumero: TcxTextEdit;
    edtBairro: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    edtCEP: TcxTextEdit;
    dbedtPEV_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    edtObservacao: TcxTextEdit;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    grpTotalizadores: TGroupBox;
    lbl13: TLabel;
    lbl10: TLabel;
    lbl32: TLabel;
    dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit;
    dbedtPEV_VALOR_DESCONTO: TcxDBCurrencyEdit;
    dbedtFC_PEDIDO_SUBTOTAL: TcxDBCurrencyEdit;
    tsItensEmprestimo: TTabSheet;
    pnlItens: TPanel;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensPEVI_SELECIONADO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_DESC_RATEADO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_ACRESC_RATEADO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_COMISSAO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEVI_METRAGEM: TcxGridDBColumn;
    cxgrdbclmnItensESTOQUE_RESERVADO: TcxGridDBColumn;
    cxgrdbclmnItensESTOQUE_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensFC_ESTOQUE_DISPONIVEL: TcxGridDBColumn;
    cxgrdbclmnItensPMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView;
    cxgrdbtblvwItensEntrega: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw1ItensPedidoDBTableView1PEVE_DATA_ENTREGA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ItensPedidoDBTableView1PEVE_QUANTIDADE: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    cxgrdlvlItensEntrega: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnImportar: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManEmprestimo: TFrmManEmprestimo;

implementation

{$R *.dfm}

procedure TFrmManEmprestimo.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
//    if (Key = VK_F9) and (btnLancarItens.Visible) then
//      btnLancarItens.Click;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsItensEmprestimo') then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) and (btnIncluirItem.Visible)  then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled) and (btnAlterarItem.Visible) then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) and (btnVisualizarItem.Visible) then
      btnVisualizarItem.Click
    else
//    if (Key = VK_F9) and (btnIncluirEntrega.Enabled) and (btnIncluirEntrega.Visible) then
//      btnIncluirEntrega.Click
//    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible)  then
      btnExcluirItem.Click;
  end;
end;

procedure TFrmManEmprestimo.FormShow(Sender: TObject);
begin
  inherited;
  try
    // Abrir layout Grade Salva
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdbtblvwItens.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
//    .......................................................................................................................
//    UClassPedidoVenda.IniciarCadastro(Acao, ParametroAbertura);
//    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
//    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
