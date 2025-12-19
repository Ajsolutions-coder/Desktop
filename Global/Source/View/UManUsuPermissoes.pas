unit UManUsuPermissoes;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
   cxContainer,

  cxDBLookupComboBox, cxDBEdit,
  Data.DB,
  cxGridDBTableView, cxGridLevel,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxCheckBox, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxTextEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManUsuPermissoes = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label1: TLabel;
    dbedtUPER_USUARIO: TcxDBTextEdit;
    Label2: TLabel;
    dbcbbUPER_EMPRESA: TcxDBLookupComboBox;
    pnlControlePermissoes: TPanel;
    btnIncluir: TBitBtn;
    btnExcluir: TBitBtn;
    cxgrdPermissoes: TcxGrid;
    cxgrdPermissoesDBTableView1: TcxGridDBTableView;
    cxgrdPermissoesLevel1: TcxGridLevel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdPermissoesDBTableView1UPER_FORMULARIO: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1UPER_INCLUIR: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1UPER_ALTERAR: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1UPER_EXCLUIR: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1UPER_CANCELAR: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1FORM_DESCRICAO: TcxGridDBColumn;
    lbNomeUsuario: TLabel;
    btnImportarPerfil: TBitBtn;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImportarPerfilClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela();
    procedure CarregarDadosUsuario();
  public
    { Public declarations }
  end;

var
  FrmManUsuPermissoes: TFrmManUsuPermissoes;

implementation

{$R *.dfm}

uses UDMUsuario, UClassUsuario, UClassGlobal, UManUsuEscolherForm;

procedure TFrmManUsuPermissoes.AjustarControlesTela;
begin
  btnIncluir.Enabled           := (Acao='I') or (Acao='A');
  btnExcluir.Enabled           := (Acao='I') or (Acao='A');
  btnImportarPerfil.Enabled    := (Acao='I') or (Acao='A');
  btnMarcar.Enabled            := (Acao='I') or (Acao='A');
  btnDesmarcar.Enabled         := (Acao='I') or (Acao='A');
  pnlCabecalho.Enabled         := (Acao='I') and (DMUsuario.fdqryTB_USU_PERMISSOES.RecordCount <= 0);
  btnCancelar.Visible          := ((Acao='I') and (DMUsuario.fdqryTB_USU_PERMISSOES.RecordCount <= 0)) or (Acao='E');
  btnConfirmar.Enabled         := (Acao='A') or (Acao='E') or ((Acao='I') and (DMUsuario.fdqryTB_USU_PERMISSOES.RecordCount > 0));
  if (Acao = 'A') then
    cxgrdPermissoes.SetFocus;
  if (Acao = 'I') and (pnlCabecalho.Enabled) then
    dbcbbUPER_EMPRESA.SetFocus;

  // Preencher Nome Usuario
  CarregarDadosUsuario;
end;

procedure TFrmManUsuPermissoes.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' nas Permissões do Usuário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassUsuario.FinalizarCadastroPermissoes('CAN', Acao);
    Self.Close;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuario.fdqryTB_USU_PERMISSOES),mtWarning,[mbOk], 0);
    end;
  end;
end;

procedure TFrmManUsuPermissoes.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMUsuario.fdqryTB_USU_PERMISSOES.RecordCount <= 0) then
      raise Exception.Create('Escolha Permissões para gravar');
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o todas Permissões do Usuário para esta Empresa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassUsuario.FinalizarCadastroPermissoes('CON', Acao);
    Self.Close;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuario.fdqryTB_USU_PERMISSOES),mtWarning,[mbOk], 0);
    end;
  end;
end;

procedure TFrmManUsuPermissoes.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  UClassUsuario.MarcarTodos('N');
end;

procedure TFrmManUsuPermissoes.btnExcluirClick(Sender: TObject);
var
  ParametroAberturaForm: TParametro;
