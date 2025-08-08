unit UFrmFinalizarCupom;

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
  dxSkinOffice2013LightGray, cxCustomData, cxFilter, cxData, Vcl.Mask;

type
  TFrmFinalizarCupom = class(TForm)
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
    mmoFormasPagas: TMemo;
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
    procedure FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure edtValorFPGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure edtValorFPGExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtValorFPGChange(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirPagamentosNaTela();
    procedure ImprimirDescontoAcrescimoNaTela(pTipo: string; pValor: Currency);
    procedure EfetuarPagamento();
    procedure HabilitarDigitacao(pValor: Boolean);
    procedure PreparaMenuAjuda;
    procedure AcrescimoDescontoCupom(pTipo: string);
    procedure ChamaTelaVendedor();
    var
      vPodeFechar: Boolean;
  public
    { Public declarations }
    var
      vMensagemRodape, vMensagemSerieD: string;
  end;

var
  FrmFinalizarCupom: TFrmFinalizarCupom;
  vClienteCodigo: Integer;
  vVendedorNome: string;
  vValorDebito : Currency;
  vComprovanteCliente: TStrings;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal, UClassGlobal, UClassConfiguracao,
  UPrincipal, UFrmManGerarParcelas, UClassCliente,
  UFrmManClienteAvulso,
  UManChequeRecebido, UManInformarVendedor, UFrmDescontoAcrescimoCupom,
  UFrmProdutoNaoCadastrado;

var
  vCliente: TCliente;

procedure TFrmFinalizarCupom.AcrescimoDescontoCupom(pTipo: string);
var
  vValor: Currency;
begin
  vValor := 0;
  if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_TOTAL_PAGO.AsCurrency > 0)) then
  begin
    UClassCupomFiscal.MostrarMensagem('Cupom Fiscal Sub Totalizado.');
    Exit;
  end;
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

    ParametroAbertura.pString02 := DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_SUBTOTAL_CUPOM.AsString;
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
      DMCupomFiscal.ECFImpressora.SubtotalizaCupom(vValor, '');
      // Aplicar Desconto
      UClassCupomFiscal.AcrescimoDescontoCupomFiscal(pTipo, FrmDescontoAcrescimoCupom.vIndicador, FrmDescontoAcrescimoCupom.vValor);
      edtDescAcre.Text := FormatCurr('###,##0.00', vValor);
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

procedure TFrmFinalizarCupom.ChamaTelaVendedor;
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

procedure TFrmFinalizarCupom.cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(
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
        vMensagemRodape := frmManClienteAvulso.vMensagemAvulso;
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
      try
        try
          //Abrir tela pesquisa produto
          Application.CreateForm(TfrmManGerarParcelas, frmManGerarParcelas);
          frmManGerarParcelas.vValorPrazo := edtValorFPG.Value;
          // Abre tela para finalizar Cupom
          if (frmManGerarParcelas.ShowModal = mrOk) then
          begin
            try
              vCliente := UClassCliente.RetornarDadosCliente(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger);
              //Monto mensagem com os dados do cliente
              if (vCliente.CliTipoPessoa = 'J') then
                vCNPJCPF := TGlobal.GetInstance.FormatarCampo('CNPJ', vCliente.CliCnpjCpf)
              else
                vCNPJCPF := TGlobal.GetInstance.FormatarCampo('CPF', vCliente.CliCnpjCpf);

              vBaiCidUF := Copy(vCliente.CliBairro, 1, 21) + ' ' + Copy(vCliente.CliCidade.CidNome, 1, 21)  + ' ' + vCliente.CliCidade.CidUF;

              //Dataregis não aceita mais que 8 linhas de rodapé
              if (TConfiguracaoECF.GetInstance.ECFModelo = 12) then
              begin
                vMensagemRodape := (TGlobal.GetInstance.PreencherEspacoDireita(Copy(IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome, 1, 46), ' ', 47) + sLineBreak +
                                    TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliEndereco + ', ' + vCliente.CliNumero, 1, 47), ' ', 48) + sLineBreak +
                                    TGlobal.GetInstance.PreencherEspacoDireita(vBaiCidUF, ' ', 48));
              end
              else
              begin
                vMensagemRodape := (TGlobal.GetInstance.PreencherEspacoDireita(Copy(IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome, 1, 46), ' ', 47) + sLineBreak +
                                    TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.PreencherEspacoDireita(vCNPJCPF, ' ', 23) + ' ' + TGlobal.GetInstance.PreencherEspacoDireita(vCliente.CliIeRg, ' ', 23), ' ', 48)  + sLineBreak +
                                    TGlobal.GetInstance.PreencherEspacoDireita(Copy(vCliente.CliEndereco + ', ' + vCliente.CliNumero, 1, 47), ' ', 48) + sLineBreak +
                                    TGlobal.GetInstance.PreencherEspacoDireita(vBaiCidUF, ' ', 48));
              end;
              //Mostro total do debito do cliente
              vValorDebito := 0;

              if (TConfiguracaoECF.GetInstance.ECFImprimirDebitoCliente = 'S') then
                vValorDebito := TGlobal.GetInstance.Arredondar((edtValorFPG.Value + (vCliente.CliLimiteCredito - (vCliente.CliLimiteDisponivel))), 2);

              if ((vCliente.CliLimiteDisponivel - edtValorFPG.Value) < 0) then
              begin
                if not(FrmPrincipal.VerificarPermissao('Liberar Venda')) then
                begin
                  UClassCupomFiscal.FecharQueryPesquisaCliente;
                  FreeAndNil(frmManGerarParcelas);
                  FreeAndNil(vCliente);
                  HabilitarDigitacao(True);
                  DMCupomFiscal.fdqryPESQUISA_FORMA_PGTO.First;
                  edtValorFPG.SetFocus;
                  Exit;
                end;
              end;
              //Efetuo o pagamento
              EfetuarPagamento();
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
            edtValorFPG.SetFocus;
          end;
        finally
          if (DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString = 'PZ') then
            vComprovanteCliente.Free;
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
    end
    else
    //Verifica se a forma de pagamento vai ter clietne
    if (DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString = 'CH') and
       (TConfiguracaoECF.GetInstance.ECFPermitirLancarCheque = 'S')
    then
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
            //Efetuo o pagamento
            EfetuarPagamento();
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
    end
    else
      EfetuarPagamento();
  end;
