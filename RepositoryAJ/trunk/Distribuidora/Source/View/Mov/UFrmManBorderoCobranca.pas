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
  dxSkinscxPCPainter, cxCalc;

type
  TfrmManBorderoCobranca = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtBDC_DT_EMISSAO: TJvDBDateEdit;
    dbcbbBDC_STATUS: TJvDBComboBox;
    dbedtBDC_ID: TcxDBTextEdit;
    dbedtPDC_DT_ENVIO: TJvDBDateEdit;
    dbedtPDC_DT_RECEBIMENTO: TJvDBDateEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl4: TLabel;
    dbedtFC_TOTAL_SELECIONADO: TcxDBCurrencyEdit;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    btnGerarRecebimentos: TBitBtn;
    dbcbbBDC_MES: TJvDBComboBox;
    lbl3: TLabel;
    lbl7: TLabel;
    dbedtBDC_ANO: TJvDBCalcEdit;
    edtNomeUsuario: TcxTextEdit;
    lbl48: TLabel;
    cxgrdbtblvwItensBCI_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbtblvwItensBCI_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwItensBCI_VALOR: TcxGridDBColumn;
    cxgrdbtblvwItensBCI_GERAR: TcxGridDBColumn;
    cxgrdbtblvwItensBCI_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbtblvwItensBCI_DT_VCTO: TcxGridDBColumn;
    cxgrdbtblvwItensBCI_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbtblvwItensBCI_STATUS: TcxGridDBColumn;
    btnBoletos: TBitBtn;
    cxgrdbtblvwItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    btnGerarFinanceiro: TBitBtn;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    dbedtBCI_CLIENTE: TcxDBTextEdit;
    dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    img4: TImage;
    lblAberto: TLabel;
    img8: TImage;
    lbl58: TLabel;
    img5: TImage;
    lbl59: TLabel;
    btnBoletoEmail: TBitBtn;
    cxgrdbtblvwItensCLI_EMAIL: TcxGridDBColumn;
    img1: TImage;
    lbl8: TLabel;
    cxgrdbtblvwItensREC_RCBTO: TcxGridDBColumn;
    dbedtBDC_VCTO_PRI_PARCELA: TJvDBDateEdit;
    lbl11: TLabel;
    lbl12: TLabel;
    dbedtBDC_VCTO_SEG_PARCELA: TJvDBDateEdit;
    cxgrdbtblvwItensBCI_PARCELA: TcxGridDBColumn;
    cxgrdbtblvwItensCID_NOME: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_TELEFONE: TcxGridDBColumn;
    cxgrdbtblvwItensCLI_CELULAR: TcxGridDBColumn;
    btnEmailCobranca: TBitBtn;
    dbedtFC_TOTAL_BORDERO: TcxDBCurrencyEdit;
    Label1: TLabel;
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
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosUsuario();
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
     UClassRecebimento, UFrmManBorderoCobrancaItem, UMovBoleto, UClassBoleto, ULoadingNFe;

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

procedure TfrmManBorderoCobranca.AjustarControlesTela(pSituacao: String);
begin
  // Dados Principais
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  // Itens
  grpCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled := (((Acao = 'I') or (Acao = 'A')) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnGerarRecebimentos.Enabled := (((Acao = 'I') or (Acao = 'A')) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount = 0));
  btnGerarFinanceiro.Enabled := (((Acao = 'I') or (Acao = 'A')) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0));
  btnBoletoEmail.Enabled := (((Acao = 'I') or (Acao = 'A')) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0));
  btnBoletos.Enabled := (((Acao = 'I') or (Acao = 'A')) and (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount > 0));
  CarregarDadosUsuario;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  if (pSituacao = 'SHOW') then
  begin
    if (Acao = 'I') or (Acao = 'A')  then
    begin
      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount = 0) then
        dbcbbBDC_MES.SetFocus
      else
        cxgrdItens.SetFocus;
    end;
    // Habilita filtro da grid
    // Coloquei em tempo de excecução, pois, em tempo de projeto não da certo
    // o filtro fica agarrado e não tem como voltar os dados do grid
    //cxgrdbtblvwItens.DataController.Filter.AutoDataSetFilter := True;
  end;
