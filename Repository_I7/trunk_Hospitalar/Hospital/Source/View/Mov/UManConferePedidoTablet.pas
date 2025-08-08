unit UManConferePedidoTablet;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, JvDBControls, Vcl.Mask,
  JvExMask, JvToolEdit, cxTextEdit, dxGDIPlusClasses, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, cxCurrencyEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, UClassGlobal, UClassRecepcaoPedido, UDMRecepcaoPedido, cxImageComboBox,
  Vcl.ImgList, UClassCliente, Vcl.DBCtrls, UManConferePedidoTabletFinalizar, UntPesquisar,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxCore, cxDateUtils, cxCalendar;

type
  TFrmManConferePedidoTablet = class(TFrmManPadrao)
    pnlCodBarras: TPanel;
    lblX: TLabel;
    edtCodBarras: TEdit;
    edtQtd: TcxTextEdit;
    pnlCabecalho: TPanel;
    grpDadosPedido: TGroupBox;
    lbl9: TLabel;
    dbedtRECP_ID: TJvDBComboEdit;
    cxstylCor4: TcxStyle;
    grpItensPedido: TGroupBox;
    grpItensEnviados: TGroupBox;
    cxgrd1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItensDBTableView1: TcxGridDBTableView;
    cxgrdbclmnItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdlvlItensLevel1: TcxGridLevel;
    lbl2: TLabel;
    edtCliRazao: TcxTextEdit;
    lbl3: TLabel;
    cxgrdbclmnItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn;
    pnlTotais: TPanel;
    lbl15: TLabel;
    lbl5: TLabel;
    dbedtFC_TOTAL_CONFERIDO: TcxDBCurrencyEdit;
    dbedtPDC_VALOR_TOTAL: TcxDBCurrencyEdit;
    btnExcluirItemSel: TBitBtn;
    lblMensagem: TLabel;
    dbcbbRECP_VENDEDOR: TcxDBLookupComboBox;
    btnDadosFinalizar: TBitBtn;
    cxstyl1: TcxStyle;
    cxstyl2: TcxStyle;
    btnEstornaPedido: TBitBtn;
    gridItensDBTableView1cxgrdbtblvw1REPI_PRODUTO: TcxGridDBColumn;
    gridItensDBTableView1cxgrdbtblvw1PRD_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1cxgrdbtblvw1REPI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1cxgrdbtblvw1REPI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1cxgrdbtblvw1REPI_QTDE_VENDIDA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCodBarrasEnter(Sender: TObject);
    procedure edtCodBarrasExit(Sender: TObject);
    procedure edtCodBarrasKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodBarrasKeyPress(Sender: TObject; var Key: Char);
    procedure btnFiltraItemClick(Sender: TObject);

    procedure cxgrdbtblvw1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnDadosFinalizarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnEstornaPedidoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnExcluirItemSelClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(Situacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarConsulta;
    procedure RegistraProduto(pIdProduto : Integer; pCodBarras : string);
    procedure CarregarDadosCliente;

  var
    pAberturaSenha, pAberturaConsulta, pAberturaRec : TParametro;


  public
    { Public declarations }
  end;

var
  FrmManConferePedidoTablet: TFrmManConferePedidoTablet;

implementation

{$R *.dfm}

uses UDMConferePedidoTablet, UDMVendedor, UClassConferePedidoTablet, UCadConsultaConferenciaPedidoTablet, UClassProduto,
  UDMProduto,UClassRegistroUtilizado, UMovConfPedTabletCancelaItem, UConsultaGrade, UClassVendedor, UManQtdeConferencia;

procedure TFrmManConferePedidoTablet.AjustarControlesTela(Situacao: string);
begin
  if Situacao = 'SHOW' then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pnlDados.Enabled := True;
    tsDadosPrincipais.TabVisible := False;
    tsDadosPrincipais.Visible   := True;
    pnlDadosPrincipais.Enabled  := True;
    pnlCodBarras.Visible        := (Acao = 'A') or (Acao = 'I') or (Acao = 'S');
    btnConfirmar.Enabled        := (Acao <> 'I');
    btnEstornaPedido.Enabled    := (Acao = 'A') or (Acao = 'I') or (Acao = 'S') ;

    //botões em segundo plano
    btnExcluirItemSel.Enabled   := (Acao = 'A') or (Acao = 'I') or (Acao = 'S');
    btnExcluirItemSel.Visible   := (Acao = 'A') or (Acao = 'V') or (Acao = 'S');

    if (Acao = 'I') or (Acao = 'A') or (Acao = 'S') then
    begin
      lblMensagem.Caption := 'Conferência em andamento - Aguardando itens.';
      edtQtd.Text := '1,000';
      if (Acao = 'I') then
      begin
        grpDadosPedido.Enabled := True;
        dbcbbRECP_VENDEDOR.setfocus;
      end
      else
      begin
        grpDadosPedido.Enabled := False;
        edtCodBarras.setfocus;
      end;
    end;

    if (Acao = 'V') then
      lblMensagem.Caption := 'Visualização de Conferência! Aterações não permitidas!';

    if (Acao = 'E') then
      lblMensagem.Caption := 'Atenção! Conferência em modo de exclusão!';

    if (Acao = 'C') then
      lblMensagem.Caption := 'Atenção! Conferência em modo de cancelamento!';

    CarregarDadosCliente;
  end;

  if Situacao = 'ITEM VENDIDO' then
  begin
    edtQtd.Text := '1,000';
    lblMensagem.Caption := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMPRD_DESCRICAO.AsString;
    grpDadosPedido.Enabled := False;
  end;

  if Situacao = 'NAO CADASTRADO' then
  begin
    edtQtd.Text := '1,000';
    edtCodBarras.Clear;
    lblMensagem.Caption := 'Conferência em andamento - Aguardando itens.';
  end;

  if (Situacao = 'LIMPA FILTRO') or (Situacao = 'CANCELADO') then
  begin
    edtQtd.Text := '1,000';
    edtCodBarras.Enabled := True;
    edtCodBarras.Clear;
    btnConfirmar.Enabled := True;
    btnFechar.Enabled := True;

    if (Situacao = 'CANCELADO') then
      lblMensagem.Caption := 'Item cancelado com sucesso! Aguardando itens!'
    else
      lblMensagem.Caption := 'Filtro removido! Aguardando itens!';
    if (Acao = 'A') or (Acao = 'I') or (Acao = 'S') then
    begin
      edtCodBarras.SetFocus;
      btnEstornaPedido.Enabled := True;
    end
  end;

  if Situacao = 'CONF ITENS' then
  begin
    pnlDadosPrincipais.Enabled := False;
  end;

  if Situacao = 'VENDA GRAVADA' then
  begin
    lblMensagem.Caption := 'Conferência gravada com sucesso! Dirija-se ao faturamento.';
  end;

  if Situacao = 'AGD ITENS' then
  begin
    edtCodBarras.SetFocus;
    btnConfirmar.Enabled        := (Acao = 'A') or (Acao = 'I') or (Acao = 'S');
    btnCancelar.Visible         := (Acao = 'E') or (Acao = 'I');
    btnEstornaPedido.Enabled    := (Acao = 'A') or (Acao = 'I') or (Acao = 'S');

    //botões em segundo plano
    btnExcluirItemSel.Visible   := (Acao = 'A') or (Acao = 'I');
  end;
end;

procedure TFrmManConferePedidoTablet.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
//    if ((DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_CONFERENTE.AsInteger <= 0) or
//       (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_EMBALADOR.AsInteger <= 0))
//    then
//    begin
//      MessageDlg('É obrigatório informar Conferente e Embalador na conferência!',  mtInformation, [mbOK], 0);
//      btnDadosFinalizarClick(self);
//      Exit;
//    end;

    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'S')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    UClassRecepcaoPedido.FinalizarCadastro('CON', Acao);

