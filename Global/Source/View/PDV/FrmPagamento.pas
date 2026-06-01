unit FrmPagamento;

interface

uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Variants, System.Classes, System.Generics.Collections,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.Buttons, Vcl.ComCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGraphics, cxControls, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxGrid, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridLevel,
  Data.DB,
  DMPedidoVena, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters,
  dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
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
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxClasses;

type
  // Record para cada forma de pagamento adicionada pelo operador
  TItemPagamento = record
    FpgID          : Integer;
    Descricao      : string;
    TpagNFe        : string;     // ex: '01', '17', '03'
    PermiteTroco   : Boolean;
    NFCeExpresso   : Boolean;
    TemParcelas    : Boolean;
    ValorRecebido  : Currency;
    Parcelas       : Integer;
    AcrescDesc     : Currency;   // calculado pelo % da forma
    ValorTotal     : Currency;
  end;

  TFrmPagamento = class(TForm)
    // --- Painel principal ---
    pnlMain: TPanel;

    // --- Cabecalho ---
    pnlHeader: TPanel;
    lblTitulo: TLabel;
    lblVendaNum: TLabel;
    lblNFCeExpresso: TLabel;
    lblOperador: TLabel;

    // --- Painel esquerdo ---
    pnlEsquerdo: TPanel;

    // Formas de pagamento (grid dinamico de botoes)
    pnlFormasLabel: TPanel;
    lblFormasLabel: TLabel;
    pnlFormas: TFlowPanel;  // botoes gerados dinamicamente

    // Grid de pagamentos informados
    pnlPagLabel: TPanel;
    lblPagLabel: TLabel;
    grdPagamentos: TcxGrid;
    grdPagView: TcxGridTableView;
    grdPagLevel: TcxGridLevel;
    colPagForma: TcxGridColumn;
    colPagTpag: TcxGridColumn;
    colPagVlRecebido: TcxGridColumn;
    colPagAcrescDesc: TcxGridColumn;
    colPagParcelas: TcxGridColumn;
    colPagTotal: TcxGridColumn;
    colPagAcao: TcxGridColumn;

    // Conferencia de troco
    pnlTrocoArea: TPanel;
    lblTrocoTitulo: TLabel;
    pnlTrocoDados: TPanel;
    lblTotalVendaLabel: TLabel;
    lblTotalVendaValor: TLabel;
    lblRecebidoLabel: TLabel;
    lblRecebidoValor: TLabel;
    lblTrocoLabel: TLabel;
    lblTrocoValor: TLabel;
    lblNFCeHint: TLabel;

    // --- Painel direito ---
    pnlDireito: TPanel;

    // Resumo de itens
    pnlResumoLabel: TPanel;
    lblResumoLabel: TLabel;
    lstItens: TListBox;

    // Totalizadores
    pnlTotais: TPanel;
    lblSubtotalLabel: TLabel;
    lblSubtotalValor: TLabel;
    lblDescontoLabel: TLabel;
    lblDescontoValor: TLabel;
    lblAcrescimoLabel: TLabel;
    lblAcrescimoValor: TLabel;
    pnlTotalDestaque: TPanel;
    lblTotalLabel: TLabel;
    lblTotalValor: TLabel;
    lblPagoLabel: TLabel;
    lblPagoValor: TLabel;
    lblFaltaTrocoLabel: TLabel;
    lblFaltaTrocoValor: TLabel;

    // Botoes
    pnlBotoes: TPanel;
    btnConfirmar: TButton;
    btnVoltar: TButton;

    // Datasets
    qryFormas  : TFDQuery;
    qryItens   : TFDQuery;
    qryGravaPag: TFDQuery;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnVoltarClick(Sender: TObject);

  private
    FNumVenda   : Integer;
    FTotalVenda : Currency;
    FPagamentos : TList<TItemPagamento>;

    procedure CarregarFormasPagamento;
    procedure CarregarItensResumo;
    procedure OnFormaClick(Sender: TObject);
    procedure AdicionarFormaPagamento(const aFpgID: Integer);
    procedure RemoverPagamento(const aIndex: Integer);
    procedure AtualizarGridPagamentos;
    procedure RecalcularTotais;
    procedure AtualizarTroco;
    procedure GravarPagamentos;
    procedure EmitirNFCeSeNecessario;
    function  SomaPagamentos: Currency;
    function  Troco: Currency;
    function  TemFormaTroco: Boolean;
    procedure ConfigurarGrid;

  public
    property NumVenda   : Integer  read FNumVenda   write FNumVenda;
    property TotalVenda : Currency read FTotalVenda write FTotalVenda;
  end;

