unit UManAgendarEnvio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxControls, cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxButtons, Vcl.ComCtrls,
  Vcl.ExtCtrls, cxMemo, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  cxCurrencyEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit, JvExStdCtrls, JvCombobox,
  JvDBCombobox, Vcl.Buttons, UDMAgendarEnvio, cxCustomData, cxTL,
  cxTLdxBarBuiltInMenu, cxInplaceContainer, cxDBTL, cxTLData, UClassAgendarEnvio,
  UClassGlobal, dxSkinscxPCPainter, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  UManPesquisaRelatorio, cxImageComboBox, dxGDIPlusClasses, cxCheckBox,
  dxDateRanges, cxImage, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, dxLayoutControl, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, JvBaseDlg,
  JvSelectDirectory, dxSkinWXI;

type
  TFrmManAgendarEnvio = class(TFrmManPadrao)
    pnlTop: TPanel;
    grpDadosAgendamento: TGroupBox;
    lbl2: TLabel;
    lbl10: TLabel;
    lbl17: TLabel;
    dbcbbAGD_STATUS: TJvDBComboBox;
    dbedtAGD_ID: TcxDBTextEdit;
    dbedtAGD_DESCRICAO: TcxDBTextEdit;
    grpDadosEnvio: TGroupBox;
    Label1: TLabel;
    dbcbbAGD_TIPO_ENVIO: TJvDBComboBox;
    pnlDiario: TPanel;
    Label20: TLabel;
    dbedtAGD_HORA: TcxDBTimeEdit;
    pnlSemanal: TPanel;
    Label4: TLabel;
    dbcbbAGD_DIA: TJvDBComboBox;
    pnlMensal: TPanel;
    Label10: TLabel;
    dbedtAGD_DIA: TcxDBCurrencyEdit;
    pnlAnual: TPanel;
    grpDestinatario: TGroupBox;
    dbmmoAGD_DESTINATARIOS: TcxDBMemo;
    grpEmail: TGroupBox;
    lbl6: TLabel;
    dbmmoAGD_MENSAGEM: TcxDBMemo;
    grpRelatorios: TGroupBox;
    pnlControlesItens: TPanel;
    btnExcluirItem: TcxButton;
    btnIncluirItem: TcxButton;
    cxgrdRelatorios: TcxGrid;
    cxgrdbtblvwUnidade: TcxGridDBTableView;
    cxgrdbtblvwUnidadeAGDR_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwUnidadeNOME: TcxGridDBColumn;
    cxgrdbtblvwUnidadeDESCRICAO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    lblAvisoMotivo: TLabel;
    cxgrdbtblvwUnidadeAGDR_RELATORIOARQUIVO: TcxGridDBColumn;
    cxgrdbtblvwUnidadeNOME_PASTA: TcxGridDBColumn;
    tsEnvio: TTabSheet;
    tsAuditoria: TTabSheet;
    btnEnviarEmail: TcxButton;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    Label2: TLabel;
    lbl3: TLabel;
    Label3: TLabel;
    pgcAuditoria: TPageControl;
    tsSimples: TTabSheet;
    pnlAudSimples: TPanel;
    pnlPesquisa: TPanel;
    Label36: TLabel;
    edtPesquisa: TcxTextEdit;
    cxgrdAuditoriaSimples: TcxGrid;
    cxgrdbtblvwAuditoriaSimples: TcxGridDBTableView;
    cxgrdbtblvwAuditoriaSimplesAUD_ACAO: TcxGridDBColumn;
    cxgrdbtblvwAuditoriaSimplesAUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbtblvwAuditoriaSimplesAUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbtblvwAuditoriaSimplesAUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbtblvwAuditoriaSimplesAUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdbtblvwAuditoriaSimplesAUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbtblvwAuditoriaSimplesUSU_NOME: TcxGridDBColumn;
    cxgrdbtblvwAuditoriaSimplesAUD_TABELA_DESC: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    tsAgrupada: TTabSheet;
    Panel7: TPanel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwAuditoria: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    pnlEnvio: TPanel;
    cxgrdEnvios: TcxGrid;
    cxgrdbtblvwEnvios: TcxGridDBTableView;
    cxGridLevel4: TcxGridLevel;
    pnlDireita: TPanel;
    GroupBox1: TGroupBox;
    dbmmoENV_RELATORIOS: TcxDBMemo;
    GroupBox2: TGroupBox;
    dbmmoENV_DESTINATARIOS: TcxDBMemo;
    cxgrdbtblvwEnviosENV_ID: TcxGridDBColumn;
    cxgrdbtblvwEnviosENV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbtblvwEnviosENV_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwEnviosUSU_NOME: TcxGridDBColumn;
    Label5: TLabel;
    dbedtAGD_DIA2: TcxDBCurrencyEdit;
    Label6: TLabel;
    dbedtAGD_MES: TcxDBCurrencyEdit;
    tmrfechar: TTimer;
    grpOpcoesEnvio: TGroupBox;
    dbchkAGD_XML_MES_ANTERIOR: TcxDBCheckBox;
    dbchkAGD_ENVIAR_SPED: TcxDBCheckBox;
    dbchkAGD_ENVIAR_SPED_PISCOFINS: TcxDBCheckBox;
    dbchkAGD_ENVIAR_SINTEGRA: TcxDBCheckBox;
    pnlTopEmail: TPanel;
    Label80: TLabel;
    dbcbbAGD_USUARIO: TcxDBLookupComboBox;
    dbedtAGD_USUARIO: TJvDBComboEdit;
    lbl4: TLabel;
    dbedtAGD_ASSUNTO: TcxDBTextEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    gpSomenteSalvar: TGroupBox;
    dbedtAGD_SALVAR_XMLS: TJvDBComboEdit;
    JvSelectDirectory1: TJvSelectDirectory;
    pgcDestinatarios: TPageControl;
    tsEmails: TTabSheet;
    tsWhatsApp: TTabSheet;
    GroupBox3: TGroupBox;
    Label7: TLabel;
    dbmmoAGD_DESTINATARIOS_WHATSAPP: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbAGD_TIPO_ENVIOChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure edtPesquisaPropertiesChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tmrfecharTimer(Sender: TObject);
    procedure dbedtAGD_USUARIOButtonClick(Sender: TObject);
    procedure dbedtAGD_SALVAR_XMLSButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: string);
    procedure PosicionarBotoes();
    procedure CarregarDadosUsuario;
    var
      vPodeEnviarEmail: boolean;

  public
    { Public declarations }
  end;
  TcxGridTableControllerAccess = class (TcxGridTableController);
