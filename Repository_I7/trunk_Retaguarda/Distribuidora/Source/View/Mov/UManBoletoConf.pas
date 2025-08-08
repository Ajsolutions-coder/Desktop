unit UManBoletoConf;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, Vcl.StdCtrls, JvDBControls, JvDBCombobox,
  cxDBEdit, Vcl.ComCtrls, Vcl.ExtCtrls, JvSelectDirectory,
  Data.DB, Winapi.Windows, cxGridLevel, cxGridDBTableView,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit,
  cxStyles, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, JvBaseDlg, dxGDIPlusClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, Vcl.Mask, JvExMask, JvToolEdit,
  JvExStdCtrls, JvCombobox, cxTextEdit, cxClasses, Vcl.AppEvnts,
  Vcl.Buttons, cxMemo, JvBaseEdits, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, ACBrBase, ACBrEnterTab, cxCheckBox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus,
  dxDateRanges, dxScrollbarAnnotations, cxButtons;

type
  TFrmManBoletoConf = class(TFrmManPadrao)
    grpConvenio: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl2: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    dbedtBOLC_CEDENTE_COD: TcxDBTextEdit;
    dbedtBOLC_BANCO: TcxDBTextEdit;
    dbedtBOLC_BANCO_NOME: TcxDBTextEdit;
    dbedtBOLC_CARTEIRA: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_AGENCIA: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CONTA: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CONVENIO: TcxDBTextEdit;
    dbedtBOLC_ESPECIE_DOC: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_AGENCIA_DIG: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CONTA_DIG: TcxDBTextEdit;
    grpEndereco: TGroupBox;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl18: TLabel;
    lbl19: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    dbedtBOLC_CEDENTE_ENDERECO: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_COMPL: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_NUMERO: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_BAIRRO: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CEP: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CIDADE: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_UF: TcxDBTextEdit;
    JvSelectDirectory: TJvSelectDirectory;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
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
    lbl7: TLabel;
    dbedtBOLC_VARIACAO: TcxDBTextEdit;
    grpObservacao: TGroupBox;
    dbmmoBOLC_MENSAGEM: TcxDBMemo;
    lbl26: TLabel;
    dbedtBOLC_LOCAL_PAG: TcxDBTextEdit;
    lbl6: TLabel;
    dbcbbBOLC_TIPO: TJvDBComboBox;
    lbl27: TLabel;
    grpCaminho: TGroupBox;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    dbedtBOLC_CAMINHO_REMESSA: TJvDBComboEdit;
    dbedtBOLC_CAMINHO_RETORNO: TJvDBComboEdit;
    dbedtBOLC_CAMINHO_LOGO: TJvDBComboEdit;
    pnlValores: TPanel;
    grpJuros: TGroupBox;
    lbl38: TLabel;
    lbl23: TLabel;
    lbl31: TLabel;
    dbcbbBOLC_JUROS_TIPO: TJvDBComboBox;
    dbedtBOLC_JUROS_VALOR: TJvDBCalcEdit;
    dbedtBOLC_JUROS_DIAS: TcxDBTextEdit;
    grpProtesto: TGroupBox;
    lbl35: TLabel;
    lbl41: TLabel;
    dbcbbBOLC_PROTESTO_TIPO: TJvDBComboBox;
    dbedtBOLC_PROTESTO_DIAS: TcxDBTextEdit;
    grpAbatimento: TGroupBox;
    lbl32: TLabel;
    lbl34: TLabel;
    dbedtBOLC_ABAT_VALOR: TJvDBCalcEdit;
    dbedtBOLC_ABAT_DIAS: TcxDBTextEdit;
    grpDesconto: TGroupBox;
    lbl24: TLabel;
    lbl33: TLabel;
    dbedtBOLC_DESC_VALOR: TJvDBCalcEdit;
    dbedtBOLC_DESC_DIAS: TcxDBTextEdit;
    dbcbbBOLC_TIPO_CARTEIRA: TJvDBComboBox;
    Label5: TLabel;
    Label6: TLabel;
    dbcbbBOLC_LAYOUT_CONV: TJvDBComboBox;
    Label7: TLabel;
    dbcbbBOLC_PADRAO: TJvDBComboBox;
    Panel1: TPanel;
    grpMulta: TGroupBox;
    lbl25: TLabel;
    lbl36: TLabel;
    dbedtBOLC_MULTA_VALOR: TJvDBCalcEdit;
    dbcbbBOLC_MULTA_TIPO: TJvDBComboBox;
    grpVisualizar: TGroupBox;
    dbcbbBOLC_VISUALIZAR: TJvDBComboBox;
    Label8: TLabel;
    dbedtBOLC_ULT_REMESSA: TcxDBTextEdit;
    Label9: TLabel;
    dbcbbBOLC_MODALIDADE: TJvDBComboBox;
    dbcbbBOLC_RESPONSAVEL_EMISSAO: TJvDBComboBox;
    Label10: TLabel;
    pnlCedente: TPanel;
    grpConta: TGroupBox;
    lbl3: TLabel;
    lbl37: TLabel;
    lbl39: TLabel;
    lbl40: TLabel;
    dbedtBOLC_CONTA_BANCO: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    dbedtBOLC_CONTA_AGENCIA: TcxDBTextEdit;
    dbedtBOLC_CONTA_NUMERO: TJvDBComboEdit;
    grpCedente: TGroupBox;
    lbl1: TLabel;
    lbl8: TLabel;
    dbedtBOLC_CEDENTE_NOME: TcxDBTextEdit;
    dbedtBOLC_CEDENTE_CNPJ_CPF: TcxDBTextEdit;
    Label11: TLabel;
    dbedtBOLC_CEDENTE_TRANSMISSAO: TcxDBTextEdit;
    tsConfEMail: TTabSheet;
    pnlConfEmail: TPanel;
    Panel5: TPanel;
    lbl42: TLabel;
    lbl43: TLabel;
    lbl44: TLabel;
    lbl45: TLabel;
    dbedtBOLC_HOST: TcxDBTextEdit;
    dbedtBOLC_PORTA: TJvDBCalcEdit;
    dbedtBOLC_EMAIL: TcxDBTextEdit;
    dbedtBOLC_SENHA: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    dbmmoBOLC_MSG_EMAIL: TcxDBMemo;
    Label12: TLabel;
    dbedtBOLC_AG_CONTA_DIG: TcxDBTextEdit;
    Label13: TLabel;
    dbedtBOLC_MULTA_DIAS: TcxDBTextEdit;
    Label14: TLabel;
    dbedtBOLC_EXT_REMESSA: TcxDBTextEdit;
    Label15: TLabel;
    dbcbbBOLC_NOME_REMESSA: TJvDBComboBox;
    tsPagFacil: TTabSheet;
    Panel2: TPanel;
    Panel3: TPanel;
    pnl1: TPanel;
    grp2: TGroupBox;
    dbedtBOLC_PREFIXO_PAG_FACIL: TcxDBTextEdit;
    grp1: TGroupBox;
    dbcbbBOLC_PAG_FACIL: TJvDBComboBox;
    grpOpcoesEnvio: TGroupBox;
    chckBOLC_EMAIL_SSL: TcxDBCheckBox;
    chckBOLC_EMAIL_TSL: TcxDBCheckBox;
    lblNomeBoleto: TLabel;
    dbedtBOLC_TAM_NOSSO_NUM: TJvDBCalcEdit;
    Label16: TLabel;
    Label17: TLabel;
    tsSicredi: TTabSheet;
    Panel4: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    GroupBox2: TGroupBox;
    dbedtBOLC_BYTE_SICREDI: TJvDBCalcEdit;
    Label18: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtBOLC_CAMINHO_REMESSAButtonClick(Sender: TObject);
    procedure dbedtBOLC_CAMINHO_RETORNOButtonClick(Sender: TObject);
    procedure dbedtBOLC_CAMINHO_LOGOButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtBOLC_CONTA_NUMEROExit(Sender: TObject);
    procedure dbedtBOLC_CONTA_NUMEROChange(Sender: TObject);
    procedure dbedtBOLC_CONTA_NUMEROButtonClick(Sender: TObject);
    procedure dbedtBOLC_CONTA_NUMEROKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbBOLC_TIPOChange(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosConta();
  public
    { Public declarations }
  end;

var
  FrmManBoletoConf: TFrmManBoletoConf;

implementation

{$R *.dfm}

uses UClassGlobal, UDMBoleto, UClassBoleto, UClassAuditoria,
  UClassContaBancaria, UntPesquisar, UDMContaBancaria;

procedure TFrmManBoletoConf.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  dbedtBOLC_CEDENTE_NOME.SetFocus;
  CarregarDadosConta;
  dbcbbBOLC_TIPOChange(Self);
end;

procedure TFrmManBoletoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassBoleto.FinalizarCadastroConf('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBoleto.fdqryTB_BOLETO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if  (MessageDlg('Tem certeza que deseja gravar a Configuração de Boleto?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassBoleto.FinalizarCadastroConf('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBoleto.fdqryTB_BOLETO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoConf.CarregarDadosConta;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBanco.Text := EmptyStr;
  if (dbedtBOLC_CONTA_NUMERO.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(dbedtBOLC_CONTA_NUMERO.Text, DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString, DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString);
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString         := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
      end;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada com os dados informados', mtWarning, [mbOK], 0);
      DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.Clear;
      DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.Clear;
      DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.Clear;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmManBoletoConf.dbcbbBOLC_TIPOChange(Sender: TObject);
begin
  inherited;
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'C') then
    lblNomeBoleto.Caption := 'ARQUIVO ENCONTRA-SE NA PASTA DO EXECUTAVEL EM: BOLETOS\REPORT\BOLETOCARNE.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'F') then
    lblNomeBoleto.Caption := 'ARQUIVO ENCONTRA-SE NA PASTA DO EXECUTAVEL EM: BOLETOS\REPORT\BOLETOFATURA.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'R') then
    lblNomeBoleto.Caption := 'ARQUIVO ENCONTRA-SE NA PASTA DO EXECUTAVEL EM: BOLETOS\REPORT\BOLETOFR.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'N') then
    lblNomeBoleto.Caption := 'ARQUIVO ENCONTRA-SE NA PASTA DO EXECUTAVEL EM: BOLETOS\REPORT\BOLETONOVO.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'L') then
    lblNomeBoleto.Caption := 'ARQUIVO ENCONTRA-SE NA PASTA DO EXECUTAVEL EM: BOLETOS\REPORT\BOLETONOVOALPHA.FR3'
  else
  if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_TIPO.AsString = 'P') then
    lblNomeBoleto.Caption := 'ARQUIVO ENCONTRA-SE NA PASTA DO EXECUTAVEL EM: BOLETOS\REPORT\BOLETOPAGFACIL.FR3'
  else
    lblNomeBoleto.Caption := 'ARQUIVO ENCONTRA-SE NA PASTA DO EXECUTAVEL EM: BOLETOS\REPORT\BOLETO.FR3';
end;

procedure TFrmManBoletoConf.dbedtBOLC_CAMINHO_LOGOButtonClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory.Execute) then
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_LOGO.AsString :=  JvSelectDirectory.Directory;
end;

procedure TFrmManBoletoConf.dbedtBOLC_CAMINHO_REMESSAButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory.Execute) then
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_REMESSA.AsString :=  JvSelectDirectory.Directory;
end;

