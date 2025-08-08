unit UManRecepcaoPedidoCompra;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles,
  ACBrEnterTab, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxEdit,
  Data.DB,
  cxDBEdit, cxGridLevel,
  cxGridDBTableView, cxGrid,
  cxTextEdit,
  JvDBCombobox, Vcl.Mask,
  JvDBControls, FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxImageComboBox, cxContainer, Vcl.ImgList,
  JvExStdCtrls, JvCombobox, JvExMask, JvToolEdit, dxGDIPlusClasses,
  cxCurrencyEdit, cxGridCustomTableView, cxGridTableView, cxGridCustomView,
  cxClasses, Vcl.AppEvnts, ACBrBase, Vcl.ComCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  System.ImageList;

type
  TFrmManRecepcaoPedidoCompra = class(TFrmManPadrao)
    pnlCodBarras: TPanel;
    lblX: TLabel;
    edtQtd: TEdit;
    edtCodBarras: TEdit;
    grpProdutos: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlCabecalho: TPanel;
    grpDadosPedido: TGroupBox;
    lbl4: TLabel;
    lbl9: TLabel;
    dbedtPDC_DT_EMISSAO: TJvDBDateEdit;
    dbedtPCR_PEDIDO_COMPRA: TJvDBComboEdit;
    grpDadosRecepcao: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    dbedtPCR_DT_RECEBIMENTO: TJvDBDateEdit;
    dbcbbPCR_STATUS: TJvDBComboBox;
    dbedtPCR_ID: TcxDBTextEdit;
    cxgrdbclmnItensPDCI_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensPDCI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPDCI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensPDCI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPRD_CAIXA_MASTER: TcxGridDBColumn;
    cxgrdbclmnItensPRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmnItensPDCI_STATUS: TcxGridDBColumn;
    cxgrdbclmnItensPDCI_QTDE_RECEBIDA: TcxGridDBColumn;
    cxstylCor4: TcxStyle;
    cxstylCor5: TcxStyle;
    pnlTotais: TPanel;
    lbl15: TLabel;
    lbl5: TLabel;
    dbedtPCR_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtPDC_VALOR_TOTAL: TcxDBCurrencyEdit;
    ilPedidoItem: TImageList;
    btnLimparQdeRecebida: TBitBtn;
    btnLocalizarItem: TBitBtn;
    cxstyl1: TcxStyle;
    cxgrdbclmnItensPDCI_REFERENCIA: TcxGridDBColumn;
    cxgrdbclmnItensGRA_DESCRICAO: TcxGridDBColumn;
    grpLegenda: TGroupBox;
    lbl6: TLabel;
    lblAberto: TLabel;
    lbl11: TLabel;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    lbl3: TLabel;
    lbl17: TLabel;
    dbedtPDC_FORNECEDOR: TJvDBComboEdit;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    cxgrdbclmnItensPDCI_PRODUTO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPCR_PEDIDO_COMPRAExit(Sender: TObject);
    procedure edtCodBarrasKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCodBarrasKeyPress(Sender: TObject; var Key: Char);
    procedure edtCodBarrasExit(Sender: TObject);
    procedure btnLimparQdeRecebidaClick(Sender: TObject);
    procedure btnLocalizarItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodBarrasEnter(Sender: TObject);
    procedure dbedtPCR_PEDIDO_COMPRAButtonClick(Sender: TObject);
    procedure dbedtPCR_PEDIDO_COMPRAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosPedidoCompra();
    procedure CarregarDadosFornecedor;
    procedure ReceberItemPedidoCompra();
    procedure AbrirTelaPesquisaItem;
  public
    { Public declarations }
  end;

var
  FrmManRecepcaoPedidoCompra: TFrmManRecepcaoPedidoCompra;

implementation

{$R *.dfm}

uses UDMRecepcaoPedidoCompra, UClassRecepcaoPedidoCompra, UClassGlobal,
  UManRecepcaoPedidoCompraLocalizarItem, UntPesquisar,
  UManRecepcaoPedidoCompraGrade, UClassFornecedor;