var
  FrmPagamento: TFrmPagamento;

implementation

{$R *.dfm}

// ---------------------------------------------------------------------------
// Inicializacao
// ---------------------------------------------------------------------------

procedure TFrmPagamento.FormCreate(Sender: TObject);
begin
  FPagamentos := TList<TItemPagamento>.Create;

  qryFormas.Connection   := DMPedidoVena.fdtrnsPedidoVenda;
  qryItens.Connection    := DMPedidoVena.fdtrnsPedidoVenda;
  qryGravaPag.Connection := DMPedidoVena.fdtrnsPedidoVenda;

  ConfigurarGrid;

  pnlTrocoArea.Visible := False;
  btnConfirmar.Enabled := False;
end;

procedure TFrmPagamento.FormDestroy(Sender: TObject);
begin
  FPagamentos.Free;
end;

procedure TFrmPagamento.FormShow(Sender: TObject);
begin
  lblVendaNum.Caption := 'Venda #' + IntToStr(FNumVenda);
  lblTotalVendaValor.Caption := FormatCurr('R$ #,##0.00', FTotalVenda);
  lblTotalValor.Caption      := FormatCurr('R$ #,##0.00', FTotalVenda);

  CarregarFormasPagamento;
  CarregarItensResumo;
  RecalcularTotais;
end;

// ---------------------------------------------------------------------------
// Configuracao do cxGrid de pagamentos
// ---------------------------------------------------------------------------

procedure TFrmPagamento.ConfigurarGrid;
begin
  with grdPagView do
  begin
    OptionsView.ShowColumnHeaders    := True;
    OptionsView.ColumnAutoWidth      := False;
    OptionsSelection.MultiSelect     := False;
    OptionsData.Editing              := False;
    OptionsCustomize.ColumnFiltering := False;
  end;

  colPagForma.Caption         := 'Forma';
  colPagForma.Width           := 130;

  colPagTpag.Caption          := 'tPag NF-e';
  colPagTpag.Width            := 90;

  colPagVlRecebido.Caption    := 'Vl. Recebido';
  colPagVlRecebido.Width      := 95;
  colPagVlRecebido.HeaderAlignmentHorz := taRightJustify;

  colPagAcrescDesc.Caption    := 'Acr./Desc.';
  colPagAcrescDesc.Width      := 80;
  colPagAcrescDesc.HeaderAlignmentHorz := taRightJustify;

  colPagParcelas.Caption      := 'Parcelas';
  colPagParcelas.Width        := 65;
  colPagParcelas.HeaderAlignmentHorz := taRightJustify;

  colPagTotal.Caption         := 'Total';
  colPagTotal.Width           := 85;
  colPagTotal.HeaderAlignmentHorz := taRightJustify;

  colPagAcao.Caption          := '';
  colPagAcao.Width            := 30;
end;

// ---------------------------------------------------------------------------
// Carregamento das formas de pagamento do banco
// ---------------------------------------------------------------------------

procedure TFrmPagamento.CarregarFormasPagamento;
var
  btn: TSpeedButton;
  Img: TPicture;
  BlobStream: TStream;
begin
  // Limpar botoes anteriores
  pnlFormas.DestroyComponents;

  qryFormas.Close;
  qryFormas.SQL.Text :=
    'SELECT FPG_ID, FPG_DESCRICAO, FPG_TPAG_NFE, FPG_IMAGEM, ' +
    '       FPG_PERMITE_TROCO, FPG_NFCE_EXPRESSO, FPG_TEM_PARCELAS, ' +
    '       FPG_PERC_ACRESCIMO, FPG_ORDEM_NFCE ' +
    'FROM FORMA_PAGTO ' +
    'WHERE FPG_STATUS = ''ATIVO'' ' +
    'ORDER BY FPG_ORDEM_NFCE';
  qryFormas.Open;

  while not qryFormas.Eof do
  begin
    btn := TSpeedButton.Create(pnlFormas);
    btn.Parent  := pnlFormas;
    btn.Width   := 90;
    btn.Height  := 72;
    btn.Caption := qryFormas.FieldByName('FPG_DESCRICAO').AsString;
    btn.Tag     := qryFormas.FieldByName('FPG_ID').AsInteger;
    btn.OnClick := OnFormaClick;
    btn.Flat    := False;
    btn.Font.Size := 9;

    // Carregar imagem BLOB do cadastro de forma de pagamento
    if not qryFormas.FieldByName('FPG_IMAGEM').IsNull then
    begin
      try
        BlobStream := qryFormas.CreateBlobStream(
          qryFormas.FieldByName('FPG_IMAGEM'), bmRead);
        try
          Img := TPicture.Create;
          try
            Img.LoadFromStream(BlobStream);
            btn.Glyph.Assign(Img.Graphic);
          finally
            Img.Free;
          end;
        finally
          BlobStream.Free;
        end;
      except
        // Se falhar carregar imagem, manter so o texto
      end;
    end;

    qryFormas.Next;
  end;
