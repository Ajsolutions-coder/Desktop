unit UManRecepcaoCompraItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, JvCombobox, Vcl.StdCtrls, JvExStdCtrls, JvDBCombobox,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxDBEdit, JvBaseEdits, JvDBControls, Vcl.Mask, JvExMask, JvToolEdit,
  cxTextEdit, Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, UDMRecepcaoCompra,
  UClassRecepcaoCompra, UClassGlobal, UClassProduto, UFrmPesquisarProduto,
  UDMProduto, UntPesquisar, UClassPedidoCompra, UDMPedidoCompra, Vcl.DBCtrls,
  cxCheckBox;

type
  TFrmManRecepcaoCompraItem = class(TFrmManPadrao)
    pnlCentro: TPanel;
    grpEstoque: TGroupBox;
    lblQtdeConversao: TLabel;
    lbl26: TLabel;
    lblFatorConv: TLabel;
    dbedtRCOI_QTDE_CONVERSAO: TJvDBCalcEdit;
    dbcbbRCOI_FATOR_CONVERSAO: TJvDBComboBox;
    cbbConverterUnidade: TJvComboBox;
    grpItem: TGroupBox;
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    lbl3: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl8: TLabel;
    lbl4: TLabel;
    lbl10: TLabel;
    lbl2: TLabel;
    lbl7: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    edtEstoque: TcxTextEdit;
    edtMinimo: TcxTextEdit;
    dbedtRCOI_DESCRICAO: TcxDBTextEdit;
    dbcbbRCOI_TIPO_PRODUTO: TJvDBComboBox;
    dbedtRCOI_CAIXA_MASTER: TcxDBTextEdit;
    dbedtRCOI_SEQUENCIA: TcxDBTextEdit;
    dbcbbRCOI_UNIDADE: TcxDBLookupComboBox;
    dbedtRCOI_PRODUTO: TJvDBComboEdit;
    grpValorRecebido: TGroupBox;
    lbl17: TLabel;
    lbl16: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    lbl5: TLabel;
    Label3: TLabel;
    dbedtRCOI_VALOR_IPI: TJvDBCalcEdit;
    dbedtRCOI_QUANTIDADE: TJvDBCalcEdit;
    dbedtRCOI_VALOR_ST: TJvDBCalcEdit;
    dbedtRCOI_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtRCOI_QTDE_ESTOQUE: TJvDBCalcEdit;
    dbedtRCOI_VALOR_UNITARIO: TJvDBCalcEdit;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    dbedtRCOI_PEDIDO_COMPRA: TJvDBComboEdit;
    Label4: TLabel;
    edtValorPedido: TJvCalcEdit;
    Label5: TLabel;
    edtValorUnPedido: TJvCalcEdit;
    Label6: TLabel;
    edtQtdePedida: TJvCalcEdit;
    Label7: TLabel;
    edtTotalItemPedido: TJvCalcEdit;
    Label9: TLabel;
    dbedtRCOI_SEQ_PEDIDO: TJvDBComboEdit;
    pnlBaixa: TPanel;
    dbmObs: TDBMemo;
    lbl1: TLabel;
    chkBaixado: TcxDBCheckBox;
    gpb1: TGroupBox;
    dbeLote: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtRCOI_PRODUTOExit(Sender: TObject);
    procedure dbedtRCOI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtRCOI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtRCOI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtRCOI_VALOR_IPIExit(Sender: TObject);
    procedure dbedtRCOI_VALOR_STExit(Sender: TObject);
    procedure dbedtRCOI_VALOR_TOTALExit(Sender: TObject);
    procedure dbedtRCOI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtRCOI_PEDIDO_COMPRAButtonClick(Sender: TObject);
    procedure dbedtRCOI_PEDIDO_COMPRAExit(Sender: TObject);
    procedure dbedtRCOI_SEQ_PEDIDOExit(Sender: TObject);
    procedure dbedtRCOI_SEQ_PEDIDOButtonClick(Sender: TObject);
    procedure cbbConverterUnidadeChange(Sender: TObject);
  private
    { Private declarations }
    vQtde: Integer;
    vObjProduto: TProduto;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto();
    procedure CarregarDadosPedidoCompraItem();
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure LimparCampos;
  public
    { Public declarations }

  end;

