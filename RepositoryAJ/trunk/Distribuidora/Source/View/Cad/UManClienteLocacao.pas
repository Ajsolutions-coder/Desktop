unit UManClienteLocacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit,
  cxDBEdit, cxTextEdit,
  cxDBLookupComboBox, JvDBCombobox, Vcl.Mask,
  JvDBControls,
  Data.DB,
  cxGridLevel,
  cxGridDBTableView, cxGrid, cxCurrencyEdit, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  cxMemo, cxGridCustomTableView, cxGridTableView, cxGridCustomView,
  dxGDIPlusClasses, Vcl.Imaging.jpeg, JvBaseEdits, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvCombobox, JvExMask, JvToolEdit,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCheckBox,
  Vcl.Menus, System.ImageList, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, UClassEndereco,
  UDMEndereco, UManEndereco, UClassTransportador, UDMTransportador, cxCalc, ACBrCEP, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxSkinWXI, dxUIAClasses, dxBarBuiltInMenu, cxPC;

type
  TFrmManClienteLocacao = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit;
    dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtCLI_IE_RG: TcxDBTextEdit;
    dbedtCLI_ID: TcxDBTextEdit;
    Label6: TLabel;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    dbedtCLI_TELEFONE: TcxDBTextEdit;
    dbedtCLI_FAX: TcxDBTextEdit;
    dbedtCLI_CELULAR: TcxDBTextEdit;
    dbedtCLI_EMAIL: TcxDBTextEdit;
    dbedtCLI_CONTATO: TcxDBTextEdit;
    Label21: TLabel;
    dbedtCLI_DT_CADASTRO: TJvDBDateEdit;
    dbcbbCLI_STATUS: TJvDBComboBox;
    dbedtCLI_DT_NASCIMENTO: TJvDBDateEdit;
    Label22: TLabel;
    dbcbbCLI_TIPO_PESSOA: TJvDBComboBox;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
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
    btnConsultarCNPJCPF: TSpeedButton;
    tsLocacoes: TTabSheet;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    tsContatos: TTabSheet;
    pnlContato: TPanel;
    pnlControlesItens: TPanel;
    btnIncluirContato: TBitBtn;
    btnAlterarContato: TBitBtn;
    btnExcluirContato: TBitBtn;
    btnVisualizarContato: TBitBtn;
    cxGrid1: TcxGrid;
    cxGridDBTableView5: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1CON_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CON_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CON_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CON_CARGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CON_CPF: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    grp3: TGroupBox;
    dbmmoCLI_OBSERVACAO: TcxDBMemo;
    ilFinanceiro: TImageList;
    pmOpcoes: TPopupMenu;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    ilImagem: TImageList;
    tsProdutosVendidos: TTabSheet;
    Panel5: TPanel;
    Panel7: TPanel;
    cxgrdProdutosVendidos: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBTableView6: TcxGridDBTableView;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridLevel7: TcxGridLevel;
    cxGridDBTableView4PEVI_PRODUTO: TcxGridDBColumn;
    cxGridDBTableView4PRD_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView4PEVI_QUANTIDADE: TcxGridDBColumn;
    cxGridDBTableView4PEVI_VALOR_TOTAL: TcxGridDBColumn;
    GroupBox2: TGroupBox;
    dbmmoCLI_MENSAGEM_ALERTA: TcxDBMemo;
    dbmskCLI_CNPJ_CPF: TcxDBMaskEdit;
    pgcEndereco: TPageControl;
    tsEndereco: TTabSheet;
    pnlEndereco: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    dbedtCLI_COMPLEMENTO: TcxDBTextEdit;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    dbmskCLI_CEP: TcxDBMaskEdit;
    edtUF: TcxTextEdit;
    edtCodMunicipio: TcxTextEdit;
    tsLocalEntrega: TTabSheet;
    pnlLocalEntrega: TPanel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label40: TLabel;
    Label52: TLabel;
    btnIncluirEnderecoEntrega: TSpeedButton;
    btnalterarEndereco: TSpeedButton;
    Label31: TLabel;
    dbedtCLI_ENDERECO_ENTREGA: TJvDBComboEdit;
    edtEntEndereco: TcxTextEdit;
    edtEntNumero: TcxTextEdit;
    edtEntCompl: TcxTextEdit;
    edtEntBairro: TcxTextEdit;
    edtEntCidade: TcxTextEdit;
    edtEntUF: TcxTextEdit;
    edtEntCodMunicipio: TcxTextEdit;
    edtEntCEP: TcxTextEdit;
    edtEntCNPJ: TcxTextEdit;
    tsLocalCobranca: TTabSheet;
    pnlLocalCobranca: TPanel;
    Label39: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    btnIncluirEndCob: TSpeedButton;
    btnAlterarEnderecoCob: TSpeedButton;
    Label48: TLabel;
    dbedtCLI_ENDERECO_COBRANCA: TJvDBComboEdit;
    edtCobEndereco: TcxTextEdit;
    edtCobNumero: TcxTextEdit;
    edtCobComplemento: TcxTextEdit;
    edtCobBairro: TcxTextEdit;
    edtCobCidade: TcxTextEdit;
    edtCobUF: TcxTextEdit;
    edtCobCodMunicipio: TcxTextEdit;
    edtCobCEP: TcxTextEdit;
    edtCobCNPJ: TcxTextEdit;
    dbcbbCLI_CIDADE: TcxDBLookupComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbCLI_CIDADEExit(Sender: TObject);
    procedure dbedtCLI_CNPJ_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_RSOCIAL_NOMEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_FANTASIA_APELIDOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCLI_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConsultarCNPJCPFClick(Sender: TObject);
    procedure btnIncluirContatoClick(Sender: TObject);
    procedure btnVisualizarContatoClick(Sender: TObject);
    procedure btnAlterarContatoClick(Sender: TObject);
    procedure btnExcluirContatoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtCLI_LIMITE_CREDITOExit(Sender: TObject);
    procedure dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
    procedure dbedtCLI_ENDERECO_ENTREGAExit(Sender: TObject);
    procedure dbedtCLI_ENDERECO_COBRANCAExit(Sender: TObject);
    procedure dbedtCLI_ENDERECO_ENTREGAButtonClick(Sender: TObject);
    procedure dbedtCLI_ENDERECO_COBRANCAButtonClick(Sender: TObject);
    procedure btnIncluirEnderecoEntregaClick(Sender: TObject);
    procedure btnalterarEnderecoClick(Sender: TObject);
    procedure btnIncluirEndCobClick(Sender: TObject);
    procedure btnAlterarEnderecoCobClick(Sender: TObject);
    procedure btnImpirmirClick(Sender: TObject);
    procedure dbmskCLI_CNPJ_CPFExit(Sender: TObject);
    procedure dbmskCLI_CEPExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pCodigoCidade: string = ''): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
    procedure CarregarDadosLocalEntrega;
    procedure CarregarDadosLocalCobranca;
    function PodeImprimir(): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManClienteLocacao: TFrmManClienteLocacao;
  vStatusForma, vAcaoLicitacao, vAcaoPeca: String;
  vPerAnterior, vVlrAnterior: Currency;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente, UClassCidade,
  UDMAuditoria, UClassAuditoria, UManConsultaCNPJ,
  UManConsultaCPF, UManContato,
  UClassContato, UntPesquisar, UClassFormaPagto, UClassVendedor,
  UDMCliente, UDMVendedor, UManLiberacaoSenha,
  UClassTabelaPreco, UDMTabelaPreco, UClassClienteGrupo, UDMClienteGrupo,
  UDMRegiao, UClassRegiao, UManRegiao,
  UManProdPrecoLicitacao, UDMCidade, UManAlterarPrecoTabelaCliente,
  UDMClienteRede, UClassClienteRede, UClassExportaClienteTXT, UManBorderoRecebimento,
  UManImpressorasSistema, UClassBorderoRecebimento, UClassUsuario, UDMUsuario, UClassPedidoVenda, UDMFormaPagto,
  UClassPlanoContas, UDMPlanoContas, UDMBorderoRecebimento, UDMBase;

