unit UManCliente;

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
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, JvExButtons, JvBitBtn,
  UClassGlobal, cxGridBandedTableView;

type
  TFrmManCliente = class(TFrmManPadrao)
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
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    dbedtCLI_COMPLEMENTO: TcxDBTextEdit;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    dbcbbCLI_CIDADE: TcxDBLookupComboBox;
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
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    grp3: TGroupBox;
    dbmmoCLI_OBSERVACAO: TcxDBMemo;
    lbl42: TLabel;
    dbedtProfissao: TcxDBTextEdit;
    lbl43: TLabel;
    dbedtNacionalidade: TcxDBTextEdit;
    lbl44: TLabel;
    dbedtEstadoCivil: TcxDBTextEdit;
    ilFinanceiro: TImageList;
    pmOpcoes: TPopupMenu;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    ilImagem: TImageList;
    GroupBox2: TGroupBox;
    dbmmoCLI_MENSAGEM_ALERTA: TcxDBMemo;
    dbedtCLI_NOME_MAE: TcxDBTextEdit;
    lbl69: TLabel;
    dbmskCLI_CNPJ_CPF: TcxDBMaskEdit;
    dbmskCLI_CEP: TcxDBMaskEdit;
    dbedtCLI_CONVENIO: TJvDBComboEdit;
    lbl5: TLabel;
    btn1: TSpeedButton;
    btn2: TSpeedButton;
    edtNomeConvenio: TcxTextEdit;
    lbl6: TLabel;
    tsHistorico: TTabSheet;
    pnl2: TPanel;
    cxgrdHistorico: TcxGrid;
    cxgrdbtblvwHistorico: TcxGridDBTableView;
    gridItensDBTableView1ItensDBTableViewHistoricoHOS_APARTAMENTO: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableViewHistoricoHOS_ID: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableViewHistoricoHOS_DT_CHEGADA: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableViewHistoricoHOS_HR_CHEGADA: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableViewHistoricoHOS_DT_SAIDA: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableViewHistoricoHOS_HR_SAIDA: TcxGridDBColumn;
    gridItensDBTableView1ItensDBTableViewHistoricoHOS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbndtblvw1: TcxGridBandedTableView;
    cxgrdlvlHistorico: TcxGridLevel;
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
    procedure dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
    procedure dbedtCLI_CONVENIOButtonClick(Sender: TObject);
    procedure dbedtCLI_CONVENIOExit(Sender: TObject);
    procedure btn1Click(Sender: TObject);
    procedure btn2Click(Sender: TObject);
    procedure dbedtCLI_CONVENIOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
    procedure CarregarDadosConvenio;
  public
    { Public declarations }
  end;

var
  FrmManCliente: TFrmManCliente;
  vStatusForma, vAcaoLicitacao, vAcaoPeca: String;
  vPerAnterior, vVlrAnterior: Currency;
  Permissao: TPermissao;

implementation

{$R *.dfm}

uses UClassCliente, UClassCidade,
  UDMAuditoria, UClassAuditoria, UManConsultaCNPJ,
  UManConsultaCPF, UntPesquisar, UDMCliente,
  UDMRegiao, UClassRegiao, UManRegiao,
  UDMCidade, UManConvenio, UDMConvenio, UClassConvenio, UManHospedagem, UDMHospedagem, UManHospedes;

{ TFrmManCliente }

procedure TFrmManCliente.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;
  dbmmoCLI_OBSERVACAO.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));
  dbmmoCLI_MENSAGEM_ALERTA.Properties.ReadOnly := not((Acao = 'I') or (Acao = 'A'));
  CarregarDadosCidade;
  CarregarDadosConvenio;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000\-00;0;_'
  else
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManCliente.btn1Click(Sender: TObject);
var
  vAberturaCon: TParametro;
begin
  inherited;
  vAberturaCon.pInteger01 := 0;
  try
    frmManConvenio := TfrmManConvenio.Create(Self, 'I', vAberturaCon);
    frmManConvenio.ShowModal;
  finally
    frmManConvenio.Release;
  end;
end;

procedure TFrmManCliente.btn2Click(Sender: TObject);
var
  vAberturaCon: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCliente.fdqryTB_CLIENTECLI_CONVENIO.AsInteger > 0))then
    Exit;
  vAberturaCon.pInteger01 := DMCliente.fdqryTB_CLIENTECLI_CONVENIO.AsInteger;
  try
    frmManConvenio := TfrmManConvenio.Create(Self, 'A', vAberturaCon);
    frmManConvenio.ShowModal;
  finally
    frmManConvenio.Release;
  end;
  CarregarDadosConvenio;
end;

procedure TFrmManCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') + ' no Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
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

