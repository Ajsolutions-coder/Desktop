unit UFrmFinalizarCupomTEF;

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
  TfrmFinalizarCupomTEF = class(TForm)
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
    dbedtFC_TOTAL_PAGO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit;
    pnlCupom: TPanel;
    pnlBotoes: TPanel;
    lblMenuFiscal: TLabel;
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
    procedure edtValorFPGChange(Sender: TObject);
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
    procedure VerificarEstadoECF();

    procedure ImprimirTransacaoCartao();

    var
      vPodeFechar: Boolean;
  public
    { Public declarations }
    procedure EfetuarPagamento(pValor: Currency);
    var
      vMensagemSerieD: string;
  end;

var
  frmFinalizarCupomTEF: TfrmFinalizarCupomTEF;
  vClienteCodigo: Integer;
  vVendedorNome: string;
  vValorDebito : Currency;
  vComprovanteCliente: TStrings;
  vTemPgtoTEF, vTemComprovanteCliente: Boolean;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal, UClassGlobal, UClassConfiguracao,
  UPrincipal, UFrmManGerarParcelas, UClassCliente,
  UFrmManClienteAvulso,
  UManChequeRecebido, UManInformarVendedor, UFrmDescontoAcrescimoCupom,
  UFrmProdutoNaoCadastrado, UDMNotaSerieD, UClassNotaSerieD;

var
  vCliente: TCliente;
  vCodCliente: Integer;

procedure TfrmFinalizarCupomTEF.AcrescimoDescontoCupom(pTipo: string);
var
  vValor: Currency;
begin
  vValor := 0;

  if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_VALOR.AsCurrency > 0) or (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR.AsCurrency > 0)) then
  begin
    UClassCupomFiscal.MostrarMensagem('Operação já realizada.');
    Exit;
  end;

  try
    if (pTipo = 'D') then
      ParametroAbertura.pString01 := 'Desconto Cupom'
    else
      ParametroAbertura.pString01 := 'Acréscimo Cupom';

    ParametroAbertura.pString02 := CurrToStr(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SUB_TOTAL.AsCurrency);
    ParametroAbertura.pString03 := 'Cupom';
    FrmDescontoAcrescimoCupom := TFrmDescontoAcrescimoCupom.Create(Self, '', ParametroAbertura);

    if (FrmDescontoAcrescimoCupom.ShowModal = mrOk) then
    begin
      if (pTipo = 'D') then
      begin

        vValor := FrmDescontoAcrescimoCupom.vValor;

        //Calculo quando for porcentagem
        if (FrmDescontoAcrescimoCupom.vIndicador = '%') then
          vValor := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency * FrmDescontoAcrescimoCupom.vValor) / 100) - 0.005), 2);

        //Transformo em valor negativo pois ECF pedi valor negativo
        vValor := (vValor * (-1))

      end
      else
      begin

        vValor := FrmDescontoAcrescimoCupom.vValor;

        //Calculo quando for porcentagem
        if (FrmDescontoAcrescimoCupom.vIndicador = '%') then
          vValor := TGlobal.GetInstance.Arredondar((((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsCurrency * FrmDescontoAcrescimoCupom.vValor) / 100) - 0.005), 2);

      end;

      //Passo o valor do descnto ou do acrescimo
      //DMCupomFiscal.ECFImpressora.SubtotalizaCupom(vValor, '');

      // Aplicar Desconto
      UClassCupomFiscal.AcrescimoDescontoCupomFiscal(pTipo, FrmDescontoAcrescimoCupom.vIndicador, FrmDescontoAcrescimoCupom.vValor);
      edtDescAcre.Text := FormatFloat('###,##0.00', vValor);

      // Imprimir Desconto
      ImprimirDescontoAcrescimoNaTela(pTipo, vValor);

      // Calcular cupom
      UClassCupomFiscal.CalcularCupomFiscal;

      edtTotalCupom.Text := FormatCurr(',0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency);
      edtValorFPG.Text := FormatCurr(',0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.AsCurrency);

    end;
  finally
    FreeAndNil(FrmDescontoAcrescimoCupom);
  end;
end;

procedure TfrmFinalizarCupomTEF.ChamaTelaVendedor;
begin
  Application.CreateForm(TfrmManInformarVendedor, frmManInformarVendedor);
  try
    if (frmManInformarVendedor.ShowModal = mrOk) then
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VENDEDOR.AsInteger := DMCupomFiscal.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
      vVendedorNome := DMCupomFiscal.fdqryPESQUISA_VENDEDORVDR_FANTASIA_APELIDO.AsString;
    end;
  finally
    FreeAndNil(frmManInformarVendedor);
  end;
end;

procedure TfrmFinalizarCupomTEF.cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
var
  vCNPJCPF, vIERG, vBaiCidUF: string;
begin
  //Tecla [CTRL+S] - Suprimento
  if ((Shift = [ssCtrl]) and (Key = VK_F5)) then
  begin
    Application.CreateForm(TfrmManClienteAvulso, frmManClienteAvulso);
    try
      if (frmManClienteAvulso.ShowModal = mrOk) then
      begin
        vComprovanteCliente.Add(frmManClienteAvulso.vMensagemAvulso);
        Key := VK_RETURN;
      end;
    finally
      FreeAndNil(frmManClienteAvulso);
    end;
    Exit;
  end;

  // Tecla Enter = incluir parcela no ECF e Recebimento no Sitema
  if (Key = VK_RETURN) then
  begin
    //Habilitar e desabilitar digitacao
    HabilitarDigitacao(False);

    //Verifica se a forma de pagamento vai ter clietne
    if (DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString = 'PZ') then
    begin
      PagamentoAPrazo();
    end
    else
    //Verifica se a forma de pagamento vai ter clietne
    if (DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString = 'CH') and
       (TConfiguracaoECF.GetInstance.ECFPermitirLancarCheque = 'S')
    then
    begin
      PagamentoComCheque();
    end
    else
    //Verifica se a forma de pagamento vai ter clietne
    if ((DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString = 'CC') and
       (TConfiguracaoECF.GetInstance.ECFTemTEF <> 'S'))
    then
    begin
      if (TConfiguracaoECF.GetInstance.ECFControlaCartaoCredito = 'S') then
        PagamentoComCartao()
      else
        IncluirPagamentosEfetuados();
    end
    else
    begin
      IncluirPagamentosEfetuados();
    end;
  end;
end;

procedure TfrmFinalizarCupomTEF.cxgrdFormasPagamentoEnter(Sender: TObject);
begin
  MostraMensagemStatus('FORMA PGTO');
end;

procedure TfrmFinalizarCupomTEF.edtValorFPGChange(Sender: TObject);
begin
  // Mostra o troco
  if (edtValorFPG.Value > DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency) then
  begin
    dbedtFC_VALOR_FALTA.Value := 0;
    dbedtFC_VALOR_TROCO.Value := TGlobal.GetInstance.Arredondar(edtValorFPG.Value - DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency, 2)
  end
  else
  begin
    if (edtValorFPG.Value = 0) then
    begin
      dbedtFC_TOTAL_PAGO.Value  := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_PAGO.AsCurrency, 2);
      dbedtFC_VALOR_FALTA.Value := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.AsCurrency, 2);
      dbedtFC_VALOR_TROCO.Value := TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_TROCO.AsCurrency, 2);
    end;
  end;