{ TFrmManClienteLocacao }

procedure TFrmManClienteLocacao.AjustarControlesTela;
begin
  tsProdutosVendidos.TabVisible := False;

  pnlDados.Enabled := True;

  if (Acao <> 'R') then
  pgcManutencao.ActivePage := tsDadosPrincipais;

  //pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  grpCliente.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlEndereco.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlLocalEntrega.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlLocalCobranca.Enabled := (Acao = 'I') or (Acao = 'A');
  grpContato.Enabled := (Acao = 'I') or (Acao = 'A');
  dbmmoCLI_OBSERVACAO.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));
  dbmmoCLI_MENSAGEM_ALERTA.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));

  CarregarDadosCidade();
  CarregarDadosLocalEntrega;
  CarregarDadosLocalCobranca;

  btnIncluirContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirContato.Enabled := (Acao = 'I') or (Acao = 'A');

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  // Habilitar aba contatos
  tsContatos.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Contato').pNomeAcao <> EmptyStr;

  pgcEndereco.ActivePage := tsEndereco;

  // vamos habilitar ou não o campo de Status do Cliente mediante a configuração do Usuário  // Jorginho
  dbcbbCLI_STATUS.Enabled := (DMCliente.fdqryLISTA_PERMISSAO_USUUSU_CLIENTE_STATUS.AsString <> 'S');

  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManClienteLocacao.btnAlterarContatoClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMCliente.fdqryLISTA_CONTATOCON_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMCliente.fdqryLISTA_CONTATOCON_CLIENTE.AsInteger;
    ParametroAbertura.pInteger03 := 0;
    FrmManContato := TFrmManContato.Create(Self, 'A', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  UClassCidade.AbrirQueryLista;
  DMCliente.fdqryLISTA_CONTATO.Refresh;
end;

procedure TFrmManClienteLocacao.btnalterarEnderecoClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger > 0))then
    Exit;
  vAberturaEnd.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'A', vAberturaEnd);
    if (FrmManEndereco.ShowModal = mrOk) then
      CarregarDadosLocalEntrega;
  finally
    FrmManEndereco.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_ENDERECO_ENTREGA.SetFocus;
  end;