//    AjustarControlesTela('VENDA GRAVADA');

//    if ((Acao = 'A') or (Acao = 'I')) and (MessageDlg('Deseja imprimir a Venda?',  mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
//    begin
//      try
//        UClassPedidoVenda.ImprimirPedido(0, ParametroAbertura.pInteger01, ParametroAbertura.pInteger01);
//      except
//        raise Exception.Create('Falha na impressão! Verifique impressora!');
//      end;
//    end;

    //Método atualiza status.
    Self.Close;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.btnDadosFinalizarClick(Sender: TObject);
begin
  inherited;
  frmManConferePedidoTabletFinalizar := TfrmManConferePedidoTabletFinalizar.Create(Self, Acao, ParametroAbertura);
  try
    frmManConferePedidoTabletFinalizar.ShowModal;
  finally
    frmManConferePedidoTabletFinalizar.Release;
  end;
end;

procedure TFrmManConferePedidoTablet.btnEstornaPedidoClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I') or (Acao = 'S')) and (MessageDlg('ATENÇÃO: A CONFERÊNCIA SERÁ CANCELADA E O PEDIDO SERÁ ESTORNARDO!' + #13#13 + 'Deseja cancelar a conferência?', mtConfirmation, mbYesNo, 0) = mrYes)) then
    begin
      if not(MessageDlg('ATENÇÃO: A VENDA SERÁ CANCELADA.!' + #13#13 + 'TEM CERTEZA QUE DESEJA CANCELAR A VENDA?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        edtCodBarras.SetFocus;
        Exit;
      end;
    end
    else
    begin
      edtCodBarras.SetFocus;
      Exit;
    end;

    // Voltar qtde Atendida do pedido recepcao
    UClassRecepcaoPedido.EstornaPedido(DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger,
                                       DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger,
                                       DMConferePedidoTablet.fdtransConferePedidoTablet);

//    // Excluir estoque pedido
//    UClassProduto.ExcluirMovimentacaoEstoque('PEDIDO DE VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMConferePedidoTablet.fdtransConferePedidoTablet);

    UClassRecepcaoPedido.FinalizarCadastro('CAN', Acao); //Finaliza a abertura da venda na recepção

    podeFechar := True;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.btnExcluirItemSelClick(Sender: TObject);
begin
  inherited;
  frmManQtdeConferencia := TfrmManQtdeConferencia.Create(Self, Acao, ParametroAbertura);
  try
    frmManQtdeConferencia.ShowModal;
  finally
    frmManQtdeConferencia.Release;
  end;
end;

procedure TFrmManConferePedidoTablet.btnFiltraItemClick(Sender: TObject);
begin
  inherited;
//  frmPDVFiltraItem := TfrmPDVFiltraItem.Create(nil);
//  if (frmPDVFiltraItem.ShowModal = mrOk) then
//  begin
//    AjustarControlesTela('FILTRA ITEM');
//  end
//  else
//  begin
//    btnLimparFiltro.Click;
//  end;
end;


procedure TFrmManConferePedidoTablet.CarregarConsulta;
begin
  frmConsultaConferenciaPedidoTablet := TfrmConsultaConferenciaPedidoTablet.Create(nil);
  try
    if (frmConsultaConferenciaPedidoTablet.ShowModal = mrOk) then
      RegistraProduto(DMRecepcaoPedido.fdqryPESQUISA_PEDIDO_ITEMREPI_PRODUTO.AsInteger, EmptyStr);
  finally
    UClassRecepcaoPedido.FecharQueryPesquisaItensPedido;
    frmConsultaConferenciaPedidoTablet.Release;
  end;
end;

procedure TFrmManConferePedidoTablet.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtRECP_ID.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_CLIENTE.AsInteger);
  try
    edtCliRazao.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'S') then
    begin
      if (vCliente.CliId = 0) then
        raise Exception.Create('Cliente informado no Pedido não Existe');

      if (vCliente.CliStatus = 'I') then
        raise Exception.Create('Cliente INATIVO não pode ser informado na Nota Fiscal.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManConferePedidoTablet.cxgrdbtblvw1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (AViewInfo.GridRecord.Values[3] > 0) and (AViewInfo.GridRecord.Values[3] < AViewInfo.GridRecord.Values[2]) then
  begin
    ACanvas.Canvas.Font.Color := clRed;
  end;
end;

procedure TFrmManConferePedidoTablet.edtCodBarrasEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := False;
end;

procedure TFrmManConferePedidoTablet.edtCodBarrasExit(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManConferePedidoTablet.edtCodBarrasKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  cBarras : string;
begin
  inherited;
  try
    if (key = VK_DOWN) and (edtCodBarras.Text = EmptyStr) then
      cxgrdItens.SetFocus
    else
    if (key = VK_RETURN) and (edtCodBarras.Text = EmptyStr) then
      CarregarConsulta
    else
    if (edtCodBarras.Text <> EmptyStr) then
    begin
      if (key = VK_RETURN) then
      begin
        cBarras := edtCodBarras.Text;
        RegistraProduto(0, cBarras);
        cBarras := EmptyStr;
        edtCodBarras.Clear;
      end;
    end
    else
    if (key = VK_ESCAPE) and (edtCodBarras.Text <> EmptyStr) then
    begin
      edtQtd.Text := '1,000';
      edtCodBarras.Clear;
    end
    else
    if (key = VK_ESCAPE) then
      edtQtd.Text := '1,000';
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.edtCodBarrasKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (Key = #42) then
  begin
    key := #0;
    edtQtd.Text := FormatFloat('0.000', StrToFloat(edtCodBarras.Text));
    edtCodBarras.Clear;
    edtCodBarras.SetFocus;
  end
  else
  if (Key <> #44) and not(TGlobal.GetInstance.VerificarCaracterNumerais(key)) then
    key := #0
  else
  if (Key = #39) then
    key := #0;
end;

procedure TFrmManConferePedidoTablet.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Fechar Query para Lookup Vendedor.
  UClassVendedor.FecharQueryPesquisa;
end;

procedure TFrmManConferePedidoTablet.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F10) and (btnExcluirItemSel.Visible) and (btnExcluirItemSel.Enabled) then
  begin
    btnExcluirItemSel.Click;
  end
  else
  if (Key = VK_F4) and (btnDadosFinalizar.Visible) and (btnDadosFinalizar.Enabled) then
  begin
    btnDadosFinalizar.Click;
  end
  else
  if (Key = VK_F6) and (btnEstornaPedido.Visible) and (btnEstornaPedido.Enabled) then
  begin
    btnEstornaPedido.Click;
  end;
end;

procedure TFrmManConferePedidoTablet.FormShow(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pString01 := 'S';
    UClassRecepcaoPedido.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger;
    // Abrir Query para Lookup Vendedor.
    UClassVendedor.AbrirQueryPesquisa;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.RegistraProduto(pIdProduto: Integer; pCodBarras: string);
var
  objProduto : TProduto;  {Verifica o produto no cadastro}
  objProdutoItemRecepPedido : TProdutoPedido;  {Verifica o produto no Item do Pedido de Tablet}
  Qtd_Nova : Currency;

begin
  //incluir item
  // se Pesquisa por Cod Barras
  if (not(pIdProduto > 0)) and (pCodBarras <> EmptyStr) then
    pIdProduto := UClassProduto.RetonarProdutoCodBarras(pCodBarras).PrdcProduto;

  if (pIdProduto = 0) then
    pIdProduto := StrToIntDef(pCodBarras, 0);

  objProduto := UClassProduto.RetornarDadosProdutoCompraVenda(pIdProduto);
  if (pCodBarras <> EmptyStr) then
    objProduto.PrdCodBarras := pCodBarras;
  if (objProduto.PrdID = 0) then
    raise Exception.Create('Atenção! Produto não cadastrado!')
  else
  if (objProduto.PrdStatus = 'I') then
    raise Exception.Create('Atenção! Produto Inativo!')
  else
  if (objProduto.PrdStatus = 'B') then
    raise Exception.Create('Atenção! Produto em Balanço!')
  else
  if (objProduto.PrdPrecoVenda <= 0) then
    raise Exception.Create('Atenção! Produto sem preço de venda!');

 //Localizar o item no pedido de tablet / recepção pedido:
  objProdutoItemRecepPedido := UClassRecepcaoPedido.RetornarItemPedido(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger,
                                                                       DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger,
                                                                       objProduto.PrdID);

  if (objProdutoItemRecepPedido.PrdPProduto <= 0) then
    raise Exception.Create('Atenção! Produto não se encontra no Pedido!');

  if ((StrToFloatDef(edtQtd.Text, 1.000) > objProdutoItemRecepPedido.PrdPQtdPedida)) then
    raise Exception.Create('Atenção! Informe quantidade igual ou inferior à pedida!');

  if ((StrToFloatDef(edtQtd.Text, 1.000) > (objProdutoItemRecepPedido.PrdPQtdPedida - objProdutoItemRecepPedido.PrdPQtdVendida))) then
    raise Exception.Create('Quantidade separada está em desacordo com o pedido!');

  try
    //Calculo nova quantidade para a venda.
    Qtd_Nova := objProdutoItemRecepPedido.PrdPQtdVendida + (StrToFloatDef(edtQtd.Text, 1.000));

    UClassRecepcaoPedido.AtualizaConferenciaItem(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger,
                                                 DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger,
                                                 objProdutoItemRecepPedido.PrdPProduto,
                                                 Qtd_Nova,
                                                 objProdutoItemRecepPedido.PrdPQtdPedida,
                                                 DMRecepcaoPedido.fdtrnsRecepcaoPedido,
                                                 Acao);

    if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
      DMRecepcaoPedido.fdtrnsRecepcaoPedido.CommitRetaining;

    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEM.Refresh;
    //DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Refresh;
    DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDA.Refresh;
  finally
    FreeAndNil(objProduto);
  end;

  UClassRecepcaoPedido.CalcularValorPedidoRecepcao(Acao);
  AjustarControlesTela('ITEM VENDIDO');
end;

function TFrmManConferePedidoTablet.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
