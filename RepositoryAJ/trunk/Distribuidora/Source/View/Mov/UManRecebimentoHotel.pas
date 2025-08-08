unit UManRecebimentoHotel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridBandedTableView, JvDBControls, cxMaskEdit, cxSpinEdit, cxTimeEdit, cxDBEdit,
  JvToolEdit, cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxCheckBox, cxCurrencyEdit, Vcl.Mask, JvExMask, JvBaseEdits;

type
  TfrmManRecebimentoHotel = class(TFrmManPadrao)
    pnlFinalizarCupom: TPanel;
    pnlPgtoDigitacao: TPanel;
    pnlPagamento: TPanel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl8: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    Label35: TLabel;
    Label34: TLabel;
    edtValorFPG: TJvCalcEdit;
    dbedtHOS_VALOR_RECEBER: TcxDBCurrencyEdit;
    dbchkHOS_TIPO_DESCONTO: TcxDBCheckBox;
    dbchkHOS_TIPO_ACRESCIMO: TcxDBCheckBox;
    dbedtHOS_TOTAL_PRODUTOS: TcxDBCurrencyEdit;
    dbedtHOS_TOTAL_DIARIA: TcxDBCurrencyEdit;
    dbedtHOS_ACRESCIMO: TJvDBCalcEdit;
    dbedtHOS_DESCONTO: TJvDBCalcEdit;
    dbedtHOS_VALOR_LIGACAO: TcxDBCurrencyEdit;
    pnlFormaPagto: TPanel;
    cxgrdFormasPagamento: TcxGrid;
    cxgrdbtblvwFormasPagamentoDBTableView1: TcxGridDBTableView;
    gridItensDBTableView1FPG_DESCRICAO: TcxGridDBColumn;
    cxgrdlvlFormasPagamentoLevel1: TcxGridLevel;
    pnlPgtoMostra: TPanel;
    pgcFinanceiro: TPageControl;
    tsRecebimentos: TTabSheet;
    pnlRecebimento: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_BOLETO: TcxGridDBColumn;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    tsChequeRecebido: TTabSheet;
    pnlChequeRecebidos: TPanel;
    cxgrdCheques: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1CHR_STATUS: TcxGridDBColumn;
    cxGridDBTableView1CHR_SITUACAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_ID: TcxGridDBColumn;
    cxGridDBTableView1CHR_BANCO: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxGridDBTableView1CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_EMISSAO: TcxGridDBColumn;
    cxGridDBTableView1CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView1CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxGridDBTableView1EMT_RSOCIAL_NOME: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    tsMovCaixa: TTabSheet;
    pnl1: TPanel;
    cxgrdMovCaixa: TcxGrid;
    cxgrdbtblvwMovCaixa: TcxGridDBTableView;
    cxgrdbclmnMovCaixaMOV_STATUS: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ID: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_VALOR: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaPLC_CODIGO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaPLC_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_USUARIO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaUSU_NOME: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ID_ORIGEM: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    tsValores: TTabSheet;
    Panel6: TPanel;
    cxGrid1: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridBandedTableView3: TcxGridBandedTableView;
    cxGridLevel4: TcxGridLevel;
    tsLigacoes: TTabSheet;
    cxgrdLigacoes: TcxGrid;
    cxgrdbtblvwLigacoes: TcxGridDBTableView;
    gridItensDBTableView1LigacoesHLIG_DATA: TcxGridDBColumn;
    gridItensDBTableView1LigacoesHLIG_HORA: TcxGridDBColumn;
    gridItensDBTableView1LigacoesHLIG_DURACAO: TcxGridDBColumn;
    gridItensDBTableView1LigacoesHLIG_TELEFONE: TcxGridDBColumn;
    gridItensDBTableView1LigacoesHLIG_VALOR: TcxGridDBColumn;
    cxgrdbndtblvw2: TcxGridBandedTableView;
    cxgrdlvl2: TcxGridLevel;
    grpTotalizadores: TGroupBox;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    lblDiferenca: TLabel;
    Label36: TLabel;
    dbedtHOS_VALOR_ACRESCIMO: TcxDBCurrencyEdit;
    dbedtHOS_SUB_TOTAL: TcxDBCurrencyEdit;
    dbedtHOS_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtHOS_VALOR_RECEBIDO: TcxDBCurrencyEdit;
    dbedtHOS_VALOR_DESCONTO: TcxDBCurrencyEdit;
    edtDiferenca: TJvCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure dbedtHOS_VALOR_DIARIA2Exit(Sender: TObject);
    procedure dbedtHOS_DT_INICIO1Exit(Sender: TObject);
    procedure cxdbtmdtHOS_HR_INICIO1Exit(Sender: TObject);
    procedure dbedtHOS_DT_TERMINO2Exit(Sender: TObject);
    procedure cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure CarregarDadosUsuario;
    procedure EfetuarPagamento();
    procedure AbrirTelaPrazo();
    procedure AbrirManutencaoCheque();
    procedure PagarCartaoDebito();

  public
    { Public declarations }
  end;

