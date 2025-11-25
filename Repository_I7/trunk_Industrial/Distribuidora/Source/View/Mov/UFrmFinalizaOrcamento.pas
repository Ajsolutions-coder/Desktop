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
  dxGDIPlusClasses, System.StrUtils, Vcl.ComCtrls, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, ACBrPosPrinter, ACBrBase, ACBrTEFD, ACBrUtil, frObtemCampo, ACBrTEFDClass,
  ACBrTEFDCliSiTef, ACBrTEFPayGoComum, ACBrTEFPayGoWebComum, ACBrTEFComum,
  ACBrTEFDPayGoWeb, System.TypInfo,  DateUtils, Math;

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
    pnlBotoes: TPanel;
    pnlMenuAjuda: TPanel;
    pnlPgtoMostra: TPanel;
    Panel2: TPanel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtFC_TOTAL_PAGO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    dbedtORC_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtORC_NR_ITENS: TcxDBCurrencyEdit;
    pgcParcelas: TPageControl;
    tsParcelas: TTabSheet;
    Panel1: TPanel;
    cxgrdParcelas: TcxGrid;
    cxgrdParcelasDBTableView1: TcxGridDBTableView;
    cxgrdParcelasDBTableView1ORCP_PARCELA: TcxGridDBColumn;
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
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    edtPercDiferenca: TcxCurrencyEdit;
    edtDescAcresc: TcxCurrencyEdit;
    Label1: TLabel;
    lblLimparPgto: TLabel;
    cxgrdFormaPgto: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_EMPRESA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_ID: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_NR_PARCELAS: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_ENTRADA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_STATUS: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_APLICAR_DESPESA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_VALOR_DESPESA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_VALOR_PEDIDO_DESPESA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1ParcelasDBTableView1Column1: TcxGridDBColumn;
    lblVendedor: TLabel;
    lblLimparPgto1: TLabel;
    lblCredito: TLabel;
    ACBrTEFD1: TACBrTEFD;
    ACBrPosPrinter1: TACBrPosPrinter;
    panTEFADM: TPanel;
    pImpressao: TPanel;
    lSaidaImpressao: TLabel;
    lURLTEF: TLabel;
    mLog: TMemo;
    pMensagem: TPanel;
    pMensagemOperador: TPanel;
    lTituloMsgOperador: TLabel;
    lMensagemOperador: TLabel;
    pMensagemCliente: TPanel;
    lTituloMensagemCliente: TLabel;
    lMensagemCliente: TLabel;
    pImpressoraBotes: TPanel;
    btLimparImpressora: TBitBtn;
    procedure ACBrTEFD1AguardaResp(Arquivo: string; SegundosTimeOut: Integer; var
        Interromper: Boolean);
    procedure ACBrTEFD1AntesFinalizarRequisicao(Req: TACBrTEFDReq);
    procedure ACBrTEFD1BloqueiaMouseTeclado(Bloqueia: Boolean; var Tratado:
        Boolean);
    procedure ACBrTEFD1ComandaECF(Operacao: TACBrTEFDOperacaoECF; Resp:
        TACBrTEFDResp; var RetornoECF: Integer);
    procedure ACBrTEFD1ComandaECFAbreVinculado(COO, IndiceECF: string; Valor:
        Double; var RetornoECF: Integer);
    procedure ACBrTEFD1ComandaECFImprimeVia(TipoRelatorio: TACBrTEFDTipoRelatorio;
        Via: Integer; ImagemComprovante: TStringList; var RetornoECF: Integer);
    procedure ACBrTEFD1DepoisCancelarTransacoes(RespostasPendentes:
        TACBrTEFDRespostasPendentes);
    procedure ACBrTEFD1DepoisConfirmarTransacoes(RespostasPendentes:
        TACBrTEFDRespostasPendentes);
    procedure ACBrTEFD1ExibeMsg(Operacao: TACBrTEFDOperacaoMensagem; Mensagem:
        string; var AModalResult: TModalResult);
    procedure ACBrTEFD1InfoECF(Operacao: TACBrTEFDInfoECF; var RetornoECF: string);
    procedure ACBrTEFD1PayGoWebAguardaPinPad(OperacaoPinPad:
        TACBrTEFPGWebAPIOperacaoPinPad; var Cancelar: Boolean);
    procedure ACBrTEFD1PayGoWebExibeMensagem(Mensagem: string; Terminal:
        TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao: Integer);
    procedure ACBrTEFD1PayGoWebExibeMenu(Titulo: string; Opcoes: TStringList; var
        ItemSelecionado: Integer; var Cancelado: Boolean);
    procedure ACBrTEFD1PayGoWebObtemCampo(DefinicaoCampo:
        TACBrTEFPGWebAPIDefinicaoCampo; var Resposta: string; var Validado,
        Cancelado: Boolean);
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
    procedure cxgrdbtblvw1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
    procedure EfetuarPagamento();
    procedure HabilitarDigitacao(pValor: Boolean);
    procedure MontaComprovanteCliente();
    procedure AbrirTelaFinalizarPrazo();
    procedure AbrirTelaAcrescimoDesconto(pAcao: string);
    procedure AbrirTelaChequeRecebido();
    procedure FinalizaOrcamento();
    procedure CarregarDadosVendedor();
    procedure AdicionarPagamento(const Indice: String; AValor: Double);
    var
      vPodeFechar: Boolean;
  public
    { Public declarations }
    var
    vAcaoForm: string;
    StatusVenda: string;
    lineLog: String;
    FCanceladoPeloOperador: Boolean;
    FTempoDeEspera: TDateTime;
    FTestePayGo: Integer;
    FIndicePagto,
    NSU, Rede, RedeCNPJ, ULTIMA_MENSAGEM: String;

    AValor: Double;

    Saque, TotalAcrescimo, Troco,
    Desconto, ValorPago, TotalDesconto,
    TotalPago , TotalVenda : Currency;
    Confirmada : Boolean;
    procedure AtivarTEF;
    procedure AdicionarLinhaImpressao(ALinha: String);
    procedure CancelarVenda;
    procedure FinalizarVenda;
    procedure PayGoWebExibeMensagem(Mensagem: String; Terminal: TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao: Integer);
    procedure MensagemTEF(const MsgOperador, MsgCliente: String);
    procedure Ativar;
    procedure AtivarPosPrinter;
    procedure ConfigurarPosPrinter;
    procedure ConfigurarTEF;
    procedure AdicionarLinhaLog(AMensagem: String);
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
  UFrmManClienteAvulso, UMovOrcamento, UFrmManMapaMesaTouch, frExibeMensagem, frMenuTEF;

