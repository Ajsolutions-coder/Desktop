unit FrmPDV;

interface

uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Variants, System.Classes, System.ImageList,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ImgList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, cxGrid, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridLevel, cxGridBandedTableView,
  Data.DB,
  UDMPedidoVenda, dxUIAClasses, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxDateRanges, dxScrollbarAnnotations, FireDAC.DatS,
  FireDAC.DApt.Intf, cxClasses; // DataModule central do projeto

type
  TFrmPDV = class(TForm)
    // --- Painel principal ---
    pnlMain: TPanel;

    // --- Painel esquerdo (itens) ---
    pnlEsquerdo: TPanel;

    // --- Barra de leitura ---
    pnlScan: TPanel;
    imgScanIcon: TImage;
    edtCodigoBarras: TEdit;
    lblScanHint: TLabel;

    // --- Grid de itens ---
    pnlGrid: TPanel;
    grdItens: TcxGrid;
    grdItensView: TcxGridTableView;
    grdItensLevel: TcxGridLevel;

    // Colunas do grid
    colSeq: TcxGridColumn;
    colCodProduto: TcxGridColumn;
    colDescricao: TcxGridColumn;
    colUnidade: TcxGridColumn;
    colQuantidade: TcxGridColumn;
    colVlUnitario: TcxGridColumn;
    colDesconto: TcxGridColumn;
    colAcrescimo: TcxGridColumn;
    colVlTotal: TcxGridColumn;

    // --- Rodape esquerdo ---
    pnlRodape: TPanel;

    // Barra de cliente
    pnlCliente: TPanel;
    imgClienteIcon: TImage;
    lblClienteLabel: TLabel;
    lblClienteNome: TLabel;
    btnIdentificarCliente: TButton;

    // Botoes de acao
    pnlAcoes: TPanel;
    btnExcluirItem: TSpeedButton;
    btnDesconto: TSpeedButton;
    btnAcrescimo: TSpeedButton;
    btnSangria: TSpeedButton;
    btnMaisOpcoes: TSpeedButton;

    // --- Painel direito ---
    pnlDireito: TPanel;

    // Imagem / Logo
    pnlImagem: TPanel;
    imgProduto: TImage;

    // Totais
    pnlTotais: TPanel;
    lblItensLabel: TLabel;
    lblItensValor: TLabel;
    lblSubtotalLabel: TLabel;
    lblSubtotalValor: TLabel;
    lblDescontoLabel: TLabel;
    lblDescontoValor: TLabel;
    lblAcrescimoLabel: TLabel;
    lblAcrescimoValor: TLabel;
    pnlTotalDestaque: TPanel;
    lblTotalLabel: TLabel;
    lblTotalValor: TLabel;

    // --- Dataset de itens (local, vinculado ao DM central) ---
    qryItens: TFDQuery;
    dsItens: TDataSource;

    // --- Dataset de produto para imagem ---
    qryProduto: TFDQuery;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtCodigoBarrasKeyPress(Sender: TObject; var Key: Char);
    procedure edtCodigoBarrasKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure grdItensViewFocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure grdItensViewCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure grdItensViewGetCellStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnDescontoClick(Sender: TObject);
    procedure btnAcrescimoClick(Sender: TObject);
    procedure btnSangriaClick(Sender: TObject);
    procedure btnIdentificarClienteClick(Sender: TObject);

  private
    FNumVenda      : Integer;
    FCodigoCliente : Integer;
    FNomeCliente   : string;
    FLogoStream    : TMemoryStream;  // logo AJ Solutions em memoria

    procedure CarregarItens;
    procedure AdicionarItem(const aCodigo: string);
    procedure BuscarProduto(const aCodigo: string);
    procedure CarregarImagemProduto(const aCodProduto: Integer);
    procedure ExibirLogoAJSolutions;
    procedure AtualizarTotais;
    procedure AtualizarInfoCliente;
    procedure ConfigurarGrid;
    procedure AjustarLayout;
    function  TotalVenda: Currency;

  public
    property NumVenda: Integer read FNumVenda write FNumVenda;
  end;

var
  FrmPDV: TFrmPDV;

implementation

{$R *.dfm}

uses
  FrmPagamento;  // Tela de finalizacao de pagamento

// ---------------------------------------------------------------------------
// Inicializacao
// ---------------------------------------------------------------------------