procedure TFrmManBoletoConf.dbedtBOLC_CAMINHO_RETORNOButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory.Execute) then
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO.AsString :=  JvSelectDirectory.Directory;
end;

procedure TFrmManBoletoConf.dbedtBOLC_CONTA_NUMEROButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO.AsString  := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
        DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.AsString := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
        DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.AsString         := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
        CarregarDadosConta;
        dbedtBOLC_CONTA_NUMERO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoConf.dbedtBOLC_CONTA_NUMEROChange(Sender: TObject);
begin
  inherited;
  if (DMBoleto.fdqryTB_BOLETO_CONF.State in [dsEdit, dsInsert]) then
  begin
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO.Clear;
    DMBoleto.fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA.Clear;
    edtNomeBanco.Clear;
  end;
end;

procedure TFrmManBoletoConf.dbedtBOLC_CONTA_NUMEROExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConta;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBoleto.fdqryTB_BOLETO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoConf.dbedtBOLC_CONTA_NUMEROKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtBOLC_CONTA_NUMERO.Text = EmptyStr)) then
    dbedtBOLC_CONTA_NUMEROButtonClick(self);
end;

procedure TFrmManBoletoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBoleto.IniciarCadastroConf(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBoleto.fdqryTB_BOLETO_CONF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

procedure TFrmManBoletoConf.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  try
    if (pgcManutencao.ActivePage = tsAuditoria) then
    begin
      // Abrir Query Auditoria
      UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_BOLETO_CONF', DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsString, DMBoleto.fdtrnsBoleto);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBoleto.fdqryTB_BOLETO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManBoletoConf.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME CEDENTE', DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_NOME.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBOLC_CEDENTE_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CNPJ / CPF', DMBoleto.fdqryTB_BOLETO_CONFBOLC_CEDENTE_CNPJ_CPF.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBOLC_CEDENTE_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