procedure TFrmFinalizarOrcamento.AbrirTelaAcrescimoDesconto(pAcao: string);
var
  vValorDesconto, vValorFalta: Currency;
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
      frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString01 := 'Desconto Venda'
    else
      frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString01 := 'Acréscimo Venda';

    frmManOrcamentoDescontoAcrescimo.ParametroAbertura.pString03 := 'Cupom';
    try
      frmManOrcamentoDescontoAcrescimo.lblDescricao.Caption := ifthen(pAcao = 'D', 'Desconto no Total', 'Acréscimo no Total');

      if not(FrmManOrcamento = nil) then
      begin
        if (FrmManOrcamento.vDescontoExcedente > 0) then
          frmManOrcamentoDescontoAcrescimo.vExcedente := FrmManOrcamento.vDescontoExcedente
        else
          frmManOrcamentoDescontoAcrescimo.vExcedente := 0;
      end;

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
        UClassOrcamento.AcrescimoDescontoOrcamento(pAcao,
                                                   frmManOrcamentoDescontoAcrescimo.vIndicador,
                                                   frmManOrcamentoDescontoAcrescimo.vValor);
      end;
    finally
      vValorDesconto := ((DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency -
                          DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency) -
                          DMOrcamento.fdqryTB_ORCAMENTOORC_TOTAL_BRINDE.AsCurrency);

      vValorFalta := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;

      edtDescAcresc.Value := vValorDesconto;

      edtPercDiferenca.Value := 0;

      edtPercDiferenca.Value :=  ((vValorDesconto
                                   * 100) /
                                   DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency);

      FreeAndNil(frmManOrcamentoDescontoAcrescimo);

      edtValorFPG.Value := vValorFalta;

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
    FrmFinalizaOrcamentoPrazo.vQtdeParcela    := DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_NR_PARCELAS.AsInteger;
    FrmFinalizaOrcamentoPrazo.vTipoMoeda      := DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString;
    FrmFinalizaOrcamentoPrazo.vDescricaoMoeda := DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_DESCRICAO.AsString;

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

procedure TFrmFinalizarOrcamento.ACBrTEFD1AguardaResp(Arquivo: string;
    SegundosTimeOut: Integer; var Interromper: Boolean);
var
  Msg : String ;
begin
  if FCanceladoPeloOperador then
  begin
    FCanceladoPeloOperador := False;
    Interromper := True ;
    Exit;
  end
    else if (StatusVenda <> 'AguardandoTEF') then
    begin
      StatusVenda := 'AguardandoTEF';   // Liga Botão que permite cancelar
      FCanceladoPeloOperador := False;
    end;

  Msg := '' ;
  if (ACBrTEFD1.GPAtual in [gpCliSiTef, gpVeSPague, gpPayGoWeb]) then   // É TEF dedicado ?
   begin
     if (Arquivo = '23') and ACBrTEFD1.TecladoBloqueado then  // Está aguardando Pin-Pad ?
     begin
       // Desbloqueia o Teclado
       ACBrTEFD1.BloquearMouseTeclado(False);
       // Ajusta Interface para Espera do TEF, com opçao de cancelamento pelo Operador
       StatusVenda := 'AguardandoTEF';

       Msg := 'Aguardando Resposta do Pinpad.  Pressione <ESC> para Cancelar';
       FCanceladoPeloOperador := False;
     end;
   end
  else if FTempoDeEspera <> SegundosTimeOut then
  begin
     Msg := 'Aguardando: '+Arquivo+' '+IntToStr(SegundosTimeOut) ;
     FTempoDeEspera := SegundosTimeOut;
  end;

  if Msg <> '' then
    AdicionarLinhaLog(Msg);

  Application.ProcessMessages;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1AntesFinalizarRequisicao(Req:
    TACBrTEFDReq);
begin
  AdicionarLinhaLog('Enviando: '+Req.Header+' ID: '+IntToStr( Req.ID ) );

  FCanceladoPeloOperador := False;
  FTempoDeEspera := 0;
  // Use esse evento, para inserir campos personalizados, ou modificar o arquivo
  // de requisião, que será criado e envido para o Gerenciador Padrão

  if (ACBrTEFD1.GPAtual = gpPayGo) then
  begin
    if (Req.Header = 'CRT') then
    begin
      // Instruindo CRT a apenas transações de Crédito
      if (FIndicePagto = '03') then
      begin
        Req.GravaInformacao(730,000,'1');  // 1: venda (pagamento com cartão)
        Req.GravaInformacao(731,000,'1');  // 1: crédito
        //Req.GravaInformacao(732,000,'1');  // 1: à vista
      end

      // Instruindo CRT a apenas transações de Débito
      else if (FIndicePagto = '04') then
      begin
        Req.GravaInformacao(730,000,'1');  // 1: venda (pagamento com cartão)
        Req.GravaInformacao(731,000,'2');  // 2: débito
        //Req.GravaInformacao(732,000,'1');  // 1: à vista
      end;

      FIndicePagto := '';
    end;

    if (FTestePayGo > 0) then
    begin
      if (Req.Header = 'CRT') and (FTestePayGo = 2) then // Passo 02 - Venda à vista aprovada com pré-seleção de parâmetros
      begin
        Req.GravaInformacao(010,000,'CERTIF');
        Req.GravaInformacao(730,000,'1');  // operação “VENDA”
        Req.GravaInformacao(731,000,'1');  // tipo de cartão “CRÉDITO”
        Req.GravaInformacao(732,000,'1');  // tipo de financiamento “À VISTA”
      end

      else if (Req.Header = 'CRT') and (FTestePayGo = 3) then // Passo 03 - Venda parcelada aprovada com pré-seleção de parâmetros
      begin
        Req.GravaInformacao(010,000,'CERTIF');
        Req.GravaInformacao(018,000,'3');  // número de parcelas = 3
        Req.GravaInformacao(730,000,'1');  // operação “VENDA”
        Req.GravaInformacao(731,000,'2');  // tipo de cartão “DÉBITO”
        Req.GravaInformacao(732,000,'3');  // tipo de financiamento “PARCELADO PELO ESTABELECIMENTO”
      end

      else if (Req.Header = 'CRT') and (FTestePayGo = 4) then // Passo 04 - Venda aprovada em moeda estrangeira
      begin
        Req.GravaInformacao(004,000,'1');  // Dólar americano
      end

      else if (Req.Header = 'CRT') and (FTestePayGo = 27) then // Passo 27 - Venda aprovada com pré-seleção de parâmetros de carteira digital
      begin
        Req.GravaInformacao(010,000,'CERTIF');
        Req.GravaInformacao(749,000,'8');  // Tipo de Pagamento como carteira digital
        Req.GravaInformacao(750,000,'1');  // Identificação da Carteira Digital como QR Code
      end

      else if (Req.Header = 'ADM') and (FTestePayGo = 31) then // Passo 31 - Operação bem sucedida com valor pré-definido
      begin
        Req.GravaInformacao(003,000,'1');
      end;

      FTestePayGo := 0;
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1BloqueiaMouseTeclado(Bloqueia:
    Boolean; var Tratado: Boolean);
begin
  Self.Enabled := not Bloqueia ;
  AdicionarLinhaLog('BloqueiaMouseTeclado = '+IfThen(Bloqueia,'SIM', 'NAO'));
  Tratado := False ;  { Deixa executar o código de Bloqueio do ACBrTEFD }
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1ComandaECF(Operacao:
    TACBrTEFDOperacaoECF; Resp: TACBrTEFDResp; var RetornoECF: Integer);
  procedure PularLinhasECortar;
  begin
    AdicionarLinhaImpressao('</pular_linhas>');
    AdicionarLinhaImpressao('</corte>');
  end;

