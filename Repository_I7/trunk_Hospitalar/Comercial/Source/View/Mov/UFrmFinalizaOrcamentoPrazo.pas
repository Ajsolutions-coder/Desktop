unit UFrmFinalizaOrcamentoPrazo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, Vcl.ExtCtrls, cxContainer,
  cxTextEdit, JvDBControls, Vcl.Buttons, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter;

type
  TFrmFinalizaOrcamentoPrazo = class(TForm)
    pnlFinalizarCupom: TPanel;
    pnlBotoes: TPanel;
    pnlPgtoMostra: TPanel;
    Panel2: TPanel;
    pnlCupom: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    edtParcelas: TJvCalcEdit;
    edtIntervalo: TJvCalcEdit;
    btnCadastraCliente: TSpeedButton;
    dbedtORC_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    cxgrdbtblvwRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxgrdbtblvwRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxStyle6: TcxStyle;
    ACBrEnterTab: TACBrEnterTab;
    btnConfirmar: TBitBtn;
    btnCancelar: TBitBtn;
    btnAlterarCliente: TSpeedButton;
    lblAltera: TLabel;
    btnGerarRecebimento: TBitBtn;
    edtEntrada: TJvCalcEdit;
    lbl1: TLabel;
    procedure dbedtORC_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtORC_CLIENTEExit(Sender: TObject);
    procedure btnCadastraClienteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtORC_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwRecebimentosDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure dbedtORC_CLIENTEChange(Sender: TObject);
    procedure btnGerarRecebimentoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    procedure LiberaParcelaIntervalo();
    procedure CarregarDadosCliente();
    procedure GerarRecebimentos();
    procedure GerarRecebimentosCartaoCredito();
  public
    { Public declarations }
    vValorPrazo, vLimiteCredito, vTotalChequeInadiplente, vTotalRecVencidos: Currency;
    vTipoMoeda, vDescricaoMoeda: string;
  end;

var
  FrmFinalizaOrcamentoPrazo: TFrmFinalizaOrcamentoPrazo;
  vPodeFechar: Boolean;
  vParcelaCli, vPrazoCli: Integer;

implementation

{$R *.dfm}

uses UDMOrcamento, UDMBase, UClassOrcamento, UFrmOrcamentoPesquisaCliente, UClassCliente,
  UClassGlobal, UManCliente;

procedure TFrmFinalizaOrcamentoPrazo.AjustarControlesTela;
begin
  if ((vTipoMoeda = 'CC') and (vDescricaoMoeda = 'CARTAO CREDITO')) then
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger
  else
  begin
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger = DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.Clear;
  end;
  vParcelaCli := 0;
  vPrazoCli := 0;
  vPodeFechar := False;
  CarregarDadosCliente;

  if (DMOrcamento.fdqryTB_ECFECF_LIBERAR_PARCELA.AsString = 'S') then
  begin
    edtParcelas.Enabled  := False;
    edtIntervalo.Enabled := False;
    lblAltera.Visible    := True;
  end
  else
  begin
    edtParcelas.Enabled  := True;
    edtIntervalo.Enabled := True;
    edtParcelas.Value    := 1;
    edtIntervalo.Value   := 30;
    lblAltera.Visible    := False;
  end;

  dbedtORC_CLIENTE.SetFocus;

  if (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount = 0) then
    btnConfirmar.Enabled := False;

  if ((vTipoMoeda = 'CC') and (vDescricaoMoeda = 'CARTAO CREDITO') and (edtParcelas.Enabled)) then
    edtParcelas.SetFocus;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbedtORC_CLIENTE.SetFocus;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnCadastraClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnCancelarClick(Sender: TObject);
