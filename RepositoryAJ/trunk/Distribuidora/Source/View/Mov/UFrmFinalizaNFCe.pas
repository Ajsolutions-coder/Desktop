unit UFrmFinalizaNFCe;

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
  dxSkinOffice2013LightGray, dxUIAClasses, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmFinalizarNFCe = class(TForm)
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
    pnlResumoPagamento: TPanel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtFC_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit;
    dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    dbedtNF_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtNF_VOLUME: TcxDBCurrencyEdit;
    pgcParcelas: TPageControl;
    tsParcelas: TTabSheet;
    Panel1: TPanel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl14: TLabel;
    edtPercDiferenca: TcxCurrencyEdit;
    edtDescAcresc: TcxCurrencyEdit;
    Label1: TLabel;
    lblLimparPgto: TLabel;
    cxgrdFormaPgto: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_EMPRESA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_ID: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_NR_PARCELAS: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_ENTRADA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_STATUS: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_APLICAR_DESPESA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_VALOR_DESPESA: TcxGridDBColumn;
    gridItensDBTableViewInventarioDBTableView1GridDBTableView2FPG_VALOR_PEDIDO_DESPESA: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    cxgrdParcelas: TcxGrid;
    cxgrdParcelasDBTableView1: TcxGridDBTableView;
    cxgrdParcelasLevel1: TcxGridLevel;
    gridItensDBTableView1ParcelasDBTableView1NFPG_SEQ_PGTO: TcxGridDBColumn;
    gridItensDBTableView1ParcelasDBTableView1NFPG_FORMA_PGTO: TcxGridDBColumn;
    gridItensDBTableView1ParcelasDBTableView1NFPG_VALOR_PGTO: TcxGridDBColumn;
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
    procedure AbrirTelaFinalizarPrazo();
    procedure AbrirTelaAcrescimoDesconto(pAcao: string);
    procedure AbrirTelaChequeRecebido();
    procedure FinalizaNFCe();
    var
      vPodeFechar: Boolean;
  public
    { Public declarations }
    var
      vAcaoForm: string;
  end;

var
  FrmFinalizarNFCe: TFrmFinalizarNFCe;
  vClienteCodigo: Integer;
  vMensagemRodape: string;
  vComprovanteCliente: TStrings;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassRecebimento, UDMBase,
  UFrmFinalizaNFCePrazo,  UClassVendedor, UDMVendedor, UClassComissionado, UManNFCe,
  UDMNFCe, UManNFCeDescontoAcrescimo, UManNFCeChequeRecebido, UFrmNFCePesquisaCliente,
  UManNFCeInformarVendedor, UFrmManNFCeClienteAvulso;

procedure TFrmFinalizarNFCe.AbrirTelaAcrescimoDesconto(pAcao: string);
begin
  try
    HabilitarDigitacao(False);

    //Validar Desconto
    if (DMNFCe.fdqryTB_NFCeECF_DESCONTO_NFCE.AsString <> 'S') then
    begin
      if (UClassNotaFiscalEmitida.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger) <= 0) then
      begin
        MessageDlg('OPERAÇÃO NÃO PERMITIDA - ITENS DA NFC-E NÃO PERMITEM DESCONTO!' + #13#10,  mtError, [mbOK], 0);
        Exit;
      end;
    end;

    Application.CreateForm(TfrmManNFCeDescontoAcrescimo, frmManNFCeDescontoAcrescimo);

    if (pAcao = 'D') then
      frmManNFCeDescontoAcrescimo.ParametroAbertura.pString01 := 'Desconto NFC-e'
    else
      frmManNFCeDescontoAcrescimo.ParametroAbertura.pString01 := 'Acréscimo NFC-e';

    frmManNFCeDescontoAcrescimo.ParametroAbertura.pString03 := 'NFC-e';
    try
      frmManNFCeDescontoAcrescimo.lblDescricao.Caption := ifthen(pAcao = 'D', 'Desconto no Total', 'Acréscimo no Total');
      if (frmManNFCeDescontoAcrescimo.ShowModal = mrOk) then
      begin
        if (pAcao = 'D') then
        begin
          if (frmManNFCeDescontoAcrescimo.vIndicador = '%') and (frmManNFCeDescontoAcrescimo.vValor >= 100) then
            raise Exception.Create('Não é possível aplicar 100% de desconto.')
          else
          if (frmManNFCeDescontoAcrescimo.vIndicador = '$') and (frmManNFCeDescontoAcrescimo.vValor >= DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency) then
            raise Exception.Create('Não é possível aplicar desconto maior que o Valor Total.')
          else
          if (frmManNFCeDescontoAcrescimo.vIndicador = '$') and (frmManNFCeDescontoAcrescimo.vValor >= (UClassNotaFiscalEmitida.RetornarValorAplicarDescNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger))) then
            raise Exception.Create('Não é possível aplicar desconto maior que o valor dos itens que permitem desconto.');

        end;
        // Aplicar Desconto
        UClassNotaFiscalEmitida.AcrescimoDescontoNFCe(pAcao,
                                                      frmManNFCeDescontoAcrescimo.vIndicador,
                                                      frmManNFCeDescontoAcrescimo.vValor);
      end;
    finally
      edtDescAcresc.Value := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency -
                              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency);

      edtPercDiferenca.Value := 0;

      edtPercDiferenca.Value :=  ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency -
                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency) * 100 /
                                   DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency);

      FreeAndNil(frmManNFCeDescontoAcrescimo);
      edtValorFPG.Value := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsCurrency;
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