begin
  AdicionarLinhaLog('ACBrTEFD1ComandaECF: '+GetEnumName( TypeInfo(TACBrTEFDOperacaoECF), integer(Operacao) ));

  try
    case Operacao of
      opeAbreGerencial:
        AdicionarLinhaImpressao('</zera>');

      opeSubTotalizaCupom:
      begin
        if StatusVenda = 'Iniciada' then
          StatusVenda := 'EmPagamento';
      end;

      opeCancelaCupom:
        CancelarVenda;

      opeFechaCupom:
        FinalizarVenda;

      opePulaLinhas:
        PularLinhasECortar;

      opeFechaGerencial, opeFechaVinculado:
      begin
        PularLinhasECortar;
        if StatusVenda = 'OperacaoTEF' then
          StatusVenda := 'Finalizada';
      end;
    end;

    RetornoECF := 1 ;
  except
    RetornoECF := 0 ;
  end;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1ComandaECFAbreVinculado(COO,
    IndiceECF: string; Valor: Double; var RetornoECF: Integer);
begin
  AdicionarLinhaLog( 'ACBrTEFD1ComandaECFAbreVinculado, COO:'+COO+
     ' IndiceECF: '+IndiceECF+' Valor: '+FormatFloatBr(Valor) ) ;
  AdicionarLinhaImpressao('</zera>');
  AdicionarLinhaImpressao('</linha_dupla>');
  RetornoECF := 1;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1ComandaECFImprimeVia(TipoRelatorio:
    TACBrTEFDTipoRelatorio; Via: Integer; ImagemComprovante: TStringList; var
    RetornoECF: Integer);
begin
  AdicionarLinhaLog( 'ACBrTEFD1ComandaECFImprimeVia: '+IntToStr(Via) );
  AdicionarLinhaImpressao( ImagemComprovante.Text );
  RetornoECF := 1 ;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1DepoisCancelarTransacoes(
    RespostasPendentes: TACBrTEFDRespostasPendentes);
var
  i: Integer;
begin
  for i := 0 to RespostasPendentes.Count-1  do
  begin
    with RespostasPendentes[i] do
    begin
      AdicionarLinhaLog('Cancelada: '+Header+' ID: '+IntToStr( ID ) );
      AdicionarLinhaLog('- Rede: '  + Rede + ', NSU: '  + NSU );

      // CancelarPagamento(Rede, NSU, ValorTotal);
    end;
  end;

  // AtualizarPagamentosVendaNaInterface;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1DepoisConfirmarTransacoes(
    RespostasPendentes: TACBrTEFDRespostasPendentes);
var
  i: Integer;
begin
  for i := 0 to RespostasPendentes.Count-1  do
  begin
    with RespostasPendentes[i] do
    begin
      AdicionarLinhaLog('Confirmado: '+Header+' ID: '+IntToStr( ID ) );

      // Lendo os campos mapeados //
      AdicionarLinhaLog('- Rede: '  + Rede + ', NSU: '  + NSU );
      //AdicionarLinhaLog('- Parcelas: '+ IntToStr(QtdParcelas) +
      //                  ', parcelado por: '+ GetEnumName(TypeInfo(TACBrTEFRespParceladoPor), integer(ParceladoPor) ));
      AdicionarLinhaLog('- É Débito: '+BoolToStr(Debito)+
                        ', É Crédito: '+BoolToStr(Credito)+
                        ', Valor: '+ FormatFloat('###,###,##0.00',ValorTotal)) ;

      // Lendo um Campo Específico //
      //AdicionarLinhaLog('- Campo 11: ' + LeInformacao(11,0).AsString );

      //ConfirmarPagamento(Rede, NSU, ValorTotal);
    end;
  end;

  //AtualizarPagamentosVendaNaInterface;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1ExibeMsg(Operacao:
    TACBrTEFDOperacaoMensagem; Mensagem: string; var AModalResult:
    TModalResult);
var
   Fim : TDateTime;
   OldMensagem : String;
begin
  ULTIMA_MENSAGEM := Mensagem;

  case Operacao of
    opmOK:
      begin
        if ACBrTEFD1.GPAtual = gpPayGoWeb then
          PayGoWebExibeMensagem( Mensagem, tmOperador, CMilissegundosMensagem)
        else
          AModalResult := MessageDlg( Mensagem, mtInformation, [mbOK], 0);
      end;

    opmYesNo:
       AModalResult := MessageDlg( Mensagem, mtConfirmation, [mbYes, mbNo], 0);

    opmExibirMsgOperador:
      MensagemTEF(Mensagem,'') ;

    opmRemoverMsgOperador:
      MensagemTEF(' ','') ;

    opmExibirMsgCliente:
      MensagemTEF('', Mensagem) ;

    opmRemoverMsgCliente:
      MensagemTEF('', ' ') ;

    opmDestaqueVia:
      begin
        // Ivan OldMensagem := lMensagemOperador.Caption;
        try
          { Aguardando 3 segundos }
          Fim := IncSecond(now, 3)  ;
          repeat
            MensagemTEF(Mensagem + ' ' + IntToStr(SecondsBetween(Fim,now)), '');
            Sleep(200) ;
          until (now > Fim) ;
        finally
          MensagemTEF(OldMensagem, '');
        end;
      end;
  end;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1InfoECF(Operacao: TACBrTEFDInfoECF;
    var RetornoECF: string);
begin
   //try
   //   if not ACBrECF1.Ativo then
   //      ACBrECF1.Ativar ;
   //except
   //   { Para CliSiTEF ou V&SPague aplique o IF abaixo em sua aplicação, que
   //     permite saber se o Cupom foi concluido mesmo com o ECF desligado }
   //
   //   if (not ACBrTEFD1.TEF.Inicializado) and   { Está na inicialização ? }
   //      (Operacao = ineEstadoECF) and          { Quer Saber o estado do ECF ? (mas se chegou aqui é pq o ECF já está com problemas) }
   //      (ACBrTEFD1.GPAtual in [gpCliSiTef,gpVeSPague]) then
   //   begin
   //      { Leia o último Documento Gravado no seu Banco de Dados, e verifique
   //        se o Cupom já foi finalizado,ou se já foi aberto um CCD ou Gerencial...
   //        Exemplo:
   //
   //        Documento.Le(0);
   //
   //        if (Documento.Finalizado) or (pos(Documento.Denominacao,'CC|RG') > 0) then
   //           RetornoECF := 'R'
   //        else
   //           RetornoECF := 'O' ;
   //      }
   //
   //      //RetornoECF := 'O';    // Executará CancelarTransacoesPendentes;
   //      RetornoECF := 'R';    // Executará ConfirmarESolicitarImpressaoTransacoesPendentes;
   //      exit ;
   //   end ;
   //
   //   raise ;
   //end;

   case Operacao of
     ineSubTotal :
       RetornoECF := FloatToStr( TotalVenda ) ;

     ineTotalAPagar :
     begin
       // ACBrTEFD1.RespostasPendentes.TotalPago  deve ser subtraido, pois ACBrTEFD já subtrai o total dos pagamentos em TEF internamente
       RetornoECF := FloatToStr( RoundTo(TotalPago - ACBrTEFD1.RespostasPendentes.TotalPago, -2) );
     end;

     ineEstadoECF :
       begin
         (*
            "L" - Livre
            "V" - Venda de Itens
            "P" - Pagamento (ou SubTotal efetuado)
            "C" ou "R" - CDC ou Cupom Vinculado
            "G" ou "R" - Relatório Gerencial
            "N" - Recebimento Não Fiscal
            "O" - Outro
         *)
         if StatusVenda = 'Iniciada' then RetornoECF := 'V'
            else if StatusVenda = 'EmPagamento' then RetornoECF := 'P'
            else if StatusVenda = 'NaoFiscal' then RetornoECF := 'N'
            else if ((StatusVenda = 'Livre') or (StatusVenda = 'Finalizada') or (StatusVenda = 'Cancelada') or
             (StatusVenda = 'AguardandoTEF') or (StatusVenda = 'OperacaoTEF')) then RetornoECF := 'L'
         else RetornoECF := 'O' ;
       end;
   end;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1PayGoWebAguardaPinPad(OperacaoPinPad:
    TACBrTEFPGWebAPIOperacaoPinPad; var Cancelar: Boolean);
