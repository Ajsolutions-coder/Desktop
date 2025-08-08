unit UManChequeRecebido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit,
  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, cxTextEdit, cxDBEdit, Vcl.Mask, JvToolEdit, JvBaseEdits,
  JvDBControls, JvCombobox, JvDBCombobox, Vcl.DBCtrls,
  cxDBLookupComboBox,
  ACBrCMC7, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, dxGDIPlusClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxMemo, cxMaskEdit, cxDropDownEdit,
  JvExStdCtrls, JvExMask, cxClasses, Vcl.AppEvnts,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, UClassGlobal,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, cxCustomData, cxFilter, cxData, cxLookupEdit,
  cxDBLookupEdit, ACBrBase, ACBrEnterTab;

type
  TFrmManChequeRecebido = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dbedtCHR_VALOR_CHEQUE: TJvDBCalcEdit;
    dbedtCHR_ID: TcxDBTextEdit;
    dbedtCHR_NUMERO_CHEQUE: TcxDBTextEdit;
    Label21: TLabel;
    Label22: TLabel;
    dbcbbCHR_STATUS: TJvDBComboBox;
    dbcbbCHR_SITUACAO: TJvDBComboBox;
    Label6: TLabel;
    Label4: TLabel;
    dbedtCHR_DT_EMISSAO: TJvDBDateEdit;
    dbedtCHR_DT_VENCIMENTO: TJvDBDateEdit;
    Label5: TLabel;
    dbedtCHR_NUMERO_AGENCIA: TcxDBTextEdit;
    Label7: TLabel;
    dbedtCHR_NUMERO_CONTA: TcxDBTextEdit;
    Label8: TLabel;
    Label9: TLabel;
    dbcbbCHR_BANCO: TcxDBLookupComboBox;
    Label17: TLabel;
    dbtxtCHR_DT_LANCAMENTO: TDBText;
    Label10: TLabel;
    dbedtCHR_VENCIMENTO_ORIGINAL: TJvDBDateEdit;
    Label16: TLabel;
    Label18: TLabel;
    Label12: TLabel;
    dbcbbCHR_TIPO_CHEQUE: TJvDBComboBox;
    grpObservacao: TGroupBox;
    dbmmoCHR_OBSERVACAO: TcxDBMemo;
    edtEMT_RSOCIAL_NOME: TcxTextEdit;
    edtEMT_CNPJ_CPF: TcxTextEdit;
    Label27: TLabel;
    dbedtCHR_CMC7: TcxDBTextEdit;
    ACBrCMC71: TACBrCMC7;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    dbedtCHR_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    Label33: TLabel;
    lbl6: TLabel;
    edtPrazo: TJvCalcEdit;
    Label11: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtEMT_CNPJ_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure edtEMT_CNPJ_CPFExit(Sender: TObject);
    procedure edtEMT_CNPJ_CPFEnter(Sender: TObject);
    procedure dbedtCHR_NUMERO_CONTAPropertiesChange(Sender: TObject);
    procedure btnPesquisarBancoClick(Sender: TObject);
    procedure dbedtCHR_DT_VENCIMENTOExit(Sender: TObject);
    procedure dbedtCHR_NUMERO_AGENCIAPropertiesChange(Sender: TObject);
    procedure dbcbbCHR_BANCOPropertiesChange(Sender: TObject);
    procedure dbedtCHR_CMC7Exit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtCHR_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtCHR_CLIENTEExit(Sender: TObject);
    procedure dbedtCHR_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtPrazoExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure FormatarCampos();
    procedure CarregarDadosEmitente();
    procedure CarregarDadosCliente;
  public
    { Public declarations }
    vValor: Currency;
  end;

var
  FrmManChequeRecebido: TFrmManChequeRecebido;
  vCNPJ_CPF: String;
  vAbertura: TParametro;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

uses UDMChequeRecebido, UClassChequeRecebido, UDMBanco,
  UntPesquisar, UClassAuditoria,
  UDMAuditoria, UClassCliente, UClassCupomFiscal, UFrmPesquisaCliente,
  UDMCupomFiscal;