end;

procedure TFrmFinalizarCupom.edtValorFPGChange(Sender: TObject);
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

procedure TFrmFinalizarCupom.edtValorFPGExit(Sender: TObject);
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

procedure TFrmFinalizarCupom.edtValorFPGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Tecla Enter = se não informou valor joga valor total
  if (Key = VK_RETURN) then
  begin
    cxgrdFormasPagamento.SetFocus;
  end;
end;

procedure TFrmFinalizarCupom.EfetuarPagamento;
var
  vMsgDebitoVendedor: string;
  vValorPrazo: Currency;
  vQtdeVias, i: Integer;
begin
  vMsgDebitoVendedor := EmptyStr;
  vValorPrazo        := 0;

  if (TConfiguracaoECF.GetInstance.ECFQtdeViasComprovante > 0) then
    vQtdeVias := TConfiguracaoECF.GetInstance.ECFQtdeViasComprovante
  else
    vQtdeVias := 1;

  try
    // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO.AsCurrency < DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency) then
    begin
      UClassCupomFiscal.IncluirCupomPagamento(edtValorFPG.Value);
      // Mudar status para sub Totalizado
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_SITUACAO.AsString = 'D') then
        UClassCupomFiscal.MudarStatusCupom('S');
      // Calcular Total
      UClassCupomFiscal.CalcularCupomFiscal;
      // Imprimir na Tela
      ImprimirPagamentosNaTela;
      edtValorFPG.Text := CurrToStr(DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_FALTA.AsCurrency);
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
      //Mostra troco na tela de venda
      if (DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_TROCO.AsCurrency > 0) then
        FrmPrincipal.lblMensagem.Caption := 'TROCO: ' + FormatCurr('R$ 0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VALOR_TROCO.AsCurrency)
      else
        FrmPrincipal.lblMensagem.Caption := EmptyStr;

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);

      //Imprimir identificação seríe D
      if (FrmPrincipal.vNotaSerieD > 0) then
        vMensagemSerieD := vMensagemSerieD + TGlobal.GetInstance.PreencherEspacoDireita('NF: ' + TGlobal.GetInstance.PreencherEspacoEsquerda(IntToStr(FrmPrincipal.vNotaSerieD), '0', 6), ' ', 48);

      //Imprimir débito cliente e nome do vendedor
      if ((vVendedorNome <> EmptyStr) or (vValorDebito > 0)) then
      begin
        if (vValorDebito > 0) then
          vMsgDebitoVendedor := vMsgDebitoVendedor + TGlobal.GetInstance.PreencherEspacoDireita('DEBITO TOTAL: ' + FormatCurr(',#0.00', vValorDebito), ' ', 24) + '  ';

        if (TConfiguracaoECF.GetInstance.ECFModelo <> 12) then
        begin
        if (vVendedorNome <> EmptyStr) then
          vMsgDebitoVendedor := TGlobal.GetInstance.PreencherEspacoDireita(Trim(vMsgDebitoVendedor + TGlobal.GetInstance.PreencherEspacoDireita('VEND.: ' + Copy(vVendedorNome, 1, 15), ' ', 22)), ' ', 48) + sLineBreak;
        end;

        vMensagemRodape := vMensagemRodape + vMsgDebitoVendedor;
      end;

      //Mensagem Promocional
      if (TConfiguracaoECF.GetInstance.ECFModelo <> 12) then
      begin
        if (TConfiguracaoECF.GetInstance.ECFMensagemRodape <> EmptyStr) then
          vMensagemRodape := vMensagemRodape + TGlobal.GetInstance.PreencherEspacoDireita(Trim(Copy(TConfiguracaoECF.GetInstance.ECFMensagemRodape, 1, 48)), ' ', 48);
      end;

      //Finaliza cupom
      UClassCupomFiscal.FinalizarCupom(DMCupomFiscal.ECFAAC.IdentPAF.Empresa.Uf, vMensagemRodape,
                                       DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_TOTAL.AsCurrency,
                                       DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_ESTADUAL.AsCurrency,
                                       DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_IMPOSTO_MUNICIPAL.AsCurrency);

      //Imprime comprovante para o cliente
      if (DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_ESPECIE_MOEDA.AsString = 'PZ') then
      begin
        //Imprime comprovante um para um
        if (TConfiguracaoECF.FInstance.ECFComprovanteUmParaMuitos <> 'S') then
        begin
          if (DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
          begin
            vComprovanteCliente := TStringList.Create;
            DMCupomFiscal.fdqryLISTA_RECEBIMENTO.First;
            while not(DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Eof) do
            begin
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
              DMCupomFiscal.ECFImpressora.RelatorioGerencial(vComprovanteCliente, 1, 0);
              Sleep(500);
              DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Next;
            end;
          end;
        end
        else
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

            for i := 1 to vQtdeVias do
            begin
              DMCupomFiscal.ECFImpressora.RelatorioGerencial(vComprovanteCliente, 1, 0);
              Sleep(500);
            end;

          end;
        end;
      end;
      //Pode fechar que deu tudo certo
      vPodeFechar := True;
      ModalResult := mrOk;
    end
    else
      vPodeFechar := False;
  except
    on E : Exception do
    begin
      if ((E.Message = vMensagemECFDesligado) or (FrmPrincipal.vStatusECF = estDesconhecido)) then
      begin
        UClassCupomFiscal.MostrarMensagem('Impressora desligada ou sem comunicação.');
        HabilitarDigitacao(True);
        edtValorFPG.SetFocus;
      end
      else
      begin
        UClassCupomFiscal.MostrarMensagem(E.Message);
      end;
    end;
  end;
end;

procedure TFrmFinalizarCupom.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  UClassCupomFiscal.FecharQueryPesquisaCliente;
  vMensagemRodape := EmptyStr;
  FrmPrincipal.lblNotaSerieD.Visible := False;
  FrmPrincipal.vNotaSerieD := 0;
  FrmPrincipal.vDataSerieD := 0;
end;

procedure TFrmFinalizarCupom.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
  //Fecho a query de pesquisa do cliente
  UClassCupomFiscal.FecharQueryPesquisaCliente;
end;

procedure TFrmFinalizarCupom.FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word;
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
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_PAGO.AsCurrency <= 0) then
    begin
      vPodeFechar := True;
      ModalResult := mrCancel
    end
    else
    begin
      vPodeFechar := False;
      UClassCupomFiscal.MostrarMensagem('Cupom já foi Sub Totalizado, é necessário finalizá-lo.');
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
    if (FrmPrincipal.VerificarPermissao('Desconto Cupom') And (FrmPrincipal.vNotaSerieD = 0)) then
      AcrescimoDescontoCupom('D');
    Exit;
  end;
  // Tecla F11 - Acrescimo no item
  if (Key = VK_F11)  then
  begin
    if (FrmPrincipal.vNotaSerieD = 0) then
      AcrescimoDescontoCupom('A');
    Exit;
  end;
