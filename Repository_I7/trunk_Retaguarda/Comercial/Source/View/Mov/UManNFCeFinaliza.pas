unit UManNFCeFinaliza;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, dxSkinscxPCPainter,
  cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, cxMaskEdit,
  cxDropDownEdit, cxCalc, Vcl.StdCtrls, JvExMask, JvToolEdit,
  JvBaseEdits, cxCurrencyEdit, cxDBEdit, dxGDIPlusClasses, ACBrDevice,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, ACBrECF, ACBrAAC, ACBrPAF, ACBrEAD,
  ACBrTEFD,
  ACBrTEFDClass, ACBrUtil,
  Vcl.ComCtrls, cxImageComboBox, cxCustomData, cxFilter, cxData, Vcl.Mask, system.StrUtils;
type
  TfrmManNFCeFinaliza = class(TForm)
    pnlFinalizarCupom: TPanel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    pnlPgtoDigitacao: TPanel;
    pnlResumo: TPanel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    edtVolumes: TEdit;
    edtTotalCupom: TEdit;
    edtValorFPG: TJvCalcEdit;
    pnlFormaPagto: TPanel;
    lbl1: TLabel;
    cxgrdFormasPagamento: TcxGrid;
    cxgrdbtblvwFormasPagamentoDBTableView1: TcxGridDBTableView;
    cxgrdbclmnFormasPagamentoDBTableView1PFPG_DESCRICAO: TcxGridDBColumn;
    cxgrdlvlFormasPagamentoLevel1: TcxGridLevel;
    pnlPgtoMostra: TPanel;
    Panel2: TPanel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit;
    pnlCupom: TPanel;
    pnlBotoes: TPanel;
    imgF1_MenuFiscal: TImage;
    Label6: TLabel;
    Label7: TLabel;
    Label3: TLabel;
    edtDescAcre: TEdit;
    pnlMenuAjuda: TPanel;
    pnlAcrescimoItem: TPanel;
    imgAcrescimoItem: TImage;
    lblAcrescimoItem: TLabel;
    pnlDescontoItem: TPanel;
    imgDescontoItem: TImage;
    lblDescontoItem: TLabel;
    Panel1: TPanel;
    Image1: TImage;
    Label4: TLabel;
    pnlCancelaCupom: TPanel;
    imgCancelarCupom: TImage;
    lblCancelarCupom: TLabel;
    cxgrdPgtoEfetuados: TcxGrid;
    cxgrdPgtoEfetuadosDBTableView1: TcxGridDBTableView;
    cxgrdPgtoEfetuadosDBTableView1CFPG_ORDEM: TcxGridDBColumn;
    cxgrdPgtoEfetuadosDBTableView1CFPG_VALOR_TRANSACAO: TcxGridDBColumn;
    cxgrdPgtoEfetuadosLevel1: TcxGridLevel;
    cxgrdPgtoEfetuadosDBTableView1ECFF_DESCRICAO: TcxGridDBColumn;
    pMensagemOperador: TPanel;
    lMensagemCliente: TLabel;
    pMensagem: TPanel;
    lMensagemOperador: TLabel;
    Label10: TLabel;
    dbedtFC_TOTAL_PAGO: TcxDBCurrencyEdit;
    procedure FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure edtValorFPGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtValorFPGExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtValorFPGEnter(Sender: TObject);
    procedure cxgrdFormasPagamentoEnter(Sender: TObject);
  private
    { Private declarations }
    fCancelado: Boolean;
    procedure ImprimirPagamentosNaTela();
    procedure ImprimirDescontoAcrescimoNaTela(pTipo: string; pValor: Currency);
    procedure ImprimirComprovanteCliente();
    procedure ImprimirComprovanteModelo1();
    procedure ImprimirComprovanteModelo2();
    procedure IncluirPagamentosEfetuados();
    procedure HabilitarDigitacao(pValor: Boolean);
    procedure PreparaMenuAjuda;
    procedure AcrescimoDescontoCupom(pTipo: string);
    procedure ChamaTelaVendedor();
    procedure PagamentoComCheque();
    procedure PagamentoAPrazo();
    procedure PagamentoComCartao();
    procedure MostraMensagemStatus(pAcaoStatus: String);

    var
      vPodeFechar: Boolean;
  public
    { Public declarations }
    procedure EfetuarPagamento(pValor: Currency);
    var
      vMensagemSerieD: string;
  end;

