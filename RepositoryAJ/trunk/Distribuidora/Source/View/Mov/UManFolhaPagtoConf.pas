unit UManFolhaPagtoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxTextEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxDBEdit, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  dxGDIPlusClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, JvBaseDlg, JvSelectDirectory,
  dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus, dxBarBuiltInMenu, dxDateRanges,
  dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManFolhaPagtoConf = class(TFrmManPadrao)
    grpConvenio: TGroupBox;
    lbl10: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    dbedtFLC_AG_CONTA_DIG: TcxDBTextEdit;
    dbedtFLC_AGENCIA: TcxDBTextEdit;
    dbedtFLC_CONTA: TcxDBTextEdit;
    dbedtFLC_AGENCIA_DIG: TcxDBTextEdit;
    dbedtFLC_CONTA_DIG: TcxDBTextEdit;
    dbcbbFLC_TIPO_SERVICO: TJvDBComboBox;
    dbcbbFLC_PADRAO: TJvDBComboBox;
    dbcbbFLC_FORMA_LANCAMENTO: TJvDBComboBox;
    grpEmitente: TGroupBox;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl18: TLabel;
    lbl19: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    dbedtFLC_ENDERECO: TcxDBTextEdit;
    dbedtFLC_COMPLEMENTO: TcxDBTextEdit;
    dbedtFLC_NUMERO: TcxDBTextEdit;
    dbedtFLC_BAIRRO: TcxDBTextEdit;
    dbedtFLC_CEP: TcxDBTextEdit;
    lbl15: TLabel;
    dbedtFLC_CONVENIO: TcxDBTextEdit;
    dbcbbFLC_CIDADE: TcxDBLookupComboBox;
    Label2: TLabel;
    dbcbbFLC_CAMARA: TJvDBComboBox;
    dbedtFLC_CAMINHO_ARQUIVOS: TJvDBComboEdit;
    lbl28: TLabel;
    lbl1: TLabel;
    lbl8: TLabel;
    Label1: TLabel;
    dbedtFLC_EMP_NOME: TcxDBTextEdit;
    dbedtFLC_EMP_NUMERO_INC: TcxDBTextEdit;
    dbcbbFLC_EMP_TIPO_INSC: TJvDBComboBox;
    Label3: TLabel;
    edtNomeBanco: TcxTextEdit;
    dbedtFLC_BANCO: TJvDBComboEdit;
    edtUF: TcxTextEdit;
    grpConta: TGroupBox;
    lbl3: TLabel;
    lbl37: TLabel;
    lbl39: TLabel;
    lbl40: TLabel;
    dbedtFLC_CONTA_BANCO: TcxDBTextEdit;
    edtNomeBancoConta: TcxTextEdit;
    dbedtFLC_CONTA_AGENCIA: TcxDBTextEdit;
    dbedtFLC_CONTA_NUMERO: TJvDBComboEdit;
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
    Label4: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbedtFLC_LOTE: TcxDBTextEdit;
    JvSelectDirectory: TJvSelectDirectory;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtFLC_CONTA_NUMEROChange(Sender: TObject);
    procedure dbedtFLC_CONTA_NUMEROExit(Sender: TObject);
    procedure dbedtFLC_CONTA_NUMEROButtonClick(Sender: TObject);
    procedure dbedtFLC_BANCOButtonClick(Sender: TObject);
    procedure dbedtFLC_BANCOExit(Sender: TObject);
    procedure dbedtFLC_BANCOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbFLC_CIDADEExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtFLC_CAMINHO_ARQUIVOSButtonClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosBanco();
    procedure CarregarDadosConta();
    procedure CarregarDadosCidade();
  public
    { Public declarations }
  end;

var
  FrmManFolhaPagtoConf: TFrmManFolhaPagtoConf;

implementation

{$R *.dfm}

uses UDMFolhaPagamento, UClassFolhaPagamento, UClassGlobal, UClassBanco,
  UClassContaBancaria, UntPesquisar, UDMContaBancaria, UDMBanco, UDMCidade,
  UClassCidade, UClassAuditoria;

