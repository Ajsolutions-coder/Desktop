unit UManMovimentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvExStdCtrls, JvCombobox,
  JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxTextEdit,
  cxDBEdit, cxMemo, JvBaseEdits, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManMovimentoCaixa = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl3: TLabel;
    dbedtMOV_ID: TcxDBTextEdit;
    dbcbbMOV_DEBITO_CREDITO: TJvDBComboBox;
    lbl7: TLabel;
    dbcbbMOV_STATUS: TJvDBComboBox;
    lbl8: TLabel;
    dbedtMOV_VALOR: TJvDBCalcEdit;
    lbl9: TLabel;
    dbedtMOV_HISTORICO: TcxDBTextEdit;
    lbl10: TLabel;
    lbl11: TLabel;
    edtCodigoPlanoContas: TJvComboEdit;
    edtDescricaoPlanoContas: TcxTextEdit;
    lbl12: TLabel;
    lbl17: TLabel;
    dbedtMOV_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    lbl6: TLabel;
    dbcbbMOV_COMPENSADO: TJvDBComboBox;
    pnlDatas: TPanel;
    lbl5: TLabel;
    dbedtMOV_DT_AGENDADO: TJvDBDateEdit;
    lbl4: TLabel;
    dbedtMOV_DT_COMPENSADO: TJvDBDateEdit;
    lbl2: TLabel;
    dbedtMOV_DT_EMISSAO: TJvDBDateEdit;
    lbl13: TLabel;
    dbedtMOV_DT_LANCAMENTO: TcxDBTextEdit;
    grpObservacao: TGroupBox;
    dbmmoMOV_OBSERVACAO: TcxDBMemo;
    btnAlterarGrupo: TSpeedButton;
    btnIncluirGrupo: TSpeedButton;
    lbl14: TLabel;
    lblCodigoOrigem: TLabel;
    dbedtMOV_ID_ORIGEM: TcxDBTextEdit;
    dbedtMOV_ORIGEM: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtMOV_CAIXAButtonClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtMOV_CAIXAExit(Sender: TObject);
    procedure edtCodigoPlanoContasButtonClick(Sender: TObject);
    procedure edtCodigoPlanoContasExit(Sender: TObject);
    procedure dbcbbMOV_COMPENSADOExit(Sender: TObject);
    procedure dbedtMOV_CAIXAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCodigoPlanoContasKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosPlanoContas();
    procedure CarregarDadosCaixa();
    procedure AjustarControlesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManMovimentoCaixa: TFrmManMovimentoCaixa;

implementation

{$R *.dfm}

uses UDMMovimentoCaixa, UClassMovimentoCaixa, UClassGlobal, UClassCaixa,
  UntPesquisar, UDMCaixa, UDMPlanoContas, UClassPlanoContas, UManPlanoContas;

procedure TFrmManMovimentoCaixa.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosCaixa;
    CarregarDadosPlanoContas;
    if ((DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ORIGEM.AsString = 'MANUAL') and not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_FECHAMENTO.AsInteger > 0))
     or (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_ORIGEM.AsString = 'CARGA') then
    begin
      dbedtMOV_CAIXA.Enabled := True;
      dbcbbMOV_DEBITO_CREDITO.Enabled := True;
      dbedtMOV_VALOR.Enabled := True;
      dbcbbMOV_COMPENSADO.Enabled := True;
    end
    else
    begin
      dbedtMOV_CAIXA.Enabled := False;
      dbcbbMOV_DEBITO_CREDITO.Enabled := False;
      dbedtMOV_VALOR.Enabled := False;
      dbcbbMOV_COMPENSADO.Enabled := False;
    end;

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (dbedtMOV_CAIXA.Enabled) then
        dbedtMOV_CAIXA.SetFocus
      else
      if (dbcbbMOV_DEBITO_CREDITO.Enabled) then
        dbcbbMOV_DEBITO_CREDITO.SetFocus;
    end;
  end
  else
  if (pSituacao = 'COMP') then
  begin
    if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_COMPENSADO.AsString = 'S') then
    begin
      dbedtMOV_DT_COMPENSADO.Enabled := True;
      dbedtMOV_DT_AGENDADO.Enabled := False;
      dbedtMOV_DT_COMPENSADO.SetFocus;
    end
    else
    begin
      dbedtMOV_DT_COMPENSADO.Enabled := False;
      dbedtMOV_DT_AGENDADO.Enabled := True;
      dbedtMOV_DT_AGENDADO.SetFocus;
    end;
  end;
end;

procedure TFrmManMovimentoCaixa.btnAlterarGrupoClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    edtCodigoPlanoContas.SetFocus;
  end;
end;

procedure TFrmManMovimentoCaixa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Movimento de Caixa?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassMovimentoCaixa.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoCaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Plano de Contas?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassMovimentoCaixa.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoCaixa.btnIncluirGrupoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

