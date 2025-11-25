unit UManDevoluacaoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit,
  cxDBEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, JvBaseEdits,
  JvDBControls, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, Vcl.Buttons,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmManDevolucaoItem = class(TFrmManPadrao)
    Panel1: TPanel;
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtDEVI_SEQUENCIA: TcxDBTextEdit;
    dbedtDEVI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtDEVI_QUANTIDADE: TJvDBCalcEdit;
    dbedtDEVI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbcbbDEVI_UN_VENDA: TJvDBComboEdit;
    dbcbbDEVI_GRADE: TJvDBComboEdit;
    edtDescricaoGrade: TcxTextEdit;
    dbedtDEVI_VALOR_COMISSAO: TJvDBCalcEdit;
    lbl22: TLabel;
    Label1: TLabel;
    dbedtDEVI_COMISSAO: TJvDBCalcEdit;
    Label2: TLabel;
    dbedtDEVI_VALOR_TOTAL: TJvDBCalcEdit;
    grpEstoque: TGroupBox;
    lblConvUnidades: TLabel;
    lblQtdeMovEstoque: TLabel;
    edtDescricaoConversao: TcxTextEdit;
    dbedtDEVI_QTDE_ESTOQUE: TJvDBCalcEdit;
    dbedtDEVI_REFERENCIA: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtDEVI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtDEVI_REFERENCIAButtonClick(Sender: TObject);
    procedure dbedtDEVI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtDEVI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtDEVI_REFERENCIAExit(Sender: TObject);
    procedure dbedtDEVI_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtDEVI_PRODUTOExit(Sender: TObject);
    procedure dbedtDEVI_PRODUTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosPedidoVenda();
    procedure CarregarDadosOrcamento();
    procedure CarregarDadosGrade;
    procedure CarregarDadosReferencia;
    procedure CarregarDadosProduto;

  public
    { Public declarations }
  end;

var
  frmManDevolucaoItem: TfrmManDevolucaoItem;
  vQtdePedidoOriginal, vQtdeOrcamentoOriginal: Currency;

implementation

{$R *.dfm}

uses UClassGlobal, UClassDevolucao, UDMDevolucao, UntPesquisar, UClassProduto,
  UClassGrade, UDMProduto, UFrmPesquisarProduto;

procedure TfrmManDevolucaoItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    vQtdePedidoOriginal := 0;
    vQtdeOrcamentoOriginal := 0;
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    grpItem.Enabled := (Acao = 'I') or (Acao = 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;

//    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
//    begin
//      dbedtDEVI_REFERENCIA.Visible := True;
//      dbedtDEVI_PRODUTO.Visible := False;
//      CarregarDadosReferencia;
//    end
//    else
//    begin
//      dbedtDEVI_REFERENCIA.Visible := False;
//      dbedtDEVI_PRODUTO.Visible := True;
//    end;

    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
    begin
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      begin
        dbedtDEVI_REFERENCIA.Enabled := True;
        dbedtDEVI_PRODUTO.Enabled := False;
      end
      else
      begin
        dbedtDEVI_REFERENCIA.Enabled := False;
        dbedtDEVI_PRODUTO.Enabled := True;
      end;

      dbcbbDEVI_GRADE.Enabled := False;
      dbedtDEVI_VALOR_UNITARIO.Enabled := True;
    end
    else
    begin
      if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'C') then
      begin
        if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
        begin
          dbedtDEVI_REFERENCIA.Enabled := True;
          dbedtDEVI_PRODUTO.Enabled := False;
        end
        else
        begin
          dbedtDEVI_REFERENCIA.Enabled := False;
          dbedtDEVI_PRODUTO.Enabled := True;
        end;

        dbcbbDEVI_GRADE.Enabled := False;
        dbedtDEVI_VALOR_UNITARIO.Enabled := True;
      end
      else
      begin
        dbedtDEVI_PRODUTO.Enabled := False;
        dbcbbDEVI_GRADE.Enabled := False;
        dbedtDEVI_VALOR_UNITARIO.Enabled := False;
      end;
    end;

    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'O') then
      CarregarDadosOrcamento
    else
      CarregarDadosPedidoVenda;

    CarregarDadosGrade;

    if (Acao = 'A') or (Acao = 'I') then
    begin
      if (DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
      begin
        if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
          dbedtDEVI_Referencia.SetFocus
        else
          dbedtDEVI_PRODUTO.SetFocus
      end
      else
        dbedtDEVI_QUANTIDADE.SetFocus;
    end;
  end
  else
  if (pSituacao = 'UN') then
  begin
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO.AsString = 'M') then
      edtDescricaoConversao.Text := 'MULTIPLICAR POR ' + DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO.AsString
    else
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO.AsString = 'D') then
      edtDescricaoConversao.Text := 'DIVIDIR POR ' + DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO.AsString;
  end
end;

procedure TfrmManDevolucaoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item da Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDevolucao.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucaoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item da Devolução?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDevolucao.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDevolucaoItem.CarregarDadosGrade;
var
  vGrade: TGrade;
