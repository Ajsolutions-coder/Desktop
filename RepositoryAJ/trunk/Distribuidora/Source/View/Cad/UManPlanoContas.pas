unit UManPlanoContas;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxContainer, cxEdit, cxTextEdit, Vcl.Mask,
  JvDBControls, cxDBEdit, JvCombobox,
  JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  JvExMask, JvToolEdit, JvExStdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.Buttons, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans,
  dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvBaseEdits, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons, dxBarBuiltInMenu, cxPC;

type
  TFrmManPlanoContas = class(TFrmManPadrao)
    lbl4: TLabel;
    lbl5: TLabel;
    dbcbbPLC_TIPO_CONTA: TJvDBComboBox;
    dbedtPLC_DESCRICAO: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtPLC_DT_CADASTRO: TcxDBTextEdit;
    lbl3: TLabel;
    dbedtPLC_CODIGO: TcxDBTextEdit;
    lbl1: TLabel;
    lbl7: TLabel;
    dbedtPLC_PAI: TJvDBComboEdit;
    edtDescricaoPai: TcxTextEdit;
    btnAlterarPai: TSpeedButton;
    Label21: TLabel;
    dbcbbPLC_STATUS: TJvDBComboBox;
    tsExportacao: TTabSheet;
    pnlExportacao: TPanel;
    Label14: TLabel;
    Label15: TLabel;
    dbedtPLC_PG_AVULSO: TcxDBTextEdit;
    dbedtPLC_PG_AVULSO_PADRAO: TJvDBCalcEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtPLC_PAIExit(Sender: TObject);
    procedure dbedtPLC_PAIButtonClick(Sender: TObject);
    procedure dbedtPLC_PAIKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAlterarPaiClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosPlanoContas();
    procedure AjustarControlesTela;
  public
    { Public declarations }
  end;

var
  FrmManPlanoContas: TFrmManPlanoContas;

implementation

{$R *.dfm}

uses UDMPlanoContas, UClassGlobal, UClassPlanoContas, UntPesquisar;

{ TFrmManPlanoContas }

procedure TFrmManPlanoContas.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlExportacao.Enabled := (Acao = 'I') or (Acao = 'A');
  dbcbbPLC_TIPO_CONTA.Enabled := (Acao = 'I');
  dbedtPLC_PAI.Enabled := (Acao = 'I') or (dbedtPLC_PAI.Text = EmptyStr);
  if ((Acao = 'I')) then
    dbcbbPLC_TIPO_CONTA.SetFocus;
  CarregarDadosPlanoContas;
end;

procedure TFrmManPlanoContas.btnAlterarPaiClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Se alterar Pai o Código do Planode Contas também será alterado, deseja continuar?', mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    DmPlanoContas.fdqryTB_PLANO_CONTASPLC_PAI.Clear;
    DmPlanoContas.fdqryTB_PLANO_CONTASPLC_CODIGO.Clear;
    edtDescricaoPai.Clear;
    dbedtPLC_PAI.Enabled := True;
    dbedtPLC_PAI.SetFocus;
  end;
end;

procedure TFrmManPlanoContas.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Plano de Contas?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassPlanoContas.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Plano de Contas?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPlanoContas.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContas.CarregarDadosPlanoContas;
Var
  objContaPai: TPlanoConta;
begin
  if (dbedtPLC_PAI.Text = EmptyStr) then
    Exit;
  objContaPai := UClassPlanoContas.RetornaDadosPlanoConta(0, Trim(dbedtPLC_PAI.Text));
  if (objContaPai.pCodigo = '0') then
  begin
    if (Trim(dbedtPLC_PAI.Text) <> '0') then
    begin
      MessageDlg('Conta pai não encontrada, verifique!', mtWarning, [mbOk], 0);
      if (Acao = 'I') or (Acao = 'A') then
      begin
        DmPlanoContas.fdqryTB_PLANO_CONTASPLC_PAI.Clear;
        edtDescricaoPai.Clear;
        dbedtPLC_PAI.SetFocus;
      end;
      Exit;
    end;
    edtDescricaoPai.Text := 'RAIZ';
    dbedtPLC_PAI.Text := '0';
  end
  else
  if (objContaPai.pTipoConta <> 'T') and (objContaPai.pTipoConta <> DmPlanoContas.fdqryTB_PLANO_CONTASPLC_TIPO_CONTA.AsString) then
  begin
    if (Trim(dbedtPLC_PAI.Text) <> '0') then
    begin
      MessageDlg('Tipo da Conta pai não compatível com Tipo informado no plano de contas atual, verifique!', mtWarning, [mbOk], 0);
      if (Acao = 'I') or (Acao = 'A') then
      begin
        DmPlanoContas.fdqryTB_PLANO_CONTASPLC_PAI.Clear;
        edtDescricaoPai.Clear;
        dbedtPLC_PAI.SetFocus;
      end;
      Exit;
    end;
    edtDescricaoPai.Text := 'RAIZ';
    dbedtPLC_PAI.Text := '0';
  end
  else
  begin
    edtDescricaoPai.Text := objContaPai.pDescricao;
  end;
  if (Acao = 'I') or (DmPlanoContas.fdqryTB_PLANO_CONTASPLC_CODIGO.AsString = EmptyStr) then
    DmPlanoContas.fdqryTB_PLANO_CONTASPLC_CODIGO.AsString := UClassPlanoContas.CriarCodigoPlanoContas(objContaPai.pCodigo);
//  AjustarControles('Pai');
end;

procedure TFrmManPlanoContas.dbedtPLC_PAIButtonClick(Sender: TObject);
begin
  inherited;
  try
    if (DmPlanoContas.fdqryTB_PLANO_CONTASPLC_TIPO_CONTA.AsString = EmptyStr) then
    begin
      MessageDlg('Informe primeiro o Tipo do Plano de Contas', mtWarning, [mbOk], 0);
      dbcbbPLC_TIPO_CONTA.SetFocus;
      Exit;
    end;
    UClassPlanoContas.AbrirQueryPesquisa(DmPlanoContas.fdqryTB_PLANO_CONTASPLC_TIPO_CONTA.AsString, 'N');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTASPLC_PAI.AsString := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarDadosPlanoContas;
      dbedtPLC_PAI.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContas.dbedtPLC_PAIExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContas.dbedtPLC_PAIKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPLC_PAI.Text = EmptyStr) then
    dbedtPLC_PAIButtonClick(sender);
end;

procedure TFrmManPlanoContas.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPlanoContas.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsExportacao') then
  begin
    if (Acao = 'I') or (Acao = 'A') then
      dbedtPLC_PG_AVULSO.SetFocus
  end;
end;

function TFrmManPlanoContas.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO PAI', dbedtPLC_PAI.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPLC_PAI.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtPLC_PAI.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPLC_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO', dbcbbPLC_TIPO_CONTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPLC_TIPO_CONTA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
