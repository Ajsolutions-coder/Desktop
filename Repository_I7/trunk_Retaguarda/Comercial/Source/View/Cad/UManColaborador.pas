unit UManColaborador;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer,
  cxDBLookupComboBox,
  JvDBCombobox, JvDBControls, cxTextEdit, cxDBEdit,
  Data.DB, cxGridLevel,
  cxGridDBTableView, cxGrid,
  UClassAuditoria, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, cxSpinEdit,
  cxTimeEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, JvBaseEdits, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinscxPCPainter, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TfrmManColaborador = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    Label23: TLabel;
    Label25: TLabel;
    btnConsultarCNPJCPF: TSpeedButton;
    dbedtCOL_APELIDO: TcxDBTextEdit;
    dbedtCOL_NOME: TcxDBTextEdit;
    dbedtCOL_CPF: TcxDBTextEdit;
    dbedtCOL_RG: TcxDBTextEdit;
    dbedtCOL_ID: TcxDBTextEdit;
    edtCOL_DT_CADASTRO: TJvDBDateEdit;
    dbcbbCOL_STATUS: TJvDBComboBox;
    edtCOL_DT_NASCIMENTO: TJvDBDateEdit;
    dbedtCOL_PROFISSAO: TcxDBTextEdit;
    dbedtCOL_ESTADO_CIVIL: TcxDBTextEdit;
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
    dbedtCOL_ENDERECO: TcxDBTextEdit;
    dbedtCOL_COMPLEMENTO: TcxDBTextEdit;
    dbedtCOL_NUMERO: TcxDBTextEdit;
    dbedtCOL_BAIRRO: TcxDBTextEdit;
    dbedtCOL_CEP: TcxDBTextEdit;
    dbcbbCOL_CIDADE: TcxDBLookupComboBox;
    tsAuditoria: TTabSheet;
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
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtCOL_CARTEIRA_TRABALHO: TcxDBTextEdit;
    Label14: TLabel;
    dbedtCOL_SERIE: TcxDBTextEdit;
    Label15: TLabel;
    dbedtCOL_PIS: TcxDBTextEdit;
    Label16: TLabel;
    dbedtCOL_TITULO_ELEITOR: TcxDBTextEdit;
    Label20: TLabel;
    dbedtCOL_TITULO_ZONA: TcxDBTextEdit;
    Label22: TLabel;
    dbedtCOL_TITULO_SECAO: TcxDBTextEdit;
    Label24: TLabel;
    GroupBox1: TGroupBox;
    Label26: TLabel;
    Label28: TLabel;
    Label31: TLabel;
    dbedtCOL_RAZAO_SOCIAL_REGISTRADA: TcxDBTextEdit;
    dbedtCOL_DATA_ADMISSAO: TJvDBDateEdit;
    Label36: TLabel;
    dbedtCOL_DATA_AFASTAMENTO: TJvDBDateEdit;
    dbedtCOL_HORARIO_ENTRADA: TcxDBTimeEdit;
    Label37: TLabel;
    dbedtCOL_HORARIO_SAIDA: TcxDBTimeEdit;
    Label27: TLabel;
    dbedtCOL_INTERVALO_INCIAIL: TcxDBTimeEdit;
    Label29: TLabel;
    dbedtCOL_INTERVALO_FINAL: TcxDBTimeEdit;
    dbedtCOL_CARTAO_PONTO: TcxDBTextEdit;
    Label30: TLabel;
    lbl64: TLabel;
    dbedtCOL_SALARIO: TJvDBCalcEdit;
    dbedtCOL_SALARIO_VALOR: TJvDBCalcEdit;
    lbl62: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbCOL_CIDADEExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtCOL_CPFExit(Sender: TObject);
    procedure dbedtCOL_SALARIOExit(Sender: TObject);
  private
    { Private declarations }
  procedure CarregarDadosCidade;
  procedure AjustarControlesTela;
  function ValidarCampos(var mensagem: string): Boolean;
  procedure FormatarCampos;

  public
    { Public declarations }
  end;

