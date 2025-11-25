unit UFrmManBorderoCobranca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxCurrencyEdit, cxDBEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, cxTextEdit, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, cxCheckBox, UDMBase,
  dxGDIPlusClasses, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, Vcl.Menus, cxButtons, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, cxGroupBox, cxRadioGroup, frxClass, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmManBorderoCobranca = class(TFrmManPadrao)
    pnlControlPage: TPanel;
    tsGerados: TTabSheet;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    dbedtBCC_CLIENTE: TcxDBTextEdit;
    dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensBCC_GERAR: TcxGridDBColumn;
    cxgrdbclmnItensBCC_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnItensBCC_DIA_VCTO: TcxGridDBColumn;
    cxgrdbclmnItensBCC_PARCELA: TcxGridDBColumn;
    cxgrdbclmnItensBCC_VALOR: TcxGridDBColumn;
    cxgrdbclmnItensCID_NOME: TcxGridDBColumn;
    cxgrdbclmnItensCLI_EMAIL: TcxGridDBColumn;
    cxgrdbclmnItensCLI_TELEFONE: TcxGridDBColumn;
    cxgrdbclmnItensCLI_CELULAR: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl4: TLabel;
    Label1: TLabel;
    dbedtFC_TOTAL_SELECIONADO: TcxDBCurrencyEdit;
    btnIncluirItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    dbedtFC_TOTAL_BORDERO: TcxDBCurrencyEdit;
    cxgrdbclmnItensColumn1: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    acttb1: TActionToolBar;
    pnlCabecalho: TPanel;
    grpCabecalho: TGroupBox;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    dbcbbBDC_STATUS: TJvDBComboBox;
    dbedtBDC_ID: TcxDBTextEdit;
    edtdbPDC_DT_ENVIO: TJvDBDateEdit;
    edtdbPDC_DT_RECEBIMENTO: TJvDBDateEdit;
    grpPlano: TGroupBox;
    lbl1: TLabel;
    lbl11: TLabel;
    lbl3: TLabel;
    edtdbBDC_DATA_REF: TJvDBDateEdit;
    dbedtBDC_NR_PARCELAS: TJvDBCalcEdit;
    dbedtBDC_VALOR: TJvDBCalcEdit;
    grpPeriodo: TGroupBox;
    edtdbBDC_DT_INICIO: TJvDBDateEdit;
    lbl12: TLabel;
    edtdbBDC_DT_FINAL: TJvDBDateEdit;
    lbl121: TLabel;
    grpOpcao: TGroupBox;
    rbTodos: TcxRadioButton;
    rbNovo: TcxRadioButton;
    cxgrdbclmnItensCLI_CNPJ_CPF: TcxGridDBColumn;
    btnImpressao: TcxButton;
    cxgrdbclmnItensCLI_CEP: TcxGridDBColumn;
    btnGerarRecebimentos: TcxButton;
    btnGerar: TcxButton;
    btnImprimir: TcxButton;
    grpFormaPgto: TGroupBox;
    cbbBDC_FORMA_PGTO: TcxDBLookupComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnGerarRecebimentosClick(Sender: TObject);
    procedure cxgrdbtblvwItensBCI_GERARPropertiesChange(Sender: TObject);
    procedure btnBoletosClick(Sender: TObject);
    procedure btnGerarFinanceiroClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnBoletoEmailClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnEmailCobrancaClick(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure cxgrdbclmnItensCLI_CNPJ_CPFCustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnImpressaoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure AbrirFormularioManutencaoItem();
  public
    { Public declarations }
  end;

var
  frmManBorderoCobranca: TfrmManBorderoCobranca;
  vComponenteConfigurado: Boolean;
  vAcaoItem: string;

implementation

{$R *.dfm}

uses UDMBorderoCobranca, UClassUsuario, UClassBorderoCobranca, UClassGlobal,
     UClassRecebimento, UFrmManBorderoCobrancaItem, UMovBoleto, UClassBoleto, ULoadingNFe, UntPesquisar, UClassCliente, UDMCliente, UDMFormaPagto;

{ TfrmManBorderoCobranca }

procedure TfrmManBorderoCobranca.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
begin
  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
    vAberturaItem.pInteger02 := DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_SEQUENCIAL.AsInteger;
    frmManBorderoCobrancaItem := TfrmManBorderoCobrancaItem.Create(Self, vAcaoItem, vAberturaItem);
    frmManBorderoCobrancaItem.ShowModal
  finally
    frmManBorderoCobrancaItem.Release;
  end;
  //Atualiza tabela
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Refresh;
  //Atualiza Valores
  UClassBorderoCobranca.CalcularBordero(Acao);
  cxgrdItens.SetFocus;
end;

procedure TfrmManBorderoCobranca.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TfrmManBorderoCobranca.actExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TfrmManBorderoCobranca.AjustarControlesTela(pSituacao: String);
begin
  // Dados Principais
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  // Itens
  grpCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));

  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnGerarRecebimentos.Enabled := (((Acao = 'I') or (Acao = 'A')) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount = 0));
  pgcManutencao.ActivePage := tsDadosPrincipais;

  grpPlano.Visible := (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E');
  grpOpcao.Visible := (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E');
  grpPeriodo.Visible := (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString = 'E');

  if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString = 'E') then
  begin
    btnGerarRecebimentos.Caption := 'Filtrar Empresas';
    btnGerar.Caption := 'Gerar Boletos';

  end;

  if (pSituacao = 'SHOW') then
  begin
    if (Acao = 'I') or (Acao = 'A')  then
    begin
      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount = 0) then
      begin
        if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
          dbedtBDC_VALOR.SetFocus
        else
          edtdbBDC_DT_INICIO.SetFocus;
      end
      else
        cxgrdItens.SetFocus;
    end;
    // Habilita filtro da grid
    // Coloquei em tempo de excecução, pois, em tempo de projeto não da certo
    // o filtro fica agarrado e não tem como voltar os dados do grid
    //cxgrdbtblvwItens.DataController.Filter.AutoDataSetFilter := True;
  end;