var
  FrmManRecepcaoCompraItem: TFrmManRecepcaoCompraItem;

implementation

{$R *.dfm}

procedure TFrmManRecepcaoCompraItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosProduto();
    if (Acao = 'I') then
      dbedtRCOI_PRODUTO.SetFocus;

    if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_FATOR_CONVERSAO.AsString <> EmptyStr) then
      cbbConverterUnidade.ItemIndex := 1
    else
      cbbConverterUnidade.ItemIndex := 0;
    AjustarcontrolesTela('CONV.UN');
  end
  else
  if (pSituacao = 'CONV.UN') then
  begin
    // Habilitar / Desabilitar Campos e labels para converter estoque
    dbcbbRCOI_FATOR_CONVERSAO.Enabled  := (cbbConverterUnidade.ItemIndex = 1);;
    dbedtRCOI_QTDE_CONVERSAO.Enabled := dbcbbRCOI_FATOR_CONVERSAO.Enabled;
  end;
end;

procedure TFrmManRecepcaoCompraItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item do Recepção de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecepcaoCompra.FinalizarCadastroItem('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Recepção de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecepcaoCompra.FinalizarCadastroItem('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.CarregarDadosPedidoCompraItem;
var
  vPedidoItem: TPedidoCompraItem;
begin
  edtQtdePedida.Clear;
  edtValorUnPedido.Clear;
  edtQtdePedida.Clear;
  edtQtdePedida.Clear;
  if not(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA.AsInteger > 0) or
     not(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO.AsInteger > 0) then
    Exit;

  vPedidoItem := UClassPedidoCompra.RetornarPedidoitem(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA.AsInteger,
                                                       DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO.AsInteger);
  edtQtdePedida.Value      := vPedidoItem.PdciQuantidade;
  edtValorUnPedido.Value   := vPedidoItem.PdciValorUnitario;
  edtTotalItemPedido.Value := vPedidoItem.PdciValorTotal;
  edtValorPedido.Value     := vPedidoItem.PdciQuantidade;
end;

procedure TFrmManRecepcaoCompraItem.CarregarDadosProduto;
begin
  // Fechar Grade
  UClassProduto.FecharQueryPesquisaGrade;

  if (dbedtRCOI_PRODUTO.Text = EmptyStr) then
    Exit;

  vObjProduto := UClassProduto.RetornarDadosProduto(StrToInt(dbedtRCOI_PRODUTO.text));

  edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
  if (Acao = 'I') then
  begin
    if (vObjProduto.PrdID = 0) then
    begin
      LimparCampos();
      dbedtRCOI_PRODUTO.SetFocus;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vObjProduto.PrdStatus = 'I') then
    begin
      if (MessageDlg('Produto INATIVO, deseja prosseguir para incluí-lo?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        LimparCampos();
        dbedtRCOI_PRODUTO.SetFocus;
        Exit;
      end;
    end;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsInteger  := vObjProduto.PrdID;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_DESCRICAO.AsString := vObjProduto.PrdDescricao;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_UNIDADE.AsString   := vObjProduto.PrdUNCompra;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsCurrency   := (vObjProduto.PrdPrecoCusto * vObjProduto.PrdCaixaMaster);
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_CAIXA_MASTER.AsCurrency := vObjProduto.PrdCaixaMaster;
    DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_TIPO_PRODUTO.AsString := vObjProduto.PrdTipoProduto;

    if (vObjProduto.PrdCaixaMaster > 1) then
      begin
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_FATOR_CONVERSAO.AsString   := 'M';
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QTDE_CONVERSAO.AsCurrency  := vObjProduto.PrdCaixaMaster;
        cbbConverterUnidade.ItemIndex := 1;
        AjustarcontrolesTela('CONV.UN');
      end;

    dbedtRCOI_QUANTIDADE.SetFocus;
  end;

  edtEstoque.Text     := CurrToStr(vObjProduto.PrdEstoque);
  edtMinimo.Text      := CurrToStr(vObjProduto.PrdEstoqueMinimo);

end;

procedure TFrmManRecepcaoCompraItem.cbbConverterUnidadeChange(Sender: TObject);
begin
  inherited;
  AjustarcontrolesTela('CONV.UN');
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_PEDIDO_COMPRAButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassPedidoCompra.RetornarQueryPesquisaPedidoItem(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsInteger, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsInteger), 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Itens Pedidos';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA.AsInteger := DMPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA.AsInteger;
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO.AsInteger := DMPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
        CarregarDadosPedidoCompraItem;
      end;
    finally
      FrmPesquisar.Release;
      UClassPedidoCompra.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_PEDIDO_COMPRAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPedidoCompraItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtRCOI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtRCOI_PRODUTO.Text = EmptyStr) then
    dbedtRCOI_PRODUTOButtonClick(Sender);
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;

//  if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsInteger < vQtde) then
//  begin
     pnlBaixa.Enabled := True;
     pnlBaixa.Color   := $00CEFFFF;
//  end
//  else
//  begin
//     pnlBaixa.Enabled := False;
//     pnlBaixa.Color   := clBtnFace;
//  end;

  UClassRecepcaoCompra.CalcularValorRecepcaoCompraItem();
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_VALOR_IPIExit(Sender: TObject);
begin
  inherited;
  UClassRecepcaoCompra.CalcularValorRecepcaoCompraItem();
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_VALOR_STExit(Sender: TObject);
begin
  inherited;
  UClassRecepcaoCompra.CalcularValorRecepcaoCompraItem();
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_VALOR_TOTALExit(Sender: TObject);
begin
  inherited;
//  UClassRecepcaoCompra.CalcularValorUnitario();
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_VALOR_UNITARIOExit(
  Sender: TObject);
begin
  inherited;
  UClassRecepcaoCompra.CalcularValorRecepcaoCompraItem();
end;

procedure TFrmManRecepcaoCompraItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoCompra.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');

    dbedtRCOI_PRODUTO.SetFocus;
    vQtde := DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsInteger;
    pnlBaixa.Enabled := False;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_SEQ_PEDIDOButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassPedidoCompra.RetornarQueryPesquisaPedidoItem(DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRARCOM_FORNECEDOR.AsInteger, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsInteger), 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Itens Pedidos';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PEDIDO_COMPRA.AsInteger := DMPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_PEDIDO_COMPRA.AsInteger;
        DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_SEQ_PEDIDO.AsInteger := DMPedidoCompra.fdqryPESQUISA_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
        CarregarDadosPedidoCompraItem;
      end;
    finally
      FrmPesquisar.Release;
      UClassPedidoCompra.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.dbedtRCOI_SEQ_PEDIDOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPedidoCompraItem();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoCompraItem.LimparCampos;
begin
  edtDescricaoProduto.Clear;
  edtMinimo.Clear;
  edtEstoque.Clear;

  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.Clear;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_CAIXA_MASTER.Clear;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_DESCRICAO.Clear;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_UNIDADE.Clear;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsCurrency := 0;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsCurrency := 0;
  DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_TOTAL.AsCurrency := 0;
end;

function TFrmManRecepcaoCompraItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtRCOI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
//  if (Acao = 'I') and (UClassPedidoCompra.VerificaExistenciaProduto(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger,
//                                                                    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger,
//                                                                    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger))
//  then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    mensagem :=  'Produto já existe nesse Pedido de Compra..';
//    Result := False;
//    Exit;
//  end;
  if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtRCOI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMRecepcaoCompra.fdqryTB_RECEPCAO_COMPRA_ITEMRCOI_VALOR_UNITARIO.AsCurrency <= 0) then
  begin
    mensagem := 'VALOR DE COMPRA não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
