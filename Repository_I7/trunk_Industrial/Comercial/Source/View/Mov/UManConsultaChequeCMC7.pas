unit UManConsultaChequeCMC7;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.ExtCtrls, cxContainer, cxEdit,  JvDBControls, cxTextEdit,
  cxDBLookupComboBox, JvDBCombobox, cxDBEdit, Vcl.Mask, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvToolEdit, JvExStdCtrls, JvCombobox, JvExMask, JvBaseEdits,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons;

type
  TfrmManConsultaChequeCMC7 = class(TFrmManPadrao)
    pnlFiltro: TPanel;
    pnlDadosCheque: TPanel;
    GroupBox1: TGroupBox;
    grpFiltroCMC7: TGroupBox;
    edtFiltraCMC7: TcxTextEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    edtCHR_VALOR_CHEQUE: TJvDBCalcEdit;
    edtCHR_ID: TcxDBTextEdit;
    edtCHR_NUMERO_CHEQUE: TcxDBTextEdit;
    cbbCHR_STATUS: TJvDBComboBox;
    cbbCHR_SITUACAO: TJvDBComboBox;
    edtCHR_DT_EMISSAO: TJvDBDateEdit;
    edtCHR_DT_VENCIMENTO: TJvDBDateEdit;
    edtCHR_NUMERO_AGENCIA: TcxDBTextEdit;
    edtCHR_NUMERO_CONTA: TcxDBTextEdit;
    cbbCHR_BANCO: TcxDBLookupComboBox;
    edtCHR_VENCIMENTO_ORIGINAL: TJvDBDateEdit;
    cbbCHR_TIPO_CHEQUE: TJvDBComboBox;
    edtEMT_RSOCIAL_NOME: TcxTextEdit;
    edtEMT_CNPJ_CPF: TcxTextEdit;
    edtCHR_CMC7: TcxDBTextEdit;
    dbedtCHR_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    procedure edtFiltraCMC7Exit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosEmitente;
    procedure CarregarDadosCliente;
  public
    { Public declarations }
  end;

var
  frmManConsultaChequeCMC7: TfrmManConsultaChequeCMC7;

implementation

{$R *.dfm}

uses UClassChequeRecebido, UDMChequeRecebido, UClassGlobal, UClassCliente;

procedure TfrmManConsultaChequeCMC7.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManConsultaChequeCMC7.btnConfirmarClick(Sender: TObject);
var
  vBorderoDeposito: Integer;
begin
  inherited;
  try
    if not(DMChequeRecebido.fdqryPESQUISA_CMC7CHR_ID.AsInteger > 0) then
      raise Exception.Create('Cheque não encontrado - Verifique');

    // Verificar Existencia de Cheque em outro bordero de Deposito em Aberto  STATUS = D - DIGITADO
    vBorderoDeposito := UClassChequeRecebido.VerificarExisteChequeBorderoDigitado(DMChequeRecebido.fdqryPESQUISA_CMC7CHR_ID.AsInteger);
    if (vBorderoDeposito > 0) then
      raise Exception.Create('Cheque Recebido já existe no Borderô de Deposito: ' + IntToStr(vBorderoDeposito)+ ' com status DIGITADO - Verifique');


    if not(DMChequeRecebido.fdqryPESQUISA_CMC7CHR_STATUS.AsString = 'AB') then
      raise Exception.Create('Cheque não está com status em ABERTO - Verifique');
    if (DMChequeRecebido.fdqryPESQUISA_CMC7CHR_DT_VENCIMENTO.AsDateTime > getDate) then
      if not(MessageDlg('Vencimento do cheque é maior que a data atual. ' + sLineBreak + 'Tem certeza que deseja adicioná-lo ao Borderô?', mtConfirmation, mbYesNo, 0) = mrYes) then
        Exit;

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManConsultaChequeCMC7.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtCHR_CLIENTE.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(dbedtCHR_CLIENTE.Text));
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManConsultaChequeCMC7.CarregarDadosEmitente;
var
  objChequeEmitente: TChequeEmitente;
begin
  if ((cbbCHR_BANCO.Text = EmptyStr) or (edtCHR_NUMERO_AGENCIA.Text = EmptyStr) or (edtCHR_NUMERO_CONTA.Text = EmptyStr)) then
    Exit;
  objChequeEmitente := UClassChequeRecebido.RetornarDadosEmitente(Trim(cbbCHR_BANCO.Text), Trim(edtCHR_NUMERO_AGENCIA.Text), Trim(edtCHR_NUMERO_CONTA.Text));
  try
    edtEMT_RSOCIAL_NOME.Text := objChequeEmitente.EmtRSocialNome;
    edtEMT_CNPJ_CPF.Text := objChequeEmitente.EmtCNPJCPF;
  finally
    FreeAndNil(objChequeEmitente);
  end;
end;

procedure TfrmManConsultaChequeCMC7.edtFiltraCMC7Exit(Sender: TObject);
begin
  inherited;
  if (edtFiltraCMC7.Text <> EmptyStr) then
  begin
    UClassChequeRecebido.AbrirQueryPesquisaCMC7(edtFiltraCMC7.Text);
    CarregarDadosEmitente;
    CarregarDadosCliente;
  end;
end;

procedure TfrmManConsultaChequeCMC7.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  //fecho a query
  //UClassChequeRecebido.FecharQueryPesquisaCMC7;
end;

procedure TfrmManConsultaChequeCMC7.FormShow(Sender: TObject);
begin
  inherited;
  edtFiltraCMC7.SetFocus;
end;

end.