end;

// ---------------------------------------------------------------------------
// Clique em forma de pagamento
// ---------------------------------------------------------------------------

procedure TFrmPagamento.OnFormaClick(Sender: TObject);
begin
  AdicionarFormaPagamento((Sender as TSpeedButton).Tag);
end;

procedure TFrmPagamento.AdicionarFormaPagamento(const aFpgID: Integer);
var
  Item      : TItemPagamento;
  Saldo     : Currency;
  qry       : TFDQuery;
begin
  // Verificar se forma ja foi adicionada
  for var P in FPagamentos do
    if P.FpgID = aFpgID then Exit;

  qry := TFDQuery.Create(nil);
  try
    qry.Connection := DMPedidoVena.fdtrnsPedidoVenda;
    qry.SQL.Text :=
      'SELECT FPG_ID, FPG_DESCRICAO, FPG_TPAG_NFE, ' +
      '       FPG_PERMITE_TROCO, FPG_NFCE_EXPRESSO, FPG_TEM_PARCELAS, ' +
      '       FPG_PERC_ACRESCIMO ' +
      'FROM FORMA_PAGTO WHERE FPG_ID = :pID';
    qry.ParamByName('pID').AsInteger := aFpgID;
    qry.Open;

    if qry.IsEmpty then Exit;

    // Saldo restante vira valor padrao da forma
    Saldo := FTotalVenda - SomaPagamentos;
    if Saldo < 0 then Saldo := 0;

    Item.FpgID         := aFpgID;
    Item.Descricao     := qry.FieldByName('FPG_DESCRICAO').AsString;
    Item.TpagNFe       := qry.FieldByName('FPG_TPAG_NFE').AsString;
    Item.PermiteTroco  := qry.FieldByName('FPG_PERMITE_TROCO').AsString = 'S';
    Item.NFCeExpresso  := qry.FieldByName('FPG_NFCE_EXPRESSO').AsString = 'S';
    Item.TemParcelas   := qry.FieldByName('FPG_TEM_PARCELAS').AsString  = 'S';
    Item.ValorRecebido := Saldo;
    Item.Parcelas      := 1;
    Item.AcrescDesc    := 0;
    Item.ValorTotal    := Saldo;

    FPagamentos.Add(Item);

  finally
    qry.Free;
  end;

  AtualizarGridPagamentos;
  RecalcularTotais;
end;

procedure TFrmPagamento.RemoverPagamento(const aIndex: Integer);
begin
  if (aIndex >= 0) and (aIndex < FPagamentos.Count) then
  begin
    FPagamentos.Delete(aIndex);
    AtualizarGridPagamentos;
    RecalcularTotais;
  end;
end;

// ---------------------------------------------------------------------------
// Grid de pagamentos - renderizacao manual via StringGrid ou cxGrid virtual
// Aqui usamos abordagem simples com StringGrid para nao depender de dataset
// ---------------------------------------------------------------------------

procedure TFrmPagamento.AtualizarGridPagamentos;
var
  i: Integer;
  P: TItemPagamento;
begin
  // Usar dataset em memoria para vincular ao cxGrid
  // Alternativamente usar TcxGridTableView com DataController virtual

  // Implementacao sugerida: TFDMemTable com campos definidos
  // vinculado ao grdPagView via DataSource
  // Adriano: adaptar conforme padrao ja usado no projeto para grids virtuais

  // Placeholder - popular via DataController do cxGrid:
  grdPagView.DataController.RecordCount := FPagamentos.Count;
  for i := 0 to FPagamentos.Count - 1 do
  begin
    P := FPagamentos[i];
    grdPagView.DataController.SetValue(i, colPagForma.Index,      P.Descricao);
    grdPagView.DataController.SetValue(i, colPagTpag.Index,       P.TpagNFe);
    grdPagView.DataController.SetValue(i, colPagVlRecebido.Index, FormatCurr('R$ #,##0.00', P.ValorRecebido));
    grdPagView.DataController.SetValue(i, colPagAcrescDesc.Index, FormatCurr('R$ #,##0.00', P.AcrescDesc));
    grdPagView.DataController.SetValue(i, colPagParcelas.Index,   IntToStr(P.Parcelas) + 'x');
    grdPagView.DataController.SetValue(i, colPagTotal.Index,      FormatCurr('R$ #,##0.00', P.ValorTotal));
    grdPagView.DataController.SetValue(i, colPagAcao.Index,       'X');
  end;