end;

procedure TfrmManBorderoCobranca.cxgrdbclmnItensCLI_CNPJ_CPFCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxgrdbclmnItensCLI_CNPJ_CPF.Index] = EmptyStr)
    or (AViewInfo.GridRecord.Values[cxgrdbclmnItensCID_NOME.Index] = EmptyStr))
  then
  begin
    ACanvas.Canvas.Font.Color := $000000B9;
  end;
end;

procedure TfrmManBorderoCobranca.cxgrdbtblvwItensBCI_GERARPropertiesChange(
  Sender: TObject);
begin
  inherited;
  // Calcular Bordero
  UClassBorderoCobranca.CalcularBordero(Acao);
end;

procedure TfrmManBorderoCobranca.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //cxgrdbtblvwItens.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TfrmManBorderoCobranca.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_F1) and (btnGerarRecebimentos.Enabled)) then
    btnGerarRecebimentosClick(Sender);
end;

procedure TfrmManBorderoCobranca.FormShow(Sender: TObject);
begin
  inherited;
  try
    //cxgrdbtblvwItens.DataController.Filter.AutoDataSetFilter := True;
    try
      ConstruiSplash('Aguarde... Filtrando os dados. Isso pode demorar um pouco.', 'V', False);
      UClassBorderoCobranca.IniciarCadastro(Acao, ParametroAbertura);
      ParametroAbertura.pInteger01 := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
      if (Acao = 'A') or (Acao = 'I') then
        btnDesmarcarClick(Self);
      AjustarControlesTela('SHOW');

      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := False;
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filter := '(FPG_ESPECIE_MOEDA = ''BL'')';
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := True;
    finally
      DestruirSplash;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManBorderoCobranca.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  Result := True;
end;

procedure TfrmManBorderoCobranca.btnGerarClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
  begin
    if (edtdbBDC_DATA_REF.Date = 0) then
    begin
      edtdbBDC_DATA_REF.SetFocus;
      raise Exception.Create('Data Referência não pode ser vazia.');
    end;

    if not(dbedtBDC_NR_PARCELAS.Value > 0) then
    begin
      dbedtBDC_NR_PARCELAS.SetFocus;
      raise Exception.Create('Parcelas não pode ser vazia.');
    end;

    if not(dbedtBDC_VALOR.Value > 0) then
    begin
      dbedtBDC_VALOR.SetFocus;
      raise Exception.Create('Valor à Receber não pode ser vazio.');
    end;

    if not(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_FORMA_PGTO.AsInteger  > 0) then
    begin
      cbbBDC_FORMA_PGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento não informada.');
    end;
  end
  else
  begin
    if (edtdbBDC_DT_FINAL.Date <= 0) then
    begin
      edtdbBDC_DT_FINAL.SetFocus;
      raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
    end;
    if (edtdbBDC_DT_INICIO.Date > edtdbBDC_DT_FINAL.Date) then
    begin
      edtdbBDC_DT_FINAL.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
  end;

  UClassBorderoCobranca.GerarFinanceiroCarneCliente;