procedure TFrmPDV.FormCreate(Sender: TObject);
begin
  FNumVenda      := 0;
  FCodigoCliente := 0;
  FNomeCliente   := 'Consumidor Final';
  FLogoStream    := TMemoryStream.Create;

  // Conectar query ao DataModule central
  qryItens.Connection  := DMPedidoVena.fdtrnsPedidoVenda;
  qryProduto.Connection := DMPedidoVena.fdtrnsPedidoVenda;

  ConfigurarGrid;
  AtualizarInfoCliente;
  ExibirLogoAJSolutions;

  // Foco no campo de leitura
  edtCodigoBarras.SetFocus;
end;

procedure TFrmPDV.FormDestroy(Sender: TObject);
begin
  FLogoStream.Free;
end;

// ---------------------------------------------------------------------------
// Layout responsivo
// ---------------------------------------------------------------------------

procedure TFrmPDV.FormResize(Sender: TObject);
begin
  AjustarLayout;
end;

procedure TFrmPDV.AjustarLayout;
var
  LarguraDireita: Integer;
begin
  // Painel direito: 22% da largura total, min 220, max 280
  LarguraDireita := Round(Self.ClientWidth * 0.22);
  if LarguraDireita < 220 then LarguraDireita := 220;
  if LarguraDireita > 280 then LarguraDireita := 280;
  pnlDireito.Width := LarguraDireita;

  // Painel de totais: altura fixa no rodape direito
  pnlTotais.Height := 190;

  // Painel de acoes: altura fixa
  pnlAcoes.Height := 60;

  // Painel de cliente: altura fixa
  pnlCliente.Height := 32;

  // Painel de scan: altura fixa
  pnlScan.Height := 44;
end;

// ---------------------------------------------------------------------------
// Configuracao do cxGrid
// ---------------------------------------------------------------------------

procedure TFrmPDV.ConfigurarGrid;
begin
  with grdItensView do
  begin
    OptionsView.ShowColumnHeaders    := True;
    OptionsView.ColumnAutoWidth      := False;
    OptionsSelection.MultiSelect     := False;
    OptionsSelection.CellSelect      := False;
    OptionsData.Editing              := False;
    OptionsCustomize.ColumnFiltering := False;
  end;

  // Sequencial
  colSeq.Caption         := '#';
  colSeq.Width           := 40;
  colSeq.Options.Sorting := False;

  // Codigo do produto
  colCodProduto.Caption   := 'Cod. Produto';
  colCodProduto.Width     := 110;
  colCodProduto.DataBinding.FieldName := 'PEVI_COD_PRODUTO';

  // Descricao
  colDescricao.Caption    := 'Descricao do Produto';
  colDescricao.Width      := 0;  // flex: sera calculado no resize
  colDescricao.DataBinding.FieldName := 'PRD_DESCRICAO';
  colDescricao.PropertiesClass := TcxTextEditProperties;
  (colDescricao.Properties as TcxTextEditProperties).EllipsisMode := emEnd;

  // Unidade
  colUnidade.Caption      := 'Un';
  colUnidade.Width        := 44;
  colUnidade.DataBinding.FieldName := 'PRD_UNIDADE';
  colUnidade.HeaderAlignmentHorz  := taCenter;
  colUnidade.Options.HorzSizing   := False;

  // Quantidade
  colQuantidade.Caption   := 'Qtd';
  colQuantidade.Width     := 52;
  colQuantidade.DataBinding.FieldName := 'PEVI_QUANTIDADE';
  colQuantidade.HeaderAlignmentHorz   := taRightJustify;

  // Valor Unitario
  colVlUnitario.Caption   := 'Vl. Unit.';
  colVlUnitario.Width     := 76;
  colVlUnitario.DataBinding.FieldName := 'PEVI_VL_UNITARIO';
  colVlUnitario.HeaderAlignmentHorz   := taRightJustify;
  colVlUnitario.PropertiesClass := TcxCurrencyEditProperties;

  // Desconto
  colDesconto.Caption     := 'Desconto';
  colDesconto.Width       := 72;
  colDesconto.DataBinding.FieldName := 'PEVI_VL_DESCONTO';
  colDesconto.HeaderAlignmentHorz   := taRightJustify;
  colDesconto.PropertiesClass := TcxCurrencyEditProperties;

  // Acrescimo
  colAcrescimo.Caption    := 'Acrescimo';
  colAcrescimo.Width      := 72;
  colAcrescimo.DataBinding.FieldName := 'PEVI_VL_ACRESCIMO';
  colAcrescimo.HeaderAlignmentHorz   := taRightJustify;
  colAcrescimo.PropertiesClass := TcxCurrencyEditProperties;

  // Valor Total
  colVlTotal.Caption      := 'Vl. Total';
  colVlTotal.Width        := 80;
  colVlTotal.DataBinding.FieldName := 'PEVI_VL_TOTAL';
  colVlTotal.HeaderAlignmentHorz   := taRightJustify;
  colVlTotal.PropertiesClass := TcxCurrencyEditProperties;

  // Vincular dataset
  grdItensView.DataController.DataSource := dsItens;
