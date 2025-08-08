unit UManDemonstrativo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxCurrencyEdit, cxDBEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, JvToolEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvDBControls,
  cxImageComboBox, dxGDIPlusClasses, JvBaseEdits, UClassFormaPagto, Vcl.ImgList;

type
  TFrmManDemonstrativo = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    grpCabecalho: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl20: TLabel;
    dbedtDEM_DT_EMISSAO: TJvDBDateEdit;
    dbcbbDEM_STATUS: TJvDBComboBox;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    dbcbbDEM_CLIENTE: TcxDBLookupComboBox;
    edtCNPJ_CPF: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    pnlProdutos: TPanel;
    grpProdutos: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl15: TLabel;
    lbl3: TLabel;
    dbedtDEM_TOTAL_NOTA: TcxDBCurrencyEdit;
    dbedtDEM_TOTAL_VENDA: TcxDBCurrencyEdit;
    tsFinanceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    grpAVista: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    pnlChequeRecebidos: TPanel;
    pgcRecebimentoAVista: TPageControl;
    tsChequeRecebido: TTabSheet;
    pnlChequeRecebido: TPanel;
    cxgrdCheques: TcxGrid;
    cxgrdbtblvw3: TcxGridDBTableView;
    cxgrdbclmnGridDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    pnlControlesCheque: TPanel;
    btnIncluirCheque: TBitBtn;
    btnAlterarCheque: TBitBtn;
    btnExcluirCheque: TBitBtn;
    btnVisualizarCheque: TBitBtn;
    dbedtDEM_VALOR_RECEBIDO_DINHEIRO: TJvDBCalcEdit;
    edtRecebimentoPresumido: TcxTextEdit;
    grpTotalizadorFinanceiro: TGroupBox;
    grpRecebimentos: TGroupBox;
    lbl13: TLabel;
    lbl14: TLabel;
    btnAlterarMarca: TSpeedButton;
    btnIncluirMarca: TSpeedButton;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    pnlRecebimento: TPanel;
    pnlControleRecebimentos: TPanel;
    btnFaturar: TBitBtn;
    btnLimparFinanceiro: TBitBtn;
    pgcRecebimentos: TPageControl;
    tsRecebimentoNF: TTabSheet;
    pnlControleRec: TPanel;
    cxgrdRecebimentosNF: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    tsRecebimentoDem: TTabSheet;
    pnlControleRec2: TPanel;
    cxgrdRecebimentosDem: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmn1: TcxGridDBColumn;
    cxgrdbclmn2: TcxGridDBColumn;
    cxgrdbclmn3: TcxGridDBColumn;
    cxgrdbclmn4: TcxGridDBColumn;
    cxgrdbclmn5: TcxGridDBColumn;
    cxgrdlvl3: TcxGridLevel;
    dbedtDEM_FORMA_PAGAMENTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw4: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    pnlTituloItens: TPanel;
    dbedtNFI_PRODUTO: TcxDBTextEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    dbedtDEM_ID: TcxDBTextEdit;
    cxgrdbclmncxgrdbtblvw1DEMI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_VALOR_UNITARIO_NF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1DEMI_VALOR_TOTAL_NF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PRD_DESCRICAO: TcxGridDBColumn;
    grpVenda: TGroupBox;
    lbl16: TLabel;
    dbedtDEM_PEDIDO_VENDA: TJvDBComboEdit;
    lbl17: TLabel;
    dbedtDEM_AJUSTE: TJvDBCalcEdit;
    btnLancarFinanceiro: TBitBtn;
    lbl19: TLabel;
    dbedtDEM_TOTAL_VENDA2: TcxDBCurrencyEdit;
    lbl8: TLabel;
    dbedtDEM_VALOR_TOTAL_RECEBIDO: TcxDBCurrencyEdit;
    lbl9: TLabel;
    dbedtDEM_VALOR_RECEBER_AVISTA: TcxDBCurrencyEdit;
    lbl10: TLabel;
    dbedtDEM_VALOR_RECEBER_APRAZO: TcxDBCurrencyEdit;
    ilFinanceiro: TImageList;
    lblNumeroNF: TLabel;
    edtNumeroNF: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtDEM_PEDIDO_VENDAButtonClick(Sender: TObject);
    procedure dbedtDEM_PEDIDO_VENDAExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure dbedtDEM_FORMA_PAGAMENTOExit(Sender: TObject);
    procedure dbedtDEM_FORMA_PAGAMENTOButtonClick(Sender: TObject);
    procedure btnLancarFinanceiroClick(Sender: TObject);
    procedure btnLimparFinanceiroClick(Sender: TObject);
    procedure btnVisualizarChequeClick(Sender: TObject);
    procedure btnIncluirChequeClick(Sender: TObject);
    procedure btnAlterarChequeClick(Sender: TObject);
    procedure btnExcluirChequeClick(Sender: TObject);
    procedure dbedtDEM_VALOR_RECEBIDO_DINHEIROExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtDEM_PEDIDO_VENDAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosCliente();
    procedure CarregarDadosFormaPagto();
    procedure ImportarVenda();
    procedure AbrirFormularioManutencaoCheque();
  public
    { Public declarations }
  end;

