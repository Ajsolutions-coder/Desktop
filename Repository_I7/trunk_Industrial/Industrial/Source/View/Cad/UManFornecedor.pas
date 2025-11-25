unit UManFornecedor;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer,
  cxDBLookupComboBox,
  JvDBCombobox, JvDBControls, cxTextEdit,
  cxDBEdit, Data.DB,
  cxGridLevel,
  cxGridDBTableView,
  cxGrid, cxCurrencyEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList, cxMemo,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, dxGDIPlusClasses,
  Vcl.Imaging.jpeg, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, System.ImageList, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinscxPCPainter,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxCheckBox;

type
  TFrmManFornecedor = class(TFrmManPadrao)
    grpFornecedor: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    dbedtFOR_FANTASIA_APELIDO: TcxDBTextEdit;
    dbedtFOR_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtFOR_IE_RG: TcxDBTextEdit;
    dbedtFOR_ID: TcxDBTextEdit;
    dbedtFOR_DT_CADASTRO: TJvDBDateEdit;
    dbcbbFOR_STATUS: TJvDBComboBox;
    dbedtFOR_DT_NASCIMENTO: TJvDBDateEdit;
    dbcbbFOR_TIPO_PESSOA: TJvDBComboBox;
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
    dbedtFOR_ENDERECO: TcxDBTextEdit;
    dbedtFOR_COMPLEMENTO: TcxDBTextEdit;
    dbedtFOR_NUMERO: TcxDBTextEdit;
    dbedtFOR_BAIRRO: TcxDBTextEdit;
    dbcbbFOR_CIDADE: TcxDBLookupComboBox;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    dbedtFOR_TELEFONE: TcxDBTextEdit;
    dbedtFOR_FAX: TcxDBTextEdit;
    dbedtFOR_CELULAR: TcxDBTextEdit;
    dbedtFOR_EMAIL: TcxDBTextEdit;
    dbedtFOR_CONTATO: TcxDBTextEdit;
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
    btnConsultarCNPJCPF: TSpeedButton;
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
    tsFinanceiro: TTabSheet;
    pnlFinanceiro: TPanel;
    pgcFinanceiro: TPageControl;
    tsPagamentosAbertos: TTabSheet;
    pnlPagamentosAbertos: TPanel;
    pnlLegendaRec: TPanel;
    grp2: TGroupBox;
    lbl12: TLabel;
    lbl14: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl18: TLabel;
    img13: TImage;
    img14: TImage;
    img15: TImage;
    img17: TImage;
    img19: TImage;
    img11: TImage;
    lbl28: TLabel;
    pnl1: TPanel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    edtPagAbertoDebito: TcxCurrencyEdit;
    edtPagAbertoJuros: TcxCurrencyEdit;
    edtPagAbertoCredito: TcxCurrencyEdit;
    edtPagAbertoTotal: TcxCurrencyEdit;
    cxgrdPagAbertos: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    tsPagamentosBaixados: TTabSheet;
    pnlPagamentosBaixados: TPanel;
    pnl2: TPanel;
    grp1: TGroupBox;
    lbl23: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    img4: TImage;
    img5: TImage;
    img8: TImage;
    img10: TImage;
    lbl29: TLabel;
    img12: TImage;
    pnl3: TPanel;
    lbl8: TLabel;
    lbl7: TLabel;
    lbl6: TLabel;
    lbl5: TLabel;
    edtPagBaixadoDebito: TcxCurrencyEdit;
    edtPagBaixadoTotal: TcxCurrencyEdit;
    edtPagBaixadoCredito: TcxCurrencyEdit;
    edtPagBaixadoJuros: TcxCurrencyEdit;
    cxgrdPagBaixados: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdlvl2: TcxGridLevel;
    tsChequesEmitidos: TTabSheet;
    pnlChequesEmitidos: TPanel;
    pnl4: TPanel;
    grp4: TGroupBox;
    cxgrdChequesEmitidos: TcxGrid;
    cxgrdbtblvw3: TcxGridDBTableView;
    cxgrdlvl3: TcxGridLevel;
    pnl6: TPanel;
    lbl9: TLabel;
    lbl13: TLabel;
    lbl35: TLabel;
    edtChequeAberto: TcxCurrencyEdit;
    edtChequeCompensado: TcxCurrencyEdit;
    edtChequeCancelado: TcxCurrencyEdit;
    cxgrdbclmncxgrdbtblvw1PAG_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PAG_TIPO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PAG_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PAG_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PAG_TIPO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PAG_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2VALOR_PAGO: TcxGridDBColumn;
    ilFinanceiro: TImageList;
    cxgrdbclmncxgrdbtblvw3CHE_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3CHE_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3CHE_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3CHE_CONTA_BANCARIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3CHE_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3CHE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3CHE_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3CHE_BANCO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw3CHE_BANCO_AGENCIA: TcxGridDBColumn;
    lblAberto: TLabel;
    lbl15: TLabel;
    lbl19: TLabel;
    img6: TImage;
    img9: TImage;
    img16: TImage;
    lbl33: TLabel;
    edtTotalChequeEmitido: TcxCurrencyEdit;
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
    cxgrdbclmnCadastroDBTableView1CON_EMAIL: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    grp3: TGroupBox;
    dbmmoFOR_OBSERVACAO: TcxDBMemo;
    lbl54: TLabel;
    dbcbbFOR_REGIME: TJvDBComboBox;
    GroupBox5: TGroupBox;
    Label75: TLabel;
    Label76: TLabel;
    edtDescPlanoContas: TcxTextEdit;
    dbedtFOR_PLANO_CONTAS: TJvDBComboEdit;
    edtCodPlanoContas: TcxTextEdit;
    btnAlterarConta: TSpeedButton;
    btnIncluirConta: TSpeedButton;
    Label23: TLabel;
    Label24: TLabel;
    dbedtFOR_DOC_EXTERIOR: TcxDBTextEdit;
    dbmskFOR_CNPJ_CPF: TcxDBMaskEdit;
    dbmskFOR_CEP: TcxDBMaskEdit;
    dbchkFOR_CLIENTE: TcxDBCheckBox;
    grp5: TGroupBox;
    dbmmoFOR_MENSAGEM_ALERTA: TcxDBMemo;
    Label25: TLabel;
    Label26: TLabel;
    btnAlterarContaDesp: TSpeedButton;
    btnIncluirContaDesp: TSpeedButton;
    Label27: TLabel;
    edtDescContaDesp: TcxTextEdit;
    dbedtFOR_PLANO_CONTAS_DESP: TJvDBComboEdit;
    edtCodContaDesp: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbFOR_CIDADEExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtFOR_CNPJ_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_RSOCIAL_NOMEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_FANTASIA_APELIDOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnConsultarCNPJCPFClick(Sender: TObject);
    procedure pgcFinanceiroChange(Sender: TObject);
    procedure dbedtFOR_TELEFONEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_FAXKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtFOR_CELULARKeyPress(Sender: TObject; var Key: Char);
    procedure btnVisualizarContatoClick(Sender: TObject);
    procedure btnIncluirContatoClick(Sender: TObject);
    procedure btnAlterarContatoClick(Sender: TObject);
    procedure btnExcluirContatoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtFOR_PLANO_CONTASButtonClick(Sender: TObject);
    procedure dbedtFOR_PLANO_CONTASExit(Sender: TObject);
    procedure btnIncluirContaClick(Sender: TObject);
    procedure btnAlterarContaClick(Sender: TObject);
    procedure dbmskFOR_CNPJ_CPFExit(Sender: TObject);
    procedure dbcbbFOR_TIPO_PESSOAChange(Sender: TObject);
    procedure dbedtFOR_PLANO_CONTAS_DESPExit(Sender: TObject);
    procedure dbedtFOR_PLANO_CONTAS_DESPButtonClick(Sender: TObject);
    procedure btnAlterarContaDespClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure FormatarCampos();
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
    procedure CalcularTotalPagamentosAbertos;
    procedure CalcularTotalPagamentosBaixados;
    procedure CalcularTotalChequesEmitidos;
    procedure CarregarDadosPlanoContas();
    procedure CarregarDadosPlanoContasDesp();
  public
    { Public declarations }
  end;