procedure TFrmManFolhaPagtoConf.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  dbedtFLC_EMP_NOME.SetFocus;
  CarregarDadosCidade;
  CarregarDadosBanco;
  CarregarDadosConta;
end;

procedure TFrmManFolhaPagtoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Configuração de Folha de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassFolhaPagamento.FinalizarCadastroConf('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagtoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
//    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
//      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFolhaPagamento.FinalizarCadastroConf('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagtoConf.CarregarDadosBanco;
Var
  vBanco: TBanco;
begin
  edtNomeBanco.Text := EmptyStr;
  if (dbedtFLC_BANCO.Text = EmptyStr) then
    exit;
  vBanco := UClassBanco.RetornarDadosBanco(DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString);
  edtNomeBanco.Text := vBanco.BcoNomeBanco;
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vBanco.BcoCodigoBanco = EmptyStr) then
      begin
        edtNomeBanco.Clear;
        DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.Clear;
        pgcManutencao.ActivePage := tsDadosPrincipais;
        dbedtFLC_BANCO.SetFocus;
        raise Exception.Create('Banco informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vBanco);
  end;
end;

procedure TFrmManFolhaPagtoConf.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  edtUF.Text := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CIDADE.AsInteger, EmptyStr);
    edtUF.Text := vCidade.CidUF;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CEP.AsString = EmptyStr)then
      DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CIDADE.Clear;
      dbcbbFLC_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManFolhaPagtoConf.CarregarDadosConta;
var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBancoConta.Text := EmptyStr;
  if (dbedtFLC_CONTA_NUMERO.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(dbedtFLC_CONTA_NUMERO.Text, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_BANCO.AsString, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_AGENCIA.AsString);
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBancoConta.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_BANCO.AsString   := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_AGENCIA.AsString := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
      end;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada com os dados informados', mtWarning, [mbOK], 0);
      DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_NUMERO.Clear;
      DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_BANCO.Clear;
      DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_AGENCIA.Clear;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmManFolhaPagtoConf.dbcbbFLC_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagtoConf.dbedtFLC_BANCOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryPESQUISA_BANCO, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_BANCO.AsString  := DMBanco.fdqryPESQUISA_BANCOBCO_CODIGO_BANCO.AsString;
        CarregarDadosBanco;
        dbedtFLC_BANCO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      DMBanco.fdqryPESQUISA_BANCO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagtoConf.dbedtFLC_BANCOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosBanco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagtoConf.dbedtFLC_BANCOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtFLC_BANCO.Text = EmptyStr)) then
    dbedtFLC_BANCOButtonClick(self);
end;

procedure TFrmManFolhaPagtoConf.dbedtFLC_CAMINHO_ARQUIVOSButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory.Execute) then
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CAMINHO_ARQUIVOS.AsString :=  JvSelectDirectory.Directory;
end;

procedure TFrmManFolhaPagtoConf.dbedtFLC_CONTA_NUMEROButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_NUMERO.AsString  := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
        DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_AGENCIA.AsString := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
        DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_BANCO.AsString         := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
        CarregarDadosConta;
        dbedtFLC_CONTA_NUMERO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagtoConf.dbedtFLC_CONTA_NUMEROChange(Sender: TObject);
begin
  inherited;
  if (DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF.State in [dsEdit, dsInsert]) then
  begin
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_BANCO.Clear;
    DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONFFLC_CONTA_AGENCIA.Clear;
    edtNomeBanco.Clear;
  end;
end;

procedure TFrmManFolhaPagtoConf.dbedtFLC_CONTA_NUMEROExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConta;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagtoConf.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassCidade.FecharQueryLista;
end;

procedure TFrmManFolhaPagtoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFolhaPagamento.IniciarCadastroConf(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFolhaPagamento.fdqryTB_FOLHA_PAG_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFolhaPagtoConf.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_FOLHA_PAG_CONF', DMFolhaPagamento.fdqryTB_FOLHA_PAGAMENTOFLP_ID.AsString, DMFolhaPagamento.fdtrnsFolhaPagamento);
  end;
end;

function TFrmManFolhaPagtoConf.ValidarCampos(var mensagem: string): Boolean;
begin

end;

end.