var
  FrmManDemonstrativo: TFrmManDemonstrativo;
  vFormaPagto: TFormaPagto;
  vAcaoCheque: string;
implementation

{$R *.dfm}

uses UDMDemonstrativo, UClassDemonstrativo, UClassGlobal, UntPesquisar,
   UClassCliente, UClassImportarPDV, UDMPDV, UClassPDV, UClassAuditoria,
  UManChequeRecebido, UClassNotaFiscalEmitida;

procedure TFrmManDemonstrativo.AbrirFormularioManutencaoCheque;
var
  vAberturaCheque: TParametro;
begin
  if (DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDO.RecordCount = 0) and (vAcaoCheque <> 'I') then
    Exit;
  vAberturaCheque.pInteger01 := DMDemonstrativo.fdqryLISTA_CHEQUE_RECEBIDOCHR_ID.AsInteger;
  vAberturaCheque.pInteger02 := DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_CLIENTE.AsInteger;
  vAberturaCheque.pString01  := 'DEM';
  vAberturaCheque.pInteger03 := DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger;
  try
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, vAcaoCheque, vAberturaCheque);
    FrmManChequeRecebido.ShowModal;
  finally
    FrmManChequeRecebido.Release;
  end;
  // Abrir LISTA CHEQUES RECEBIDOS
  UClassDemonstrativo.FecharQueryListaCheques();
  UClassDemonstrativo.AbrirQueryListaCheques(ParametroAbertura);
  // Calcular Bordero
  UClassDemonstrativo.CalcularValorDemonstrativo(Acao);

  cxgrdCheques.SetFocus;
end;

