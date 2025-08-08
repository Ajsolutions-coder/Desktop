unit UFrmManGerarParcelas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, Vcl.ExtCtrls, cxContainer,
  cxTextEdit, JvDBControls, Vcl.Buttons, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, ACBrBase, cxCustomData, cxFilter, cxData;

type
  TfrmManGerarParcelas = class(TForm)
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
    dbedtCFI_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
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
    lbl1: TLabel;
    lblAltera: TLabel;
    btnGerarRecebimento: TBitBtn;
    procedure dbedtCFI_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtCFI_CLIENTEExit(Sender: TObject);
    procedure edtIntervaloExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtCFI_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxgrdbtblvwRecebimentosDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure edtIntervaloChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnGerarRecebimentoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    procedure CarregarDadosCliente();
    procedure GerarRecebimentos();
    procedure GerarRecebimentosCartaoCredito();
    procedure LiberaParcelaIntervalo;
    function VerificarPermissao(pPermissao: string): Boolean;
    function VerificaLimiteCliente(): Boolean;
  public
    { Public declarations }
    vValorPrazo: Currency;
    vTipoMoeda, vDescricaoMoeda: string;
  end;

var
  frmManGerarParcelas: TfrmManGerarParcelas;
  vPodeFechar: Boolean;
  vTipoAcao: TParametro;
  vAbertura: TParametro;
  vValorPrazo, vLimiteCredito, vTotalChequeInadiplente, vTotalRecVencidos: Currency;

implementation

{$R *.dfm}

uses UFrmPesquisaCliente, UClassCliente,
  UDMCupomFiscal, UClassConfiguracao, UClassCupomFiscal,
  UPrincipal, UFrmManLiberaAcao;

procedure TfrmManGerarParcelas.AjustarControlesTela;
begin
  vPodeFechar := False;

  if (vTipoMoeda = 'CC') then
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger := TConfiguracaoECF.GetInstance.ECFConsumidorFinal
  else
  begin
    if ((DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger = TConfiguracaoECF.GetInstance.ECFConsumidorFinal) or
       (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger = 0))
    then
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.Clear;
      dbedtCFI_CLIENTE.Text := EmptyStr;
    end;
  end;

  CarregarDadosCliente;

  if (vTipoMoeda <> 'CC') then
  begin
    if (TConfiguracaoECF.GetInstance.ECFPedirLibercaoParcelasPrazo = 'S') then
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

    dbedtCFI_CLIENTE.SetFocus;
  end
  else
  begin
    dbedtCFI_CLIENTE.Enabled  := True;
    edtParcelas.Enabled       := True;
    edtIntervalo.Enabled      := True;
    edtParcelas.Value         := 1;
    edtIntervalo.Value        := 30;
    lblAltera.Visible         := False;
  end;

  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO.AsInteger = 0) then
    btnConfirmar.Enabled := False;

  if ((vTipoMoeda = 'CC') and (edtParcelas.Enabled)) then
    edtParcelas.SetFocus;
end;

procedure TfrmManGerarParcelas.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCupomFiscal.CancelarFinanceiroPrazo;
    vPodeFechar := True;
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManGerarParcelas.btnConfirmarClick(Sender: TObject);
begin
  try
    DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_PARCELAS.AsExtended := edtParcelas.Value;
    vPodeFechar := True;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManGerarParcelas.btnGerarRecebimentoClick(Sender: TObject);
var
  vCliente: TCliente;
