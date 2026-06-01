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
  dxSkinOffice2013LightGray, dxSkinscxPCPainter, cxCheckBox, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, ACBrCEP, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, cxImage, dxSkinWXI, dxUIAClasses, dxBarBuiltInMenu, cxPC;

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
    tsOcorrencia: TTabSheet;
    Panel1: TPanel;
    pnlControlesItens: TPanel;
    btnIncluirOcorrencia: TBitBtn;
    btnAlterarOcorrencia: TBitBtn;
    btnExcluirOcorrencia: TBitBtn;
    btnVisualizarOcorrencia: TBitBtn;
    cxgrdOcorrencias: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1COC_ID: TcxGridDBColumn;
    cxGridDBTableView1COC_DT_EMISSAO: TcxGridDBColumn;
    cxGridDBTableView1COC_VALOR: TcxGridDBColumn;
    cxGridDBTableView1COC_STATUS: TcxGridDBColumn;
    cxGridDBTableView1USU_NOME: TcxGridDBColumn;
    cxGridDBTableView1COC_TIPO: TcxGridDBColumn;
    cxGridDBTableView1COC_OCORRENCIA: TcxGridDBColumn;
    cxGridDBTableView1COC_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1COC_FATOR: TcxGridDBColumn;
    cxGridDBTableView1COC_JANEIRO: TcxGridDBColumn;
    cxGridDBTableView1COC_FEVEREIRO: TcxGridDBColumn;
    cxGridDBTableView1COC_MARCO: TcxGridDBColumn;
    cxGridDBTableView1COC_ABRIL: TcxGridDBColumn;
    cxGridDBTableView1COC_MAIO: TcxGridDBColumn;
    cxGridDBTableView1COC_JUNHO: TcxGridDBColumn;
    cxGridDBTableView1COC_JULHO: TcxGridDBColumn;
    cxGridDBTableView1COC_AGOSTO: TcxGridDBColumn;
    cxGridDBTableView1COC_SETEMBRO: TcxGridDBColumn;
    cxGridDBTableView1COC_OUTUBRO: TcxGridDBColumn;
    cxGridDBTableView1COC_NOVEMBRO: TcxGridDBColumn;
    cxGridDBTableView1COC_DEZEMBRO: TcxGridDBColumn;
    tsFolhasPagamentos: TTabSheet;
    Panel2: TPanel;
    Panel3: TPanel;
    btnIncluirFolhaPagto: TBitBtn;
    btnAlterarFolhaPagto: TBitBtn;
    btnExcluirFolhaPagto: TBitBtn;
    btnVisualizarFolhaPagto: TBitBtn;
    cxgrdFolhaPagto: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxgrdCadastroDBTableView1FLP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_DT_PAGAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_MES: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_ANO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_SALARIO_BASE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FLP_VALOR_TOTAL: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    btnImportarOcorrencias: TBitBtn;
    GroupBox2: TGroupBox;
    lbl10: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    Label33: TLabel;
    lbl5: TLabel;
    lbl15: TLabel;
    Label34: TLabel;
    Label13: TLabel;
    Label32: TLabel;
    Label35: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label42: TLabel;
    dbedtCOL_CC_AG_DIG: TcxDBTextEdit;
    dbedtCOL_AGENCIA: TcxDBTextEdit;
    dbedtCOL_CONTA: TcxDBTextEdit;
    dbedtCOL_AGENCIA_DIG: TcxDBTextEdit;
    dbedtCOL_CONTA_DIG: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    dbedtCOL_BANCO: TJvDBComboEdit;
    dbmskCOL_CPF: TcxDBMaskEdit;
    dbmskCOL_CEP: TcxDBMaskEdit;
    pnlImagem: TPanel;
    lblImagem: TLabel;
    imgPRD_IMAGEM: TcxDBImage;
    chckCOL_SEPARADOR: TcxDBCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbCOL_CIDADEExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtCOL_SALARIOExit(Sender: TObject);
    procedure btnVisualizarOcorrenciaClick(Sender: TObject);
    procedure btnIncluirOcorrenciaClick(Sender: TObject);
    procedure btnAlterarOcorrenciaClick(Sender: TObject);
    procedure btnExcluirOcorrenciaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImportarOcorrenciasClick(Sender: TObject);
    procedure btnVisualizarFolhaPagtoClick(Sender: TObject);
    procedure btnIncluirFolhaPagtoClick(Sender: TObject);
    procedure btnAlterarFolhaPagtoClick(Sender: TObject);
    procedure btnExcluirFolhaPagtoClick(Sender: TObject);
    procedure dbedtCOL_BANCOButtonClick(Sender: TObject);
    procedure dbedtCOL_BANCOExit(Sender: TObject);
    procedure dbedtCOL_BANCOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbmskCOL_CPFExit(Sender: TObject);
    procedure dbmskCOL_CEPExit(Sender: TObject);
  private
    { Private declarations }
  procedure CarregarDadosCidade;
  procedure CarregarDadosBanco;
  procedure AjustarControlesTela;
  function ValidarCampos(var mensagem: string): Boolean;
  procedure AbrirFormularioOcorrencia(pAcao: string);
  procedure AbrirFormularioFolhaPagto(pAcao: string);
  public
    { Public declarations }
  end;