procedure TFrmManMovimentoCaixa.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtMOV_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtMOV_CAIXA.Text));
  try
    if (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtMOV_CAIXA.Clear;
      dbedtMOV_CAIXA.SetFocus;
      Exit;
    end;
    if ((Acao = 'I') or (Acao = 'A')) then
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CONTA_CAIXA.AsInteger := vCaixa.PCaxContaAtivo;

    edtNomeCaixa.Text := vCaixa.PCaxNome;
    dbedtMOV_CAIXA.Enabled := (vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManMovimentoCaixa.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  if (edtCodigoPlanoContas.Text = EmptyStr) and not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger > 0) then
  begin
    edtDescricaoPlanoContas.Clear;
    Exit;
  end;
  if (edtCodigoPlanoContas.Text <> EmptyStr) then
    vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(0, edtCodigoPlanoContas.Text)
  else
    vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger, EmptyStr);

  edtCodigoPlanoContas.Text := vPlanoContas.pCodigo;
  edtDescricaoPlanoContas.Text := vPlanoContas.pDescricao;

  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vPlanoContas.pId = 0) then
    begin
      MessageDlg('Plano de contas não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.Clear;
      edtCodigoPlanoContas.Clear;
      edtCodigoPlanoContas.SetFocus;
      Exit;
    end;
    if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
    begin
      MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
      if (Acao = 'I') or (Acao = 'A') then
        DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.Clear;
      edtCodigoPlanoContas.Clear;
      edtCodigoPlanoContas.SetFocus;
      Exit;
    end;
//    if ((vPlanoContas.pTipoConta = 'D') and not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO.AsString = 'D')) or
//       ((vPlanoContas.pTipoConta = 'R') and not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO.AsString = 'C'))then
//    begin
//      MessageDlg('Tipo de Plano de contas não compatível com Tipo do Movimento, verifique!', mtWarning, [mbOk], 0);
//      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.Clear;
//      edtCodigoPlanoContas.Clear;
//      edtDescricaoPlanoContas.Clear;
//      edtCodigoPlanoContas.SetFocus;
//      Exit;
//    end;
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger := vPlanoContas.pId;
  end;
end;

procedure TFrmManMovimentoCaixa.dbcbbMOV_COMPENSADOExit(Sender: TObject);
begin
  inherited;
  // Se sim status COMPENSADO, DT. Agendamento NULL e informar DT Compensação
  // Se Não Status AGENDADO, Informa DT. Agendamento e Dt Compensação Null
  if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_COMPENSADO.AsString = 'S') then
  begin
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_STATUS.AsString := 'P';
    if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsDateTime = 0) then
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsDateTime := getDate;
  end
  else
  begin
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_STATUS.AsString := 'A';
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_AGENDADO.AsDateTime := getDate;
    DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.Clear;
  end;
  AjustarControlesTela('COMP');
end;

procedure TFrmManMovimentoCaixa.dbedtMOV_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtMOV_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManMovimentoCaixa.dbedtMOV_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoCaixa.dbedtMOV_CAIXAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtMOV_CAIXA.Text = EmptyStr) then
    dbedtMOV_CAIXAButtonClick(sender);
end;

procedure TFrmManMovimentoCaixa.edtCodigoPlanoContasButtonClick(
  Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  try
    vTipo := EmptyStr;

    if (TGlobal.GetInstance.EmpcTipoPlanoContas = 'R') then
    begin
      if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO.AsString = 'D') then
        vTipo := 'D'
      else
        vTipo := 'R';
    end;

    UClassPlanoContas.AbrirQueryPesquisa(vTipo, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      edtCodigoPlanoContas.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarDadosPlanoContas;
      edtCodigoPlanoContas.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManMovimentoCaixa.edtCodigoPlanoContasExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoCaixa.edtCodigoPlanoContasKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtCodigoPlanoContas.Text = EmptyStr) then
    edtCodigoPlanoContasButtonClick(sender);
end;

procedure TFrmManMovimentoCaixa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //fechar query lista
  UClassCaixa.FecharQueryLista;
  UClassPlanoContas.FecharQueryLista;
end;

procedure TFrmManMovimentoCaixa.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassMovimentoCaixa.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManMovimentoCaixa.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAIXA', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_CAIXA.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtMOV_CAIXA.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PLANO DE CONTAS', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsString)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    edtCodigoPlanoContas.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_COMPENSADO.AsString = 'N') and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DT. AGENDAMENTO', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_AGENDADO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtMOV_DT_AGENDADO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_COMPENSADO.AsString = 'S') and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DT. COMPENSAÇÃO', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_DT_COMPENSADO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtMOV_DT_COMPENSADO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_VALOR.AsCurrency > 0) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := ' O campo obrigatório VALOR está em branco! - VERIFIQUE';
    dbedtMOV_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  if (TGlobal.GetInstance.EmpcObrigarPlanoContas = 'S') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PLANO DE CONTAS', DMMovimentoCaixa.fdqryTB_MOVIMENTO_CAIXAMOV_PLANO_CONTA.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      edtCodigoPlanoContas.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