begin
  inherited;
  ParametroAberturaForm.pInteger01 := DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.AsInteger;
  ParametroAberturaForm.pInteger02 := DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger;
  // Deletar Registro TB_USU_PERMISSOES
  if (DMUsuario.fdqryTB_USU_PERMISSOES.RecordCount = 0) then
    exit;
  if (DMUsuario.fdqryTB_USU_PERMISSOES.RecordCount = 1) then
  begin
    if (MessageDlg('Deseja excluir o todas Permissões do Usuário para esta Empresa?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit
    else
    begin
      DMUsuario.fdqryTB_USU_PERMISSOES.Delete;
      if (DMUsuario.fdtrnsUsuario.Active) then
        DMUsuario.fdtrnsUsuario.CommitRetaining;
      Self.Close;
    end;
  end
  else
  begin
    DMUsuario.fdqryTB_USU_PERMISSOES.Delete;
    if (DMUsuario.fdtrnsUsuario.Active) then
      DMUsuario.fdtrnsUsuario.CommitRetaining;
  end;
  //DMUsuario.fdqryTB_USU_PERMISSOES.Refresh;
  UClassUsuario.AbrirQueryPermissoes(ParametroAberturaForm);
  AjustarControlesTela();
end;

procedure TFrmManUsuPermissoes.btnImportarPerfilClick(Sender: TObject);
var
  ParametroAbertura: TParametro;
begin
  inherited;
  try
    // Verificar se foi informada a Empresa
    if (not (DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger > 0)) then
    begin
      dbcbbUPER_EMPRESA.SetFocus;
      raise Exception.Create('Antes de importar formulários do Perfil informe a Empresa');
    end;
    // Verificar se Usuário tem Perfil
    if (not (DMUsuario.fdqryTB_USUARIOUSU_PERFIL.AsInteger > 0)) then
    begin
      raise Exception.Create('Usuário não Possui Perfil associado');
    end;
    // Preencher Parametros de abertura para reabrir query após inclusão
    ParametroAbertura.pInteger01 := DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.AsInteger;
    ParametroAbertura.pInteger02 := DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger;
    
    // Varrer permissões do perfil e adiciona-los para Usuário e Empresa
    UClassUsuario.ImportarPermissoesPerfil(DMUsuario.fdqryTB_USUARIOUSU_PERFIL.AsInteger, DMUsuario.fdqryTB_USUARIOUSU_ID.AsInteger, DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger);
    // Atualizar TB_USU_PERMISSOES
    UClassUsuario.AbrirQueryPermissoes(ParametroAbertura);
    // AjustarControle Tela
    AjustarControlesTela;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuario.fdqryTB_USU_PERMISSOES),mtWarning,[mbOk], 0);

    end;
  end;
end;

procedure TFrmManUsuPermissoes.btnIncluirClick(Sender: TObject);
var
  ParametroAberturaForm: TParametro;
begin
  inherited;
  try
    // Verifica Empresa
    if (not (DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger > 0)) then
    begin
      dbcbbUPER_EMPRESA.SetFocus;
      raise Exception.Create('Antes de inclui formulário informe a Empresa');
    end;
    // Preencher Parametros para reabrir query
    ParametroAberturaForm.pInteger01 := DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.AsInteger;
    ParametroAberturaForm.pInteger02 := DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger;
    try
      FrmManUsuEscolherForm := TFrmManUsuEscolherForm.Create(Self, ParametroAberturaForm);
      // Abre a tela para escolher formularios e reabre a Query se clicar em conformar
      if (FrmManUsuEscolherForm.ShowModal = mrOk) then
        UClassUsuario.AbrirQueryPermissoes(ParametroAberturaForm);
    finally
      FreeAndNil(FrmManUsuEscolherForm);
    end;

    // Ajustar controle da Tela
    AjustarControlesTela();
    cxgrdPermissoes.SetFocus;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuario.fdqryTB_USU_PERMISSOES),mtWarning,[mbOk], 0);
    end;
  end;
end;

procedure TFrmManUsuPermissoes.btnMarcarClick(Sender: TObject);
begin
  inherited;
  UClassUsuario.MarcarTodos('S');
end;

procedure TFrmManUsuPermissoes.CarregarDadosUsuario;
Var
  vUsuario: TUsuario;
begin
  lbNomeUsuario.Caption := EmptyStr;
  vUsuario := TUsuario.Create;
  try
    if (not (DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.AsInteger > 0)) then
      exit;
    vUsuario := UClassUsuario.RetornarDadosUsuario(DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.AsInteger);
    lbNomeUsuario.Caption := vUsuario.UsuNome;
    // se Não encontrar CIDADE para o ID informado
    if (vUsuario.UsuId = 0) then
    begin
      MessageDlg('Não existe Usuário Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.Clear;
    end;
  finally
    vUsuario.Free;
  end;
end;

procedure TFrmManUsuPermissoes.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2)and(btnIncluir.Visible)and(btnIncluir.Enabled) then
  begin
    btnIncluir.SetFocus;
    btnIncluir.Click
  end
  else
  if (Key = VK_F10)and(btnExcluir.Visible)and(btnExcluir.Enabled) then
  begin
    btnExcluir.SetFocus;
    btnExcluir.Click
  end
  else
  if (Key = VK_F9)and(btnImportarPerfil.Visible)and(btnImportarPerfil.Enabled) then
  begin
    btnImportarPerfil.SetFocus;
    btnImportarPerfil.Click
  end;
end;

procedure TFrmManUsuPermissoes.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassUsuario.IniciarCadastroPermissoes(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMUsuario.fdqryTB_USU_PERMISSOESUPER_USUARIO.AsInteger;
    ParametroAbertura.pInteger02 := DMUsuario.fdqryTB_USU_PERMISSOESUPER_EMPRESA.AsInteger;
    AjustarControlesTela();
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuario.fdqryTB_USU_PERMISSOES),mtWarning,[mbOk], 0);
      Self.Close;
    end;
  end;
end;

end.