var
  frmManNFCeFinaliza: TfrmManNFCeFinaliza;
  vClienteCodigo: Integer;
  vVendedorNome: string;
  vValorDebito : Currency;
  vComprovanteCliente: TStrings;
  vTemPgtoTEF, vTemComprovanteCliente: Boolean;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente,
  UFrmManClienteAvulso,  UManChequeRecebido, UFrmProdutoNaoCadastrado, UDMPedidoVenda, UClassPedidoVenda;

var
  vCliente: TCliente;
  vCodCliente: Integer;

procedure TfrmManNFCeFinaliza.AcrescimoDescontoCupom(pTipo: string);
var
  vValor: Currency;
begin
  vValor := 0;

//  if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_VALOR.AsCurrency > 0) or (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR.AsCurrency > 0)) then
//  begin
//    UClassCupomFiscal.MostrarMensagem('Operação já realizada.');
//    Exit;
//  end;
//
//  try
//    if (pTipo = 'D') then
//      ParametroAbertura.pString01 := 'Desconto Cupom'
//    else
//      ParametroAbertura.pString01 := 'Acréscimo Cupom';
//
//    ParametroAbertura.pString02 := CurrToStr(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SUB_TOTAL.AsCurrency);
//    ParametroAbertura.pString03 := 'Cupom';
//    FrmDescontoAcrescimoCupom := TFrmDescontoAcrescimoCupom.Create(Self, '', ParametroAbertura);
//
//    if (FrmDescontoAcrescimoCupom.ShowModal = mrOk) then
//    begin
//      if (pTipo = 'D') then
//      begin
//
//        vValor := FrmDescontoAcrescimoCupom.vValor;
//
//        //Calculo quando for porcentagem
//        if (FrmDescontoAcrescimoCupom.vIndicador = '%') then
//          vValor := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency * FrmDescontoAcrescimoCupom.vValor) / 100) - 0.005), 2);
//
//        //Transformo em valor negativo pois ECF pedi valor negativo
//        vValor := (vValor * (-1))
//
//      end
//      else
//      begin
//
//        vValor := FrmDescontoAcrescimoCupom.vValor;
//
//        //Calculo quando for porcentagem
//        if (FrmDescontoAcrescimoCupom.vIndicador = '%') then
//          vValor := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency * FrmDescontoAcrescimoCupom.vValor) / 100) - 0.005), 2);
//
//      end;
//
//      //Passo o valor do descnto ou do acrescimo
//      //DMCupomFiscal.ECFImpressora.SubtotalizaCupom(vValor, '');
//
//      // Aplicar Desconto
//      UClassCupomFiscal.AcrescimoDescontoCupomFiscal(pTipo, FrmDescontoAcrescimoCupom.vIndicador, FrmDescontoAcrescimoCupom.vValor);
//      edtDescAcre.Text := FormatFloat('###,##0.00', vValor);
//
//      // Imprimir Desconto
//      ImprimirDescontoAcrescimoNaTela(pTipo, vValor);
//
//      // Calcular cupom
//      UClassCupomFiscal.CalcularCupomFiscal;
//
//      edtTotalCupom.Text := FormatCurr(',0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency);
//      edtValorFPG.Text := FormatCurr(',0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.AsCurrency);
//
//    end;
//  finally
//    FreeAndNil(FrmDescontoAcrescimoCupom);
//  end;
end;

procedure TfrmManNFCeFinaliza.ChamaTelaVendedor;
begin
//  Application.CreateForm(TfrmManInformarVendedor, frmManInformarVendedor);
//  try
//    if (frmManInformarVendedor.ShowModal = mrOk) then
//    begin
//      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VENDEDOR.AsInteger := DMCupomFiscal.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
//      vVendedorNome := DMCupomFiscal.fdqryPESQUISA_VENDEDORVDR_FANTASIA_APELIDO.AsString;
//    end;
//  finally
//    FreeAndNil(frmManInformarVendedor);
//  end;
end;

procedure TfrmManNFCeFinaliza.cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
var
  vCNPJCPF, vIERG, vBaiCidUF: string;
