unit UManTecnico;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer,
  cxDBLookupComboBox, Vcl.StdCtrls,
  JvDBCombobox, JvDBControls,
  cxTextEdit, cxDBEdit,
  Vcl.ComCtrls, Vcl.ExtCtrls,
  Data.DB,
  cxGridLevel,
  cxGridDBTableView, cxGrid, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, dxGDIPlusClasses, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, JvBaseEdits, JvExStdCtrls,
  JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinscxPCPainter, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, ACBrCEP, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManTecnico = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    dbedtTEC_APELIDO: TcxDBTextEdit;
    dbedtTEC_NOME: TcxDBTextEdit;
    dbedtTEC_CPF: TcxDBTextEdit;
    dbedtTEC_RG: TcxDBTextEdit;
    dbedtTEC_ID: TcxDBTextEdit;
    dbedtTEC_DT_CADASTRO: TJvDBDateEdit;
    dbcbbTEC_STATUS: TJvDBComboBox;
    dbedtTEC_DT_NASCIMENTO: TJvDBDateEdit;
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
    dbedtTEC_ENDERECO: TcxDBTextEdit;
    dbedtTEC_COMPLEMENTO: TcxDBTextEdit;
    dbedtTEC_NUMERO: TcxDBTextEdit;
    dbedtTEC_BAIRRO: TcxDBTextEdit;
    dbedtTEC_CEP: TcxDBTextEdit;
    dbcbbTEC_CIDADE: TcxDBLookupComboBox;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    dbedtTEC_TELEFONE: TcxDBTextEdit;
    dbedtTEC_FAX: TcxDBTextEdit;
    dbedtTEC_CELULAR: TcxDBTextEdit;
    dbedtTEC_EMAIL: TcxDBTextEdit;
    dbedtTEC_CONTATO: TcxDBTextEdit;
    Label22: TLabel;
    dbedtTEC_COMISSAO_PERC: TJvDBCalcEdit;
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
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    procedure dbcbbTEC_CIDADEExit(Sender: TObject);
    procedure dbedtTEC_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtTEC_CEPExit(Sender: TObject);
    procedure dbedtTEC_CPFExit(Sender: TObject);
    procedure dbedtTEC_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtTEC_NOMEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtTEC_APELIDOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtTEC_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtTEC_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtTEC_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtTEC_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtTEC_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure FormatarCampos();
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
  public
    { Public declarations }
  end;

var
  FrmManTecnico: TFrmManTecnico;
  vCPF, vCEP: String;

implementation

{$R *.dfm}

uses UDMTecnico, UClassCidade, UClassGlobal, UClassTecnico,
  UClassAuditoria, UDMAuditoria, UDMBase, UDMCidade;

{ TFrmManTecnico }

procedure TFrmManTecnico.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  vCPF := DMTecnico.fdqryTB_TECNICOTEC_CPF.AsString;
  vCEP := DMTecnico.fdqryTB_TECNICOTEC_CEP.AsString;
  CarregarDadosCidade();
  FormatarCampos();

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManTecnico.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Técnico?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassTecnico.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTecnico.fdqryTB_TECNICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTecnico.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Técnico?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTecnico.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTecnico.fdqryTB_TECNICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTecnico.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMTecnico.fdqryTB_TECNICOTEC_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMTecnico.fdqryTB_TECNICOTEC_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMTecnico.fdqryTB_TECNICOTEC_CEP.AsString = EmptyStr)then
      DMTecnico.fdqryTB_TECNICOTEC_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMTecnico.fdqryTB_TECNICOTEC_CIDADE.Clear;
      dbcbbTEC_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManTecnico.dbcbbTEC_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTecnico.dbedtTEC_APELIDOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManTecnico.dbedtTEC_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManTecnico.dbedtTEC_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  vCEP := dbedtTEC_CEP.Text;
  FormatarCampos;

  if (DMTecnico.fdqryTB_TECNICOTEC_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMTecnico.fdqryTB_TECNICOTEC_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMTecnico.fdqryTB_TECNICOTEC_ENDERECO.AsString    := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False);
        DMTecnico.fdqryTB_TECNICOTEC_COMPLEMENTO.AsString := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False);

        DMTecnico.fdqryTB_TECNICOTEC_BAIRRO.AsString      := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False);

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
            DMTecnico.fdqryTB_TECNICOTEC_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TFrmManTecnico.dbedtTEC_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManTecnico.dbedtTEC_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManTecnico.dbedtTEC_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManTecnico.dbedtTEC_CPFExit(Sender: TObject);
begin
  inherited;
  vCPF := dbedtTEC_CPF.Text;
  FormatarCampos();
end;

procedure TFrmManTecnico.dbedtTEC_CPFKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManTecnico.dbedtTEC_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManTecnico.dbedtTEC_NOMEKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManTecnico.dbedtTEC_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManTecnico.FormatarCampos;
begin
  if dbedtTEC_CPF.Text <> EmptyStr then
  begin
    dbedtTEC_CPF.Text := TGlobal.getInstance.FormatarCampo('CPF', dbedtTEC_CPF.Text);
  end;
  if dbedtTEC_CEP.Text <> EmptyStr then
  begin
    dbedtTEC_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtTEC_CEP.Text);
  end;
end;

procedure TFrmManTecnico.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManTecnico.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Cad_Tecnico';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_TECNICO', 'tec_empresa');

    UClassTecnico.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbTEC_STATUS.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTecnico.fdqryTB_TECNICO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TFrmManTecnico.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_TECNICO', DMTecnico.fdqryTB_TECNICOTEC_ID.AsString, DMTecnico.fdtrnsTecnico);
  end;
end;

function TFrmManTecnico.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtTEC_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTEC_NOME.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', vCPF)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMTecnico.fdqryTB_TECNICOTEC_CPF.Clear;
    dbedtTEC_CPF.SetFocus;
     Result := False;
    Exit;
  end
  else
    DMTecnico.fdqryTB_TECNICOTEC_CPF.AsString := vCPF;

  if UClassTecnico.ExisteCPF(DMTecnico.fdqryTB_TECNICOTEC_ID.AsInteger, vCPF) then
  begin
    mensagem := 'CPF já cadastrado ';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMTecnico.fdqryTB_TECNICOTEC_CPF.Clear;
    dbedtTEC_CPF.SetFocus;
    Result := False;
    Exit;
  end;

  // Validar Cep
  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', vCEP)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTEC_CEP.SetFocus;
    Result := false;
    Exit;
  end
  else
    DMTecnico.fdqryTB_TECNICOTEC_CEP.AsString := vCEP;

  Result := True;
end;

end.