procedure TFrmFinalizarNFCe.AbrirTelaChequeRecebido;
var
  vAberturaCheque: TParametro;
begin
  vAberturaCheque.pInteger01 := 0;
  vAberturaCheque.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'NFCE';
  vAberturaCheque.pInteger03 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  vAberturaCheque.pInteger04 := 0; // Caixa
  try
    FrmManNFCeChequeRecebido := TFrmManNFCeChequeRecebido.Create(Self, 'I', vAberturaCheque);
    FrmManNFCeChequeRecebido.vValor := edtValorFPG.Value;

    if (FrmManNFCeChequeRecebido.ShowModal = mrok)then
      EfetuarPagamento;

    //Habilitar e desabilitar digitacao
    HabilitarDigitacao(True);

    if (pnlResumo.Enabled) then
      edtValorFPG.SetFocus;
  finally
    FrmManNFCeChequeRecebido.Release;
  end;
end;

procedure TFrmFinalizarNFCe.AbrirTelaFinalizarPrazo;
begin
  Application.CreateForm(TFrmFinalizaNFCePrazo, FrmFinalizaNFCePrazo);
  try
    FrmFinalizaNFCePrazo.vValorPrazo     := edtValorFPG.Value;
    FrmFinalizaNFCePrazo.vTipoMoeda      := DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString;
    FrmFinalizaNFCePrazo.vDescricaoMoeda := DMNFCe.fdqryLISTA_FORMA_PGTOFPG_DESCRICAO.AsString;

    if (FrmFinalizaNFCePrazo.ShowModal = mrOk) then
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
    FreeAndNil(FrmFinalizaNFCePrazo);
  end;
end;

procedure TFrmFinalizarNFCe.cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  try
    //Tecla [CTRL+S] - Suprimento
    if ((Shift = [ssCtrl]) and (Key = VK_F5)) then
    begin
      Application.CreateForm(TFrmManNFCeClienteAvulso, FrmManNFCeClienteAvulso);
      try
        if (FrmManNFCeClienteAvulso.ShowModal = mrOk) then
          Key := VK_RETURN;
      finally
        FreeAndNil(FrmManNFCeClienteAvulso);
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
      if (DMNFCe.fdqryTB_NFCeECF_NFCE_EMITIR_CARTAO.AsString = 'S') then
      begin
        if (DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
          //nao esquecer de liberar quando for fazer o TEF
          //FrmMovOrcamento.vTemCartao := True;
      end;

      //Verifica se a forma de pagamento vai ter cliente
      if (DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'PZ') then
      begin
        if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) = TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.Value, 2)) then
        begin
          HabilitarDigitacao(True);
          edtValorFPG.SetFocus;
          raise Exception.Create('Valor à Prazo deve ser igual ao Valor Restante - VERIFIQUE');
        end;
        AbrirTelaFinalizarPrazo;
      end
      else
      if ((DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CH') and (DMNFCe.fdqryTB_NFCeECF_LANCAR_CHEQUE.AsString = 'S')) then
      begin
        AbrirTelaChequeRecebido;
      end
      else
      if (DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
      begin
        if (DMNFCe.fdqryLISTA_FORMA_PGTOFPG_PERMITIR_TROCO.AsString <> 'S') then
        begin
          if not(TGlobal.GetInstance.Arredondar(edtValorFPG.Value, 2) <= TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.Value, 2)) then
          begin
            HabilitarDigitacao(True);
            edtValorFPG.SetFocus;
            raise Exception.Create('Valor do Cartão deve ser menor/igual ao Valor Restante - VERIFIQUE');
          end;
        end;

        if (DMNFCe.fdqryTB_NFCeECF_CONTROLAR_CARTAO_CREDITO.AsString <> 'S') then
          EfetuarPagamento()
        else
          AbrirTelaFinalizarPrazo
      end
      else
      if (DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'IN') then
        keybd_event(VK_F12, 0, 0, 0)
      else
      begin
        if (DMNFCe.fdqryLISTA_FORMA_PGTOFPG_PERMITIR_TROCO.AsString = 'N') then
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

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime := getDate;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarNFCe.edtValorFPGExit(Sender: TObject);
var
  vTroco: Currency;
begin
  vTroco := TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency + edtValorFPG.Value, 2) -
            TGlobal.GetInstance.Arredondar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency ,2);
  if  (vTroco > 0) then
    dbedtFC_VALOR_TROCO.Value := vTroco
  else
    dbedtFC_VALOR_TROCO.Value := 0;
