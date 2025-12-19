unit UManUsuPerfil;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  cxContainer, cxTextEdit, cxDBEdit,
  Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Data.DB,
  cxGridLevel, cxGridDBTableView,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxCheckBox, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManUsuPerfil = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    dbedtUPL_DESCRICAO: TcxDBTextEdit;
    dbedtUPL_ID: TcxDBTextEdit;
    pnlControlePermissoes: TPanel;
    btnIncluir: TBitBtn;
    btnExcluir: TBitBtn;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdPermissoes: TcxGrid;
    cxgrdPermissoesDBTableView1: TcxGridDBTableView;
    cxgrdPermissoesLevel1: TcxGridLevel;
    cxgrdPermissoesDBTableView1UPLF_FORMULARIO: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1FORM_DESCRICAO: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1UPLF_INCLUIR: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1UPLF_ALTERAR: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1UPLF_EXCLUIR: TcxGridDBColumn;
    cxgrdPermissoesDBTableView1UPLF_CANCELAR: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela();
  public
    { Public declarations }
  end;

var
  FrmManUsuPerfil: TFrmManUsuPerfil;

implementation

{$R *.dfm}

uses UDMUsuPerfil, UClassUsuPerfil, UClassGlobal, UManUsuPerfilEscolherForm;

{ TFrmManUsuPerfil }

procedure TFrmManUsuPerfil.AjustarControlesTela();
begin
  btnIncluir.Enabled    := (Acao='I') or (Acao='A');
  btnExcluir.Enabled    := (Acao='I') or (Acao='A');
  btnMarcar.Enabled     := (Acao='I') or (Acao='A');
  btnDesmarcar.Enabled  := (Acao='I') or (Acao='A');
  btnCancelar.Visible   := ((Acao='I') and (DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.RecordCount <= 0)) or (Acao='E');
  btnConfirmar.Enabled  := (Acao='A') or (Acao='E') or ((Acao='I') and (DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.RecordCount > 0));
  if (Acao = 'A') then
    cxgrdPermissoes.SetFocus;
  if (Acao = 'I') and (pnlCabecalho.Enabled) then
    dbedtUPL_DESCRICAO.SetFocus;
end;

procedure TFrmManUsuPerfil.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Perfil de Usuários?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassUsuPerfil.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuarioPerfil.fdqryTB_USU_PERFIL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuPerfil.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Perfil de Usuários?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassUsuPerfil.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuarioPerfil.fdqryTB_USU_PERFIL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManUsuPerfil.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  UClassUsuPerfil.MarcarTodasPermissoes('N');
end;

procedure TFrmManUsuPerfil.btnExcluirClick(Sender: TObject);
var
  ParametroAberturaForm: TParametro;
begin
  inherited;
  if (DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.RecordCount = 0) then
    Exit;
  ParametroAberturaForm.pInteger01 := DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORMUPLF_USU_PERFIL.AsInteger;
  // Deletar Registro TB_USU_PERMISSOES
  DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Delete;
  if (DMUsuarioPerfil.fdtrnsUsuPerfil.Active) then
    DMUsuarioPerfil.fdtrnsUsuPerfil.CommitRetaining;
  DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Refresh;
  AjustarControlesTela();
end;

procedure TFrmManUsuPerfil.btnIncluirClick(Sender: TObject);
var
  ParametroAberturaForm: TParametro;
begin
  inherited;
  try
    ParametroAberturaForm.pInteger01 := DMUsuarioPerfil.fdqryTB_USU_PERFILUPL_ID.AsInteger;
    try
      FrmManUsuPerfilEscolherForm := TFrmManUsuPerfilEscolherForm.Create(Self, ParametroAberturaForm);
      FrmManUsuPerfilEscolherForm.ShowModal;
    finally
      FreeAndNil(FrmManUsuPerfilEscolherForm);
    end;
    //DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.Refresh;
    UClassUsuPerfil.AbrirQueryPerfilForm(ParametroAberturaForm);
    AjustarControlesTela();
    cxgrdPermissoes.SetFocus;
  except
    on Exc : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(Exc.Message, DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM),mtWarning,[mbOk], 0);
    end;
  end;
end;

procedure TFrmManUsuPerfil.btnMarcarClick(Sender: TObject);
begin
  inherited;
  UClassUsuPerfil.MarcarTodasPermissoes('S');
end;

procedure TFrmManUsuPerfil.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_F2) and (btnIncluir.Enabled) then
    btnIncluir.Click
  else
  if (key = VK_F10) and (btnExcluir.Enabled) then
    btnExcluir.Click;
end;

procedure TFrmManUsuPerfil.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassUsuPerfil.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMUsuarioPerfil.fdqryTB_USU_PERFIL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManUsuPerfil.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO PERFIL', dbedtUPL_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtUPL_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMUsuarioPerfil.fdqryTB_USU_PERFIL_FORM.RecordCount = 0) then
  begin
    mensagem := 'Não é possível gravar Perfil sem escolher Formulários';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cxgrdPermissoes.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
