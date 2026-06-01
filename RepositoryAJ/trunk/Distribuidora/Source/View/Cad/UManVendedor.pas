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
  cxCheckBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, ACBrCEP, Vcl.Menus, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, dxSkinWXI,
  dxUIAClasses, dxBarBuiltInMenu, cxPC;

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
    tsAuditoria: TcxTabSheet;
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
    tsValorServico: TcxTabSheet;
    pnl1: TPanel;
    pnl2: TPanel;
    btnIncluirTabelaServ: TBitBtn;
    btnAlterarTabelaServ: TBitBtn;
    btnVisualizarTabelaServ: TBitBtn;
    btnExcluirTabelaServ: TBitBtn;
    tsObejetivo: TcxTabSheet;
    pnl4: TPanel;
    dbmskVDR_CNPJ_CPF: TcxDBMaskEdit;
    dbmskVDR_CEP: TcxDBMaskEdit;
    dbcbbVDR_SUPERVISOR: TcxDBLookupComboBox;
    Label27: TLabel;
    pnl3: TPanel;
    grpgpb1: TGroupBox;
    lbl19: TLabel;
    lbl11: TLabel;
    dbedtVDR_OBJETIVO_VENDA: TJvDBCalcEdit;
    dbedtVDR_PREMIO_OBJ_VENDA: TJvDBCalcEdit;
    grpgpb2: TGroupBox;
    lbl10: TLabel;
    lbl12: TLabel;
    dbedtVDR_ADIMPLENCIA: TJvDBCalcEdit;
    dbedtVDR_PREMIO_ADIMPLENCIA: TJvDBCalcEdit;
    pnl5: TPanel;
    GroupBox1: TGroupBox;
    lbl17: TLabel;
    btnAlterarFornecedor: TSpeedButton;
    btnIncluirFornecedor: TSpeedButton;
    Label26: TLabel;
    dbedtVDR_FORNECEDOR: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    grp1: TGroupBox;
    lbl5: TLabel;
    JvDBCalcEdit1: TJvDBCalcEdit;
    cxDBCheckBox2: TcxDBCheckBox;
    dbchkVDR_SUPERVISOR: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtVDR_CEPKeyPress(Sender: TObject; var Key: Char);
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
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtVDR_FORNECEDORButtonClick(Sender: TObject);
    procedure dbedtVDR_FORNECEDORExit(Sender: TObject);
    procedure dbedtVDR_FORNECEDORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirFornecedorClick(Sender: TObject);
    procedure btnAlterarFornecedorClick(Sender: TObject);
    procedure dbcbbVDR_TIPO_PESSOAChange(Sender: TObject);
    procedure dbmskVDR_CNPJ_CPFExit(Sender: TObject);
    procedure dbmskVDR_CEPExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  FrmManVendedor: TFrmManVendedor;
  vAcaoTabelaServ: String;

implementation

{$R *.dfm}

uses UDMVendedor, UClassVendedor, UClassGlobal, UClassCidade, UDMAuditoria,
  UClassAuditoria, UManFornecedor, UDMFornecedor, UClassFornecedor, UntPesquisar, UDMBase, UDMCidade;

procedure TFrmManVendedor.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  CarregarDadosCidade();

  //Tipo Serviço
  btnIncluirTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirTabelaServ.Enabled := ((Acao = 'I') or (Acao = 'A'));

  if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J') then
    dbmskVDR_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskVDR_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManVendedor.btnAlterarFornecedorClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMVendedor.fdqryTB_VENDEDORVDR_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMVendedor.fdqryTB_VENDEDORVDR_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    UClassCidade.AbrirQueryLista;
  end;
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

procedure TFrmManVendedor.btnIncluirFornecedorClick(Sender: TObject);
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
    UClassCidade.AbrirQueryLista;
  end;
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

procedure TFrmManVendedor.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  edtRazaoSocial.Clear;
  if (dbedtVDR_FORNECEDOR.Text = EmptyStr) then
    Exit;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMVendedor.fdqryTB_VENDEDORVDR_FORNECEDOR.AsInteger);
  try
    edtRazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMVendedor.fdqryTB_VENDEDORVDR_FORNECEDOR.Clear;
        dbedtVDR_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMVendedor.fdqryTB_VENDEDORVDR_FORNECEDOR.Clear;
        edtRazaoSocial.Clear;
        dbedtVDR_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vFornecedor);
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

procedure TFrmManVendedor.dbcbbVDR_TIPO_PESSOAChange(Sender: TObject);
begin
  inherited;
  if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J') then
    dbmskVDR_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskVDR_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManVendedor.dbedtVDR_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManVendedor.dbedtVDR_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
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