end;

procedure TfrmFinalizarCupomTEF.edtValorFPGEnter(Sender: TObject);
begin
  if ((TConfiguracaoECF.GetInstance.ECFPedirVendedor = 'S') and (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VENDEDOR.AsInteger = 0)) then
  begin
    Self.Visible := True;
    ChamaTelaVendedor;
  end;
  MostraMensagemStatus('RECEBIMENTO');
end;

procedure TfrmFinalizarCupomTEF.edtValorFPGExit(Sender: TObject);
begin
  if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.AsCurrency > 0) and (edtValorFPG.Value <= 0)) then
  begin
    UClassCupomFiscal.MostrarMensagem('Valor não pode ser negativo ou zerado.');
    edtValorFPG.Text := FormatCurr(',0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.AsCurrency);
    edtValorFPG.SetFocus;
    exit;
  end;
  // Mostra o troco
  if (edtValorFPG.Value > DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency) then
  begin
    dbedtFC_VALOR_FALTA.Value := 0;
    dbedtFC_VALOR_TROCO.Value := TGlobal.GetInstance.Arredondar(edtValorFPG.Value - DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_CUPOM.AsCurrency, 2)
  end;
end;

procedure TfrmFinalizarCupomTEF.edtValorFPGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Tecla Enter = se não informou valor joga valor total
  if (Key = VK_RETURN) then
  begin
    cxgrdFormasPagamento.SetFocus;
  end;
end;

procedure TfrmFinalizarCupomTEF.EfetuarPagamento(pValor: Currency);
var
  vMsgDebitoVendedor: string;
begin
  vMsgDebitoVendedor := EmptyStr;
  try
    UClassCupomFiscal.IncluirCupomPagamento(pValor);
  except
    on E : Exception do
    begin
      if ((E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
      begin
        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
        HabilitarDigitacao(True);
        edtValorFPG.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmFinalizarCupomTEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  UClassCupomFiscal.FecharQueryPesquisaCliente;
  vComprovanteCliente.Free;
  FrmPrincipal.lblNotaSerieD.Visible := False;
  FrmPrincipal.vNotaSerieD := 0;
  FrmPrincipal.vDataSerieD := 0;
end;

procedure TfrmFinalizarCupomTEF.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
  //Fecho a query de pesquisa do cliente
  UClassCupomFiscal.FecharQueryPesquisaCliente;
end;

procedure TfrmFinalizarCupomTEF.FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, lblMenuFiscal.Enabled);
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
                     sLineBreak + 'Deseja realmente sair da Finalização do Cupom? ', mtConfirmation, mbYesNo, 0) = mrYes)
      then
      begin
        UClassCupomFiscal.ExcluirRecebimentosEfetuados(TConfiguracaoECF.GetInstance.ECF_ID, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
        DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO.AsCurrency := 0;
        DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR.AsCurrency := 0;
        DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString := 'D';
        DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VENDEDOR.AsString := EmptyStr;

        //Forço o sistema voltar para situação de digitação
        DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Post;
        //Comit para atualizar os dados
        if (DMCupomfiscal.fdtrnsCupomFiscal.Active) then
          DMCupomfiscal.fdtrnsCupomFiscal.CommitRetaining;
        //Volta a editar para não dar erro
        DMCupomfiscal.fdqryTB_CUPOM_FISCAL.Edit;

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
      UClassCupomFiscal.MostrarMensagem('Cupom já foi Sub Totalizado com Cartão de Crédito, é necessário finalizar ou cancelar.');
    end;

    Exit;
  end;
  //Tecla F2 - Cancela o cupom
  if (Key = VK_F2) then
  begin
    if (FrmPrincipal.VerificarPermissao('Cancelar Cupom')) then
    begin
      FrmPrincipal.CancelarCupomFiscal;
      ModalResult := mrCancel;
      vPodeFechar := True;
    end;
    Exit;
  end;
  // Tecla F7 - Desconto no item
  if (Key = VK_F7)  then
  begin
    //Validar Desconto

    if (TConfiguracaoECF.GetInstance.ECFPermitirDescontoPromocao <> 'S') then
    begin
      if (UClassCupomFiscal.RetornarValorAplicarDesc(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger) <= 0) then
      begin
        UClassCupomFiscal.MostrarMensagem('Operação não permitida - Itens do CUPOM FISCAL não permitem desconto!');
        MostraMensagemStatus('RECEBIMENTO');
        Exit;
      end;
    end;

    if (FrmPrincipal.vNotaSerieD > 0) then
      Exit;

    MostraMensagemStatus('DESCONTO');

    if FrmPrincipal.VerificarPermissao('Desconto Cupom') then
      AcrescimoDescontoCupom('D');

    MostraMensagemStatus('RECEBIMENTO');
    Exit;
  end;
  // Tecla F11 - Acrescimo no item
  if (Key = VK_F11)  then
  begin
    if (FrmPrincipal.vNotaSerieD > 0) then
      Exit;

    MostraMensagemStatus('ACRESCIMENTO');
    AcrescimoDescontoCupom('A');
    MostraMensagemStatus('RECEBIMENTO');
    Exit;
  end;
end;

procedure TfrmFinalizarCupomTEF.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TfrmFinalizarCupomTEF.FormShow(Sender: TObject);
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

  // Calcular cupom para garantir valores corretos
  UClassCupomFiscal.CalcularCupomFiscal;
  edtVolumes.Text := FormatFloat(',0', DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VOLUME.AsInteger);
  edtTotalCupom.Text := FormatCurr(',0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency);

  // Calcula total serie d
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_NF.AsInteger > 0) then
    UClassNotaSerieD.CalcularSerieD;

  // Mostro o campo de desconto ou acrescimo
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR.AsCurrency > 0) then
    edtDescAcre.Text := FormatFloat('##,##0.00', (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_TOTAL.AsCurrency * (-1)))
  else
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_VALOR.AsCurrency > 0) then
    edtDescAcre.Text := FormatFloat('##,##0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_TOTAL.AsCurrency)
  else
  if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR.AsCurrency = 0) And (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_VALOR.AsCurrency = 0)) then
    edtDescAcre.Text := '0,00';

  // Abrir query das Formas de Pagamento
  UClassCupomFiscal.AbrirQueryFormaPagtoECF(TConfiguracaoECF.GetInstance.ECF_ID);

  //Atualiza tabela
  UClassCupomFiscal.AbrirQueryListaPgtosEfetuados(TConfiguracaoECF.GetInstance.ECF_ID, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);

  edtValorFPG.Text := FormatCurr(',0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.AsCurrency);
  edtValorFPG.SetFocus;

  // Se cupom já sub totalizado Imprime Pagamentos
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString = 'S') then
  begin
    DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.First;
    while not(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Eof) do
    begin
      // Imprimir na Tela
      ImprimirPagamentosNaTela;
      DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.Next;
    end;
  end;

  //Inicializar o TEF
  if (TConfiguracaoECF.GetInstance.ECFTemTEF = 'S') then
  begin
    try
      if (DMCupomFiscal.ECFTransacaoTEF.Inicializado(TACBrTEFDTipo(4)) = False) then
        DMCupomFiscal.ECFTransacaoTEF.Inicializar(TACBrTEFDTipo(4));
    except
      on E : Exception do
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk], 0);
    end;
  end;

