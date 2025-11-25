unit UFrmFinalizaOrcamento;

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
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  cxMaskEdit, cxDropDownEdit, cxCalc,  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, cxCurrencyEdit, cxDBEdit, cxImageComboBox, Vcl.Buttons,
  dxGDIPlusClasses, System.StrUtils, Vcl.ComCtrls, UClassGlobal;

type
  TFrmFinalizarOrcamento = class(TForm)
    pnlFinalizarCupom: TPanel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    pnlPgtoDigitacao: TPanel;
    pnlResumo: TPanel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    edtValorFPG: TJvCalcEdit;
    pnlFormaPagto: TPanel;
    lbl1: TLabel;
    cxgrdFormasPagamento: TcxGrid;
    cxgrdbtblvwFormasPagamentoDBTableView1: TcxGridDBTableView;
    cxgrdlvlFormasPagamentoLevel1: TcxGridLevel;
    pnlBotoes: TPanel;
    pnlMenuAjuda: TPanel;
    imgF11_AcrescimoItem: TImage;
    imgF12_MenuFiscal: TImage;
    imgF5_DescontoItem: TImage;
    pnlPgtoMostra: TPanel;
    Panel2: TPanel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtFC_TOTAL_PAGO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit;
    cxgrdbtblvwFormasPagamentoDBTableView1DESCRICAO: TcxGridDBColumn;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    Image1: TImage;
    dbedtORC_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtORC_NR_ITENS: TcxDBCurrencyEdit;
    Image2: TImage;
    pgcParcelas: TPageControl;
    tsParcelas: TTabSheet;
    Panel1: TPanel;
    cxgrdParcelas: TcxGrid;
    cxgrdParcelasDBTableView1: TcxGridDBTableView;
    cxgrdParcelasDBTableView1ORCP_PARCELA: TcxGridDBColumn;
    cxgrdParcelasDBTableView1ORCP_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdParcelasDBTableView1ORCP_VALOR: TcxGridDBColumn;
    cxgrdParcelasLevel1: TcxGridLevel;
    tsCheques: TTabSheet;
    tsRecebimentos: TTabSheet;
    Panel3: TPanel;
    cxgrdCheques: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CHR_ID: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1EMT_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Panel4: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    cxgrdbtblvwRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    lbl8: TLabel;
    img1: TImage;
    img2: TImage;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    edtPercDiferenca: TcxCurrencyEdit;
    edtDescAcresc: TcxCurrencyEdit;
    Label1: TLabel;
    procedure FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure edtValorFPGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcParcelasChange(Sender: TObject);
    procedure edtValorFPGExit(Sender: TObject);
  private
    { Private declarations }
    procedure EfetuarPagamento();
    procedure HabilitarDigitacao(pValor: Boolean);
    procedure MontaComprovanteCliente();
    procedure AbrirTelaFinalizarPrazo();
    procedure AbrirTelaAcrescimoDesconto(pAcao: string);
    procedure AbrirTelaChequeRecebido();
    procedure FinalizaOrcamento();
    var
      vPodeFechar: Boolean;
  public
    { Public declarations }
  end;

var
  FrmFinalizarOrcamento: TFrmFinalizarOrcamento;
  vClienteCodigo: Integer;
  vMensagemRodape: string;
  vComprovanteCliente: TStrings;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento, UFrmOrcamentoPesquisaCliente, UClassRecebimento, UDMBase,
  UFrmFinalizaOrcamentoPrazo, UManOrcamentoChequeRecebido, UClassVendedor,
  UManOrcamentoInformarVendedor, UDMVendedor, UClassComissionado, UManOrcamento,
  UManOrcamentoInformarComissionario, UDMComissionado, UManOrcamentoDescontoAcrescimo,
  UFrmManClienteAvulso;