begin
  try
    UClassOrcamento.CancelarFinanceiroPrazo;
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsString = EmptyStr) then
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryTB_ECFECF_CODIGO_CONSUMIDOR.AsInteger;
    vPodeFechar := True;
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnConfirmarClick(Sender: TObject);
begin
  try
    if (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger < 1) then
      raise Exception.Create('NÃO É POSSÍVEL CONFIRMAR SEM SELECIONAR O CLIENTE!');

    if (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount < 1) then
      raise Exception.Create('NÃO É POSSÍVEL CONFIRMAR SEM GERAR AS PARCELAS!');

    vPodeFechar := True;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.btnGerarRecebimentoClick(Sender: TObject);
begin
  if (vTipoMoeda = 'CC') and (vDescricaoMoeda = 'CARTAO CREDITO') then
    GerarRecebimentosCartaoCredito
  else
    GerarRecebimentos;

  if (btnConfirmar.Enabled) then
    btnConfirmar.SetFocus;
end;

procedure TFrmFinalizaOrcamentoPrazo.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtORC_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;

  vCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);

  try
    edtRazaoSocial.Text     := vCliente.CliRSocialNome;
    edtParcelas.Value       := vCliente.CliNrParcelas;
    edtIntervalo.Value      := vCliente.CliIntervalo;
    vLimiteCredito          := vCliente.CliLimiteDisponivel;
    vTotalChequeInadiplente := UClassCliente.TotalChequeInadiplente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
    vTotalRecVencidos       := UClassCliente.TotalRecebimentosVencidos(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);

    vParcelaCli             := vCliente.CliNrParcelas;
    vPrazoCli               := vCliente.CliIntervalo;

    if not(edtParcelas.Value > 0) then
      edtParcelas.Value := 1;

    if not(edtIntervalo.Value > 0) then
      edtIntervalo.Value := 30;

    if (vCliente.CliId = 0) then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.Clear;
      dbedtORC_CLIENTE.SetFocus;
      raise Exception.Create('Cliente informado não Existe');
    end;
    if (vCliente.CliStatus = 'I') then
    begin
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.Clear;
      edtRazaoSocial.Clear;
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.cxgrdbtblvwRecebimentosDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Post;
  DMOrcamento.fdqryLISTA_RECEBIMENTO.Refresh;
end;

procedure TFrmFinalizaOrcamentoPrazo.dbedtORC_CLIENTEButtonClick(
  Sender: TObject);
begin
  UClassOrcamento.AbrirQueryPesquisaCliente;
  try
    // Abre tela para finalizar Cupom
    if (FrmOrcamentoPesquisaCliente.ShowModal = mrOk) then
    begin
      //Pego o codigo do cliente
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
      btnGerarRecebimento.SetFocus;
      //Aqui gero tudo se estiver configurado na conta do cliente
      if ((vPrazoCli > 0) and (vParcelaCli > 0)) then
        btnGerarRecebimentoClick(Sender);
    end;
  finally
    UClassOrcamento.FecharQueryPesquisaCliente;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.dbedtORC_CLIENTEChange(Sender: TObject);
begin
  UClassOrcamento.CancelarFinanceiroPrazo;
end;

procedure TFrmFinalizaOrcamentoPrazo.dbedtORC_CLIENTEExit(Sender: TObject);
begin
  try
    CarregarDadosCliente;
    //Aqui gero tudo se estiver configurado na conta do cliente
    if ((vPrazoCli > 0) and (vParcelaCli > 0)) then
      btnGerarRecebimentoClick(Sender);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.dbedtORC_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (dbedtORC_CLIENTE.text = EmptyStr) then
    dbedtORC_CLIENTEButtonClick(self);
end;

procedure TFrmFinalizaOrcamentoPrazo.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmFinalizaOrcamentoPrazo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) and (btnConfirmar.Enabled) then
    btnConfirmar.Click
  else
  if (Key = VK_F2) then
    btnGerarRecebimento.Click
  else
  if (Key = VK_ESCAPE) and (btnCancelar.Enabled) then
    btnCancelar.Click
  else
  if ((Key = VK_F3) and (btnCancelar.Enabled) and (lblAltera.Visible)) then
  begin
    if (UClassOrcamento.VerificarPermissao('Liberar Venda')) then
      LiberaParcelaIntervalo;
    Exit;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.FormShow(Sender: TObject);
