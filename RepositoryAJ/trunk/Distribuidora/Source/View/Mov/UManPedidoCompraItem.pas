unit UManPedidoCompraItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  cxEdit, JvDBCombobox, JvDBControls, cxTextEdit, Vcl.Mask,
  cxDBEdit, cxDBLookupComboBox, UClassPedidoCompra, UDMPedidoCompra, UClassGlobal, UClassProduto,
  UntPesquisar, UDMProduto, UManProduto, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, JvExStdCtrls, JvCombobox, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, JvBaseEdits, JvExMask,
  JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxMemo,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TFrmManPedidoCompraItem = class(TFrmManPadrao)
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    lbl3: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl8: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl10: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl9: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    edtEstoque: TcxTextEdit;
    edtMinimo: TcxTextEdit;
    dbedtPDCI_PRODUTO: TJvDBComboEdit;
    dbedtPDCI_QTDE_ESTOQUE: TJvDBCalcEdit;
    dbedtPDCI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtPDCI_DESCRICAO: TcxDBTextEdit;
    dbcbbPRD_UN_COMPRA: TcxDBLookupComboBox;
    dbedtPDCI_GRADE: TJvDBComboEdit;
    edtDescricaoGrade: TcxTextEdit;
    dbcbbPDCI_TIPO_PRODUTO: TJvDBComboBox;
    dbedtPDCI_VALOR_TOTAL: TJvDBCalcEdit;
    dbedtPDCI_CAIXA_MASTER: TcxDBTextEdit;
    dbedtPDCI_SEQUENCIA: TcxDBTextEdit;
    dbedtPDCI_QUANTIDADE: TJvDBCalcEdit;
    dbedtPDCI_QTDE_RECEBIDA: TJvDBCalcEdit;
    dbedtPDCI_VALOR_IPI: TJvDBCalcEdit;
    lblQtdeConversao: TLabel;
    lbl26: TLabel;
    lblFatorConv: TLabel;
    dbedtPDCI_QTDE_CONVERSAO: TJvDBCalcEdit;
    dbcbbPDCI_FATOR_CONVERSAO: TJvDBComboBox;
    cbbConverterUnidade: TJvComboBox;
    Label1: TLabel;
    dbedtPDCI_VALOR_UNIT_RECEBIDO: TJvDBCalcEdit;
    dbedtPDCI_VALOR_TOTAL_RECEBIDO: TJvDBCalcEdit;
    Label2: TLabel;
    dbedtPDCI_REFERENCIA: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbedtPDCI_QTDE_ESTOQUEExit(Sender: TObject);
    procedure dbcbbPDCI_GRADEExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPesquisarGradeClick(Sender: TObject);
    procedure dbedtPDCI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtPDCI_PRODUTOExit(Sender: TObject);
    procedure dbedtPDCI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtPDCI_GRADEButtonClick(Sender: TObject);
    procedure dbedtPDCI_GRADEExit(Sender: TObject);
    procedure dbedtPDCI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtPDCI_VALOR_TOTALExit(Sender: TObject);
    procedure dbedtPDCI_QUANTIDADEExit(Sender: TObject);
    procedure cbbConverterUnidadeChange(Sender: TObject);
    procedure dbedtPDCI_QTDE_CONVERSAOExit(Sender: TObject);
    procedure dbedtPDCI_VALOR_TOTAL_RECEBIDOExit(Sender: TObject);
    procedure dbedtPDCI_QTDE_RECEBIDAExit(Sender: TObject);
    procedure dbedtPDCI_VALOR_UNIT_RECEBIDOExit(Sender: TObject);
    procedure dbedtPDCI_REFERENCIAButtonClick(Sender: TObject);
    procedure dbedtPDCI_REFERENCIAExit(Sender: TObject);
    procedure dbedtPDCI_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    vObjProduto: TProduto;
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto();
    procedure CarregarDadosReferencia;
    procedure CarregarDadosGrade();
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure LimparCampos;


  public
    { Public declarations }
  end;

var
  FrmManPedidoCompraItem: TFrmManPedidoCompraItem;

implementation

{$R *.dfm}

uses UClassGrade;

procedure TFrmManPedidoCompraItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosProduto();
    if (Acao = 'I') then
    begin
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      begin
        dbedtPDCI_REFERENCIA.Visible := True;
        dbedtPDCI_PRODUTO.Visible := False;
        dbedtPDCI_REFERENCIA.SetFocus
      end
      else
      begin
        dbedtPDCI_REFERENCIA.Visible := False;
        dbedtPDCI_PRODUTO.Visible := True;
        dbedtPDCI_PRODUTO.SetFocus;
      end;
    end
    else
    if (Acao = 'A') then
    begin

      dbedtPDCI_QUANTIDADE.Enabled     := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime = 0);
      dbedtPDCI_VALOR_UNITARIO.Enabled := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime = 0);
      dbedtPDCI_VALOR_IPI.Enabled      := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime = 0);

      if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime = 0) then
        dbedtPDCI_QUANTIDADE.SetFocus
      else
        dbedtPDCI_QTDE_RECEBIDA.SetFocus;
    end;

    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then //semijoias
      dbedtPDCI_QTDE_RECEBIDA.Enabled        := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime <> 0);

    dbedtPDCI_VALOR_UNIT_RECEBIDO.Enabled  := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime <> 0);
    dbedtPDCI_VALOR_TOTAL_RECEBIDO.Enabled := (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime <> 0);

    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString <> EmptyStr) then
      cbbConverterUnidade.ItemIndex := 1
    else
      cbbConverterUnidade.ItemIndex := 0;
    AjustarcontrolesTela('CONV.UN');
  end
  else
  if (pSituacao = 'CONV.UN') then
  begin
    // Habilitar / Desabilitar Campos e labels para converter estoque
    dbcbbPDCI_FATOR_CONVERSAO.Enabled  := (cbbConverterUnidade.ItemIndex = 1);;
    dbedtPDCI_QTDE_CONVERSAO.Enabled := dbcbbPDCI_FATOR_CONVERSAO.Enabled;
  end;
end;

procedure TFrmManPedidoCompraItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtPDCI_PRODUTO.Enabled) then
      dbedtPDCI_PRODUTO.SetFocus;
  end;
end;

procedure TFrmManPedidoCompraItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoCompra.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoCompra.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManPedidoCompraItem.btnPesquisarGradeClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProduto.fdqryPESQUISA_PRODUTO_GRADE, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grade de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
        CarregarDadosGrade();
      end
      else
        dbedtPDCI_GRADE.SetFocus;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.CarregarDadosGrade();
var
  vObjProdutoGrade: TProdutoGrade;
begin
  if not((DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger > 0) and (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger > 0)) then
    Exit;

  vObjProdutoGrade := UClassProduto.RetornarDadosProdutoGrade(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger);
  try
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger      := vObjProdutoGrade.PrdgGrade;
    if (Acao = 'I') then
    begin
      if (vObjProdutoGrade.PrdgGrade = 0) then
      begin
        dbedtPDCI_GRADE.SetFocus;
        raise Exception.Create('Grade informada não existe nesse Produto');
      end;
      edtDescricaoGrade.Text := vObjProdutoGrade.PrdgDescGrade;
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString := edtDescricaoProduto.Text + ' - ' + vObjProdutoGrade.PrdgDescGrade;
    end;

  finally
    FreeAndNil(vObjProdutoGrade);
  end;
end;

