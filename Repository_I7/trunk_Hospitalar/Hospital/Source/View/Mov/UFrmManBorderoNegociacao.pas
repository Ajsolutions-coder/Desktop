unit UFrmManBorderoNegociacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  JvDBControls, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  JvExMask, JvToolEdit, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  Vcl.DBCtrls, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxCurrencyEdit, System.ImageList,
  Vcl.ImgList, JvBaseEdits, cxCalendar, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter, cxCalc, Vcl.Menus, cxButtons;

type
  TfrmManBorderoNegociacao = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    dbedtBDN_ID: TcxDBTextEdit;
    dbedtBDN_DT_EMISSAO: TJvDBDateEdit;
    dbcbbBDN_STATUS: TJvDBComboBox;
    dbcbbBDN_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    pnlRecebimento: TPanel;
    pnlControleRecebimentos: TPanel;
    btnExcluir: TBitBtn;
    btnSelecionar: TBitBtn;
    pnlNovoRecebimento: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbtblvwRecebimentosDBTableView1BRI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1BRI_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1BRI_VALOR_JUROS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1FC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1BRI_VALOR_ABERTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1BRI_VALOR_RECEBIDO: TcxGridDBColumn;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    ilBorderoRecebimento: TImageList;
    grpTotalizadores: TGroupBox;
    lbl7: TLabel;
    cxdbcrncydtFC_TOTAL_RECEBER: TcxDBCurrencyEdit;
    lbl8: TLabel;
    cxdbcrncydtFC_VALOR_CREDITO: TcxDBCurrencyEdit;
    cxdbcrncydtFC_TOTAL_DIFERENCA: TcxDBCurrencyEdit;
    lbl6: TLabel;
    grp1: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    btnGerarRecebimento: TBitBtn;
    cxgrdNovoRecebimento: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbtblvw1REC_ID: TcxGridDBColumn;
    cxgrdbtblvw1REC_STATUS: TcxGridDBColumn;
    cxgrdbtblvw1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvw1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvw1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvw1VALOR_DOCUMENTO: TcxGridDBColumn;
    btnCancelarRecebimento: TBitBtn;
    dbedtBDN_PARCELAS: TJvDBCalcEdit;
    dbedtBDN_INTERVALO: TJvDBCalcEdit;
    btnAlterarRecebimento: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    dbedtFC_NOVO_VALOR_REC: TcxDBCurrencyEdit;
    dbedtFC_NOVA_DIFERENCA: TcxDBCurrencyEdit;
    procedure FormShow(Sender: TObject);
    procedure btnSelecionarClick(Sender: TObject);
    procedure dbcbbBDN_CLIENTEButtonClick(Sender: TObject);
    procedure dbcbbBDN_CLIENTEExit(Sender: TObject);
    procedure dbcbbBDN_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGerarRecebimentoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarRecebimentoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvw1EditKeyDown(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure btnAlterarRecebimentoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosCliente;
    procedure AbrirManutencaoRecebimento();
  public
    { Public declarations }
  end;

var
  frmManBorderoNegociacao: TfrmManBorderoNegociacao;

implementation

{$R *.dfm}

uses UClassBorderoNegociacao, UDMBorderoNegociacao, UClassGlobal,
  UFrmManBorderoNegSelecionarRec, UntPesquisar, UClassCliente, UDMBase, UManBorderoNegociacaoAlterar, UDMCliente;

procedure TfrmManBorderoNegociacao.AbrirManutencaoRecebimento;
begin
  Application.CreateForm(TfrmManBorderoNegociacaoAlterar, frmManBorderoNegociacaoAlterar);
  try
    frmManBorderoNegociacaoAlterar.ShowModal;
  finally
    FreeAndNil(frmManBorderoNegociacaoAlterar);
  end;
  DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Refresh;
  DMBorderoNegociacao.fdqryTB_BORDERO_NEG.OnCalcFields(DMBorderoNegociacao.fdqryTB_BORDERO_NEG);
  cxgrdNovoRecebimento.SetFocus;
end;

procedure TfrmManBorderoNegociacao.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Habilitar Cabeçalho
  pnlCabecalho.Enabled := (Acao = 'I');
  pnlRecebimento.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlNovoRecebimento.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlControleRecebimentos.Enabled := (Acao = 'I') or (Acao = 'A');
  btnConfirmar.Enabled := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount > 0);
  btnGerarRecebimento.Enabled := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0);
  btnCancelarRecebimento.Enabled := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0);
  dbcbbBDN_CLIENTE.Enabled := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount = 0);
  btnGerarRecebimento.Enabled := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0);
  btnCancelarRecebimento.Enabled := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount > 0) and (Acao <> 'V');
  btnAlterarRecebimento.Enabled := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount > 0) and (Acao <> 'V');

  // Habilitar Botoes Seleção Recebimentos
  btnSelecionar.Enabled := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
  btnExcluir.Enabled := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
  CarregarDadosCliente;
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (Acao = 'I') then
      dbcbbBDN_CLIENTE.SetFocus;
  end
  else
  if (pSituacao = 'GERADO') then
    cxgrdNovoRecebimento.SetFocus
  else
  if (pSituacao = 'SELECIONADO') then
    dbedtBDN_PARCELAS.SetFocus
  else
  if (pSituacao = 'CANCELADO') then
    dbedtBDN_PARCELAS.SetFocus
end;