end;

procedure TfrmFinalizarCupomTEF.HabilitarDigitacao(pValor: Boolean);
begin
  //Desabilito os componentes para não ocorrer o problema de o usuário apertar alguma tecla durante o fechamento
  //e assim travar o sistema
  cxgrdFormasPagamento.Enabled := pValor;
  pnlPgtoDigitacao.Enabled     := pValor;
  pnlPgtoMostra.Enabled        := pValor;
  pnlBotoes.Enabled            := pValor;
end;

procedure TfrmFinalizarCupomTEF.ImprimirComprovanteCliente;
begin
  vCliente := UClassCliente.RetornarDadosCliente(vCodCliente);

  //Imprime comprovante para o cliente
  if (TConfiguracaoECF.FInstance.ECFComprovanteUmParaMuitos <> 'S') then
    ImprimirComprovanteModelo1()
  else
    ImprimirComprovanteModelo2();
end;

procedure TfrmFinalizarCupomTEF.ImprimirComprovanteModelo1;
var
  i: Integer;
begin
  if (DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
  begin
    i := 0;
    vComprovanteCliente := TStringList.Create;
    DMCupomFiscal.fdqryLISTA_RECEBIMENTO.First;
    while not(DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      i := i + 1;
      //Monto comprovante para o cliente
      vComprovanteCliente.Clear;
      vComprovanteCliente.Add('Cliente: '  + IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome);
      vComprovanteCliente.Add('Endereço: ' + vCliente.CliEndereco + ', '  + vCliente.CliNumero);
      vComprovanteCliente.Add('          ' + vCliente.CliBairro + ' - ' + vCliente.CliCidade.CidNome + ' - ' + vCliente.CliCidade.CidUF);
      if (vCliente.CliTipoPessoa = 'J') then
      begin
        vComprovanteCliente.Add('CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', vCliente.CliCnpjCpf));
        vComprovanteCliente.Add('Insc. Estadual: ' + vCliente.CliIeRg);
      end
      else
      begin
        vComprovanteCliente.Add('CPF: ' + TGlobal.GetInstance.FormatarCampo('CPF', vCliente.CliCnpjCpf));
        vComprovanteCliente.Add('Cart. Identidade: ' + vCliente.CliIeRg);
      end;
      vComprovanteCliente.Add('   ');
      vComprovanteCliente.Add('Reconheco a divida representada pelo');
      vComprovanteCliente.Add('cupom fiscal de numero ' + DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString);
      vComprovanteCliente.Add('com vencimento no dia ' + DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString + ',');
      vComprovanteCliente.Add('no valor a prazo de R$' + FormatFloat('##,###,0.00', DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency) + '.');
      vComprovanteCliente.Add('   ');
      vComprovanteCliente.Add('   ');
      vComprovanteCliente.Add('   ');
      vComprovanteCliente.Add('Ass: ________________________________________');
      vComprovanteCliente.Add('   ');

      if (TConfiguracaoECF.GetInstance.ECFImprimirDebitoCliente = 'S') then
        vComprovanteCliente.Add('Total de debito: ' + FormatFloat('###,##0.00' , vCliente.CliLimiteUtilizado));

      vComprovanteCliente.Add('   ');
      lMensagemCliente.Caption := 'Imprimindo comprovante ' + FormatFloat('000', i) + ' de ' + FormatFloat('000', DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount);
      lMensagemCliente.Refresh;
      DMCupomFiscal.ECFImpressora.RelatorioGerencial(vComprovanteCliente, 1, 0);
      Sleep(500);
      DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Next;
    end;
  end;
end;

procedure TfrmFinalizarCupomTEF.ImprimirComprovanteModelo2;
var
  vValorPrazo: Currency;
  i: Integer;
begin
  if (DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
  begin
    vComprovanteCliente := TStringList.Create;
    //Monto comprovante para o cliente
    vComprovanteCliente.Clear;
    vComprovanteCliente.Add('Cliente: '  + IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome);
    vComprovanteCliente.Add('Endereco: ' + vCliente.CliEndereco + ', '  + vCliente.CliNumero);
    vComprovanteCliente.Add('          ' + vCliente.CliBairro + ' - ' + vCliente.CliCidade.CidNome + ' - ' + vCliente.CliCidade.CidUF);
    if (vCliente.CliTipoPessoa = 'J') then
    begin
      vComprovanteCliente.Add('CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', vCliente.CliCnpjCpf));
      vComprovanteCliente.Add('Insc. Estadual: ' + vCliente.CliIeRg);
    end
    else
    begin
      vComprovanteCliente.Add('CPF: ' + TGlobal.GetInstance.FormatarCampo('CPF', vCliente.CliCnpjCpf));
      vComprovanteCliente.Add('Cart. Identidade: ' + vCliente.CliIeRg);
    end;
    vComprovanteCliente.Add('   ');
    vComprovanteCliente.Add('  N. Dcto / Sr' + '       ' +
                            'Vencimento' + '        ' +
                            'Vlr Dcto');
    vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoEsquerda(' ', '-', 48));
    DMCupomFiscal.fdqryLISTA_RECEBIMENTO.First;
    while not(DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      vValorPrazo := vValorPrazo + DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency;
      vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_DOCUMENTO.AsString, ' ', 13) + '        ' +
                              TGlobal.GetInstance.PreencherEspacoEsquerda(DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO.AsString, ' ', 10) + '      ' +
                              TGlobal.GetInstance.PreencherEspacoEsquerda(FormatCurr('##,##0.00', DMCupomFiscal.fdqryLISTA_RECEBIMENTOREC_VALOR.AsCurrency), ' ', 10));
      DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Next;
    end;
    vComprovanteCliente.Add('   ');
    vComprovanteCliente.Add('   Reconheco a divida representada pelo');
    vComprovanteCliente.Add('cupom fiscal de numero ' + DMCupomFiscal.fdqryLISTA_RECEBIMENTOCFI_COO.AsString);
    vComprovanteCliente.Add('no valor total a prazo de R$' + FormatFloat('##,###,0.00', vValorPrazo) + '.');
    vComprovanteCliente.Add('   ');
    vComprovanteCliente.Add('   ');
    vComprovanteCliente.Add('   ');
    vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita('Ass: ', '_', 48));
    vComprovanteCliente.Add('   ');

    lMensagemCliente.Caption := 'Imprimindo comprovante...';
    lMensagemCliente.Refresh;

    for i := 1 to TConfiguracaoECF.GetInstance.ECFQtdeViasComprovante do
    begin
      DMCupomFiscal.ECFImpressora.RelatorioGerencial(vComprovanteCliente, 1, 0);
      Sleep(500);
    end;

  end;