end;

procedure TFrmFinalizarNFCe.edtValorFPGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Tecla Enter = se não informou valor joga valor total
  if (Key = VK_RETURN) then
  begin
    cxgrdFormaPgto.SetFocus;
  end;
end;

procedure TFrmFinalizarNFCe.EfetuarPagamento;
var
  vVlrDcto, vPercComissao: Currency;
  vVendedor: TVendedor;
begin
  try
    if (edtValorFPG.Value >= DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsCurrency) then
      vVlrDcto := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsCurrency
    else
      vVlrDcto := edtValorFPG.Value;

    // Se valor pago maior ou igual Valor total, pula esse blo e vai para finalizar cupom
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency < DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency) then
    begin
      UClassNotaFiscalEmitida.IncluirRecebimentosNFCe(DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString,
                                                      DMNFCe.fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE.AsString,
                                                      DMNFCe.fdqryLISTA_FORMA_PGTOFPG_DESCRICAO.AsString,
                                                      edtValorFPG.Value,
                                                      vVlrDcto);

//      // Mudar status para sub Totalizado
//      if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'D') then
//        UClassNotaFiscalEmitida.AtualizarStatusNotaFiscal('D');

      UClassNotaFiscalEmitida.AbrirQueryListaRecebidosNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

      // Calcular Total
      UClassNotaFiscalEmitida.CalcularValorNotaFiscal(vAcaoManutencao);

      edtValorFPG.Value := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsCurrency;

      if ((vAcaoForm = 'A') or (vAcaoForm = 'I')) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TROCO.AsCurrency := dbedtFC_VALOR_TROCO.Value;

      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(True);

      edtValorFPG.SetFocus;

      // Posicionar Forma de Pagamento no primeiro registro (Registro Padrão)
      DMNFCe.fdqryLISTA_FORMA_PGTO.First;
    end;
  except
    on E : Exception do
    begin
       MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

  try
    // Verificar se Valor Pago igual ou maior que Valor Total Finaliza Cupom
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency >= DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency) then
    begin
      //Habilitar e desabilitar digitacao
      HabilitarDigitacao(False);

      try
        vPercComissao := 0;
        vVendedor := UClassVendedor.RetornarDadosVendedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger);
        if (vVendedor.VdrId > 0) then
        begin
          vPercComissao := vVendedor.VdrComissao;

          if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString = EmptyStr) then
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS.AsString := ' VENDEDOR: ' + vVendedor.VdrApelido;
        end;
      finally
        FreeAndNil(vVendedor);
      end;

      // Gerar Financeiro
      UClassNotaFiscalEmitida.GerarFinanceiroNFCe(vPercComissao);

      //Pode fechar que deu tudo certo
      FinalizaNFCe;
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

procedure TFrmFinalizarNFCe.FinalizaNFCe;
begin
  try
    vPodeFechar := True;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizarNFCe.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  DMNFCe.fdqryLISTA_FORMA_PGTO.Close;
end;