var
  frmManRecebimentoHotel: TfrmManRecebimentoHotel;
  vAcaoHospede, vAcaoProduto, vAcaoFinalizar, vAcaoValores: string;
  vApartamento, vTipoId: Integer;

implementation

{$R *.dfm}

uses
  UDMHospedagem, UClassHospedagem, UDMApto, UClassApto, UntPesquisar, UClassGlobal, UManApto, UDMCliente, UClassCliente, UClassTipoApto, UDMUsuario, UClassUsuario, UManCliente,
  UClassCaixa, UDMCaixa, URelOpcaoHospedagem, UManHospedagemValores, UClassTabelaPrecoApto, UDMTabelaPrecoApto, UManChequeRecebido, UDMContaBancaria, UClassContaBancaria, UManHospedagemPrazo;


procedure TfrmManRecebimentoHotel.AbrirManutencaoCheque;
var
  vParametroCheque: TParametro;
begin
  try
    vParametroCheque.pInteger01 := 0;
    vParametroCheque.pInteger02 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger;
    vParametroCheque.pString01  := 'HOSPEDAGEM';
    vParametroCheque.pInteger03 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_ID.AsInteger;
    vParametroCheque.pInteger04 := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CAIXA.AsInteger;
    vParametroCheque.pInteger05 := 0; //conta crédito;
    vParametroCheque.pCurrency01 := edtValorFPG.Value;
    FrmManChequeRecebido := TFrmManChequeRecebido.Create(Self, 'I', vParametroCheque);
    if (FrmManChequeRecebido.ShowModal = mrOK) then
      UClassHospedagem.LancarValorEntrada(edtValorFPG.Value, 'S');
  finally
    FrmManChequeRecebido.Release;
  end;
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  edtValorFPG.SetFocus;
end;

procedure TfrmManRecebimentoHotel.AbrirTelaPrazo;
var
  vAberturaMovBanc: TParametro;
begin
  vAberturaMovBanc.pCurrency01 := StrToCurrDef(edtValorFPG.Text, 0);
  DMHospedagem.fdmtbRECEBIMENTO.Open;
  FrmManHospedagemPrazo := TFrmManHospedagemPrazo.Create(self, Acao, vAberturaMovBanc);
  try
    if (FrmManHospedagemPrazo.ShowModal = mrOk) then
    begin
      edtValorFPG.Text := FormatCurr(',0.00', FrmManHospedagemPrazo.edtValor.Value);

      UClassHospedagem.MovimentarConta(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CAIXA.AsInteger,
                                       DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString,
                                       'C',
                                       edtValorFPG.Value);

      UClassHospedagem.GerarRecebimentosPravoPDV();
    end;
  finally
    FreeAndNil(FrmManHospedagemPrazo);
    DMHospedagem.fdmtbRECEBIMENTO.Close;
  end;
end;

procedure TfrmManRecebimentoHotel.AjustarControlesTela(pSituacao: string);
begin
  pnlDadosPrincipais.Enabled := True;
  pnlDados.Enabled := True;

  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (Acao = 'P') then
    begin
      if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime = 0) then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime := getDate;

      AjustarControlesTela('RECEBER');

      edtValorFPG.SetFocus;
    end;
  end
  else
  if (pSituacao = 'RECEBER') then
  begin
    CarregarDadosUsuario;
    if not(DMHospedagem.fdqryLISTA_FORMA_PGTO.RecordCount > 0) then
    begin
      MessageDlg('Antes de prosseguir configure as formas de pagamento.' + sLineBreak +
                 'Na opção [Usar a Forma] marque o campo:' + sLineBreak +
                 '[Pré-Venda/NFC-e/Hotel]', mtWarning, [mbOK], 0);
    end;

