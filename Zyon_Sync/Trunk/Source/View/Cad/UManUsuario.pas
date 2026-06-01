unit UManUsuario;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, cxDBEdit, cxTextEdit,
  Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, UClassUsuario, UClassGlobal,

  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid,
  cxDBLookupComboBox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxCheckBox, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter;

type
  TfrmManUsuario = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtUSU_NOME: TcxDBTextEdit;
    Label3: TLabel;
    dbedtUSU_LOGIN: TcxDBTextEdit;
    Label4: TLabel;
    dbedtUSU_SENHA: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    tsPermissoes: TTabSheet;
    pnlControlePermissoes: TPanel;
    cxgrdPermissoes: TcxGrid;
    GridAcessoDBTableView: TcxGridDBTableView;
    cxgrdbtblvwAcessoDBTableView1: TcxGridDBTableView;
    cxgrdbclmnAcessoDBTableView1FLkpEmpresa: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1ACESSO_FORM: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1FLkpForm: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1ACESSO_INCLUIR: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1ACESSO_EXCLUIR: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView1ACESSO_ALTERAR: TcxGridDBColumn;
    cxgrdbtblvwAcessoDBTableView2: TcxGridDBTableView;
    cxgrdbclmnAcessoDBTableView2FLkpEmpresa: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2ACESSO_FORM: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2FLkpForm: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2ACESSO_INCLUIR: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2ACESSO_EXCLUIR: TcxGridDBColumn;
    cxgrdbclmnAcessoDBTableView2ACESSO_ALTERAR: TcxGridDBColumn;
    GridAcessoLevel: TcxGridLevel;
    btnIncluir: TBitBtn;
    btnAlterar: TBitBtn;
    btnExcluir: TBitBtn;
    GridAcessoDBTableViewUPER_FORMULARIO: TcxGridDBColumn;
    GridAcessoDBTableViewFORM_DESCRICAO: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_INCLUIR: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_ALTERAR: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_EXCLUIR: TcxGridDBColumn;
    GridAcessoDBTableViewUPER_CANCELAR: TcxGridDBColumn;
    Label5: TLabel;
    dbcbbUSU_PERFIL: TcxDBLookupComboBox;
    GridAcessoDBTableViewEMP_FANTASIA: TcxGridDBColumn;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirFormularioPermissoes();
    procedure AjustarControlesTela(pSituacao: String);
  public
    { Public declarations }
  end;

var
  frmManUsuario: TfrmManUsuario;
  vAcaoPermissao: String;

implementation

{$R *.dfm}

uses UDMUsuario, UManUsuPermissoes;

procedure TfrmManUsuario.AbrirFormularioPermissoes;
begin
  try
    if (DMUsuario.fdqryLISTA_USU_PERMISSOES.RecordCount = 0) and (vAcaoPermissao <> 'I') then
      exit;
    ParametroAbertura.pInteger01 := DMUsuario.fdqryTB_USUARIOUSU_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMUsuario.fdqryLISTA_USU_PERMISSOESUPER_EMPRESA.AsInteger;
    FrmManUsuPermissoes := TFrmManUsuPermissoes.Create(Self, vAcaoPermissao, ParametroAbertura);
    FrmManUsuPermissoes.ShowModal;
  finally
    FrmManUsuPermissoes.Release;
  end;
  DMUsuario.fdqryLISTA_USU_PERMISSOES.Refresh;
  cxgrdPermissoes.SetFocus;
end;

procedure TfrmManUsuario.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnIncluir.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterar.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMUsuario.fdqryLISTA_USU_PERMISSOES.RecordCount > 0);
  btnExcluir.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMUsuario.fdqryLISTA_USU_PERMISSOES.RecordCount > 0);

  if (pSituacao = 'SHOW')then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtUSU_NOME.SetFocus;
    tsPermissoes.TabVisible := (Acao <> 'I');
  end
  else
  if (pSituacao = 'PERMISSOES')then
  begin
    btnCancelar.Visible := False;
  end;
end;

procedure TfrmManUsuario.btnAlterarClick(Sender: TObject);
begin
  inherited;
  vAcaoPermissao := 'A';
  AbrirFormularioPermissoes;
  AjustarControlesTela('PERMISSOES');
end;

procedure TfrmManUsuario.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Usuário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassUsuario.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuario.fdqryTB_USUARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManUsuario.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Usuário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassUsuario.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuario.fdqryTB_USUARIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManUsuario.btnExcluirClick(Sender: TObject);
begin
  inherited;
  vAcaoPermissao := 'E';
  AbrirFormularioPermissoes;
  AjustarControlesTela('PERMISSOES');
end;

procedure TfrmManUsuario.btnIncluirClick(Sender: TObject);
begin
  inherited;
  vAcaoPermissao := 'I';
  AbrirFormularioPermissoes;
  AjustarControlesTela('PERMISSOES');
end;

procedure TfrmManUsuario.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsPermissoes) then
  begin
    if (key = VK_F2) and (btnIncluir.Enabled) then
      btnIncluir.Click
    else
    if (key = VK_F3) and (btnAlterar.Enabled) then
      btnAlterar.Click
    else
    if (key = VK_F10) and (btnExcluir.Enabled) then
      btnExcluir.Click;
  end;
end;

procedure TfrmManUsuario.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassUsuario.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuario.fdqryTB_USUARIO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManUsuario.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtUSU_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtUSU_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LOGIN', dbedtUSU_LOGIN.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtUSU_LOGIN.SetFocus;
    Result := False;
    Exit;
  end;
  if (UClassUsuario.VerificarExistenciaUsuario(DMUsuario.fdqryTB_USUARIOUSU_ID.AsInteger, DMUsuario.fdqryTB_USUARIOUSU_LOGIN.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := 'Login já cadastrado para outro usuário. Verifique!';
    dbedtUSU_LOGIN.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SENHA', dbedtUSU_SENHA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtUSU_SENHA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