begin
//  //Tecla [CTRL+S] - Suprimento
//  if ((Shift = [ssCtrl]) and (Key = VK_F5)) then
//  begin
//    Application.CreateForm(TfrmManClienteAvulso, frmManClienteAvulso);
//    try
//      if (frmManClienteAvulso.ShowModal = mrOk) then
//      begin
//        vComprovanteCliente.Add(frmManClienteAvulso.vMensagemAvulso);
//        Key := VK_RETURN;
//      end;
//    finally
//      FreeAndNil(frmManClienteAvulso);
//    end;
//    Exit;
//  end;

  // Tecla Enter = incluir parcela no ECF e Recebimento no Sitema
  if (Key = VK_RETURN) then
  begin
    //Habilitar e desabilitar digitacao
    HabilitarDigitacao(False);

    //Verifica se a forma de pagamento vai ter clietne
    if (DMPedidoVenda.fdqryLISTA_NFCE_FORMA_PGNFCEF_ESPECIE_MOEDA.AsString = 'PZ') then
    begin
      PagamentoAPrazo();
    end
    else
    //Verifica se a forma de pagamento vai ter clietne
    if (DMPedidoVenda.fdqryLISTA_NFCE_FORMA_PGNFCEF_ESPECIE_MOEDA.AsString = 'CH') ////and (TConfiguracaoECF.GetInstance.ECFPermitirLancarCheque = 'S')
    then
    begin
      PagamentoComCheque();
    end
    else
    //Verifica se a forma de pagamento vai ter clietne
    if (DMPedidoVenda.fdqryLISTA_NFCE_FORMA_PGNFCEF_ESPECIE_MOEDA.AsString = 'CC') //// and (TConfiguracaoECF.GetInstance.ECFTemTEF <> 'S'))
    then
    begin
////      if (TConfiguracaoECF.GetInstance.ECFControlaCartaoCredito = 'S') then
////        PagamentoComCartao()
////      else
        IncluirPagamentosEfetuados();
    end
    else
    begin
      IncluirPagamentosEfetuados();
    end;
  end;
end;

procedure TfrmManNFCeFinaliza.cxgrdFormasPagamentoEnter(Sender: TObject);
begin
  MostraMensagemStatus('FORMA PGTO');
end;

procedure TfrmManNFCeFinaliza.edtValorFPGEnter(Sender: TObject);
begin
////  if ((TConfiguracaoECF.GetInstance.ECFPedirVendedor = 'S') and (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VENDEDOR.AsInteger = 0)) then
////  begin
////    Self.Visible := True;
////    ChamaTelaVendedor;
////  end;
  MostraMensagemStatus('RECEBIMENTO');
end;

procedure TfrmManNFCeFinaliza.edtValorFPGExit(Sender: TObject);
begin
//  if ((DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_FALTA.AsCurrency > 0) and (edtValorFPG.Value <= 0)) then
//  begin
//////    UClassPedidoVenda.MostrarMensagem('Valor não pode ser negativo ou zerado.');
//    edtValorFPG.Text := FormatCurr(',0.00', DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_FALTA.AsCurrency);
//    edtValorFPG.SetFocus;
//    exit;
//  end;
//  // Mostra o troco
//  if (edtValorFPG.Value > DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsCurrency) then
//  begin
//    dbedtFC_VALOR_FALTA.Value := 0;
//    dbedtFC_VALOR_TROCO.Value := TGlobal.GetInstance.Arredondar(edtValorFPG.Value - DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_NOTA.AsCurrency, 2)
//  end;
end;

procedure TfrmManNFCeFinaliza.edtValorFPGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Tecla Enter = se não informou valor joga valor total
  if (Key = VK_RETURN) then
  begin
    cxgrdFormasPagamento.SetFocus;
  end;
end;

procedure TfrmManNFCeFinaliza.EfetuarPagamento(pValor: Currency);
var
  vMsgDebitoVendedor: string;
begin
  vMsgDebitoVendedor := EmptyStr;
////  try
////    UClassCupomFiscal.IncluirCupomPagamento(pValor);
////  except
////    on E : Exception do
////    begin
////      if ((E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
////      begin
////        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
////        HabilitarDigitacao(True);
////        edtValorFPG.SetFocus;
////      end;
////    end;
////  end;
end;

procedure TfrmManNFCeFinaliza.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
////  UClassCupomFiscal.FecharQueryPesquisaCliente;
////  vComprovanteCliente.Free;
end;

procedure TfrmManNFCeFinaliza.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
  //Fecho a query de pesquisa do cliente
////  UClassCupomFiscal.FecharQueryPesquisaCliente;
end;

