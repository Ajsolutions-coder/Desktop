unit UManPedidoVendaSelItens;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit;

type
  TfrmManPedidoVendaSelItens = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    btnFiltrar: TBitBtn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    grpDataInicial: TGroupBox;
    edtDataInicial: TJvDateEdit;
    grpDataFinal: TGroupBox;
    edtDataFinal: TJvDateEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbtblvwItensPEV_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_ID: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensNOP_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwItensREG_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwItensCID_NOME: TcxGridDBColumn;
    cxgrdbtblvwItensEST_SIGLA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VENDEDOR: TcxGridDBColumn;
    cxgrdbtblvwItensVDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_PESO_BRUTO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgrdbtblvwItensPEV_VOLUME: TcxGridDBColumn;
    cxgrdbtblvwItensPRODUTO_NEGATIVO: TcxGridDBColumn;
    cxgrdItensDBTableView1: TcxGridDBTableView;
    cxgrdItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdItensDBTableView1ESTOQUE_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_EMPRESA: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_FRETE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_GRADE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESCONTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_ACRESCIMO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_FRETE: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_COMISSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_FATOR_CONVERSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_QTDE_CONVERSAO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_TIPO_PRODUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_UNITARIO_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_VALOR_TOTAL_NF: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_SELECIONADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_DESC_RATEADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_ACRESC_RATEADO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PESO_BRUTO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdItensDBTableView1PEVI_METRAGEM: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    cxgrdItensLevel1: TcxGridLevel;
    btnImprimir: TBitBtn;
    grp1: TGroupBox;
    cbbOrdem: TcxComboBox;
    procedure cxgrdbtblvwItensCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvwItensPEV_SELECIONADOPropertiesEditValueChanged(
      Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure GerarRelatorio();
  public
    { Public declarations }
  end;

var
  frmManPedidoVendaSelItens: TfrmManPedidoVendaSelItens;
  vSqlPadrao, vFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UDMPedidoVenda, UClassGlobal, UClassPedidoVenda;

{$R *.dfm}

procedure TfrmManPedidoVendaSelItens.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AlterarSelecaoPedidos('N');
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoVendaSelItens.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    ModalResult := mrOK;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoVendaSelItens.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AlterarSelecaoPedidos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoVendaSelItens.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassPedidoVenda.DesmarcarTodosPedidosSelecionados(DMPedidoVenda.fdtrnsPedidoVenda);
    UClassPedidoVenda.AbrirQuerySelecionarPedidos(vDataInicial, vDataFinal);
    UClassPedidoVenda.AlterarSelecaoPedidos('N');
    UClassPedidoVenda.AbrirQuerySelecionarItensPedidos(vDataInicial, vDataFinal);
    btnConfirmar.Enabled := (DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoVendaSelItens.btnImprimirClick(Sender: TObject);
begin
  inherited;
  GerarRelatorio;
end;

procedure TfrmManPedidoVendaSelItens.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AlterarSelecaoPedidos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPedidoVendaSelItens.cxgrdbtblvwItensCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[cxgrdbtblvwItensPRODUTO_NEGATIVO.Index] > 0) then
    ACanvas.Canvas.Font.Color := $000000B9;
end;

procedure TfrmManPedidoVendaSelItens.cxgrdbtblvwItensPEV_SELECIONADOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  DMPedidoVenda.fdqrySELECIONAR_PEDIDOS.Post;
end;

procedure TfrmManPedidoVendaSelItens.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassPedidoVenda.DesmarcarTodosPedidosSelecionados(DMPedidoVenda.fdtrnsPedidoVenda);
  UClassPedidoVenda.FecharQuerySelecionarPedidos;
  UClassPedidoVenda.FecharQuerySelecionarItensPedidos;
end;

procedure TfrmManPedidoVendaSelItens.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
  begin
    btnFiltrarClick(Sender);
    Exit;
  end
  else
  if (Key = VK_F8) then
  begin
    btnImprimirClick(Sender);
    Exit;
  end;

end;

procedure TfrmManPedidoVendaSelItens.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Enabled := False;
  edtDataInicial.SetFocus;
end;

procedure TfrmManPedidoVendaSelItens.GerarRelatorio;
begin
  try
    //Abrir Selecao
    UClassPedidoVenda.AbrirQueryPedidosSelecionados(cbbOrdem.ItemIndex);
    //Se tiver algum marcado mostrar o relatorio
    if (DMPedidoVenda.fdqryREL_PED_PRODUCAO.RecordCount > 0) then
    begin
      DMPedidoVenda.frxREL_PED_PRODUCAO.variables['vTituloRelatorio'] := QuotedStr('Listagem de vendas');
      DMPedidoVenda.frxREL_PED_PRODUCAO.variables['vDescFiltros']     := QuotedStr(vFiltro);
      DMPedidoVenda.frxREL_PED_PRODUCAO.variables['vNomeEmpresa']     := TGlobal.GetInstance.EmpEndereco + ', ' +
                                                                         TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                                         TGlobal.GetInstance.CidNome     + ' - ' +
                                                                         TGlobal.GetInstance.EstSigla    + ' - ' +
                                                                         TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) + sLineBreak +
                                                                         TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
      DMPedidoVenda.frxREL_PED_PRODUCAO.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmManPedidoVendaSelItens.PreencherFiltros;
begin
  vFiltro      := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;
  if (edtDataInicial.Date > 0) then
    vDataInicial := edtDataInicial.Date;
  if (edtDataFinal.Date > 0) then
    vDataFinal   := edtDataFinal.Date;
  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
end;

end.
