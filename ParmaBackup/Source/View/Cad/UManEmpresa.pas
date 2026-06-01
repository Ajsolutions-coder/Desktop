unit UManEmpresa;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls, UClassGlobal, UClassEmpresa,
  cxContainer, cxDBEdit, cxTextEdit,  cxDBLookupComboBox, Vcl.Mask,
  JvDBControls, JvDBCombobox, FireDAC.Comp.Client,
  JvSelectDirectory, UPrincipalForm, cxGraphics, cxControls, cxLookAndFeels,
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
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinscxPCPainter,
  System.IniFiles, System.StrUtils, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxSpinEdit, cxTimeEdit, JvSpin, JvDBSpinEdit,
  Winapi.Windows, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmManEmpresa = class(TFrmManPadrao)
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
    Label14: TLabel;
    dbedtEMP_CELULAR: TcxDBTextEdit;
    Label15: TLabel;
    dbedtEMP_EMAIL: TcxDBTextEdit;
    Label16: TLabel;
    dbedtEMP_CONTATO: TcxDBTextEdit;
    cbbEMP_CIDADE: TcxDBLookupComboBox;
    Label18: TLabel;
    lbUF: TLabel;
    Label19: TLabel;
    lbCodMunicipio: TLabel;
    dlgOpen: TOpenDialog;
    JvSelectDirectory1: TJvSelectDirectory;
    btnChaveOffLine: TBitBtn;
    Label124: TLabel;
    dbmskEMP_CPF_RESPONSAVEL: TcxDBMaskEdit;
    chckEMP_VALIDAR_LICENCA: TcxDBCheckBox;
    Label154: TLabel;
    grpEmpresa: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    dbedtEMP_FANTASIA: TcxDBTextEdit;
    dbedtEMP_RAZAO_SOCIAL: TcxDBTextEdit;
    dbedtEMP_IE: TcxDBTextEdit;
    dbedtEMP_DT_INSTITUICAO: TJvDBDateEdit;
    dbcbbEMP_TIPO_PESSOA: TJvDBComboBox;
    Label22: TLabel;
    btnConsultarCNPJCPF: TSpeedButton;
    dbedtEMP_CNPJ: TcxDBMaskEdit;
    Label4: TLabel;
    pnlTopo: TPanel;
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

    procedure dbedtEMP_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_TELEFONEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_FAXKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtEMP_CEPExit(Sender: TObject);
    procedure cbbEMP_CIDADEExit(Sender: TObject);
    procedure btnChaveOffLineClick(Sender: TObject);
    procedure chckEMP_VALIDAR_LICENCAClick(Sender: TObject);
    procedure dbcbbEMP_TIPO_PESSOAChange(Sender: TObject);
    procedure btnConsultarCNPJCPFClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure FormatarCampos();
    procedure AjustarControlesTela(pSituacao: string);
    procedure CarregarDadosCidade();

    procedure ImportarDadosEmpresa();

  public
    { Public declarations }
  end;

var
  FrmManEmpresa: TFrmManEmpresa;
  vCNPJ, vIE, vCEP, vPodeValidar: String;
  vEmpresaLogada: Integer;

implementation

{$R *.dfm}

uses UDMEmpresa, UClassCidade,
  UDMBase, UDMCidade, UManConsultaCPF, UManConsultaCNPJ, UDMImportarDados;

procedure TFrmManEmpresa.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    btnChaveOffLine.Visible := not(TGlobal.GetInstance.getConexaoInternet) and (TGlobal.GetInstance.UsuarioParmasoft);
    pnlDados.Enabled := True;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));

    dbcbbEMP_TIPO_PESSOAChange(Self);

    dbedtEMP_CNPJ.SetFocus;

    vCNPJ := DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.Value;
    vCEP := DMEmpresa.fdqryTB_EMPRESAEMP_CEP.Value;

    CarregarDadosCidade();

    FormatarCampos();

    if (dbedtEMP_DT_INSTITUICAO.Date = 0) then
      DMEmpresa.fdqryTB_EMPRESAEMP_DT_INSTITUICAO.Value := getNow;

    // Conf Cadastros
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbEMP_TIPO_PESSOA.SetFocus;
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

procedure TFrmManEmpresa.btnChaveOffLineClick(Sender: TObject);
begin
  inherited;
  UClassEmpresa.GravarSerial(DMEmpresa.fdqryTB_EMPRESAEMP_ID.AsInteger, TGlobal.GetInstance.Criptografa(DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString, 7));