procedure TfrmManNFCeFinaliza.FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
////    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, lblMenuFiscal.Enabled);
    Exit;
  end;
  // F1 - Mostra painel com ajusa para atalho
  if (Key = VK_F1) then
  begin
    PreparaMenuAjuda;
    Exit;
  end;
  // ESC - Voltar pra tela de Cupom
  if (key = VK_ESCAPE) then
  begin
    if not (vTemPgtoTEF) then
    begin
      if (MessageDlg(sLineBreak + 'As Formas de Pgto serão perdidas.' +
                     sLineBreak + 'Deseja realmente sair da Finalização do NFC-e? ', mtConfirmation, mbYesNo, 0) = mrYes)
      then
      begin
        UClassPedidoVenda.ExcluirRecebimentosNFCeEfetuados(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
//        DMPedidoVenda.fdqryTB_PEDIDO_VENDACFI_VALOR_PAGO.AsCurrency := 0;
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency := 0;
//        DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString := 'D';
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VENDEDOR.AsString := EmptyStr;

        //Forço o sistema voltar para situação de digitação
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
        //Comit para atualizar os dados
        if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
          DMPedidoVenda.fdtrnsPedidoVenda.Commit;
        //Volta a editar para não dar erro
        DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;

        vPodeFechar := True;
        ModalResult := mrCancel;
      end;
//      else
//      begin
//        vPodeFechar := False;
//        UClassCupomFiscal.MostrarMensagem('Cupom já foi Sub Totalizado, é necessário finalizá-lo.');
//      end;
    end
    else
    begin
      vPodeFechar := False;
////      UClassCupomFiscal.MostrarMensagem('Cupom já foi Sub Totalizado com Cartão de Crédito, é necessário finalizar ou cancelar.');
    end;

    Exit;
  end;
  //Tecla F2 - Cancela o cupom
  if (Key = VK_F2) then
  begin
////    if (FrmPrincipal.VerificarPermissao('Cancelar Cupom')) then
////    begin
////      FrmPrincipal.CancelarCupomFiscal;
////      ModalResult := mrCancel;
////      vPodeFechar := True;
////    end;
    Exit;
  end;
  // Tecla F7 - Desconto no item
  if (Key = VK_F7)  then
  begin
    //Validar Desconto
////    if (UClassCupomFiscal.RetornarValorAplicarDesc(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger) <= 0) then
////    begin
////      UClassCupomFiscal.MostrarMensagem('Operação não permitida - Itens do CUPOM FISCAL não permitem desconto!');
////      MostraMensagemStatus('RECEBIMENTO');
////      Exit;
////    end;

////    if (FrmPrincipal.vNotaSerieD > 0) then
////      Exit;

    MostraMensagemStatus('DESCONTO');
////    if FrmPrincipal.VerificarPermissao('Desconto Cupom') then
////      AcrescimoDescontoCupom('D');
    MostraMensagemStatus('RECEBIMENTO');
    Exit;
  end;
  // Tecla F11 - Acrescimo no item
  if (Key = VK_F11)  then
  begin
    MostraMensagemStatus('ACRESCIMENTO');
    AcrescimoDescontoCupom('A');
    MostraMensagemStatus('RECEBIMENTO');
    Exit;
  end;
end;

procedure TfrmManNFCeFinaliza.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TfrmManNFCeFinaliza.FormShow(Sender: TObject);
begin
  vPodeFechar            := False;
  vTemPgtoTEF            := False;
  vTemComprovanteCliente := False;
  vClienteCodigo         := 0;
  vVendedorNome          := EmptyStr;
  vMensagemSerieD        := EmptyStr;
  vValorDebito           := 0;

  //Comprovante com os dados
  vComprovanteCliente := TStringList.Create;
  vComprovanteCliente.Clear;

  UclassPedidoVenda.AbrirQueryListaNFCeRecebimentosRealizados;

  // Calcular cupom para garantir valores corretos
  UClassPedidoVenda.CalcularValorPedidoVenda('I');

  edtVolumes.Text := FormatFloat(',0', DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VOLUME.AsInteger);
  edtTotalCupom.Text := FormatCurr(',0.00', DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL.AsCurrency);

  // Mostro o campo de desconto ou acrescimo
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency > 0) then
    edtDescAcre.Text := FormatFloat('##,##0.00', (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency * (-1)))
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsCurrency > 0) then
    edtDescAcre.Text := FormatFloat('##,##0.00', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsCurrency)
  else
  if ((DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO.AsCurrency = 0) And (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO.AsCurrency = 0)) then
    edtDescAcre.Text := '0,00';

  // Abrir query das Formas de Pagamento
  UClassPedidoVenda.AbrirQueryListaFormaPgNFCe(DMPedidoVenda.fdqryTB_NFCE_CONFNFCEC_ID.AsInteger);

  UClassPedidoVenda.AbrirQueryNFCeRecebimentos;

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_PAGO.AsCurrency = 0)  then
  begin
    edtValorFPG.Text := FormatFloat('##,##0.00', DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsCurrency);
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_FALTA.AsFloat := DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsCurrency;
  end;

  edtValorFPG.SetFocus;