procedure TFrmManChequeRecebido.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  if (Acao = 'I') then
  begin
    dbedtCHR_VENCIMENTO_ORIGINAL.Enabled := (Acao = 'I');
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM.AsString := 'CP.FISCAL';
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency := vValor;
  end;
  CarregarDadosEmitente;
  CarregarDadosCliente;
  dbedtCHR_CMC7.SetFocus;
  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManChequeRecebido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cheque Recebido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassChequeRecebido.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
    vPodeFechar := True;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.btnConfirmarClick(Sender: TObject);
var
  ObjChequeEmitente: TChequeEmitente;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cheque Recebido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    ObjChequeEmitente := TChequeEmitente.Create;
    try
      // Preenchendo Obj para Gravar/Atualizar Emitente
      ObjChequeEmitente.EmtRSocialNome := Trim(edtEMT_RSOCIAL_NOME.Text);
      ObjChequeEmitente.EmtCNPJCPF     := Trim(vCNPJ_CPF);
      ObjChequeEmitente.EmtBancoCodigo := Trim(dbcbbCHR_BANCO.Text);
      ObjChequeEmitente.EmtAgencia := Trim(dbedtCHR_NUMERO_AGENCIA.Text);
      ObjChequeEmitente.EmtConta := Trim(dbedtCHR_NUMERO_CONTA.Text);
      // Finalizar Cadastro
      UClassChequeRecebido.FinalizarCadastro('CON', Acao);
      // Gravar Emitente
      if ((Acao = 'I') or (Acao = 'A')) then
        UClassChequeRecebido.GravarEmitente(ObjChequeEmitente);
    finally
      FreeAndNil(ObjChequeEmitente);
    end;
    ModalResult := mrOk;
    vPodeFechar := True;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsString = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger);
  try
    edtRazaoSocial.Text         := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.Clear;
        dbedtCHR_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.Clear;
        edtRazaoSocial.Clear;
        dbedtCHR_CLIENTE.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado nos Cheques Recebidos.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManChequeRecebido.CarregarDadosEmitente;
var
  objChequeEmitente: TChequeEmitente;
begin
  if ((dbcbbCHR_BANCO.Text = EmptyStr) or (dbedtCHR_NUMERO_AGENCIA.Text = EmptyStr) or (dbedtCHR_NUMERO_CONTA.Text = EmptyStr)) then
    Exit;
  objChequeEmitente := UClassChequeRecebido.RetornarDadosEmitente(Trim(dbcbbCHR_BANCO.Text), Trim(dbedtCHR_NUMERO_AGENCIA.Text), Trim(dbedtCHR_NUMERO_CONTA.Text));
  try
    edtEMT_RSOCIAL_NOME.Text := objChequeEmitente.EmtRSocialNome;
    edtEMT_CNPJ_CPF.Text := objChequeEmitente.EmtCNPJCPF;
    edtEMT_CNPJ_CPFExit(Self);
    if (objChequeEmitente.EmtCNPJCPF <> EmptyStr) then
    begin
      edtEMT_RSOCIAL_NOME.Enabled := False;
      edtEMT_CNPJ_CPF.Enabled     := False;
    end;
  finally
    FreeAndNil(objChequeEmitente);
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      UClassCupomFiscal.AbrirQueryPesquisaCliente;
      if (frmPesquisaCliente.ShowModal = mrOk) then
      begin
        //Pego o codigo do cliente
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger := DMCupomFiscal.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosCliente;
      end;
    finally
      UClassCupomFiscal.FecharQueryPesquisaCliente;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_CLIENTEExit(Sender: TObject);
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

procedure TFrmManChequeRecebido.dbedtCHR_CLIENTEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCHR_CLIENTE.text = EmptyStr) then
    dbedtCHR_CLIENTEButtonClick(self);
end;

procedure TFrmManChequeRecebido.dbedtCHR_CMC7Exit(Sender: TObject);
begin
  inherited;
  if (dbedtCHR_CMC7.Text <> EmptyStr) then
  begin
    ACBrCMC71.CMC7 := dbedtCHR_CMC7.Text;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString := ACBrCMC71.Banco;
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA.AsString := ACBrCMC71.Agencia+'-'+IntToStr(ACBrCMC71.C1);
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CONTA.AsString := Copy(ACBrCMC71.Conta, 0, Length(ACBrCMC71.Conta)-1)+'-'+Copy(ACBrCMC71.Conta, Length(ACBrCMC71.Conta),Length(ACBrCMC71.Conta));
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString := ACBrCMC71.Numero;
    dbcbbCHR_BANCO.Enabled          := False;
    dbedtCHR_NUMERO_AGENCIA.Enabled := False;
    dbedtCHR_NUMERO_CONTA.Enabled   := False;
    dbedtCHR_NUMERO_CHEQUE.Enabled  := False;
  end;