var
  frmManColaborador: TfrmManColaborador;

implementation

{$R *.dfm}

uses UDMColaborador, UClassColaborador, UClassGlobal, UClassCidade, UDMAuditoria,
  UManColaboradorOcorrencia, UDMBase, UManFolhaPagto, UntPesquisar, UDMBanco,
  UClassBanco, UDMCidade;

procedure TfrmManColaborador.AbrirFormularioFolhaPagto(pAcao: string);
var
  AberturaFolhaPagto: TParametro;
begin
  if (DMColaborador.fdqryTB_COLABORADOR.State in [dsEdit, dsInsert]) then
  begin
    DMColaborador.fdqryTB_COLABORADOR.Post;
    DMColaborador.fdqryTB_COLABORADOR.Edit;
  end;

  if (DMColaborador.fdqryLISTA_FOLHA_PAG.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    AberturaFolhaPagto.pInteger01 := DMColaborador.fdqryLISTA_FOLHA_PAGFLP_ID.AsInteger;
    AberturaFolhaPagto.pInteger02 := DMColaborador.fdqryTB_COLABORADORCOL_ID.AsInteger;
    AberturaFolhaPagto.pTransacao := DMColaborador.transColaborador;
    FrmManFolhaPagto := TFrmManFolhaPagto.Create(Self, pAcao, AberturaFolhaPagto);
    FrmManFolhaPagto.ShowModal;
  finally
    FrmManFolhaPagto.Release;
  end;
  DMColaborador.fdqryLISTA_FOLHA_PAG.Refresh;
  cxgrdFolhaPagto.SetFocus;
end;

procedure TfrmManColaborador.AbrirFormularioOcorrencia(pAcao: string);
var
  AberturaOcorrencia: TParametro;
begin
  if (DMColaborador.fdqryTB_COLABORADOR.State in [dsEdit, dsInsert]) then
  begin
    DMColaborador.fdqryTB_COLABORADOR.Post;
    DMColaborador.fdqryTB_COLABORADOR.Edit;
  end;

  if (DMColaborador.fdqryLISTA_COL_OCOR.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    AberturaOcorrencia.pInteger01 := DMColaborador.fdqryLISTA_COL_OCORCOC_ID.AsInteger;
    AberturaOcorrencia.pInteger02 := DMColaborador.fdqryTB_COLABORADORCOL_ID.AsInteger;
    AberturaOcorrencia.pTransacao := DMColaborador.transColaborador;
    frmManColaboradorOcorrencia := TfrmManColaboradorOcorrencia.Create(Self, pAcao, AberturaOcorrencia);
    frmManColaboradorOcorrencia.ShowModal;
  finally
    frmManColaboradorOcorrencia.Release;
  end;
  DMColaborador.fdqryLISTA_COL_OCOR.Refresh;
  cxgrdOcorrencias.SetFocus;
end;

procedure TfrmManColaborador.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;
  CarregarDadosCidade();
  CarregarDadosBanco;
  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  btnIncluirOcorrencia.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarOcorrencia.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirOcorrencia.Enabled := (Acao = 'I') or (Acao = 'A');

  btnIncluirFolhaPagto.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarFolhaPagto.Enabled := (Acao = 'I') or (Acao = 'A');
  btnExcluirFolhaPagto.Enabled := (Acao = 'I') or (Acao = 'A');

  if (Acao = 'I') or (Acao = 'A') then
    dbcbbCOL_STATUS.SetFocus;
end;


procedure TfrmManColaborador.btnAlterarFolhaPagtoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioFolhaPagto('A');
end;

procedure TfrmManColaborador.btnAlterarOcorrenciaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioOcorrencia('A');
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

procedure TfrmManColaborador.btnExcluirFolhaPagtoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioFolhaPagto('E');
end;

procedure TfrmManColaborador.btnExcluirOcorrenciaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioOcorrencia('E');
end;

procedure TfrmManColaborador.btnImportarOcorrenciasClick(Sender: TObject);
begin
  inherited;
  try
    UClassColaborador.ImportarOcorrencias();
    DMColaborador.fdqryLISTA_COL_OCOR.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_Colaborador), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaborador.btnIncluirFolhaPagtoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioFolhaPagto('I');
end;

procedure TfrmManColaborador.btnIncluirOcorrenciaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioOcorrencia('I');
end;

procedure TfrmManColaborador.btnVisualizarFolhaPagtoClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioFolhaPagto('V');
end;

procedure TfrmManColaborador.btnVisualizarOcorrenciaClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioOcorrencia('V');
end;

procedure TfrmManColaborador.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManColaborador.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsOcorrencia') then
  begin
    if (key = vk_F2) and (btnIncluirOcorrencia.Enabled) then
      btnIncluirOcorrencia.Click
    else
    if (key = vk_F3) and (btnAlterarOcorrencia.Enabled) then
      btnAlterarOcorrencia.Click
    else
    if (key = vk_F4) and (btnVisualizarOcorrencia.Enabled) then
      btnVisualizarOcorrencia.Click
    else
    if (key = vk_F10) and (btnExcluirOcorrencia.Enabled) then
      btnExcluirOcorrencia.Click;
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsFolhasPagamentos') then
  begin
    if (key = vk_F2) and (btnIncluirFolhaPagto.Enabled) then
      btnIncluirFolhaPagto.Click
    else
    if (key = vk_F3) and (btnAlterarFolhaPagto.Enabled) then
      btnAlterarFolhaPagto.Click
    else
    if (key = vk_F4) and (btnVisualizarFolhaPagto.Enabled) then
      btnVisualizarFolhaPagto.Click
    else
    if (key = vk_F10) and (btnExcluirFolhaPagto.Enabled) then
      btnExcluirFolhaPagto.Click;
  end;
end;

procedure TfrmManColaborador.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Colaborador';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_COLABORADOR', 'col_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_Colaborador), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;

  try
    UClassColaborador.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMColaborador.fdqryTB_COLABORADORCOL_ID.AsInteger;
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_Colaborador), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaborador.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsOcorrencia') then
  begin
    // Abrir Query Auditoria
    UClassColaborador.AbrirQueryListaOcorrencia(ParametroAbertura);
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsFolhasPagamentos') then
  begin
    // Abrir Query Auditoria
    UClassColaborador.AbrirQueryListaFolhaPagto(ParametroAbertura);
  end
  else
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_COLABORADOR', DMColaborador.fdqryTB_COLABORADORCOL_ID.AsString, DMColaborador.transColaborador);
  end;