end;

procedure TfrmManNFCeFinaliza.HabilitarDigitacao(pValor: Boolean);
begin
  //Desabilito os componentes para não ocorrer o problema de o usuário apertar alguma tecla durante o fechamento
  //e assim travar o sistema
  cxgrdFormasPagamento.Enabled := pValor;
  pnlPgtoDigitacao.Enabled     := pValor;
  pnlPgtoMostra.Enabled        := pValor;
  pnlBotoes.Enabled            := pValor;
end;

procedure TfrmManNFCeFinaliza.ImprimirComprovanteCliente;
begin
  vCliente := UClassCliente.RetornarDadosCliente(vCodCliente);

  //Imprime comprovante para o cliente
////  if (TConfiguracaoECF.FInstance.ECFComprovanteUmParaMuitos <> 'S') then
////    ImprimirComprovanteModelo1()
////  else
////    ImprimirComprovanteModelo2();
end;

procedure TfrmManNFCeFinaliza.ImprimirComprovanteModelo1;
var
  i: Integer;
begin
//  if (DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
//  begin
//    i := 0;
//    vComprovanteCliente := TStringList.Create;
//    DMCupomFiscal.fdqryLISTA_RECEBIMENTO.First;
//    while not(DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Eof) do
//    begin
//      i := i + 1;
//      //Monto comprovante para o cliente
//      vComprovanteCliente.Clear;
//      vComprovanteCliente.Add('Cliente: '  + IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome);
//      vComprovanteCliente.Add('Endereço: ' + vCliente.CliEndereco + ', '  + vCliente.CliNumero);
//      vComprovanteCliente.Add('          ' + vCliente.CliBairro + ' - ' + vCliente.CliCidade.CidNome + ' - ' + vCliente.CliCidade.CidUF);
//      if (vCliente.CliTipoPessoa = 'J') then
//      begin
//        vComprovanteCliente.Add('CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', vCliente.CliCnpjCpf));
//        vComprovanteCliente.Add('Insc. Estadual: ' + vCliente.CliIeRg);
//      end
//      else
//      begin
//        vComprovanteCliente.Add('CPF: ' + TGlobal.GetInstance.FormatarCampo('CPF', vCliente.CliCnpjCpf));
//        vComprovanteCliente.Add('Cart. Identidade: ' + vCliente.CliIeRg);
//      end;
//      vComprovanteCliente.Add('   ');
//      vComprovanteCliente.Add('Reconheco a divida representada pelo');
//      vComprovanteCliente.Add('cupom fiscal de numero ' + DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString);
//      vComprovanteCliente.Add('com vencimento no dia ' + DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString + ',');
//      vComprovanteCliente.Add('no valor a prazo de R$' + FormatFloat('##,###,0.00', DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency) + '.');
//      vComprovanteCliente.Add('   ');
//      vComprovanteCliente.Add('   ');
//      vComprovanteCliente.Add('   ');
//      vComprovanteCliente.Add('Ass: ________________________________________');
//      vComprovanteCliente.Add('   ');
//
//      if (TConfiguracaoECF.GetInstance.ECFImprimirDebitoCliente = 'S') then
//        vComprovanteCliente.Add('Total de debito: ' + FormatFloat('###,##0.00' , vCliente.CliLimiteUtilizado));
//
//      vComprovanteCliente.Add('   ');
//      lMensagemCliente.Caption := 'Imprimindo comprovante ' + FormatFloat('000', i) + ' de ' + FormatFloat('000', DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount);
//      lMensagemCliente.Refresh;
//      DMCupomFiscal.ECFImpressora.RelatorioGerencial(vComprovanteCliente, 1, 0);
//      Sleep(500);
//      DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Next;
//    end;
//  end;
end;

procedure TfrmManNFCeFinaliza.ImprimirComprovanteModelo2;
var
  vValorPrazo: Currency;
  i: Integer;
