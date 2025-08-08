unit UManMovimentoContaBancaria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit,
  Vcl.StdCtrls, JvDBControls, cxTextEdit, JvToolEdit, Vcl.Mask, JvExMask,
  JvBaseEdits, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, DB,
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
  dxSkinXmas2008Blue, UClassCaixa, UDMCaixa;

type
  TFrmManMovimentoContaBancaria = class(TFrmManPadrao)
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    grp3: TGroupBox;
    dbmmo1: TcxDBMemo;
    pnlDadosMovConta: TPanel;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl13: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    Label7: TLabel;
    Label19: TLabel;
    lbl10: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lblCodigoOrigem: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    Label88: TLabel;
    dbedtCBCM_ID: TcxDBTextEdit;
    dbcbbCBCM_DEBITO_CREDITO: TJvDBComboBox;
    dbedtCBCM_VALOR: TJvDBCalcEdit;
    dbedtCBCM_HISTORICO: TcxDBTextEdit;
    dbedtCBCM_DT_LANCAMENTO: TcxDBTextEdit;
    dbedtCBCM_BANCO: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    dbedtCBCM_BANCO_AGENCIA: TcxDBTextEdit;
    dbedtCBCM_NUMERO_CONTA: TJvDBComboEdit;
    dbcbbCBCM_STATUS: TJvDBComboBox;
    dbcbbCBCM_COMPENSADO: TJvDBComboBox;
    pnlDatas: TPanel;
    lbl5: TLabel;
    lbl4: TLabel;
    lbl2: TLabel;
    dbedtCBCM_DT_AGENDADO: TJvDBDateEdit;
    dbedtCBCM_DT_COMPENSADO: TJvDBDateEdit;
    dbedtCBCM_DT_EMISSAO: TJvDBDateEdit;
    dbedtCBCM_ID_ORIGEM: TcxDBTextEdit;
    edtDescConta: TcxTextEdit;
    dbedtCBCM_PLANO_CONTA: TJvDBComboEdit;
    edtCodConta: TcxTextEdit;
    pgcRelacionados: TPageControl;
    tsSacadoCedente: TTabSheet;
    pnlSacadoCedente: TPanel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    dbedtCBCM_SAC_CED_NOME: TcxDBTextEdit;
    dbedtCBCM_SAC_CED_CNPJ_CPF: TcxDBTextEdit;
    dbedtCBCM_SAC_CED_CONTA: TcxDBTextEdit;
    dbedtCBCM_SAC_CED_AGENCIA: TcxDBTextEdit;
    edtNomeBancoSacCed: TcxTextEdit;
    dbedtCBCM_SAC_CED_BANCO: TJvDBComboEdit;
    tsContas: TTabSheet;
    pnlTransfConta: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    dbedtCBCM_BANCO_DEST: TcxDBTextEdit;
    edtNomeBancoDest: TcxTextEdit;
    dbedtCBCM_AGENCIA_DEST: TcxDBTextEdit;
    dbedtCBCM_CONTA_DEST: TJvDBComboEdit;
    tsSaqueDep: TTabSheet;
    pnlSaqueDep: TPanel;
    Label9: TLabel;
    Label11: TLabel;
    edtDescricaoCaixa: TcxTextEdit;
    dbedtCBCM_CAIXA_DEST: TJvDBComboEdit;
    dbedtCBCM_ORIGEM: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtCBCM_NUMERO_CONTAButtonClick(Sender: TObject);
    procedure dbedtCBCM_NUMERO_CONTAChange(Sender: TObject);
    procedure dbedtCBCM_NUMERO_CONTAExit(Sender: TObject);
    procedure dbedtCBCM_NUMERO_CONTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbCBCM_COMPENSADOExit(Sender: TObject);
    procedure dbedtCBCM_SAC_CED_BANCOExit(Sender: TObject);
    procedure dbedtCBCM_SAC_CED_BANCOButtonClick(Sender: TObject);
    procedure dbedtCBCM_SAC_CED_BANCOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCBCM_PLANO_CONTAButtonClick(Sender: TObject);
    procedure dbedtCBCM_PLANO_CONTAExit(Sender: TObject);
    procedure dbedtCBCM_PLANO_CONTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SpeedButton12Click(Sender: TObject);
    procedure SpeedButton11Click(Sender: TObject);
    procedure dbedtCBCM_CONTA_DESTChange(Sender: TObject);
    procedure dbedtCBCM_CONTA_DESTButtonClick(Sender: TObject);
    procedure dbedtCBCM_CONTA_DESTExit(Sender: TObject);
    procedure dbedtCBCM_CONTA_DESTKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbCBCM_DEBITO_CREDITOChange(Sender: TObject);
    procedure dbedtCBCM_CAIXA_DESTExit(Sender: TObject);
    procedure dbedtCBCM_CAIXA_DESTButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure CarregarDadosConta();
    procedure CarregarDadosContaDest();
    procedure CarregarDadosPlanoContas();
    procedure CarregarDadosBancoSacado();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCaixa();
  public
    { Public declarations }
  end;