procedure TFrmFinalizarOrcamento.AbrirTelaAcrescimoDesconto(pAcao: string);
begin
  try
    HabilitarDigitacao(False);
    //Validar Desconto
    if (UClassOrcamento.RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger) <= 0) then
    begin
      MessageDlg('OPERAÇÃO NÃO PERMITIDA - ITENS DO ORÇAMENTO NÃO PERMITEM DESCONTO!' + #13#10,  mtError, [mbOK], 0);
      Exit;
    end;

    Application.CreateForm(TfrmManOrcamentoDescontoAcrescimo, frmManOrcamentoDescontoAcrescimo);
    if (pAcao = 'D') then
      frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString01 := 'Desconto Cupom'
    else
      frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString01 := 'Acréscimo Cupom';
    frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString03 := 'Cupom';
    try
      frmManOrcamentoDescontoAcrescimo.lblDescricao.Caption := ifthen(pAcao = 'D', 'Desconto no Total', 'Acréscimo no Total');
      if (frmManOrcamentoDescontoAcrescimo.ShowModal = mrOk) then
      begin
         if (pAcao = 'D') then
        begin
          if (frmManOrcamentoDescontoAcrescimo.vIndicador = '%') and (frmManOrcamentoDescontoAcrescimo.vValor >= 100) then
            raise Exception.Create('Não é possível aplicar 100% de desconto.')
          else
          if (frmManOrcamentoDescontoAcrescimo.vIndicador = '$') and (frmManOrcamentoDescontoAcrescimo.vValor >= DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
            raise Exception.Create('Não é possível aplicar desconto maior que o Valor Total.')
          else
          if (frmManOrcamentoDescontoAcrescimo.vIndicador = '$') and (frmManOrcamentoDescontoAcrescimo.vValor >= (UClassOrcamento.RetornarValorAplicarDesc(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger))) then
            raise Exception.Create('Não é possível aplicar desconto maior que o valor dos itens que permitem desconto.');

        end;
        // Aplicar Desconto
        UClassOrcamento.AcrescimoDescontoOrcamento(pAcao, frmManOrcamentoDescontoAcrescimo.vIndicador, frmManOrcamentoDescontoAcrescimo.vValor);
      end;
    finally
      edtDescAcresc.Value := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency);
      edtPercDiferenca.Value := 0;

//      if (DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency > DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
//        edtDesconto.Value := (DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency * -1)
//      else
//      if (DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency > 0) then
//        edtAcrescimo.Value := (DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency);

      edtPercDiferenca.Value :=  ((DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency)
                              * 100 / DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency);
      FreeAndNil(frmManOrcamentoDescontoAcrescimo);
      edtValorFPG.Value := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;
      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(True);
      if (pnlResumo.enabled) then
        edtValorFPG.SetFocus;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.AbrirTelaChequeRecebido;
var
  vAberturaCheque: TParametro;
begin
  vAberturaCheque.pInteger01 := 0;
  vAberturaCheque.pInteger02 := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'ORCAMENTO';
  vAberturaCheque.pInteger03 := DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger;
  vAberturaCheque.pInteger04 := 0; // Caixa
  try
    FrmManOrcamentoChequeRecebido := TFrmManOrcamentoChequeRecebido.Create(Self, 'I', vAberturaCheque);
    FrmManOrcamentoChequeRecebido.vValor := edtValorFPG.Value;
    if (FrmManOrcamentoChequeRecebido.ShowModal = mrok)then
      EfetuarPagamento;
    //Habilitar e desabilitar digitacao
    HabilitarDigitacao(True);
    if (pnlResumo.Enabled) then
      edtValorFPG.SetFocus;
  finally
    FrmManOrcamentoChequeRecebido.Release;
  end;
end;

procedure TFrmFinalizarOrcamento.AbrirTelaFinalizarPrazo;
begin
  Application.CreateForm(TFrmFinalizaOrcamentoPrazo, FrmFinalizaOrcamentoPrazo);
  try
    FrmFinalizaOrcamentoPrazo.vValorPrazo     := edtValorFPG.Value;
    FrmFinalizaOrcamentoPrazo.vTipoMoeda      := DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString;
    FrmFinalizaOrcamentoPrazo.vDescricaoMoeda := DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString;
    if (FrmFinalizaOrcamentoPrazo.ShowModal = mrOk) then
    begin
      EfetuarPagamento();
    end
    else
    begin
      HabilitarDigitacao(True);
      if (pnlResumo.Enabled) then
        edtValorFPG.SetFocus;
    end;
  finally
    FreeAndNil(FrmFinalizaOrcamentoPrazo);
  end;
end;

procedure TFrmFinalizarOrcamento.cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  try
    //Tecla [CTRL+S] - Suprimento
    if ((Shift = [ssCtrl]) and (Key = VK_F5)) then
    begin
      Application.CreateForm(TfrmManClienteAvulso, frmManClienteAvulso);
      try
        if (frmManClienteAvulso.ShowModal = mrOk) then
          Key := VK_RETURN;
      finally
        FreeAndNil(frmManClienteAvulso);
      end;
      Exit;
    end;

    // Tecla Enter = incluir parcela no ECF e Recebimento no Sitema
    if (Key = VK_RETURN) then
    begin
      UClassOrcamento.CalculaComissao(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);

      if not(edtValorFPG.Value > 0) then
      begin
        if (pnlResumo.Enabled) then
          edtValorFPG.SetFocus;
        Exit;
      end;
      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);
      //Verifica se a forma de pagamento vai ter cliente
      if (DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString = 'PZ') then
      begin
        if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) = TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.Value, 2)) then
        begin
          HabilitarDigitacao(True);
          edtValorFPG.SetFocus;
          raise Exception.Create('Valor à Prazo deve ser igual ao Valor Restante - VERIFIQUE');
        end;
        AbrirTelaFinalizarPrazo;
      end
      else
      if (DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString = 'CH') then
      begin
        AbrirTelaChequeRecebido;
        UClassOrcamento.AbrirQueryListaCheques(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end
      else
      if ((DMOrcamento.fdmtbFormasPagtoDESCRICAO.AsString = 'CARTAO CREDITO') and (DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString = 'CC')) then
      begin
        if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) = TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.Value, 2)) then
        begin
          HabilitarDigitacao(True);
          edtValorFPG.SetFocus;
          raise Exception.Create('Valor do Cartão deve ser igual ao Valor Restante - VERIFIQUE');
        end;
        AbrirTelaFinalizarPrazo;
      end
      else
        EfetuarPagamento();

      DMOrcamento.fdqryTB_ORCAMENTOORC_DT_FATURAMENTO.AsDateTime := getDate;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.edtValorFPGExit(Sender: TObject);