begin
  if (dbcbbDEVI_GRADE.Text = EmptyStr) then
    Exit;
  vGrade := UClassGrade.RetornarDadosGradeProduto(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger, DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
//      if (vGrade.GraID = 0) then
//      begin
//        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE.Clear;
//        raise Exception.Create('GRADE informada não existe.');
//      end;
      edtDescricaoGrade.Text := vGrade.GraDescricao;
    end;
  finally
    FreeAndNil(vGrade);
  end;
end;

procedure TfrmManDevolucaoItem.CarregarDadosOrcamento;
var
  vObjProduto: TProduto;
begin
  if not(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger > 0) then
    Exit;
  //Filtro a query para importar os dados do pedido de venda
  UClassDevolucao.AbrirQueryImportarOrcamentoItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_ORCAMENTO.AsInteger,
                                                  DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_SEQUENCIAL_ORIGEM.AsInteger);

  vObjProduto := UClassProduto.RetornarDadosProduto(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
  finally
    FreeAndNil(vObjProduto);
  end;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    //Preencho os campos que preciso
    vQtdeOrcamentoOriginal                                        := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPEVI_QUANTIDADE.AsFloat;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UN_VENDA.AsString      := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPRD_UN_VENDA.AsString;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat := (DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL.AsFloat
                                                                      / DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPEVI_QUANTIDADE.AsFloat);
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO.AsString  := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPRD_TIPO_PRODUTO.AsString;
    DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat     := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMPEVI_QUANTIDADE.AsFloat;

    if (DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMORCI_GRADE.AsString <> EmptyStr) then
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE.AsInteger := DMDevolucao.fdqryIMPORTAR_ORCAMENTO_ITEMORCI_GRADE.AsInteger;
  end;
  AjustarcontrolesTela('UN');
  //Carregar dados do grade
  CarregarDadosGrade;
end;

procedure TfrmManDevolucaoItem.CarregarDadosPedidoVenda;
var
  vObjProduto: TProduto;
begin
  if not(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger > 0) then
    Exit;

  //Filtro a query para importar os dados do pedido de venda
  if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString <> 'C') then
    UClassDevolucao.AbrirQueryImportarPedidoVendaItem(DMDevolucao.fdqryTB_DEVOLUCAODEV_PEDIDO.AsInteger,
                                                      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger,
                                                      DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger);

  vObjProduto := UClassProduto.RetornarDadosProduto(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
  finally
    FreeAndNil(vObjProduto);
  end;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    //Preencho os campos que preciso
    if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString <> 'C') then
    begin
      vQtdePedidoOriginal                                             := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UN_VENDA.AsString        := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString;

      if (DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString <> 'C') then
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL.AsFloat
                                                                           / DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat)
      else
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat;

      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO.AsString    := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO.AsString;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat       := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMQUANTIDADE.AsFloat;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UNITARIO_FLEX.AsFloat    := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX.AsFloat;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_SALDO_FLEX.AsFloat       := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX.AsFloat;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO.AsString := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO.AsString;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO.AsFloat   := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO.AsFloat;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE.AsFloat     := (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE.AsFloat);

      if (DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_GRADE.AsString <> EmptyStr) then
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE.AsInteger := DMDevolucao.fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_GRADE.AsInteger;
    end
    else
    begin
      vQtdePedidoOriginal                                             := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_REFERENCIA.AsString      := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPRD_COD_BARRAS.AsString;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UN_VENDA.AsString        := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_UN_VENDA.AsString;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO.AsFloat;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsFloat       := DMDevolucao.fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE.AsFloat;
    end;
  end;
  AjustarcontrolesTela('UN');
  //Carregar dados do grade
  CarregarDadosGrade;

  if ((DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'C') and (TGlobal.GetInstance.EmpTipoEmpresa = 'B')) then
    CarregarDadosReferencia;
end;

procedure TfrmManDevolucaoItem.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin

  if (dbedtDEVI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger);

  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.Clear;
        dbedtDEVI_PRODUTO.SetFocus;

        raise Exception.Create('Produto informado não existe.');
      end;

      if (TGlobal.GetInstance.EmpnVenderEstNegNFe <> 'S') then
      begin
        if (vProduto.PrdStatus = 'I') then
        begin
          DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.Clear;
          edtDescricaoProduto.Clear;
          dbedtDEVI_PRODUTO.SetFocus;

          raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
        end;
      end;

      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger        := vProduto.PrdID;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UN_VENDA.AsString        := vProduto.PrdUNVenda;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;

      if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (vProduto.PrdEspecial = 'S')) then
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoAtacado
      else
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;

      dbedtDEVI_PRODUTO.Enabled := False;

      if (Acao = 'I') or (Acao = 'A') then
      begin
        //Calculo o total do produto
        if (dbedtDEVI_QUANTIDADE.Text <> EmptyStr)  then
          UClassDevolucao.CalcularValorDevolucaoItem(Acao);
      end;
    end;

  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmManDevolucaoItem.CarregarDadosReferencia;