procedure TFrmManRecepcaoPedidoCompra.AbrirTelaPesquisaItem;
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassRecepcaoPedidoCompra.RetornarQueryPesquisaPedidoCompraItem(DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger), 1000, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + ' Itens do Pedidos de Compra';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        // Incluir item recebido
        edtCodBarras.Text := DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEMPRD_COD_BARRAS.AsString;
        ReceberItemPedidoCompra();
      end
      else
        edtCodBarras.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassRecepcaoPedidoCompra.FecharQueryPesquisaPedidoCompraItem
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    btnCancelar.Visible := (Acao <> 'A') and (Acao <> 'V');
    btnLimparQdeRecebida.Visible := (Acao = 'I') or (Acao = 'A');
    grpDadosRecepcao.Enabled := (Acao = 'I');
    grpDadosPedido.Enabled := (Acao = 'I');
    pnlCodBarras.Visible := (Acao = 'I') or (Acao = 'A');
    CarregarDadosPedidoCompra;
    if (Acao = 'I') then
      dbedtPCR_PEDIDO_COMPRA.SetFocus
    else
    if (Acao = 'A') then
      edtCodBarras.SetFocus;
  end
  else
  if (pSituacao = 'ITEM') then
  begin
    // Atualizar Query Itens
    grpDadosPedido.Enabled := False;
    DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Refresh;
    UClassRecepcaoPedidoCompra.CalcularValorPedidoCompra(Acao);
    edtQtd.Text := '1,000';
    edtCodBarras.Clear;
    edtCodBarras.SetFocus;
  end
end;

procedure TFrmManRecepcaoPedidoCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecepcaoPedidoCompra.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecepcaoPedidoCompra.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.btnLimparQdeRecebidaClick(
  Sender: TObject);