end;

procedure TFrmManChequeRecebido.dbcbbCHR_BANCOPropertiesChange(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_DT_VENCIMENTOExit(Sender: TObject);
begin
  inherited;
  dbedtCHR_VENCIMENTO_ORIGINAL.Date := dbedtCHR_DT_VENCIMENTO.Date;
end;

procedure TFrmManChequeRecebido.dbedtCHR_NUMERO_AGENCIAPropertiesChange(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.dbedtCHR_NUMERO_CONTAPropertiesChange(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManChequeRecebido.edtEMT_CNPJ_CPFEnter(Sender: TObject);
begin
  inherited;
  edtEMT_CNPJ_CPF.Text := vCNPJ_CPF;
end;

procedure TFrmManChequeRecebido.edtEMT_CNPJ_CPFExit(Sender: TObject);
begin
  inherited;
  vCNPJ_CPF := edtEMT_CNPJ_CPF.Text;
  FormatarCampos();
end;

procedure TFrmManChequeRecebido.edtEMT_CNPJ_CPFKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManChequeRecebido.edtPrazoExit(Sender: TObject);
begin
  inherited;
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime + edtPrazo.value);
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL.AsDateTime := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime + edtPrazo.value);
  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CMC7.AsString <> EmptyStr) then
    dbcbbCHR_TIPO_CHEQUE.SetFocus
  else
    dbcbbCHR_BANCO.SetFocus;
end;

procedure TFrmManChequeRecebido.FormatarCampos;
begin
  if (edtEMT_CNPJ_CPF.Text <> EmptyStr) then
  begin
    if (Length(vCNPJ_CPF) <= 11) then
      edtEMT_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CPF', edtEMT_CNPJ_CPF.Text)
    else
      edtEMT_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CNPJ', edtEMT_CNPJ_CPF.Text);
  end;
end;

procedure TFrmManChequeRecebido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManChequeRecebido.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmManChequeRecebido.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end;
  if (Key = VK_F12) and (btnConfirmar.Enabled) then
    btnConfirmar.Click
  else
  if (Key = VK_ESCAPE) and (btnCancelar.Enabled) then
    btnCancelar.Click;
end;

procedure TFrmManChequeRecebido.FormShow(Sender: TObject);
begin
  try
    vPodeFechar := False;
    UClassChequeRecebido.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManChequeRecebido.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CHEQUE_RECEBIDO', DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsString, DMChequeRecebido.fdtrnsChequeRecebido);
  end;
end;

procedure TFrmManChequeRecebido.btnPesquisarBancoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryLISTA_BANCO, 620, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString := DMBanco.fdqryLISTA_BANCOBCO_CODIGO_BANCO.AsString;
      dbcbbCHR_BANCO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

function TFrmManChequeRecebido.ValidarCampos(var mensagem: string): Boolean;
var
  vCodigoCheque: Integer;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BANCO', dbcbbCHR_BANCO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCHR_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'AGÊNCIA', dbedtCHR_NUMERO_AGENCIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_AGENCIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA', dbedtCHR_NUMERO_CONTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_CONTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO CHEQUE', dbedtCHR_NUMERO_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  // Verificar se cheque já existe
  vCodigoCheque := UClassChequeRecebido.VerificarExistenciaCheque(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CONTA.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString);
  if (vCodigoCheque > 0) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := 'Cheque Recebido já existe com código: ' + IntToStr(vCodigoCheque);
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO EMITENTE', dbcbbCHR_TIPO_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCHR_TIPO_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  if (not(TGlobal.GetInstance.ValidarCampos(mensagem, 'EMITENTE', edtEMT_RSOCIAL_NOME.Text))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Length(vCNPJ_CPF) <= 11) and (not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF', '', vCNPJ_CPF)))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Length(vCNPJ_CPF) > 11) and (not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ', '', vCNPJ_CPF)))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR', dbedtCHR_VALOR_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_VALOR_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtCHR_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime < DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := 'Data Vencimento não pode ser menor que Data de Emissão - VERIFIQUE';
    dbedtCHR_DT_VENCIMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
