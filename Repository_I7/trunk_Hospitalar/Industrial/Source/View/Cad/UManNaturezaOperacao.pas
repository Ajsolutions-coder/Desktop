unit UManNaturezaOperacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls,
  cxContainer, Vcl.Mask,
  JvDBControls, cxDBEdit, JvCombobox, JvDBCombobox,
  cxTextEdit, UntPesquisar, UClassCFOP,
  cxCheckBox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, JvExMask, JvToolEdit, cxMemo, JvExStdCtrls, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls, JvBaseEdits,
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
  dxSkinXmas2008Blue, UManPlanoContas;

type
  TFrmManNaturezaOperacao = class(TFrmManPadrao)
    Label1: TLabel;
    Label5: TLabel;
    Label21: TLabel;
    dbedtNOP_ID: TcxDBTextEdit;
    dbedtNOP_DESCRICAO: TcxDBTextEdit;
    dbcbbNOP_STATUS: TJvDBComboBox;
    grpMsgFiscal: TGroupBox;
    dbmmoNOP_MENSAGEM: TcxDBMemo;
    Label2: TLabel;
    dbcbbNOP_TIPO: TJvDBComboBox;
    Label3: TLabel;
    dbedtNOP_DESCRICAO_NF: TcxDBTextEdit;
    Label7: TLabel;
    dbcbbNOP_DESTINATARIO_REMETENTE: TJvDBComboBox;
    Label8: TLabel;
    dbedtNOP_CFOP: TJvDBComboEdit;
    Label10: TLabel;
    dbcbbNOP_EMITIR_RECEBER: TJvDBComboBox;
    dbchkNOP_PADRAO: TcxDBCheckBox;
    lbl49: TLabel;
    lbl50: TLabel;
    dbedtNOP_CFOP_GRUPO: TJvDBComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    dbchkNOP_GERA_FINANCEIRO: TcxDBCheckBox;
    dbchkNOP_MOVIMENTA_ESTOQUE: TcxDBCheckBox;
    dbchkNOP_EXPORTAR: TcxDBCheckBox;
    Label39: TLabel;
    dbedtNOP_ALIQ_CREDITO_ICMS: TJvDBCalcEdit;
    dbchkNOP_PEDIR_LIBERACAO: TcxDBCheckBox;
    Label12: TLabel;
    Label13: TLabel;
    btnAlterarPlanoContas: TSpeedButton;
    btnIncluirPlanoContas: TSpeedButton;
    Label14: TLabel;
    edtDescPlanoContas: TcxTextEdit;
    dbedtNOP_PLANO_CONTAS: TJvDBComboEdit;
    edtCodPlanoContas: TcxTextEdit;
    Label4: TLabel;
    lbl16: TLabel;
    dbedtNOP_SERIE: TcxDBTextEdit;
    dbcbbNOP_MODELO: TJvDBComboBox;
    dbchkNOP_MOV_EST_GERENCIAL: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtNOP_CFOPButtonClick(Sender: TObject);
    procedure dbedtNOP_CFOPExit(Sender: TObject);
    procedure dbedtNOP_CFOPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbchkNOP_PADRAOExit(Sender: TObject);
    procedure dbedtNOP_CFOP_GRUPOExit(Sender: TObject);
    procedure dbedtNOP_CFOP_GRUPOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNOP_CFOP_GRUPOButtonClick(Sender: TObject);
    procedure dbedtNOP_PLANO_CONTASButtonClick(Sender: TObject);
    procedure dbedtNOP_CONTA_CREDITO_AVISTAExit(Sender: TObject);
    procedure dbedtNOP_PLANO_CONTASExit(Sender: TObject);
    procedure btnIncluirPlanoContasClick(Sender: TObject);
    procedure btnAlterarPlanoContasClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure DefinirNatOpPadrao();
    procedure AjustarControlesTela();
    procedure CarregarDadosCFOP();
    procedure CarregarDadosCFOPGrupo();
    procedure CarregarDadosPlanoContas;
    function VerificarNatOpPadrao(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManNaturezaOperacao: TFrmManNaturezaOperacao;

implementation

{$R *.dfm}

uses UDMNaturezaOperacao, UClassGlobal, UClassNaturezaOperacao, UClassCFOPGrupo,
  UDMCfopGrupo, UDMCfop, UClassPlanoContas, UDMPlanoContas;

{ TFrmManNaturezaOperacao }

procedure TFrmManNaturezaOperacao.AjustarControlesTela;
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));

  if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbNOP_STATUS.SetFocus;

  dbcbbNOP_EMITIR_RECEBER.Enabled          := (Acao <> 'A');
  dbcbbNOP_TIPO.Enabled                    := (Acao <> 'A');
//  dbcbbNOP_GERA_FINANCEIRO.Enabled         := (Acao <> 'A');
//  dbcbbNOP_MOVIMENTA_ESTOQUE.Enabled       := (Acao <> 'A');
  dbcbbNOP_DESTINATARIO_REMETENTE.Enabled  := (Acao <> 'A');
  CarregarDadosCFOPGrupo;
  CarregarDadosPlanoContas;
end;


procedure TFrmManNaturezaOperacao.btnAlterarPlanoContasClick(Sender: TObject);
var
  vAberturaPlanoContas: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNaturezaOperacao.fdqryTB_NAT_OPNOP_PLANO_CONTAS.AsInteger > 0))then
      Exit;
    vAberturaPlanoContas.pInteger01 := DMNaturezaOperacao.fdqryTB_NAT_OPNOP_PLANO_CONTAS.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaPlanoContas);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtNOP_PLANO_CONTAS.SetFocus;
  end;