end;

procedure TfrmManBorderoCobranca.btnGerarFinanceiroClick(Sender: TObject);
begin
  inherited;
  try
    //Gerar registros para o financeiro
    UClassBorderoCobranca.GerarFinanceiro('I');
    // Ajustar Controles Tela
    AjustarControlesTela('REC');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobranca.btnAlterarItemClick(Sender: TObject);
var
  vMensagem: string;
begin
  inherited;
  if ((DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMREC_STATUS.AsString = 'BX') or
     (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMREC_STATUS.AsString = 'PB') or
     (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMREC_STATUS.AsString = 'PC'))
  then
  begin
    MessageDlg('Cobrança recebida. Impossível alterar.', mtWarning, [mbOk], 0);
    Exit;
  end;

  if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMREC_STATUS.AsString = 'BL') then
  begin
    MessageDlg('Cobrança possui boleto vinculado. Cancele e tente novamente.', mtWarning, [mbOk], 0);
    Exit;
  end;

  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem();
end;

procedure TfrmManBorderoCobranca.btnBoletoEmailClick(Sender: TObject);
begin
  inherited;
  try
    // Enviando E-Mail
    UClassBorderoCobranca.EnviarEmailBoleto();
    //Atualiza Status Bordero Cobrança - Faturado
    DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString := 'E';
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobranca.btnBoletosClick(Sender: TObject);
begin
  inherited;
  try
    //Gerar boletos
    UClassBorderoCobranca.EmitirBoleto(False);
    //Atualiza Status Bordero Cobrança - Faturado
    if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString <> 'E') then
      DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_STATUS.AsString := 'B';
    //Atualiza tabela
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Refresh;
    // Posiciona no primeiro registro
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.First;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobranca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Cobrança?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassBorderoCobranca.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobranca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja cancelar o Borderô de Cobrança?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Borderô de Cobrança?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoCobranca.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobranca.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoCobranca.AlterarSelecaoClientes(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger, 'N');
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Refresh;
    UClassBorderoCobranca.CalcularBordero(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobranca.btnEmailCobrancaClick(Sender: TObject);
var
  vMensagem, vBoasVindas: string;
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'EMAIL')))   then
      raise Exception.Create(mensagem);

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando reaviso de cobrança por E-mail', 'E')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Enviando reaviso de cobrança por E-mail');

    try

      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.DisableControls;
      DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.First;
      while not(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Eof) do
      begin

        if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_GERAR.AsString <> 'S') then
        begin
          DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
          Continue;
        end;

        if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_EMAIL.AsString = EmptyStr) then
        begin
          DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
          Continue;
        end;

        if (Time >= StrToTime('00:00:00'))and (Time < StrToTime('11:59:59')) then
          vBoasVindas := 'Bom dia!';
        if (Time >= StrToTime('12:00:00'))and (Time < StrToTime('17:59:59')) then
          vBoasVindas := 'Bom tarde!';
        if (Time >= StrToTime('18:00:00'))and (Time < StrToTime('23:59:59')) then
          vBoasVindas := 'Bom noite!';

        vMensagem := vBoasVindas + sLineBreak + sLineBreak +
                     'Prezado cliente, o Documento de Nº: ' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_RECEBIMENTO.AsString + sLineBreak +
                     'No valor de : R$' + FormatCurr('###,##0.00', DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_VALOR.AsCurrency) + sLineBreak +
                     'Com vencimento no dia: ' + DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMBCI_DT_VCTO.AsString + sLineBreak +
                     'encontra-se em aberto. Favor entrar em contato com o setor ' + sLineBreak +
                     'financeiro da Parmasoft Ltda. ' + sLineBreak +
                     'Caso já tenha liquidado, favor enviar o comprovante.';

        FrmLoadingNFe.mmoResposta.Lines.Add(Trim(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_FANTASIA_APELIDO.AsString));

        // Validando NF-e
        if Trim(DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_EMAIL.AsString) <> EmptyStr then
          UClassBorderoCobranca.EnviarEmailCobranca(vMensagem, DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEMCLI_EMAIL.AsString);

        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Next;
      end;

    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    MessageDlg('EMAIL ENVIADO COM SUCESSO !!!', mtInformation, [mbOk], 0);
    btnCancelar.Enabled := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryTB_BORDERO_COB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoCobranca.btnGerarRecebimentosClick(Sender: TObject);
