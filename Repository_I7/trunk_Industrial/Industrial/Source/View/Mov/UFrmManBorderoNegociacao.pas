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
  Vcl.ImgList, JvBaseEdits, cxCalendar, UDMCliente, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter, cxCheckBox;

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
    cxgrdbtblvwRecebimentosDBTableView1REC_SISTEMA: TcxGridDBColumn;
    pgcNegociacao: TPageControl;
    tsNegociar: TTabSheet;
    tsCessaoTitulo: TTabSheet;
    pnlNovoRecebimento: TPanel;
    grp1: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    btnGerarRecebimento: TBitBtn;
    btnCancelarRecebimento: TBitBtn;
    dbedtBDN_PARCELAS: TJvDBCalcEdit;
    dbedtBDN_INTERVALO: TJvDBCalcEdit;
    cxgrdNovoRecebimento: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbtblvw1REC_STATUS: TcxGridDBColumn;
    cxgrdbtblvw1REC_ID: TcxGridDBColumn;
    cxgrdbtblvw1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvw1REC_SISTEMA: TcxGridDBColumn;
    cxgrdbtblvw1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvw1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvw1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    Panel1: TPanel;
    pnlREc: TPanel;
    Panel2: TPanel;
    btnIncluirRec: TBitBtn;
    btnAlterarRec: TBitBtn;
    btnExcluirRec: TBitBtn;
    btnVisualizarRec: TBitBtn;
    cxgrdCessaoTitulo: TcxGrid;
    cxgrdbtblvwCessaoTitulo: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlTotais: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label5: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbedtBDN_VALOR_CREDITO: TcxDBCurrencyEdit;
    dbedtBDN_VALOR: TcxDBCurrencyEdit;
    dbedtBDN_VALOR_RECEBER: TcxDBCurrencyEdit;
    dbedtFC_TOTAL_DIFERENCA: TcxDBCurrencyEdit;
    dbedtBDN_VALOR_NEGOCIADO: TcxDBCurrencyEdit;
    cxgrdbtblvwCessaoTituloCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwCessaoTituloREC_CLIENTE: TcxGridDBColumn;
    Label4: TLabel;
    dbedtBDN_VALOR_JUROS: TcxDBCurrencyEdit;
    Label1: TLabel;
    dbedtBDN_VALOR_CESSAO_TITULO: TcxDBCurrencyEdit;
    btnManutencao: TBitBtn;
    cxgrdbtblvw1REC_TIPO: TcxGridDBColumn;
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
    procedure btnVisualizarRecClick(Sender: TObject);
    procedure btnIncluirRecClick(Sender: TObject);
    procedure btnAlterarRecClick(Sender: TObject);
    procedure btnExcluirRecClick(Sender: TObject);
    procedure btnManutencaoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosCliente;
    procedure AbrirManutencaoRecebimento(pAcao: string);
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmManBorderoNegociacao: TfrmManBorderoNegociacao;

implementation

{$R *.dfm}

uses UClassBorderoNegociacao, UDMBorderoNegociacao, UClassGlobal,
  UFrmManBorderoNegSelecionarRec, UntPesquisar, UClassCliente, UDMBase,
  UManRecebimento, UDMRecebimento, UClassRecebimento, UFtrRecebimento,
  UMovPadrao, UMovBorderoNegociacao;

procedure TfrmManBorderoNegociacao.AbrirFormularioManutencao;
begin
  if (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount = 0) then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoNegociacao.fdqryLISTA_RECEBIMENTOREC_ID.AsInteger;
    FrmManRecebimento := TFrmManRecebimento.Create(Self, 'A', ParametroAbertura);
    FrmManRecebimento.ShowModal;
  finally
    FrmManRecebimento.Release;
  end;
  DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Refresh;
  UClassBorderoNegociacao.CalcularValorBordero('I');
  cxgrdNovoRecebimento.SetFocus;
end;