var
  FrmManAgendarEnvio: TFrmManAgendarEnvio;
  vListaDestinatarios: TStringList;

implementation

{$R *.dfm}

uses UClassAuditoria, UDMUsuario, UClassUsuario, UntPesquisar, UMsgAlerta;

{ TFrmManAgendarEnvio }

procedure TFrmManAgendarEnvio.AjustarControleTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    vListaDestinatarios := TStringList.Create;
    vListaDestinatarios.Text := DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_DESTINATARIOS.AsString;
    AjustarControleTela('TIPO');

    grpDadosAgendamento.Enabled := (Acao= 'I') or (Acao = 'A');
    grpDadosEnvio.Enabled := (Acao= 'I') or (Acao = 'A');
    dbedtAGD_ASSUNTO.Properties.ReadOnly := not((Acao= 'I') or (Acao = 'A'));
    dbmmoAGD_MENSAGEM.Properties.ReadOnly := not((Acao= 'I') or (Acao = 'A'));
    dbmmoAGD_DESTINATARIOS.Properties.ReadOnly := not((Acao= 'I') or (Acao = 'A'));
    pnlControlesItens.Visible := (Acao= 'I') or (Acao = 'A');
    btnIncluirItem.Visible := (Acao= 'I') or (Acao = 'A');
    btnExcluirItem.Visible := (Acao= 'I') or (Acao = 'A');
    btnEnviarEmail.Visible := (Acao= 'I') or (Acao = 'A') or (Acao = 'V');
    pgcManutencao.ActivePage := tsDadosPrincipais;

    if (Acao= 'I') or (Acao = 'A') then
      dbcbbAGD_STATUS.SetFocus;
  end
  else
  if (pSituacao = 'TIPO') then
  begin
    pnlDiario.SendToBack;
    pnlSemanal.SendToBack;
    pnlMensal.SendToBack;
    pnlAnual.SendToBack;
    pnlDiario.Visible := False;
    pnlSemanal.Visible := False;
    pnlMensal.Visible := False;
    pnlAnual.Visible := False;

    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'D') then
    begin
      pnlDiario.Visible := True;
      pnlDiario.BringToFront;
      dbchkAGD_XML_MES_ANTERIOR.caption := 'Enviar XMLs do dia anterior';

    end
    else
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'S') then
    begin
      pnlSemanal.Visible := True;
      pnlSemanal.BringToFront;
    end
    else
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'M') then
    begin
      pnlMensal.Visible := True;
      pnlMensal.BringToFront;
      dbchkAGD_XML_MES_ANTERIOR.caption := 'Enviar XMLs do mês anterior';
    end
    else
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'A') then
    begin
      pnlAnual.Visible := True;
      pnlAnual.BringToFront;
    end;
    dbchkAGD_ENVIAR_SINTEGRA.visible := (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'M');
    dbchkAGD_ENVIAR_SPED.visible := (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'M');
    dbchkAGD_ENVIAR_SPED_PISCOFINS.visible := (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'M');

    grpOpcoesEnvio.Visible := (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'M')
    or (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'D');

  end;
