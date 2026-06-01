unit UFrmFinalizaNFCePrazo;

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
  dxSkinscxPCPainter, UClassGlobal, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxUIAClasses, dxSkinWXI;

type
  TFrmFinalizaNFCePrazo = class(TForm)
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
    dbedtNF_CLIENTE: TJvDBComboEdit;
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
    procedure dbedtNF_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtNF_CLIENTEExit(Sender: TObject);
    procedure btnCadastraClienteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtNF_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwRecebimentosDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure dbedtNF_CLIENTEChange(Sender: TObject);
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
  FrmFinalizaNFCePrazo: TFrmFinalizaNFCePrazo;
  vPodeFechar: Boolean;
  vParcelaCli, vPrazoCli: Integer;
  ParametroAbertura: TParametro;

implementation

{$R *.dfm}

uses UDMBase, UClassCliente, UManCliente, UDMNotaFiscalEmitida, UDMNFCe, UClassNotaFiscalEmitida, UClassVendedor, UFrmNFCePesquisaCliente;

procedure TFrmFinalizaNFCePrazo.AjustarControlesTela;
begin
  if ((vTipoMoeda = 'CC') and (vDescricaoMoeda = 'CARTAO CREDITO')) then
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger
  else
  begin
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger = DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
  end;

  vParcelaCli := 0;
  vPrazoCli := 0;
  vPodeFechar := False;
  CarregarDadosCliente;

  if (DMNFCe.fdqryTB_NFCeECF_LIBERAR_PARCELA.AsString = 'S') then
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

  dbedtNF_CLIENTE.SetFocus;

  if (DMNFCe.fdqryLISTA_RECEBIMENTO.RecordCount = 0) then
    btnConfirmar.Enabled := False;

  if ((vTipoMoeda = 'CC') and (vDescricaoMoeda = 'CARTAO CREDITO') and (edtParcelas.Enabled)) then
    edtParcelas.SetFocus;
end;

procedure TFrmFinalizaNFCePrazo.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0))then
    Exit;

  vAberturaCliente.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbedtNF_CLIENTE.SetFocus;
  end;
end;

procedure TFrmFinalizaNFCePrazo.btnCadastraClienteClick(Sender: TObject);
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

procedure TFrmFinalizaNFCePrazo.btnCancelarClick(Sender: TObject);
begin
  try
    UClassNotaFiscalEmitida.CancelarFinanceiroPrazoNFCe('NFCE');
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsString = EmptyStr) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger;
    vPodeFechar := True;
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaNFCePrazo.btnConfirmarClick(Sender: TObject);
begin
  try
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger < 1) then
      raise Exception.Create('NÃO É POSSÍVEL CONFIRMAR SEM SELECIONAR O CLIENTE!');

    if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount < 1) then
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

procedure TFrmFinalizaNFCePrazo.btnGerarRecebimentoClick(Sender: TObject);
begin
  if (vTipoMoeda = 'CC') and (vDescricaoMoeda = 'CARTAO CREDITO') then
    GerarRecebimentosCartaoCredito
  else
    GerarRecebimentos;

  if (btnConfirmar.Enabled) then
    btnConfirmar.SetFocus;
end;

