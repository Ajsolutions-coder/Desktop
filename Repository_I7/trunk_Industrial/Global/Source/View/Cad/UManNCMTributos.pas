unit UManNCMTributos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  JvDBControls, cxMaskEdit, cxDropDownEdit,
  cxDBLookupComboBox, JvExStdCtrls, JvCombobox, JvDBCombobox, cxMemo,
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
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, cxLookupEdit, cxDBLookupEdit, ACBrBase,
  ACBrEnterTab, cxDBEdit;

type
  TFrmManNCMTributo = class(TFrmManPadrao)
    lbl1: TLabel;
    dbcbbNCMT_ESTADO: TcxDBLookupComboBox;
    pnl1: TPanel;
    grpICMSST: TGroupBox;
    lbl6: TLabel;
    dbcbbNCMT_ICMS_ST_MOD_BC: TJvDBComboBox;
    grpICMS: TGroupBox;
    lbl12: TLabel;
    lbl18: TLabel;
    lbl5: TLabel;
    dbcbbNCMT_ICMS_MOD_BC: TJvDBComboBox;
    dbedtNCMT_ICMS_ALIQ: TJvDBCalcEdit;
    dbedtNCMT_ICMS_RED_BC: TJvDBCalcEdit;
    Label1: TLabel;
    dbcbbNCMT_TIPO_DEST: TJvDBComboBox;
    dbcbbNCMT_TIPO_PROD: TJvDBComboBox;
    Label2: TLabel;
    Label8: TLabel;
    dbedtNCMT_CFOP: TJvDBComboEdit;
    GroupBox1: TGroupBox;
    Label51: TLabel;
    dbcbbPRDT_ICMS_ORIGEM: TJvDBComboBox;
    Label5: TLabel;
    edtGrupoCFOP: TcxTextEdit;
    Label3: TLabel;
    dbedtNCMT_FCP_ALIQ: TJvDBCalcEdit;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl7: TLabel;
    Label6: TLabel;
    dbedtNCMT_ICMS_ST_ALIQ: TJvDBCalcEdit;
    dbedtNCMT_ICMS_ST_RED_BC: TJvDBCalcEdit;
    dbedtNCMT_ICMS_ST_MVA: TJvDBCalcEdit;
    dbedtNCMT_FCP_ST_ALIQ: TJvDBCalcEdit;
    pgcICMS: TPageControl;
    tsSimplesNacional: TTabSheet;
    Panel2: TPanel;
    Label61: TLabel;
    dbcbbNCMT_ICMS_CSOSN: TJvDBComboBox;
    tsRegimeNormal: TTabSheet;
    pnlTributacaoNormal: TPanel;
    Label57: TLabel;
    dbcbbNCMT_ICMS_CST: TJvDBComboBox;
    Label78: TLabel;
    dbedtNCMT_DIF_ALIQ: TJvDBCalcEdit;
    Label76: TLabel;
    dbcbbNCMT_MOT_DESON: TJvDBComboBox;
    dbedtNCMT_COD_BENEF: TcxDBTextEdit;
    Label77: TLabel;
    btnMvaAjustado: TSpeedButton;
    grpIPI: TGroupBox;
    Label4: TLabel;
    dbcbbNCMT_IPI_CST: TJvDBComboBox;
    dbedtNCMT_IPI_ALIQ: TJvDBCalcEdit;
    Label19: TLabel;
    pnl2: TPanel;
    pnl3: TPanel;
    btnAlterarNCM: TSpeedButton;
    btnIncluirNCM: TSpeedButton;
    dbedtNCMT_MSG_FISCAL: TJvDBComboEdit;
    mmoMensagem: TcxMemo;
    grp1: TGroupBox;
    dbedtNCMT_PRECO_BASE: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbNCMT_ESTADOExit(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtNCMT_CFOPExit(Sender: TObject);
    procedure dbedtNCMT_CFOPButtonClick(Sender: TObject);
    procedure dbcbbNCMT_ICMS_CSTChange(Sender: TObject);
    procedure dbedtNCMT_MSG_FISCALExit(Sender: TObject);
    procedure btnIncluirNCMClick(Sender: TObject);
    procedure btnAlterarNCMClick(Sender: TObject);
    procedure dbedtNCMT_MSG_FISCALButtonClick(Sender: TObject);
    procedure dbcbbNCMT_ICMS_CSOSNChange(Sender: TObject);
    procedure btnMvaAjustadoClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosEstado();
    procedure CarregarDadosCFOP();
    procedure CarregarDadosMsg();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure HabilitarDesabilitarCampos();
    
  public
    { Public declarations }
  end;

var
  FrmManNCMTributo: TFrmManNCMTributo;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCidade, UDMCidade, UClassCFOP,
  UntPesquisar, UClassNCMGrupo,
  UDMNCMGrupo, UClassCFOPGrupo, UClassNCMTributoMsg,
  UManNCMTributoMsg, UDMNCMTributoMsg, UManNCMCalcMVA;

procedure TFrmManNCMTributo.btnAlterarNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MSG_FISCAL.AsInteger > 0))then
      Exit;
    vAberturaNCM.pInteger01 := DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MSG_FISCAL.AsInteger;
    try
      FrmManNCMTributoMsg := TFrmManNCMTributoMsg.Create(Self, 'A', vAberturaNCM);
      FrmManNCMTributoMsg.ShowModal;
    finally
      FrmManNCMTributoMsg.Release;
    end;
  finally
    dbedtNCMT_MSG_FISCAL.SetFocus;
  end;