end;

procedure TFrmManClienteLocacao.btnAlterarEnderecoCobClick(Sender: TObject);
var
  vAberturaCob: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger > 0))then
    Exit;
  vAberturaCob.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'A', vAberturaCob);
    if (FrmManEndereco.ShowModal = mrOk) then
      CarregarDadosLocalCobranca;
  finally
    FrmManEndereco.Release;
    UClassCidade.AbrirQueryLista;
    dbedtCLI_ENDERECO_COBRANCA.SetFocus;
  end;
end;

procedure TFrmManClienteLocacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCliente.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLocacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaCliente = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os clientes de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString <> 'I') and (not(ValidarCampos(mensagem, edtUF.Text)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if (Acao = 'A') and (DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString <> EmptyStr) then
        Application.MessageBox(PWideChar(DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString), 'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);

    UClassCliente.FinalizarCadastro('CON', Acao);

    podeFechar := True;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLocacao.btnConsultarCNPJCPFClick(Sender: TObject);
Var
  vCidade: TCidade;
begin
  inherited;

  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
  begin
    // Consultar CNPJ
    try
      FrmManConsultaCNPJ := TFrmManConsultaCNPJ.Create(Self, 'IMP', ParametroAbertura);
      FrmManConsultaCNPJ.medtCNPJ.Text := TGlobal.GetInstance.RemoveMascara(Trim(dbmskCLI_CNPJ_CPF.Text));

      if (FrmManConsultaCNPJ.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString         := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CNPJ);
        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString     := FrmManConsultaCNPJ.ACBrConsultaCNPJ.RazaoSocial;
        DMCliente.fdqryTB_CLIENTECLI_DT_NASCIMENTO.AsDateTime  := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Abertura;
        DMCliente.fdqryTB_CLIENTECLI_FANTASIA_APELIDO.AsString := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Fantasia;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Endereco;
        DMCliente.fdqryTB_CLIENTECLI_NUMERO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Numero;
        DMCliente.fdqryTB_CLIENTECLI_COMPLEMENTO.AsString      := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Complemento;
        DMCliente.fdqryTB_CLIENTECLI_BAIRRO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Bairro;
        DMCliente.fdqryTB_CLIENTECLI_CEP.AsString              := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CEP);

        vCidade := UClassCidade.RetornarDadosCidade(0,
                                                    '',
                                                    FrmManConsultaCNPJ.ACBrConsultaCNPJ.Cidade,
                                                    FrmManConsultaCNPJ.ACBrConsultaCNPJ.UF);
        try
           if (vCidade.CidId > 0) then
           begin
             DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger := vCidade.CidId;
             dbcbbCLI_CIDADEExit(Sender);
           end;
        finally
          vCidade.Free;
        end;

        DMCliente.fdqryTB_CLIENTECLI_EMAIL.AsString            := FrmManConsultaCNPJ.ACBrConsultaCNPJ.EndEletronico;
        DMCliente.fdqryTB_CLIENTECLI_TELEFONE.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Telefone;
        DMCliente.fdqryTB_CLIENTECLI_IE_RG.AsString            := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.InscricaoEstadual);
      end;
    finally
      FrmManConsultaCNPJ.Release;

    end;
  end;
end;

procedure TFrmManClienteLocacao.btnExcluirContatoClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMCliente.fdqryLISTA_CONTATOCON_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pInteger03 := 0;
    FrmManContato := TFrmManContato.Create(Self, 'E', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  UClassCidade.AbrirQueryLista;
  DMCliente.fdqryLISTA_CONTATO.Refresh;
end;

procedure TFrmManClienteLocacao.btnImpirmirClick(Sender: TObject);
begin
  inherited;
  try
    DMCliente.frxREL_PROD_LICITACAO.variables['vDescFiltros']     := QuotedStr('Cliente: ' + DMCliente.fdqryLISTA_CLIENTECLI_RSOCIAL_NOME.AsString);
    DMCliente.frxREL_PROD_LICITACAO.variables['vNomeEmpresa']     := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                                     TGlobal.GetInstance.EmpEndereco + sLineBreak +
                                                                     TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                     '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                     '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone);
    DMCliente.frxREL_PROD_LICITACAO.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManClienteLocacao.btnIncluirContatoClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  vAberturaCliente.pInteger02 := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
  vAberturaCliente.pInteger03 := 0;
  try
    FrmManContato := TFrmManContato.Create(Self, 'I', vAberturaCliente);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  DMCliente.fdqryLISTA_CONTATO.Refresh;
  UClassContato.AbrirQueryLookup;
  UClassCidade.AbrirQueryLista;
end;

procedure TFrmManClienteLocacao.btnIncluirEndCobClick(Sender: TObject);
var
  vAberturaCob: TParametro;
begin
  inherited;
  vAberturaCob.pInteger01 := 0;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'I', vAberturaCob);
    if (FrmManEndereco.ShowModal = mrOk) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger := FrmManEndereco.vIDEndereco;
      CarregarDadosLocalCobranca;
    end;
  finally
    FrmManEndereco.Release;
    UClassCidade.AbrirQueryLista;
  end;
