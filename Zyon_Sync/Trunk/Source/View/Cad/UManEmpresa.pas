unit UManEmpresa;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls, UClassGlobal, UClassEmpresa,
  cxContainer, cxDBEdit, cxTextEdit,  cxDBLookupComboBox, Vcl.Mask,
  JvDBControls, JvDBCombobox, FireDAC.Comp.Client,
  JvSelectDirectory, UPrincipal, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, JvBaseDlg, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvCombobox, JvExMask, JvToolEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons,
  cxCheckBox, JvBaseEdits, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxPCdxBarPopupMenu, cxPC,
  dxBarBuiltInMenu, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinscxPCPainter;

type
  TFrmManEmpresa = class(TFrmManPadrao)
    grpEmpresa: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dbedtEMP_FANTASIA: TcxDBTextEdit;
    Label3: TLabel;
    dbedtEMP_RAZAO_SOCIAL: TcxDBTextEdit;
    Label4: TLabel;
    dbedtEMP_CNPJ: TcxDBTextEdit;
    Label5: TLabel;
    dbedtEMP_IE: TcxDBTextEdit;
    Label17: TLabel;
    grpEndereco: TGroupBox;
    Label6: TLabel;
    dbedtEMP_ENDERECO: TcxDBTextEdit;
    Label7: TLabel;
    dbedtEMP_COMPLEMENTO: TcxDBTextEdit;
    Label8: TLabel;
    dbedtEMP_NUMERO: TcxDBTextEdit;
    Label9: TLabel;
    dbedtEMP_BAIRRO: TcxDBTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    dbedtEMP_CEP: TcxDBTextEdit;
    grpContato: TGroupBox;
    Label12: TLabel;
    dbedtEMP_TELEFONE: TcxDBTextEdit;
    Label13: TLabel;
    dbedtEMP_FAX: TcxDBTextEdit;
    Label14: TLabel;
    dbedtEMP_CELULAR: TcxDBTextEdit;
    Label15: TLabel;
    dbedtEMP_EMAIL: TcxDBTextEdit;
    Label16: TLabel;
    dbedtEMP_CONTATO: TcxDBTextEdit;
    dbedtEMP_ID: TcxDBTextEdit;
    cbbEMP_CIDADE: TcxDBLookupComboBox;
    Label18: TLabel;
    lbUF: TLabel;
    Label19: TLabel;
    lbCodMunicipio: TLabel;
    dbedtEMP_DT_INSTITUICAO: TJvDBDateEdit;
    dlgOpen: TOpenDialog;
    JvSelectDirectory1: TJvSelectDirectory;
    btnChaveOffLine: TBitBtn;
    tsAtualizacao: TTabSheet;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    lbl1: TLabel;
    dbedtEMP_URL_VERSAO: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtEMP_URL_ATUALIZACAO: TcxDBTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtEMP_CNPJExit(Sender: TObject);
    procedure dbedtEMP_RAZAO_SOCIALKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CNPJKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_IEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_FANTASIAKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_TELEFONEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_FAXKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CELULARKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CEPExit(Sender: TObject);
    procedure cbbEMP_CIDADEExit(Sender: TObject);
    procedure btnNovoSalarioClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure FormatarCampos();
    procedure AjustarControlesTela(pSituacao: string);
    procedure CarregarDadosCidade();

  public
    { Public declarations }
  end;

var
  FrmManEmpresa: TFrmManEmpresa;
  vCNPJ, vIE, vCEP : String;
  vEmpresaLogada: Integer;

implementation

{$R *.dfm}

uses UDMEmpresa, UClassCidade, UntPesquisar, UDMBase;

procedure TFrmManEmpresa.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    btnChaveOffLine.Visible := not(TGlobal.GetInstance.getConexaoInternet) and (TGlobal.GetInstance.UsuarioGerencial) and ((Acao = 'I') or (Acao = 'A'));
    pnlDados.Enabled := True;

    pgcManutencao.ActivePage := tsDadosPrincipais;
    pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
    vCNPJ := DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.Value;
    vCEP := DMEmpresa.fdqryTB_EMPRESAEMP_CEP.Value;
    CarregarDadosCidade();

    FormatarCampos();

    // Conf Cadastros
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtEMP_DT_INSTITUICAO.SetFocus;
  end;
end;

