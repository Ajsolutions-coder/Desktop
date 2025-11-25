unit UManVendedor;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxContainer, JvDBControls,
  cxDBLookupComboBox,
  JvDBCombobox,
  cxTextEdit, cxDBEdit,
  Data.DB,
  cxGridLevel, cxGridDBTableView,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, dxGDIPlusClasses, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvBaseEdits, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons,
  cxCheckBox;

type
  TFrmManVendedor = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit;
    dbedtVDR_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtVDR_CNPJ_CPF: TcxDBTextEdit;
    dbedtVDR_IE_RG: TcxDBTextEdit;
    dbedtVDR_ID: TcxDBTextEdit;
    dbedtVDR_DT_CADASTRO: TJvDBDateEdit;
    dbcbbVDR_STATUS: TJvDBComboBox;
    dbedtVDR_DT_NASCIMENTO: TJvDBDateEdit;
    dbcbbVDR_TIPO_PESSOA: TJvDBComboBox;
    grpEndereco: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    lbUF: TLabel;
    Label19: TLabel;
    lbCodMunicipio: TLabel;
    dbedtVDR_ENDERECO: TcxDBTextEdit;
    dbedtVDR_COMPLEMENTO: TcxDBTextEdit;
    dbedtVDR_NUMERO: TcxDBTextEdit;
    dbedtVDR_BAIRRO: TcxDBTextEdit;
    dbedtVDR_CEP: TcxDBTextEdit;
    dbcbbVDR_CIDADE: TcxDBLookupComboBox;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    dbedtVDR_TELEFONE: TcxDBTextEdit;
    dbedtVDR_FAX: TcxDBTextEdit;
    dbedtVDR_CELULAR: TcxDBTextEdit;
    dbedtVDR_EMAIL: TcxDBTextEdit;
    dbedtVDR_CONTATO: TcxDBTextEdit;
    dbedtVDR_COMISSAO: TJvDBCalcEdit;
    Label23: TLabel;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    Label24: TLabel;
    dbedtVDR_LOGIN: TcxDBTextEdit;
    Label25: TLabel;
    dbedtVDR_SENHA: TcxDBTextEdit;
    tsValorServico: TTabSheet;
    pnl1: TPanel;
    pnl2: TPanel;
    btnIncluirTabelaServ: TBitBtn;
    btnAlterarTabelaServ: TBitBtn;
    btnVisualizarTabelaServ: TBitBtn;
    btnExcluirTabelaServ: TBitBtn;
    pnl3: TPanel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    dbedt1: TcxDBTextEdit;
    dbedt2: TcxDBTextEdit;
    dbedtVTS_VALOR: TJvDBCalcEdit;
    dbedtVTS_TIPO_SERVICO: TcxDBTextEdit;
    dbedtTPS_DESCRICAO: TcxDBTextEdit;
    cxgrdTabelaServ: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdGridDBTableView3VTS_ID: TcxGridDBColumn;
    cxgrdGridDBTableView3VTS_SEQUENCIA: TcxGridDBColumn;
    cxgrdGridDBTableView3VTS_TIPO_SERVICO: TcxGridDBColumn;
    cxgrdGridDBTableView3TPS_DESCRICAO: TcxGridDBColumn;
    cxgrdGridDBTableView3VTS_VALOR: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    tsObejetivo: TTabSheet;
    pnl4: TPanel;
    gpb1: TGroupBox;
    lbl19: TLabel;
    dbedtVDR_OBJETIVO_VENDA: TJvDBCalcEdit;
    lbl11: TLabel;
    dbedtVDR_PREMIO_OBJ_VENDA: TJvDBCalcEdit;
    gpb2: TGroupBox;
    lbl10: TLabel;
    lbl12: TLabel;
    dbedtVDR_ADIMPLENCIA: TJvDBCalcEdit;
    dbedtVDR_PREMIO_ADIMPLENCIA: TJvDBCalcEdit;
    grpSupervisor: TGroupBox;
    dbchkVDR_SUPERVISOR: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtVDR_CNPJ_CPFExit(Sender: TObject);
    procedure dbedtVDR_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_CEPExit(Sender: TObject);
    procedure dbcbbVDR_CIDADEExit(Sender: TObject);
    procedure dbedtVDR_RSOCIAL_NOMEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_FANTASIA_APELIDOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_CNPJ_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnVisualizarTabelaServClick(Sender: TObject);
    procedure btnIncluirTabelaServClick(Sender: TObject);
    procedure btnAlterarTabelaServClick(Sender: TObject);
    procedure btnExcluirTabelaServClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure FormatarCampos();
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
    procedure AbrirFormularioTabelaServ();
  public
    { Public declarations }
  end;