procedure TFrmManVendedor.dbedtVDR_FORNECEDORButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 900, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMVendedor.fdqryTB_VENDEDORVDR_FORNECEDOR.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VENDEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManVendedor.dbedtVDR_FORNECEDORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManVendedor.dbedtVDR_FORNECEDORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtVDR_FORNECEDOR.text = EmptyStr) then
    dbedtVDR_FORNECEDORButtonClick(self);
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

procedure TFrmManVendedor.dbmskVDR_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  if (DMVendedor.fdqryTB_VENDEDORVDR_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMVendedor.fdqryTB_VENDEDORVDR_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMVendedor.fdqryTB_VENDEDORVDR_ENDERECO.AsString    := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False);
        DMVendedor.fdqryTB_VENDEDORVDR_COMPLEMENTO.AsString := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False);

        DMVendedor.fdqryTB_VENDEDORVDR_BAIRRO.AsString      := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False);

        pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
        pEstado := DMBase.ACBrCEP.Enderecos[i].UF;

        if (pCidade = 'Diamante-Ubá') then
          pCidade := 'DIAMANTE';

        if (pCidade = EmptyStr) then
        begin
          pCidade := 'UBA';
          pEstado := 'MG';
        end;

        pCidade := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False));

        //Procuro estado
        if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
        begin
          if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
          begin
            DMVendedor.fdqryTB_VENDEDORVDR_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TFrmManVendedor.dbmskVDR_CNPJ_CPFExit(Sender: TObject);
begin
  inherited;
    if (Trim(DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString) <> EmptyStr) then
  begin
    if UClassVendedor.ExisteCNPJCPF(DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger, DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString) then
    begin
      MessageDlg(TGlobal.GetInstance.iif(DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ', mtWarning, [mbOk], 0);
      dbmskVDR_CNPJ_CPF.SetFocus;
    end;

    if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J') then
    begin
      if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString)) then
      begin
        MessageDlg(mensagem, mtWarning, [mbOk], 0);
        dbmskVDR_CNPJ_CPF.SetFocus;
      end;
    end
    else
    if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'F') then
    begin
      if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString)) then
      begin
        MessageDlg(mensagem, mtWarning, [mbOk], 0);
        dbmskVDR_CNPJ_CPF.SetFocus;
      end;
    end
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
  if (pgcManutencao.ActivePage.Name = 'tsValorServico') then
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
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VENDEDOR), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
  try
    UClassVendedor.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbVDR_TIPO_PESSOA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VENDEDOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManVendedor.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_VENDEDOR', DMVendedor.fdqryTB_VENDEDORVDR_ID.AsString, DMVendedor.fdtrnsVendedor)
  else
  if (pgcManutencao.ActivePage.Name = 'tsValorServico') then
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
//  if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J') then
//  begin
//    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosPrincipais;
//      DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.Clear;
//      dbmskVDR_CNPJ_CPF.SetFocus;
//       Result := False;
//      Exit;
//    end;
//
//  // Validar IE
//    if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',lbUF.Caption , dbedtVDR_IE_RG.text)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosPrincipais;
//      dbedtVDR_IE_RG.SetFocus;
//      Result := false;
//     Exit;
//    end;
//  end
//  else
//  if (DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'F') then
//  begin
//    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosPrincipais;
//      DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.Clear;
//      dbmskVDR_CNPJ_CPF.SetFocus;
//       Result := False;
//      Exit;
//    end;
//  end;

//  if (UClassVendedor.ExisteCNPJCPF(DMVendedor.fdqryTB_VENDEDORVDR_ID.AsInteger, DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.AsString)) then
//  begin
//    mensagem := TGlobal.GetInstance.iif(DMVendedor.fdqryTB_VENDEDORVDR_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ';
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    DMVendedor.fdqryTB_VENDEDORVDR_CNPJ_CPF.Clear;
//    dbmskVDR_CNPJ_CPF.SetFocus;
//    Result := False;
//    Exit;
//  end;
//
//   // Endereço
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtVDR_ENDERECO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtVDR_ENDERECO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtVDR_NUMERO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtVDR_NUMERO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtVDR_BAIRRO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtVDR_BAIRRO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbVDR_CIDADE.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbcbbVDR_CIDADE.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  // Validar Cep
//  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMVendedor.fdqryTB_VENDEDORVDR_CEP.AsString)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbmskVDR_CEP.SetFocus;
//    Result := false;
//    Exit;
//  end;

  Result := True;
end;

end.