end;

procedure TFrmManClienteLocacao.btnIncluirEnderecoEntregaClick(Sender: TObject);
var
  vAberturaEnd: TParametro;
begin
  inherited;
  vAberturaEnd.pInteger01 := 0;
  try
    FrmManEndereco := TFrmManEndereco.Create(Self, 'I', vAberturaEnd);
    if (FrmManEndereco.ShowModal = mrOk) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger := FrmManEndereco.vIDEndereco;
      CarregarDadosLocalEntrega;
    end;
  finally
    FrmManEndereco.Release;
    UClassCidade.AbrirQueryLista;
  end;
end;

procedure TFrmManClienteLocacao.btnVisualizarContatoClick(Sender: TObject);
begin
  inherited;
  try
    if (DMCliente.fdqryLISTA_CONTATO.RecordCount = 0) then
      Exit;
    ParametroAbertura.pInteger01 := DMCliente.fdqryLISTA_CONTATOCON_ID.AsInteger;
    FrmManContato := TFrmManContato.Create(Self, 'V', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  DMCliente.fdqryLISTA_CONTATO.Refresh;
end;

procedure TFrmManClienteLocacao.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  edtUF.Clear;
  edtCodMunicipio.Clear;
  if (not (DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger > 0)) then
    exit;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger, EmptyStr);
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      dbcbbCLI_CIDADE.SetFocus;
    end;

    edtUF.Text := vCidade.CidUF;
    edtCodMunicipio.Text := vCidade.CidCodMunicipio;

    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_CEP.AsString = EmptyStr)then
      DMCliente.fdqryTB_CLIENTECLI_CEP.AsString     := vCidade.CidCep;
    // Busca Regiao da cidade se estiver Incluindo ou alterando e Regiao estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger = 0) and (vCidade.CidRegiao > 0) then
      DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger := vCidade.CidRegiao;
  finally
    FreeAndNil(vCidade);
  end;