begin
  try
    if (edtParcelas.Value > DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_MAX_PARCELAR.AsInteger) then
    begin
      MessageDlg('ATENÇÃO. Quantidade de parcelas maior que a permitida. Verifique.', mtWarning, [mbOK], 0);
      edtParcelas.Text := DMCupomFiscal.fdqryPESQUISA_FORMA_PGTOECFF_MAX_PARCELAR.AsString;
      edtParcelas.SetFocus;
      Exit;
    end;

    //Libero Botão F12
    if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO.AsInteger = 0) then
      btnConfirmar.Enabled := (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.RecordCount > 0);

    //Verifico se pode gerar financeiro
    //gero somente quando o orçamento estiver como 'D' - Digitado
    if ((UClassCupomFiscal.VerificarSePodeGerarFinanceiro(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO.AsInteger)) = True) then
    begin
      if (vTipoMoeda = 'CC') then
        GerarRecebimentosCartaoCredito
      else
        GerarRecebimentos;

      if (btnConfirmar.Enabled = True) then
        btnConfirmar.SetFocus;
    end;
  finally
    //FreeAndNil(vCliente);
  end;
end;

procedure TfrmManGerarParcelas.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtCFI_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger);
  try
    edtRazaoSocial.Text         := vCliente.CliRSocialNome;
    edtParcelas.Text            := IntToStr(vCliente.CliNrParcelas);
    edtIntervalo.Text           := IntToStr(vCliente.CliIntervalo);

    vLimiteCredito          := vCliente.CliLimiteDisponivel;
    vTotalChequeInadiplente := UClassCliente.TotalChequeInadiplente(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger);
    vTotalRecVencidos       := UClassCliente.TotalRecebimentosVencidos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger);

    if (vCliente.CliId = 0) then
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.Clear;
      dbedtCFI_CLIENTE.SetFocus;
      raise Exception.Create('Cliente informado não Existe');
    end;
    if (vCliente.CliStatus = 'I') then
    begin
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.Clear;
      edtRazaoSocial.Clear;
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManGerarParcelas.cxgrdbtblvwRecebimentosDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Post;
  DMCupomFiscal.fdqryLISTA_RECEBIMENTO.Refresh;
end;

procedure TfrmManGerarParcelas.dbedtCFI_CLIENTEButtonClick(
  Sender: TObject);
begin
  try
    // Abre tela para finalizar Cupom
    if (frmPesquisaCliente.ShowModal = mrOk) then
    begin
      //Pego o codigo do cliente
      DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger := DMCupomFiscal.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    UClassCupomFiscal.FecharQueryPesquisaCliente;
  end;
end;

procedure TfrmManGerarParcelas.dbedtCFI_CLIENTEExit(Sender: TObject);
begin
  try
    CarregarDadosCliente;
//    Self.Refresh;
//    if (VerificaLimiteCliente = true) then
//    begin
//      if (TConfiguracaoECF.GetInstance.ECFPedirLibercaoParcelasPrazo = 'S') then
//      begin
//        GerarRecebimentos;
//      end;
//    end;
//    SetForegroundWindow(Handle);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManGerarParcelas.dbedtCFI_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (dbedtCFI_CLIENTE.text = EmptyStr) then
    dbedtCFI_CLIENTEButtonClick(self);
end;

procedure TfrmManGerarParcelas.edtIntervaloChange(Sender: TObject);
begin
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO.AsInteger = 0) then
    btnConfirmar.Enabled := (DMCupomFiscal.fdqryTB_CUPOM_FISCAL_PARCELA.RecordCount > 0);
end;

procedure TfrmManGerarParcelas.edtIntervaloExit(Sender: TObject);
begin
  if (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_NR_ORCAMENTO.AsInteger = 0) then
    GerarRecebimentos;
end;

procedure TfrmManGerarParcelas.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TfrmManGerarParcelas.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end;
  if (Key = VK_F2) then
  begin
    btnGerarRecebimento.Click;
    Exit;
  end;
  if (Key = VK_F12) and (btnConfirmar.Enabled) then
  begin
    btnConfirmar.Click;
    Exit;
  end
  else
  if (Key = VK_ESCAPE) and (btnCancelar.Enabled) then
  begin
    btnCancelar.Click;
    Exit;
  end
  else
  if (Key = VK_F3) and (btnCancelar.Enabled) then
  begin
    if (FrmPrincipal.VerificarPermissao('Liberar Venda')) then
      LiberaParcelaIntervalo;
    Exit;
  end;
end;