var
  FrmManMovimentoContaBancaria: TFrmManMovimentoContaBancaria;

implementation

{$R *.dfm}

uses UDMContaBancaria, UClassContaBancaria, UClassGlobal, UClassAgencia,
  UntPesquisar, UClassPlanoContas, UClassBanco, UDMBanco, UDMPlanoContas,
  UManPlanoContas;

procedure TFrmManMovimentoContaBancaria.AjustarControlesTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlObservacao.Enabled      := (Acao = 'I') or (Acao = 'A');
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    CarregarDadosConta;
    CarregarDadosPlanoContas;
    CarregarDadosBancoSacado;
    CarregarDadosContaDest;
    CarregarDadosCaixa;

    if (Acao = 'I') then
      pgcRelacionados.ActivePage := tsContas
    else
    begin
      if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST.AsString <> EmptyStr) then
        pgcRelacionados.ActivePage := tsContas
      else
      if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST.AsInteger > 0) then
        pgcRelacionados.ActivePage := tsSaqueDep
      else
        pgcRelacionados.ActivePage := tsSacadoCedente;
    end;

    dbedtCBCM_NUMERO_CONTA.Enabled   := (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString <> 'MANUAL');
    dbcbbCBCM_DEBITO_CREDITO.Enabled := (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');
    dbedtCBCM_PLANO_CONTA.Enabled   := (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL') or not(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger > 0);
    dbedtCBCM_VALOR.Enabled          := (Acao = 'I') or (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');
    dbcbbCBCM_DEBITO_CREDITO.Enabled := (Acao = 'I') or (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');
    dbedtCBCM_HISTORICO.Enabled      := (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');
    pnlTransfConta.Enabled := (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');
    pnlSacadoCedente.Enabled := (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');
    pnlSaqueDep.Enabled := (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_ORIGEM.AsString = 'MANUAL');

    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (dbcbbCBCM_DEBITO_CREDITO.Enabled) then
        dbcbbCBCM_DEBITO_CREDITO.SetFocus
      else
      if (dbedtCBCM_NUMERO_CONTA.Enabled) then
        dbedtCBCM_NUMERO_CONTA.SetFocus;
    end;
  end
  else
  if (pSituacao = 'COMP') then
  begin
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_COMPENSADO.AsString = 'S') then
    begin
      dbedtCBCM_DT_COMPENSADO.Enabled := True;
      dbedtCBCM_DT_AGENDADO.Enabled := False;
      dbedtCBCM_DT_COMPENSADO.SetFocus;
    end
    else
    begin
      dbedtCBCM_DT_COMPENSADO.Enabled := False;
      dbedtCBCM_DT_AGENDADO.Enabled := True;
      dbedtCBCM_DT_AGENDADO.SetFocus;
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Movimento de Conta Bancária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassContaBancaria.FinalizarCadastroMov('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Movimento da Conta Bancária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassContaBancaria.FinalizarCadastroMov('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.CarregarDadosBancoSacado;
Var
  vBanco: TBanco;
begin
  edtNomeBancoSacCed.Text := EmptyStr;
  if (dbedtCBCM_SAC_CED_BANCO.Text = EmptyStr) then
    exit;
  vBanco := UClassBanco.RetornarDadosBanco(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_BANCO.AsString);
  edtNomeBancoSacCed.Text := vBanco.BcoNomeBanco;
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vBanco.BcoCodigoBanco = EmptyStr) then
      begin
        edtNomeBancoSacCed.Clear;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_BANCO.Clear;
        dbedtCBCM_SAC_CED_BANCO.SetFocus;
        raise Exception.Create('Banco informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vBanco);
  end;
end;

procedure TFrmManMovimentoContaBancaria.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if not(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST.AsInteger > 0) then
  begin
    edtDescricaoCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCaixa.PCaxId = 0) then
      begin
        MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST.Clear;
        dbedtCBCM_CAIXA_DEST.SetFocus;
        Exit;
      end;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger := vCaixa.PCaxContaAtivo;

      if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'D') then
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_HISTORICO.AsString := 'SAQUE PARA O CAIXA: ' + IntToStr(vCaixa.PCaxId) + ' - ' + vCaixa.PCaxNome
      else
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_HISTORICO.AsString := 'DEPOSITO SAINDO DO CAIXA: ' + IntToStr(vCaixa.PCaxId) + ' - ' + vCaixa.PCaxNome;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST.Clear;
      edtNomeBanco.Clear;

      CarregarDadosPlanoContas;
    end;
    edtDescricaoCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManMovimentoContaBancaria.CarregarDadosConta;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBanco.Text := EmptyStr;
  if (dbedtCBCM_NUMERO_CONTA.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(dbedtCBCM_NUMERO_CONTA.Text, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO.AsString, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA.AsString );
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO.AsString         := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA.AsString := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_BANCO.AsInteger  := vContaBancaria.CbcContaAtivo;
      end;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada com os dados informados', mtWarning, [mbOK], 0);
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_BANCO.Clear;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmManMovimentoContaBancaria.CarregarDadosContaDest;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBancoDest.Text := EmptyStr;
  if (dbedtCBCM_CONTA_DEST.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(dbedtCBCM_CONTA_DEST.Text, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST.AsString, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST.AsString );
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBancoDest.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST.AsString   := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST.AsString := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger := vContaBancaria.CbcContaAtivo;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_HISTORICO.AsString := 'TRANSF PARA A CONTA: ' + vContaBancaria.CbcNumeroConta;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST.Clear;
        edtDescricaoCaixa.Clear;
        CarregarDadosPlanoContas;
      end;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada com os dados informados', mtWarning, [mbOK], 0);
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST.Clear;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;
end;

procedure TFrmManMovimentoContaBancaria.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodConta.Clear;
  edtDescConta.Clear;
  if not(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.Clear;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.Clear;
        dbedtCBCM_PLANO_CONTA.SetFocus;
        Exit;
      end;
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger := vPlanoContas.pId;
    end;
    edtCodConta.Text  := vPlanoContas.pCodigo;
    edtDescConta.Text := vPlanoContas.pDescricao;
  finally
//    FreeAndNil(vPlanoContas);
  end;
end;


procedure TFrmManMovimentoContaBancaria.dbcbbCBCM_COMPENSADOExit(
  Sender: TObject);
begin
  inherited;
  // Se sim status COMPENSADO, DT. Agendamento NULL e informar DT Compensação
  // Se Não Status AGENDADO, Informa DT. Agendamento e Dt Compensação Null
  if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_COMPENSADO.AsString = 'S') then
  begin
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_STATUS.AsString := 'P';
    if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime = 0) then
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.AsDateTime := getDate;
  end
  else
  begin
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_STATUS.AsString := 'A';
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_AGENDADO.AsDateTime := getDate;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DT_COMPENSADO.Clear;
  end;
  AjustarControlesTela('COMP');
end;

procedure TFrmManMovimentoContaBancaria.dbcbbCBCM_DEBITO_CREDITOChange(
  Sender: TObject);
begin
  inherited;
  if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.State in [dsInsert, dsEdit]) then
  begin
    CarregarDadosCaixa;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_CAIXA_DESTButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa, 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CAIXA_DEST.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtCBCM_CAIXA_DEST.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_CAIXA_DESTExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_CONTA_DESTButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST.AsString   := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST.AsString := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST.AsString   := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
        CarregarDadosContaDest;
        dbedtCBCM_CONTA_DEST.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_CONTA_DESTChange(
  Sender: TObject);
begin
  inherited;
  if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.State in [dsEdit, dsInsert]) then
  begin
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_DEST.Clear;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_AGENCIA_DEST.Clear;
    edtNomeBancoDest.Clear;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_CONTA_DESTExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaDest;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_CONTA_DESTKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCBCM_CONTA_DEST.Text = EmptyStr)) then
    dbedtCBCM_CONTA_DESTButtonClick(self);
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_NUMERO_CONTAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_NUMERO_CONTA.AsString  := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_NUMERO_CONTA.AsString;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA.AsString := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO.AsString         := DMContaBancaria.fdqryPESQUISA_CONTA_BANCARIACBC_BANCO.AsString;
        CarregarDadosConta;
        dbedtCBCM_NUMERO_CONTA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_NUMERO_CONTAChange(
  Sender: TObject);
begin
  inherited;
  if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV.State in [dsEdit, dsInsert]) then
  begin
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO.Clear;
    DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_BANCO_AGENCIA.Clear;
    edtNomeBanco.Clear;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_NUMERO_CONTAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConta;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_NUMERO_CONTAKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCBCM_NUMERO_CONTA.Text = EmptyStr)) then
    dbedtCBCM_NUMERO_CONTAButtonClick(self);
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_PLANO_CONTAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_PLANO_CONTA.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      edtCodConta.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_CODIGO.AsString;
      CarregarDadosPlanoContas;
      dbedtCBCM_PLANO_CONTA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_PLANO_CONTAExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_PLANO_CONTAKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCBCM_PLANO_CONTA.Text = EmptyStr)) then
    dbedtCBCM_PLANO_CONTAButtonClick(self);
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_SAC_CED_BANCOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryPESQUISA_BANCO, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_SAC_CED_BANCO.AsString  := DMBanco.fdqryPESQUISA_BANCOBCO_CODIGO_BANCO.AsString;
        CarregarDadosBancoSacado;
        dbedtCBCM_SAC_CED_BANCO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      DMBanco.fdqryPESQUISA_BANCO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_SAC_CED_BANCOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosBancoSacado;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.dbedtCBCM_SAC_CED_BANCOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCBCM_SAC_CED_BANCO.Text = EmptyStr)) then
    dbedtCBCM_SAC_CED_BANCOButtonClick(self);
end;

procedure TFrmManMovimentoContaBancaria.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassContaBancaria.IniciarCadastroMov(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOV), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManMovimentoContaBancaria.SpeedButton11Click(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_PLANO_CONTAS.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_PLANO_CONTAS.AsInteger;
    try
      FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
      FrmManPlanoContas.ShowModal;
    finally
      FrmManPlanoContas.Release;
    end;
  finally
    dbedtCBCM_PLANO_CONTA.SetFocus;
  end;
end;

procedure TFrmManMovimentoContaBancaria.SpeedButton12Click(Sender: TObject);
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

function TFrmManMovimentoContaBancaria.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_VALOR.AsCurrency > 0) then
  begin
    mensagem := 'Não foi informado nenhum valor - VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBCM_VALOR.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_CONTA_DEST.AsString <> EmptyStr) and
     (DMContaBancaria.fdqryTB_CONTA_BANCARIA_MOVCBCM_DEBITO_CREDITO.AsString = 'C') then
  begin
    mensagem := 'Para transferência bancaria movimento deve ser do tipo DÉBITO - VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCBCM_DEBITO_CREDITO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
