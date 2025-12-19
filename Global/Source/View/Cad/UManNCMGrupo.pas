unit UManNCMGrupo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, dxSkinsCore,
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
  dxSkinscxPCPainter, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxCustomData, cxFilter,
  cxData, ACBrBase, ACBrEnterTab, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManNCMGrupo = class(TFrmManPadrao)
    grp1: TGroupBox;
    pnl13: TPanel;
    btnVisualizarTributo: TBitBtn;
    btnIncluirTributo: TBitBtn;
    btnAlterarTributo: TBitBtn;
    btnExcluirTributo: TBitBtn;
    cxgrdTributos: TcxGrid;
    cxgrdbtblvw4: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw4EST_SIGLA: TcxGridDBColumn;
    cxgrdbtblvw4NCMT_ICMS_CST: TcxGridDBColumn;
    cxgrdbtblvw4NCMT_CFOP: TcxGridDBColumn;
    cxgrdbtblvw4CFOPG_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvw4NCMT_TIPO_DEST: TcxGridDBColumn;
    cxgrdbtblvw4NCMT_TIPO_PROD: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4NCMT_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4NCMT_ICMS_RED_BC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4NCMT_ICMS_ST_ALIQ: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4NCMT_ICMS_ST_MVA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw4NCMT_ICMS_ST_RED_BC: TcxGridDBColumn;
    cxgrdlvl5: TcxGridLevel;
    cxgrdbtblvw4NCMT_MSG_FISCAL: TcxGridDBColumn;
    cxgrdbtblvw4NMSG_MENSAGEM: TcxGridDBColumn;
    pnlCabecalho: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    lbl34: TLabel;
    btnAlterarNCM: TSpeedButton;
    btnIncluirNCM: TSpeedButton;
    dbedtNCMG_DESCRICAO: TcxDBTextEdit;
    dbedtNCMG_ID: TcxDBTextEdit;
    dbedtNCMG_NCM: TJvDBComboEdit;
    edtDescricaoNCM: TcxTextEdit;
    Label3: TLabel;
    cxgrdbtblvw4NCMT_FCP_ALIQ: TcxGridDBColumn;
    cxgrdbtblvw4NCMT_ICMS_CSOSN: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirTributoClick(Sender: TObject);
    procedure btnVisualizarTributoClick(Sender: TObject);
    procedure btnAlterarTributoClick(Sender: TObject);
    procedure btnExcluirTributoClick(Sender: TObject);
    procedure dbedtNCMG_NCMButtonClick(Sender: TObject);
    procedure btnIncluirNCMClick(Sender: TObject);
    procedure btnAlterarNCMClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtNCMG_NCMExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirFormularioTributo();
    procedure CarregarDadosNCM();
    procedure AjustarControleTela();
  public
    { Public declarations }
  end;

var
  FrmManNCMGrupo: TFrmManNCMGrupo;
  vAcaoTrib: string;

implementation

{$R *.dfm}

uses UDMNCMGrupo, UClassNCMGrupo, UClassGlobal, UManNCMTributos,
  UClassNCM, UntPesquisar, UManNCM;

procedure TFrmManNCMGrupo.AbrirFormularioTributo;
var
  ParametroAberturaTrib: TParametro;
begin
  if (DMNCMGrupo.fdqryLISTA_NCM_TRIBUTO.RecordCount = 0) and (vAcaoTrib <> 'I') then
    Exit;
  try
    ParametroAberturaTrib.pInteger01 := DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_ID.AsInteger;
    ParametroAberturaTrib.pString01  := DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.AsString;
    ParametroAberturaTrib.pString02  := DMNCMGrupo.fdqryLISTA_NCM_TRIBUTONCMT_TIPO_DEST.AsString;
    ParametroAberturaTrib.pString03  := DMNCMGrupo.fdqryLISTA_NCM_TRIBUTONCMT_TIPO_PROD.AsString;
    ParametroAberturaTrib.pString04  := DMNCMGrupo.fdqryLISTA_NCM_TRIBUTONCMT_CFOP.AsString;
    ParametroAberturaTrib.pInteger02 := DMNCMGrupo.fdqryLISTA_NCM_TRIBUTONCMT_ESTADO.AsInteger;
    FrmManNCMTributo := TFrmManNCMTributo.Create(Self, vAcaoTrib, ParametroAberturaTrib);
    FrmManNCMTributo.ShowModal;
  finally
    FrmManNCMTributo.Release;
  end;
  UClassNCMGrupo.AbrirQueryListaTributoUF(DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_ID.AsInteger, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.AsString);
  cxgrdTributos.SetFocus;