end;

procedure TFrmManClienteLocacao.CarregarDadosLocalCobranca;
var
  vEndereco: TEndereco;
begin
  edtCobEndereco.Clear;
  edtCobNumero.Clear;
  edtCobComplemento.Clear;
  edtCobBairro.Clear;
  edtCobCidade.Clear;
  edtCobUF.Clear;
  edtCobCodMunicipio.Clear;
  edtCobCEP.Clear;
  edtCobCNPJ.Clear;

  if not(DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger > 0) then
    Exit;
  vEndereco := UClassEndereco.RetornarDadosEndereco(DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vEndereco.EndId = 0) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        pgcEndereco.ActivePage := tsLocalCobranca;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.Clear;
        dbedtCLI_ENDERECO_COBRANCA.SetFocus;
        raise Exception.Create('Região informada não Existe');
      end;
    end;
    edtCobEndereco.Text     := vEndereco.EndEndereco;
    edtCobNumero.Text       := vEndereco.EndNumero;
    edtCobComplemento.Text  := vEndereco.EndComplemento;
    edtCobBairro.Text       := vEndereco.EndBairro;
    edtCobCidade.Text       := vEndereco.EndCidade.CidNome;
    edtCobUF.Text           := vEndereco.EndCidade.CidUF;
    edtCobCodMunicipio.Text := vEndereco.EndCidade.CidCodMunicipio;
    edtCobCEP.Text          := vEndereco.EndCep;
    edtCobCNPJ.Text         := vEndereco.EndCNPJ;
  finally
    FreeAndNil(vEndereco);
  end;
end;

procedure TFrmManClienteLocacao.CarregarDadosLocalEntrega;
var
  vEndereco: TEndereco;
begin
  edtEntEndereco.Clear;
  edtEntNumero.Clear;
  edtEntCompl.Clear;
  edtEntBairro.Clear;
  edtEntCidade.Clear;
  edtEntUF.Clear;
  edtEntCodMunicipio.Clear;
  edtEntCEP.Clear;
  edtEntCNPJ.Clear;

  if not(DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger > 0) then
    Exit;
  vEndereco := UClassEndereco.RetornarDadosEndereco(DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vEndereco.EndId = 0) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        pgcEndereco.ActivePage := tsLocalEntrega;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.Clear;
        dbedtCLI_ENDERECO_ENTREGA.SetFocus;
        raise Exception.Create('Região informada não Existe');
      end;
    end;
    edtEntEndereco.Text     := vEndereco.EndEndereco;
    edtEntNumero.Text       := vEndereco.EndNumero;
    edtEntCompl.Text        := vEndereco.EndComplemento;
    edtEntBairro.Text       := vEndereco.EndBairro;
    edtEntCidade.Text       := vEndereco.EndCidade.CidNome;
    edtEntUF.Text           := vEndereco.EndCidade.CidUF;
    edtEntCodMunicipio.Text := vEndereco.EndCidade.CidCodMunicipio;
    edtEntCEP.Text          := vEndereco.EndCep;
    edtEntCNPJ.Text         := vEndereco.EndCNPJ;
  finally
    FreeAndNil(vEndereco);
  end;
end;