procedure TFrmFinalizarNFCe.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmFinalizarNFCe.FormKeyDown(AbrirQueryFormaPagto: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F5] - Cliente Avulso
  if ((Shift = [ssCtrl]) and (Key = VK_F5)) then
  begin
    if ((vAcaoForm = 'A') or (vAcaoForm = 'I')) then
    begin
      Application.CreateForm(TFrmManNFCeClienteAvulso, FrmManNFCeClienteAvulso);
      try
        if (FrmManNFCeClienteAvulso.ShowModal = mrOk) then
          Key := VK_RETURN;
      finally
        FreeAndNil(FrmManNFCeClienteAvulso);
      end;
      Exit;
    end;
  end
  else
  // F1 - Mostra painel com ajusa para atalho
  if (Key = VK_F1) then
    pnlMenuAjuda.Visible := not pnlMenuAjuda.Visible
  // ESC - Voltar pra tela de Cupom
  else
  if (Key = VK_F7) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'F') then
  begin
    if (UClassNotaFiscalEmitida.VerificarPermissaoNFCe('Desconto NFC-e')) then
      AbrirTelaAcrescimoDesconto('D');
  end
  else
  if (Key = VK_F11) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'F') then
  begin
    if ((vAcaoForm = 'A') or (vAcaoForm = 'I')) then
      AbrirTelaAcrescimoDesconto('A');
  end
  else
  if (Key = VK_F5) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'F') then
  begin
    if ((vAcaoForm = 'A') or (vAcaoForm = 'I')) then
    begin
      //Abrir tela pesquisa cliente
      UClassNotaFiscalEmitida.AbrirQueryPesquisaClienteNFCe;
      try
        // Abre tela para finalizar Cupom
        Application.CreateForm(TFrmNFCePesquisaCliente, FrmNFCePesquisaCliente);
        if (FrmNFCePesquisaCliente.ShowModal = mrOk) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMNFCe.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;

      finally
        FreeAndNil(FrmNFCePesquisaCliente);
        UClassNotaFiscalEmitida.FecharQueryPesquisaClienteNFCe;
      end;
    end;
  end
  else
  if (Key = VK_F6) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'F') then
  begin
    if ((vAcaoForm = 'A') or (vAcaoForm = 'I')) then
    begin
      // Abrir query
      UClassVendedor.AbrirQueryPesquisa();
      Application.CreateForm(TFrmManNFCeInformarVendedor, FrmManNFCeInformarVendedor);
      try
        // Abre tela para finalizar Cupom
        if (FrmManNFCeInformarVendedor.ShowModal = mrOk) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger;
      finally
        FreeAndNil(FrmManNFCeInformarVendedor);
        UClassVendedor.FecharQueryPesquisa;
      end;
    end;
  end
  //F12 - Gravar sem finalizar.
  else
  if (Key = VK_F12) then
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'F') then
    begin
      if (DMNFCe.fdqryTB_NFCeECF_RESTAURANTE.AsString <> 'S') then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_TOTAL_PAGO.AsCurrency = 0) then
          FinalizaNFCe()
        else
        begin
          if (pnlResumo.Enabled) then
            edtValorFPG.SetFocus;
          raise Exception.Create('NFC-e SUBTOTALIZADO.');
        end;
      end
      else
      begin
        FinalizaNFCe()
      end;
    end
    else
    begin
      if ((DMNFCe.fdqryTB_NFCeECF_RESTAURANTE.AsString = 'S') or (DMNFCe.fdqryTB_NFCeECF_DELIVERY.AsString = 'S')) then
        FinalizaNFCe();
    end;
  end
  // ESC - Voltar pra tela de Cupom
  else
  if (key = VK_ESCAPE) then
  begin
    if ((vAcaoForm = 'A') or (vAcaoForm = 'I')) then
    begin
      if (DMNFCe.fdqryTB_NFCeECF_RESTAURANTE.AsString <> 'S') then
      begin
        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'F') or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString = 'I')  then
        begin
          vPodeFechar := True;
          ModalResult := mrCancel;
          Exit;
        end;
        if (MessageDlg('Deseja Cancelar Finalização do NFC-e?', mtConfirmation, mbYesNo, 0) = mrYes) then
        begin
           UClassNotaFiscalEmitida.CancelarFinalizacaoNFCe;
           vPodeFechar := True;
           ModalResult := mrCancel;
           Exit;
        end;
      end
      else
      begin
        if (MessageDlg('Deseja fechar a Finalização do NFCe?', mtConfirmation, mbYesNo, 0) = mrYes) then
        begin
          vPodeFechar := True;
          ModalResult := mrCancel;
          Exit;
        end;
      end;
    end
    else
    begin
      vPodeFechar := True;
      ModalResult := mrCancel;
      Exit;
    end;
  end
  else
  if (Key = VK_F9) then
  begin
    if ((vAcaoForm = 'A') or (vAcaoForm = 'I')) then
    begin
      if (MessageDlg('Deseja cancelar o(s) PAGAMENTO(S) realizado(s) na NFC-e?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
         UClassNotaFiscalEmitida.CancelarFinalizacaoNFCe;
         vPodeFechar := True;
         ModalResult := mrCancel;
         Exit;
      end;
    end
    else
    begin
      vPodeFechar := True;
      ModalResult := mrCancel;
      Exit;
    end;
  end;
end;

procedure TFrmFinalizarNFCe.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  pgcParcelas.ActivePage := tsParcelas;

  pnlResumo.Enabled := ((vAcaoForm = 'A') or (vAcaoForm = 'I'));
  pnlResumoPagamento.Enabled := ((vAcaoForm = 'A') or (vAcaoForm = 'I'));
  pnlFormaPagto.Enabled := ((vAcaoForm = 'A') or (vAcaoForm = 'I'));
  pgcParcelas.Enabled := ((vAcaoForm = 'A') or (vAcaoForm = 'I'));

  UClassNotaFiscalEmitida.AbrirQueryListaRecebidosNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  // Calcular Total
  UClassNotaFiscalEmitida.CalcularValorNotaFiscal(vAcaoForm);

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'F') and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'I') then
  begin
    edtValorFPG.Text := FormatCurr(',0.00', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsCurrency);
    if (pnlResumo.Enabled) then
      edtValorFPG.SetFocus;
  end;

  // Abrir Opções de Forma de Pagto
  if ((vAcaoForm = 'A') or (vAcaoForm = 'I')) then
  begin
    if (TGlobal.GetInstance.UsuFinalizarOrcamento <> 'N') then
    begin
      UClassNotaFiscalEmitida.AbrirListaFormaPagtoNFCe;
    end
    else
    begin
      edtValorFPG.clear;
      pnlResumo.Enabled := False;
      pnlFormaPagto.Enabled := False;
    end;
  end;

  if (DMNFCe.fdqryTB_NFCeECF_DELIVERY.AsString <> 'S') then
    pnlMenuAjuda.Visible := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'F');

  HabilitarDigitacao(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_STATUS.AsString <> 'F');

  edtDescAcresc.Value := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency - DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency);
  edtPercDiferenca.Value := 0;

  edtPercDiferenca.Value :=  ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency -
                               DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency) * 100 /
                               DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS.AsCurrency);

  edtValorFPG.Value := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALFC_VALOR_FALTA.AsCurrency;

  if (DMNFCe.fdqryTB_NFCeECF_DELIVERY.AsString = 'S') then
    lblLimparPgto.Visible := False;

  if (vAcaoForm = 'V') then
  begin
    dbedtFC_VALOR_TROCO.Value := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TROCO.AsCurrency;
    dbedtFC_VALOR_TOTAL_RECEBIDO.Value := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency;

    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TROCO.AsCurrency > 0) then
    begin
      dbedtFC_VALOR_FALTA.Value := (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency -
                                    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO.AsCurrency);
    end
    else
      dbedtFC_VALOR_FALTA.Value := 0;
  end;
end;

procedure TFrmFinalizarNFCe.HabilitarDigitacao(pValor: Boolean);
begin
  //Desabilito os componentes para não ocorrer o problema de o usuário apertar alguma tecla durante o fechamento
  //e assim travar o sistema
  cxgrdFormaPgto.Enabled   := pValor;
  pnlPgtoDigitacao.Enabled := pValor;
  pnlBotoes.Enabled        := pValor;
end;

procedure TFrmFinalizarNFCe.pgcParcelasChange(Sender: TObject);
begin
//  if (pgcParcelas.ActivePage = tsRecebimentos) then
//  begin
//    if not(DMOrcamento.fdqryLISTA_RECEBIMENTO.Active) then
//      UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)
//    else
//      DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
//  end
//  else
//  if (pgcParcelas.ActivePage = tsCheques) then
//  begin
//    if not(DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Active) then
//      UClassOrcamento.AbrirQueryListaCheques(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger)
//    else
//      DMOrcamento.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
//  end;
end;

end.