var
  vTroco: Currency;
begin
  vTroco := TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency + edtValorFPG.Value, 2) - TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency ,2);
  if  (vTroco > 0) then
    dbedtFC_VALOR_TROCO.Value := vTroco
  else
    dbedtFC_VALOR_TROCO.Value := 0;

  if (DMOrcamento.fdqryTB_ECFECF_INFORMAR_COMISSIONADO.AsString = 'S') then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_COMISSIONADO.AsInteger < 1) then
    begin
      // Abrir query
      UClassComissionado.AbrirQueryPesquisa();
      Application.CreateForm(TFrmManorcamentoInformarComissionario, FrmManOrcamentoInformarComissionario);
      try
        // Abre tela para finalizar Cupom
        if (FrmManOrcamentoInformarComissionario.ShowModal = mrOk) then
          DMOrcamento.fdqryTB_ORCAMENTOORC_COMISSIONADO.AsInteger := DMComissionado.fdqryPESQUISA_COMISSIONADOCOM_ID.AsInteger;
      finally
        FreeAndNil(FrmManOrcamentoInformarComissionario);
        UClassComissionado.FecharQueryPesquisa;
      end;
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.edtValorFPGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Tecla Enter = se não informou valor joga valor total
  if (Key = VK_RETURN) then
  begin
    cxgrdFormasPagamento.SetFocus;
  end;
end;

procedure TFrmFinalizarOrcamento.EfetuarPagamento;
begin
  try
    // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency < DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
    begin
      UClassOrcamento.IncluirOrcamentoParcela(DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString, edtValorFPG.Value);

      // Mudar status para sub Totalizado
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'D') then
        UClassOrcamento.MudarStatusOrcamento('S');

      UClassOrcamento.AbrirQueryListaParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      // Calcular Total
      UClassOrcamento.CalcularOrcamento;

      edtValorFPG.Value := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(True);

      edtValorFPG.SetFocus;

      // Posicionar Forma de Pagamento no primeiro registro (Registro Padrão)
      DMOrcamento.fdmtbFormasPagto.First;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

  try
    // Verificar se Troco maior que valor de dinheiro se for Refazer Finalização