end;

// ---------------------------------------------------------------------------
// Calculo de totais e troco
// ---------------------------------------------------------------------------

function TFrmPagamento.SomaPagamentos: Currency;
begin
  Result := 0;
  for var P in FPagamentos do
    Result := Result + P.ValorRecebido;
end;

function TFrmPagamento.Troco: Currency;
begin
  Result := SomaPagamentos - FTotalVenda;
end;

function TFrmPagamento.TemFormaTroco: Boolean;
begin
  Result := False;
  for var P in FPagamentos do
    if P.PermiteTroco then
    begin
      Result := True;
      Exit;
    end;
end;

procedure TFrmPagamento.RecalcularTotais;
var
  Pago  : Currency;
  TrocoV: Currency;
  Falta : Currency;
begin
  Pago   := SomaPagamentos;
  TrocoV := Troco;
  Falta  := FTotalVenda - Pago;

  lblPagoValor.Caption := FormatCurr('R$ #,##0.00', Pago);

  if TrocoV >= 0 then
  begin
    lblFaltaTrocoLabel.Caption    := 'Troco';
    lblFaltaTrocoValor.Caption    := FormatCurr('R$ #,##0.00', TrocoV);
    lblFaltaTrocoValor.Font.Color := $75751D;  // verde
  end
  else
  begin
    lblFaltaTrocoLabel.Caption    := 'Falta';
    lblFaltaTrocoValor.Caption    := FormatCurr('R$ #,##0.00', Falta);
    lblFaltaTrocoValor.Font.Color := $2D2DA3;  // vermelho
  end;

  AtualizarTroco;

  // Habilitar confirmar somente se pago >= total
  btnConfirmar.Enabled := (Pago >= FTotalVenda - 0.005);
end;

procedure TFrmPagamento.AtualizarTroco;
begin
  pnlTrocoArea.Visible := TemFormaTroco;

  if pnlTrocoArea.Visible then
  begin
    lblRecebidoValor.Caption := FormatCurr('R$ #,##0.00', SomaPagamentos);

    if Troco >= 0 then
    begin
      lblTrocoValor.Caption    := FormatCurr('R$ #,##0.00', Troco);
      lblTrocoValor.Font.Color := $75751D;  // verde
    end
    else
    begin
      lblTrocoValor.Caption    := '-- R$ ' + FormatCurr('#,##0.00', Abs(Troco));
      lblTrocoValor.Font.Color := $2D2DA3;  // vermelho
    end;
  end;
end;

// ---------------------------------------------------------------------------
// Resumo dos itens no painel direito
// ---------------------------------------------------------------------------

procedure TFrmPagamento.CarregarItensResumo;
var
  Subtotal    : Currency;
  TotDesconto : Currency;
  TotAcrescimo: Currency;
begin
  lstItens.Clear;
  Subtotal     := 0;
  TotDesconto  := 0;
  TotAcrescimo := 0;

  qryItens.Close;
  qryItens.SQL.Text :=
    'SELECT P.PRD_DESCRICAO, ' +
    '       PEVI.PEVI_QUANTIDADE, ' +
    '       P.PRD_UNIDADE, ' +
    '       PEVI.PEVI_VL_TOTAL, ' +
    '       PEVI.PEVI_VL_DESCONTO, ' +
    '       PEVI.PEVI_VL_ACRESCIMO, ' +
    '       PEVI.PEVI_VL_UNITARIO ' +
    'FROM tb_pedido_venda_item PEVI ' +
    'INNER JOIN tb_produtos P ON P.PRD_ID = PEVI.PEVI_COD_PRODUTO ' +
    'WHERE PEVI.PEVI_PEDIDO_ID = :pID ' +
    'ORDER BY PEVI.PEVI_SEQ';
  qryItens.ParamByName('pID').AsInteger := FNumVenda;
  qryItens.Open;

  while not qryItens.Eof do
  begin
    lstItens.Items.Add(
      Format('%s  %sx%s  %s',
        [ qryItens.FieldByName('PRD_DESCRICAO').AsString,
          FormatFloat('#,##0.###', qryItens.FieldByName('PEVI_QUANTIDADE').AsFloat),
          qryItens.FieldByName('PRD_UNIDADE').AsString,
          FormatCurr('R$ #,##0.00', qryItens.FieldByName('PEVI_VL_TOTAL').AsCurrency)
        ]));

    Subtotal     := Subtotal
                  + qryItens.FieldByName('PEVI_VL_UNITARIO').AsCurrency
                  * qryItens.FieldByName('PEVI_QUANTIDADE').AsFloat;
    TotDesconto  := TotDesconto  + qryItens.FieldByName('PEVI_VL_DESCONTO').AsCurrency;
    TotAcrescimo := TotAcrescimo + qryItens.FieldByName('PEVI_VL_ACRESCIMO').AsCurrency;

    qryItens.Next;
  end;

  lblSubtotalValor.Caption  := FormatCurr('R$ #,##0.00', Subtotal);
  lblDescontoValor.Caption  := FormatCurr('R$ #,##0.00', TotDesconto);
  lblAcrescimoValor.Caption := FormatCurr('R$ #,##0.00', TotAcrescimo);

  lblDescontoLabel.Visible  := TotDesconto  > 0;
  lblDescontoValor.Visible  := TotDesconto  > 0;
  lblAcrescimoLabel.Visible := TotAcrescimo > 0;
  lblAcrescimoValor.Visible := TotAcrescimo > 0;