begin
  AdicionarLinhaLog( 'PayGoWebAguardaPinPad: '+
                     GetEnumName(TypeInfo(TACBrTEFPGWebAPIOperacaoPinPad), integer(OperacaoPinPad) ) );

  if FCanceladoPeloOperador then
  begin
    FCanceladoPeloOperador := False;
    Cancelar := True ;
  end
  else if (StatusVenda <> 'AguardandoTEF') then
  begin
    StatusVenda := 'AguardandoTEF';   // Liga Botão que permite cancelar
    FCanceladoPeloOperador := False;
  end;

  Application.ProcessMessages;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1PayGoWebExibeMensagem(Mensagem:
    string; Terminal: TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao:
    Integer);
var
  FormExibeMensagem: TFormExibeMensagem;
begin
  if (Mensagem = '') then
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',' ') ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(' ','') ;
  end

  else if MilissegundosExibicao >= 0 then
  begin
    FormExibeMensagem := TFormExibeMensagem.Create(Self);
    try
      FormExibeMensagem.Mensagem := Mensagem;
      FormExibeMensagem.TempoEspera := MilissegundosExibicao;
      FormExibeMensagem.ShowModal;
    finally
      FormExibeMensagem.Free;
    end;
  end

  else
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',Mensagem) ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(Mensagem,'') ;
  end;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1PayGoWebExibeMenu(Titulo: string;
    Opcoes: TStringList; var ItemSelecionado: Integer; var Cancelado: Boolean);
Var
  MR: TModalResult ;
  FormMenuTEF : TFormMenuTEF;
begin
  AdicionarLinhaLog( 'PayGoWebExibeMenu: '+Titulo + sLineBreak + Opcoes.Text );
  if Opcoes.Count < 1 then
  begin
    Cancelado := True;
    Exit;
  end;

  FormMenuTEF := TFormMenuTEF.Create(self);
  try
    FormMenuTEF.Titulo := Titulo;
    FormMenuTEF.Opcoes := Opcoes;
    FormMenuTEF.btVoltar.Visible := False;  // PayGoWeb não suporta Voltar
    FormMenuTEF.UsaTeclasDeAtalho := (copy(Opcoes[0],1,4) = '1 - ');
    FormMenuTEF.ItemSelecionado := ItemSelecionado;

    MR := FormMenuTEF.ShowModal ;

    if (MR = mrOK) then
      ItemSelecionado := FormMenuTEF.ItemSelecionado
    else
      Cancelado := True;
  finally
    FormMenuTEF.Free;
  end;
end;

procedure TFrmFinalizarOrcamento.ACBrTEFD1PayGoWebObtemCampo(DefinicaoCampo:
    TACBrTEFPGWebAPIDefinicaoCampo; var Resposta: string; var Validado,
    Cancelado: Boolean);
Var
  MR: TModalResult ;
  FormObtemCampo: TFormObtemCampo;
begin
  AdicionarLinhaLog( 'PayGoWebObtemCampo: '+DefinicaoCampo.Titulo );

  { NOTA: Se DefinicaoCampo.ValidacaoDado = "pgvSenhaLojista"
          Você deve chamar a Tela de Senha do seu sistema, e retornar o NOME do
          Operador, NUNCA a Senha digitada

  if (DefinicaoCampo.ValidacaoDado = pgvSenhaLojista) then
  begin
    Validado := True;
    Cancelado := False;
    Resposta := fOperador;
    Exit;
  end;
  }

  FormObtemCampo := TFormObtemCampo.Create(self);
  try
    FormObtemCampo.Titulo := DefinicaoCampo.Titulo;
    FormObtemCampo.TamanhoMaximo := DefinicaoCampo.TamanhoMaximo;
    FormObtemCampo.TamanhoMinimo := DefinicaoCampo.TamanhoMinimo;
    FormObtemCampo.Resposta := DefinicaoCampo.ValorInicial;
    FormObtemCampo.Ocultar := DefinicaoCampo.OcultarDadosDigitados;
    FormObtemCampo.Mascara := DefinicaoCampo.MascaraDeCaptura;
    FormObtemCampo.btVoltar.Visible := False;  // PayGoWeb não suporta Voltar;

    if (pos('R$', DefinicaoCampo.MascaraDeCaptura) > 0) or
       (pos('@.@@@,@@', DefinicaoCampo.MascaraDeCaptura) > 0) or
       (pos('@@@@@@,@@', DefinicaoCampo.MascaraDeCaptura) > 0) then
      FormObtemCampo.TipoCampo := tcoCurrency
    else
    begin
      case DefinicaoCampo.TiposEntradaPermitidos of
        pgApenasLeitura:
          FormObtemCampo.edtResposta.ReadOnly := True;
        pgtNumerico:
          if (pos('@,@@', DefinicaoCampo.MascaraDeCaptura) > 0) then
            FormObtemCampo.TipoCampo := tcoDecimal
          else
            FormObtemCampo.TipoCampo := tcoNumeric;
        pgtAlfabetico:
          FormObtemCampo.TipoCampo := tcoAlfa;
        pgtAlfaNum:
          FormObtemCampo.TipoCampo := tcoAlfaNum;
      else
        FormObtemCampo.TipoCampo := tcoString;
      end;
    end;

    MR := FormObtemCampo.ShowModal ;

    Cancelado := (MR <> mrOK) ;
    Resposta := FormObtemCampo.Resposta;

    if (FormObtemCampo.TipoCampo = tcoCurrency) then  // PayGoWeb não precisa de ponto decimal
      Resposta := OnlyNumber(Resposta);
  finally
    FormObtemCampo.Free;
  end;
end;

procedure TFrmFinalizarOrcamento.AtivarTEF;
begin
  AdicionarLinhaLog('- AtivarTEF');
  ConfigurarTEF;
  ACBrTEFD1.Inicializar(TACBrTEFDTipo.gpPayGoWeb);
  StatusVenda := 'NaoFiscal';
end;