end;

procedure TFrmManNCMTributo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Tributo do NCM?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNCMGrupo.FinalizarCadastroTributoUF('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Grade do produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassNCMGrupo.FinalizarCadastroTributoUF('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributo.btnIncluirNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  vAberturaNCM.pInteger01 := 0;
  try
    FrmManNCMTributoMsg := TFrmManNCMTributoMsg.Create(Self, 'I', vAberturaNCM);
    FrmManNCMTributoMsg.ShowModal;
  finally
    FrmManNCMTributoMsg.Release;
  end;
end;

procedure TFrmManNCMTributo.btnMvaAjustadoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManNCMCalcMVA, FrmManNCMCalcMVA);
  try
    if (FrmManNCMCalcMVA.ShowModal = mrOk) then
      DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_ST_MVA.AsCurrency := DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MVA_AJUSTADO.AsCurrency;
  finally
    FreeAndNil(FrmManNCMCalcMVA);
  end;
end;

procedure TFrmManNCMTributo.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (dbedtNCMT_CFOP.Text = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_CFOP.AsString);
  try
    if (Acao = 'I') then
    begin
      if (vCFOP.CfopCodigo = EmptyStr) then
      begin
        DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_CFOP.Clear;
        dbedtNCMT_CFOP.SetFocus;
        raise Exception.Create('CFOP informado não Existe');
      end;
    end;
    if (vCFOP.CfopGrupo > 0) then
      edtGrupoCFOP.Text := UClassCFOPGrupo.RetornarDadosCFOPGrupo(vCFOP.CfopGrupo).CfopgDescricao;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManNCMTributo.CarregarDadosEstado;
var
  vEstado: TEstado;
begin
  inherited;
  if (not (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ESTADO.AsInteger > 0)) then
    exit;

  vEstado := UClassCidade.RetornaDadosEstado(DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ESTADO.AsInteger);
  if (vEstado.EstId = 0) then
  begin
    MessageDlg('Não existe Estado Cadastrado para o ID informado', mtWarning, [mbOK], 0);
    DMCidade.fdqryTB_CIDADECID_ESTADO.Clear;
    dbcbbNCMT_ESTADO.SetFocus;
  end;
end;

procedure TFrmManNCMTributo.CarregarDadosMsg;
var
  vNCM: TNCMTributoMsg;