procedure TFrmManClienteLocacao.dbcbbCLI_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLocacao.dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManClienteLocacao.dbedtCLI_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbedtCLI_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbedtCLI_CNPJ_CPFKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbedtCLI_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbedtCLI_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbedtCLI_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbedtCLI_ENDERECO_COBRANCAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassEndereco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Endereço Cobrança';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_COBRANCA.AsInteger := DMEndereco.fdqryPESQUISA_ENDERECOEND_ID.AsInteger;
        CarregarDadosLocalCobranca;
        dbedtCLI_ENDERECO_COBRANCA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassEndereco.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLocacao.dbedtCLI_ENDERECO_COBRANCAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLocalCobranca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLocacao.dbedtCLI_ENDERECO_ENTREGAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassEndereco.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Endereço';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO_ENTREGA.AsInteger := DMEndereco.fdqryPESQUISA_ENDERECOEND_ID.AsInteger;
        CarregarDadosLocalEntrega;
        dbedtCLI_ENDERECO_ENTREGA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassEndereco.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLocacao.dbedtCLI_ENDERECO_ENTREGAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLocalEntrega;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLocacao.dbedtCLI_FANTASIA_APELIDOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbedtCLI_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbedtCLI_RSOCIAL_NOMEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManClienteLocacao.dbmskCLI_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString    := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False)));
        DMCliente.fdqryTB_CLIENTECLI_COMPLEMENTO.AsString := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False)));

        DMCliente.fdqryTB_CLIENTECLI_BAIRRO.AsString      := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False)));

        pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
        pEstado := DMBase.ACBrCEP.Enderecos[i].UF;

        if (pCidade = 'Diamante-Ubá') then
          pCidade := 'DIAMANTE';

        if (pCidade = EmptyStr) then
        begin
          pCidade := 'UBA';
          pEstado := 'MG';
        end;

        pCidade := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False)));

        //Procuro estado
        if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
        begin
          if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
          begin
            DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TFrmManClienteLocacao.dbmskCLI_CNPJ_CPFExit(Sender: TObject);
