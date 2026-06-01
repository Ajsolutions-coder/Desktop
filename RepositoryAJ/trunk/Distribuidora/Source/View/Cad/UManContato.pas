unit UManContato;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxContainer, cxDBLookupComboBox,
  JvDBCombobox, JvDBControls, cxTextEdit,
  cxDBEdit, Data.DB, cxGridLevel, cxGridDBTableView,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, dxGDIPlusClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManContato = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtCON_APELIDO: TcxDBTextEdit;
    dbedtCON_NOME: TcxDBTextEdit;
    dbedtCON_CPF: TcxDBTextEdit;
    dbedtCON_RG: TcxDBTextEdit;
    dbedtCON_ID: TcxDBTextEdit;
    dbedtCON_DT_CADASTRO: TJvDBDateEdit;
    dbcbbCON_STATUS: TJvDBComboBox;
    dbedtCON_DT_NASCIMENTO: TJvDBDateEdit;
    grpEndereco: TGroupBox;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl18: TLabel;
    lbl19: TLabel;
    lbl20: TLabel;
    dbedtCON_ENDERECO: TcxDBTextEdit;
    dbedtCON_COMPLEMENTO: TcxDBTextEdit;
    dbedtCON_NUMERO: TcxDBTextEdit;
    dbedtCON_BAIRRO: TcxDBTextEdit;
    dbedtCON_CEP: TcxDBTextEdit;
    dbcbbCON_CIDADE: TcxDBLookupComboBox;
    grpContato: TGroupBox;
    lbl21: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    dbedtCON_TELEFONE: TcxDBTextEdit;
    dbedtCON_CELULAR: TcxDBTextEdit;
    dbedtCON_EMAIL: TcxDBTextEdit;
    edtCodMunicipio: TcxTextEdit;
    lbl9: TLabel;
    dbedtCON_CARGO: TcxDBTextEdit;
    lblCargo: TLabel;
    tsAuditoria: TTabSheet;
    edtUF: TcxTextEdit;
    pnlAuditoria: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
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
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbcbbCON_CLIENTE: TcxDBLookupComboBox;
    dbcbbCON_FORNECEDOR: TcxDBLookupComboBox;
    lblCliente: TLabel;
    lblFornecedor: TLabel;
    btnPesquisarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    btnAlterarCliente: TSpeedButton;
    btnPesquisarFornecedor: TSpeedButton;
    btnIncluirFornecedor: TSpeedButton;
    btnAlterarFornecedor: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbCON_CIDADEExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtCON_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure btnPesquisarClienteClick(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnIncluirFornecedorClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCidade();
    procedure AjustarControlesTela;
    procedure FormatarCampos;

  public
    { Public declarations }
  end;

var
  FrmManContato: TFrmManContato;

implementation

{$R *.dfm}

uses UDMContato, UClassContato, UClassGlobal, UClassCidade,
  UClassAuditoria, UDMCliente, UDMFornecedor, UntPesquisar,
  UManCliente, UManFornecedor;

procedure TFrmManContato.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMContato.fdqryTB_CONTATOCON_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMContato.fdqryTB_CONTATOCON_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    dbcbbCON_CLIENTE.SetFocus;
  end;
  DMCliente.fdqryPESQUISA_CLIENTE.Refresh;
  UClassContato.AbrirQueryLookup;
end;

procedure TFrmManContato.btnAlterarFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMContato.fdqryTB_CONTATOCON_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMContato.fdqryTB_CONTATOCON_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    dbcbbCON_FORNECEDOR.SetFocus;
  end;
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
  UClassContato.AbrirQueryLookup;
end;

procedure TFrmManContato.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Contato?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassContato.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContato.fdqryTB_CONTATO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContato.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Contato?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassContato.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContato.fdqryTB_CONTATO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContato.btnIncluirFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  vAberturaFornecedor.pInteger01 := 0;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'I', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    dbcbbCON_FORNECEDOR.SetFocus;
  end;
  // Comita Transação Fornecedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Pagamento
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.CommitRetaining;
  // Refresh Pesquisa Fornecedor para Fornecedor Incluído ficar Acessivel no Pagamento
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
  UClassContato.AbrirQueryLookup;
end;

procedure TFrmManContato.btnIncluirClienteClick(Sender: TObject);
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
    dbcbbCON_CLIENTE.SetFocus;
  end;
  // Comita Transação Cliente para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Recebimento
  if (DMCliente.fdtrnsCliente.Active) then
    DMCliente.fdtrnsCliente.CommitRetaining;
  // Refresh Pesquisa Cliente para Cliente Incluído ficar Acessivel no Recebimento
  DMCliente.fdqryPESQUISA_CLIENTE.Refresh;
  UClassContato.AbrirQueryLookup;
end;

procedure TFrmManContato.btnPesquisarClienteClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMContato.fdqryTB_CONTATOCON_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      dbcbbCON_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManContato.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMContato.fdqryTB_CONTATOCON_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
      DBCBBCON_FORNECEDOR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManContato.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  edtUF.Text := EmptyStr;
  edtCodMunicipio.Text := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMContato.fdqryTB_CONTATOCON_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMCONTATO.fdqryTB_CONTATOCON_CIDADE.AsInteger, EmptyStr);
    edtUF.Text := vCidade.CidUF;
    edtCodMunicipio.Text := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCONTATO.fdqryTB_CONTATOCON_CEP.AsString = EmptyStr)then
      DMCONTATO.fdqryTB_CONTATOCON_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Contato cadastrado para o ID informado', mtWarning, [mbOK], 0);
      DMCONTATO.fdqryTB_CONTATOCON_CIDADE.Clear;
      dbcbbCON_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManContato.dbcbbCON_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContato.fdqryTB_CONTATO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContato.dbedtCON_CPFKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
 if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManContato.FormShow(Sender: TObject);