end;

procedure TFrmFinalizarCupom.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TFrmFinalizarCupom.FormResize(Sender: TObject);
begin
  if ((TConfiguracaoECF.GetInstance.ECFPedirVendedor = 'S') and (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VENDEDOR.AsInteger = 0)) then
    ChamaTelaVendedor;
end;

procedure TFrmFinalizarCupom.FormShow(Sender: TObject);
begin
  vPodeFechar     := False;
  vClienteCodigo  := 0;
  vVendedorNome   := EmptyStr;
  vMensagemSerieD := EmptyStr;
  vValorDebito   := 0;
  // Calcular cupom para garantir valores corretos
  UClassCupomFiscal.CalcularCupomFiscal;
  edtVolumes.Text := FormatFloat(',0', DMCupomFiscal.fdqryTB_CUPOM_FISCALFC_VOLUME.AsInteger);
  edtTotalCupom.Text := FormatCurr(',0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_VALOR_TOTAL.AsCurrency);
  // Mostro o campo de desconto ou acrescimo
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR.AsCurrency > 0) then
  begin
    edtDescAcre.Text := FormatCurr('#,##0.00', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_TOTAL.AsCurrency * (-1));
    // Imprimir Desconto
    ImprimirDescontoAcrescimoNaTela('D', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_TOTAL.AsCurrency);
  end
  else
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_VALOR.AsCurrency > 0) then
  begin
    edtDescAcre.Text := DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_TOTAL.AsString;
    // Imprimir Desconto
    ImprimirDescontoAcrescimoNaTela('A', DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_TOTAL.AsCurrency);
  end
  else
  if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_DESCONTO_VALOR.AsCurrency = 0) And (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ACRESCIMO_VALOR.AsCurrency = 0)) then
    edtDescAcre.Text := '0,00';

  // Abrir query das Formas de Pagamento
  UClassCupomFiscal.AbrirQueryFormaPagtoECF(TConfiguracaoECF.GetInstance.ECF_ID);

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
  //Limpo a variavel
  vMensagemRodape := EmptyStr;