procedure TfrmManBorderoNegociacao.AbrirManutencaoRecebimento(pAcao: string);
begin
  if (DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULOREC_ID.AsInteger;
    ParametroAbertura.pString01 := 'NEGOCIACAO';
    ParametroAbertura.pInteger02 := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger;
    ParametroAbertura.pInteger03 := DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_CLIENTE.AsInteger;

    FrmManRecebimento := TFrmManRecebimento.Create(Self, pAcao, ParametroAbertura);
    FrmManRecebimento.ShowModal;
  finally
    FrmManRecebimento.Release;
  end;
  // Calcular
  DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.Refresh;
  UClassBorderoNegociacao.CalcularValorBordero(Acao);

  cxgrdCessaoTitulo.SetFocus;
end;

procedure TfrmManBorderoNegociacao.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Habilitar Cabeçalho
  pnlCabecalho.Enabled            := (Acao = 'I');
  pnlRecebimento.Enabled          := (Acao = 'I') or (Acao = 'A');
  pnlNovoRecebimento.Enabled      := (Acao = 'I') or (Acao = 'A');
  pnlControleRecebimentos.Enabled := (Acao = 'I') or (Acao = 'A');
  btnGerarRecebimento.Enabled     := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0);
  btnCancelarRecebimento.Enabled  := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0);
  btnManutencao.Enabled           := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0);
  dbcbbBDN_CLIENTE.Enabled        := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount = 0);
  btnGerarRecebimento.Enabled     := (DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0);
  btnCancelarRecebimento.Enabled  := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount > 0) and (Acao <> 'V');
  btnManutencao.Enabled           := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount > 0) and (Acao <> 'V');

  btnIncluirRec.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarRec.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirRec.Enabled := (Acao = 'I') or (Acao = 'A');

  // Habilitar Botoes Seleção Recebimentos
  btnSelecionar.Enabled := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
  btnExcluir.Enabled := (DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.RecordCount = 0);
  CarregarDadosCliente;
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (DMBorderoNegociacao.fdqryLISTA_CESSAO_TITULO.RecordCount > 0) then
      pgcNegociacao.ActivePage := tsCessaoTitulo
    else
      pgcNegociacao.ActivePage := tsNegociar;

    pgcManutencao.ActivePage := tsDadosPrincipais;
    tsDadosPrincipais.TabVisible := False;
    tsDadosPrincipais.Visible := True;
    if (Acao = 'I') then
      dbcbbBDN_CLIENTE.SetFocus;
  end
  else
  if (pSituacao = 'GERADO') then
    cxgrdNovoRecebimento.SetFocus
  else
  if (pSituacao = 'SELECIONADO') then
  begin
    if (pgcNegociacao.ActivePage = tsNegociar) then
      dbedtBDN_PARCELAS.SetFocus
    else
    if (pgcNegociacao.ActivePage = tsCessaoTitulo) then
      cxgrdCessaoTitulo.SetFocus;
  end
  else
  if (pSituacao = 'CANCELADO') then
  begin
    if (pgcNegociacao.ActivePage = tsNegociar) then
      dbedtBDN_PARCELAS.SetFocus
    else
    if (pgcNegociacao.ActivePage = tsCessaoTitulo) then
      cxgrdCessaoTitulo.SetFocus;
  end;
end;

procedure TfrmManBorderoNegociacao.btnGerarRecebimentoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.State in [dsEdit, dsInsert]) then
      DMBorderoNegociacao.fdqrySEL_RECEBIMENTOS.Post;

    if ((DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA.AsCurrency <= 0) and
        (MessageDlg('Será gerado um crédio para o cliente:' + sLineBreak + sLineBreak +
        dbcbbBDN_CLIENTE.Text + ' - ' + edtRazaoSocial.Text + sLineBreak + sLineBreak +
        'Deseja continuar?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
        Exit;

//    if (DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA.AsCurrency <= 0) then
//    begin
//      raise Exception.Create('Valor à Receber negativo.');
//      Exit;
//    end;

    // Gerar novo financeiro
    UClassBorderoNegociacao.GerarFinanceiroPrazo(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_PARCELAS.AsInteger,
                                                 DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_INTERVALO.AsInteger,
                                                 DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA.AsCurrency,
                                                 0,
                                                 DMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMREC_SISTEMA.AsString);

    DMBorderoNegociacao.fdtrnsBorderoNegociacao.CommitRetaining;
    // Refresh
    DMBorderoNegociacao.fdqryLISTA_RECEBIMENTO.Refresh;
    // Calcular
    UClassBorderoNegociacao.CalcularValorBordero(Acao);
    UClassBorderoNegociacao.FecharQueryListaRecebimentos;
    UClassBorderoNegociacao.AbrirQueryListaRecebimentos(DMBorderoNegociacao.fdqryTB_BORDERO_NEGBDN_ID.AsInteger);
    // Ajustar Controle de tela
    AjustarControlesTela('GERADO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoNegociacao.fdqryTB_BORDERO_NEG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoNegociacao.btnIncluirRecClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRecebimento('I');
end;

procedure TfrmManBorderoNegociacao.btnManutencaoClick(Sender: TObject);
begin
  AbrirFormularioManutencao();
end;

procedure TfrmManBorderoNegociacao.btnAlterarRecClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRecebimento('A');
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

procedure TfrmManBorderoNegociacao.btnExcluirRecClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRecebimento('E');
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

procedure TfrmManBorderoNegociacao.btnVisualizarRecClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoRecebimento('V');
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
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManBorderoNegociacao.dbcbbBDN_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClasscliente.RetornaQueryPesquisa, 800, 600);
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

procedure TfrmManBorderoNegociacao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRecebimento.FecharQueryLista;
end;

procedure TfrmManBorderoNegociacao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_F8) and (btnSelecionar.Enabled = True)) then
    btnSelecionarClick(Sender)
  else
  if ((Key = VK_F9) and (btnExcluir.Enabled = True)) then
    btnExcluirClick(Sender);

  if (pgcNegociacao.ActivePage = tsNegociar) then
  begin
    if ((Key = VK_F2) and (btnGerarRecebimento.Enabled = True)) then
      btnGerarRecebimentoClick(Sender)
    else
    if ((Key = VK_F11) and (btnCancelarRecebimento.Enabled = True)) then
      btnCancelarRecebimentoClick(Sender);
  end
  else
  if (pgcNegociacao.ActivePage = tsCessaoTitulo) then
  begin
    if ((Key = VK_F2) and (btnIncluirRec.Visible) and (btnIncluirRec.Enabled)) then
      btnIncluirRec.Click
    else
    if ((Key = VK_F3) and (btnAlterarRec.Visible) and (btnAlterarRec.Enabled)) then
      btnAlterarRec.Click
    else
    if ((Key = VK_F10) and (btnExcluirRec.Visible) and (btnExcluirRec.Enabled)) then
      btnExcluirRec.Click
  end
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
  if (DMBorderoNegociacao.fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA.AsFloat <> 0) then
  begin
    mensagem := 'Existe valor de Diferença - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
