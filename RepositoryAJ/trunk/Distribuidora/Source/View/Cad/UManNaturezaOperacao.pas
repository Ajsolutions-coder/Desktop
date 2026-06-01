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
  dxSkinXmas2008Blue, Vcl.Menus, cxButtons, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmManNaturezaOperacao = class(TFrmManPadrao)
    Label1: TLabel;
    Label5: TLabel;
    Label21: TLabel;
    dbedtNOP_ID: TcxDBTextEdit;
    dbedtNOP_DESCRICAO: TcxDBTextEdit;
    dbcbbNOP_STATUS: TJvDBComboBox;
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
    lbl49: TLabel;
    lbl50: TLabel;
    dbedtNOP_CFOP_GRUPO: TJvDBComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    Label39: TLabel;
    dbedtNOP_ALIQ_CREDITO_ICMS: TJvDBCalcEdit;
    tsPlanoContas: TTabSheet;
    pnlPlanoContas: TPanel;
    grpAVista: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    Label20: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    Label24: TLabel;
    edtDescDebAVista: TcxTextEdit;
    dbedtNOP_CONTA_DEBITO_AVISTA: TJvDBComboEdit;
    edtCodDebAVista: TcxTextEdit;
    edtDescCredAVista: TcxTextEdit;
    dbedtNOP_CONTA_CREDITO_AVISTA: TJvDBComboEdit;
    edtCodCredAVista: TcxTextEdit;
    grpPrazo: TGroupBox;
    Label12: TLabel;
    Label13: TLabel;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    Label17: TLabel;
    edtDescDebAPrazo: TcxTextEdit;
    dbedtNOP_CONTA_DEBITO_APRAZO: TJvDBComboEdit;
    edtCodDebAPrazo: TcxTextEdit;
    edtDescCredAPrazo: TcxTextEdit;
    dbedtNOP_CONTA_CREDITO_APRAZO: TJvDBComboEdit;
    edtCodCredAPrazo: TcxTextEdit;
    grpCartao: TGroupBox;
    lbl10: TLabel;
    lbl11: TLabel;
    btnAlterarContaDebito: TSpeedButton;
    btnIncluirConta: TSpeedButton;
    Label4: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Label11: TLabel;
    edtDescDebCartao: TcxTextEdit;
    dbedtNOP_CONTA_DEBITO_CARTAO: TJvDBComboEdit;
    edtCodDebCartao: TcxTextEdit;
    edtDescCredCartao: TcxTextEdit;
    dbedtNOP_CONTA_CREDITO_CARTAO: TJvDBComboEdit;
    edtCodCredCartao: TcxTextEdit;
    pnlRodape: TPanel;
    grpMsgFiscal: TGroupBox;
    dbmmoNOP_MENSAGEM: TcxDBMemo;
    pnlLeft: TPanel;
    dbchkNOP_PADRAO: TcxDBCheckBox;
    dbchkNOP_GERA_FINANCEIRO: TcxDBCheckBox;
    dbchkNOP_MOVIMENTA_ESTOQUE: TcxDBCheckBox;
    dbchkNOP_PEDIR_LIBERACAO: TcxDBCheckBox;
    dbchkNOP_EXPORTAR: TcxDBCheckBox;
    Label36: TLabel;
    Label178: TLabel;
    btnAlterarRegra: TSpeedButton;
    btnInccluirRegra: TSpeedButton;
    Label179: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    JvDBComboBox1: TJvDBComboBox;
    dbedtNOP_REGRA_TRIBUTARIA: TJvDBComboEdit;
    edtDescricaoRegra: TcxTextEdit;
    edtRegraCST: TcxTextEdit;
    edtRegracClassTrib: TcxTextEdit;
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
    procedure dbedtNOP_CONTA_DEBITO_AVISTAButtonClick(Sender: TObject);
    procedure dbedtNOP_CONTA_DEBITO_APRAZOButtonClick(Sender: TObject);
    procedure dbedtNOP_CONTA_CREDITO_APRAZOButtonClick(Sender: TObject);
    procedure dbedtNOP_CONTA_DEBITO_CARTAOButtonClick(Sender: TObject);
    procedure dbedtNOP_CONTA_CREDITO_CARTAOButtonClick(Sender: TObject);
    procedure dbedtNOP_CONTA_CREDITO_AVISTAButtonClick(Sender: TObject);
    procedure dbedtNOP_CONTA_DEBITO_AVISTAExit(Sender: TObject);
    procedure dbedtNOP_CONTA_CREDITO_AVISTAExit(Sender: TObject);
    procedure dbedtNOP_CONTA_DEBITO_APRAZOExit(Sender: TObject);
    procedure dbedtNOP_CONTA_CREDITO_APRAZOExit(Sender: TObject);
    procedure dbedtNOP_CONTA_DEBITO_CARTAOExit(Sender: TObject);
    procedure dbedtNOP_CONTA_CREDITO_CARTAOExit(Sender: TObject);
    procedure dbedtNOP_REGRA_TRIBUTARIAButtonClick(Sender: TObject);
    procedure dbedtNOP_REGRA_TRIBUTARIAExit(Sender: TObject);
    procedure btnInccluirRegraClick(Sender: TObject);
    procedure btnAlterarRegraClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure DefinirNatOpPadrao();
    procedure AjustarControlesTela();
    procedure CarregarDadosCFOP();
    procedure CarregarDadosCFOPGrupo();
    procedure CarregarDadosContaCreditoAPrazo;
    procedure CarregarDadosContaCreditoAVista;
    procedure CarregarDadosContaCreditoCartao;
    procedure CarregarDadosContaDebitoAPrazo;
    procedure CarregarDadosContaDebitoAVista;
    procedure CarregarDadosContaDebitoCartao;
    procedure CarregarDadosRegraTributaria;
    function VerificarNatOpPadrao(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManNaturezaOperacao: TFrmManNaturezaOperacao;

implementation

{$R *.dfm}

uses UDMNaturezaOperacao, UClassGlobal, UClassNaturezaOperacao, UClassCFOPGrupo,
  UDMCfopGrupo, UDMCfop, UClassPlanoContas, UDMPlanoContas, UClassRegraTributaria;

{ TFrmManNaturezaOperacao }

procedure TFrmManNaturezaOperacao.AjustarControlesTela;
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  pnlPlanoContas.Enabled := ((Acao = 'I') or (Acao = 'A'));

  if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbNOP_STATUS.SetFocus;

//dbcbbNOP_EMITIR_RECEBER.Enabled          := (Acao <> 'A');
//dbcbbNOP_TIPO.Enabled                    := (Acao <> 'A');
//  dbcbbNOP_GERA_FINANCEIRO.Enabled         := (Acao <> 'A');
//  dbcbbNOP_MOVIMENTA_ESTOQUE.Enabled       := (Acao <> 'A');
//dbcbbNOP_DESTINATARIO_REMETENTE.Enabled  := (Acao <> 'A');
  CarregarDadosCFOPGrupo;
  CarregarDadosContaCreditoAPrazo;
  CarregarDadosContaDebitoAPrazo;
  CarregarDadosContaCreditoAVista;
  CarregarDadosContaDebitoAVista;
  CarregarDadosContaCreditoCartao;
  CarregarDadosContaDebitoCartao;
  CarregarDadosRegraTributaria;
end;


procedure TFrmManNaturezaOperacao.btnAlterarRegraClick(Sender: TObject);
var
  vAberturaRegra: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMNaturezaOperacao.fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA.AsInteger > 0))then
    Exit;
  InitParametro(vAberturaRegra);
  vAberturaRegra.pInteger01 := DMNaturezaOperacao.fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA.AsInteger;
  TRegraTRibutariaController.AbrirManutencao(Self, 'A', vAberturaRegra);