var
  frmManColaborador: TfrmManColaborador;
  vCPF, vCEP : String;

implementation

{$R *.dfm}

uses UDMColaborador, UClassColaborador, UClassGlobal, UClassCidade, UDMAuditoria;

procedure TfrmManColaborador.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;
  vCPF := DMColaborador.fdqryTB_COLABORADORCOL_CPF.Value;
  CarregarDadosCidade();
  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  dbcbbCOL_STATUS.SetFocus;
end;


procedure TfrmManColaborador.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Colaborador?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassColaborador.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_COLABORADOR), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManColaborador.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Colaborador?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassColaborador.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_Colaborador), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaborador.FormatarCampos;
begin
  if dbedtCOL_CPF.Text <> EmptyStr then
    dbedtCOL_CPF.Text := TGlobal.getInstance.FormatarCampo('CPF', dbedtCOL_CPF.Text);

  if dbedtCOL_CEP.Text <> EmptyStr then
  begin
    dbedtCOL_CEP.Text := TGlobal.getInstance.FormatarCampo('CEP', dbedtCOL_CEP.Text);
  end;
end;

procedure TfrmManColaborador.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManColaborador.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Colaborador';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_COLABORADOR', 'col_empresa');

    UClassColaborador.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_Colaborador), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TfrmManColaborador.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_COLABORADOR', DMColaborador.fdqryTB_COLABORADORCOL_ID.AsString, DMColaborador.transColaborador);
  end;
end;

procedure TfrmManColaborador.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMColaborador.fdqryTB_COLABORADORCOL_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMColaborador.fdqryTB_COLABORADORCOL_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCOLABORADOR.fdqryTB_COLABORADORCOL_CEP.AsString = EmptyStr)then
      DMColaborador.fdqryTB_COLABORADORCOL_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMCOLABORADOR.fdqryTB_COLABORADORCOL_CIDADE.Clear;
      dbcbbCOL_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TfrmManColaborador.dbcbbCOL_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_COLABORADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaborador.dbedtCOL_CPFExit(Sender: TObject);
begin
  inherited;
  FormatarCampos();
end;

procedure TfrmManColaborador.dbedtCOL_SALARIOExit(Sender: TObject);
begin
  inherited;
  if (DMColaborador.fdqryTB_COLABORADORCOL_SALARIO.AsCurrency > 0) then
    DMColaborador.fdqryTB_COLABORADORCOL_SALARIO_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((TGlobal.GetInstance.EmpVlrSalarioMinimo * DMColaborador.fdqryTB_COLABORADORCOL_SALARIO.AsCurrency) / 100, 2)
  else
    DMColaborador.fdqryTB_COLABORADORCOL_SALARIO.AsCurrency := 0;
end;

function TFrmManColaborador.ValidarCampos(var mensagem: string): Boolean;
begin
  if UClassColaborador.ExisteCPF(DMColaborador.fdqryTB_COLABORADORCOL_ID.AsInteger, vCPF) then
  begin
    MessageBox(Handle, 'CPF JÁ CADASTRADO', '<<<   Mensagem de Sistema   >>>', MB_OK + MB_ICONSTOP);
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMColaborador.fdqryTB_COLABORADORCOL_CPF.Clear;
    dbedtCOL_CPF.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtCOL_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOL_NOME.SetFocus;
    Result := False;
    Exit;
  end;

//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtCOL_ENDERECO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtCOL_ENDERECO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtCOL_NUMERO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtCOL_NUMERO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtCOL_BAIRRO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtCOL_BAIRRO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbCOL_CIDADE.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbcbbCOL_CIDADE.SetFocus;
//    Result := False;
//    Exit;
//  end;
//
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', dbedtCOL_CEP.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtCOL_CEP.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  // Validar Cep
//  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', vCEP)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtCOL_CEP.SetFocus;
//    Result := false;
//    Exit;
//  end
//  else
//    DMColaborador.fdqryTB_COLABORADORCOL_CEP.AsString := vCEP;

  Result := True;
end;

end.