procedure TfrmManBorderoNegociacao.btnGerarRecebimentoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.State in [dsEdit, dsInsert]) then
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Post;

    if (vTotalReceber <= 0) then
    begin
      raise Exception.Create('Valor à Receber negativo.');
      Exit;
    end;

    // Cancela recebimentos gerados
    UClassBorderoNegociacao.CancelarFinanceiroPrazo;
    // Gerar novo financeiro
    UClassBorderoNegociacao.GerarFinanceiroPrazo(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_PARCELAS.AsInteger,
                                                 DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_INTERVALO.AsInteger,
                                                 DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA.AsCurrency,
                                                 0);
    // Abrir query de recebimentos
    UClassBorderoNegociacao.AbrirQueryListaRecebimentos(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger);
    // Ajustar Controle de tela
    AjustarControlesTela('GERADO');
    // Refresh
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacao.fdqryTB_BORDERO_NEG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegociacao.btnAlterarRecebimentoClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRecebimento();
end;

procedure TfrmManBorderoNegociacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Negóciação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoNegociacao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacao.fdqryTB_BORDERO_NEG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegociacao.btnCancelarRecebimentoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.State in [dsEdit, dsInsert]) then
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Post;
    // Cancela recebimentos gerados
    UClassBorderoNegociacao.CancelarFinanceiroPrazo;
    // Cancela recebimentos selecionados
    UClassBorderoNegociacao.ExcluiBaixaRecebimentosSelecionado('NEGOCIACAO', DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger);
    // Atualiza Status recebimentos selecionados
    UClassBorderoNegociacao.RefazerStatusRecebimentos();
    // Altera Status
    DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_STATUS.AsString := 'A';
    // Ajusta controles
    AjustarControlesTela('CANCELADO');
    // Refresh
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacao.fdqryTB_BORDERO_NEG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegociacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and not(MessageDlg('Deseja cancelar o Borderô de Negociação?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;
    if ((Acao = 'I')and not(MessageDlg('Tem certeza que deseja gravar o Borderô de Negociação?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;

    UClassBorderoNegociacao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacao.fdqryTB_BORDERO_NEG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegociacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0) then
    DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.Delete;
  UClassBorderoNegociacao.CalcularValorBordero(Acao);
  if (DMBorderoNegociacao.fdtrnsBorderoNegociacao.Active) then
    DMBorderoNegociacao.fdtrnsBorderoNegociacao.CommitRetaining;
  AjustarControlesTela('SELECIONADO');
end;

procedure TfrmManBorderoNegociacao.btnSelecionarClick(Sender: TObject);
var
  pAberturaSelRecebimentos: TParametro;
begin
  inherited;
  // Verifica se Cliente foi informado
  if (not(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.AsInteger > 0)) then
  begin
    MessageDlg('Antes de Selecionar Recebimentos informe o Cliente!', mtInformation, [mbYes], 0);
    dbcbbBDN_CLIENTE.SetFocus;
    Exit;
  end;
  // Abre Formulário de Seleção de Recebimentos
  pAberturaSelRecebimentos.pInteger01 := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
  pAberturaSelRecebimentos.pInteger02 := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.AsInteger;
  frmManBorderoNegSelecionarRec := TfrmManBorderoNegSelecionarRec.Create(Self, '', pAberturaSelRecebimentos);
  try
    frmManBorderoNegSelecionarRec.ShowModal;
    // Abrir Query dos ítens
    UClassBorderoNegociacao.AbrirQueryItens(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassBorderoNegociacao.CalcularValorBordero(Acao);
  finally
    AjustarControlesTela('SELECIONADO');
    frmManBorderoNegSelecionarRec.Release;
  end;
end;

procedure TfrmManBorderoNegociacao.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbcbbBDN_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.AsInteger);
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.Clear;
        dbcbbBDN_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.Clear;
        edtRazaoSocial.Clear;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Borderô.');
      end;

      DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_PARCELAS.AsInteger := vCliente.CliNrParcelas;
      DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_INTERVALO.AsInteger := vCliente.CliIntervalo;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManBorderoNegociacao.cxgrdbtblvw1EditKeyDown(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) or (Key = VK_LEFT) or (Key = VK_RIGHT) or (Key = VK_UP) or (Key = VK_DOWN) then
  begin
    if (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.State in [dsEdit, dsInsert]) then
      DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Post;
  end;
end;

procedure TfrmManBorderoNegociacao.dbcbbBDN_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClasscliente.RetornaQueryPesquisa('C'), 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacao.fdqryTB_BORDERO_NEG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegociacao.dbcbbBDN_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegociacao.dbcbbBDN_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbcbbBDN_CLIENTE.text = EmptyStr) then
    dbcbbBDN_CLIENTEButtonClick(self);
end;

procedure TfrmManBorderoNegociacao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_F2) and (btnGerarRecebimento.Enabled = True)) then
    btnGerarRecebimentoClick(Sender)
  else
  if ((Key = VK_F3) and (btnGerarRecebimento.Enabled = True)) then
    btnAlterarRecebimentoClick(Sender)
  else
  if ((Key = VK_F8) and (btnSelecionar.Enabled = True)) then
    btnSelecionarClick(Sender)
  else
  if ((Key = VK_F9) and (btnExcluir.Enabled = True)) then
    btnExcluirClick(Sender)
  else
  if ((Key = VK_F11) and (btnCancelarRecebimento.Enabled = True)) then
    btnCancelarRecebimentoClick(Sender);
end;

procedure TfrmManBorderoNegociacao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoNegociacao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacao.fdqryTB_BORDERO_NEG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManBorderoNegociacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_NOVA_DIFERENCA.AsCurrency <> 0) then
  begin
    mensagem := 'Existe diferença nos novos valores digitados. VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnAlterarRecebimento.SetFocus;
    Result := False;
    Exit;
  end;
//  if (DMBorderoRecebimento.fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO.AsFloat <= 0) then
//  begin
//    mensagem := 'Não foi informado nenhum Valor para baixar Recebimentos - VERIFIQUE';
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    Result := False;
//    Exit;
//  end;
  Result := True;
end;

end.