procedure TFrmManEmpresa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Empresa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassEmpresa.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEmpresa.btnConfirmarClick(Sender: TObject);
var
  vHintNFe: THintWindow;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Empresa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassEmpresa.FinalizarCadastro('CON', Acao);

    if (vEmpresaLogada = TGlobal.GetInstance.EmpId) then
    begin
      // CARREGAR PARÂMETROS DO SISTEMA
      vHintNFe := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO PARAMETROS DO SISTEMA...', 1000);
      try
        TGlobal.GetInstance.CarregarParametrosSistema(vEmpresaLogada, TGlobal.GetInstance.UsuId);
        FrmPrincipal.CarregarParametrosSistema();
      finally
        FreeAndNil(vHintNFe);
      end;
    end;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEmpresa.btnNovoSalarioClick(Sender: TObject);
var
  Query: TFDQuery;
begin
  inherited;
  // Calcular Itens
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMEmpresa.fdtrnsEmpresa;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_cliente set                                                                                                                      ');
    Query.SQL.Add('   tb_cliente.cli_valor_mensalidade = Round(cast(:Valor as numeric(15, 2)) * coalesce(tb_cliente.cli_porcentagem_mensalidade, 0) / 100, 2)  ');
    Query.SQL.Add(' where                                                                                                                                      ');
    Query.SQL.Add('   (tb_cliente.cli_empresa = :cli_empresa)                                                                                                  ');
    Query.SQL.Add('   and                                                                                                                                      ');
    Query.SQL.Add('   (tb_cliente.cli_status <> ''I'')                                                                                                         ');
    Query.SQL.Add('   and                                                                                                                                      ');
    Query.SQL.Add('   (tb_cliente.cli_porcentagem_mensalidade > 0)                                                                                             ');
    Query.ParamByName('cli_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
    Query.Close;
    MessageDlg('Novos Valores Aplicados com Sucesso!', mtConfirmation, [mbOK], 0);
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManEmpresa.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString = EmptyStr)then
      DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.Clear;
      cbbEMP_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManEmpresa.cbbEMP_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEmpresa.dbedtEMP_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_CELULARKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_CEPExit(Sender: TObject);
begin
  inherited;
  vCEP := dbedtEMP_CEP.Text;
  FormatarCampos();
end;

procedure TFrmManEmpresa.dbedtEMP_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_CNPJExit(Sender: TObject);
begin
  inherited;
  vCNPJ := dbedtEMP_CNPJ.Text;
  FormatarCampos();
end;

procedure TFrmManEmpresa.dbedtEMP_CNPJKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_FANTASIAKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_FAXKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_IEKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_RAZAO_SOCIALKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.dbedtEMP_TELEFONEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManEmpresa.FormatarCampos;
begin
  if (dbedtEMP_CNPJ.Text <> EmptyStr) then
    dbedtEMP_CNPJ.Text := TGlobal.getInstance.FormatarCampo('CNPJ', dbedtEMP_CNPJ.Text);
  if (dbedtEMP_CEP.Text <> EmptyStr) then
    dbedtEMP_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtEMP_CEP.Text);
end;

procedure TFrmManEmpresa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  TGlobal.GetInstance.EmpId := vEmpresaLogada;
end;

procedure TFrmManEmpresa.FormShow(Sender: TObject);
begin
  inherited;
  try
    vEmpresaLogada := TGlobal.GetInstance.EmpId;
    TGlobal.GetInstance.EmpId := ParametroAbertura.pInteger01;

    //JvSelectDirectory1.InitialDir := ExtractFileDir(application.ExeName);
    UClassEmpresa.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdtrnsEmpresa), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManEmpresa.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
    dbedtEMP_DT_INSTITUICAO.SetFocus
  else
    dbedtEMP_URL_VERSAO.SetFocus;
end;

function TFrmManEmpresa.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL', dbedtEMP_RAZAO_SOCIAL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEMP_RAZAO_SOCIAL.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME FANTASIA', dbedtEMP_FANTASIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEMP_FANTASIA.SetFocus;
    Result := False;
    Exit;
  end;
  if UClassEmpresa.ExisteCNPJ(DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger, vCNPJ) then
  begin
    mensagem := ' CNPJ já cadastrado ';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.Clear;
    dbedtEMP_CNPJ.SetFocus;
    Result := False;
    Exit;
  end;
  // Validar CNPJ
  if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', vCNPJ)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.Clear;
    dbedtEMP_CNPJ.SetFocus;
    Result := False;
    Exit;
  end
  else
    DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString := vCNPJ;
  // Validar Cep
  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', vCEP)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEMP_CEP.SetFocus;
    Result := false;
    Exit;
  end
  else
    DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString := vCEP;
  Result := True;
end;

end.