procedure TFrmFinalizaNFCePrazo.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtNF_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;

  vCliente := UClassCliente.RetornarDadosCliente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);

  try
    edtRazaoSocial.Text     := vCliente.CliRSocialNome;
    edtParcelas.Value       := vCliente.CliNrParcelas;
    edtIntervalo.Value      := vCliente.CliIntervalo;
    vLimiteCredito          := vCliente.CliLimiteDisponivel;
    vTotalChequeInadiplente := UClassCliente.TotalChequeInadiplente(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);
    vTotalRecVencidos       := UClassCliente.TotalRecebimentosVencidos(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger);

    vParcelaCli             := vCliente.CliNrParcelas;
    vPrazoCli               := vCliente.CliIntervalo;

    if not(edtParcelas.Value > 0) then
      edtParcelas.Value := 1;

    if not(edtIntervalo.Value > 0) then
      edtIntervalo.Value := 30;

    if (vCliente.CliId = 0) then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
      dbedtNF_CLIENTE.SetFocus;
      raise Exception.Create('Cliente informado não Existe');
    end;
    if (vCliente.CliStatus = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.Clear;
      edtRazaoSocial.Clear;
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmFinalizaNFCePrazo.cxgrdbtblvwRecebimentosDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  if (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.State in [dsEdit, dsInsert]) then
    DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Post;
  DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.Refresh;
end;

procedure TFrmFinalizaNFCePrazo.dbedtNF_CLIENTEButtonClick(
  Sender: TObject);
begin
//  UClassNotaFiscalEmitida.AbrirQueryPesquisaClienteNFCe;
  try
    // Abre tela para finalizar Cupom
    Application.CreateForm(TFrmNFCePesquisaCliente, FrmNFCePesquisaCliente);
    if (FrmNFCePesquisaCliente.ShowModal = mrOk) then
    begin
      //Pego o codigo do cliente
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := DMNFCe.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
      btnGerarRecebimento.SetFocus;
      //Aqui gero tudo se estiver configurado na conta do cliente
      if ((vPrazoCli > 0) and (vParcelaCli > 0)) then
        btnGerarRecebimentoClick(Sender);
    end;
  finally
    UClassNotaFiscalEmitida.FecharQueryPesquisaClienteNFCe;
  end;
end;

procedure TFrmFinalizaNFCePrazo.dbedtNF_CLIENTEChange(Sender: TObject);
begin
  UClassNotaFiscalEmitida.CancelarFinanceiroPrazoNFCe('NFCE');
end;

procedure TFrmFinalizaNFCePrazo.dbedtNF_CLIENTEExit(Sender: TObject);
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

procedure TFrmFinalizaNFCePrazo.dbedtNF_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (dbedtNF_CLIENTE.text = EmptyStr) then
    dbedtNF_CLIENTEButtonClick(self);
end;

procedure TFrmFinalizaNFCePrazo.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmFinalizaNFCePrazo.FormKeyDown(Sender: TObject; var Key: Word;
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
    if (UClassNotaFiscalEmitida.VerificarPermissaoNFCe('Liberar Venda')) then
      LiberaParcelaIntervalo;
    Exit;
  end;
end;

procedure TFrmFinalizaNFCePrazo.FormShow(Sender: TObject);
begin
  try
    Self.Height := 734;
    Self.Width := 1030;

    ParametroAbertura.pString01 := 'NF.EMIT';
    ParametroAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    ParametroAbertura.pInteger02 := ParametroAbertura.pInteger01;

    UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(ParametroAbertura);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaNFCePrazo.GerarRecebimentos;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
  vPercComissaoRecebimento: Currency;
  vVendedor: TVendedor;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  try
    vMsgCheque    := EmptyStr;
    vMsgRcbtoVcto := EmptyStr;
    vMsgLimite    := EmptyStr;

    UClassNotaFiscalEmitida.CancelarFinanceiroPrazoNFCe('NFCE');

    try
      vPercComissaoRecebimento := 0;
      vVendedor := UClassVendedor.RetornarDadosVendedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger);
      if (vVendedor.VdrId > 0) then
      begin
        vPercComissaoRecebimento := vVendedor.VdrComissao;
      end;
    finally
      FreeAndNil(vVendedor);
    end;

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

    if (vLimiteCredito < vValorPrazo) or (vTotalChequeInadiplente > 0) or (vTotalRecVencidos > 0) then
    begin
      if MessageDlg('Não é possível parcelar valor para o cliente informado.' + sLineBreak + sLineBreak + sLineBreak +
                     vMsgCheque +
                     vMsgRcbtoVcto +
                     vMsgLimite +
                    'Deseja liberar a venda?',  mtWarning, mbYesNoCancel, 0) = mrYes
      then
      begin
        if (UClassNotaFiscalEmitida.VerificarPermissaoNFCe('Libera Limite')) then
        begin
          if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0) then
          begin
            UClassNotaFiscalEmitida.GerarFinanceiroPrazoNFCe(edtParcelas.AsInteger,
                                                             edtIntervalo.AsInteger,
                                                             edtEntrada.AsInteger,
                                                             vValorPrazo,
                                                             vPercComissaoRecebimento);

            UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(ParametroAbertura);
          end;
          btnConfirmar.Enabled := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
        end
        else
          raise Exception.Create('Venda não será concluída! Verifique!');
      end;
    end
    else
    if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0) then
    begin
      UClassNotaFiscalEmitida.GerarFinanceiroPrazoNFCe(edtParcelas.AsInteger,
                                                       edtIntervalo.AsInteger,
                                                       edtEntrada.AsInteger,
                                                       vValorPrazo,
                                                       vPercComissaoRecebimento);

      UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(ParametroAbertura);
    end;
    btnConfirmar.Enabled := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaNFCePrazo.GerarRecebimentosCartaoCredito;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
  vPercComissaoRecebimento : Currency;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  try
    vMsgCheque    := EmptyStr;
    vMsgRcbtoVcto := EmptyStr;
    vMsgLimite    := EmptyStr;
    UClassNotaFiscalEmitida.CancelarFinanceiroPrazoNFCe('NFCE');

    if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger > 0) then
    begin
      UClassNotaFiscalEmitida.GerarFinanceiroCartaoCreditoNFCe(edtParcelas.AsInteger,
                                                               edtIntervalo.AsInteger,
                                                               vValorPrazo,
                                                               vPercComissaoRecebimento);

      UClassNotaFiscalEmitida.AbrirQueryListaRecebimentos(ParametroAbertura);
    end;
    btnConfirmar.Enabled := (DMNotaFiscalEmitida.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFinalizaNFCePrazo.LiberaParcelaIntervalo;
begin
  edtParcelas.Enabled  := True;
  edtIntervalo.Enabled := True;
  edtParcelas.SetFocus;
end;

end.