end;

// ---------------------------------------------------------------------------
// Carregamento de itens
// ---------------------------------------------------------------------------

procedure TFrmPDV.CarregarItens;
begin
  if FNumVenda = 0 then Exit;

  qryItens.Close;
  qryItens.SQL.Text :=
    'SELECT ' +
    '  PEVI.PEVI_ID, ' +
    '  PEVI.PEVI_SEQ, ' +
    '  PEVI.PEVI_COD_PRODUTO, ' +
    '  PEVI.PEVI_QUANTIDADE, ' +
    '  PEVI.PEVI_VL_UNITARIO, ' +
    '  PEVI.PEVI_VL_DESCONTO, ' +
    '  PEVI.PEVI_VL_ACRESCIMO, ' +
    '  PEVI.PEVI_VL_TOTAL, ' +
    '  P.PRD_DESCRICAO, ' +
    '  P.PRD_UNIDADE ' +
    'FROM tb_pedido_venda_item PEVI ' +
    'INNER JOIN tb_produtos P ON P.PRD_ID = PEVI.PEVI_COD_PRODUTO ' +
    'WHERE PEVI.PEVI_PEDIDO_ID = :pPedidoID ' +
    'ORDER BY PEVI.PEVI_SEQ';
  qryItens.ParamByName('pPedidoID').AsInteger := FNumVenda;
  qryItens.Open;

  AtualizarTotais;
end;

// ---------------------------------------------------------------------------
// Leitura de codigo de barras
// ---------------------------------------------------------------------------

procedure TFrmPDV.edtCodigoBarrasKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    if Trim(edtCodigoBarras.Text) <> '' then
    begin
      AdicionarItem(Trim(edtCodigoBarras.Text));
      edtCodigoBarras.Clear;
    end;
    edtCodigoBarras.SetFocus;
  end;
end;

procedure TFrmPDV.edtCodigoBarrasKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // F2 tambem dispara a busca
  if Key = VK_F2 then
  begin
    if Trim(edtCodigoBarras.Text) <> '' then
    begin
      AdicionarItem(Trim(edtCodigoBarras.Text));
      edtCodigoBarras.Clear;
    end;
    edtCodigoBarras.SetFocus;
    Key := 0;
  end;
end;

procedure TFrmPDV.FormKeyPress(Sender: TObject; var Key: Char);
begin
  // END abre tela de pagamento
  // Tratado em FormKeyDown via WM_KEYDOWN - ver abaixo
end;

procedure TFrmPDV.AdicionarItem(const aCodigo: string);
var
  qryAdd: TFDQuery;
begin
  // Buscar produto pelo codigo de barras ou codigo interno
  BuscarProduto(aCodigo);

  // Retornar foco ao campo de leitura apos adicionar
  edtCodigoBarras.SetFocus;
end;

procedure TFrmPDV.BuscarProduto(const aCodigo: string);
var
  qry: TFDQuery;
  CodProduto: Integer;
  VlUnitario: Currency;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := DMPedidoVena.fdtrnsPedidoVenda;
    qry.SQL.Text :=
      'SELECT PRD_ID, PRD_DESCRICAO, PRD_UNIDADE, PRD_VL_VENDA ' +
      'FROM tb_produtos ' +
      'WHERE PRD_COD_BARRAS = :pCodigo ' +
      '   OR CAST(PRD_ID AS VARCHAR(20)) = :pCodigo ' +
      '   AND PRD_ATIVO = ''S'' ' +
      'ROWS 1';
    qry.ParamByName('pCodigo').AsString := aCodigo;
    qry.Open;

    if qry.IsEmpty then
    begin
      ShowMessage('Produto nao encontrado: ' + aCodigo);
      Exit;
    end;

    CodProduto := qry.FieldByName('PRD_ID').AsInteger;
    VlUnitario := qry.FieldByName('PRD_VL_VENDA').AsCurrency;

    // Inserir item na tabela de itens da venda
    with TFDQuery.Create(nil) do
    try
      Connection := DMPedidoVena.fdtrnsPedidoVenda;
      SQL.Text :=
        'INSERT INTO tb_pedido_venda_item ' +
        '  (PEVI_PEDIDO_ID, PEVI_SEQ, PEVI_COD_PRODUTO, ' +
        '   PEVI_QUANTIDADE, PEVI_VL_UNITARIO, ' +
        '   PEVI_VL_DESCONTO, PEVI_VL_ACRESCIMO, PEVI_VL_TOTAL) ' +
        'VALUES ' +
        '  (:pPedido, ' +
        '   (SELECT COALESCE(MAX(PEVI_SEQ),0)+1 FROM tb_pedido_venda_item WHERE PEVI_PEDIDO_ID = :pPedido), ' +
        '   :pProduto, 1, :pVlUnit, 0, 0, :pVlUnit)';
      ParamByName('pPedido').AsInteger    := FNumVenda;
      ParamByName('pProduto').AsInteger   := CodProduto;
      ParamByName('pVlUnit').AsCurrency   := VlUnitario;
      ExecSQL;
    finally
      Free;
    end;

    // Recarregar grid e imagem
    CarregarItens;
    CarregarImagemProduto(CodProduto);

  finally
    qry.Free;
  end;