var
  vTipo: Integer;
begin
  inherited;
  try
    if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_TIPO.AsString <> 'E') then
    begin
      if (edtdbBDC_DATA_REF.Date = 0) then
      begin
        edtdbBDC_DATA_REF.SetFocus;
        raise Exception.Create('Data Referência não pode ser vazia.');
      end;

      if not(dbedtBDC_NR_PARCELAS.Value > 0) then
      begin
        dbedtBDC_NR_PARCELAS.SetFocus;
        raise Exception.Create('Parcelas não pode ser vazia.');
      end;

      if not(dbedtBDC_VALOR.Value > 0) then
      begin
        dbedtBDC_VALOR.SetFocus;
        raise Exception.Create('Valor à Receber não pode ser vazio.');
      end;

      vTipo := TGlobal.GetInstance.iif(rbTodos.Checked = True, 0, 1);

      try
        // Incluir os recebimentos
        if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.RecordCount > 0) then
        begin
          if (MessageDlg('Deseja gerar os registros novamente?', mtConfirmation, mbYesNo, 0) = mrNo) then
            Exit;
        end;
        //Abrir query de cliente
        ConstruiSplash('Aguarde... filtrando os clientes.', 'V', False);
        try
          UClassBorderoCobranca.AbrirQueryListaCliente(vTipo);
        finally
          DestruirSplash;
        end;
        //Incluir registros no bordero
        UClassBorderoCobranca.IncluirBorderoCobrancaCliente();

        UClassBorderoCobranca.AlterarSelecaoClientes(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger, 'S');
        DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Refresh;

      finally
        UClassBorderoCobranca.FecharQueryListaCliente;
      end;
    end
    else
    begin
      if (edtdbBDC_DT_FINAL.Date < edtdbBDC_DT_INICIO.Date) then
      begin
        edtdbBDC_DT_INICIO.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      try
        // Incluir os recebimentos
        if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.RecordCount = 0) then
        begin
          //Abrir query de cliente
          ParametroAbertura.pData01 := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DT_INICIO.AsDateTime;
          ParametroAbertura.pData02 := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_DT_FINAL.AsDateTime;
          UClassBorderoCobranca.AbrirQueryListaEmpresa(ParametroAbertura);
          //Incluir registros no bordero
          UClassBorderoCobranca.IncluirBorderoCobrancaEmpresa();
        end;
      finally
        UClassBorderoCobranca.FecharQueryListaEmpresa;
      end;
    end;

    // Abrir Query Lista Itens
    UClassBorderoCobranca.AbrirQueryListaCobrancaCliente(ParametroAbertura);
    // Calcular Bordero
    UClassBorderoCobranca.CalcularBordero(Acao);
    // Ajustar Controles Tela
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryLISTA_CLIENTES), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

procedure TfrmManBorderoCobranca.btnImpressaoClick(Sender: TObject);
begin
  inherited;
  DMBorderoCobranca.fdqryREL_CARNE_NAO_GERADO.Close;
  DMBorderoCobranca.fdqryREL_CARNE_NAO_GERADO.ParamByName('bcc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMBorderoCobranca.fdqryREL_CARNE_NAO_GERADO.ParamByName('bcc_bordero_cobranca').AsInteger := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
  DMBorderoCobranca.fdqryREL_CARNE_NAO_GERADO.Open;

  with DMBorderoCobranca.frxREL_CARNE_NAO_GERADO do
  begin
    PrintOptions.PrintMode := pmDefault;
    ShowReport();
  end;
end;

procedure TfrmManBorderoCobranca.btnImprimirClick(Sender: TObject);
begin
  inherited;
  UClassBorderoCobranca.GerarBoletosCarne(Acao);
end;

procedure TfrmManBorderoCobranca.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoCobranca.AlterarSelecaoClientes(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger, 'S');
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_CLIENTE.Refresh;
    UClassBorderoCobranca.CalcularBordero(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.