end;

procedure TFrmFinalizarCupom.HabilitarDigitacao(pValor: Boolean);
begin
  //Desabilito os componentes para não ocorrer o problema de o usuário apertar alguma tecla durante o fechamento
  //e assim travar o sistema
  cxgrdFormasPagamento.Enabled := pValor;
  pnlPgtoDigitacao.Enabled     := pValor;
  pnlPgtoMostra.Enabled        := pValor;
  pnlBotoes.Enabled            := pValor;
end;

procedure TFrmFinalizarCupom.ImprimirDescontoAcrescimoNaTela(pTipo: string; pValor: Currency);
var
  vLinha, vTipo: string;
begin
  // Garantir que a Query de Forma de Pagamentos esteja no Registro da parcel
  if (pTipo = 'D') then
    vTipo := 'DESCONTO'
  else
    vTipo := 'ACRÉSCIMO';
  vLinha := UpperCase(TGlobal.GetInstance.PreencherEspacoDireita(vTipo, ' ', 25))
            + ': '
            + TGlobal.GetInstance.PreencherEspacoEsquerda(CurrToStrF(pValor, ffNumber, 2), ' ', 15);
  mmoFormasPagas.ReadOnly := False;
  mmoFormasPagas.Lines.Add(vLinha);
  mmoFormasPagas.ReadOnly := True;
end;

procedure TFrmFinalizarCupom.ImprimirPagamentosNaTela;
var
  vLinha: string;
begin
  // Garantir que a Query de Forma de Pagamentos esteja no Registro da parcel
  vLinha := UpperCase(TGlobal.GetInstance.PreencherEspacoDireita(Copy(UClassCupomFiscal.PesquisarFormaPgto(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_FORMA_PAGTO.AsString), 01, 25), ' ', 25))
            + ': '
            + TGlobal.GetInstance.PreencherEspacoEsquerda(CurrToStrF(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELACFIP_VALOR.AsCurrency, ffNumber, 2), ' ', 15);

  mmoFormasPagas.ReadOnly := False;
  mmoFormasPagas.Lines.Add(vLinha);
  mmoFormasPagas.ReadOnly := True;
end;

procedure TFrmFinalizarCupom.PreparaMenuAjuda;
begin
  pnlMenuAjuda.Visible := not pnlMenuAjuda.Visible;
  pnlMenuAjuda.Top    := mmoFormasPagas.Top;
  pnlMenuAjuda.Height := mmoFormasPagas.Height;
  pnlMenuAjuda.Width  := mmoFormasPagas.Width;
  pnlMenuAjuda.Left   := mmoFormasPagas.Left;
end;

end.