//    //Importa as ligações do arquivo BILHE2.txt
//    if FileExists(DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO_LIGACAO.AsString) then
//      UClassHospedagem.LerArquivoLigacoesEfetuadas;

    //Calcula os valores
    UClassHospedagem.CalcularValorHospedagem(Acao);

    pnlPgtoDigitacao.Enabled := (Acao = 'P');

    if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency > 0) then
    begin
      lblDiferenca.Caption := 'Troco';
      edtDiferenca.DisabledTextColor := clRed;
      edtDiferenca.Value := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency;
    end
    else
    begin
      lblDiferenca.Caption := 'Valor Faltante';
      edtDiferenca.DisabledTextColor := clBlack;
      edtDiferenca.Value := (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency * -1);
    end;

    if (Acao = 'P') then
    begin
      if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency < 0) then
        edtValorFPG.Value := (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency * -1)
      else
        edtValorFPG.Value := 0;
    end
    else
      pgcFinanceiro.SetFocus;
  end;
end;

procedure TfrmManRecebimentoHotel.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if not(MessageDlg('Deseja realmente cancelar o recebimento?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;

    UClassHospedagem.ExcluirFinanceiro();

    edtValorFPG.Value := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_RECEBER.AsCurrency;

    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsString := EmptyStr;
    DMHospedagem.fdqryTB_HOSPEDAGEMHOS_HR_TERMINO.AsString := EmptyStr;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSPEDAGEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecebimentoHotel.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  DMHospedagem.fdqryTB_HOSPEDAGEMHOS_DT_TERMINO.AsString := EmptyStr;
  Self.Close;
end;

procedure TfrmManRecebimentoHotel.CarregarDadosUsuario;
Var
  vUsuario: TUsuario;
begin
  vUsuario := TUsuario.Create;
  try
    if (not (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_USUARIO.AsInteger > 0)) then
      exit;
    vUsuario := UClassUsuario.RetornarDadosUsuario(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_USUARIO.AsInteger);

    // se Não encontrar CIDADE para o ID informado
    if (vUsuario.UsuId = 0) then
    begin
      MessageDlg('Não existe Usuário Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMHospedagem.fdqryTB_HOSPEDAGEMHOS_USUARIO.Clear;
    end;
  finally
    vUsuario.Free;
  end;
end;

procedure TfrmManRecebimentoHotel.cxdbtmdtHOS_HR_INICIO1Exit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecebimentoHotel.cxgrdbtblvwFormasPagamentoDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) and (edtValorFPG.Value > 0) then
  begin
    EfetuarPagamento;
  end;
end;

procedure TfrmManRecebimentoHotel.dbedtHOS_DT_INICIO1Exit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecebimentoHotel.dbedtHOS_DT_TERMINO2Exit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecebimentoHotel.dbedtHOS_VALOR_DIARIA2Exit(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.CalcularValorHospedagem(Acao);
    AjustarControlesTela('RECEBER');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecebimentoHotel.EfetuarPagamento;
begin
  if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CH') then
  begin
    AbrirManutencaoCheque;
  end
  else
  if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CD') then
  begin
    PagarCartaoDebito;
  end
  else
  if (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'CC') then
  begin
    AbrirTelaPrazo;
  end
  else
  if ((DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'PZ') or
     (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'BL') or
     (DMHospedagem.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString = 'FT'))
  then
  begin
    AbrirTelaPrazo;
  end
  else
    UClassHospedagem.LancarValorEntrada(edtValorFPG.Value, 'S');

  DMHospedagem.fdqryLISTA_RECEBIMENTO.Refresh;
  DMHospedagem.fdqryLISTA_CHEQUE_RECEBIDO.Refresh;
  DMHospedagem.fdqryLISTA_MOVIMENTO_CAIXA.Refresh;
  UClassHospedagem.CalcularValorHospedagem(Acao);
  AjustarControlesTela('RECEBER');
end;

procedure TfrmManRecebimentoHotel.FormShow(Sender: TObject);
begin
  inherited;
  try
    vApartamento := DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMApto.fdqryTB_APTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManRecebimentoHotel.PagarCartaoDebito;
var
  vBanco, vAgencia, vConta: string;
begin
  vConta := EmptyStr;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      vConta  := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
      vAgencia := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
      vBanco   := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
    end
    else
      Exit;
  finally
    FrmPesquisar.Release;
    UClassContaBancaria.FecharQueryPesquisa
  end;
  if (vConta <> EmptyStr) then
  begin
    UClassHospedagem.LancarMovimentacaoContaBancaria(vBanco, vAgencia, vConta, edtValorFPG.Value);
    UClassHospedagem.LancarValorEntrada(edtValorFPG.Value, 'S');
  end;
end;

end.