end;

// ---------------------------------------------------------------------------
// Imagem do produto / Logo
// ---------------------------------------------------------------------------

procedure TFrmPDV.CarregarImagemProduto(const aCodProduto: Integer);
var
  BlobStream: TStream;
begin
  qryProduto.Close;
  qryProduto.SQL.Text :=
    'SELECT PRD_IMAGEM FROM tb_produtos WHERE PRD_ID = :pID';
  qryProduto.ParamByName('pID').AsInteger := aCodProduto;
  qryProduto.Open;

  if qryProduto.IsEmpty or qryProduto.FieldByName('PRD_IMAGEM').IsNull then
  begin
    ExibirLogoAJSolutions;
    Exit;
  end;

  try
    BlobStream := qryProduto.CreateBlobStream(
      qryProduto.FieldByName('PRD_IMAGEM'), bmRead);
    try
      imgProduto.Picture.LoadFromStream(BlobStream);
    finally
      BlobStream.Free;
    end;
  except
    ExibirLogoAJSolutions;
  end;
end;

procedure TFrmPDV.ExibirLogoAJSolutions;
begin
  // Carregar logo do diretorio da aplicacao
  // Ajustar o caminho conforme organizacao de arquivos do projeto
  try
    if FileExists(ExtractFilePath(Application.ExeName) + 'logo_aj.png') then
      imgProduto.Picture.LoadFromFile(
        ExtractFilePath(Application.ExeName) + 'logo_aj.png')
    else
      imgProduto.Picture.Assign(nil);
  except
    imgProduto.Picture.Assign(nil);
  end;
end;

// ---------------------------------------------------------------------------
// Evento de mudanca de linha no grid
// ---------------------------------------------------------------------------