end;

procedure TFrmManNaturezaOperacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Natureza de Operação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNaturezaOperacao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Natureza de Operação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNaturezaOperacao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.btnIncluirPlanoContasClick(Sender: TObject);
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

procedure TFrmManNaturezaOperacao.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (dbedtNOP_CFOP.Text = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCFOP.CfopCodigo = EmptyStr) then
      begin
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP.Clear;
        dbedtNOP_CFOP.SetFocus;
        raise Exception.Create('CFOP informado não Existe');
      end;
      if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP_GRUPO.AsInteger > 0) and (vCFOP.CfopGrupo > 0) then
      begin
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP_GRUPO.AsInteger := vCFOP.CfopGrupo;
        CarregarDadosCFOPGrupo;
      end;
    end;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManNaturezaOperacao.CarregarDadosCFOPGrupo;
var
  vCfopGrupo : TCFOPGrupo;
begin
  if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP_GRUPO.AsInteger > 0) then
    Exit;
  vCfopGrupo := UClassCFOPGrupo.RetornarDadosCFOPGrupo(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP_GRUPO.AsInteger);
  edtDescricaoGrupo.Text := vCfopGrupo.CfopgDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vCfopGrupo.CfopgId = 0) then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP_GRUPO.Clear;
      edtDescricaoGrupo.Clear;
      dbedtNOP_CFOP_GRUPO.SetFocus;
      raise Exception.Create('Grupo de CFOP informada não existe.');
    end;
  end;

end;


procedure TFrmManNaturezaOperacao.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodPlanoContas.Clear;
  edtDescPlanoContas.Clear;
  if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_PLANO_CONTAS.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_PLANO_CONTAS.Clear;
        edtCodPlanoContas.Clear;
        edtDescPlanoContas.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_PLANO_CONTAS.Clear;
        dbedtNOP_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
    end;
    edtCodPlanoContas.Text := vPlanoContas.pCodigo;
    edtDescPlanoContas.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNaturezaOperacao.dbchkNOP_PADRAOExit(Sender: TObject);
begin
  inherited;
  if (dbchkNOP_PADRAO.Checked) then
  begin
    DefinirNatOpPadrao;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CFOPButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_TIPO.AsString), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP.AsString := DMCFOP.fdqryPESQUISA_CFOPCFOP_CODIGO.AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CFOPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOP;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CFOPKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNOP_CFOP.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNOP_CFOPButtonClick(Sender);
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CFOP_GRUPOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOPGrupo.RetornarQueryPesquisa(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_TIPO.AsString), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CFOP_GRUPO.AsInteger := DMCfopGrupo.fdqryPESQUISA_CFOP_GRUPOCFOPG_ID.AsInteger;
        CarregarDadosCFOPGrupo;
        dbedtNOP_CFOP_GRUPO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOPGrupo.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CFOP_GRUPOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOPGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CFOP_GRUPOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNOP_CFOP_GRUPO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNOP_CFOP_GRUPOButtonClick(Sender);
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_CREDITO_AVISTAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_PLANO_CONTASButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContas;
      dbedtNOP_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_PLANO_CONTASExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.DefinirNatOpPadrao;
var
  vNatOp: TNaturezaOperacao;
begin
  vNatOp := UClassNaturezaOperacao.RetornarNatOpPadrao;
  try
    // Se encontrou uma natureza padrao e ela não for a que esta sendo editada altera a natureza encontrada
    if (vNatOp.NopId > 0) and (vNatOp.NopId <> DMNaturezaOperacao.fdqryTB_NAT_OPNOP_ID.AsInteger)then
    begin
     if ((MessageDlg('A Natureza de Operação: ' + IntToStr(vNatOp.NopId) + ' - ' + vNatOp.NopDescricao + sLineBreak +
                     ' já está definida como padrão.' + sLineBreak +
                     'Tem certeza que deseja trocar Natureza padrão?', mtConfirmation, mbYesNo, 0) = mrNo))
     then
     begin
       dbchkNOP_PADRAO.Checked := False;
       Exit;
     end;
     // Desmarca NatOp Padrao encontrada
     UClassNaturezaOperacao.AlterarNatOpPadrao(vNatOp.NopId, 'N');
    end;
  finally
    FreeAndNil(vNatOp);
  end;
end;

procedure TFrmManNaturezaOperacao.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Natureza_Operacao';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_NATUREZA_OPERACAO', 'nop_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
  try
    UClassNaturezaOperacao.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManNaturezaOperacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'EMITIR / RECEBER', dbcbbNOP_EMITIR_RECEBER.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNOP_EMITIR_RECEBER.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO', dbcbbNOP_TIPO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNOP_TIPO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtNOP_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNOP_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO NFE', dbedtNOP_DESCRICAO_NF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNOP_DESCRICAO_NF.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CFOP', dbedtNOP_CFOP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNOP_CFOP.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'GERA FINANCEIRO', dbcbbNOP_GERA_FINANCEIRO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbcbbNOP_GERA_FINANCEIRO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MOVIMENTA ESTOQUE', dbcbbNOP_MOVIMENTA_ESTOQUE.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbcbbNOP_MOVIMENTA_ESTOQUE.SetFocus;
//    Result := False;
//    Exit;
//  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESTINATÁRIO / REMETENTE', dbcbbNOP_DESTINATARIO_REMETENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNOP_DESTINATARIO_REMETENTE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TFrmManNaturezaOperacao.VerificarNatOpPadrao(
  var mensagem: string): Boolean;
begin

end;

end.