begin
//  if (DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
//  begin
//    vComprovanteCliente := TStringList.Create;
//    //Monto comprovante para o cliente
//    vComprovanteCliente.Clear;
//    vComprovanteCliente.Add('Cliente: '  + IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome);
//    vComprovanteCliente.Add('Endereco: ' + vCliente.CliEndereco + ', '  + vCliente.CliNumero);
//    vComprovanteCliente.Add('          ' + vCliente.CliBairro + ' - ' + vCliente.CliCidade.CidNome + ' - ' + vCliente.CliCidade.CidUF);
//    if (vCliente.CliTipoPessoa = 'J') then
//    begin
//      vComprovanteCliente.Add('CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', vCliente.CliCnpjCpf));
//      vComprovanteCliente.Add('Insc. Estadual: ' + vCliente.CliIeRg);
//    end
//    else
//    begin
//      vComprovanteCliente.Add('CPF: ' + TGlobal.GetInstance.FormatarCampo('CPF', vCliente.CliCnpjCpf));
//      vComprovanteCliente.Add('Cart. Identidade: ' + vCliente.CliIeRg);
//    end;
//    vComprovanteCliente.Add('   ');
//    vComprovanteCliente.Add('  N. Dcto / Sr' + '       ' +
//                            'Vencimento' + '        ' +
//                            'Vlr Dcto');
//    vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '-', 48));
//    DMCupomFiscal.fdqryLISTA_RECEBIMENTO.First;
//    while not(DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Eof) do
//    begin
//      vValorPrazo := vValorPrazo + DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency;
//      vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString, ' ', 13) + '        ' +
//                              TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString, ' ', 10) + '      ' +
//                              TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('##,##0.00', DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency), ' ', 10));
//      DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Next;
//    end;
//    vComprovanteCliente.Add('   ');
//    vComprovanteCliente.Add('   Reconheco a divida representada pelo');
//    vComprovanteCliente.Add('cupom fiscal de numero ' + DMCupomFiscal.fdqryLISTA_RECEBIMENTOCFI_COO.AsString);
//    vComprovanteCliente.Add('no valor total a prazo de R$' + FormatFloat('##,###,0.00', vValorPrazo) + '.');
//    vComprovanteCliente.Add('   ');
//    vComprovanteCliente.Add('   ');
//    vComprovanteCliente.Add('   ');
//    vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita('Ass: ', '_', 48));
//    vComprovanteCliente.Add('   ');
//
//    lMensagemCliente.Caption := 'Imprimindo comprovante...';
//    lMensagemCliente.Refresh;
//
//    for i := 1 to TConfiguracaoECF.GetInstance.ECFQtdeViasComprovante do
//    begin
//      DMCupomFiscal.ECFImpressora.RelatorioGerencial(vComprovanteCliente, 1, 0);
//      Sleep(500);
//    end;
//
//  end;
end;

procedure TfrmManNFCeFinaliza.ImprimirDescontoAcrescimoNaTela(pTipo: string; pValor: Currency);
begin
end;

procedure TfrmManNFCeFinaliza.ImprimirPagamentosNaTela;
begin

end;

procedure TfrmManNFCeFinaliza.IncluirPagamentosEfetuados;
var
  vMensagem: string;
  vDeuTudoCerto: Boolean;
  vRetornoEcf: Integer;
  vValorSaque, vValorDinheiro, vValorCheque, vValorCartao: Currency;