end;

// ---------------------------------------------------------------------------
// Confirmar pagamento
// ---------------------------------------------------------------------------

procedure TFrmPagamento.btnConfirmarClick(Sender: TObject);
begin
  if FPagamentos.Count = 0 then
  begin
    ShowMessage('Informe ao menos uma forma de pagamento.');
    Exit;
  end;

  if SomaPagamentos < FTotalVenda - 0.005 then
  begin
    ShowMessage('Valor pago insuficiente.');
    Exit;
  end;

  try
    GravarPagamentos;
    EmitirNFCeSeNecessario;
    ModalResult := mrOk;
  except
    on E: Exception do
      ShowMessage('Erro ao confirmar pagamento: ' + E.Message);
  end;
end;

procedure TFrmPagamento.GravarPagamentos;
var
  P: TItemPagamento;
begin
  // Gravar cada forma de pagamento na tabela do projeto
  // Adriano: ajustar nome da tabela de pagamentos da venda
  for P in FPagamentos do
  begin
    qryGravaPag.Close;
    qryGravaPag.SQL.Text :=
      'INSERT INTO tb_pedido_venda_pagto ' +
      '  (PVPG_PEDIDO_ID, PVPG_FPG_ID, PVPG_TPAG_NFE, ' +
      '   PVPG_VL_RECEBIDO, PVPG_VL_TROCO, PVPG_PARCELAS) ' +
      'VALUES ' +
      '  (:pPedido, :pFpg, :pTpag, :pVlRec, :pTroco, :pParcelas)';
    qryGravaPag.ParamByName('pPedido').AsInteger   := FNumVenda;
    qryGravaPag.ParamByName('pFpg').AsInteger      := P.FpgID;
    qryGravaPag.ParamByName('pTpag').AsString      := P.TpagNFe;
    qryGravaPag.ParamByName('pVlRec').AsCurrency   := P.ValorRecebido;
    // vTroco: somente para formas que permitem troco (NT 2016.002)
    if P.PermiteTroco then
      qryGravaPag.ParamByName('pTroco').AsCurrency := Max(0, Troco)
    else
      qryGravaPag.ParamByName('pTroco').AsCurrency := 0;
    qryGravaPag.ParamByName('pParcelas').AsInteger := P.Parcelas;
    qryGravaPag.ExecSQL;
  end;
end;

procedure TFrmPagamento.EmitirNFCeSeNecessario;
var
  NFCeExpresso: Boolean;
begin
  // Verificar se alguma forma tem NFC-e Expresso ativo
  NFCeExpresso := False;
  for var P in FPagamentos do
    if P.NFCeExpresso then
    begin
      NFCeExpresso := True;
      Break;
    end;

  if NFCeExpresso then
  begin
    // Disparar emissao ACBr diretamente
    // Adriano: substituir pela chamada real ao componente ACBr do projeto
    // Exemplo:
    //   ACBrNFCe1.Notas.Clear;
    //   ACBrNFCe1.Notas.LoadFromFile(PathXML);
    //   ACBrNFCe1.EnviarNota;
    ShowMessage('NFC-e Expresso: disparar emissao ACBr aqui.');
  end
  else
  begin
    if MessageDlg('Deseja emitir a NFC-e?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      // Adriano: mesma chamada ACBr acima
      ShowMessage('Emitir NFC-e ACBr aqui.');
    end;
  end;
end;

procedure TFrmPagamento.btnVoltarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.
