unit UManPlanoContasConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxControls, cxContainer, cxEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, cxButtons, Vcl.ComCtrls, Vcl.ExtCtrls, UDMPlanoContas,
  UClassPlanoContas, UClassGlobal, UntPesquisar, Vcl.Buttons;

type
  TFrmManPlanoContasConf = class(TFrmManPadrao)
    grpFinanceiro: TGroupBox;
    Label83: TLabel;
    Label84: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label89: TLabel;
    Label90: TLabel;
    Label73: TLabel;
    Label77: TLabel;
    Label79: TLabel;
    Label82: TLabel;
    Label85: TLabel;
    Label88: TLabel;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    Label94: TLabel;
    Label96: TLabel;
    Label97: TLabel;
    Label98: TLabel;
    Label99: TLabel;
    Label104: TLabel;
    Label105: TLabel;
    Label106: TLabel;
    Label107: TLabel;
    edtDescContaCheque: TcxTextEdit;
    dbedtPLCF_CHEQUE_RECEBER: TJvDBComboEdit;
    edtCodContaCheque: TcxTextEdit;
    edtDescContaJurosRec: TcxTextEdit;
    dbedtPLCF_JUROS_RECEBIDOS: TJvDBComboEdit;
    edtCodContaJurosRec: TcxTextEdit;
    edtDescCreditoRec: TcxTextEdit;
    dbedtPLCF_CREDITO_RECEBIMENTO: TJvDBComboEdit;
    edtCodCreditoRec: TcxTextEdit;
    edtDescContasReceber: TcxTextEdit;
    dbedtPLCF_CONTA_RECEBER: TJvDBComboEdit;
    edtCodContasReceber: TcxTextEdit;
    edtDescContaChequeEmitidos: TcxTextEdit;
    dbedtPLCF_CHEQUE_COMPENSAR: TJvDBComboEdit;
    edtCodContaChequesEmitidos: TcxTextEdit;
    edtDescMoraJurosPg: TcxTextEdit;
    dbedtPLCF_JUROS_PAGOS: TJvDBComboEdit;
    edtCodContaMoraJurosPg: TcxTextEdit;
    edtDescCreditoPag: TcxTextEdit;
    dbedtPLCF_CREDITO_PAGAMENTO: TJvDBComboEdit;
    edtCodCreditoPag: TcxTextEdit;
    edtDescContasPagar: TcxTextEdit;
    dbedtPLCF_CONTA_PAGAR: TJvDBComboEdit;
    edtCodContasPagar: TcxTextEdit;
    edtDescContaResiduoRec: TcxTextEdit;
    dbedtPLCF_RESIDUO_RECEBIMENTO: TJvDBComboEdit;
    edtCodContaResiduoRec: TcxTextEdit;
    edtDescContaResiduoPag: TcxTextEdit;
    dbedtPLCF_RESIDUO_PAGAMENTO: TJvDBComboEdit;
    edtCodContaResiduoPag: TcxTextEdit;
    edtDescContaDescConc: TcxTextEdit;
    dbedtPLCF_DESCONTOS_CONCEDIDOS: TJvDBComboEdit;
    edtCodContaDescConc: TcxTextEdit;
    edtDescContaDescRec: TcxTextEdit;
    dbedtPLCF_DESCONTOS_RECEBIDOS: TJvDBComboEdit;
    edtCodContaDescRec: TcxTextEdit;
    grpEstoque: TGroupBox;
    Label75: TLabel;
    Label76: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtDescricaoEstoque: TcxTextEdit;
    dbedtPLCF_ESTOQUE: TJvDBComboEdit;
    edtContaEstoque: TcxTextEdit;
    edtDescEstEmbalagem: TcxTextEdit;
    dbedtPLCF_EST_EMBALAGEM: TJvDBComboEdit;
    edtCodEstEmbalagem: TcxTextEdit;
    edtDescEstMateriaPrima: TcxTextEdit;
    dbedtPLCF_EST_MATERIA_PRIMA: TJvDBComboEdit;
    edtCodEstMateriaPrima: TcxTextEdit;
    Label5: TLabel;
    Label6: TLabel;
    edtDescEstUsoConsumo: TcxTextEdit;
    dbedtPLCF_EST_USO_CONSUMO: TJvDBComboEdit;
    edtCodEstUsoConsumo: TcxTextEdit;
    grpOutras: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    edtDescricaoCusto: TcxTextEdit;
    dbedtPLCF_CUSTO: TJvDBComboEdit;
    edtContaCusto: TcxTextEdit;
    Label9: TLabel;
    Label10: TLabel;
    edtDescricaoExeAnt: TcxTextEdit;
    dbedtPLCF_SALDO_EXE_ANT: TJvDBComboEdit;
    edtContaExeAnt: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtPLCF_ESTOQUEExit(Sender: TObject);
    procedure dbedtPLCF_CUSTOExit(Sender: TObject);
    procedure dbedtPLCF_CONTA_RECEBERExit(Sender: TObject);
    procedure dbedtPLCF_CONTA_PAGARExit(Sender: TObject);
    procedure dbedtPLCF_CHEQUE_RECEBERExit(Sender: TObject);
    procedure dbedtPLCF_CHEQUE_COMPENSARExit(Sender: TObject);
    procedure dbedtPLCF_JUROS_RECEBIDOSExit(Sender: TObject);
    procedure dbedtPLCF_JUROS_PAGOSExit(Sender: TObject);
    procedure dbedtPLCF_DESCONTOS_CONCEDIDOSExit(Sender: TObject);
    procedure dbedtPLCF_DESCONTOS_RECEBIDOSExit(Sender: TObject);
    procedure dbedtPLCF_CREDITO_RECEBIMENTOExit(Sender: TObject);
    procedure dbedtPLCF_CREDITO_PAGAMENTOExit(Sender: TObject);
    procedure dbedtPLCF_RESIDUO_RECEBIMENTOExit(Sender: TObject);
    procedure dbedtPLCF_RESIDUO_PAGAMENTOExit(Sender: TObject);
    procedure dbedtPLCF_ESTOQUEButtonClick(Sender: TObject);
    procedure dbedtPLCF_CUSTOButtonClick(Sender: TObject);
    procedure dbedtPLCF_CONTA_RECEBERButtonClick(Sender: TObject);
    procedure dbedtPLCF_CONTA_PAGARButtonClick(Sender: TObject);
    procedure dbedtPLCF_CHEQUE_RECEBERButtonClick(Sender: TObject);
    procedure dbedtPLCF_CHEQUE_COMPENSARButtonClick(Sender: TObject);
    procedure dbedtPLCF_JUROS_RECEBIDOSButtonClick(Sender: TObject);
    procedure dbedtPLCF_JUROS_PAGOSButtonClick(Sender: TObject);
    procedure dbedtPLCF_DESCONTOS_CONCEDIDOSButtonClick(Sender: TObject);
    procedure dbedtPLCF_DESCONTOS_RECEBIDOSButtonClick(Sender: TObject);
    procedure dbedtPLCF_CREDITO_RECEBIMENTOButtonClick(Sender: TObject);
    procedure dbedtPLCF_CREDITO_PAGAMENTOButtonClick(Sender: TObject);
    procedure dbedtPLCF_RESIDUO_RECEBIMENTOButtonClick(Sender: TObject);
    procedure dbedtPLCF_RESIDUO_PAGAMENTOButtonClick(Sender: TObject);
    procedure dbedtPLCF_EST_MATERIA_PRIMAButtonClick(Sender: TObject);
    procedure dbedtPLCF_EST_USO_CONSUMOButtonClick(Sender: TObject);
    procedure dbedtPLCF_EST_EMBALAGEMButtonClick(Sender: TObject);
    procedure dbedtPLCF_EST_MATERIA_PRIMAExit(Sender: TObject);
    procedure dbedtPLCF_EST_USO_CONSUMOExit(Sender: TObject);
    procedure dbedtPLCF_EST_EMBALAGEMExit(Sender: TObject);
    procedure dbedtPLCF_CUSTO_PRODUCAOButtonClick(Sender: TObject);
    procedure dbedtPLCF_CUSTO_PRODUCAOExit(Sender: TObject);
    procedure dbedtPLCF_SALDO_EXE_ANTButtonClick(Sender: TObject);
    procedure dbedtPLCF_SALDO_EXE_ANTExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosContaEstoque(pAcao: string);
    procedure CarregarDadosContaCustoEstoque(pAcao: string);
    procedure CarregarDadosContaCustoProducao(pAcao: string);
    procedure CarregarDadosContaMoraJurosRec(pAcao: string);
    procedure CarregarDadosContaChequeRec(pAcao: string);
    procedure CarregarDadosContaCreditoRec(pAcao: string);
    procedure CarregarDadosContaContasReceber(pAcao: string);
    procedure CarregarDadosContaMoraJurosPg(pAcao: string);
    procedure CarregarDadosContaChequeEmit(pAcao: string);
    procedure CarregarDadosContaCreditoPag(pAcao: string);
    procedure CarregarDadosContaContasPagar(pAcao: string);
    procedure CarregarDadosContaDescontoRec(pAcao: string);
    procedure CarregarDadosContaDescontoConc(pAcao: string);
    procedure CarregarDadosContaResiduoRec(pAcao: string);
    procedure CarregarDadosContaResiduoPag(pAcao: string);
    procedure CarregarDadosContaEstMateriaPrima(pAcao: string);
    procedure CarregarDadosContaEstEmbalagem(pAcao: string);
    procedure CarregarDadosContaEstUsoConsumo(pAcao: string);
    procedure CarregarDadosContaExeAnt(pAcao: String);
  public
    { Public declarations }
  end;