procedure TFrmManCliente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    //Pego o codigo do novo cliente
    if (Acao = 'I') then
    begin
      If (ParametroAbertura.pString01 = 'HOSPEDAGEM') then
        DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;

      If (ParametroAbertura.pString01 = 'HOSPEDE') then
        DMHospedagem.fdqryTB_HOSP_HOSPEDEHHOS_CLIENTE.AsInteger := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;
    end;

    UClassCliente.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.btnConsultarCNPJCPFClick(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'F') then
  begin
    // Consultar CPF
    try
      FrmManConsultaCPF := TFrmManConsultaCPF.Create(Self, 'IMP', ParametroAbertura);
      if (FrmManConsultaCPF.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString := FrmManConsultaCPF.ACBrConsultaCPF.Nome;
      end;
    finally
      FrmManConsultaCPF.Release;
    end;
  end
  else
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
  begin
    // Consultar CNPJ
    try
      FrmManConsultaCNPJ := TFrmManConsultaCNPJ.Create(Self, 'IMP', ParametroAbertura);
      if (FrmManConsultaCNPJ.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString     := FrmManConsultaCNPJ.ACBrConsultaCNPJ.RazaoSocial;
        DMCliente.fdqryTB_CLIENTECLI_CNPJ_CPF.AsString         := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CNPJ);
        DMCliente.fdqryTB_CLIENTECLI_DT_NASCIMENTO.AsDateTime  := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Abertura;
        DMCliente.fdqryTB_CLIENTECLI_FANTASIA_APELIDO.AsString := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Fantasia;
        DMCliente.fdqryTB_CLIENTECLI_ENDERECO.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Endereco;
        DMCliente.fdqryTB_CLIENTECLI_NUMERO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Numero;
        DMCliente.fdqryTB_CLIENTECLI_COMPLEMENTO.AsString      := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Complemento;
        DMCliente.fdqryTB_CLIENTECLI_BAIRRO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Bairro;
//        dbcbbCLI_CIDADE.Text                                   := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Cidade;
//        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString:= FrmManConsultaCNPJ.ACBrConsultaCNPJ.Cidade;
//        DMCliente.fdqryTB_CLIENTECLI_RSOCIAL_NOME.AsString:= FrmManConsultaCNPJ.ACBrConsultaCNPJ.UF;
        DMCliente.fdqryTB_CLIENTECLI_CEP.AsString              := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CEP);
      end;
    finally
      FrmManConsultaCNPJ.Release;
    end;
  end;
end;

procedure TFrmManCliente.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_CEP.AsString = EmptyStr)then
      DMCliente.fdqryTB_CLIENTECLI_CEP.AsString     := vCidade.CidCep;
    // Busca Regiao da cidade se estiver Incluindo ou alterando e Regiao estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger = 0) and (vCidade.CidRegiao > 0) then
      DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger := vCidade.CidRegiao;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMCliente.fdqryTB_CLIENTECLI_CIDADE.Clear;
      dbcbbCLI_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManCliente.CarregarDadosConvenio;
var
  vConvenio: TConvenio;
begin
  edtNomeConvenio.Clear;
  if (DMCliente.fdqryTB_CLIENTECLI_CONVENIO.AsString = EmptyStr) then
  begin
    edtNomeConvenio.Clear;
    Exit;
  end;
  vConvenio := UClassConvenio.RetornaDadosConvenio(DMCliente.fdqryTB_CLIENTECLI_CONVENIO.AsInteger);
  try
    edtNomeConvenio.Text := vConvenio.PConNome;
    if (vConvenio.PConId = 0) then
    begin
      DMCliente.fdqryTB_CLIENTECLI_CONVENIO.Clear;
      edtNomeConvenio.Clear;
      dbedtCLI_CONVENIO.SetFocus;
      raise Exception.Create('Convênio informado não existe.');
    end;
  finally
    FreeAndNil(vConvenio);
  end;
end;

procedure TFrmManCliente.dbcbbCLI_CIDADEExit(Sender: TObject);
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

procedure TFrmManCliente.dbcbbCLI_TIPO_PESSOAChange(Sender: TObject);
begin
  inherited;
  if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString = 'J') then
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000\-00;0;_'
  else
    dbmskCLI_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManCliente.dbedtCLI_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_CNPJ_CPFKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_CONVENIOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassConvenio.RetornarQueryPesquisa, 890, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Convênios';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLIENTECLI_CONVENIO.AsInteger := DMConvenio.fdqryPESQUISA_CONVENIOCON_ID.AsInteger;
        CarregarDadosConvenio;
        dbedtCLI_CONVENIO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassConvenio.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_CONVENIOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvenio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCliente.dbedtCLI_CONVENIOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCLI_CONVENIO.text = EmptyStr) then
    dbedtCLI_CONVENIOButtonClick(self);
end;

procedure TFrmManCliente.dbedtCLI_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_FANTASIA_APELIDOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.dbedtCLI_RSOCIAL_NOMEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  DMCliente.fdqryLISTA_HISTORICO.Close;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManCliente.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Cliente';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CLIENTE', 'cli_empresa');

    UClassCliente.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbCLI_TIPO_PESSOA.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;


procedure TFrmManCliente.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then  // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CLIENTE', DMCliente.fdqryTB_CLIENTECLI_ID.AsString, DMCliente.fdtrnsCliente)
  else
  if (pgcManutencao.ActivePage = tsHistorico) then //Abrir Query Historico hospedagem
    UClassCliente.AbrirQueryHistorico(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
end;

function TFrmManCliente.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString <> 'I') then
  begin

    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString <> 'C') then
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

    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString <> 'C') then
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
        if  not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',lbUF.Caption , dbedtCLI_IE_RG.text)) then
        begin
          pgcManutencao.ActivePage := tsDadosPrincipais;
          dbedtCLI_IE_RG.SetFocus;
          Result := false;
         Exit;
        end;
      end
      else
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
    end;
    Result := True;
  end
  else
    Result := True;

end;

end.