end;

procedure TFrmManEmpresa.btnConfirmarClick(Sender: TObject);
var
  vHintEmp: THintWindow;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Empresa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassEmpresa.FinalizarCadastro('CON', Acao);

    // CARREGAR PARÂMETROS DO SISTEMA
    vHintEmp := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO PARAMETROS DO SISTEMA...', 1000);
    try
      TGlobal.GetInstance.CarregarParametrosSistema();
    finally
      FreeAndNil(vHintEmp);
    end;

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMEmpresa.fdqryTB_EMPRESA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEmpresa.btnConsultarCNPJCPFClick(Sender: TObject);
begin
  inherited;
  if (DMEmpresa.fdqryTB_EMPRESAEMP_TIPO_PESSOA.AsString = 'F') then
  begin
    // Consultar CPF
    try
      FrmManConsultaCPF := TFrmManConsultaCPF.Create(Self, 'IMP', ParametroAbertura);
      FrmManConsultaCPF.edtCPF.Text := Trim(dbedtEMP_CNPJ.Text);

      if (FrmManConsultaCPF.ShowModal = mrOk) then
      begin
        DMEmpresa.fdqryTB_EMPRESAEMP_RAZAO_SOCIAL.AsString := FrmManConsultaCPF.ACBrConsultaCPF.Nome;
        DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString     := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCPF.ACBrConsultaCPF.CPF);
      end;
    finally
      FrmManConsultaCPF.Release;
    end;
  end
  else
  if (DMEmpresa.fdqryTB_EMPRESAEMP_TIPO_PESSOA.AsString = 'J') then
  begin
  // Consultar CNPJ
    try
      FrmManConsultaCNPJ := TFrmManConsultaCNPJ.Create(Self, 'IMP', ParametroAbertura);
      FrmManConsultaCNPJ.medtCNPJ.Text := Trim(dbedtEMP_CNPJ.Text);
      if (FrmManConsultaCNPJ.ShowModal = mrOk) then
      begin
        DMEmpresa.fdqryTB_EMPRESAEMP_RAZAO_SOCIAL.AsString     := FrmManConsultaCNPJ.ACBrConsultaCNPJ.RazaoSocial;
        DMEmpresa.fdqryTB_EMPRESAEMP_FANTASIA.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Fantasia;
        DMEmpresa.fdqryTB_EMPRESAEMP_ENDERECO.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Endereco;
        DMEmpresa.fdqryTB_EMPRESAEMP_NUMERO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Numero;
        DMEmpresa.fdqryTB_EMPRESAEMP_COMPLEMENTO.AsString      := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Complemento;
        DMEmpresa.fdqryTB_EMPRESAEMP_BAIRRO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Bairro;
        DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString              := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CEP);
      end;
    finally
      FrmManConsultaCNPJ.Release;
    end;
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

procedure TFrmManEmpresa.chckEMP_VALIDAR_LICENCAClick(Sender: TObject);
var
  vSenhaLicenca, ArqINI: string;
  INI : TIniFile ;
begin
  inherited;

  vSenhaLicenca := inputBox('Verificar licença do cliente?',
                            #31 +
                            'Password'
                            ,'');

  if not(vSenhaLicenca = 'gestor2020') then
  begin
    DMEmpresa.fdqryTB_EMPRESA.Cancel;
    DMEmpresa.fdqryTB_EMPRESA.Edit;;
    MessageDlg('SENHA INVÁLIDA.', mtError, [mbOK], 0);
    Exit;
  end;

  ArqINI := (ExtractFilePath(Application.ExeName) + '\Conf.ini');

  INI := TIniFile.Create(ArqINI);
  try
    INI.WriteString('CONFIGURACAO', 'Validar', IfThen(chckEMP_VALIDAR_LICENCA.Checked = True, 'S', 'N'));
  finally
    INI.Free ;
  end;
end;