end;

procedure TFrmManNCMGrupo.AjustarControleTela;
begin
  cxgrdbtblvw4NCMT_ICMS_CST.Visible   := (TGlobal.GetInstance.EmpCrt <> 1);
  cxgrdbtblvw4NCMT_ICMS_CSOSN.Visible := (TGlobal.GetInstance.EmpCrt = 1);

  pnlDados.Enabled := True;
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
  dbedtNCMG_NCM.Enabled := (DMNCMGrupo.fdqryLISTA_NCM_TRIBUTO.RecordCount = 0);
  btnIncluirTributo.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarTributo.Enabled := btnIncluirTributo.Enabled;
  btnExcluirTributo.Enabled := btnIncluirTributo.Enabled;
  btnIncluirNCM.Enabled := (Acao = 'I') or (Acao = 'A');
  btnAlterarNCM.Enabled := btnIncluirNCM.Enabled;
  CarregarDadosNCM;
  if ((Acao = 'I') or (Acao = 'A')) then
      dbedtNCMG_DESCRICAO.SetFocus;
end;

procedure TFrmManNCMGrupo.btnAlterarNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.AsInteger > 0))then
      Exit;
    vAberturaNCM.pString01 := DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.AsString;
    try
      FrmManNCM := TFrmManNCM.Create(Self, 'A', vAberturaNCM);
      FrmManNCM.ShowModal;
    finally
      FrmManNCM.Release;
    end;
  finally
    if (dbedtNCMG_NCM.Enabled) then
      dbedtNCMG_NCM.SetFocus;
  end;
end;
procedure TFrmManNCMGrupo.btnAlterarTributoClick(Sender: TObject);
begin
  inherited;
  vAcaoTrib := 'A';
  AbrirFormularioTributo;
end;

procedure TFrmManNCMGrupo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Grupo de Tributações?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNCMGrupo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMGrupo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Grupo de Tributações?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNCMGrupo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMGrupo.btnExcluirTributoClick(Sender: TObject);
begin
  inherited;
  vAcaoTrib := 'E';
  AbrirFormularioTributo;
end;

procedure TFrmManNCMGrupo.btnIncluirNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  vAberturaNCM.pString01 := EmptyStr;
  try
    FrmManNCM := TFrmManNCM.Create(Self, 'I', vAberturaNCM);
    FrmManNCM.ShowModal;
  finally
    FrmManNCM.Release;
  end;
end;

procedure TFrmManNCMGrupo.btnIncluirTributoClick(Sender: TObject);
begin
  inherited;
  vAcaoTrib := 'I';
  AbrirFormularioTributo;
end;

procedure TFrmManNCMGrupo.btnVisualizarTributoClick(Sender: TObject);
begin
  inherited;
  vAcaoTrib := 'V';
  AbrirFormularioTributo;
end;

procedure TFrmManNCMGrupo.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (dbedtNCMG_NCM.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.AsString);
  try
    if (Acao = 'I') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.Clear;
        dbedtNCMG_NCM.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
    end;
    edtDescricaoNCM.Text := vNCM.NcmDescricao;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManNCMGrupo.dbedtNCMG_NCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.AsString := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMGrupo.dbedtNCMG_NCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMGrupo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) and (btnIncluirTributo.Enabled) then
    btnIncluirTributo.Click
  else
  if (Key = VK_F3) and (btnAlterarTributo.Enabled)then
    btnAlterarTributo.Click
  else
  if (Key = VK_F4) and (btnVisualizarTributo.Enabled) then
    btnVisualizarTributo.Click
  else
  if (Key = VK_F10) and (btnExcluirTributo.Enabled) then
    btnExcluirTributo.Click;
end;

procedure TFrmManNCMGrupo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNCMGrupo.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManNCMGrupo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtNCMG_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNCMG_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NCM', dbedtNCMG_NCM.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNCMG_NCM.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