procedure TFrmManDemonstrativo.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;

  // Financeiro
  dbedtDEM_FORMA_PAGAMENTO.Enabled := False;
  dbedtDEM_VALOR_RECEBIDO_DINHEIRO.Enabled := False;
  btnLimparFinanceiro.Enabled := (Acao = 'I') or (Acao = 'A');;
  btnFaturar.Enabled := (Acao = 'I') or (Acao = 'A');;
  btnIncluirCheque.Enabled := False;
  btnAlterarCheque.Enabled := False;
  btnExcluirCheque.Enabled := False;
  btnLancarFinanceiro.Visible := False;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
  if (pSituacao = 'SHOW') then
  begin
    tsRecebimentoNF.TabVisible := (DMDemonstrativo.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
    tsRecebimentoDem.TabVisible := (DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.RecordCount > 0);
    CarregarDadosFormaPagto;
    CarregarDadosCliente;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    grpVenda.Enabled := (Acao = 'I') or (Acao = 'A');
    tsFinanceiro.TabVisible := (Acao <> 'I');
    if (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_NOTA_FISCAL.AsInteger > 0) then
      edtNumeroNF.Text := IntToStr(UClassNotaFiscalEmitida.RetornarDadosNotaFiscal(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_NOTA_FISCAL.AsInteger).NfNumero)
    else
    begin
      edtNumeroNF.Visible := False;
      lblNumeroNF.Visible := False;
    end;


    if (Acao = 'I') or (Acao = 'A') then
      dbedtDEM_PEDIDO_VENDA.SetFocus
    else
      tsDadosPrincipais.SetFocus;
  end
  else
  if (pSituacao = 'IMP.PDV') then
  begin
    dbedtDEM_PEDIDO_VENDA.Enabled := False;
    CarregarDadosCliente;
    btnLancarFinanceiro.Visible := True;
  end
  else
  if (pSituacao = 'FINANCEIRO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    tsFinanceiro.TabVisible  := True;
    tsRecebimentoDem.TabVisible := True;
    pgcRecebimentos.ActivePage := tsRecebimentoDem;
    CarregarDadosFormaPagto;
    dbedtDEM_FORMA_PAGAMENTO.Enabled := (DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0);
    btnFaturar.Enabled := (DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0);
    btnLimparFinanceiro.Enabled := True;
    if (dbedtDEM_FORMA_PAGAMENTO.Enabled) then
      dbedtDEM_FORMA_PAGAMENTO.SetFocus
    else
    begin
      pgcRecebimentos.ActivePage := tsRecebimentoDem;
      cxgrdRecebimentosDem.SetFocus;
    end;
    btnIncluirCheque.Enabled := False;
    btnAlterarCheque.Enabled := False;
    btnExcluirCheque.Enabled := False;
  end
  else
  if (pSituacao = 'FORMA.PAGTO') then
  begin
    pgcManutencao.ActivePage := tsFinanceiro;
    grpAVista.Enabled := (vFormaPagto.FpgEntrada = 'S');
    dbedtDEM_VALOR_RECEBIDO_DINHEIRO.Enabled := (vFormaPagto.FpgEntrada = 'S');
    //dbedtNF_VALOR_RECEBIDO_CARTAO.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnVisualizarCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnIncluirCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnAlterarCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnExcluirCheque.Enabled := (vFormaPagto.FpgEntrada = 'S');
    btnFaturar.Enabled := (DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0);
    dbedtDEM_FORMA_PAGAMENTO.Enabled := False;
    if (vFormaPagto.FpgEntrada = 'S') and (grpAVista.Enabled)then
       dbedtDEM_VALOR_RECEBIDO_DINHEIRO.SetFocus
    else
    if (btnFaturar.Enabled) then
      btnFaturar.SetFocus;
  end;
end;

procedure TFrmManDemonstrativo.btnAlterarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'A';
  AbrirFormularioManutencaoCheque;
end;

procedure TFrmManDemonstrativo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Demonstrativo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDemonstrativo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDemonstrativo.fdqryTB_DEMONSTRATIVO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDemonstrativo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Demonstrativo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Demonstrativo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDemonstrativo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDemonstrativo.fdqryTB_DEMONSTRATIVO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDemonstrativo.btnExcluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'E';
  AbrirFormularioManutencaoCheque;
end;

procedure TFrmManDemonstrativo.btnFaturarClick(Sender: TObject);
begin
  inherited;
  try
    if not (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO.AsInteger > 0) then
    begin
      raise Exception.Create('Forma de Pagamento não informada. VERIFIQUE!');
    end;
    // Se Valor á Receber à Vista Menor que Valor Recebido
    if (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBER_AVISTA.AsFloat >
        DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_TOTAL_RECEBIDO.AsFloat)
    then
    begin
      dbedtDEM_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Valor Recebido não pode ser menor que Valor a Receber à Vista. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e Valor Recebido igual a Zero
    if ((vFormaPagto.FpgEntrada = 'S')and (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_TOTAL_RECEBIDO.AsFloat <= 0)) then
    begin
      dbedtDEM_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento  com entrada, é nesessário informar o Valor Recebido. VERIFIQUE!');
    end;

    // Se Forma de Pagto com Entrada e apenas 1 parcela e Valor Recebido menor que Valor Total a Receber
    if ((vFormaPagto.FpgEntrada = 'S') and (vFormaPagto.FpgNrParcelas <= 1) and
       (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_TOTAL_RECEBIDO.AsCurrency <> DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_TOTAL_VENDA.AsCurrency)) then
    begin
      dbedtDEM_VALOR_RECEBIDO_DINHEIRO.SetFocus;
      raise Exception.Create('Forma de Pagamento à Vista, é necessário que o Total Recebido seja igual ao Total a Receber. VERIFIQUE!');
    end;

    if (((Acao = 'I') or (Acao = 'A')) and (MessageDlg('Deseja Gerar Financeiro da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassDemonstrativo.GerarFinanceiro();
    UClassDemonstrativo.FecharQueryListaRecebimentos();
    UClassDemonstrativo.AbrirQueryListaRecebimentos(ParametroAbertura);
    UClassDemonstrativo.CalcularValorDemonstrativo(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDemonstrativo.fdqryTB_DEMONSTRATIVO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDemonstrativo.btnIncluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'I';
  AbrirFormularioManutencaoCheque;
end;

procedure TFrmManDemonstrativo.btnLancarFinanceiroClick(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('FINANCEIRO');
end;

procedure TFrmManDemonstrativo.btnLimparFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja Limpar o Finaceiro do Demonstrativo para gerá-lo novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassDemonstrativo.ExcluiFinanceiro;
    UClassDemonstrativo.FecharQueryListaRecebimentos();
    UClassDemonstrativo.AbrirQueryListaRecebimentos(ParametroAbertura);
//    UClassDemonstrativo.CalcularValorNotaFiscal(Acao);
    AjustarControlesTela('FINANCEIRO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDemonstrativo.fdqryTB_DEMONSTRATIVO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDemonstrativo.btnVisualizarChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoCheque := 'V';
  AbrirFormularioManutencaoCheque;
end;

procedure TFrmManDemonstrativo.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbcbbDEM_CLIENTE.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_CLIENTE.AsInteger);
  try
    edtCNPJ_CPF.Text             := TGlobal.GetInstance.FormatarCampo((TGlobal.GetInstance.iif((vCliente.CliTipoPessoa = 'F'), 'CPF', 'CNPJ')), vCliente.CliCnpjCpf);;
    edtCidade.Text              := vCliente.CliCidade.CidNome;
    edtUF.Text                  := vCliente.CliCidade.CidUF;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManDemonstrativo.CarregarDadosFormaPagto;
begin
  edtDescricaoFormaPagto.Clear;
  edtRecebimentoPresumido.Clear;
  if (dbedtDEM_FORMA_PAGAMENTO.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO.AsInteger);
  edtDescricaoFormaPagto.Text := vFormaPagto.FpgDescricao;
  edtRecebimentoPresumido.Text := IntToStr(vFormaPagto.FpgNrParcelas) + ' X ' +FormatFloat(',0.00', DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_TOTAL_VENDA.AsFloat / vFormaPagto.FpgNrParcelas);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO.Clear;
      dbedtDEM_FORMA_PAGAMENTO.SetFocus;
      edtRecebimentoPresumido.Clear;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO.Clear;
      edtRecebimentoPresumido.Clear;
      edtDescricaoFormaPagto.Clear;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada na Nota Fiscal.');
    end;
    if (vFormaPagto.FpgEntrada = 'N') and (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_VALOR_RECEBER_AVISTA.AsFloat > 0) then
    begin
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO.Clear;
      edtRecebimentoPresumido.Clear;
      edtDescricaoFormaPagto.Clear;
      dbedtDEM_FORMA_PAGAMENTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada deve ter ENTRADA. VERIFIQUE!');
    end;
    AjustarControlesTela('FORMA.PAGTO');
  end;
end;

procedure TFrmManDemonstrativo.dbedtDEM_FORMA_PAGAMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_FORMA_PAGAMENTO.AsInteger := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsInteger;
        CarregarDadosFormaPagto;
      end
      else
         dbedtDEM_FORMA_PAGAMENTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDemonstrativo.fdqryTB_DEMONSTRATIVO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDemonstrativo.dbedtDEM_FORMA_PAGAMENTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormaPagto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDemonstrativo.dbedtDEM_PEDIDO_VENDAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassPDV.RetornarQueryPesquisa('A'), 800, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Venda';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger := UClassPDV.RetornarQueryPesquisa('A').FieldByName('pdv_id').AsInteger;
        dbedtDEM_PEDIDO_VENDAExit(sender);
      end;
    finally
      cxgrdItens.SetFocus;
      FrmPesquisar.Release;
      UClassPDV.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManDemonstrativo.dbedtDEM_PEDIDO_VENDAExit(Sender: TObject);
begin
  inherited;
  try
    if (DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger > 0) then
      ImportarVenda();

  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManDemonstrativo.dbedtDEM_PEDIDO_VENDAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) and (dbedtDEM_PEDIDO_VENDA.Text = EmptyStr) then
    dbedtDEM_PEDIDO_VENDAButtonClick(sender);
end;

procedure TFrmManDemonstrativo.dbedtDEM_VALOR_RECEBIDO_DINHEIROExit(
  Sender: TObject);
begin
  inherited;
  UClassDemonstrativo.CalcularValorDemonstrativo(Acao);
end;

procedure TFrmManDemonstrativo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F9) and (btnLancarFinanceiro.Visible) then
    begin
      btnLancarFinanceiro.SetFocus;
      btnLancarFinanceiro.Click;
    end;
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (Key = VK_F2) and (btnIncluirCheque.Enabled) then
    begin
      btnIncluirCheque.SetFocus;
      btnIncluirCheque.Click;
    end
    else
    if (Key = VK_F3) and (btnAlterarCheque.Enabled)then
    begin
      btnAlterarCheque.SetFocus;
      btnAlterarCheque.Click;
    end
    else
    if (Key = VK_F4) and (btnVisualizarCheque.Enabled) then
    begin
      btnVisualizarCheque.SetFocus;
      btnVisualizarCheque.Click;
    end
    else
    if (Key = VK_F10) and (btnExcluirCheque.Enabled) then
    begin
      btnExcluirCheque.SetFocus;
      btnExcluirCheque.Click;
    end
    else
    if (Key = VK_F7) and (btnLimparFinanceiro.Enabled) then
    begin
      btnLimparFinanceiro.SetFocus;
      btnLimparFinanceiro.Click;
    end
    else
    if (Key = VK_F8) and (btnFaturar.Enabled) then
    begin
      btnFaturar.SetFocus;
      btnFaturar.Click;
    end;
  end
end;

procedure TFrmManDemonstrativo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDemonstrativo.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_NOTA_FISCAL.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDemonstrativo.fdqryTB_DEMONSTRATIVO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManDemonstrativo.ImportarVenda;
begin
  // Abrir Query PDV
  UClassImportarPDV.AbrirQueryImportarPDV(DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.AsInteger);
  if (not(ValidarCampos(mensagem, 'PDV')))   then
    raise Exception.Create(mensagem);
  // Alterar Ajuste Pedido Venda para 0
  UClassImportarPDV.ZerarAjustePDV();
  // Importar PDV para Demonstrativo
  UClassDemonstrativo.ImportarPDV;
  // Fechar Query Importar PDV
  UClassImportarPDV.FecharQueryPDVItem;
  UClassImportarPDV.FecharQueryPDV;
  // Abrir Query Itens Demonstrativo
  UClassDemonstrativo.FecharQueryListaItens;
  UClassDemonstrativo.AbrirQueryListaItens(ParametroAbertura);
  AjustarControlesTela('IMP.PDV');
end;

procedure TFrmManDemonstrativo.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcManutencao.ActivePage = tsAuditoria) then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_DEMONSTRATIVO', DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_ID.AsString, DMDemonstrativo.fdtrnsDemonstrativo);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDemonstrativo.fdqryTB_DEMONSTRATIVO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManDemonstrativo.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  Result := False;
  if (pSituacao = 'PDV') then
  begin
    if (DMPDV.fdqryIMPORTAR_PDV.RecordCount <= 0) then
    begin
      mensagem := 'Não foi encontrada Venda com esse código - VERIFIQUE';
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.Clear;
      dbedtDEM_PEDIDO_VENDA.SetFocus;
      Exit;
    end;
    if (DMPDV.fdqryIMPORTAR_PDVPDV_STATUS.AsString <> 'A') then
    begin
      mensagem := 'Venda não está em Aberto - VERIFIQUE';
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.Clear;
      dbedtDEM_PEDIDO_VENDA.SetFocus;
      Exit;
    end;
    if (DMPDV.fdqryIMPORTAR_PDV_ITEM.RecordCount = 0) then
    begin
      mensagem := 'Não lançado nenhum Item no Demonstrativo - VERIFIQUE';
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.Clear;
      dbedtDEM_PEDIDO_VENDA.SetFocus;
      Exit;
    end;
    if (DMPDV.fdqryIMPORTAR_PDVPDV_TOTAL_VENDA.AsCurrency <= 0) then
    begin
      mensagem := 'Nota Fiscal não pode ter valor menor ou igual a zero - VERIFIQUE';
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.Clear;
      dbedtDEM_PEDIDO_VENDA.SetFocus;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DMPDV.fdqryIMPORTAR_PDVPDV_CLIENTE.AsString)) then
    begin
      DMDemonstrativo.fdqryTB_DEMONSTRATIVODEM_PEDIDO_VENDA.Clear;
      dbedtDEM_PEDIDO_VENDA.SetFocus;
      Exit;
    end;
  end;
  if (pSituacao = 'GRAVAR') then
  begin
    if (DMDemonstrativo.fdqryLISTA_RECEBIMENTO_2.RecordCount = 0) then
    begin
      mensagem := 'Não gerado financeiro do Demonstrativo - VERIFIQUE';
      AjustarControlesTela('FINANCEIRO');
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