procedure TFrmManEmpresa.dbcbbEMP_TIPO_PESSOAChange(Sender: TObject);
begin
  inherited;
  if (DMEmpresa.fdqryTB_EMPRESAEMP_TIPO_PESSOA.AsString = 'J') then
    dbedtEMP_CNPJ.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbedtEMP_CNPJ.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManEmpresa.dbedtEMP_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  vCEP := dbedtEMP_CEP.Text;
  FormatarCampos;

  if (DMEmpresa.fdqryTB_EMPRESAEMP_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMEmpresa.fdqryTB_EMPRESAEMP_ENDERECO.AsString    := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False)));
        DMEmpresa.fdqryTB_EMPRESAEMP_COMPLEMENTO.AsString := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False)));

        DMEmpresa.fdqryTB_EMPRESAEMP_BAIRRO.AsString      := UpperCase(Trim(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False)));

        pCidade := UpperCase(Trim(DMBase.ACBrCEP.Enderecos[i].Municipio));
        pEstado := UpperCase(Trim(DMBase.ACBrCEP.Enderecos[i].UF));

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
            DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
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
//  if (dbedtEMP_CNPJ.Text <> EmptyStr) then
//    dbedtEMP_CNPJ.Text := TGlobal.getInstance.FormatarCampo('CNPJ', dbedtEMP_CNPJ.Text);

  if (dbedtEMP_CEP.Text <> EmptyStr) then
    dbedtEMP_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtEMP_CEP.Text);
end;

procedure TFrmManEmpresa.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) then
  begin
     ImportarDadosEmpresa;
     Exit;
  end;

  if (KEY = VK_F3) then
  begin
    btnConsultarCNPJCPFClick(Sender);
    Exit;
  end;
end;

procedure TFrmManEmpresa.FormShow(Sender: TObject);
begin
  inherited;
  try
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

procedure TFrmManEmpresa.ImportarDadosEmpresa;
var
  Query: TFDQuery;
begin
  //Conecto no banco da nova emrpesa
  DMImportarDados.ConectarBancoParmasoft;

    Query := TFDQuery.Create(nil);
    try
      Query.Connection := DMImportarDados.fdconBaseParmasoft;
      Query.Transaction := DMImportarDados.fdtrnsBaseParmasoft;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' select first 1 *                                        ');
      Query.SQL.Add(' from tb_empresa                                         ');
      Query.SQL.Add(' where                                                   ');
      Query.SQL.Add('     (coalesce(tb_empresa.emp_status, ''A'') <> ''I'')   ');
      Query.SQL.Add(' order by tb_empresa.emp_id                              ');
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        if (Length(Trim(Query.FieldByName('EMP_CNPJ').AsString)) = 11) then
          DMEmpresa.fdqryTB_EMPRESAEMP_TIPO_PESSOA.AsString := 'F'
        else
          DMEmpresa.fdqryTB_EMPRESAEMP_TIPO_PESSOA.AsString := 'J';

        DMEmpresa.fdqryTB_EMPRESAEMP_CNPJ.AsString := Query.FieldByName('EMP_CNPJ').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_IE.AsString := Query.FieldByName('EMP_IE').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_RAZAO_SOCIAL.AsString := Query.FieldByName('EMP_RAZAO_SOCIAL').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_FANTASIA.AsString := Query.FieldByName('EMP_FANTASIA').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_CEP.AsString := Query.FieldByName('EMP_CEP').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_ENDERECO.AsString := Query.FieldByName('EMP_ENDERECO').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_NUMERO.AsString := Query.FieldByName('EMP_NUMERO').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_COMPLEMENTO.AsString := Query.FieldByName('EMP_COMPLEMENTO').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_BAIRRO.AsString := Query.FieldByName('EMP_BAIRRO').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_CIDADE.AsString := Query.FieldByName('EMP_CIDADE').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_CONTATO.AsString := Query.FieldByName('EMP_CONTATO').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_CPF_RESPONSAVEL.AsString := Query.FieldByName('EMP_CPF_RESPONSAVEL').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_EMAIL.AsString := Query.FieldByName('EMP_EMAIL').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_TELEFONE.AsString := Query.FieldByName('EMP_TELEFONE').AsString;
        DMEmpresa.fdqryTB_EMPRESAEMP_CELULAR.AsString := Query.FieldByName('EMP_CELULAR').AsString;
      end;
      Query.Close;
    finally
      FreeAndNil(Query);
    end;

  //Desconecto
  DMImportarDados.DesconectarBancoParmasoft;

end;

function TFrmManEmpresa.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CNPJ/CPF', dbedtEMP_CNPJ.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtEMP_CNPJ.SetFocus;
    Result := False;
    Exit;
  end;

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