procedure TFrmPDV.grdItensViewFocusedRecordChanged(
  Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
var
  CodProduto: Integer;
begin
  if AFocusedRecord = nil then
  begin
    ExibirLogoAJSolutions;
    Exit;
  end;

  CodProduto := AFocusedRecord.Values[colCodProduto.Index];
  if CodProduto > 0 then
    CarregarImagemProduto(CodProduto)
  else
    ExibirLogoAJSolutions;
end;

// ---------------------------------------------------------------------------
// Destaque visual da linha ativa no grid
// ---------------------------------------------------------------------------

procedure TFrmPDV.grdItensViewGetCellStyle(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
  var AStyle: TcxStyle);
begin
  if (ARecord <> nil) and ARecord.Focused then
  begin
    AStyle := TcxStyle.Create(nil);
    AStyle.Color    := $FBF1E6;  // #E6F1FB em BGR
    AStyle.TextColor := clBlack;
  end;
end;

procedure TFrmPDV.grdItensViewCustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
begin
  // Borda esquerda azul na linha ativa
  if AViewInfo.GridRecord.Focused then
  begin
    ACanvas.Pen.Color := $A5352C;  // #2C35A5 = azul em BGR ~ #378ADD
    ACanvas.Pen.Width := 3;
    ACanvas.MoveTo(AViewInfo.Bounds.Left, AViewInfo.Bounds.Top);
    ACanvas.LineTo(AViewInfo.Bounds.Left, AViewInfo.Bounds.Bottom);
    ACanvas.Pen.Width := 1;
  end;
end;

// ---------------------------------------------------------------------------
// Totais
// ---------------------------------------------------------------------------

procedure TFrmPDV.AtualizarTotais;
var
  TotItens    : Integer;
  Subtotal    : Currency;
  TotDesconto : Currency;
  TotAcrescimo: Currency;
  Total       : Currency;
begin
  if not qryItens.Active then Exit;

  TotItens     := 0;
  Subtotal     := 0;
  TotDesconto  := 0;
  TotAcrescimo := 0;

  qryItens.First;
  while not qryItens.Eof do
  begin
    Inc(TotItens);
    Subtotal     := Subtotal     + qryItens.FieldByName('PEVI_VL_UNITARIO').AsCurrency
                                 * qryItens.FieldByName('PEVI_QUANTIDADE').AsFloat;
    TotDesconto  := TotDesconto  + qryItens.FieldByName('PEVI_VL_DESCONTO').AsCurrency;
    TotAcrescimo := TotAcrescimo + qryItens.FieldByName('PEVI_VL_ACRESCIMO').AsCurrency;
    qryItens.Next;
  end;

  Total := Subtotal - TotDesconto + TotAcrescimo;

  lblItensValor.Caption    := IntToStr(TotItens);
  lblSubtotalValor.Caption := FormatCurr('R$ #,##0.00', Subtotal);

  lblDescontoValor.Caption  := FormatCurr('R$ #,##0.00', TotDesconto);
  lblDescontoLabel.Visible  := TotDesconto  > 0;
  lblDescontoValor.Visible  := TotDesconto  > 0;

  lblAcrescimoValor.Caption := FormatCurr('R$ #,##0.00', TotAcrescimo);
  lblAcrescimoLabel.Visible := TotAcrescimo > 0;
  lblAcrescimoValor.Visible := TotAcrescimo > 0;

  lblTotalValor.Caption := FormatCurr('R$ #,##0.00', Total);
end;

function TFrmPDV.TotalVenda: Currency;
begin
  Result := 0;
  if not qryItens.Active then Exit;
  qryItens.First;
  while not qryItens.Eof do
  begin
    Result := Result
      + qryItens.FieldByName('PEVI_VL_TOTAL').AsCurrency;
    qryItens.Next;
  end;
end;

// ---------------------------------------------------------------------------
// Cliente
// ---------------------------------------------------------------------------

procedure TFrmPDV.AtualizarInfoCliente;
begin
  lblClienteNome.Caption := Format('%d - %s', [FCodigoCliente, FNomeCliente]);
end;

procedure TFrmPDV.btnIdentificarClienteClick(Sender: TObject);
begin
  // Abrir lookup de cliente do projeto (form/frame ja existente)
  // Apos selecao, atribuir FCodigoCliente e FNomeCliente
  // e chamar AtualizarInfoCliente
  ShowMessage('Abrir lookup de cliente aqui (integrar com form ja existente no projeto)');
end;

// ---------------------------------------------------------------------------
// Acoes
// ---------------------------------------------------------------------------

procedure TFrmPDV.btnExcluirItemClick(Sender: TObject);
var
  PeviID: Integer;
begin
  if grdItensView.Controller.FocusedRecord = nil then Exit;

  if MessageDlg('Excluir o item selecionado?',
    mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;

  PeviID := grdItensView.Controller.FocusedRecord.Values[0]; // PEVI_ID

  with TFDQuery.Create(nil) do
  try
    Connection := DMPedidoVena.fdtrnsPedidoVenda;
    SQL.Text   := 'DELETE FROM tb_pedido_venda_item WHERE PEVI_ID = :pID';
    ParamByName('pID').AsInteger := PeviID;
    ExecSQL;
  finally
    Free;
  end;

  CarregarItens;
  edtCodigoBarras.SetFocus;
end;

procedure TFrmPDV.btnDescontoClick(Sender: TObject);
begin
  // Abrir form de desconto do projeto
  ShowMessage('Abrir form de desconto aqui');
end;

procedure TFrmPDV.btnAcrescimoClick(Sender: TObject);
begin
  // Abrir form de acrescimo do projeto
  ShowMessage('Abrir form de acrescimo aqui');
end;

procedure TFrmPDV.btnSangriaClick(Sender: TObject);
begin
  // Abrir form de sangria do projeto
  ShowMessage('Abrir form de sangria aqui');
end;

// ---------------------------------------------------------------------------
// Abrir tela de pagamento (END)
// Sobrescrever WM_KEYDOWN no form para capturar VK_END
// ---------------------------------------------------------------------------

procedure TFrmPDV.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_END then
  begin
    Key := 0;
    if (not qryItens.Active) or qryItens.IsEmpty then
    begin
      ShowMessage('Nenhum item na venda.');
      Exit;
    end;

    with TFrmPagamento.Create(nil) do
    try
      NumVenda    := FNumVenda;
      TotalVenda  := Self.TotalVenda;
      if ShowModal = mrOk then
      begin
        // Pagamento confirmado: encerrar venda, reabrir novo PDV
        CarregarItens;
        ExibirLogoAJSolutions;
        edtCodigoBarras.SetFocus;
      end;
    finally
      Free;
    end;
  end;
end;

end.