procedure TfrmManGerarParcelas.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TfrmManGerarParcelas.FormShow(Sender: TObject);
begin
  try
    UClassCupomFiscal.AbrirQueryListaRecebimentos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManGerarParcelas.GerarRecebimentos;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
  vPercComissaoRecebimento : Currency;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  try
    vMsgCheque    := EmptyStr;
    vMsgRcbtoVcto := EmptyStr;
    vMsgLimite    := EmptyStr;

    UClassCupomFiscal.CancelarFinanceiroPrazo;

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
      if (FrmPrincipal.VerificarPermissao('Liberar Venda')) then
      begin
        if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger > 0) then
        begin
          UClassCupomFiscal.GerarFinanceiroPrazo(edtParcelas.AsInteger, edtIntervalo.AsInteger, vValorPrazo);
          UClassCupomFiscal.AbrirQueryListaRecebimentos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
        end;
        btnConfirmar.Enabled := (DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
      end
      else
      begin
        btnGerarRecebimento.SetFocus;
        raise Exception.Create('Venda não será concluída! Verifique!');
      end;
    end
    else
    begin
       btnGerarRecebimento.SetFocus;
       raise Exception.Create('Venda não será concluída! Verifique!');
    end;
    end
    else
    if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger > 0) then
    begin
      UClassCupomFiscal.GerarFinanceiroPrazo(edtParcelas.AsInteger, edtIntervalo.AsInteger, vValorPrazo);
      UClassCupomFiscal.AbrirQueryListaRecebimentos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
    end;
    btnConfirmar.Enabled := (DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManGerarParcelas.GerarRecebimentosCartaoCredito;
var
  vMsgCheque, vMsgRcbtoVcto, vMsgLimite: string;
begin
  // Excluir Recebimentos Gerados para Gerar novamente
  UClassCupomFiscal.CancelarFinanceiroPrazo;
  if (edtParcelas.AsInteger > 0) and (edtIntervalo.AsInteger > 0) and (DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger > 0) then
  begin
    UClassCupomFiscal.GerarFinanceiroCartaoCredito(edtParcelas.AsInteger, edtIntervalo.AsInteger, vValorPrazo);
    UClassCupomFiscal.AbrirQueryListaRecebimentos(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_ID.AsInteger);
  end;
  btnConfirmar.Enabled := (DMCupomFiscal.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
end;

procedure TfrmManGerarParcelas.LiberaParcelaIntervalo;
begin
  edtParcelas.Enabled  := True;
  edtIntervalo.Enabled := True;
  edtParcelas.SetFocus;
end;

function TfrmManGerarParcelas.VerificaLimiteCliente(): Boolean;
var
  vCliente: TCliente;
begin
  try
    Result := True;
    vCliente := UClassCliente.RetornarDadosCliente(DMCupomFiscal.fdqryTB_CUPOM_FISCALCFI_CLIENTE.AsInteger);
    if (vCliente.CliLimiteDisponivel > 0) then
    begin
      if ((vCliente.CliLimiteDisponivel - vValorPrazo) < 0) then
      begin
        if not(VerificarPermissao('Liberar Venda')) then
        begin
          FreeAndNil(vCliente);
          Result := False;
          Exit;
        end;
      end;
    end;
  finally
    GetForegroundWindow();
    SetForegroundWindow(Handle);
    FreeAndNil(vCliente);
  end;
end;

function TfrmManGerarParcelas.VerificarPermissao(pPermissao: string): Boolean;
begin
  if (TConfiguracaoECF.GetInstance.ECFPedirLiberacao = 'S') then
  begin
    Application.CreateForm(TFrmManLiberaAcao, FrmManLiberaAcao);
    try
      frmManLiberaAcao.pTipoLiberacao := pPermissao;

      if (FrmManLiberaAcao.ShowModal = mrOk) then
        Result := True
      else
        Result := False;

    finally
      FreeAndNil(FrmManLiberaAcao);
      GetForegroundWindow();
      SetForegroundWindow(Handle);
    end;
  end
end;

end.