begin
  try
    Self.Height := 734;
    Self.Width := 1030;

    UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.GerarRecebimentos;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
  vPercComissaoRecebimento : Currency;
  vPodeParcelar: Boolean;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  try
    vMsgCheque    := EmptyStr;
    vMsgRcbtoVcto := EmptyStr;
    vMsgLimite    := EmptyStr;
    vPodeParcelar := True;

    UClassOrcamento.CancelarFinanceiroPrazo;

    if (vLimiteCredito < vValorPrazo) then
    begin
      vMsgLimite := 'VALOR A PRAZO: ' + FormatFloat('R$ ,0.00', vValorPrazo) + sLineBreak +
                    'LIMITE DE CREDITO DISPONIVEL: ' + FormatFloat('R$ ,0.00', vLimiteCredito) + sLineBreak + sLineBreak;
    end;

    if (vTotalChequeInadiplente > 0) then
    begin
      vMsgCheque := 'Total em CHEQUES DEVOLVIDOS: ' + FormatFloat('R$ ,0.00', vTotalChequeInadiplente) + sLineBreak + sLineBreak;
    end;

    if (vTotalRecVencidos > 0) then
    begin
      vMsgRcbtoVcto := 'Total de RECEBIMENTOS VENCIDOS: ' + FormatFloat('R$ ,0.00', vTotalRecVencidos) + sLineBreak + sLineBreak;
    end;

    if ((vTotalChequeInadiplente > 0) or (vTotalRecVencidos > 0)) then
    begin
      if MessageDlg('Não é possível parcelar valor para o cliente informado.' + sLineBreak + sLineBreak + sLineBreak +
                     vMsgCheque +
                     vMsgRcbtoVcto +
                    'Deseja liberar a venda?',  mtWarning, mbYesNoCancel, 0) = mrYes
      then
      begin
        if (UClassOrcamento.VerificarPermissao('Liberar Venda')) then
          btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0)
        else
          raise Exception.Create('Venda não será concluída! Verifique!');
      end
      else
        vPodeParcelar := False;
    end;

    if (vLimiteCredito < vValorPrazo) then
    begin
      if MessageDlg('Não é possível parcelar valor para o cliente informado.' + sLineBreak + sLineBreak + sLineBreak +
                     vMsgLimite +
                    'Deseja liberar a venda?',  mtWarning, mbYesNoCancel, 0) = mrYes
      then
      begin
        if (UClassOrcamento.VerificarPermissao('Libera Limite')) then
          btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0)
        else
          raise Exception.Create('Venda não será concluída! Verifique!');
      end
      else
        vPodeParcelar := False;
    end;

    if (vPodeParcelar = True) then
    begin
      if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0) then
      begin
        UClassOrcamento.GerarFinanceiroPrazo(edtParcelas.AsInteger,
                                             edtIntervalo.AsInteger,
                                             edtEntrada.AsInteger,
                                             vValorPrazo,
                                             DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency,
                                             DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency);

        UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
      end;
    end;

    btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.GerarRecebimentosCartaoCredito;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  try
    vMsgCheque    := EmptyStr;
    vMsgRcbtoVcto := EmptyStr;
    vMsgLimite    := EmptyStr;
    UClassOrcamento.CancelarFinanceiroPrazo;

    if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger > 0) then
    begin
      UClassOrcamento.GerarFinanceiroCartaoCredito(edtParcelas.AsInteger,
                                                   edtIntervalo.AsInteger,
                                                   vValorPrazo,
                                                   DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO.AsCurrency,
                                                   DMOrcamento.fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP.AsCurrency);

      UClassOrcamento.AbrirQueryListaRecebimentos(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger);
    end;
    btnConfirmar.Enabled := (DMOrcamento.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaOrcamentoPrazo.LiberaParcelaIntervalo;
begin
  edtParcelas.Enabled  := True;
  edtIntervalo.Enabled := True;
  edtParcelas.SetFocus;
end;

end.