procedure TFrmFinalizarOrcamento.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  lblVendedor.Caption := EmptyStr;
  if (DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger = 0) then
  begin
    lblVendedor.Caption := 'SEM VENDEDOR';
    lblVendedor.Refresh;
    Exit;
  end;

  vVendedor := UClassVendedor.RetornarDadosVendedor(DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger);

  try
    if (vVendedor.VdrId = 0) then
    begin
      lblVendedor.Caption := 'SEM VENDEDOR';
      lblVendedor.Refresh;
      Exit;
    end;

    if (not(DMOrcamento.fdqryTB_ECFECF_TIPO_CALC_COMISSAO.AsString = 'S') and ((vAcaoForm = 'I') or (vAcaoForm = 'A'))) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency := vVendedor.VdrComissao;

    lblVendedor.Caption := IntToStr(vVendedor.VdrId) +
                           ' - ' +
                           vVendedor.VdrApelido;
    lblVendedor.Refresh;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmFinalizarOrcamento.cxgrdbtblvw1CellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
var
  MeuKey: word;
begin
  MeuKey := VK_RETURN;
  cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(cxgrdFormaPgto ,
                                                MeuKey,
                                                []);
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
      if not(edtValorFPG.Value > 0) then
      begin
        if (pnlResumo.Enabled) then
          edtValorFPG.SetFocus;
        Exit;
      end;
      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);

      //Verifico se teve pagamento com cartão
//      if (DMOrcamento.fdqryTB_ECFECF_NFCE_EMITIR_CARTAO.AsString = 'S') then
//      begin
        if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_EMITIR_FINALIZAR.AsString = 'S') then
        begin
          if not(FrmMovOrcamento = nil) then
            FrmMovOrcamento.vTirarNFCe := True;

          if not(frmManMapaMesaTouch = nil) then
            frmManMapaMesaTouch.vTirarNFCe := True;
        end;
//      end;

      //Verifica se a forma de pagamento vai ter cliente
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'PZ') then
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
      if ((DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CH') and (DMOrcamento.fdqryTB_ECFECF_LANCAR_CHEQUE.AsString = 'S')) then
      begin
        AbrirTelaChequeRecebido;
        UClassOrcamento.AbrirQueryListaCheques(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end
      else

        if ((DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CC') or
           (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CD'))
        then
        begin
          panTEFADM.Visible := True;
          AtivarTEF;

          AValor := DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency;
          TotalVenda := TotalVenda + AValor;

          (*
            03: Crédito
            04: Débito
          *)
          if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CD') then
          begin
            AdicionarPagamento('04', TotalVenda);
          end
          else
          begin
            AdicionarPagamento('03', TotalVenda);
          end;

          // Se não der erro, efetua o pagamento
          HabilitarDigitacao(True);

          ShowMessage('Status Cartão: ' + ULTIMA_MENSAGEM);

          if (LeftStr(Trim(UpperCase(ULTIMA_MENSAGEM)), 6) = 'NEGADA') then
          begin
            ShowMessage('Abandonando a venda');
            exit;
          end;

          EfetuarPagamento;
        end
(*
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
      begin
        if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) <= TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.Value, 2)) then
        begin
          HabilitarDigitacao(True);
          edtValorFPG.SetFocus;
          raise Exception.Create('Valor do Cartão deve ser menor/igual ao Valor Restante - VERIFIQUE');
        end;

        if (DMOrcamento.fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO.AsString <> 'S') then
          EfetuarPagamento()
        else
          AbrirTelaFinalizarPrazo
      end
      else
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CD') then
      begin
        if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) <= TGlobal.GetInstance.Arredondar(DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.Value, 2)) then
        begin
          HabilitarDigitacao(True);
          edtValorFPG.SetFocus;
          raise Exception.Create('Valor do Cartão deve ser menor/igual ao Valor Restante - VERIFIQUE');
        end;

        EfetuarPagamento();
      end
*)
      else
      if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'IN') then
        keybd_event(VK_F12, 0, 0, 0)
      else
      begin
        if (DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_PERMITIR_TROCO.AsString = 'N') then
        begin
          if (TGlobal.GetInstance.Arredondar(dbedtFC_VALOR_TROCO.Value, 2) > 0) then
          begin
            HabilitarDigitacao(True);
            edtValorFPG.SetFocus;
            raise Exception.Create('Forma de pagamento não permite TROCO.');
          end;
        end;

        EfetuarPagamento();
      end;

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
    cxgrdFormaPgto.SetFocus;
  end;
end;

procedure TFrmFinalizarOrcamento.EfetuarPagamento;
begin
  try
    // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency < DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency) then
    begin
      //UClassOrcamento.IncluirOrcamentoParcela(DMOrcamento.fdmtbFormasPagtoESPECIE_MOEDA.AsString, edtValorFPG.Value);
      UClassOrcamento.IncluirOrcamentoParcela(DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString,
                                              DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE.AsString,
                                              DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_DESCRICAO.AsString,
                                              DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS.AsString,
                                              edtValorFPG.Value,
                                              DMOrcamento.fdqryLISTA_FORMA_PGTOFPG_ID.AsInteger);

      // Mudar status para sub Totalizado
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString = 'D') then
        UClassOrcamento.MudarStatusOrcamento('S');

      UClassOrcamento.AbrirQueryListaParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