var
  FrmManVendedor: TFrmManVendedor;
  vCNPJ_CPF, vCEP, vIE, vAcaoTabelaServ: String;

implementation

{$R *.dfm}

uses UDMVendedor, UClassVendedor, UClassGlobal, UClassCidade, UDMAuditoria,
  UClassAuditoria, UManVendedorTabelaServ;

procedure TFrmManVendedor.AbrirFormularioTabelaServ;
var
  ParametroAberturaTabelaServ: TParametro;
begin
  if (DMVendedor.fdqryLISTA_VEND_TABELA_SERV.RecordCount = 0) and (vAcaoTabelaServ <> 'I') then
    Exit;
  try
    ParametroAberturaTabelaServ.pInteger01 := DMVendedor.fdqryLISTA_VEND_TABELA_SERVVTS_ID.AsInteger;
    ParametroAberturaTabelaServ.pInteger02 := DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger;
    frmManVendedorTabelaServ := TfrmManVendedorTabelaServ.Create(Self, vAcaoTabelaServ, ParametroAberturaTabelaServ);
    frmManVendedorTabelaServ.ShowModal;
  finally
    frmManVendedorTabelaServ.Release;
  end;
  DMVendedor.fdqryLISTA_VEND_TABELA_SERV.Refresh;
  cxgrdTabelaServ.SetFocus;
end;

procedure TFrmManVendedor.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  vCNPJ_CPF := DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString;
  vCEP := DMVendedor.fdqryTB_VENDEDORVDR_CEP.AsString;
  CarregarDadosCidade();
  FormatarCampos();

  //Tipo Serviço
  btnIncluirTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManVendedor.btnAlterarTabelaServClick(Sender: TObject);
begin
  inherited;
  vAcaoTabelaServ := 'A';
  AbrirFormularioTabelaServ;
end;

procedure TFrmManVendedor.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Vendedor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassVendedor.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VENDEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManVendedor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaVendedor = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os vendedores de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Vendedor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassVendedor.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VENDEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManVendedor.btnExcluirTabelaServClick(Sender: TObject);
begin
  inherited;
  vAcaoTabelaServ := 'E';
  AbrirFormularioTabelaServ;
end;

procedure TFrmManVendedor.btnIncluirTabelaServClick(Sender: TObject);
begin
  inherited;
  vAcaoTabelaServ := 'I';
  AbrirFormularioTabelaServ;
end;

procedure TFrmManVendedor.btnVisualizarTabelaServClick(Sender: TObject);
begin
  inherited;
  vAcaoTabelaServ := 'V';
  AbrirFormularioTabelaServ;
end;

procedure TFrmManVendedor.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMVendedor.fdqryTB_VENDEDORVDR_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMVendedor.fdqryTB_VENDEDORVDR_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMVendedor.fdqryTB_VENDEDORVDR_CEP.AsString = EmptyStr)then
      DMVendedor.fdqryTB_VENDEDORVDR_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMVendedor.fdqryTB_VENDEDORVDR_CIDADE.Clear;
      dbcbbVDR_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManVendedor.dbcbbVDR_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VENDEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManVendedor.dbedtVDR_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_CEPExit(Sender: TObject);