end;

procedure TfrmManColaborador.CarregarDadosBanco;
var
  vBanco: TBanco;
begin
  edtNomeBanco.Text := EmptyStr;
  if (dbedtCOL_BANCO.Text = EmptyStr) then
    exit;
  vBanco := UClassBanco.RetornarDadosBanco(DMColaborador.fdqryTB_COLABORADORCOL_BANCO.AsString);
  edtNomeBanco.Text := vBanco.BcoNomeBanco;
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vBanco.BcoCodigoBanco = EmptyStr) then
      begin
        edtNomeBanco.Clear;
        DMColaborador.fdqryTB_COLABORADORCOL_BANCO.Clear;
        pgcManutencao.ActivePageIndex := tsFolhasPagamentos.PageIndex;
        dbedtCOL_BANCO.SetFocus;
        raise Exception.Create('Banco informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vBanco);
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

procedure TfrmManColaborador.dbedtCOL_BANCOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryPESQUISA_BANCO, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMColaborador.fdqryTB_COLABORADORCOL_BANCO.AsString  := DMBanco.fdqryPESQUISA_BANCOBCO_CODIGO_BANCO.AsString;
        CarregarDadosBanco;
        dbedtCOL_BANCO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      DMBanco.fdqryPESQUISA_BANCO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_COLABORADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaborador.dbedtCOL_BANCOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosBanco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMColaborador.fdqryTB_COLABORADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManColaborador.dbedtCOL_BANCOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCOL_BANCO.Text = EmptyStr)) then
    dbedtCOL_BANCOButtonClick(self);