end;

procedure TFrmManAgendarEnvio.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    //Pra não pedir a msg de cancelamento quanto tiver nf-e pendente, e fechar direto, com todos os tramites legais do sistema
    if vPodeEnviarEmail then
    begin
      if (((Acao = 'A') or (Acao = 'I'))
      and (MessageDlg('Deseja cancelar ' + iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Agendamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
          Exit;

    end;

    UClassAgendarEnvio.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAgendarEnvio.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Agendamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassAgendarEnvio.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAgendarEnvio.btnEnviarEmailClick(Sender: TObject);
var Empresa: Integer;
begin
  inherited;
  try
    if DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TODAS_EMPRESAS.asString = 'S' then
    begin
         DMAgendarEnvio.fdqryLISTA_EMPRESAS.close;
         DMAgendarEnvio.fdqryLISTA_EMPRESAS.open;
         while not DMAgendarEnvio.fdqryLISTA_EMPRESAS.eof do
         begin
             Empresa := DMAgendarEnvio.fdqryLISTA_EMPRESASEMP_ID.AsInteger;
             UClassAgendarEnvio.EnviarEmail(Empresa);
             DMAgendarEnvio.fdqryLISTA_EMPRESAS.next;
         end;
         MessageDlg('E-mails enviados com sucesso!', mtInformation, [mbOK], 0);
         DMAgendarEnvio.fdqryLISTA_ENVIO_RELATORIO.Refresh;
         btnConfirmar.Click;
    end
    else
    if (UClassAgendarEnvio.EnviarEmail(ParametroAbertura.pInteger02)) then
    begin
      DMAgendarEnvio.fdqryLISTA_ENVIO_RELATORIO.Refresh;
      MessageDlg('E-mail enviado com sucesso!', mtInformation, [mbOK], 0);
      btnConfirmar.Click;
    end;
  except
    on E : Exception do
    begin
      MessageDlg('Erro ao enviar e-mail: ' +  E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAgendarEnvio.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOSAGDR_SEQUENCIA.AsInteger > 0) then
      exit;
    UClassAgendarEnvio.ExcluirRelatorio;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAgendarEnvio.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPesquisaRelatorio, FrmManPesquisaRelatorio);
  try
    if (FrmManPesquisaRelatorio.ShowModal = mrOk) then
    begin
      UClassAgendarEnvio.IncluirRelatorio(FrmManPesquisaRelatorio.vRelatorio, FrmManPesquisaRelatorio.vNomeRel);
      DMAgendarEnvio.fdqryLISTA_AGENDAR_RELATORIOS.Refresh;
    end;
  finally
    FreeAndNil(FrmManPesquisaRelatorio);
  end;
end;

procedure TFrmManAgendarEnvio.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  if not(StrToIntDef(dbedtAGD_USUARIO.Text, 0) > 0) then
    Exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(StrToIntDef(dbedtAGD_USUARIO.Text, 0));
  try
    if ((Acao = 'I') or (Acao = 'A'))  and (vUsuario.UsuId = 0) then
    begin
      MessageDlg('Usuário não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_USUARIO.Clear;
      dbedtAGD_USUARIO.SetFocus;
      Exit;
    end;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManAgendarEnvio.dbcbbAGD_TIPO_ENVIOChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela('TIPO');
end;

procedure TFrmManAgendarEnvio.dbedtAGD_SALVAR_XMLSButtonClick(Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_SALVAR_XMLS.AsString :=  JvSelectDirectory1.Directory;
end;

procedure TFrmManAgendarEnvio.dbedtAGD_USUARIOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuário';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_USUARIO.Asinteger := DMUsuario.fdqryPESQUISA_USUARIOUSU_ID.AsInteger;
      CarregarDadosUsuario;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManAgendarEnvio.edtPesquisaPropertiesChange(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwAuditoriaSimples.DataController.FindCriteria.text:=(edtPesquisa.Text);
end;

procedure TFrmManAgendarEnvio.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassUsuario.FecharQueryPesquisa;
  FreeAndNil(vListaDestinatarios);
end;

procedure TFrmManAgendarEnvio.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Visible) then
      btnIncluirItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Visible) then
      btnExcluirItem.Click
    else
    if (Key = VK_F5) and (btnEnviarEmail.Visible) then
      btnEnviarEmail.Click;
  end;
end;

procedure TFrmManAgendarEnvio.FormShow(Sender: TObject);
begin
  inherited;
  try
    //Seto a variavel pra enviar o e-mail se tiver tudo certo
    vPodeEnviarEmail := True;

    PosicionarBotoes;
    UClassUsuario.AbrirQueryPesquisa;
    UClassAgendarEnvio.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
    tmrfechar.Enabled := (ParametroAbertura.pString01 = 'ENVIAR');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgendarEnvio.fdqryTB_AGENDAR_ENVIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAgendarEnvio.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_AGENDAR_ENVIO', DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ID.AsString, DMAgendarEnvio.fdtrnsAgendarEnvio);
  end;
end;

procedure TFrmManAgendarEnvio.PosicionarBotoes;
begin
  btnFechar.Left := 0;
  btnConfirmar.Left := 0;
  btnSalvar.Left := 0;
  btnCancelar.Left := 0;
  btnEnviarEmail.Left := 0;
  btnProximo.Left := 0;
end;

procedure TFrmManAgendarEnvio.tmrfecharTimer(Sender: TObject);
var
  vSintegra, vSped, vSpedPisCofins, vMsg: String;
  pEmpresa: Integer;
begin
  inherited;
  vMsg := EmptyStr;
  if (ParametroAbertura.pString01 = 'ENVIAR') and (btnEnviarEmail.Visible) then
  begin
    ParametroAbertura.pString01 := EmptyStr;
    tmrfechar.Enabled := False;
    // Se for mensal e estiver marcado para enviar XML
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_TIPO_ENVIO.AsString = 'M') then
    begin
      if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_XML_MES_ANTERIOR.AsString = 'S') then
      begin
        if UClassAgendarEnvio.VerificaSeTemNFePendentes then
        begin
          FrmMsgAlerta := TFrmMsgAlerta.Create(nil, 'Existe(m) notas fiscais pendentes de retorno. E-Mail não será enviado', 'ALERTA');
          try
            FrmMsgAlerta.ShowModal;
          finally
            FreeAndNil(FrmMsgAlerta);
            vPodeEnviarEmail := False;
          end;
        end;
      end;
    end;

    // se não existir o arquivo não envia o e-mail
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SINTEGRA.AsString = 'S') then
    begin
      pEmpresa := TGlobal.GetInstance.EmpId;
      vSintegra := UClassAgendarEnvio.RetornarSintegra(pEmpresa);
      if not(FileExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + 'Sintegra\' + vSintegra)) then
      begin
        vPodeEnviarEmail := False;
        vMsg := 'SINTEGRA não foi gerado.';
      end;
    end;

    // se não existir o arquivo não envia o e-mail
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SPED.AsString = 'S') then
    begin
      pEmpresa := TGlobal.GetInstance.EmpId;
      vSped := UClassAgendarEnvio.RetornarSpedFiscal(pEmpresa);
      if not(FileExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + vSped)) then
      begin
        vPodeEnviarEmail := False;
        if (vMsg = EmptyStr) then
          vMsg := 'SPED FISCAL não foi gerado.'
        else
          vMsg := vMsg + SLineBreak  + 'SPED FISCAL não foi gerado.';
      end;
    end;

    // se não existir o arquivo não envia o e-mail
    if (DMAgendarEnvio.fdqryTB_AGENDAR_ENVIOAGD_ENVIAR_SPED_PISCOFINS.AsString = 'S') then
    begin
      pEmpresa := TGlobal.GetInstance.EmpId;
      vSpedPisCofins := UClassAgendarEnvio.RetornarSpedPisCofins(pEmpresa);
      if not(FileExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + vSpedPisCofins)) then
      begin
        vPodeEnviarEmail := False;
        if (vMsg = EmptyStr) then
          vMsg := 'SPED CONTRIBUIÇÕES não foi gerado.'
        else
          vMsg := vMsg + SLineBreak  + 'SPED CONTRIBUIÇÕES não foi gerado.';
      end;
    end;

    if not(vMsg = EmptyStr) then
    begin
      FrmMsgAlerta := TFrmMsgAlerta.Create(nil, SLineBreak +
                                                vMsg +
                                                SLineBreak  +
                                                'E-Mail não será enviado.', 'ALERTA');
      try
        FrmMsgAlerta.ShowModal;
      finally
        FreeAndNil(FrmMsgAlerta);
        vPodeEnviarEmail := False;
      end;
    end;

    if vPodeEnviarEmail then
      btnEnviarEmail.Click
    else
      btnCancelar.Click;
  end;
end;

function TFrmManAgendarEnvio.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÂO', dbedtAGD_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtAGD_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