//    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency > 0) then
//    begin
//      if (DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELA.Locate('orcp_especie_moeda', 'DN')) then
//      begin
//        if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TROCO.AsCurrency > DMOrcamento.fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR.AsCurrency) then
//        begin
//          UClassOrcamento.CancelarFinalizacao;
//          raise Exception.Create('TROCO não pode ser maior que Valor pago em DINHEIRO');
//        end;
//      end
//      else
//      begin
//        UClassOrcamento.CancelarFinalizacao;
//        raise Exception.Create('TROCO não pode ser maior que Valor pago em DINHEIRO');
//      end;
//    end;


    // Verificar se Valor Pago igual ou maior que Valor Total Finaliza Cupom
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency >= DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
    begin
//      if not(MessageDlg('Tem certeza que deseja Finalizar o Orçamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
//      begin
//         UClassOrcamento.CancelarFinalizacao;
//         vPodeFechar := True;
//         ModalResult := mrCancel;
//         Exit;
//      end;

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);

      // Calcular Comissão
      //UClassOrcamento.CalculaComissao(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

      // Gerar Financeiro
      UClassOrcamento.GerarFinanceiro(UClassOrcamento.CalculaComissao(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger).vPercComissao);

      // Alterar Status Cupom para
      UClassOrcamento.MudarStatusOrcamento('F');

      //Baixar o estoque quando for ORÇAMENTO
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO.AsString = 'O') then
      begin
        UClassOrcamento.BaixaEstoqueOrcamento(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end;

      //Pode fechar que deu tudo certo
      FinalizaOrcamento;
    end
    else
      vPodeFechar := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.FinalizaOrcamento;
begin
  try
    vPodeFechar := True;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  DMOrcamento.fdmtbFormasPagto.Close;
end;

procedure TFrmFinalizarOrcamento.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmFinalizarOrcamento.FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+S] - Suprimento
  if ((Shift = [ssCtrl]) and (Key = VK_F5)) then
  begin
    Application.CreateForm(TfrmManClienteAvulso, frmManClienteAvulso);
    try
      if (frmManClienteAvulso.ShowModal = mrOk) then
        Key := VK_RETURN;
    finally
      FreeAndNil(frmManClienteAvulso);
    end;
    Exit;
  end
  else
  // F1 - Mostra painel com ajusa para atalho
  if (Key = VK_F1) then
    pnlMenuAjuda.Visible := not pnlMenuAjuda.Visible
  // ESC - Voltar pra tela de Cupom
  else
  if (Key = VK_F7) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    AbrirTelaAcrescimoDesconto('D');
  end
  else
  if (Key = VK_F11) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    AbrirTelaAcrescimoDesconto('A');
  end
  else
  if (Key = VK_F5) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    //Abrir tela pesquisa cliente
    UClassOrcamento.AbrirQueryPesquisaCliente;
    try
      // Abre tela para finalizar Cupom
      if (FrmOrcamentoPesquisaCliente.ShowModal = mrOk) then
        DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
    finally
      UClassOrcamento.FecharQueryPesquisaCliente;
    end;
  end
  else
  if (Key = VK_F6) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    // Abrir query
    UClassVendedor.AbrirQueryPesquisa();
    Application.CreateForm(TFrmManOrcamentoInformarVendedor, FrmManOrcamentoInformarVendedor);
    try
      // Abre tela para finalizar Cupom
      if (FrmManOrcamentoInformarVendedor.ShowModal = mrOk) then
        DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
    finally
      FreeAndNil(FrmManOrcamentoInformarVendedor);
      UClassVendedor.FecharQueryPesquisa;
    end;
  end
  else
  if (Key = VK_F8) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    // Abrir query
    UClassComissionado.AbrirQueryPesquisa();
    Application.CreateForm(TFrmManorcamentoInformarComissionario, FrmManOrcamentoInformarComissionario);
    try
      // Abre tela para finalizar Cupom
      if (FrmManOrcamentoInformarComissionario.ShowModal = mrOk) then
        DMOrcamento.fdqryTB_ORCAMENTOORC_COMISSIONADO.AsInteger := DMComissionado.fdqryPESQUISA_COMISSIONADOCOM_ID.AsInteger;
    finally
      FreeAndNil(FrmManOrcamentoInformarComissionario);
      UClassComissionado.FecharQueryPesquisa;
    end;
  end
  //F12 - Gravar sem finalizar.
  else
  if (Key = VK_F12) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOFC_TOTAL_PAGO.AsCurrency = 0) then
      FinalizaOrcamento()
    else
    begin
      if (pnlResumo.Enabled) then
        edtValorFPG.SetFocus;
      raise Exception.Create('ORÇAMENTO SUBTOTALIZADO.');
    end;
  end
  // ESC - Voltar pra tela de Cupom
  else
  if (key = VK_ESCAPE) then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'F') or (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'I')  then
    begin
      vPodeFechar := True;
      ModalResult := mrCancel;
      Exit;
    end;
    if (MessageDlg('Deseja Cancelar Finalização do Orçamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
       UClassOrcamento.CancelarFinalizacao;
       vPodeFechar := True;
       ModalResult := mrCancel;
       Exit;
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  pgcParcelas.ActivePage := tsParcelas;

  Self.Height := 734;
  Self.Width := 1030;

  if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'I') then
  begin
    UClassOrcamento.CalcularOrcamento;
    edtValorFPG.Text := FormatCurr(',0.00', DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency);
    if (pnlResumo.Enabled) then
      edtValorFPG.SetFocus;
  end;

// Abrir Opções de Forma de Pagto
  if (TGlobal.GetInstance.UsuFinalizarOrcamento <> 'N') then
    UClassOrcamento.AbrirFormasPagto()
  else
  begin
    edtValorFPG.clear;
    pnlResumo.Enabled := False;
    pnlFormaPagto.Enabled := False;
  end;

  UClassOrcamento.AbrirQueryListaParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

  pnlMenuAjuda.Visible := (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F');
  HabilitarDigitacao(DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F');

  edtDescAcresc.Value := (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency);
      edtPercDiferenca.Value := 0;

//      if (DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency > DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
//        edtDesconto.Value := (DMOrcamento.fdqryTB_ORCAMENTOORC_DESCONTO_VALOR.AsCurrency * -1)
//      else
//      if (DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency > 0) then
//        edtAcrescimo.Value := (DMOrcamento.fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR.AsCurrency);

      edtPercDiferenca.Value :=  ((DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency - DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency)
                              * 100 / DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency);
      FreeAndNil(frmManOrcamentoDescontoAcrescimo);
      edtValorFPG.Value := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;

end;

procedure TFrmFinalizarOrcamento.HabilitarDigitacao(pValor: Boolean);
begin
  //Desabilito os componentes para não ocorrer o problema de o usuário apertar alguma tecla durante o fechamento
  //e assim travar o sistema
  cxgrdFormasPagamento.Enabled := pValor;
  pnlPgtoDigitacao.Enabled     := pValor;
  pnlBotoes.Enabled            := pValor;
end;

procedure TFrmFinalizarOrcamento.MontaComprovanteCliente;
begin
  vComprovanteCliente := TStringList.Create;
  vComprovanteCliente.Add('Cliente: '  + DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsString + ' - ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME.AsString);
  vComprovanteCliente.Add('Endereço: ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_ENDERECO.AsString + ', '  + DMOrcamento.fdqryPESQUISA_CLIENTECLI_NUMERO.AsString);
  vComprovanteCliente.Add('          ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_BAIRRO.AsString   + ' - ' + DMOrcamento.fdqryPESQUISA_CLIENTECID_NOME.AsString + ' - ' + DMOrcamento.fdqryPESQUISA_CLIENTEEST_SIGLA.AsString);

  if (DMOrcamento.fdqryPESQUISA_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
  begin
    vComprovanteCliente.Add('CNPJ: ' + TGlobal.GetInstance.FormatarCampo('CNPJ', DMOrcamento.fdqryPESQUISA_CLIENTECLI_CNPJ_CPF.AsString));
    vComprovanteCliente.Add('Insc. Estadual: ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_IE_RG.AsString);
  end
  else
  begin
    vComprovanteCliente.Add('CPF: ' + TGlobal.GetInstance.FormatarCampo('CPF', DMOrcamento.fdqryPESQUISA_CLIENTECLI_CNPJ_CPF.AsString));
    vComprovanteCliente.Add('Cart. Identidade: ' + DMOrcamento.fdqryPESQUISA_CLIENTECLI_IE_RG.AsString);
  end;

  vComprovanteCliente.Add('   ');

//    if (FrmOrcamentoPesquisaCliente.edtValorEntrada.EditValue <> 0) then begin
//      vComprovanteCliente.Add('Valor da Entrada: ' + CurrToStrF((FrmOrcamentoPesquisaCliente.edtValorEntrada.EditValue), ffCurrency, 2));
//      vComprovanteCliente.Add('   ');



  vComprovanteCliente.Add('Reconheco a divida representada pelo');
  vComprovanteCliente.Add('cupom fiscal de numero ' + DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
  vComprovanteCliente.Add('no valor a prazo de R$' + FormatFloat('##,###,0.00', edtValorFPG.Value) + '.');
//  vComprovanteCliente.Add('dividido em ' + IntToStr(FrmOrcamentoPesquisaCliente.edtNrParcelas.EditValue) + ' parcela(s) de ' + CurrToStrF(FrmOrcamentoPesquisaCliente.edtValorParcelas.EditingValue, ffCurrency, 2));
  vComprovanteCliente.Add('   ');
  vComprovanteCliente.Add('   ');

//    pPrazo := ((FrmOrcamentoPesquisaCliente.edtPrazo.EditValue * FrmOrcamentoPesquisaCliente.edtNrParcelas.EditValue) + FrmOrcamentoPesquisaCliente.edtPrazo.EditValue);

//    for pk := FrmOrcamentoPesquisaCliente.edtNrParcelas.EditValue downto 1 do begin
//      pPrazo := pPrazo - FrmOrcamentoPesquisaCliente.edtPrazo.EditValue;
//      vComprovanteCliente.Add('Parcela ' + IntToStr(pk) + ' de ' + IntToStr(FrmOrcamentoPesquisaCliente.edtNrParcelas.EditValue));
//      vComprovanteCliente.Add('com vencimento em ' + DateToStr(IncDay(Date, pPrazo)));
//      vComprovanteCliente.Add('no valor de ' + CurrToStrF(FrmOrcamentoPesquisaCliente.edtValorParcelas.EditValue, ffCurrency, 2));
//      vComprovanteCliente.Add('   ');

//      vComprovanteCliente.Add('Cliente: ' + dm.sqlBuscaClienteCLI_ID.AsString + ' - ' + dm.sqlBuscaClienteCLI_NOME.AsString);
//      vComprovanteCliente.Add('Endereço: ' + dm.sqlBuscaClienteCLI_ENDERECO.AsString + ', ' + dm.sqlBuscaClienteCLI_NUMERO.AsString);
//      vComprovanteCliente.Add('          ' + dm.sqlBuscaClienteCLI_BAIRRO.AsString + ' - ' + dm.sqlBuscaClienteCLI_CIDADE.AsString + ' - ' + dm.sqlBuscaClienteCLI_UF.AsString);
//      vComprovanteCliente.Add('CPF/CNPJ: ' + pCPF_CNPJ_Consumidor);

//      if not StringVazio(dm.sqlBuscaClienteCLI_IE.AsString) then begin
//        vComprovanteCliente.Add('Insc. Estadual: ' + dm.sqlBuscaClienteCLI_IE.AsString);
//      end;

//      if (dm.sqlConfiguracaoCFG_IMPRIME_VENDEDOR.AsInteger = 1) then begin
//        if not StringVazio(frmVendedor.edtNomeVendedor.Text) then begin
//          vComprovanteCliente.Add('Vendedor: ' + frmVendedor.edtNomeVendedor.Text);
//        end;
//      end;

      vComprovanteCliente.Add('   ');
      vComprovanteCliente.Add('Ass: ________________________________________');
      vComprovanteCliente.Add('   ');
//    end;

end;

procedure TFrmFinalizarOrcamento.pgcParcelasChange(Sender: TObject);
begin
  if (pgcParcelas.ActivePage = tsRecebimentos) then
  begin
    if not(DMOrcamento.fdqryLISTA_RECEBIMENTO.Active) then
      UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)
    else
      DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
  end
  else
  if (pgcParcelas.ActivePage = tsCheques) then
  begin
    if not(DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Active) then
      UClassOrcamento.AbrirQueryListaCheques(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)
    else
      DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  end;
end;

end.