procedure TFrmManPedidoCompraItem.CarregarDadosProduto();
begin
  // Fechar Grade
  UClassProduto.FecharQueryPesquisaGrade;

  if (dbedtPDCI_PRODUTO.Text = EmptyStr) then
    Exit;

    vObjProduto := UClassProduto.RetornarDadosProduto(StrToInt(dbedtPDCI_PRODUTO.text));

  edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
  if (Acao = 'I') then
  begin
    if (vObjProduto.PrdID = 0) then
    begin
      LimparCampos();
      dbedtPDCI_PRODUTO.SetFocus;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vObjProduto.PrdStatus = 'I') then
    begin
      if (MessageDlg('Produto INATIVO, deseja prosseguir para incluí-lo?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        LimparCampos();
        dbedtPDCI_PRODUTO.SetFocus;
        Exit;
      end;
    end;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger  := vObjProduto.PrdID;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString := vObjProduto.PrdDescricao;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString   := vObjProduto.PrdUNCompra;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency   := (vObjProduto.PrdPrecoCusto * vObjProduto.PrdCaixaMaster);
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency := vObjProduto.PrdCaixaMaster;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString := vObjProduto.PrdTipoProduto;

    if (vObjProduto.PrdCaixaMaster > 1) then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString   := 'M';
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency  := vObjProduto.PrdCaixaMaster;
      cbbConverterUnidade.ItemIndex := 1;
      AjustarcontrolesTela('CONV.UN');
    end;

    dbedtPDCI_QUANTIDADE.SetFocus;
  end;

  edtEstoque.Text     := CurrToStr(vObjProduto.PrdEstoque);
  edtMinimo.Text      := CurrToStr(vObjProduto.PrdEstoqueMinimo);

  // Abrir Query Pesquisa Grade
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString = 'G') then
    UClassProduto.abrirQueryPesquisaGrade(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger);

  dbedtPDCI_GRADE.Enabled := (vObjProduto.PrdTipoProduto = 'G');
  dbedtPDCI_PRODUTO.Enabled := False;
end;

procedure TFrmManPedidoCompraItem.CarregarDadosReferencia;
var
  vObjBarra: TProdutoCodBarras;
begin
  // Fechar Grade
  UClassProduto.FecharQueryPesquisaGrade;

  if (dbedtPDCI_REFERENCIA.Text = EmptyStr) then
    Exit;

  vObjBarra := UClassProduto.RetonarProdutoCodBarras(Trim(dbedtPDCI_REFERENCIA.Text));

  if (vObjBarra.PrdcProduto = 0) then
    Exit;

  vObjProduto := UClassProduto.RetornarDadosProduto(vObjBarra.PrdcProduto);

  edtDescricaoProduto.Text := vObjProduto.PrdDescricao;

  if (Acao = 'I') then
  begin
    if (vObjProduto.PrdID = 0) then
    begin
      LimparCampos();
      dbedtPDCI_REFERENCIA.SetFocus;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vObjProduto.PrdStatus = 'I') then
    begin
      if (MessageDlg('Produto INATIVO, deseja prosseguir para incluí-lo?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        LimparCampos();
        dbedtPDCI_REFERENCIA.SetFocus;
        Exit;
      end;
    end;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger  := vObjProduto.PrdID;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.AsString := vObjProduto.PrdDescricao;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.AsString   := vObjProduto.PrdUNCompra;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency   := (vObjProduto.PrdPrecoCusto * vObjProduto.PrdCaixaMaster);
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.AsCurrency := vObjProduto.PrdCaixaMaster;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString := vObjProduto.PrdTipoProduto;

    if (vObjProduto.PrdCaixaMaster > 1) then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString   := 'M';
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency  := vObjProduto.PrdCaixaMaster;
      cbbConverterUnidade.ItemIndex := 1;
      AjustarcontrolesTela('CONV.UN');
    end;

    dbedtPDCI_QUANTIDADE.SetFocus;
  end;

  edtEstoque.Text     := CurrToStr(vObjProduto.PrdEstoque);
  edtMinimo.Text      := CurrToStr(vObjProduto.PrdEstoqueMinimo);

  // Abrir Query Pesquisa Grade
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_TIPO_PRODUTO.AsString = 'G') then
    UClassProduto.abrirQueryPesquisaGrade(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger);

  dbedtPDCI_GRADE.Enabled := (vObjProduto.PrdTipoProduto = 'G');
  dbedtPDCI_PRODUTO.Enabled := False;
  dbedtPDCI_REFERENCIA.Enabled := False;
end;

procedure TFrmManPedidoCompraItem.cbbConverterUnidadeChange(Sender: TObject);
begin
  inherited;
  if (cbbConverterUnidade.ItemIndex = 1) and not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency > 1) then
  begin
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.AsString := 'M';
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.AsCurrency := 1;
  end
  else
  if (cbbConverterUnidade.ItemIndex = 0) then
  begin
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_FATOR_CONVERSAO.Clear;
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QTDE_CONVERSAO.Clear;
  end;

  AjustarcontrolesTela('CONV.UN');
  UClassPedidoCompra.CalcularValorPedidoCompraItem(Acao);