//      // Calcular Total
      UClassOrcamento.CalcularOrcamento;


      edtValorFPG.Value := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(True);

      edtValorFPG.SetFocus;

      // Posicionar Forma de Pagamento no primeiro registro (Registro Padrão)
      //DMOrcamento.fdmtbFormasPagto.First;
      DMOrcamento.fdqryLISTA_FORMA_PGTO.First;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

  try

    // Verificar se Valor Pago igual ou maior que Valor Total Finaliza Cupom
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_PAGO.AsCurrency >= (DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency -
                                                                   DMOrcamento.fdqryTB_ORCAMENTOORC_TOTAL_BRINDE.AsCurrency))
    then
    begin
      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);

      // Gerar Financeiro
      UClassOrcamento.GerarFinanceiro(DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency,
                                      DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency);


      // Alterar Status Cupom para
      UClassOrcamento.MudarStatusOrcamento('F');

      //Baixar o estoque quando for ORÇAMENTO
      if (DMOrcamento.fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO.AsString = 'O') then
      begin
        UClassOrcamento.BaixaEstoqueOrcamento(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end;

      //Pode fechar que deu tudo certo
       FinalizaOrcamento;
      HabilitarDigitacao(True);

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
  //DMOrcamento.fdmtbFormasPagto.Close;
  DMOrcamento.fdqryLISTA_FORMA_PGTO.Close;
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
    if (UClassOrcamento.VerificarPermissao('Desconto Venda')) then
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
    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      // Abrir query
      UClassVendedor.AbrirQueryPesquisa();
      Application.CreateForm(TFrmManOrcamentoInformarVendedor, FrmManOrcamentoInformarVendedor);
      try
        // Abre tela para finalizar Cupom
        if (FrmManOrcamentoInformarVendedor.ShowModal = mrOk) then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
          DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_COD_SUPERVISOR.AsInteger;
          UClassOrcamento.CalcularOrcamento;
        end;
      finally
        FreeAndNil(FrmManOrcamentoInformarVendedor);
        UClassVendedor.FecharQueryPesquisa;
      end;
    end
    else
    if not(DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger > 0) then
    begin
      // Abrir query
      UClassVendedor.AbrirQueryPesquisa();
      Application.CreateForm(TFrmManOrcamentoInformarVendedor, FrmManOrcamentoInformarVendedor);
      try
        // Abre tela para finalizar Cupom
        if (FrmManOrcamentoInformarVendedor.ShowModal = mrOk) then
        begin
          DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
          DMOrcamento.fdqryTB_ORCAMENTOORC_SUPERVISOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_COD_SUPERVISOR.AsInteger;
          UClassOrcamento.CalcularOrcamento;
        end;
      finally
        FreeAndNil(FrmManOrcamentoInformarVendedor);
        UClassVendedor.FecharQueryPesquisa;
      end;
    end
    else
    begin
      UClassOrcamento.MostrarMensagem('Vendedor já foi informado.');
      Exit;
    end;
  end
  else
//  if (Key = VK_F8) and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
//  begin
//    // Abrir query
//    UClassComissionado.AbrirQueryPesquisa();
//    Application.CreateForm(TFrmManorcamentoInformarComissionario, FrmManOrcamentoInformarComissionario);
//    try
//      // Abre tela para finalizar Cupom
//      if (FrmManOrcamentoInformarComissionario.ShowModal = mrOk) then
//        DMOrcamento.fdqryTB_ORCAMENTOORC_COMISSIONADO.AsInteger := DMComissionado.fdqryPESQUISA_COMISSIONADOCOM_ID.AsInteger;
//    finally
//      FreeAndNil(FrmManOrcamentoInformarComissionario);
//      UClassComissionado.FecharQueryPesquisa;
//    end;
//  end//
//  else
  //F12 - Gravar sem finalizar.
  if (Key = VK_F12) then
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString <> 'S') then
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
      else
      begin
        FinalizaOrcamento()
      end;
    end
    else
    begin
      if ((DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString = 'S') or (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S')) then
        FinalizaOrcamento();
    end;
  end
  // ESC - Voltar pra tela de Cupom
  else
  if (key = VK_ESCAPE) then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString <> 'S') then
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
    end
    else
    begin
      if (MessageDlg('Deseja fechar a Finalização do Orçamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        vPodeFechar := True;
        ModalResult := mrCancel;
        Exit;
      end;
    end;
  end
  else
  if (Key = VK_F9) then
  begin
    if (MessageDlg('Deseja cancelar o(s) PAGAMENTO(S) realizado(s) no Orçamento?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
       UClassOrcamento.CancelarFinalizacao;
       vPodeFechar := True;
       ModalResult := mrCancel;
       Exit;
    end;
  end;
end;

procedure TFrmFinalizarOrcamento.FormShow(Sender: TObject);
var
  vValorDesconto, vValorFalta: Currency;
begin
  vPodeFechar := False;
  pgcParcelas.ActivePage := tsParcelas;

  Self.Height := 753;
  Self.Width := 1030;

  vValorDesconto := ((DMOrcamento.fdqryTB_ORCAMENTOORC_VALOR_TOTAL.AsCurrency -
                      DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency) -
                      DMOrcamento.fdqryTB_ORCAMENTOORC_TOTAL_BRINDE.AsCurrency);

  vValorFalta := DMOrcamento.fdqryTB_ORCAMENTOFC_VALOR_FALTA.AsCurrency;

  if (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F') and (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'I') then
  begin
    //UClassOrcamento.CalculaComissao(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
    UClassOrcamento.CalcularOrcamento;

    edtValorFPG.Text := FormatCurr(',0.00', vValorFalta);

    if (pnlResumo.Enabled) then
      edtValorFPG.SetFocus;
  end;

// Abrir Opções de Forma de Pagto
  if (TGlobal.GetInstance.UsuFinalizarOrcamento <> 'N') then
  begin
    UClassOrcamento.AbrirListaFormaPagto;
    UClassOrcamento.AbrirFormasPagto;
  end
  else
  begin
    edtValorFPG.clear;
    pnlResumo.Enabled := False;
    pnlFormaPagto.Enabled := False;
  end;

  UClassOrcamento.AbrirQueryListaParcelas(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);

  if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString <> 'S') then
    pnlMenuAjuda.Visible := (DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F');

  HabilitarDigitacao(DMOrcamento.fdqryTB_ORCAMENTOORC_STATUS.AsString <> 'F');

  edtDescAcresc.Value := vValorDesconto;
  edtPercDiferenca.Value := 0;

  edtPercDiferenca.Value :=  ((vValorDesconto)
                              * 100 / DMOrcamento.fdqryTB_ORCAMENTOORC_SUB_TOTAL.AsCurrency);

  edtValorFPG.Value := vValorFalta;

  if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString <> 'S') then
    lblLimparPgto.Visible := False;

  CarregarDadosVendedor;

//  if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_CAIXA_RECEBER.AsString = 'S') then
//     FrmManOrcamento.Visible := False;
end;

procedure TFrmFinalizarOrcamento.HabilitarDigitacao(pValor: Boolean);
begin
  //Desabilito os componentes para não ocorrer o problema de o usuário apertar alguma tecla durante o fechamento
  //e assim travar o sistema
  cxgrdFormaPgto.Enabled   := pValor;
  pnlPgtoDigitacao.Enabled := pValor;
  pnlBotoes.Enabled        := pValor;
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

procedure TFrmFinalizarOrcamento.AdicionarLinhaLog(AMensagem: String);
begin
  if (AMensagem <> lineLog) then
  begin
    lineLog := AMensagem;
    //mLog.Lines.Add(AMensagem);
  end;
end;

procedure TFrmFinalizarOrcamento.AdicionarLinhaImpressao(ALinha: String);
begin
  //mLog.Lines.Add(ALinha);

  if ACBrPosPrinter1.Ativo then
    ACBrPosPrinter1.Imprimir(ALinha);
end;

procedure TFrmFinalizarOrcamento.CancelarVenda;
begin
  AdicionarLinhaLog('- CancelarVenda');
  // AQUI você deve cancelar a sua venda no Banco de Dados, desfazendo baixa de
  // estoque ou outras operações que ocorreram durante a venda.

  StatusVenda := 'Cancelada';
  ACBrTEFD1.CancelarTransacoesPendentes;
end;

procedure TFrmFinalizarOrcamento.FinalizarVenda;
var
  SL: TStringList;
  i: Integer;
  DoctoFiscalOk: Boolean;
  MR: TModalResult;
begin
  try
    // AQUI você deve Chamar uma Rotina para Gerar e Transmitir o Documento Fiscal (NFCe ou SAT)
    // DoctoFiscalOk := not cbSimularErroNoDoctoFiscal.Checked;

    //  while not DoctoFiscalOk do
    //  begin
    //    MR := MessageDlg( 'Falha no Documento Fiscal' + sLineBreak +
    //                      'Tentar Novamente ?', mtConfirmation,
    //                      [mbYes, mbNo, mbIgnore], 0);
        (*
          if (MR = mrIgnore) then
            cbSimularErroNoDoctoFiscal.Checked := False
          else if (MR <> mrYes) then
            raise Exception.Create('Erro no Documento Fiscal');
        *)

        // AQUI você deve Chamar uma Rotina para Gerar e Transmitir o Documento Fiscal (NFCe ou SAT)
        // DoctoFiscalOk := not cbSimularErroNoDoctoFiscal.Checked;
    //  end;

    SL := TStringList.Create;
    try
      // Ao invés do relatório abaixo, você deve enviar a impressão de um DANFCE ou Extrato do SAT

      SL.Add(PadCenter( ' COMPROVANTE DE OPERAÇÃO ', 50, {ACBrPosPrinter1.Colunas,} '-'));
      SL.Add('Número: <n>' + FormatFloat('000000',1 {Venda.NumOperacao}) + '</n>');
      SL.Add('Data/Hora: <n>' + FormatDateTimeBr(Now) + '</n>');
      SL.Add('</linha_simples>');
      SL.Add('');
      SL.Add('Valor Inicial...: <n>' + FormatFloatBr(0) + '</n>');
      SL.Add('Total Descontos.: <n>' + FormatFloatBr(TotalDesconto) + '</n>');
      SL.Add('Total Acréscimos: <n>' + FormatFloatBr(TotalAcrescimo) + '</n>');
      SL.Add('</linha_simples>');
      SL.Add('VALOR FINAL.....: <n>' + FormatFloatBr(TotalVenda) + '</n>');
      SL.Add('');
      SL.Add(PadCenter( ' Pagamentos ', 50 {ACBrPosPrinter1.Colunas}, '-'));

      (*
        for i := 0 to Pagamentos.Count-1 do
        begin
          with Pagamentos[i] do
          begin
            if not Cancelada then
              SL.Add(PadSpace( TipoPagamento+' - '+DescricaoTipoPagamento(TipoPagamento)+'|'+
                               FormatFloatBr(ValorPago)+'|'+Rede, ACBrPosPrinter1.Colunas, '|') );
          end;
        end;
      *)

      SL.Add('</linha_simples>');

      SL.Add('Total Pago......: <n>' + FormatFloatBr(TotalPago) + '</n>');
      if (Troco > 0) then
        SL.Add('Troco...........: <n>' + FormatFloatBr(Troco) + '</n>');

      SL.Add('</linha_dupla>');
      SL.Add('</corte>');
      AdicionarLinhaImpressao(SL.Text);
    finally
      SL.Free;
    end;

    StatusVenda := 'Finalizada';
    ACBrTEFD1.ImprimirTransacoesPendentes();
  except
    CancelarVenda;
  end;
end;

procedure TFrmFinalizarOrcamento.PayGoWebExibeMensagem(Mensagem: String;
  Terminal: TACBrTEFPGWebAPITerminalMensagem; MilissegundosExibicao: Integer);
var
  FormExibeMensagem: TFormExibeMensagem;
begin
  if (Mensagem = '') then
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',' ') ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(' ','') ;
  end

  else if MilissegundosExibicao >= 0 then
  begin
    FormExibeMensagem := TFormExibeMensagem.Create(Self);
    try
      FormExibeMensagem.Mensagem := Mensagem;
      FormExibeMensagem.TempoEspera := MilissegundosExibicao;
      FormExibeMensagem.ShowModal;
    finally
      FormExibeMensagem.Free;
    end;
  end

  else
  begin
    if (Terminal in [tmCliente, tmTodas]) then
      MensagemTEF('',Mensagem) ;
    if (Terminal in [tmOperador, tmTodas]) then
      MensagemTEF(Mensagem,'') ;
  end;
end;

procedure TFrmFinalizarOrcamento.MensagemTEF(const MsgOperador, MsgCliente: String);
begin
  if (MsgOperador <> '') then
    lMensagemOperador.Caption := MsgOperador;

  if (LeftStr(Trim(UpperCase(MsgOperador)), 6) = 'NEGADA') then
    ULTIMA_MENSAGEM := 'NEGADA';

  if (MsgCliente <> '') then
    lMensagemCliente.Caption := MsgCliente;

  pMensagemOperador.Visible := (Trim(lMensagemOperador.Caption) <> '');
  pMensagemCliente.Visible := (Trim(lMensagemCliente.Caption) <> '');
  pMensagem.Visible := pMensagemOperador.Visible or pMensagemCliente.Visible;

  Application.ProcessMessages;
end;

procedure TFrmFinalizarOrcamento.ConfigurarTEF;
begin
  AdicionarLinhaLog('- ConfigurarTEF');
  ACBrTEFD1.ArqLOG := 'c:\temp\parma.txt';
  ACBrTEFD1.ImprimirViaClienteReduzida := true;
  ACBrTEFD1.MultiplosCartoes := true;
  ACBrTEFD1.ConfirmarAntesDosComprovantes := true;
  ACBrTEFD1.NumeroMaximoCartoes := 5;
  ACBrTEFD1.SuportaDesconto := true;
  ACBrTEFD1.SuportaSaque := true;

  ACBrTEFD1.Identificacao.SoftwareHouse := 'ParmaSoft';
  ACBrTEFD1.Identificacao.RegistroCertificacao := '95968';
  ACBrTEFD1.Identificacao.NomeAplicacao := 'ParmaGestor';
  ACBrTEFD1.Identificacao.VersaoAplicacao := '1.0';

  ACBrTEFD1.TEFPayGo.SuportaReajusteValor := true;
  ACBrTEFD1.TEFPayGo.SuportaNSUEstendido := True;
  ACBrTEFD1.TEFPayGo.SuportaViasDiferenciadas := True;

  ACBrTEFD1.TEFPayGoWeb.ExibicaoQRCode := qreExibirNoPinPad;
  ACBrTEFD1.TEFPayGoWeb.ExibicaoQRCode := qreAuto;

  //ACBrTEFD1.TEFPayGoWeb.DiretorioTrabalho := 'C:\PAYGOWEB';
  //ACBrTEFD1.PathBackup := 'C:\TEF\TER01';
  //ACBrTEFD1.TEFPayGoWeb.PathDLL := 'C:\DLLs';

  // Configura  es abaixo s o obrigat rios, para funcionamento de N o Fiscal //
  ACBrTEFD1.AutoEfetuarPagamento := False;
  ACBrTEFD1.AutoFinalizarCupom := False;
end;

procedure TFrmFinalizarOrcamento.ConfigurarPosPrinter;
begin
  AdicionarLinhaLog('- ConfigurarPosPrinter');
  ACBrPosPrinter1.Desativar;
  ACBrPosPrinter1.Modelo := TACBrPosPrinterModelo.ppTexto;
  ACBrPosPrinter1.PaginaDeCodigo := TACBrPosPaginaCodigo.pc850;
  ACBrPosPrinter1.Porta := 'c:\temp\parma.txt';
  ACBrPosPrinter1.ColunasFonteNormal := 40;
  ACBrPosPrinter1.LinhasEntreCupons := 0;
  ACBrPosPrinter1.EspacoEntreLinhas := 0;
end;

procedure TFrmFinalizarOrcamento.AtivarPosPrinter;
begin
  AdicionarLinhaLog('- AtivarPosPrinter');
  ConfigurarPosPrinter;
  if (ACBrPosPrinter1.Porta <> '') then
    ACBrPosPrinter1.Ativar
  else
    raise Exception.Create('Porta n o definida');
end;

procedure TFrmFinalizarOrcamento.Ativar;
begin
  AdicionarLinhaLog('- Ativar');

  try
    AtivarPosPrinter;
  except
    On E: Exception do
    begin
      ShowMessage(e.Message);
    end;
  end;
  AtivarTEF;
end;

procedure TFrmFinalizarOrcamento.AdicionarPagamento(const Indice: String; AValor: Double);
var
  Ok, TemTEF: Boolean;
  ReajusteValor: Double;
  UltResp: TACBrTEFResp;

  procedure InformarParametrosCartaoCredito;
  begin
    // Instruindo CRT a apenas transações de Crédito...
    if (ACBrTEFD1.GPAtual = gpPayGoWeb) then
    begin
      ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_CARDTYPE]:='01'; //01: crédito;  3 = 1 crédito + 2 débito
      //ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_PAYMNTTYPE]:='1'; //01: crédito
      //ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_FINTYPE]:='1'; //01: à vista, 2: parcelado
      //ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_AUTHSYST]:='REDE';
      //ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_INSTALLMENTS]:='3';
    end
    else if (ACBrTEFD1.GPAtual = gpCliSiTef) then
      ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 3;
  end;

  procedure InformarParametrosCartaoDebito;
  begin
    // Instruindo CRT a apenas transações de Débito
    if (ACBrTEFD1.GPAtual = gpPayGoWeb) then
    begin
      ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_CARDTYPE]:='02'; //02: débito
      //ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_FINTYPE]:='01'; //01: à vista
    end
    else if (ACBrTEFD1.GPAtual = gpCliSiTef) then
      ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 2;
  end;

  procedure InformarParametrosCarteiraDigital;
  begin
    // Instruindo CRT a apenas transações de Débito
    if (ACBrTEFD1.GPAtual = gpPayGoWeb) then
      ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_PAYMNTTYPE]:='8' // Modalidade de pagamento:   1: cartão   2: dinheiro   4: cheque   8: carteira virtual
    else if (ACBrTEFD1.GPAtual = gpCliSiTef) then
    begin
      (*
        case cbxQRCode.ItemIndex of
          3,4:ACBrTEFD1.TEFCliSiTef.Restricoes  := '{DevolveStringQRCode=1}'; {No CheckOut}
        else
          ACBrTEFD1.TEFCliSiTef.Restricoes := '{DevolveStringQRCode=0}'; {No PinPad}
        end;
      *)
      ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 122;
    end;
  end;

  procedure InformarParametrosVoucher;
  begin
    // Instruindo CRT a apenas transações de Débito
    if (ACBrTEFD1.GPAtual = gpPayGoWeb) then
    begin
      ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_PAYMNTTYPE]:='1'; // Modalidade de pagamento:   1: cartão   2: dinheiro   4: cheque   8: carteira virtual
      ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.ValueInfo[PWINFO_CARDTYPE]:='04'; // 1: crédito 2: débito 4: voucher/PAT 8: private label 16: frota 128: outros
    end;
  end;

begin
  Ok := False;
  TemTEF := False;

  FIndicePagto := Indice;
  if (ACBrTEFD1.GPAtual = gpPayGoWeb) then
    ACBrTEFD1.TEFPayGoWeb.ParametrosAdicionais.Clear
  else if (ACBrTEFD1.GPAtual = gpCliSiTef) then
    ACBrTEFD1.TEFCliSiTef.OperacaoCRT := 0;

  try
    // ** NOTA **
    // Usa '01' como Indice de Forma de Pagamento de ECF, para todas as operações TEF,
    // para evitar que o ACBrTEFD tente separar os Comprovantes por Forma de Pagamento

    if (Indice = '02') then          // 02-CHEQUE
    begin
      Ok := ACBrTEFD1.CHQ(AValor, '01');
      TemTEF := True;
    end

    else if (Indice = '03') then     // 03-CREDITO
    begin
      InformarParametrosCartaoCredito;
      Ok := ACBrTEFD1.CRT(AValor, '01');
      TemTEF := True;
    end

    else if (Indice = '04') then     // 04-DEBITO
    begin
      InformarParametrosCartaoDebito;
      Ok := ACBrTEFD1.CRT(AValor, '01');
      TemTEF := True;
    end

    else if (Indice = '05') then    // 05-CARTEIRA DIGITAL
    begin
      if (ACBrTEFD1.GPAtual = gpTefElgin) then
        Ok := ACBrTEFD1.TEFElgin.PIX(AValor, '01')
      else
      begin
        FTestePayGo := 27;
        InformarParametrosCarteiraDigital;
        Ok := ACBrTEFD1.CRT(AValor, '01');
        TemTEF := True;
      end;
    end

    else if (Indice = '06') then    // 05-VALE REFEICAO
    begin
      InformarParametrosVoucher;
      Ok := ACBrTEFD1.CRT(AValor, '01');
      TemTEF := True;
    end
    else
      Ok := True;                  // Pagamentos não TEF

  finally
    StatusVenda := 'EmPagamento';
  end;

  if Ok then
  begin
    if TemTEF then
    begin
      UltResp := ACBrTEFD1.RespostasPendentes[ACBrTEFD1.RespostasPendentes.Count-1];

      NSU := UltResp.NSU;
      Rede := UltResp.Rede;
      RedeCNPJ := UltResp.NFCeSAT.CNPJCredenciadora;
      TotalPago := TotalVenda;

      // Calcula a Diferença do Valor Retornado pela Operação TEF do Valor que
      //   Informamos no CRT/CHQ
      ReajusteValor := RoundTo(UltResp.ValorTotal - ValorPago, -2);

      Saque := UltResp.Saque;
      if (Saque > 0) then
      begin
        // Se houve Saque na operação TEF, devemos adicionar no ValorPago,
        //   para que o Saque conste como Troco
        ValorPago := ValorPago + Saque
      end
      else if ReajusteValor > 0 then
      begin
        // Se não é Saque, mas houve acréscimo no valor Retornado, devemos lançar
        //   o Reajuste como Acréscimo na venda
        TotalAcrescimo := TotalAcrescimo + ReajusteValor;
      end;

      Desconto := UltResp.Desconto;
      if Desconto > 0 then
      begin
        // Se houve Desconto na Operação TEF, devemos subtrair do ValorPago
        //   e lançar um Desconto no Total da Transacao
        ValorPago := ValorPago - Desconto;
        TotalDesconto := TotalDesconto + Desconto;
      end
      else if (ReajusteValor < 0) then
      begin
        // Se não é Desconto, mas houve redução no Valor Retornado, devemos
        //   considerar a redução no ValorPago, pois a Adquirente limitou o
        //   valor da Operação, a um máximo permitido... Deverá fechar o cupom,
        //   com outra forma de Pagamento
        ValorPago := ValorPago + ReajusteValor;
      end;
    end
    else
      Confirmada := True;

    // AtualizarPagamentosVendaNaInterface;

    if (TotalPago >= TotalVenda) then
      FinalizarVenda;
  end;
end;


end.