var
  vObjBarra: TProdutoCodBarras;
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  // Fechar Grade
  UClassProduto.FecharQueryPesquisaGrade;

  if (dbedtDEVI_REFERENCIA.Text = EmptyStr) then
    Exit;

  vObjBarra := UClassProduto.RetonarProdutoCodBarras(Trim(dbedtDEVI_REFERENCIA.Text));

  if (vObjBarra.PrdcProduto = 0) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(vObjBarra.PrdcProduto);

  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_REFERENCIA.Clear;
        dbedtDEVI_REFERENCIA.SetFocus;

        raise Exception.Create('Produto informado não existe.');
      end;

      if (TGlobal.GetInstance.EmpnVenderEstNegNFe <> 'S') then
      begin
        if (vProduto.PrdStatus = 'I') then
        begin
          DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_REFERENCIA.Clear;
          edtDescricaoProduto.Clear;
          dbedtDEVI_REFERENCIA.SetFocus;

          raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
        end;
      end;

      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO.AsString    := vProduto.PrdTipoProduto;

      if not((DMDevolucao.fdqryTB_DEVOLUCAODEV_ORIGEM.AsString = 'C') and (TGlobal.GetInstance.EmpTipoEmpresa = 'B')) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger        := vProduto.PrdID;
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO.AsString    := vProduto.PrdTipoProduto;
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_UN_VENDA.AsString        := vProduto.PrdUNVenda;

        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;

        if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (vProduto.PrdEspecial = 'S')) then
          DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoAtacado
        else
          DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO.AsFloat   := vProduto.PrdPrecoVenda;
      end;

      dbedtDEVI_REFERENCIA.Enabled := False
    end;

    if (Acao = 'I') or (Acao = 'A') then
    begin
      //Calculo o total do produto
      if (dbedtDEVI_QUANTIDADE.Text <> EmptyStr)  then
        UClassDevolucao.CalcularValorDevolucaoItem(Acao);
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmManDevolucaoItem.dbedtDEVI_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        if (dbedtDEVI_QUANTIDADE.Enabled) then
          dbedtDEVI_QUANTIDADE.SetFocus;
      end
      else
        dbedtDEVI_PRODUTO.SetFocus;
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

procedure TfrmManDevolucaoItem.dbedtDEVI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManDevolucaoItem.dbedtDEVI_PRODUTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Trim(dbedtDEVI_PRODUTO.Text) = EmptyStr) and (key = VK_RETURN)) then
    dbedtDEVI_PRODUTOButtonClick(Sender);
end;

procedure TfrmManDevolucaoItem.dbedtDEVI_QUANTIDADEExit(Sender: TObject);
var
  vQtde : Currency;
begin
  inherited;
  if not(DMDevolucao.fdqryTB_DEVOLUCAODEV_AVULSA.AsString = 'S') then
  begin

    vQtde := 0;

    if (ParametroAbertura.pString01 = 'O') then
      vQtde := vQtdeOrcamentoOriginal
    else
      vQtde := vQtdePedidoOriginal;

    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency > vQtde) then
    begin
      MessageDlg('QUANTIDADE digitada maior que a quantidade vendida!', mtError, [mbOK], 0);
      dbedtDEVI_QUANTIDADE.SetFocus;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency := vQtde;
      Exit;
    end;
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency < 0) then
    begin
      MessageDlg('QUANTIDADE digita menor que zero.', mtError, [mbOK], 0);
      dbedtDEVI_QUANTIDADE.SetFocus;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency := vQtde;
      Exit;
    end;
  end
  else
  begin
    if (DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency < 0) then
    begin
      MessageDlg('QUANTIDADE digita menor que zero.', mtError, [mbOK], 0);
      dbedtDEVI_QUANTIDADE.SetFocus;
      DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE.AsCurrency := vQtde;
      Exit;
    end;
  end;

  UClassDevolucao.CalcularValorDevolucaoItem(Acao);
end;

procedure TfrmManDevolucaoItem.dbedtDEVI_REFERENCIAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 1030, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        DMDevolucao.fdqryTB_DEVOLUCAO_ITEMDEVI_REFERENCIA.AsString := DMProduto.fdqryPESQUISA_PRODUTOPRD_COD_BARRAS.AsString;
        CarregarDadosReferencia;
      end
      else
        dbedtDEVI_QUANTIDADE.SetFocus;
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

procedure TfrmManDevolucaoItem.dbedtDEVI_REFERENCIAExit(Sender: TObject);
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

procedure TfrmManDevolucaoItem.dbedtDEVI_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Trim(dbedtDEVI_REFERENCIA.Text) = EmptyStr) and (key = VK_RETURN)) then
    dbedtDEVI_REFERENCIAButtonClick(Sender);
end;

procedure TfrmManDevolucaoItem.dbedtDEVI_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  dbedtDEVI_QUANTIDADEExit(Self);
end;

procedure TfrmManDevolucaoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDevolucao.IniciarCadastroItem(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDevolucao.fdqryTB_DEVOLUCAO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManDevolucaoItem.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