end;

procedure TFrmManPedidoCompraItem.dbcbbPDCI_GRADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_GRADEButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassGrade.RetornarQueryPesquisaProduto(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grade';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
        CarregarDadosGrade;
        dbedtPDCI_GRADE.SetFocus;
      end
      else
        dbedtPDCI_GRADE.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassGrade.FecharQueryPesquisaProduto
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_GRADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtPDCI_QUANTIDADE.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_PRODUTOExit(Sender: TObject);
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

procedure TFrmManPedidoCompraItem.dbedtPDCI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtPDCI_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtPDCI_PRODUTOButtonClick(Sender);
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_QTDE_CONVERSAOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularValorPedidoCompraItem(Acao);
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_QTDE_ESTOQUEExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularValorPedidoCompraItem(Acao);
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_QTDE_RECEBIDAExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularValorPedidoCompraItem(Acao);
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularValorPedidoCompraItem(Acao);
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_REFERENCIAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_REFERENCIA.AsString := DMProduto.fdqryPESQUISA_PRODUTOPRD_REFERENCIA.AsString;
        CarregarDadosReferencia;
      end
      else
        dbedtPDCI_QUANTIDADE.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_REFERENCIAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosReferencia();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Trim(dbedtPDCI_REFERENCIA.Text) = EmptyStr) and (key = VK_RETURN)) then
    dbedtPDCI_REFERENCIAButtonClick(Sender);
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_VALOR_TOTALExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularValorUnitario();
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_VALOR_TOTAL_RECEBIDOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularValorUnitario();
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularValorPedidoCompraItem(Acao);
end;

procedure TFrmManPedidoCompraItem.dbedtPDCI_VALOR_UNIT_RECEBIDOExit(Sender: TObject);
begin
  inherited;
  UClassPedidoCompra.CalcularValorPedidoCompraItem(Acao);
end;

procedure TFrmManPedidoCompraItem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(vObjProduto);
end;

procedure TFrmManPedidoCompraItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoCompra.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPedidoCompraItem.LimparCampos;
begin
  edtDescricaoProduto.Clear;
  edtMinimo.Clear;
  edtEstoque.Clear;

  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.Clear;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_CAIXA_MASTER.Clear;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_DESCRICAO.Clear;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_UNIDADE.Clear;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency := 0;
  DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_TOTAL.AsCurrency := 0;
end;

function TFrmManPedidoCompraItem.ValidarCampos(var mensagem: string): Boolean;
var
  vQtde: Integer; //Auxiliar na validação da qtde digitada com a caixa master
  vResto: Currency;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;

//  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_RECEBIMENTO.AsDateTime <> 0) and (dbedtPDCI_QTDE_RECEBIDA.Value <= 0) then
//  begin
//    mensagem := 'QTDE RECEBIDA deve ser maior que zero - VERIFIQUE';
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtPDCI_QTDE_RECEBIDA.SetFocus;
//    Result := False;
//    Exit;
//  end;

//  if (dbedtPDCI_GRADE.Enabled) and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'GRADE', DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsString)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtPDCI_GRADE.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if (Acao = 'I') and (UClassPedidoCompra.VerificaExistenciaProduto(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger,
                                                                    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_PRODUTO.AsInteger,
                                                                    DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_GRADE.AsInteger))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem :=  'Produto já existe nesse Pedido de Compra..';
    Result := False;
    Exit;
  end;
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_VALOR_UNITARIO.AsCurrency <= 0) then
  begin
    mensagem := 'VALOR DE COMPRA não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;

//  vQtde := trunc(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency / vObjProduto.PrdCaixaMaster);
//  vResto := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_ITEMPDCI_QUANTIDADE.AsCurrency - (vQtde * vObjProduto.PrdCaixaMaster);
//  if (vResto > 0) then
//  begin
//    mensagem := 'QUANTIDADE informada não esta de acordo com a CAIXA MASTER do Fornecedor - VERIFIQUE!';
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtPDCI_QUANTIDADE.SetFocus;
//    Result := False;
//    Exit;
//  end;
  Result := True;
end;

end.