var
  FrmManFornecedor: TFrmManFornecedor;

implementation

{$R *.dfm}

uses UClassGlobal, UDMFornecedor, UClassFornecedor, UClassCidade,
  UDMAuditoria, UClassAuditoria, UManConsultaCNPJ, UManConsultaCPF, UManContato,
  UClassContato, UClassPlanoContas, UntPesquisar, UDMPlanoContas,
  UManPlanoContas;

{ TFrmManFornecedor }

procedure TFrmManFornecedor.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'J') then
    dbmskFOR_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskFOR_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  CarregarDadosCidade();
  CarregarDadosPlanoContas;
  FormatarCampos();

  btnIncluirContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarContato.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirContato.Enabled := (Acao = 'I') or (Acao = 'A');

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManFornecedor.btnAlterarContaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtFOR_PLANO_CONTAS.SetFocus;
  end;
end;

procedure TFrmManFornecedor.btnAlterarContaDespClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtFOR_PLANO_CONTAS_DESP.SetFocus;
  end;
end;

procedure TFrmManFornecedor.btnAlterarContatoClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMFornecedor.fdqryLISTA_CONTATOCON_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pInteger03 := DMFornecedor.fdqryLISTA_CONTATOCON_FORNECEDOR.AsInteger;

    FrmManContato := TFrmManContato.Create(Self, 'A', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  UClassCidade.AbrirQueryLista;
  DMFornecedor.fdqryLISTA_CONTATO.Refresh;

end;

procedure TFrmManFornecedor.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Fornecedor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFornecedor.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFornecedor.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaFornecedor = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os fornecedores de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Fornecedor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFornecedor.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFornecedor.btnConsultarCNPJCPFClick(Sender: TObject);
begin
  inherited;
  if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'F') then
  begin
    // Consultar CPF
    try
      FrmManConsultaCPF := TFrmManConsultaCPF.Create(Self, 'IMP', ParametroAbertura);
      if (FrmManConsultaCPF.ShowModal = mrOk) then
      begin
        DMFornecedor.fdqryTB_FORNECEDORFOR_RSOCIAL_NOME.AsString := FrmManConsultaCPF.ACBrConsultaCPF.Nome;
        DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCPF.ACBrConsultaCPF.CPF);
        FormatarCampos;
      end;
    finally
      FrmManConsultaCPF.Release;
    end;
  end
  else
  if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'J') then
  begin
    // Consultar CNPJ
    try
      FrmManConsultaCNPJ := TFrmManConsultaCNPJ.Create(Self, 'IMP', ParametroAbertura);
      if (FrmManConsultaCNPJ.ShowModal = mrOk) then
      begin
        DMFornecedor.fdqryTB_FORNECEDORFOR_RSOCIAL_NOME.AsString     := FrmManConsultaCNPJ.ACBrConsultaCNPJ.RazaoSocial;
        DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString         := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CNPJ);
        DMFornecedor.fdqryTB_FORNECEDORFOR_DT_NASCIMENTO.AsDateTime  := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Abertura;
        DMFornecedor.fdqryTB_FORNECEDORFOR_FANTASIA_APELIDO.AsString := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Fantasia;
        DMFornecedor.fdqryTB_FORNECEDORFOR_ENDERECO.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Endereco;
        DMFornecedor.fdqryTB_FORNECEDORFOR_NUMERO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Numero;
        DMFornecedor.fdqryTB_FORNECEDORFOR_COMPLEMENTO.AsString      := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Complemento;
        DMFornecedor.fdqryTB_FORNECEDORFOR_BAIRRO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Bairro;
        DMFornecedor.fdqryTB_FORNECEDORFOR_CEP.AsString              := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CEP);
        FormatarCampos;
      end;
    finally
      FrmManConsultaCNPJ.Release;
    end;
  end;