end;

procedure TfrmFinalizarCupomTEF.ImprimirDescontoAcrescimoNaTela(pTipo: string; pValor: Currency);
begin
end;

procedure TfrmFinalizarCupomTEF.ImprimirPagamentosNaTela;
begin

end;

procedure TfrmFinalizarCupomTEF.ImprimirTransacaoCartao;
begin
  vComprovanteCliente := TStringList.Create;
  vComprovanteCliente.Add('   TRANSAÇÃO EFETUADA COM SUCESSO');
  DMCupomFiscal.ECFImpressora.RelatorioGerencial(vComprovanteCliente, 1, 0);
end;

procedure TfrmFinalizarCupomTEF.IncluirPagamentosEfetuados;
var
  vMensagem: string;
  vDeuTudoCerto: Boolean;
  vRetornoEcf: Integer;
  vValorSaque: Currency;
begin
  vMensagem := EmptyStr;
  vRetornoEcf := 0;

  try
    // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO.AsCurrency < DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency) then
    begin
      //Se for TEF faço a transação
      if ((DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_TEF.AsString = 'S') and (TConfiguracaoECF.GetInstance.ECFTemTEF = 'S')) then
      begin

        vDeuTudoCerto := DMCupomFiscal.ECFTransacaoTEF.CRT(edtValorFPG.Value,
                                                           DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_INDICE.AsString,
                                                           DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_COO.AsString);

        //Transação TEF deu certo
        if vDeuTudoCerto then
        begin
          vValorSaque := TGlobal.GetInstance.EmpVlrSaqueTEF;
          UClassCupomFiscal.IncluirCupomPagamentoEfetuado(edtValorFPG.Value, vValorSaque);
          TGlobal.GetInstance.EmpVlrSaqueTEF := 0;
        end;
      end
      else
        UClassCupomFiscal.IncluirCupomPagamentoEfetuado(edtValorFPG.Value);

      //Atualiza Grid de pagamentos realizados
      cxgrdPgtoEfetuados.Refresh;

      // Calcular Total
      UClassCupomFiscal.CalcularCupomFiscal;

      edtValorFPG.Text := CurrToStr(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.AsCurrency);
      dbedtFC_TOTAL_PAGO.Refresh;
      dbedtFC_VALOR_FALTA.Refresh;
      dbedtFC_VALOR_TROCO.Refresh;

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(True);

      edtValorFPG.SetFocus;
    end;
  except
    on E : Exception do
    begin
      if ((E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
      begin
        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
        HabilitarDigitacao(True);
        edtValorFPG.SetFocus;
      end;
    end;
  end;

  try
    // Verificar se Valor Pago igual ou maior que Valor Total Finaliza Cupom
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO.AsCurrency >= DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency) then
    begin
      //Atualizo o status do ecf
      VerificarEstadoECF;

      lMensagemCliente.Caption := 'Finalizando cupom.';
      lMensagemCliente.Refresh;

      //Abrir query de pagamentos a realizar
      UClassCupomFiscal.AbrirQueryRealizaPgtos(TConfiguracaoECF.GetInstance.ECF_ID, DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);

      DMCupomFiscal.fdqryREALIZA_PGTO.First; //Posiciona no primeiro registro da tabela filtrada

      while not(DMCupomFiscal.fdqryREALIZA_PGTO.Eof) do
      begin

        //Mostra troco na tela de venda
        if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_TROCO.AsCurrency > 0) then
          FrmPrincipal.lblMensagem.Caption := 'TROCO: ' + FormatCurr('R$ 0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_TROCO.AsCurrency)
        else
          FrmPrincipal.lblMensagem.Caption := EmptyStr;

        //Habilitar e desabilitar digitacao
        HabilitarDigitacao(False);

        if (DMCupomFiscal.fdqryREALIZA_PGTOCFPG_ESPECIE_MOEDA.AsString = 'PZ') then
          vTemComprovanteCliente := True;

        UClassCupomFiscal.IncluirCupomPagamentoTEF(DMCupomFiscal.fdqryREALIZA_PGTOECFF_INDICE.AsString,
                                                   DMCupomFiscal.fdqryREALIZA_PGTOCFPG_TEF.AsString,
                                                   edtDescAcre.Text,
                                                   DMCupomFiscal.fdqryREALIZA_PGTOCFPG_VALOR.AsCurrency);

        //Pode fechar que deu tudo certo
        vPodeFechar := True;
        ModalResult := mrOk;

        //Pode abrir gerencial
        If (DMCupomFiscal.fdqryREALIZA_PGTOCFPG_TEF.AsString = 'S') then
          vTemPgtoTEF := True;

        DMCupomFiscal.fdqryREALIZA_PGTO.Next;
      end;

      //Imprimir identificação seríe D
      if (FrmPrincipal.vNotaSerieD > 0) then
        vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita('NF: ' + TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(FrmPrincipal.vNotaSerieD), '0', 6), ' ', 48));

      //Imprimir débito cliente e nome do vendedor
      if ((vVendedorNome <> EmptyStr) or (vValorDebito > 0)) then
      begin
        if (vValorDebito > 0) then
          vMensagem := TGlobal.GetInstance.PreencherEspacoDireita('DEBITO TOTAL: ' + FormatCurr(',#0.00', vValorDebito), ' ', 24) + '  ';

        if (TConfiguracaoECF.GetInstance.ECFModelo <> 12) then
        begin
        if (vVendedorNome <> EmptyStr) then
          vMensagem := vMensagem + TGlobal.GetInstance.PreencherEspacoDireita('VEND.: ' + Copy(vVendedorNome, 1, 15), ' ', 22);
        end;

        vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(vMensagem, ' ', 48));
      end;

      //Mensagem Promocional
      if (TConfiguracaoECF.GetInstance.ECFModelo <> 12) then
      begin
        if (TConfiguracaoECF.GetInstance.ECFMensagemRodape <> EmptyStr) then
          vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Trim(Copy(TConfiguracaoECF.GetInstance.ECFMensagemRodape, 1, 48)), ' ', 48));
      end;

      //Finaliza cupom
      UClassCupomFiscal.FinalizarCupom(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Uf, vComprovanteCliente.Text,
                                       DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_TOTAL.AsCurrency,
                                       DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_ESTADUAL.AsCurrency,
                                       DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_MUNICIPAL.AsCurrency);

      lMensagemCliente.Caption := 'Cupom Finalizado com sucesso.';
      lMensagemCliente.Refresh;

      if vTemComprovanteCliente then
      begin
        ImprimirComprovanteCliente();
        //ImprimirTransacaoCartao;
      end;

      if vTemPgtoTEF then
      begin
        DMCupomFiscal.ECFTransacaoTEF.ImprimirTransacoesPendentes;
        ImprimirTransacaoCartao;
      end;

    end
    else
      vPodeFechar := False;

  except
    on E : Exception do
    begin
      if ((E.Message = vMensagemECFDesligado) or (E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
      begin
        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
        HabilitarDigitacao(True);
        edtValorFPG.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmFinalizarCupomTEF.MostraMensagemStatus(pAcaoStatus: String);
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

procedure TfrmFinalizarCupomTEF.PagamentoAPrazo;
var
  vCNPJCPF, vIERG: string;
begin
  if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) = TGlobal.GetInstance.Arredondar(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.Value, 2)) then
  begin
    HabilitarDigitacao(True);
    edtValorFPG.SetFocus;
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_PAGO.AsCurrency = 0) then
    begin
      UClassCupomFiscal.MostrarMensagem('Valor deve ser igual ao Valor da Venda.');
      edtValorFPG.SetFocus;
      Exit;
    end
    else
    begin
      edtValorFPG.SetFocus;
      Exit;
      UClassCupomFiscal.MostrarMensagem('Valor deve ser igual ao Valor Restante.');
    end;
  end;

  vCodCliente := 0;

  try
    //Abrir tela de parcelas
    UClassCupomFiscal.AbrirQueryPesquisaCliente;
    Application.CreateForm(TfrmManGerarParcelas, frmManGerarParcelas);
    frmManGerarParcelas.vValorPrazo := edtValorFPG.Value;
    frmManGerarParcelas.vTipoMoeda  := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString;

    // Abre tela para finalizar Cupom
    if (frmManGerarParcelas.ShowModal = mrOk) then
    begin
      try
        vCodCliente := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger;
        vCliente := UClassCliente.RetornarDadosCliente(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger);
        begin
          if (vCliente.CliTipoPessoa = 'J') then
            vCNPJCPF := TGlobal.GetInstance.FormatarCampo('CNPJ', vCliente.CliCnpjCpf)
          else
            vCNPJCPF := TGlobal.GetInstance.FormatarCampo('CPF', vCliente.CliCnpjCpf);

          //Dataregis não aceita mais que 8 linhas de rodapé
          if (TConfiguracaoECF.GetInstance.ECFModelo = 12) then
          begin
            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome, 1, 48), ' ', 48));
            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliEndereco + ', ' + vCliente.CliNumero, 1, 48), ' ', 48));
            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliBairro, 1, 21) + ' ' + Copy(vCliente.CliCidade.CidNome, 1, 21)  + ' ' + vCliente.CliCidade.CidUF, ' ', 48));
          end
          else
          begin
            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome, 1, 48), ' ', 48));
            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.PreencherEspacoDireita(vCNPJCPF, ' ', 23) + ' ' + TGlobal.GetInstance.PreencherEspacoDireita(vCliente.CliIeRg, ' ', 23), ' ', 48));
            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliEndereco + ', ' + vCliente.CliNumero, 1, 48), ' ', 48));
            vComprovanteCliente.Add(TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliBairro, 1, 21) + ' ' + Copy(vCliente.CliCidade.CidNome, 1, 21)  + ' ' + vCliente.CliCidade.CidUF, ' ', 48));
          end;

          //Mostro total do debito do cliente
          vValorDebito := 0;

          if (TConfiguracaoECF.GetInstance.ECFImprimirDebitoCliente = 'S') then
            vValorDebito := TGlobal.GetInstance.Arredondar((edtValorFPG.Value + (vCliente.CliLimiteCredito - (vCliente.CliLimiteDisponivel))), 2);

          IncluirPagamentosEfetuados();
        end;
      finally
        UClassCupomFiscal.FecharQueryPesquisaCliente;
        FreeAndNil(frmManGerarParcelas);
        FreeAndNil(vCliente);
      end;
    end
    else
    begin
      HabilitarDigitacao(True);
      DMCupomFiscal.fdqryPESQUISA_FORMA_PGTO.First;
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger := TConfiguracaoECF.GetInstance.ECFConsumidorFinal;
      edtValorFPG.SetFocus;
    end;
  except
    on E : Exception do
    begin
      if ((E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
      begin
        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
        Self.Close;
      end
      else
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
        Self.Close
      end;
    end;
  end;
end;

procedure TfrmFinalizarCupomTEF.PagamentoComCartao;
begin
  Application.CreateForm(TfrmManGerarParcelas, frmManGerarParcelas);
  try
    frmManGerarParcelas.vValorPrazo     := edtValorFPG.Value;
    frmManGerarParcelas.vTipoMoeda      := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString;
    if (frmManGerarParcelas.ShowModal = mrOk) then
    begin
      IncluirPagamentosEfetuados();
    end
    else
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger := 0;
      HabilitarDigitacao(True);
      if (pnlResumo.Enabled) then
        edtValorFPG.SetFocus;
    end;
  finally
    FreeAndNil(frmManGerarParcelas);
  end;
end;

procedure TfrmFinalizarCupomTEF.PagamentoComCheque;
begin
  try
    ParametroAbertura.pInteger01 := 0;
    ParametroAbertura.pInteger02 := 0;                // Cliente
    ParametroAbertura.pString01  := 'CP.FISCAL';      // Origem
    ParametroAbertura.pInteger03 := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger;                // Id Origem
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, 'I', ParametroAbertura);
    FrmManChequeRecebido.vValor := edtValorFPG.Value;
    try
      // Abre tela para finalizar Cupom
      if (FrmManChequeRecebido.ShowModal = mrOk) then
      begin
        IncluirPagamentosEfetuados();
      end
      else
      begin
        HabilitarDigitacao(True);
        FreeAndNil(FrmManChequeRecebido);
        edtValorFPG.SetFocus;
      end;
    finally
      FreeAndNil(FrmManChequeRecebido);
    end;
  except
    on E : Exception do
    begin
      if ((E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
      begin
        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
        Self.Close;
      end
      else
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
        Self.Close
      end;
    end;
  end;
end;

procedure TfrmFinalizarCupomTEF.PreparaMenuAjuda;
begin
  pnlMenuAjuda.Visible := not pnlMenuAjuda.Visible;
end;

procedure TfrmFinalizarCupomTEF.VerificarEstadoECF;
var
  vDataMovimento, vDataImpressora: string;
begin
  vDataMovimento  := EmptyStr;
  vDataImpressora := EmptyStr;
  FrmPrincipal.vStatusECF := estDesconhecido;
  FrmPrincipal.vStatusECF := DMCupomFiscal.ECFImpressora.Estado;
  FrmPrincipal.vECFStatus := 'LIBERADO';
  if (FrmPrincipal.vStatusECF = estBloqueada) then
  begin
    FrmPrincipal.lblMensagem.Caption := 'Reduçao Z já emitida, ECF bloqueado até as 00:00.';
    vPediSuprimento := False;
    FrmPrincipal.vECFStatus      := 'BLOQUEADO';
  end
  else
  if (FrmPrincipal.vStatusECF = estRequerZ) then
  begin
    FrmPrincipal.lblMensagem.Caption := 'Reducao Z pendente. Tecle F8 para emitir e liberar o ECF para vender.';
    vPediSuprimento := True;
    FrmPrincipal.vECFStatus      := 'BLOQUEADO';
  end
  else
  if (FrmPrincipal.vStatusECF = estRequerX) then
  begin
    FrmPrincipal.lblMensagem.Caption := 'Esta impressora requer Leitura X todo inicio de dia. Imprima uma Leitura X para poder vender.';
    vPediSuprimento := True;
    FrmPrincipal.vECFStatus := 'LIBERADO';
  end
  else
  if (FrmPrincipal.vStatusECF = estNaoInicializada) then
  begin
    FrmPrincipal.lblMensagem.Caption := 'Impressora desligada ou sem comunicação.';
    vPediSuprimento := False;
    FrmPrincipal.vECFStatus      := 'DESLIGADO';
  end
  else
  if (FrmPrincipal.vStatusECF = estVenda) then
  begin
    vDataMovimento  := FormatDateTime('dd/mm/yyyy', DMCupomFiscal.ECFImpressora.DataMovimento);
    vDataImpressora := FormatDateTime('dd/mm/yyyy', DMCupomFiscal.ECFImpressora.DataHora);
    if (vDataMovimento <> vDataImpressora) then
    begin
      FrmPrincipal.lblMensagem.Caption := 'Existe cupom em aberto. Cancele o mesmo para continuar.';
      vPediSuprimento := False;
      FrmPrincipal.vECFStatus      := 'CUPOM ABERTO';
    end;
  end;
  FrmPrincipal.statPrincipal.Refresh;
end;

end.


