begin
  if not(DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MSG_FISCAL.AsInteger > 0) then
    Exit;
  vNCM := UClassNCMTributoMsg.RetornarDadosMsg(DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MSG_FISCAL.AsInteger);
  mmoMensagem.Text := vNCM.NMsgMensagem;
  try
    if (Acao = 'I') then
    begin
      if (vNCM.NMsgId = 0) then
      begin
        DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIBNCMG_NCM.Clear;
        dbedtNCMT_MSG_FISCAL.SetFocus;
        raise Exception.Create('Mensagem Fiscal informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManNCMTributo.dbcbbNCMT_ESTADOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEstado();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_TRIBUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributo.dbcbbNCMT_ICMS_CSOSNChange(Sender: TObject);
begin
  inherited;
  HabilitarDesabilitarCampos;
end;

procedure TFrmManNCMTributo.dbcbbNCMT_ICMS_CSTChange(Sender: TObject);
begin
  inherited;
  HabilitarDesabilitarCampos;
end;

procedure TFrmManNCMTributo.dbedtNCMT_CFOPButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa('S'), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_CFOP.AsString := UClassCFOP.RetornarQueryPesquisa('S').FieldByName('cfop_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_TRIBUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributo.dbedtNCMT_CFOPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOP;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_TRIBUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributo.dbedtNCMT_MSG_FISCALButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCMTributoMsg.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Mensagens Fiscais';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_MSG_FISCAL.AsInteger := DMNCMTributoMsg.fdqryPESQUISA_NCM_TRIBUTO_MSGNMSG_ID.AsInteger;
        CarregarDadosMsg;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCMTributoMsg.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_GRUPO_TRIB), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributo.dbedtNCMT_MSG_FISCALExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMsg;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_TRIBUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNCMTributo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNCMGrupo.IniciarCadastroTributoUF(Acao, ParametroAbertura);
    HabilitarDesabilitarCampos();
    CarregarDadosEstado();
    CarregarDadosCFOP();
    CarregarDadosMsg();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbNCMT_ESTADO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNCMGrupo.fdqryTB_NCM_TRIBUTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNCMTributo.HabilitarDesabilitarCampos;
begin
  // Impostos
  if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
  begin
    pgcICMS.ActivePage :=  tsSimplesNacional;

    if (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = EmptyStr) then
    begin
      dbedtNCMT_ICMS_ALIQ.Enabled      := False;
      dbedtNCMT_ICMS_RED_BC.Enabled    := False;
      dbedtNCMT_ICMS_ST_ALIQ.Enabled   := False;
      dbedtNCMT_ICMS_ST_MVA.Enabled    := False;
      dbedtNCMT_ICMS_ST_RED_BC.Enabled := False;
      Exit;
    end;

    dbedtNCMT_ICMS_ALIQ.Enabled      :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = '900';
    dbcbbNCMT_ICMS_MOD_BC.Enabled    :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = '900';
    dbedtNCMT_ICMS_RED_BC.Enabled    :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = '900';
    dbedtNCMT_FCP_ALIQ.Enabled       :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = '900';

    if not(TGlobal.GetInstance.EmpcUsaRet = 'S') then
    begin
      dbedtNCMT_ICMS_ST_ALIQ.Enabled   :=  (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsInteger in [201, 202, 203]) or
                                           (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = '900');

      dbcbbNCMT_ICMS_ST_MOD_BC.Enabled :=  (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsInteger in [201, 202, 203]) or
                                           (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = '900');

      dbedtNCMT_ICMS_ST_MVA.Enabled    :=  (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsInteger in [201, 202, 203]) or
                                           (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = '900');

      dbedtNCMT_ICMS_ST_RED_BC.Enabled :=  (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsInteger in [201, 202, 203]) or
                                           (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString = '900');

      dbedtNCMT_FCP_ST_ALIQ.Enabled    :=  dbedtNCMT_ICMS_ST_ALIQ.Enabled;
    end;
  end
  else
  begin
    pgcICMS.ActivePage :=  tsRegimeNormal;

    if (DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsString = EmptyStr) then
    begin
      dbedtNCMT_ICMS_ALIQ.Enabled      := False;
      dbedtNCMT_ICMS_RED_BC.Enabled    := False;
      dbedtNCMT_ICMS_ST_ALIQ.Enabled   := False;
      dbedtNCMT_ICMS_ST_MVA.Enabled    := False;
      dbedtNCMT_ICMS_ST_RED_BC.Enabled := False;
      Exit;
    end;

    dbedtNCMT_ICMS_ALIQ.Enabled      :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsInteger in [00, 10, 20, 51, 70, 90];
    dbedtNCMT_FCP_ALIQ.Enabled       :=  dbedtNCMT_ICMS_ALIQ.Enabled;
    dbcbbNCMT_ICMS_MOD_BC.Enabled    :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsInteger in [00, 10, 20, 51, 70, 90];
    dbedtNCMT_ICMS_RED_BC.Enabled    :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsInteger in [20, 51, 70, 90];
    dbedtNCMT_ICMS_ST_ALIQ.Enabled   :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsInteger in [10, 51, 70, 90];

    if not(TGlobal.GetInstance.EmpcUsaRet = 'S') then
    begin
      dbedtNCMT_FCP_ST_ALIQ.Enabled    :=  dbedtNCMT_ICMS_ST_ALIQ.Enabled;
      dbcbbNCMT_ICMS_ST_MOD_BC.Enabled :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsInteger in [10, 30, 70, 90];
      dbedtNCMT_ICMS_ST_MVA.Enabled    :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsInteger in [10, 30, 70, 90];
      dbedtNCMT_ICMS_ST_RED_BC.Enabled :=  DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsInteger in [70, 30, 90];
    end;
  end;

  if (TGlobal.GetInstance.EmpcUsaRet = 'S') then
  begin
    dbcbbNCMT_ICMS_ST_MOD_BC.Enabled := True;
    dbedtNCMT_ICMS_ST_ALIQ.Enabled := True;
    dbedtNCMT_ICMS_ST_MVA.Enabled := True;
    dbedtNCMT_ICMS_ST_RED_BC.Enabled := True;
    dbedtNCMT_FCP_ST_ALIQ.Enabled := True;
  end;
end;

function TFrmManNCMTributo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESTADO', DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ESTADO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNCMT_ESTADO.SetFocus;
    Result := False;
    Exit;
  end;
  if ((TGlobal.GetInstance.EmpCrt = 1) or (TGlobal.GetInstance.EmpCrt = 4)) then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CSOSN', DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CSOSN.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNCMT_ICMS_CSOSN.SetFocus;
      Result := False;
      Exit;
    end;
  end
  else
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST', DMNCMGrupo.fdqryTB_NCM_TRIBUTONCMT_ICMS_CST.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbcbbNCMT_ICMS_CST.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