begin
  inherited;
  try
    if not(DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Active) or (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount = 0) then
      Exit;
    if (MessageDlg('Tem certeza que deseja Limpar Qtde Recebida do Item?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassRecepcaoPedidoCompra.AtualizarQtdeRecebidaStatusItem(0);
    AjustarControlesTela('ITEM');
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.btnLocalizarItemClick(Sender: TObject);
begin
  inherited;
  if not(DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Active) or (DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.RecordCount = 0) then
    Exit;
  Application.CreateForm(TFrmManRecepcaoPedidoCompraLocalizarItem, FrmManRecepcaoPedidoCompraLocalizarItem);
  try
    if (FrmManRecepcaoPedidoCompraLocalizarItem.ShowModal = mrOk) then
      cxgrdItens.SetFocus
    else
    begin
      if (pnlCodBarras.Visible) then
        edtCodBarras.SetFocus
      else
        cxgrdItens.SetFocus;
    end;
  finally
    FreeAndNil(FrmManRecepcaoPedidoCompraLocalizarItem);
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (dbedtPDC_FORNECEDOR.Text = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.CarregarDadosPedidoCompra;
begin
  if not(DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger > 0) then
    Exit;
  UClassRecepcaoPedidoCompra.AbrirQueryImportarPedidoCompra(DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger);
  if (Acao = 'I') and (not(ValidarCampos(mensagem, 'PEDIDO')))   then
  begin
    // Fechar Query itens
    UClassRecepcaoPedidoCompra.FecharQueryPedidoCompraItem;
    UClassRecepcaoPedidoCompra.FecharQueryImportarPedidoCompra;

    raise Exception.Create(mensagem);
  end;
  if (Acao = 'I') or (Acao = 'A') then
    AjustarControlesTela('ITEM');
end;

procedure TFrmManRecepcaoPedidoCompra.dbedtPCR_PEDIDO_COMPRAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassRecepcaoPedidoCompra.RetornarQueryPesquisaPedidoCompra, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + ' Pedidos de Compra Enviados';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger := DMRecepcaoPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRAPDC_ID.AsInteger;
        CarregarDadosPedidoCompra;
      end
      else
        dbedtPCR_PEDIDO_COMPRA.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassRecepcaoPedidoCompra.FecharQueryPesquisaPedidoCompra
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.dbedtPCR_PEDIDO_COMPRAExit(
  Sender: TObject);
begin
  try
    CarregarDadosPedidoCompra;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.dbedtPCR_PEDIDO_COMPRAKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtPCR_PEDIDO_COMPRA.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtPCR_PEDIDO_COMPRAButtonClick(Sender);
end;

procedure TFrmManRecepcaoPedidoCompra.edtCodBarrasEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := False;
end;

procedure TFrmManRecepcaoPedidoCompra.edtCodBarrasExit(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManRecepcaoPedidoCompra.edtCodBarrasKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    if (edtCodBarras.Text <> EmptyStr) then
      ReceberItemPedidoCompra
    else
      AbrirTelaPesquisaItem;
  end
  else
  if (Key = VK_DOWN) then
    cxgrdItens.SetFocus;
end;

procedure TFrmManRecepcaoPedidoCompra.edtCodBarrasKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (Key = #42) then
  begin
    key := #0;
    edtQtd.Text := FormatFloat('0.000', StrToFloat(edtCodBarras.Text));
    edtCodBarras.Clear;
    edtCodBarras.SetFocus;
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F4) then
    btnLocalizarItem.Click
  else
  if (Key = VK_F10) and (btnLimparQdeRecebida.Visible) then
    btnLimparQdeRecebida.Click
end;

procedure TFrmManRecepcaoPedidoCompra.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedidoCompra.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManRecepcaoPedidoCompra.ReceberItemPedidoCompra;
var
  vQuery: TFDQuery;
  vNovaQtde: Real;
  vSequencia: Integer;
begin
  try
    // Buscar Item do Pedido que possui o codigo de barras informado e posiciona ponteiro da Query no item desejado
    vQuery := UClassRecepcaoPedidoCompra.LocalizarItemPedidoCompra(DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger, Trim(edtCodBarras.Text));
    try
      if (vQuery.RecordCount > 1) then
      begin
        // Abrir tela para escolher a grade
        UClassRecepcaoPedidoCompra.AbrirQueryPesquisaItemGrade(DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.AsInteger,
                                                               vQuery.FieldByName('pdci_produto').AsInteger);
        FrmManRecepcaoPedidoCompraGrade := TFrmManRecepcaoPedidoCompraGrade.Create(nil);
        try
          if (FrmManRecepcaoPedidoCompraGrade.ShowModal = mrOk) then
            vSequencia := DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEMPDCI_SEQUENCIA.AsInteger
          else
            Exit;
        finally
          FrmManRecepcaoPedidoCompraGrade.Release;
          UClassRecepcaoPedidoCompra.FecharQueryPesquisaItemGrade;
        end;
      end
      else
        vSequencia := vQuery.FieldByName('pdci_sequencia').AsInteger;

      DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEM.Locate('pdci_sequencia', vSequencia);   // Posicionar Query no Item Pedido
      if (vSequencia = 0) then
      begin
        edtCodBarras.SetFocus;
        raise Exception.Create('Não existe Produto no Pedido de Compra com o Código de Barras informado');
      end;
      // Se a qtde recebida for ultrapassar a qtde Pedido da uma mensagem de confirmação
      vNovaQtde := StrToFloat(edtQtd.Text) + DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QTDE_RECEBIDA.AsFloat;
      if (vNovaQtde > DMRecepcaoPedidoCompra.fdqryLISTA_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat) then
        if (MessageDlg('Quantidade Recebida maior que Quantidade Pedida.' + sLineBreak + 'Deseja informar essa quantidade Recebida?', mtConfirmation, mbYesNo, 0) = mrNo) then
          Exit;

      UClassRecepcaoPedidoCompra.AtualizarQtdeRecebidaStatusItem(vNovaQtde);
      AjustarControlesTela('ITEM');
    finally
      FreeAndNil(vQuery);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManRecepcaoPedidoCompra.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  Result := False;
  if (pSituacao = 'GRAVAR') then
  begin
    if (DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.RecordCount <= 0) then
    begin
      mensagem := 'Não é possível gravar sem informa Pedido de Compra - VERIFIQUE';
      dbedtPCR_PEDIDO_COMPRA.SetFocus;
      Exit;
    end;
  end
  else
  if (pSituacao = 'PEDIDO') then
  begin
    if (DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRA.RecordCount <= 0) then
    begin
      mensagem := 'Não foi encontrada Pedido de Compra com esse código - VERIFIQUE';
      DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.Clear;
      dbedtPCR_PEDIDO_COMPRA.SetFocus;
      Exit;
    end;
    if (DMRecepcaoPedidoCompra.fdqryIMPORTAR_PEDIDO_COMPRAPDC_STATUS.AsString <> 'E') then
    begin
      mensagem := 'Compra não está com Status ENVIADO - VERIFIQUE';
      DMRecepcaoPedidoCompra.fdqryTB_PEDIDO_COMPRA_RECEPCAOPCR_PEDIDO_COMPRA.Clear;
      dbedtPCR_PEDIDO_COMPRA.SetFocus;
      Exit;
    end;
  end;
  Result := True;
end;

end.
