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
  Vcl.ImgList, UClassCliente, {UPDVCancelaItem, UPDVFiltrarItem,} Vcl.DBCtrls, UManConferePedidoTabletFinalizar, UntPesquisar,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray;

type
  TFrmManConferePedidoTablet = class(TFrmManPadrao)
    pnlCodBarras: TPanel;
    lblX: TLabel;
    edtCodBarras: TEdit;
    edtQtd: TcxTextEdit;
    pnlCabecalho: TPanel;
    grpDadosPedido: TGroupBox;
    lbl4: TLabel;
    lbl9: TLabel;
    dbedtPDC_DT_EMISSAO: TJvDBDateEdit;
    dbedtPDV_PEDIDO_TABLET: TJvDBComboEdit;
    grpDadosRecepcao: TGroupBox;
    lbl1: TLabel;
    lbl10: TLabel;
    dbedtPDV_DATA: TJvDBDateEdit;
    dbedtPDV_ID: TcxDBTextEdit;
    cxstylCor4: TcxStyle;
    grpItensPedido: TGroupBox;
    grpItensEnviados: TGroupBox;
    cxgrd1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItensDBTableView1: TcxGridDBTableView;
    cxgrdbclmnItensDBTableView1PDV_ITEM_PROD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PDV_ITEM_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PDV_ITEM_PROD_QTD: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PDV_ITEM_PRECO: TcxGridDBColumn;
    cxgrdlvlItensLevel1: TcxGridLevel;
    lbl2: TLabel;
    edtCliRazao: TcxTextEdit;
    lbl3: TLabel;
    cxgrdbclmnItensDBTableView1PDV_ITEM_PROD_COD_BARRAS: TcxGridDBColumn;
    pnlTotais: TPanel;
    lbl15: TLabel;
    lbl5: TLabel;
    dbedtPCR_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtPDC_VALOR_TOTAL: TcxDBCurrencyEdit;
    btnExcluirItemSel: TBitBtn;
    btnLimparFiltro: TBitBtn;
    btnExcluiCodBarras: TBitBtn;
    btnFiltraItem: TBitBtn;
    lblMensagem: TLabel;
    cxgrdbclmncxgrdbtblvw1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_QTDE_VENDIDA: TcxGridDBColumn;
    dbcbbPDV_VENDEDOR: TcxDBLookupComboBox;
    btnDadosFinalizar: TBitBtn;
    cxstyl1: TcxStyle;
    cxstyl2: TcxStyle;
    btnEstornaPedido: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPDV_PEDIDO_TABLETExit(Sender: TObject);
    procedure edtCodBarrasEnter(Sender: TObject);
    procedure edtCodBarrasExit(Sender: TObject);
    procedure edtCodBarrasKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodBarrasKeyPress(Sender: TObject; var Key: Char);
    procedure btnExcluiCodBarrasClick(Sender: TObject);
    procedure btnExcluirItemSelClick(Sender: TObject);
    procedure btnFiltraItemClick(Sender: TObject);
    procedure btnLimparFiltroClick(Sender: TObject);
    procedure cxgrdbtblvw1CustomDrawCell(Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnDadosFinalizarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtPDV_PEDIDO_TABLETButtonClick(Sender: TObject);
    procedure dbedtPDV_PEDIDO_TABLETKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnEstornaPedidoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(Situacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarConsulta;
    procedure RegistraProduto(pIdProduto : Integer; pCodBarras : string);
    procedure CarregarDadosCliente;

  var
    pAberturaSenha, pAberturaConsulta : TParametro;


  public
    { Public declarations }
  end;

var
  FrmManConferePedidoTablet: TFrmManConferePedidoTablet;

implementation

{$R *.dfm}

uses UDMConferePedidoTablet, UDMVendedor, UClassConferePedidoTablet, UCadConsultaConferenciaPedidoTablet, UClassProduto,
  UDMProduto,UClassRegistroUtilizado, UClassPedidoVenda,
  UDMPedidoVenda, UMovConfPedTabletCancelaItem, UProdNaoCadastrado,
  UConsultaGrade;

procedure TFrmManConferePedidoTablet.AjustarControlesTela(Situacao: string);
begin
  if Situacao = 'SHOW' then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pnlDados.Enabled := True;
    tsDadosPrincipais.TabVisible := False;
    tsDadosPrincipais.Visible   := True;
    pnlDadosPrincipais.Enabled  := True;
    pnlCodBarras.Visible        := (Acao = 'A') or (Acao = 'I');
    btnConfirmar.Enabled        := (Acao <> 'I');
    btnEstornaPedido.Enabled    := (Acao = 'A') or (Acao = 'I');
    btnExcluiCodBarras.Visible  := (Acao = 'A') or (Acao = 'V') or (Acao = 'I');
    btnFiltraItem.Visible       := (Acao = 'A') or (Acao = 'V') or (Acao = 'I');

    //botões em segundo plano
    btnLimparFiltro.Visible     := (Acao = 'A') or (Acao = 'I');
    btnExcluirItemSel.Enabled   := (Acao = 'A') or (Acao = 'I');
    btnExcluirItemSel.Visible   := (Acao = 'A') or (Acao = 'V') or (Acao = 'I');

    if (Acao = 'I') or (Acao = 'A') then
    begin
      lblMensagem.Caption := 'Venda em andamento - Aguardando itens.';
      edtQtd.Text := '1,000';
      if (Acao = 'I') then
      begin
        grpDadosPedido.Enabled := True;
        dbcbbPDV_VENDEDOR.setfocus;
      end
      else
      begin
        grpDadosPedido.Enabled := False;
        edtCodBarras.setfocus;
      end;
    end;

    if (Acao = 'V') then
      lblMensagem.Caption := 'Visualização de Venda! Aterações não permitidas!';

    if (Acao = 'E') then
      lblMensagem.Caption := 'Atenção! Venda em modo de exclusão!';

    if (Acao = 'C') then
      lblMensagem.Caption := 'Atenção! Venda em modo de cancelamento!';

    CarregarDadosCliente;
  end;

  if Situacao = 'ITEM VENDIDO' then
  begin
    edtQtd.Text := '1,000';
    lblMensagem.Caption := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPRD_DESCRICAO.AsString;
    grpDadosPedido.Enabled := False;
  end;

  if Situacao = 'NAO CADASTRADO' then
  begin
    edtQtd.Text := '1,000';
    edtCodBarras.Clear;
    lblMensagem.Caption := 'Venda em andamento - Aguardando itens.';
  end;

  if (Situacao = 'LIMPA FILTRO') or (Situacao = 'CANCELADO') then
  begin
    edtQtd.Text := '1,000';
    edtCodBarras.Enabled := True;
    edtCodBarras.Clear;
    btnLimparFiltro.Enabled := False;
    btnLimparFiltro.Visible := True;
    btnLimparFiltro.SendToBack;
    btnFiltraItem.Enabled := True;
    btnExcluiCodBarras.Enabled := True;
    btnConfirmar.Enabled := True;
    btnFechar.Enabled := True;

    if (Situacao = 'CANCELADO') then
      lblMensagem.Caption := 'Item cancelado com sucesso! Aguardando itens!'
    else
      lblMensagem.Caption := 'Filtro removido! Aguardando itens!';
    if (Acao = 'A') or (Acao = 'I') then
    begin
      edtCodBarras.SetFocus;
      btnEstornaPedido.Enabled := True;
    end
  end;

  if Situacao = 'FILTRA ITEM' then
  begin
    btnFiltraItem.Enabled := False;
    btnLimparFiltro.Enabled := True;
    btnLimparFiltro.Visible := True;
    btnLimparFiltro.BringToFront;
    btnExcluirItemSel.Enabled := True;
    btnExcluirItemSel.Visible := (Acao = 'A') or (Acao = 'I');
    btnExcluirItemSel.BringToFront;
    lblMensagem.Caption := 'Filtro aplicado! Tecle F5 para retornar à venda!';
    btnExcluiCodBarras.Enabled := False;
    btnConfirmar.Enabled := False;
    btnFechar.Enabled := False;
    cxgrdItens.SetFocus;
    edtCodBarras.Enabled := False;
    btnEstornaPedido.Enabled := False;
  end;

  if Situacao = 'CONF ITENS' then
  begin
    pnlDadosPrincipais.Enabled := False;
  end;

  if Situacao = 'VENDA GRAVADA' then
  begin
    lblMensagem.Caption := 'Venda gravada com sucesso! Dirija-se ao faturamento.';
  end;

  if Situacao = 'AGD ITENS' then
  begin
    edtCodBarras.SetFocus;
    btnConfirmar.Enabled        := (Acao = 'A') or (Acao = 'I');
    btnCancelar.Visible         := (Acao = 'E') or (Acao = 'I');
    btnExcluiCodBarras.Visible  := (Acao = 'A') or (Acao = 'I');
    btnFiltraItem.Visible       := (Acao = 'A') or (Acao = 'V') or (Acao = 'I');
    btnEstornaPedido.Enabled    := (Acao = 'A') or (Acao = 'I');

    //botões em segundo plano
    btnLimparFiltro.Visible     := (Acao = 'A') or (Acao = 'I');
    btnExcluirItemSel.Visible   := (Acao = 'A') or (Acao = 'I');
  end;
end;

procedure TFrmManConferePedidoTablet.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CONFERENTE.AsInteger <= 0) or (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_EMBALADOR.AsInteger <= 0)) then
    begin
      MessageDlg('É obrigatório informar Conferente e Embalador para a venda!',  mtInformation, [mbOK], 0);
      btnDadosFinalizarClick(self);
      Exit;
    end;

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    UClassPedidoVenda.FinalizarCadastro('CON', Acao);

    AjustarControlesTela('VENDA GRAVADA');
    if ((Acao = 'A') or (Acao = 'I')) and (MessageDlg('Deseja imprimir a Venda?',  mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      try
        UClassPedidoVenda.ImprimirPedido(0, ParametroAbertura.pInteger01, ParametroAbertura.pInteger01);
      except
        raise Exception.Create('Falha na impressão! Verifique impressora!');
      end;
    end;
    //Método atualiza status.
    Self.Close;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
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
    if (((Acao = 'A') or (Acao = 'I')) and (MessageDlg('ATENÇÃO: A VENDA SERÁ CANCELADA E O PEDIDO SERÁ ESTORNARDO!' + #13#13 + 'Deseja cancelar a Venda?', mtConfirmation, mbYesNo, 0) = mrYes)) then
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
    UClassRecepcaoPedido.EstornaPedido(DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger, DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger, DMConferePedidoTablet.fdtransConferePedidoTablet);

    // Excluir estoque pedido
    UClassProduto.ExcluirMovimentacaoEstoque('PEDIDO DE VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 0, DMConferePedidoTablet.fdtransConferePedidoTablet);

    UClassPedidoVenda.FinalizarCadastro('CAN', Acao); //Finaliza a abertura da venda na recepção

    podeFechar := True;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.btnExcluiCodBarrasClick(Sender: TObject);
var
  objProdutoItemPedido : TProdutoPedido;
  Qtd_Nova : Currency;
begin
  inherited;
  try
    frmConfPedTabletEstornaItem := TfrmConfPedTabletEstornaItem.Create(nil);
    if (frmConfPedTabletEstornaItem.ShowModal = mrOk) then
    begin
      if DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount = 1 then
      begin
        pAberturaSenha.pString01 := 'S';

        objProdutoItemPedido := UClassRecepcaoPedido.RetornarItemPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
        Qtd_Nova := objProdutoItemPedido.PrdPQtdVendida - DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;

        if (UClassPedidoVenda.CancelaItem = True) then
        begin
          MessageDlg('ITEM CANCELADO COM SUCESSO!',  mtInformation, [mbOK], 0);
          //AjustarControlesTela('CANCELADO');
          //UClassPDV.CalcularTotalVenda(Acao);

          UClassRecepcaoPedido.AtualizaConferenciaItem(DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger, DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger, objProdutoItemPedido.PrdPProduto, Qtd_Nova, objProdutoItemPedido.PrdPQtdPedida, DMConferePedidoTablet.fdtransConferePedidoTablet);
          DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Refresh;
          AjustarControlesTela('CANCELADO');
          UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
        end;
      end
      else
      if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 1) then
      begin
        MessageDlg('Existe mais de um item para este código.' + #13#10 + #13#10 + 'Selecione qual deseja cancelar!',  mtInformation, [mbOK], 0);
        AjustarControlesTela('FILTRA ITEM')
      end;
    end
    else
    begin
      btnLimparFiltro.Click;
    end;
  except
    on E: Exception do
    begin
      MessageDlg('Não foi possível cancelar o item.',  mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.btnExcluirItemSelClick(Sender: TObject);
var
  objProdutoItemPedido : TProdutoPedido;
  Qtd_Nova : Currency;
begin
  inherited;
  pAberturaSenha.pString01 := 'S';
  objProdutoItemPedido := UClassRecepcaoPedido.RetornarItemPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger, DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_PRODUTO.AsInteger);
  Qtd_Nova := objProdutoItemPedido.PrdPQtdVendida - DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsCurrency;

  if (UClassPedidoVenda.CancelaItem = True) then
    MessageDlg('ITEM CANCELADO COM SUCESSO!',  mtInformation, [mbOK], 0);
    UClassRecepcaoPedido.AtualizaConferenciaItem(DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger, DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger, objProdutoItemPedido.PrdPProduto, Qtd_Nova, objProdutoItemPedido.PrdPQtdPedida, DMConferePedidoTablet.fdtransConferePedidoTablet);
    DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Refresh;
    AjustarControlesTela('CANCELADO');
    UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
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

procedure TFrmManConferePedidoTablet.btnLimparFiltroClick(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.LimparFiltroItem(sqlPadraoLista);
  AjustarControlesTela('LIMPA FILTRO');
  UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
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
  if (dbedtPDV_PEDIDO_TABLET.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);
  try
    edtCliRazao.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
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
  if (AViewInfo.GridRecord.Values[2] > 0) and (AViewInfo.GridRecord.Values[2] < AViewInfo.GridRecord.Values[1]) then
  begin
    ACanvas.Canvas.Font.Color := clRed;
  end;
end;

procedure TFrmManConferePedidoTablet.dbedtPDV_PEDIDO_TABLETButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassRecepcaoPedido.RetornaQueryPesquisaPedido, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pedidos Pendentes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger := UClassRecepcaoPedido.RetornaQueryPesquisaPedido.FieldByName('RECP_ID').AsInteger;
      end;
    finally
      FrmPesquisar.Release;
      UClassRecepcaoPedido.FecharQueryPesquisaPedido;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.dbedtPDV_PEDIDO_TABLETExit(Sender: TObject);
var
  vMensagem: string;
begin
  inherited;
  try
    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
      Exit;

    // Verificar se Peido Tablet esta sendo usado
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'RECEPCAO PEDIDO', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('RECEPCAO PEDIDO', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsString, vAcaoManutencao);

    UClassPedidoVenda.AbrirQueryListaItens(ParametroAbertura);
    if (DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_STATUS.AsString <> 'A') then
    begin
      UClassPedidoVenda.FecharQueryListaItens;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.Clear;
      dbedtPDV_PEDIDO_TABLET.SetFocus;
      raise Exception.Create('Pedido informado não está com status ABERTO - VERIFIQUE');
    end;

    UClassPedidoVenda.AbrirQueryListaItens(ParametroAbertura);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger         := DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_CLIENTE.AsInteger;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger := DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_FORMA_PAGTO.AsInteger;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO.AsString       := DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_OBSERVACAO.AsString;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DESCONTO.AsCurrency       := DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_DESCONTO_PERC.AsCurrency;

    AjustarControlesTela('AGD ITENS');
    CarregarDadosCliente;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
    if (DMConferePedidoTablet.fdtransConferePedidoTablet.Active) then
      DMConferePedidoTablet.fdtransConferePedidoTablet.CommitRetaining;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.dbedtPDV_PEDIDO_TABLETKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPDC_DT_EMISSAO.text = EmptyStr) then
    dbedtPDV_PEDIDO_TABLETButtonClick(self);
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
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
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

procedure TFrmManConferePedidoTablet.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F10) and (btnExcluirItemSel.Visible) and (btnExcluirItemSel.Enabled) then
  begin
    btnExcluirItemSel.Click;
  end
  else
  if (Key = VK_F1) and (btnFiltraItem.Visible) and (btnFiltraItem.Enabled)then
  begin
    btnFiltraItem.Click;
  end
  else
  if (Key = VK_F3) and (btnExcluiCodBarras.Visible) and (btnExcluiCodBarras.Enabled) then
  begin
    btnExcluiCodBarras.Click;
  end
  else
  if (Key = VK_F5) and (btnLimparFiltro.Visible) and (btnLimparFiltro.Enabled) then
  begin
    btnLimparFiltro.Click;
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
    UClassPedidoVenda.GuardaSQLPadrao;
    UClassPedidoVenda.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger > 0) then
    begin
      UClassPedidoVenda.AbrirQueryLista();
      UClassPedidoVenda.AbrirQueryListaItens(ParametroAbertura);
    end;

    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManConferePedidoTablet.RegistraProduto(pIdProduto: Integer; pCodBarras: string);
var
  objProduto : TProduto;  {Verifica o produto no cadastro}
  objProdutoItemRecepPedido : TProdutoPedido;  {Verifica o produto no Item do Pedido de Tablet}
  objProdutoPedidoVenda : TProdutoPedidoVenda; {Produto que será enviado para o Pedido de Venda}
  Qtd_Nova : Currency;

begin
  //incluir item
  try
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
    objProdutoItemRecepPedido := UClassRecepcaoPedido.RetornarItemPedido(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_PEDIDO_TABLET.AsInteger, DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsInteger, objProduto.PrdID);

    if (objProdutoItemRecepPedido.PrdPProduto <= 0) then
      raise Exception.Create('Atenção! Produto não se encontra no Pedido!');

    if ((StrToFloatDef(edtQtd.Text, 1.000) > objProdutoItemRecepPedido.PrdPQtdPedida)) then
      raise Exception.Create('Atenção! Informe quantidade igual ou inferior à pedida!');

    if ((StrToFloatDef(edtQtd.Text, 1.000) > (objProdutoItemRecepPedido.PrdPQtdPedida - objProdutoItemRecepPedido.PrdPQtdVendida))) then
      raise Exception.Create('Quantidade vendida não pode ser superior à pedida!');

     {Carregar objeto para enviar para o Pedido de Venda}
     objProdutoPedidoVenda.PpvEmpresa          := TGlobal.GetInstance.EmpId;
     objProdutoPedidoVenda.PpvIdPedido         := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger;
     objProdutoPedidoVenda.PpvSequencia        := UClassPedidoVenda.SequencialPedidoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
     objProdutoPedidoVenda.PpvProduto          := objProdutoItemRecepPedido.PrdPProduto;
     objProdutoPedidoVenda.PpvUNVenda          := objProduto.PrdUNVenda;
     objProdutoPedidoVenda.PpvValorUnitario    := objProdutoItemRecepPedido.PrdPValorUnitario;
     objProdutoPedidoVenda.PpvValorDesconto    := objProdutoItemRecepPedido.PrdPValorDesconto;
     //objProdutoPedidoVenda.PpvValorTotal       := objProdutoItemRecepPedido.p
     objProdutoPedidoVenda.PpvValorAcrescimo   := objProdutoItemRecepPedido.PrdPValorAcrescimo;
     //objProdutoPedidoVenda.PpvValorFrete       := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvQtdFrete         := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvGrade            := objProduto.
     objProdutoPedidoVenda.PpvSubTotal         := objProdutoItemRecepPedido.PrdPSubTotal;
     //objProdutoPedidoVenda.PpvValorComissao    := objProdutoItemRecepPedido.
     objProdutoPedidoVenda.PpvDescricao        := objProduto.PrdDescricao;
     //objProdutoPedidoVenda.PpvDesconto         := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvAcrescimo        := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvComissao         := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvFrete            := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvFatorConversao   := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvQtdConversao     := objProdutoItemRecepPedido.
     objProdutoPedidoVenda.PpvTipoProduto      := objProduto.prdTipoProduto;
     //objProdutoPedidoVenda.PpvValorUnitarioNF  := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvValorTotalNF     := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvSelecionado      := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvDescontoRateado  := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvAcrescimoRateado := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvTipoDesconto     := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvTipoAcrescimo    := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvMetragem         := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvPesoBruto        := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvPesoLiquido      := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvTabelaPreco      := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvTipoTabelaPreco  := objProdutoItemRecepPedido.
     //objProdutoPedidoVenda.PpvTabPrecoDescAcre := objProdutoItemRecepPedido.

  except
    on E : Exception do
    begin
      lblMensagem.Caption := objProdutoPedidoVenda.PpvDescricao;
      frmProdNaoCadastrado := TfrmProdNaoCadastrado.Create(nil);
      frmProdNaoCadastrado.lblMensagem.Caption := e.Message;
      //SomProdNaoCadastrado;
      if (frmProdNaoCadastrado.ShowModal = mrOk) then
        AjustarControlesTela('NAO CADASTRADO');
    Exit;
    end;
  end;
  if (objProdutoPedidoVenda.ppvTipoProduto = 'G') then
  begin
    // Abrir tela para escolher a grade
    UClassProduto.AbrirQueryPesquisaGrade(objProduto.PrdID);
    FrmConsultaGrade := TFrmConsultaGrade.Create(nil);
    try
      if (FrmConsultaGrade.ShowModal = mrOk) then
        objProdutoPedidoVenda.PpvGrade := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger
      else
        Exit;
    finally
      FrmConsultaGrade.Release;
      UClassProduto.FecharQueryPesquisaGrade;
    end;
  end;
  try
    UClassPedidoVenda.IncluirItem(StrToFloatDef(edtQtd.Text, 1.000), objProdutoPedidoVenda);
    //Calculo nova quantidade para a venda.
    Qtd_Nova := objProdutoItemRecepPedido.PrdPQtdVendida + (StrToFloatDef(edtQtd.Text, 1.000));
    UClassRecepcaoPedido.AtualizaConferenciaItem(DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger, DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger, objProdutoItemRecepPedido.PrdPProduto, Qtd_Nova, objProdutoItemRecepPedido.PrdPQtdPedida, DMConferePedidoTablet.fdtransConferePedidoTablet);

    DMConferePedidoTablet.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Refresh;
  finally
    FreeAndNil(objProduto);
  end;
  UClassPedidoVenda.FecharQueryListaItens;
  UClassPedidoVenda.AbrirQueryListaItens(ParametroAbertura);
  UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.First;

  // Garantir que totais da capa do Pedido foi gravada no banco item a item ass: Diego
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
  if (DMConferePedidoTablet.fdtransConferePedidoTablet.Active) then
    DMConferePedidoTablet.fdtransConferePedidoTablet.CommitRetaining;
  DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
  // .....................................................................................

  AjustarControlesTela('ITEM VENDIDO');
end;

function TFrmManConferePedidoTablet.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