var
  FrmManPlanoContasConf: TFrmManPlanoContasConf;

implementation

{$R *.dfm}

procedure TFrmManPlanoContasConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Plano de Contas?', mtConfirmation, mbYesNo, 0) <> mrYes) then
        Exit;

    UClassPlanoContas.FinalizarConfPlanoContas('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.FinalizarConfPlanoContas('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTA_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaChequeEmit(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaChequesEmitidos.Clear;
  edtDescContaChequeEmitidos.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_COMPENSAR.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_COMPENSAR.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_COMPENSAR.Clear;
        dbedtPLCF_CHEQUE_COMPENSAR.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_COMPENSAR.Clear;
        dbedtPLCF_CHEQUE_COMPENSAR.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_COMPENSAR.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaChequesEmitidos.Text  := vPlanoContas.pCodigo;
    edtDescContaChequeEmitidos.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaChequeRec(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaCheque.Clear;
  edtDescContaCheque.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.Clear;
        dbedtPLCF_CHEQUE_RECEBER.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.Clear;
        dbedtPLCF_CHEQUE_RECEBER.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaCheque.Text  := vPlanoContas.pCodigo;
    edtDescContaCheque.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaContasPagar(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContasPagar.Clear;
  edtDescContasPagar.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.Clear;
        dbedtPLCF_CONTA_PAGAR.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.Clear;
        dbedtPLCF_CONTA_PAGAR.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.AsInteger := vPlanoContas.pId;
    end;
    edtCodContasPagar.Text  := vPlanoContas.pCodigo;
    edtDescContasPagar.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaContasReceber(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContasReceber.Clear;
  edtDescContasReceber.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.Clear;
        dbedtPLCF_CONTA_RECEBER.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.Clear;
        dbedtPLCF_CONTA_RECEBER.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger := vPlanoContas.pId;
    end;
    edtCodContasReceber.Text  := vPlanoContas.pCodigo;
    edtDescContasReceber.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaCreditoRec(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodCreditoRec.Clear;
  edtDescCreditoRec.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.Clear;
        dbedtPLCF_CREDITO_RECEBIMENTO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.PTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.Clear;
        dbedtPLCF_CREDITO_RECEBIMENTO.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger := vPlanoContas.PId;
    end;
    edtCodCreditoRec.Text  := vPlanoContas.PCodigo;
    edtDescCreditoRec.Text := vPlanoContas.PDescricao;
  finally
    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaCreditoPag(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodCreditoPag.Clear;
  edtDescCreditoPag.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.Clear;
        dbedtPLCF_CREDITO_PAGAMENTO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.Clear;
        dbedtPLCF_CREDITO_PAGAMENTO.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger := vPlanoContas.pId;
    end;
    edtCodCreditoPag.Text  := vPlanoContas.pCodigo;
    edtDescCreditoPag.Text := vPlanoContas.pDescricao;
  finally
    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaCustoEstoque(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtContaCusto.Clear;
  edtDescricaoCusto.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.Clear;
        dbedtPLCF_CUSTO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.Clear;
        dbedtPLCF_CUSTO.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger := vPlanoContas.pId;
    end;
    edtContaCusto.Text  := vPlanoContas.pCodigo;
    edtDescricaoCusto.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaCustoProducao(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
//  edtContaCustoProd.Clear;
//  edtDescCustoProd.Clear;
//  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO_PRODUCAO.AsInteger > 0) then
//    Exit;
////
//  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO_PRODUCAO.AsInteger, EmptyStr);
//  try
//    if (pAcao = 'A') then
//    begin
//      if (vPlanoContas.pId = 0) then
//      begin
//        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
//        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO_PRODUCAO.Clear;
//        dbedtPLCF_CUSTO_PRODUCAO.SetFocus;
//        Exit;
//      end;
//      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
//      begin
//        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
//        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO_PRODUCAO.Clear;
//        dbedtPLCF_CUSTO_PRODUCAO.SetFocus;
//        Exit;
//      end;
//      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO_PRODUCAO.AsInteger := vPlanoContas.pId;
//    end;
//    edtContaCustoProd.Text  := vPlanoContas.pCodigo;
//    edtDescCustoProd.Text := vPlanoContas.pDescricao;
//  finally
////    //FreeAndNil(vPlanoContas);
//  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaDescontoConc(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDescConc.Clear;
  edtDescContaDescConc.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.Clear;
        dbedtPLCF_DESCONTOS_CONCEDIDOS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.Clear;
        dbedtPLCF_DESCONTOS_CONCEDIDOS.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDescConc.Text  := vPlanoContas.pCodigo;
    edtDescContaDescConc.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaDescontoRec(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaDescRec.Clear;
  edtDescContaDescRec.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.Clear;
        dbedtPLCF_DESCONTOS_RECEBIDOS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.Clear;
        dbedtPLCF_CONTA_PAGAR.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaDescRec.Text  := vPlanoContas.pCodigo;
    edtDescContaDescRec.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaEstEmbalagem(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodEstEmbalagem.Clear;
  edtDescEstEmbalagem.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.Clear;
        dbedtPLCF_EST_EMBALAGEM.SetFocus;
        Exit;
      end;
      if (vPlanoContas.PTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.Clear;
        dbedtPLCF_EST_EMBALAGEM.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.AsInteger := vPlanoContas.pId;
    end;
    edtCodEstEmbalagem.Text  := vPlanoContas.pCodigo;
    edtDescEstEmbalagem.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaEstMateriaPrima(
  pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodEstMateriaPrima.Clear;
  edtDescEstMateriaPrima.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.Clear;
        dbedtPLCF_EST_MATERIA_PRIMA.SetFocus;
        Exit;
      end;
      if (vPlanoContas.PTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.Clear;
        dbedtPLCF_EST_MATERIA_PRIMA.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.AsInteger := vPlanoContas.pId;
    end;
    edtCodEstMateriaPrima.Text  := vPlanoContas.pCodigo;
    edtDescEstMateriaPrima.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaEstoque(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtContaEstoque.Clear;
  edtDescricaoEstoque.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE.Clear;
        edtContaEstoque.Clear;
        edtDescricaoEstoque.SetFocus;
        Exit;
      end;
      if (vPlanoContas.PTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE.Clear;
        dbedtPLCF_ESTOQUE.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE.AsInteger := vPlanoContas.pId;
    end;
    edtContaEstoque.Text  := vPlanoContas.pCodigo;
    edtDescricaoEstoque.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaEstUsoConsumo(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodEstUsoConsumo.Clear;
  edtDescEstUsoConsumo.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.Clear;
        dbedtPLCF_EST_USO_CONSUMO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.PTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.Clear;
        dbedtPLCF_EST_USO_CONSUMO.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.AsInteger := vPlanoContas.pId;
    end;
    edtCodEstUsoConsumo.Text  := vPlanoContas.pCodigo;
    edtDescEstUsoConsumo.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaExeAnt(pAcao: String);
var
  vPlanoContas: TPlanoConta;
begin
  edtContaExeAnt.Clear;
  edtDescricaoExeAnt.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT.Clear;
        dbedtPLCF_SALDO_EXE_ANT.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT.Clear;
        dbedtPLCF_SALDO_EXE_ANT.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT.AsInteger := vPlanoContas.pId;
    end;
    edtContaExeAnt.Text  := vPlanoContas.pCodigo;
    edtDescricaoExeAnt.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;

end;

procedure TFrmManPlanoContasConf.CarregarDadosContaMoraJurosRec(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaJurosRec.Clear;
  edtDescContaJurosRec.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.Clear;
        dbedtPLCF_JUROS_RECEBIDOS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.Clear;
        dbedtPLCF_JUROS_RECEBIDOS.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaJurosRec.Text  := vPlanoContas.pCodigo;
    edtDescContaJurosRec.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaMoraJurosPg(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaMoraJurosPg.Clear;
  edtDescMoraJurosPg.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.Clear;
        dbedtPLCF_JUROS_PAGOS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.Clear;
        dbedtPLCF_JUROS_PAGOS.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaMoraJurosPg.Text  := vPlanoContas.pCodigo;
    edtDescMoraJurosPg.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaResiduoPag(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaResiduoPag.Clear;
  edtDescContaResiduoPag.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_PAGAMENTO.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_PAGAMENTO.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_PAGAMENTO.Clear;
        dbedtPLCF_RESIDUO_PAGAMENTO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_PAGAMENTO.Clear;
        dbedtPLCF_RESIDUO_PAGAMENTO.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_PAGAMENTO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaResiduoPag.Text  := vPlanoContas.pCodigo;
    edtDescContaResiduoPag.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.CarregarDadosContaResiduoRec(pAcao: string);
var
  vPlanoContas: TPlanoConta;
begin
  edtCodContaResiduoRec.Clear;
  edtDescContaResiduoRec.Clear;
  if not(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_RECEBIMENTO.AsInteger > 0) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_RECEBIMENTO.AsInteger, EmptyStr);
  try
    if (pAcao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_RECEBIMENTO.Clear;
        dbedtPLCF_RESIDUO_RECEBIMENTO.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_RECEBIMENTO.Clear;
        dbedtPLCF_DESCONTOS_RECEBIDOS.SetFocus;
        Exit;
      end;
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_RECEBIMENTO.AsInteger := vPlanoContas.pId;
    end;
    edtCodContaResiduoRec.Text  := vPlanoContas.pCodigo;
    edtDescContaResiduoRec.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CHEQUE_COMPENSARButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_COMPENSAR.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaChequeEmit('A');
      dbedtPLCF_CHEQUE_COMPENSAR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CHEQUE_COMPENSARExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaChequeEmit('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CHEQUE_RECEBERButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CHEQUE_RECEBER.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaChequeRec('A');
      dbedtPLCF_CHEQUE_RECEBER.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CHEQUE_RECEBERExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaChequeRec('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CONTA_PAGARButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_PAGAR.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaContasPagar('A');
      dbedtPLCF_CONTA_PAGAR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CONTA_PAGARExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaContasPagar('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CONTA_RECEBERButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CONTA_RECEBER.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaContasReceber('A');
      dbedtPLCF_CONTA_RECEBER.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CONTA_RECEBERExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaContasReceber('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CREDITO_PAGAMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_PAGAMENTO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCreditoPag('A');
      dbedtPLCF_CREDITO_PAGAMENTO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CREDITO_PAGAMENTOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCreditoPag('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CREDITO_RECEBIMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CREDITO_RECEBIMENTO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCreditoRec('A');
      dbedtPLCF_CREDITO_RECEBIMENTO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CREDITO_RECEBIMENTOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCreditoRec('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CUSTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaCustoEstoque('A');
      dbedtPLCF_CUSTO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CUSTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCustoEstoque('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CUSTO_PRODUCAOButtonClick(
  Sender: TObject);
begin
  inherited;
//  try
//    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
//    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
//    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
//    if (FrmPesquisar.ShowModal = mrOk) then
//    begin
//      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_CUSTO_PRODUCAO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
//      CarregarDadosContaCustoProducao('A');
//      dbedtPLCF_CUSTO_PRODUCAO.SetFocus;
//    end;
//  finally
//    FrmPesquisar.Release;
//    UClassPlanoContas.FecharQueryPesquisa;
//  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_CUSTO_PRODUCAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaCustoProducao('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_DESCONTOS_CONCEDIDOSButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_CONCEDIDOS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDescontoConc('A');
      dbedtPLCF_DESCONTOS_CONCEDIDOS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_DESCONTOS_CONCEDIDOSExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDescontoConc('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_DESCONTOS_RECEBIDOSButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_DESCONTOS_RECEBIDOS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaDescontoRec('A');
      dbedtPLCF_DESCONTOS_RECEBIDOS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_DESCONTOS_RECEBIDOSExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDescontoRec('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_ESTOQUEButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_ESTOQUE.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaEstoque('A');
      dbedtPLCF_ESTOQUE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_ESTOQUEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaEstoque('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_EST_EMBALAGEMButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_EMBALAGEM.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaEstUsoConsumo('A');
      dbedtPLCF_EST_EMBALAGEM.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_EST_EMBALAGEMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaEstEmbalagem('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_EST_MATERIA_PRIMAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_MATERIA_PRIMA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaEstMateriaPrima('A');
      dbedtPLCF_EST_MATERIA_PRIMA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_EST_MATERIA_PRIMAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaEstMateriaPrima('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_EST_USO_CONSUMOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_EST_USO_CONSUMO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaEstUsoConsumo('A');
      dbedtPLCF_EST_USO_CONSUMO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_EST_USO_CONSUMOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaEstUsoConsumo('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_JUROS_PAGOSButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_PAGOS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaMoraJurosPg('A');
      dbedtPLCF_JUROS_PAGOS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_JUROS_PAGOSExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaMoraJurosPg('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_JUROS_RECEBIDOSButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_JUROS_RECEBIDOS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaMoraJurosRec('A');
      dbedtPLCF_JUROS_RECEBIDOS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_JUROS_RECEBIDOSExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaMoraJurosRec('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_RESIDUO_PAGAMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_PAGAMENTO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaResiduoPag('A');
      dbedtPLCF_RESIDUO_PAGAMENTO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_RESIDUO_PAGAMENTOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaResiduoPag('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_RESIDUO_RECEBIMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_RESIDUO_RECEBIMENTO.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaResiduoRec('A');
      dbedtPLCF_RESIDUO_RECEBIMENTO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_RESIDUO_RECEBIMENTOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaResiduoRec('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_SALDO_EXE_ANTButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DmPlanoContas.fdqryTB_PLANO_CONTA_CONFPLCF_SALDO_EXE_ANT.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosContaExeAnt('A');
      dbedtPLCF_SALDO_EXE_ANT.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPlanoContasConf.dbedtPLCF_SALDO_EXE_ANTExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaExeAnt('A');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPlanoContasConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.IniciarConfPlanoConta();
    CarregarDadosContaEstoque('V');
    CarregarDadosContaEstMateriaPrima('V');
    CarregarDadosContaEstEmbalagem('V');
    CarregarDadosContaEstUsoConsumo('V');
    CarregarDadosContaCustoEstoque('V');
    CarregarDadosContaMoraJurosRec('V');
    CarregarDadosContaChequeRec('V');
    CarregarDadosContaCreditoRec('V');
    CarregarDadosContaContasReceber('V');
    CarregarDadosContaMoraJurosPg('V');
    CarregarDadosContaChequeEmit('V');
    CarregarDadosContaCreditoPag('V');
    CarregarDadosContaContasPagar('V');
    CarregarDadosContaDescontoRec('V');
    CarregarDadosContaDescontoConc('V');
    CarregarDadosContaResiduoRec('V');
    CarregarDadosContaResiduoPag('V');

    dbedtPLCF_ESTOQUE.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DmPlanoContas.fdqryTB_PLANO_CONTAS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

end.