begin
  vMensagem := EmptyStr;
  vRetornoEcf := 0;
  vValorSaque := 0;
  vValorDinheiro := 0;
  vValorCheque := 0;
  vValorCartao := 0;

  // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_PAGO.AsCurrency < DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsCurrency) then
  begin
    UClassPedidoVenda.IncluirNFCeRecebimentos(edtValorFPG.Value);

    //Atualiza Grid de pagamentos realizados
    cxgrdPgtoEfetuados.Refresh;

    // Calcular Total
    UClassPedidoVenda.CalcularValorPedidoVenda('I');

    edtValorFPG.Text := FormatFloat('###,##0.00', DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_VALOR_FALTA.AsCurrency);
    dbedtFC_TOTAL_PAGO.Refresh;
    dbedtFC_VALOR_FALTA.Refresh;
    dbedtFC_VALOR_TROCO.Refresh;

    //Habilitar e desabilitar digitacao
    HabilitarDigitacao(True);

    edtValorFPG.SetFocus;
  end;

  // Verificar se Valor Pago igual ou maior que Valor Total Finaliza Cupom
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_TOTAL_PAGO.AsCurrency >= DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_TOTAL.AsCurrency) then
  begin
    lMensagemCliente.Caption := 'Finalizando NFC-e.';
    lMensagemCliente.Refresh;

    //Abrir query de pagamentos a realizar
    UClassPedidoVenda.AbrirQueryListaNFCeRecebimentosRealizados;

    DMPedidoVenda.fdqryLISTA_NFCE_RCBTO.First; //Posiciona no primeiro registro da tabela filtrada

    while not(DMPedidoVenda.fdqryLISTA_NFCE_RCBTO.Eof) do
    begin

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);

      //Pode fechar que deu tudo certo
      vPodeFechar := True;
      ModalResult := mrOk;

      if (DMPedidoVenda.fdqryLISTA_NFCE_RCBTONFCER_ESPECIE_MOEDA.AsString = 'DN') then
        vValorDinheiro :=  vValorDinheiro + DMPedidoVenda.fdqryLISTA_NFCE_RCBTONFCER_VALOR_TRANSACAO.AsCurrency;

      if (DMPedidoVenda.fdqryLISTA_NFCE_RCBTONFCER_ESPECIE_MOEDA.AsString = 'CH') then
        vValorCheque :=  vValorCheque + DMPedidoVenda.fdqryLISTA_NFCE_RCBTONFCER_VALOR_TRANSACAO.AsCurrency;

      if (DMPedidoVenda.fdqryLISTA_NFCE_RCBTONFCER_ESPECIE_MOEDA.AsString = 'CC') then
        vValorCartao :=  vValorCartao + DMPedidoVenda.fdqryLISTA_NFCE_RCBTONFCER_VALOR_TRANSACAO.AsCurrency;

      DMPedidoVenda.fdqryLISTA_NFCE_RCBTO.Next;
    end;

    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO.AsCurrency := vValorDinheiro;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE.AsCurrency := vValorCheque;
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO.AsCurrency := vValorCartao;

    lMensagemCliente.Caption := 'NFC-e Finalizado com sucesso.';
    lMensagemCliente.Refresh;

    if vTemComprovanteCliente then
      ImprimirComprovanteCliente();
  end
  else
    vPodeFechar := False;
end;

procedure TfrmManNFCeFinaliza.MostraMensagemStatus(pAcaoStatus: String);
begin
  if (pAcaoStatus = 'RECEBIMENTO') then
  begin
    if (edtValorFPG.Value > 0) then
    begin
      lMensagemCliente.Caption := 'Informe o valor recebido...';
      lMensagemCliente.Refresh;
    end;
  end;

  if (pAcaoStatus = 'DESCONTO') then
  begin
    lMensagemCliente.Caption := 'Informe o valor de Desconto...';
    lMensagemCliente.Refresh;
  end;

  if (pAcaoStatus = 'ACRESCIMO') then
  begin
    lMensagemCliente.Caption := 'Informe o valor de Acréscimo...';
    lMensagemCliente.Refresh;
  end;

  if (pAcaoStatus = 'FORMA PGTO') then
  begin
    lMensagemCliente.Caption := 'Escolha a forma de Pagamento...';
    lMensagemCliente.Refresh;
  end;
end;

procedure TfrmManNFCeFinaliza.PagamentoAPrazo;
var
  vCNPJCPF, vIERG: string;