end;

procedure TFrmManFornecedor.btnExcluirContatoClick(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pInteger01 := DMFornecedor.fdqryLISTA_CONTATOCON_ID.AsInteger;;
    FrmManContato := TFrmManContato.Create(Self, 'E', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  UClassCidade.AbrirQueryLista;
  DMFornecedor.fdqryLISTA_CONTATO.Refresh;

end;

procedure TFrmManFornecedor.btnIncluirContaClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

procedure TFrmManFornecedor.btnIncluirContatoClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  vAberturaCliente.pInteger02 := 0;
  vAberturaCliente.pInteger03 := DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger;
  FrmManContato := TFrmManContato.Create(Self, 'I', vAberturaCliente);
  try
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  DMFornecedor.fdqryLISTA_CONTATO.Refresh;
  UClassContato.AbrirQueryLookup;
  UClassCidade.AbrirQueryLista;
end;

procedure TFrmManFornecedor.btnVisualizarContatoClick(Sender: TObject);
begin
  inherited;

  if (DMFornecedor.fdqryLISTA_CONTATO.RecordCount = 0) then
    exit;
  try
    ParametroAbertura.pInteger01 := DMFornecedor.fdqryLISTA_CONTATOCON_ID.AsInteger;
    FrmManContato := TFrmManContato.Create(Self, 'V', ParametroAbertura);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  DMFornecedor.fdqryLISTA_CONTATO.Refresh;

end;

procedure TFrmManFornecedor.CalcularTotalChequesEmitidos;
var
  registro: TBookmark;
  vChequeAberto, vChequeCompensado, vChequeCancelado, vTotalCheque: Currency;
begin
  vChequeAberto := 0;
  vChequeCompensado := 0;
  vChequeCancelado := 0;
  vTotalCheque := 0;
  // Percorre Recebimentos Baixados e Calcula totais apenas se Query estiver ativa
  if (DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.Active) then
  begin
    registro := DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.GetBookmark;
    DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.DisableControls;
    DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.First;

    while not(DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.Eof) do
    begin
      // Se for CR
      if (DMFornecedor.fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS.AsString = 'AB') then
        vChequeAberto := (vChequeAberto + DMFornecedor.fdqryLISTA_CHEQUE_EMITIDOCHE_VALOR_CHEQUE.AsFloat)
      else // Se For C1
      if (DMFornecedor.fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS.AsString = 'CP') then
        vChequeCompensado := (vChequeCompensado + DMFornecedor.fdqryLISTA_CHEQUE_EMITIDOCHE_VALOR_CHEQUE.AsFloat)
      else // Se For C2
      if (DMFornecedor.fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS.AsString = 'CN') then
        vChequeCancelado := (vChequeCancelado + DMFornecedor.fdqryLISTA_CHEQUE_EMITIDOCHE_VALOR_CHEQUE.AsFloat);

      DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.Next;
    end;
    DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.EnableControls;
    if (Registro <> nil) and (DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.RecordCount > 0) then
    begin
      DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.GotoBookmark(Registro);
      DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.FreeBookmark(Registro);
    end;
    // Total Cheque = (Cheque Aberto + Cheque Compensado)
    vTotalCheque := (vChequeAberto + vChequeCompensado );
  end;
  edtChequeAberto.Value   := vChequeAberto;
  edtChequeCompensado.Value    := vChequeCompensado;
  edtChequeCancelado.Value  := vChequeCancelado;
  edtTotalChequeEmitido.Value    := vTotalCheque;
end;

procedure TFrmManFornecedor.CalcularTotalPagamentosAbertos;
var
  registro: TBookmark;
  vValorDebito, vValorCredito, vValorJuros, vValorTotal: Currency;
begin
  vValorDebito := 0;
  vValorCredito := 0;
  vValorJuros := 0;
  vValorTotal := 0;
  // Percorre Recebimentos Abertos e Calcula totais apenas se Query estiver ativa
  if (DMFornecedor.fdqryLISTA_PAG_ABERTO.Active) then
  begin
    //  Recebimentos Abertos
    registro := DMFornecedor.fdqryLISTA_PAG_ABERTO.GetBookmark;
    DMFornecedor.fdqryLISTA_PAG_ABERTO.DisableControls;
    DMFornecedor.fdqryLISTA_PAG_ABERTO.First;

    while not(DMFornecedor.fdqryLISTA_PAG_ABERTO.Eof) do
    begin
      // Se for Debito
      if (DMFornecedor.fdqryLISTA_PAG_ABERTOPAG_TIPO.AsString = 'DP') then
        vValorDebito := (vValorDebito + DMFornecedor.fdqryLISTA_PAG_ABERTOVALOR_ABERTO.AsFloat)
      else // Se For Juros
      if (DMFornecedor.fdqryLISTA_PAG_ABERTOPAG_TIPO.AsString = 'JR') then
        vValorJuros := (vValorJuros + DMFornecedor.fdqryLISTA_PAG_ABERTOVALOR_ABERTO.AsFloat)
      else // Se For Crédito
      if (DMFornecedor.fdqryLISTA_PAG_ABERTOPAG_TIPO.AsString = 'CR') then
        vValorCredito := (vValorCredito + DMFornecedor.fdqryLISTA_PAG_ABERTOVALOR_ABERTO.AsFloat);

      DMFornecedor.fdqryLISTA_PAG_ABERTO.Next;
    end;
    DMFornecedor.fdqryLISTA_PAG_ABERTO.EnableControls;
    if (Registro <> nil) and (DMFornecedor.fdqryLISTA_PAG_ABERTO.RecordCount > 0) then
    begin
      DMFornecedor.fdqryLISTA_PAG_ABERTO.GotoBookmark(Registro);
      DMFornecedor.fdqryLISTA_PAG_ABERTO.FreeBookmark(Registro);
    end;

    // Total Recebido = (Debito + Juros - Crédito)
    vValorTotal := (vValorDebito + vValorJuros - vValorCredito);
  end;
  edtPagAbertoDebito.Value   := vValorDebito;
  edtPagAbertoJuros.Value    := vValorJuros;
  edtPagAbertoCredito.Value  := vValorCredito;
  edtPagAbertoTotal.Value    := vValorTotal;
end;

procedure TFrmManFornecedor.CalcularTotalPagamentosBaixados;
var
  registro: TBookmark;
  vValorDebito, vValorCredito, vValorJuros, vValorTotal: Currency;
begin
  vValorDebito := 0;
  vValorCredito := 0;
  vValorJuros := 0;
  vValorTotal := 0;
  // Percorre Recebimentos Baixados e Calcula totais apenas se Query estiver ativa
  if (DMFornecedor.fdqryLISTA_PAG_BAIXADO.Active) then
  begin
    registro := DMFornecedor.fdqryLISTA_PAG_BAIXADO.GetBookmark;
    DMFornecedor.fdqryLISTA_PAG_BAIXADO.DisableControls;
    DMFornecedor.fdqryLISTA_PAG_BAIXADO.First;

    while not(DMFornecedor.fdqryLISTA_PAG_BAIXADO.Eof) do
    begin
      // Se for Debito
      if (DMFornecedor.fdqryLISTA_PAG_BAIXADOPAG_TIPO.AsString = 'DP') then
        vValorDebito := (vValorDebito + DMFornecedor.fdqryLISTA_PAG_BAIXADOVALOR_PAGO.AsFloat)
      else // Se For Juros
      if (DMFornecedor.fdqryLISTA_PAG_BAIXADOPAG_TIPO.AsString = 'JR') then
        vValorJuros := (vValorJuros + DMFornecedor.fdqryLISTA_PAG_BAIXADOVALOR_PAGO.AsFloat)
      else // Se For Crédito
      if (DMFornecedor.fdqryLISTA_PAG_BAIXADOPAG_TIPO.AsString = 'CR') then
        vValorCredito := (vValorCredito + DMFornecedor.fdqryLISTA_PAG_BAIXADOVALOR_PAGO.AsFloat);

      DMFornecedor.fdqryLISTA_PAG_BAIXADO.Next;
    end;
    DMFornecedor.fdqryLISTA_PAG_BAIXADO.EnableControls;
    if (Registro <> nil) and (DMFornecedor.fdqryLISTA_PAG_BAIXADO.RecordCount > 0) then
    begin
      DMFornecedor.fdqryLISTA_PAG_BAIXADO.GotoBookmark(Registro);
      DMFornecedor.fdqryLISTA_PAG_BAIXADO.FreeBookmark(Registro);
    end;

    // Total Recebido = (Debito + Juros )  // Valor de Crédito não entra na conta dos baixados
    vValorTotal := (vValorDebito + vValorJuros );
  end;
  edtPagBaixadoDebito.Value   := vValorDebito;
  edtPagBaixadoJuros.Value    := vValorJuros;
  edtPagBaixadoCredito.Value  := vValorCredito;
  edtPagBaixadoTotal.Value    := vValorTotal;
end;

procedure TFrmManFornecedor.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMFornecedor.fdqryTB_FORNECEDORFOR_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMFornecedor.fdqryTB_FORNECEDORFOR_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      // Não é do Brasil
      if (StrToIntDef(vCidade.CidPais.PaiCodigo, 0) <> 1058) then
        DMFornecedor.fdqryTB_FORNECEDORFOR_EXTERIOR.AsString := 'S'
      else
        DMFornecedor.fdqryTB_FORNECEDORFOR_EXTERIOR.AsString := 'N';

      if (DMFornecedor.fdqryTB_FORNECEDORFOR_CEP.AsString = EmptyStr)then
        DMFornecedor.fdqryTB_FORNECEDORFOR_CEP.AsString := vCidade.CidCep;

      // se Não encontrar CIDADE para o ID informado
      if (vCidade.CidId = 0) then
      begin
        MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
        DMFornecedor.fdqryTB_FORNECEDORFOR_CIDADE.Clear;
        dbcbbFOR_CIDADE.SetFocus;
      end;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManFornecedor.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodPlanoContas.Clear;
  edtDescPlanoContas.Clear;
  if not(DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.Clear;
        dbedtFOR_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.Clear;
        dbedtFOR_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTipoConta <> 'P') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado deve ser do tipo PASSIVO, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.Clear;
        dbedtFOR_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
    end;
    edtCodPlanoContas.Text  := vPlanoContas.pCodigo;
    edtDescPlanoContas.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManFornecedor.CarregarDadosPlanoContasDesp;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDesp.Clear;
  edtDescContaDesp.Clear;
  if not(DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.Clear;
        dbedtFOR_PLANO_CONTAS_DESP.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.Clear;
        dbedtFOR_PLANO_CONTAS_DESP.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTipoConta <> 'D') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado deve ser do tipo DESPESAS, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.Clear;
        dbedtFOR_PLANO_CONTAS_DESP.SetFocus;
        Exit;
      end;
      DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDesp.Text  := vPlanoContas.pCodigo;
    edtDescContaDesp.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;

end;

procedure TFrmManFornecedor.dbcbbFOR_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFornecedor.dbcbbFOR_TIPO_PESSOAChange(Sender: TObject);
begin
  inherited;
  if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'J') then
    dbmskFOR_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskFOR_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManFornecedor.dbedtFOR_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_CELULARKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  If not(key in['0'..'9',#8,'-','(',')']) then
    key:=#0;
  //Campo Celular Somente Números, - e Parenteses.
end;

procedure TFrmManFornecedor.dbedtFOR_CEPKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_CNPJ_CPFKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_FANTASIA_APELIDOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_FAXKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  If not(key in['0'..'9',#8,'-','(',')']) then
    key:=#0;
  //Campo Fax Somente Números, - e Parenteses.
end;

procedure TFrmManFornecedor.dbedtFOR_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_PLANO_CONTASButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('P', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContas;
      dbedtFOR_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManFornecedor.dbedtFOR_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFornecedor.dbedtFOR_PLANO_CONTAS_DESPButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('D', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFornecedor.fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContasDesp;
      dbedtFOR_PLANO_CONTAS_DESP.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManFornecedor.dbedtFOR_PLANO_CONTAS_DESPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContasDesp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFornecedor.dbedtFOR_RSOCIAL_NOMEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManFornecedor.dbedtFOR_TELEFONEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  //Campo Telefone Somente Números, - e Parenteses.
  If not(key in['0'..'9',#8,'-','(',')']) then
    key:=#0;
end;

procedure TFrmManFornecedor.dbmskFOR_CNPJ_CPFExit(Sender: TObject);
var
  vFor: Integer;
begin
  inherited;
  try
    if (DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString <> EmptyStr) then
    begin
      vFor := UClassFornecedor.ExisteCNPJCPF(DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger,
                                             DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString);
      if (vFor > 0) then
      begin
        DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.Clear;
        raise Exception.Create('CNPJ do Fornecedor já existe com código: ' + IntToStr(vFor));
      end;

      if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'J') then
      begin
        if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString)) then
        begin
          MessageDlg(mensagem, mtWarning, [mbOk], 0);
          dbmskFOR_CNPJ_CPF.SetFocus;
        end;
      end
      else
      if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'F') then
      begin
        if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString)) then
        begin
          MessageDlg(mensagem, mtWarning, [mbOk], 0);
          dbmskFOR_CNPJ_CPF.SetFocus;
        end;
      end
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdqryTB_FORNECEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFornecedor.FormatarCampos;
begin
//  if (dbedtFOR_CNPJ_CPF.Text <> EmptyStr) then
//  begin
//    if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'F') then
//      dbedtFOR_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CPF', dbedtFOR_CNPJ_CPF.Text)
//    else
//    if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'J') then
//      dbedtFOR_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CNPJ', dbedtFOR_CNPJ_CPF.Text);
//  end;
//  if (dbedtFOR_CEP.Text <> EmptyStr) then
//  begin
//    dbedtFOR_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtFOR_CEP.Text);
//  end;
end;

procedure TFrmManFornecedor.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManFornecedor.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsContatos) then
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

procedure TFrmManFornecedor.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Fornecedor';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_FORNECEDOR', 'for_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdtrnsFornecedor), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
  try
    UClassFornecedor.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger;
    AjustarControlesTela();
    if  (Acao = 'A') and (DMFornecedor.fdqryTB_FORNECEDORFOR_MENSAGEM_ALERTA.AsString <> EmptyStr) then
      Application.MessageBox(PWideChar(DMFornecedor.fdqryTB_FORNECEDORFOR_MENSAGEM_ALERTA.AsString), 'Mensagem de Alerta do Fornecedor', mb_iconinformation + mb_ok);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbFOR_TIPO_PESSOA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFornecedor.fdtrnsFornecedor), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFornecedor.pgcFinanceiroChange(Sender: TObject);
begin
  inherited;
  // se acessar a Aba de Recebimentos Baixados e Query ainda não estiver aberta abre a query
  if (pgcFinanceiro.ActivePage = tsPagamentosBaixados) and not(DMFornecedor.fdqryLISTA_PAG_BAIXADO.Active) then
  begin
    UClassFornecedor.AbrirQueryPagamentosBaixados(DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger);
    CalcularTotalPagamentosBaixados;
  end
  else
  if (pgcFinanceiro.ActivePage = tsChequesEmitidos) and not(DMFornecedor.fdqryLISTA_CHEQUE_EMITIDO.Active) then
  begin
    UClassFornecedor.AbrirQueryCheques(DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger);
    CalcularTotalChequesEmitidos;
  end;
end;

procedure TFrmManFornecedor.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_FORNECEDOR', DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsString, DMFornecedor.fdtrnsFornecedor, False);
  end
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    pgcFinanceiro.ActivePage := tsPagamentosAbertos;
    // Abrir Query Recebimentos Abertos
    UClassFornecedor.AbrirQueryPagamentosAbertos(DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger);
    CalcularTotalPagamentosAbertos;
  end
  else
  if (pgcManutencao.ActivePage = tsContatos) then
  begin
    // Abrir Query Contatos
    UClassFornecedor.AbrirQueryContato(DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger);
  end;
end;

function TFrmManFornecedor.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'J') or (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'F') then
  begin
    if (Trim(DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString) <> EmptyStr) and (UClassFornecedor.ExisteCNPJCPF(DMFornecedor.fdqryTB_FORNECEDORFOR_ID.AsInteger, DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString) > 0)  then
    begin
      mensagem := TGlobal.GetInstance.iif(DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.Clear;
      dbmskFOR_CNPJ_CPF.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL', dbedtFOR_RSOCIAL_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFOR_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;

  // Se for do Exterior não valida CNPJ e IE, valida Doc. Exterior
  if (DMFornecedor.fdqryTB_FORNECEDORFOR_EXTERIOR.AsString = 'S') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DOCUMENTO EXTERIOR', DMFornecedor.fdqryTB_FORNECEDORFOR_EXTERIOR.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtFOR_DOC_EXTERIOR.SetFocus;
       Result := False;
      Exit;
    end
  end
  else
  // Validar CNPJ
  if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'J') then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', Trim(DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString))) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.Clear;
      dbmskFOR_CNPJ_CPF.SetFocus;
       Result := False;
      Exit;
    end;

  // Validar IE
    if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',lbUF.Caption , dbedtFOR_IE_RG.text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtFOR_IE_RG.SetFocus;
      Result := false;
     Exit;
    end;
  end
  else
  if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString = 'F') then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', Trim(DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.AsString))) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMFornecedor.fdqryTB_FORNECEDORFOR_CNPJ_CPF.Clear;
      dbmskFOR_CNPJ_CPF.SetFocus;
       Result := False;
      Exit;
    end;
  end;

  if (DMFornecedor.fdqryTB_FORNECEDORFOR_TIPO_PESSOA.AsString <> 'I') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtFOR_ENDERECO.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtFOR_ENDERECO.SetFocus;
      Result := False;
      Exit;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtFOR_NUMERO.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtFOR_NUMERO.SetFocus;
      Result := False;
      Exit;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtFOR_BAIRRO.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtFOR_BAIRRO.SetFocus;
      Result := False;
      Exit;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbFOR_CIDADE.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbFOR_CIDADE.SetFocus;
      Result := False;
      Exit;
    end;

    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', dbmskFOR_CEP.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbmskFOR_CEP.SetFocus;
      Result := False;
      Exit;
    end;

    // Validar Cep
    if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMFornecedor.fdqryTB_FORNECEDORFOR_CEP.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbmskFOR_CEP.SetFocus;
      Result := false;
      Exit;
    end;
  end;

  Result := True;
end;

end.
