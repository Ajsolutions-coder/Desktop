unit UManBorderoBoleto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, JvDBControls,
  cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  JvBaseEdits, cxCurrencyEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TFrmManBorderoBoleto = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    grpCabecalho: TGroupBox;
    lbl2: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    dbedtBDB_ID: TcxDBTextEdit;
    dbedtBDB_DT_EMISSAO: TJvDBDateEdit;
    dbedtBDB_BANCO: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    dbedtBDB_BANCO_AGENCIA: TcxDBTextEdit;
    dbedtBDB_CONTA: TJvDBComboEdit;
    dbcbbBDB_STATUS: TJvDBComboBox;
    grpBoletos: TGroupBox;
    pnlTotais: TPanel;
    lbl1: TLabel;
    lbl3: TLabel;
    btnExcluirChequeRec: TBitBtn;
    btnSelChequeRec: TBitBtn;
    dbedtBDB_QTDE_BOLETOS: TcxDBCurrencyEdit;
    dbedtBDB_VALOR_BOLETOS: TcxDBCurrencyEdit;
    grpDesconto: TGroupBox;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtBDB_DESCONTO: TJvDBCalcEdit;
    dbedtBDB_VALOR_DESCONTO: TJvDBCalcEdit;
    cxgrdBoleto: TcxGrid;
    cxgrdbtblvwBoletos: TcxGridDBTableView;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    cxgrdbclmnBoletosBDBB_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbclmnBoletosBDBB_BOLETO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_DT_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnBoletosREC_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_SACADO_NOME: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_SACADO_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnBoletosREC_ID: TcxGridDBColumn;
    cxgrdbclmnBoletosBOL_STATUS: TcxGridDBColumn;
    lbl10: TLabel;
    dbedtBDB_VALOR_TOTAL: TcxDBCurrencyEdit;
    lbl11: TLabel;
    dbedtBDB_VALOR_DESCONTO2: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnSelChequeRecClick(Sender: TObject);
    procedure btnExcluirChequeRecClick(Sender: TObject);
    procedure dbedtBDB_CONTAExit(Sender: TObject);
    procedure dbedtBDB_CONTAChange(Sender: TObject);
    procedure dbedtBDB_CONTAButtonClick(Sender: TObject);
    procedure dbedtBDB_DESCONTOExit(Sender: TObject);
    procedure dbedtBDB_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtBDB_CONTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosContaBancaria();
  public
    { Public declarations }
  end;

var
  FrmManBorderoBoleto: TFrmManBorderoBoleto;

implementation

{$R *.dfm}

uses UDMBorderoBoleto, UClassBorderoBoleto, UClassGlobal,
  UManBorderoBoletoSelecionar, UDMBase, UClassContaBancaria, UntPesquisar,
  UDMContaBancaria;

procedure TFrmManBorderoBoleto.AjustarControlesTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    grpCabecalho.Enabled := (DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_STATUS.AsString = 'A');
    dbedtBDB_CONTA.Enabled := (DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_STATUS.AsString = 'A');

    grpDesconto.Enabled := (Acao = 'D');
    dbedtBDB_DESCONTO.Enabled := (Acao = 'D');
    dbedtBDB_VALOR_DESCONTO.Enabled := (Acao = 'D');

    btnSelChequeRec.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnSelChequeRec.Enabled := btnSelChequeRec.Visible;
    btnExcluirChequeRec.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirChequeRec.Enabled := btnExcluirChequeRec.Visible;

    if ((Acao = 'I') or (Acao = 'A')) and (dbedtBDB_CONTA.Enabled) then
      dbedtBDB_CONTA.SetFocus
    else
    if (Acao = 'D') then
      dbedtBDB_DESCONTO.SetFocus;
  end;
end;