begin
   vAction := 'act_Cad_Contato';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CONTATO', 'con_empresa');

    UClassContato.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCON_NOME.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContato.fdqryTB_CONTATO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TFrmManContato.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CONTATO', DMContato.fdqryTB_CONTATOCON_ID.AsString, DMContato.fdtrnsContato);
  end
end;

function TFrmManContato.ValidarCampos(var mensagem: string): Boolean;
begin

  // Validar NOME
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtCON_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMContato.fdqryTB_CONTATOCON_NOME.Clear;
    dbedtCON_NOME.SetFocus;
    Result := False;
    Exit;
  end;

  // Validar CARGO
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CARGO', dbedtCON_CARGO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMContato.fdqryTB_CONTATOCON_CARGO.Clear;
    dbedtCON_CARGO.SetFocus;
    Result := False;
    Exit;
  end;

  // Validar CPF
  //if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', vCNPJ_CPF)) then
  //begin
  //  pgcManutencao.ActivePage := tsDadosPrincipais;
  //  DMContato.fdqryLISTA_CONTATOCON_CPF.Clear;
  //  dbedtCON_CPF.SetFocus;
  //  Result := False;
  //  Exit;
  //end
  //else
  //  DMContato.fdqryTB_CONTATOCON_CPF.AsString := vCNPJ_CPF;

  Result := True;

end;

procedure TFrmManContato.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  CarregarDadosCidade();
  FormatarCampos();
  if (ParametroAbertura.pInteger02 > 0) then
  begin
    dbcbbCON_CLIENTE.Enabled := False;
    btnPesquisarCliente.Enabled := False;
    btnIncluirCliente.Enabled := False;
    btnAlterarCliente.Enabled := False;
  end
  else
  if (ParametroAbertura.pInteger03 > 0) then
  begin
    dbcbbCON_Fornecedor.Enabled := False;
    btnPesquisarFornecedor.Enabled := False;
    btnIncluirFornecedor.Enabled := False;
    btnAlterarFornecedor.Enabled := False;
  end;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManContato.FormatarCampos;
begin
  if dbedtCON_CPF.Text <> EmptyStr then
  begin
     dbedtCON_CPF.Text := TGlobal.getInstance.FormatarCampo('CPF', dbedtCON_CPF.Text);
  end;
  if dbedtCON_CEP.Text <> EmptyStr then
  begin
    dbedtCON_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtCON_CEP.Text);
  end;
end;

end.
