unit UManContaBancaria2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvDBControls, JvBaseEdits, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit,
  Vcl.DBCtrls, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  Data.DB, cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid;

type
  TFrmManContaBancaria2 = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    dbedtCBC_NUMERO_CONTA: TcxDBTextEdit;
    dbedtCBC_DT_ABERTURA: TJvDBDateEdit;
    Label21: TLabel;
    dbcbbCBC_STATUS: TJvDBComboBox;
    Label3: TLabel;
    dbedtCBC_TITULAR: TcxDBTextEdit;
    dbedtCBC_LIMITE: TJvDBCalcEdit;
    Label8: TLabel;
    Label17: TLabel;
    dbtxtCBC_DT_LANCAMENTO: TDBText;
    dbedtCBC_BANCO_AGENCIA: TJvDBComboEdit;
    btnAlterarBanco: TSpeedButton;
    btnIncluirBanco: TSpeedButton;
    btnAlterarAgencia: TSpeedButton;
    btnIncluirAgencia: TSpeedButton;
    Label7: TLabel;
    Label19: TLabel;
    dbedtCBC_BANCO: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    tsMovimentacao: TTabSheet;
    pnlMovimentacao: TPanel;
    pnlValores: TPanel;
    Label11: TLabel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1CBCM_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_DT_AGENDADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CBCM_ID_ORIGEM: TcxGridDBColumn;
    Label4: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    dbedtVALOR_SALDO: TJvDBCalcEdit;
    pnlControlesMov: TPanel;
    Label15: TLabel;
    dbtxtFC_QTDE_CHEQUE: TDBText;
    btnIncluirCheque: TBitBtn;
    btnAlterarCheque: TBitBtn;
    btnExcluirCheque: TBitBtn;
    btnVisualizarCheque: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirAgenciaClick(Sender: TObject);
    procedure btnAlterarAgenciaClick(Sender: TObject);
    procedure dbedtCBC_BANCO_AGENCIAButtonClick(Sender: TObject);
    procedure dbedtCBC_BANCO_AGENCIAExit(Sender: TObject);
    procedure dbedtCBC_BANCO_AGENCIAChange(Sender: TObject);
    procedure dbedtCBC_BANCO_AGENCIAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosAgencia();
    procedure AjustarControlesTela;
    procedure AbrirTelaManutencaoMov();

  public
    procedure btnIncluirChequeClick(Sender: TObject);
    { Public declarations }
  end;

var
  FrmManContaBancaria2: TFrmManContaBancaria2;
  vAcaoMov: string;

implementation

{$R *.dfm}

uses UDMContaBancaria, UClassGlobal, UClassContaBancaria,
  UntPesquisar, UManAgencia, UClassAgencia, UManMovimentoContaBancaria;

{ TFrmManContaBancaria }

procedure TFrmManContaBancaria2.AbrirTelaManutencaoMov;
begin
  if (DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.RecordCount = 0) and (vAcaoMov <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOVCBCM_ID.AsInteger;
    FrmManMovimentoContaBancaria := TFrmManMovimentoContaBancaria.Create(Self, vAcaoMov, ParametroAbertura);
    FrmManMovimentoContaBancaria.ShowModal;
  finally
    FrmManMovimentoContaBancaria.Release;
  end;
  DMContaBancaria.fdqryLISTA_CONTA_BANCARIA_MOV.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmManContaBancaria2.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtCBC_NUMERO_CONTA.SetFocus;
  CarregarDadosAgencia;
end;

procedure TFrmManContaBancaria2.btnAlterarAgenciaClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  CarregarDadosAgencia;
  if ((DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString = EmptyStr)
      or (DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString = EmptyStr)) then
    Exit;
  vAberturaBanco.pString01 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString;
  vAberturaBanco.pString02 := DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString;
  try
    FrmManAgencia := TFrmManAgencia.Create(Self, 'A', vAberturaBanco);
    FrmManAgencia.ShowModal;
  finally
    FrmManAgencia.Release;
  end;
end;

procedure TFrmManContaBancaria2.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Conta Bancária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassContaBancaria.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria2.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Conta Bancária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassContaBancaria.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria2.btnIncluirAgenciaClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pString01 := EmptyStr;
  try
    FrmManAgencia := TFrmManAgencia.Create(Self, 'I', vAberturaBanco);
    FrmManAgencia.ShowModal;
  finally
    FrmManAgencia.Release;
  end;
end;

procedure TFrmManContaBancaria2.btnIncluirChequeClick(Sender: TObject);
begin
  inherited;
  vAcaoMov := 'I';
  AbrirTelaManutencaoMov;
end;

procedure TFrmManContaBancaria2.CarregarDadosAgencia;
Var
  vAgencia: TAgencia;
begin
  edtNomeBanco.Text := EmptyStr;
  // Se agencia em branco não pesquisa
  if (dbedtCBC_BANCO_AGENCIA.Text = EmptyStr) then
    exit;
  // Carrega Agencia
  vAgencia := UClassAgencia.RetornarDadosAgencia(DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString, dbedtCBC_BANCO_AGENCIA.Text);
  try
    if (vAgencia.BcaCodigoAgencia <> EmptyStr) then
    begin
      edtNomeBanco.Text := vAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString         := vAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString := vAgencia.BcaCodigoAgencia;
      end;
    end
    else
    begin
      MessageDlg('Não existe Agência Bancária Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.Clear;
      DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.Clear;
      dbedtCBC_TITULAR.SetFocus;
    end;
  finally
    FreeAndNil(vAgencia);
  end;
end;

procedure TFrmManContaBancaria2.dbedtCBC_BANCO_AGENCIAButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassAgencia.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Agência Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO_AGENCIA.AsString := UClassAgencia.RetornarQueryPesquisa.FieldByName('bca_codigo_agencia').AsString;
        DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.AsString := UClassAgencia.RetornarQueryPesquisa.FieldByName('bca_codigo_banco').AsString;
        CarregarDadosAgencia;
        dbedtCBC_BANCO_AGENCIA.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassAgencia.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria2.dbedtCBC_BANCO_AGENCIAChange(Sender: TObject);
begin
  inherited;
  if (DMContaBancaria.fdqryTB_CONTA_BANCARIA.State in [dsEdit, dsInsert]) then
  begin
    DMContaBancaria.fdqryTB_CONTA_BANCARIACBC_BANCO.Clear;
    edtNomeBanco.Clear;
  end;

end;

procedure TFrmManContaBancaria2.dbedtCBC_BANCO_AGENCIAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosAgencia;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManContaBancaria2.dbedtCBC_BANCO_AGENCIAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtCBC_BANCO_AGENCIA.Text = EmptyStr)) then
    dbedtCBC_BANCO_AGENCIAButtonClick(self);
end;

procedure TFrmManContaBancaria2.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassContaBancaria.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMContaBancaria.fdqryTB_CONTA_BANCARIA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManContaBancaria2.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO CONTA', dbedtCBC_NUMERO_CONTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_NUMERO_CONTA.SetFocus;
    Result := False;
    Exit;
  end;
  if (not(dbedtCBC_DT_ABERTURA.Date > 0)) then
  begin
    mensagem := ' O campo obrigatório DATA ABERTURA está em branco! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_DT_ABERTURA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO AGÊNCIA', dbedtCBC_BANCO_AGENCIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_BANCO_AGENCIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO BANCO', dbedtCBC_BANCO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TITULAR', dbedtCBC_TITULAR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCBC_TITULAR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;

end;

end.