procedure TFrmManBorderoBoleto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Boleto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoBoleto.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqryTB_BORDERO_BOLETO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoBoleto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and not(MessageDlg('Deseja excluir o Borderô de Boleto?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      Exit;
    if ((Acao = 'C')and not(MessageDlg('Deseja cancelar o Borderô de Boleto?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      Exit;
    if ((Acao = 'I')and not(MessageDlg('Tem certeza que deseja gravar o Borderô de Boleto?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      Exit;
    UClassBorderoBoleto.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqryTB_BORDERO_BOLETO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoBoleto.btnExcluirChequeRecClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.RecordCount > 0) then
      DMBorderoBoleto.fdqryLISTA_BORDERO_BOLETO_ITEM.Delete;
    UClassBorderoBoleto.CalcularValorBordero();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqryTB_BORDERO_BOLETO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoBoleto.btnSelChequeRecClick(Sender: TObject);
var
  pAberturaSel: TParametro;
begin
  inherited;
  pAberturaSel.pInteger01 := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger;
  // Abre Formulário de Seleção de Recebimentos
  FrmManBorderoBoletoSelecionar := TFrmManBorderoBoletoSelecionar.Create(Self, '', pAberturaSel);
  try
    FrmManBorderoBoletoSelecionar.ShowModal;
    // Abrir Query dos ítens
    UClassBorderoBoleto.AbrirQueryItens(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassBorderoBoleto.CalcularValorBordero();
    // Ajustar Controles Tela
//    AjustarControlesTela('CONF.CABECALHO');
  finally
    FrmManBorderoBoletoSelecionar.Release;
  end;
  cxgrdBoleto.SetFocus;
end;

procedure TFrmManBorderoBoleto.CarregarDadosContaBancaria;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBanco.Text := EmptyStr;
  if (dbedtBDB_CONTA.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(dbedtBDB_CONTA.Text, DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO.AsString , DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO_AGENCIA.AsString );
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO.AsString         := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO_AGENCIA.AsString := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
      end;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_CONTA.Clear;
      DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO.Clear;
      DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO_AGENCIA.Clear;
      dbedtBDB_CONTA.SetFocus;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmManBorderoBoleto.dbedtBDB_CONTAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_CONTA.AsString         := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO_AGENCIA.AsString := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
        DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO.AsString         := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
        CarregarDadosContaBancaria;
      end
      else
        dbedtBDB_CONTA.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqryTB_BORDERO_BOLETO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoBoleto.dbedtBDB_CONTAChange(Sender: TObject);
begin
  inherited;
  if (DMBorderoBoleto.fdqryTB_BORDERO_BOLETO.State in [dsEdit, dsInsert]) then
  begin
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO.Clear;
    DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_BANCO_AGENCIA.Clear;
    edtNomeBanco.Clear;
  end;
end;

procedure TFrmManBorderoBoleto.dbedtBDB_CONTAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaBancaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqryTB_BORDERO_BOLETO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoBoleto.dbedtBDB_CONTAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtBDB_CONTA.Text = EmptyStr)) then
    dbedtBDB_CONTAButtonClick(self);
end;

procedure TFrmManBorderoBoleto.dbedtBDB_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    // Atualizar os valores do bordero
    UClassBorderoBoleto.CalcularValorBordero();
    UClassBorderoBoleto.CalcularValorDesconto();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqryTB_BORDERO_BOLETO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoBoleto.dbedtBDB_VALOR_DESCONTOExit(Sender: TObject);
begin
  inherited;
  try
    // Atualizar os valores do bordero
    UClassBorderoBoleto.CalcularValorBordero();

    UClassBorderoBoleto.CalcularPercDesconto();

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqryTB_BORDERO_BOLETO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoBoleto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoBoleto.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoBoleto.fdqryTB_BORDERO_BOLETO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManBorderoBoleto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA', dbedtBDB_CONTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBDB_CONTA.SetFocus;
    Result := False;
    Exit;
  end;

  if not(DMBorderoBoleto.fdqryTB_BORDERO_BOLETOBDB_VALOR_BOLETOS.AsCurrency > 0) then
  begin
    mensagem := 'Não foi informado nenhum Valor  - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnSelChequeRec.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