begin
//  if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) = TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.Value, 2)) then
//  begin
//    HabilitarDigitacao(True);
//    edtValorFPG.SetFocus;
//    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_PAGO.AsCurrency = 0) then
//    begin
//      UClassCupomFiscal.MostrarMensagem('Valor deve ser igual ao Valor da Venda.');
//      edtValorFPG.SetFocus;
//      Exit;
//    end
//    else
//    begin
//      edtValorFPG.SetFocus;
//      Exit;
//      UClassCupomFiscal.MostrarMensagem('Valor deve ser igual ao Valor Restante.');
//    end;
//  end;
//
//  vCodCliente := 0;
//
//  try
//    //Abrir tela de parcelas
//    UClassCupomFiscal.AbrirQueryPesquisaCliente;
//    Application.CreateForm(TfrmManGerarParcelas, frmManGerarParcelas);
//    frmManGerarParcelas.vValorPrazo := edtValorFPG.Value;
//    frmManGerarParcelas.vTipoMoeda  := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString;
//
//    // Abre tela para finalizar Cupom
//    if (frmManGerarParcelas.ShowModal = mrOk) then
//    begin
//      try
//        vCodCliente := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger;
//        vCliente := UClassCliente.RetornarDadosCliente(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger);
//        begin
//          if (vCliente.CliTipoPessoa = 'J') then
//            vCNPJCPF := TGlobal.GetInstance.FormatarCampo('CNPJ', vCliente.CliCnpjCpf)
//          else
//            vCNPJCPF := TGlobal.GetInstance.FormatarCampo('CPF', vCliente.CliCnpjCpf);
//
//          //Dataregis não aceita mais que 8 linhas de rodapé
//          if (TConfiguracaoECF.GetInstance.ECFModelo = 12) then
//          begin
//            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome, 1, 48), ' ', 48));
//            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliEndereco + ', ' + vCliente.CliNumero, 1, 48), ' ', 48));
//            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliBairro, 1, 21) + ' ' + Copy(vCliente.CliCidade.CidNome, 1, 21)  + ' ' + vCliente.CliCidade.CidUF, ' ', 48));
//          end
//          else
//          begin
//            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome, 1, 48), ' ', 48));
//            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.PreencherEspacoDireita(vCNPJCPF, ' ', 23) + ' ' + TGlobal.GetInstance.PreencherEspacoDireita(vCliente.CliIeRg, ' ', 23), ' ', 48));
//            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliEndereco + ', ' + vCliente.CliNumero, 1, 48), ' ', 48));
//            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliBairro, 1, 21) + ' ' + Copy(vCliente.CliCidade.CidNome, 1, 21)  + ' ' + vCliente.CliCidade.CidUF, ' ', 48));
//          end;
//
//          //Mostro total do debito do cliente
//          vValorDebito := 0;
//
//          if (TConfiguracaoECF.GetInstance.ECFImprimirDebitoCliente = 'S') then
//            vValorDebito := TGlobal.GetInstance.Arredondar((edtValorFPG.Value + (vCliente.CliLimiteCredito - (vCliente.CliLimiteDisponivel))), 2);
//
//          IncluirPagamentosEfetuados();
//        end;
//      finally
//        UClassCupomFiscal.FecharQueryPesquisaCliente;
//        FreeAndNil(frmManGerarParcelas);
//        FreeAndNil(vCliente);
//      end;
//    end
//    else
//    begin
//      HabilitarDigitacao(True);
//      DMCupomFiscal.fdqryPESQUISA_FORMA_PGTO.First;
//      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger := TConfiguracaoECF.GetInstance.ECFConsumidorFinal;
//      edtValorFPG.SetFocus;
//    end;
//  except
//    on E : Exception do
//    begin
//      if ((E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
//      begin
//        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
//        Self.Close;
//      end
//      else
//      begin
//        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
//        Self.Close
//      end;
//    end;
//  end;
end;

procedure TfrmManNFCeFinaliza.PagamentoComCartao;
begin
//  Application.CreateForm(TfrmManGerarParcelas, frmManGerarParcelas);
//  try
//    frmManGerarParcelas.vValorPrazo     := edtValorFPG.Value;
//    frmManGerarParcelas.vTipoMoeda      := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString;
//    if (frmManGerarParcelas.ShowModal = mrOk) then
//    begin
//      IncluirPagamentosEfetuados();
//    end
//    else
//    begin
//      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger := 0;
//      HabilitarDigitacao(True);
//      if (pnlResumo.Enabled) then
//        edtValorFPG.SetFocus;
//    end;
//  finally
//    FreeAndNil(frmManGerarParcelas);
//  end;
end;

procedure TfrmManNFCeFinaliza.PagamentoComCheque;
begin
//  try
//    ParametroAbertura.pInteger01 := 0;
//    ParametroAbertura.pInteger02 := 0;                // Cliente
//    ParametroAbertura.pString01  := 'CP.FISCAL';      // Origem
//    ParametroAbertura.pInteger03 := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;                // Id Origem
//    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, 'I', ParametroAbertura);
//    FrmManChequeRecebido.vValor := edtValorFPG.Value;
//    try
//      // Abre tela para finalizar Cupom
//      if (FrmManChequeRecebido.ShowModal = mrOk) then
//      begin
//        IncluirPagamentosEfetuados();
//      end
//      else
//      begin
//        HabilitarDigitacao(True);
//        FreeAndNil(FrmManChequeRecebido);
//        edtValorFPG.SetFocus;
//      end;
//    finally
//      FreeAndNil(FrmManChequeRecebido);
//    end;
//  except
//    on E : Exception do
//    begin
//      if ((E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
//      begin
//        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
//        Self.Close;
//      end
//      else
//      begin
//        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
//        Self.Close
//      end;
//    end;
//  end;
end;

procedure TfrmManNFCeFinaliza.PreparaMenuAjuda;
begin
  pnlMenuAjuda.Visible := not pnlMenuAjuda.Visible;
end;

end.
