begin
  inherited;
  if (Trim(DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString) <> EmptyStr) then
  begin
    if UClassCliente.ExisteCNPJCPF(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger, DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString) then
    begin
      MessageDlg(TGlobal.GetInstance.iif(DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ', mtWarning, [mbOk], 0);
      dbmskCLI_CNPJ_CPF.SetFocus;
    end;

    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    begin
      if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
      begin
        MessageDlg(mensagem, mtWarning, [mbOk], 0);
        dbmskCLI_CNPJ_CPF.SetFocus;
      end;
    end
    else
    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
    begin
      if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
      begin
        MessageDlg(mensagem, mtWarning, [mbOk], 0);
        dbmskCLI_CNPJ_CPF.SetFocus;
      end;
    end
  end;
end;

procedure TFrmManClienteLocacao.dbedtCLI_LIMITE_CREDITOExit(Sender: TObject);
begin
  inherited;
  if (Acao = 'A') then
  begin
    DMCliente.fdqryTB_CLIENTE.Refresh;
    DMCliente.fdqryTB_CLIENTE.Edit;
  end;
end;

procedure TFrmManClienteLocacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;

  UClassCliente.FecharQueryPermissaoUsuario();
  DMCliente.fdqryCLIENTE_CONFIG.Close;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
end;

procedure TFrmManClienteLocacao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsDadosPrincipais') then
  begin
    if (Key = VK_F3) and (btnConsultarCNPJCPF.Enabled)then
      btnConsultarCNPJCPF.Click;
  end;

  if (pgcManutencao.ActivePage.Name = 'tsContatos') then
  begin
    if (Key = VK_F2) and (btnIncluirContato.Enabled) then
      btnIncluirContato.Click
    else
    if (Key = VK_F3) and (btnAlterarContato.Enabled)then
      btnAlterarContato.Click
    else
    if (Key = VK_F4) and (btnVisualizarContato.Enabled) then
      btnVisualizarContato.Click
    else
    if (Key = VK_F10) and (btnExcluirContato.Enabled) then
      btnExcluirContato.Click;
  end;
end;

procedure TFrmManClienteLocacao.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Cliente';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CLIENTE', 'cli_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;

  try
    UClassCliente.IniciarCadastro(Acao, ParametroAbertura);

    AjustarControlesTela();

    if  (Acao = 'A') and (DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString <> EmptyStr) then
      Application.MessageBox(PWideChar(DMCliente.fdqryTB_CLIENTECLI_MENSAGEM_ALERTA.AsString),
                             'Mensagem de Alerta do Cliente', mb_iconinformation + mb_ok);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbCLI_TIPO_PESSOA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManClienteLocacao.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CLIENTE', DMCliente.fdqryTB_CLIENTECLI_ID.AsString, DMCliente.fdtrnsCliente);
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsContatos') then
  begin
    // Abrir Query Contatos
    UClassCliente.AbrirQueryContato(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsProdutosVendidos') then
  begin
    // Abrir Query Contatos
    //UClassCliente.AbrirQueryProdutosVendidos(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
  end;
end;

function TFrmManClienteLocacao.ValidarCampos(var mensagem: string; pCodigoCidade: string = ''): Boolean;
begin
  if not(DMCliente.fdqryCLIENTE_CONFIGCLIC_VALIDAR_CAMPOS.AsString = 'N') then
  begin
    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') or (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
    begin
      if UClassCliente.ExisteCNPJCPF(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger, DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString) then
      begin
        mensagem := TGlobal.GetInstance.iif(DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ';
        pgcManutencao.ActivePage := tsDadosPrincipais;
        DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.Clear;
        dbmskCLI_CNPJ_CPF.SetFocus;
        Result := False;
        Exit;
      end;
    end;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL / NOME', dbedtCLI_RSOCIAL_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCLI_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;


  if (TGlobal.GetInstance.EmpTipoEmpresa <> 'H') then
  begin
    // Validar CNPJ
    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    begin
      if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.Clear;
        dbmskCLI_CNPJ_CPF.SetFocus;
         Result := False;
        Exit;
      end;

      // Validar IE
      if  not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',edtUF.Text , DMCliente.fdqryTB_CLIENTECLI_IE_RG.AsString)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtCLI_IE_RG.SetFocus;
        Result := false;
       Exit;
      end;
    end
    else
    if not(DMCliente.fdqryCLIENTE_CONFIGCLIC_VALIDAR_CAMPOS.AsString = 'N') then
    begin

      if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
      begin
        if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString)) then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.Clear;
          dbmskCLI_CNPJ_CPF.SetFocus;
           Result := False;
          Exit;
        end;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtCLI_ENDERECO.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtCLI_ENDERECO.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtCLI_NUMERO.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtCLI_NUMERO.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtCLI_BAIRRO.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtCLI_BAIRRO.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbCLI_CIDADE.Text)) then
      begin
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbcbbCLI_CIDADE.SetFocus;
        Result := False;
        Exit;
      end;

      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
      begin
        if pCodigoCidade <> 'EX' then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          dbmskCLI_CEP.SetFocus;
          Result := False;
          Exit;
        end;
      end;
      // Validar Cep
      if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
      begin
        if pCodigoCidade <> 'EX' then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          dbmskCLI_CEP.SetFocus;
          Result := false;
          Exit;
        end;
      end;
    end;
  end;
  Result := True;
end;

function TFrmManClienteLocacao.PodeImprimir(): Boolean;
begin
  Result := False;
  TGlobal.GetInstance.PosPrinterLerImpPadrao;
  if TGlobal.GetInstance.ImpModeloPosPrinter > 0 then
  begin
    if DMCliente.fdqryCLIENTE_CONFIGCLIC_MOSTRAR_IMP.AsString = 'S' then
    begin
      Application.CreateForm(TfrmManImpressorasSistema, frmManImpressorasSistema);
      if (frmManImpressorasSistema.ShowModal = mrOk) then
        Result := True;
    end
    else
      Result := True;
  end
  else
  begin
    //Configuração pos printer
    Application.CreateForm(TfrmManImpressorasSistema, frmManImpressorasSistema);
    if (frmManImpressorasSistema.ShowModal = mrOk) then
      Result := True;
  end;
end;

end.