begin
  inherited;
  vCEP := dbedtVDR_CEP.Text;
  FormatarCampos;
end;

procedure TFrmManVendedor.dbedtVDR_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_CNPJ_CPFExit(Sender: TObject);
begin
  inherited;
  vCNPJ_CPF := dbedtVDR_CNPJ_CPF.Text;
  FormatarCampos();
end;

procedure TFrmManVendedor.dbedtVDR_CNPJ_CPFKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_FANTASIA_APELIDOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_RSOCIAL_NOMEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManVendedor.FormatarCampos;
begin
  if (dbedtVDR_CNPJ_CPF.Text <> EmptyStr) then
  begin
    if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'F') then
      dbedtVDR_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CPF', dbedtVDR_CNPJ_CPF.Text)
    else
    if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J') then
      dbedtVDR_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CNPJ', dbedtVDR_CNPJ_CPF.Text);
  end;
  if (dbedtVDR_CEP.Text <> EmptyStr) then
  begin
    dbedtVDR_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtVDR_CEP.Text);
  end;
end;

procedure TFrmManVendedor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManVendedor.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsValorServico) then
  begin
    if (Key = VK_F4) and (btnVisualizarTabelaServ.Enabled) then
      btnVisualizarTabelaServ.Click
    else
    if (Key = VK_F2) and (btnIncluirTabelaServ.Enabled) then
      btnIncluirTabelaServ.Click
    else
    if (Key = VK_F3) and (btnAlterarTabelaServ.Enabled) then
      btnAlterarTabelaServ.Click
    else
    if (Key = VK_F10) and (btnExcluirTabelaServ.Enabled) then
      btnExcluirTabelaServ.Click;
  end;
end;

procedure TFrmManVendedor.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Vendedor';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_VENDEDOR', 'vdr_empresa');

    UClassVendedor.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbVDR_TIPO_PESSOA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VENDEDOR), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TFrmManVendedor.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_VENDEDOR', DMVendedor.fdqryTB_VENDEDORVDR_ID.AsString, DMVendedor.fdtrnsVendedor)
  else
  if (pgcManutencao.ActivePage = tsValorServico) then
    UClassVendedor.AbrirQueryListaTabelaServ(DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger);
end;

function TFrmManVendedor.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL', dbedtVDR_RSOCIAL_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVDR_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;
   // Validar CNPJ
  if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J') then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', vCNPJ_CPF)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.Clear;
      dbedtVDR_CNPJ_CPF.SetFocus;
       Result := False;
      Exit;
    end
    else
      DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString := vCNPJ_CPF;

  // Validar IE
    if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',lbUF.Caption , dbedtVDR_IE_RG.text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtVDR_IE_RG.SetFocus;
      Result := false;
     Exit;
    end;
  end
  else
  if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'F') then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', vCNPJ_CPF)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.Clear;
      dbedtVDR_CNPJ_CPF.SetFocus;
       Result := False;
      Exit;
    end
    else
      DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString := vCNPJ_CPF;
  end;

  if (UClassVendedor.ExisteCNPJCPF(DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger, vCNPJ_CPF)) then
  begin
    mensagem := TGlobal.GetInstance.iif(DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.Clear;
    dbedtVDR_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;

   // Endereço
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtVDR_ENDERECO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVDR_ENDERECO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtVDR_NUMERO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVDR_NUMERO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtVDR_BAIRRO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVDR_BAIRRO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbVDR_CIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbVDR_CIDADE.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', dbedtVDR_CEP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVDR_CEP.SetFocus;
    Result := False;
    Exit;
  end;

  // Validar Cep
  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', vCEP)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVDR_CEP.SetFocus;
    Result := false;
    Exit;
  end
  else
    DMVendedor.fdqryTB_VENDEDORVDR_CEP.AsString := vCEP;

  Result := True;
end;

end.