end;

procedure TFrmManNaturezaOperacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
      and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Natureza de Operação?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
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

procedure TFrmManNaturezaOperacao.btnInccluirRegraClick(Sender: TObject);
var
  vAberturaRegra: TParametro;
begin
  inherited;
   InitParametro(vAberturaRegra);
   TRegraTributariaController.AbrirManutencao(Self, 'I', vAberturaRegra);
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

procedure TFrmManNaturezaOperacao.CarregarDadosContaCreditoAPrazo;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodCredAPrazo.Clear;
  edtDescCredAPrazo.Clear;
  if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_APRAZO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_APRAZO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_APRAZO.Clear;
        edtCodCredAPrazo.Clear;
        edtDescCredAPrazo.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_APRAZO.Clear;
        dbedtNOP_CONTA_CREDITO_APRAZO.SetFocus;
        Exit;
      end;
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_APRAZO.AsInteger := vPlanoContas.pId;
    end;
    edtCodCredAPrazo.Text := vPlanoContas.pCodigo;
    edtDescCredAPrazo.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNaturezaOperacao.CarregarDadosContaCreditoAVista;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodCredAVista.Clear;
  edtDescCredAVista.Clear;
  if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_AVISTA.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_AVISTA.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_AVISTA.Clear;
        edtCodCredAVista.Clear;
        edtDescCredAVista.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_AVISTA.Clear;
        dbedtNOP_CONTA_CREDITO_AVISTA.SetFocus;
        Exit;
      end;
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_AVISTA.AsInteger := vPlanoContas.pId;
    end;
    edtCodCredAVista.Text := vPlanoContas.pCodigo;
    edtDescCredAVista.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNaturezaOperacao.CarregarDadosContaCreditoCartao;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodCredCartao.Clear;
  edtDescCredCartao.Clear;
  if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_CARTAO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_CARTAO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_CARTAO.Clear;
        edtCodCredCartao.Clear;
        edtDescCredCartao.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_CARTAO.Clear;
        dbedtNOP_CONTA_CREDITO_CARTAO.SetFocus;
        Exit;
      end;
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_CARTAO.AsInteger := vPlanoContas.pId;
    end;
    edtCodCredCartao.Text := vPlanoContas.pCodigo;
    edtDescCredCartao.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNaturezaOperacao.CarregarDadosContaDebitoAPrazo;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodDebAPrazo.Clear;
  edtDescDebAPrazo.Clear;
  if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_APRAZO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_APRAZO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_APRAZO.Clear;
        edtCodDebAPrazo.Clear;
        edtDescDebAPrazo.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_APRAZO.Clear;
        dbedtNOP_CONTA_DEBITO_APRAZO.SetFocus;
        Exit;
      end;
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_APRAZO.AsInteger := vPlanoContas.pId;
    end;
    edtCodDebAPrazo.Text  := vPlanoContas.pCodigo;
    edtDescDebAPrazo.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNaturezaOperacao.CarregarDadosContaDebitoAVista;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodDebAVista.Clear;
  edtDescDebAVista.Clear;
  if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_AVISTA.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_AVISTA.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_AVISTA.Clear;
        edtCodDebAVista.Clear;
        edtDescDebAVista.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_AVISTA.Clear;
        dbedtNOP_CONTA_DEBITO_AVISTA.SetFocus;
        Exit;
      end;
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_AVISTA.AsInteger := vPlanoContas.pId;
    end;
    edtCodDebAVista.Text  := vPlanoContas.pCodigo;
    edtDescDebAVista.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNaturezaOperacao.CarregarDadosContaDebitoCartao;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodDebCartao.Clear;
  edtDescDebCartao.Clear;
  if not(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_CARTAO.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_CARTAO.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_CARTAO.Clear;
        edtCodDebCartao.Clear;
        edtDescDebCartao.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_CARTAO.Clear;
        dbedtNOP_CONTA_DEBITO_CARTAO.SetFocus;
        Exit;
      end;
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_CARTAO.AsInteger := vPlanoContas.pId;
    end;
    edtCodDebCartao.Text  := vPlanoContas.pCodigo;
    edtDescDebCartao.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManNaturezaOperacao.CarregarDadosRegraTributaria;
var
  vRegra: TRegraTributaria;
begin
  edtDescricaoRegra.Clear;
  if (DMNaturezaOperacao.fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA.AsInteger = 0) then
  begin
    if (Acao = 'I') or (Acao = 'A') then
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA.Clear;
    Exit;
  end;
  vRegra := TRegraTributariaController.RetornarDadosRegraTributaria(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vRegra.RtbId = 0) then
      begin
        DMNaturezaOperacao.fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA.Clear;
        dbedtNOP_REGRA_TRIBUTARIA.SetFocus;
        raise Exception.Create('Regra Tributária informada não Existe');
      end;
    end;
    edtDescricaoRegra.Text := vRegra.RtbDescricao;
    edtRegraCST.Text := vRegra.RtbCSTCBSIBS;
    edtRegracClassTrib.Text := vRegra.RtbClassTrib;
  finally
    FreeAndnil(vRegra);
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

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_CREDITO_APRAZOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_APRAZO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCreditoAPrazo;
      dbedtNOP_CONTA_DEBITO_APRAZO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_CREDITO_APRAZOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCreditoAPrazo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_CREDITO_AVISTAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_AVISTA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCreditoAVista;
      dbedtNOP_CONTA_CREDITO_AVISTA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_CREDITO_AVISTAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCreditoAVista;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_CREDITO_CARTAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_CREDITO_CARTAO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCreditoCartao;
      dbedtNOP_CONTA_CREDITO_CARTAO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_CREDITO_CARTAOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCreditoCartao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_DEBITO_APRAZOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_APRAZO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDebitoAPrazo;
      dbedtNOP_CONTA_DEBITO_APRAZO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_DEBITO_APRAZOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebitoAPrazo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_DEBITO_AVISTAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_AVISTA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDebitoAVista;
      dbedtNOP_CONTA_DEBITO_AVISTA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_DEBITO_AVISTAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebitoAVista;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_DEBITO_CARTAOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNaturezaOperacao.fdqryTB_NAT_OPNOP_CONTA_DEBITO_CARTAO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDebitoCartao;
      dbedtNOP_CONTA_DEBITO_CARTAO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_CONTA_DEBITO_CARTAOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDebitoCartao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNaturezaOperacao.fdqryTB_NAT_OP), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_REGRA_TRIBUTARIAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    DmNaturezaOperacao.fdqryTB_NAT_OPNOP_REGRA_TRIBUTARIA.Asinteger := TRegraTRibutariaController.AbrirTelaPesquisa(Self);
    CarregarDadosRegraTributaria();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.dbedtNOP_REGRA_TRIBUTARIAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosRegraTributaria();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNaturezaOperacao.DefinirNatOpPadrao;
var
  vNatOp: TNaturezaOperacao;
begin
  vNatOp := UClassNaturezaOperacao.RetornarNatOpPadrao(DMNaturezaOperacao.fdqryTB_NAT_OPNOP_EMITIR_RECEBER.AsString);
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