end;

procedure TfrmManColaborador.dbedtCOL_SALARIOExit(Sender: TObject);
begin
  inherited;
  if (DMColaborador.fdqryTB_COLABORADORCOL_SALARIO.AsCurrency > 0) then
    DMColaborador.fdqryTB_COLABORADORCOL_SALARIO_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar((TGlobal.GetInstance.EmpVlrSalarioMinimo * DMColaborador.fdqryTB_COLABORADORCOL_SALARIO.AsCurrency) / 100, 2)
  else
    DMColaborador.fdqryTB_COLABORADORCOL_SALARIO.AsCurrency := 0;
end;

procedure TfrmManColaborador.dbmskCOL_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  if (DMColaborador.fdqryTB_COLABORADORCOL_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMColaborador.fdqryTB_COLABORADORCOL_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMColaborador.fdqryTB_COLABORADORCOL_ENDERECO.AsString    := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False);
        DMColaborador.fdqryTB_COLABORADORCOL_COMPLEMENTO.AsString := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False);

        DMColaborador.fdqryTB_COLABORADORCOL_BAIRRO.AsString      := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False);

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
            DMColaborador.fdqryTB_COLABORADORCOL_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TfrmManColaborador.dbmskCOL_CPFExit(Sender: TObject);
begin
  inherited;
  if (Trim(DMColaborador.fdqryTB_COLABORADORCOL_CPF.AsString) <> EmptyStr) then
  begin
    if UClassColaborador.ExisteCPF(DMColaborador.fdqryTB_COLABORADORCOL_ID.AsInteger, DMColaborador.fdqryTB_COLABORADORCOL_CPF.AsString) then
    begin
      MessageDlg('CPF já cadastrado ', mtWarning, [mbOk], 0);
      dbmskCOL_CPF.SetFocus;
    end;

    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMColaborador.fdqryTB_COLABORADORCOL_CPF.AsString)) then
    begin
      MessageDlg(mensagem, mtWarning, [mbOk], 0);
      dbmskCOL_CPF.SetFocus;
    end;
  end;
end;

function TFrmManColaborador.ValidarCampos(var mensagem: string): Boolean;
begin
  if UClassColaborador.ExisteCPF(DMColaborador.fdqryTB_COLABORADORCOL_ID.AsInteger, DMColaborador.fdqryTB_COLABORADORCOL_CPF.AsString) then
  begin
    MessageBox(Handle, 'CPF JÁ CADASTRADO', '<<<   Mensagem de Sistema   >>>', MB_OK + MB_ICONSTOP);
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMColaborador.fdqryTB_COLABORADORCOL_CPF.Clear;
    dbmskCOL_CPF.SetFocus;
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