end;

procedure TfrmManBorderoCobranca.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_USUARIO.AsString = EmptyStr) then
    Exit;

  vUsuario := UClassUsuario.RetornarDadosUsuario(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_USUARIO.AsInteger);
  try
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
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
//  cxgrdbtblvwItens.DataController.Filter.AutoDataSetFilter := False;
  DMBorderoCobranca.fdqryTB_BORDERO_COB.Close;
  DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Close;
end;

procedure TfrmManBorderoCobranca.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_F1) and (btnGerarRecebimentos.Enabled)) then
    btnGerarRecebimentosClick(Sender)
  else
  if ((Key = VK_F3) and (btnAlterarItem.Enabled))then
    btnAlterarItemClick(Sender)
  else
  if ((Key = VK_F5) and (btnGerarFinanceiro.Enabled)) then
    btnGerarFinanceiroClick(Sender)
  else
  if ((Key = VK_F6) and (btnBoletos.Enabled)) then
    btnBoletosClick(Sender)
  else
  if ((Key = VK_F7) and (btnBoletoEmail.Enabled)) then
    btnBoletoEmailClick(Sender)
  else
  if ((Key = VK_F9) and (btnEmailCobranca.Enabled)) then
    btnEmailCobrancaClick(Sender);
end;

procedure TfrmManBorderoCobranca.FormShow(Sender: TObject);
begin
  inherited;
  try
    cxgrdbtblvwItens.DataController.Filter.AutoDataSetFilter := True;
    UClassBorderoCobranca.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger;
    if (Acao = 'A') or (Acao = 'I') then
      btnDesmarcarClick(Self);
    AjustarControlesTela('SHOW');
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
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MÊS', DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbBDC_MES.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ANO', DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ANO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBDC_ANO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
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
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Ficha de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    cxgrdbtblvwItens.DataController.Filter.Clear;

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
    //Altera o campo de selecão
    UClassBorderoCobranca.AlterarSelecaoItens(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger, 'N');
    //Atualiza a tabela
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Refresh;
    //Recalcula os valores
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
                     'financeiro da ' + TGlobal.GetInstance.EmpFantasia + sLineBreak +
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
begin
  inherited;
  if ((DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsString = EmptyStr) or
     (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ANO.AsString = EmptyStr))
  then
  begin
    MessageDlg('Informe o MÊS e o ANO de referência.', mtWarning, [mbOK], 0);
    if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_MES.AsString = EmptyStr) then
      dbcbbBDC_MES.SetFocus;
    if (DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ANO.AsString = EmptyStr) then
      dbedtBDC_ANO.SetFocus;
    Exit;
  end;
  try
    try
      // Incluir os recebimentos
      if (DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.RecordCount = 0) then
      begin
        //Abrir query de cliente
        UClassBorderoCobranca.AbrirQueryListaCliente;
        //Incluir registros no bordero
        UClassBorderoCobranca.IncluirBorderoCobrancaItem();
        // Abrir Query Lista Itens
        UClassBorderoCobranca.AbrirQueryListaItem(ParametroAbertura);
        // Calcular Bordero
        UClassBorderoCobranca.CalcularBordero(Acao);
        // Ajustar Controles Tela
        AjustarControlesTela('SHOW');
      end;
    finally
      UClassBorderoCobranca.FecharQueryListaCliente;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCobranca.fdqryLISTA_CLIENTES), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

procedure TfrmManBorderoCobranca.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoCobranca.AlterarSelecaoItens(DMBorderoCobranca.fdqryTB_BORDERO_COBBDC_ID.AsInteger, 'S');
    DMBorderoCobranca.fdqryLISTA_BORDERO_COB_ITEM.Refresh;
    UClassBorderoCobranca.CalcularBordero(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.


