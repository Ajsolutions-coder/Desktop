unit UManNFCeChequeRecebido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvDBControls, cxTextEdit, cxMemo, cxDBEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvToolEdit, Vcl.Mask, JvExMask,
  JvBaseEdits, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManNFCeChequeRecebido = class(TFrmManPadrao)
    Label1: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    Label12: TLabel;
    Label27: TLabel;
    Label33: TLabel;
    Label11: TLabel;
    dbedtCHR_VALOR_CHEQUE: TJvDBCalcEdit;
    dbedtCHR_NUMERO_CHEQUE: TcxDBTextEdit;
    dbedtCHR_DT_EMISSAO: TJvDBDateEdit;
    dbedtCHR_DT_VENCIMENTO: TJvDBDateEdit;
    dbedtCHR_NUMERO_AGENCIA: TcxDBTextEdit;
    dbedtCHR_NUMERO_CONTA: TcxDBTextEdit;
    dbcbbCHR_BANCO: TcxDBLookupComboBox;
    dbcbbCHR_TIPO_CHEQUE: TJvDBComboBox;
    grpObservacao: TGroupBox;
    dbmmoCHR_OBSERVACAO: TcxDBMemo;
    edtEMT_RSOCIAL_NOME: TcxTextEdit;
    edtEMT_CNPJ_CPF: TcxTextEdit;
    dbedtCHR_CMC7: TcxDBTextEdit;
    dbedtCHR_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    edtPrazo: TJvCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure edtEMT_CNPJ_CPFExit(Sender: TObject);
    procedure edtEMT_CNPJ_CPFEnter(Sender: TObject);
    procedure edtEMT_CNPJ_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtCHR_CLIENTEExit(Sender: TObject);
    procedure dbedtCHR_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtCHR_CLIENTEButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtPrazoExit(Sender: TObject);
    procedure dbedtCHR_NUMERO_AGENCIAPropertiesChange(Sender: TObject);
    procedure dbedtCHR_NUMERO_CONTAPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure FormatarCampos();
    procedure CarregarDadosEmitente();
    procedure CarregarDadosCliente;
  public
    { Public declarations }
    vValor: Currency;
  end;

var
  FrmManNFCeChequeRecebido: TFrmManNFCeChequeRecebido;
  vCNPJ_CPF: String;

implementation

{$R *.dfm}

uses UDMChequeRecebido, UDMBanco, UClassChequeRecebido, UClassGlobal,
  UClassCliente, UClassNotaFiscalEmitida, UFrmNFCePesquisaCliente, UDMNotaFiscalEmitida, UDMNFCe;

procedure TFrmManNFCeChequeRecebido.AjustarControlesTela(
  pSituacao: String);
begin
  pnlDados.Enabled := True;
  if (Acao = 'I') then
  begin
    DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsCurrency := vValor;
    if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger = DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger) then
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.Clear;

    dbedtCHR_CLIENTE.Enabled := not(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger > 0);
  end;
  CarregarDadosEmitente;
  CarregarDadosCliente;
  dbedtCHR_CMC7.SetFocus;
end;

procedure TFrmManNFCeChequeRecebido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Cheque Recebido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassChequeRecebido.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
    vPodeFechar := True;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNFCeChequeRecebido.btnConfirmarClick(Sender: TObject);
var
  ObjChequeEmitente: TChequeEmitente;
  vIdCliente: Integer;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cheque Recebido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    ObjChequeEmitente := TChequeEmitente.Create;
    try
      // Preenchendo Obj para Gravar/Atualizar Emitente
      ObjChequeEmitente.EmtRSocialNome := Trim(edtEMT_RSOCIAL_NOME.Text);
      ObjChequeEmitente.EmtCNPJCPF     := Trim(vCNPJ_CPF);
      ObjChequeEmitente.EmtBancoCodigo := Trim(dbcbbCHR_BANCO.Text);
      ObjChequeEmitente.EmtAgencia := Trim(dbedtCHR_NUMERO_AGENCIA.Text);
      ObjChequeEmitente.EmtConta := Trim(dbedtCHR_NUMERO_CONTA.Text);
      // Finalizar Cadastro
      vIdCliente := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger;
      DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL.AsDateTime := DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime;
      UClassChequeRecebido.FinalizarCadastro('CON', Acao);
      // Gravar Emitente
      if ((Acao = 'I') or (Acao = 'A')) then
        UClassChequeRecebido.GravarEmitente(ObjChequeEmitente);
    finally
      FreeAndNil(ObjChequeEmitente);
    end;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger := vIdCliente;
    ModalResult := mrOk;
    vPodeFechar := True;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNFCeChequeRecebido.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsString = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger);
  try
    edtRazaoSocial.Text         := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.Clear;
        dbedtCHR_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.Clear;
        edtRazaoSocial.Clear;
        dbedtCHR_CLIENTE.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado nos Cheques Recebidos.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;

end;

procedure TFrmManNFCeChequeRecebido.CarregarDadosEmitente;
var
  objChequeEmitente: TChequeEmitente;
begin
  if ((dbcbbCHR_BANCO.Text = EmptyStr) or (dbedtCHR_NUMERO_AGENCIA.Text = EmptyStr) or (dbedtCHR_NUMERO_CONTA.Text = EmptyStr)) then
    Exit;
  objChequeEmitente := UClassChequeRecebido.RetornarDadosEmitente(Trim(dbcbbCHR_BANCO.Text), Trim(dbedtCHR_NUMERO_AGENCIA.Text), Trim(dbedtCHR_NUMERO_CONTA.Text));
  try
    edtEMT_RSOCIAL_NOME.Text := objChequeEmitente.EmtRSocialNome;
    edtEMT_CNPJ_CPF.Text := objChequeEmitente.EmtCNPJCPF;
    edtEMT_CNPJ_CPFExit(Self);
    if (objChequeEmitente.EmtCNPJCPF <> EmptyStr) then
    begin
      edtEMT_RSOCIAL_NOME.Enabled := False;
      edtEMT_CNPJ_CPF.Enabled     := False;
    end;
  finally
    FreeAndNil(objChequeEmitente);
  end;
end;

procedure TFrmManNFCeChequeRecebido.dbedtCHR_CLIENTEButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    //Abrir tela pesquisa cliente
    UClassNotaFiscalEmitida.AbrirQueryPesquisaClienteNFCe;
    Application.CreateForm(TFrmNFCePesquisaCliente, FrmNFCePesquisaCliente);
    try
      // Abre tela para finalizar Cupom
      if (FrmNFCePesquisaCliente.ShowModal = mrOk) then
        DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE.AsInteger := DMNFCe.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
    finally
      UClassNotaFiscalEmitida.FecharQueryPesquisaClienteNFCe;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNFCeChequeRecebido.dbedtCHR_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNFCeChequeRecebido.dbedtCHR_CLIENTEKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtCHR_CLIENTE.text = EmptyStr) then
    dbedtCHR_CLIENTEButtonClick(self);
end;

procedure TFrmManNFCeChequeRecebido.dbedtCHR_NUMERO_AGENCIAPropertiesChange(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNFCeChequeRecebido.dbedtCHR_NUMERO_CONTAPropertiesChange(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEmitente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNFCeChequeRecebido.edtEMT_CNPJ_CPFEnter(Sender: TObject);
begin
  inherited;
  edtEMT_CNPJ_CPF.Text := vCNPJ_CPF;
end;

procedure TFrmManNFCeChequeRecebido.edtEMT_CNPJ_CPFExit(Sender: TObject);
begin
  inherited;
  vCNPJ_CPF := edtEMT_CNPJ_CPF.Text;
  FormatarCampos();
end;

procedure TFrmManNFCeChequeRecebido.edtEMT_CNPJ_CPFKeyPress(
  Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManNFCeChequeRecebido.edtPrazoExit(Sender: TObject);
begin
  inherited;
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime + edtPrazo.value);
  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL.AsDateTime := (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime + edtPrazo.value);
  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_CMC7.AsString <> EmptyStr) then
    dbcbbCHR_TIPO_CHEQUE.SetFocus
  else
    dbcbbCHR_BANCO.SetFocus;
end;

procedure TFrmManNFCeChequeRecebido.FormatarCampos;
begin
  if (edtEMT_CNPJ_CPF.Text <> EmptyStr) then
  begin
    if (Length(vCNPJ_CPF) <= 11) then
      edtEMT_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CPF', edtEMT_CNPJ_CPF.Text)
    else
      edtEMT_CNPJ_CPF.Text := TGlobal.getInstance.FormatarCampo('CNPJ', edtEMT_CNPJ_CPF.Text);
  end;
end;

procedure TFrmManNFCeChequeRecebido.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassChequeRecebido.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManNFCeChequeRecebido.ValidarCampos(
  var mensagem: string): Boolean;
var
  vCodigoCheque: Integer;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BANCO', dbcbbCHR_BANCO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCHR_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'AGÊNCIA', dbedtCHR_NUMERO_AGENCIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_AGENCIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONTA', dbedtCHR_NUMERO_CONTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_CONTA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO CHEQUE', dbedtCHR_NUMERO_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_NUMERO_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  // Verificar se cheque já existe
  vCodigoCheque := UClassChequeRecebido.VerificarExistenciaCheque(DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_ID.AsInteger,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_BANCO.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CONTA.AsString,
                                                                  DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE.AsString);
  if (vCodigoCheque > 0) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := 'Cheque Recebido já existe com código: ' + IntToStr(vCodigoCheque);
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO EMITENTE', dbcbbCHR_TIPO_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCHR_TIPO_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  if (not(TGlobal.GetInstance.ValidarCampos(mensagem, 'EMITENTE', edtEMT_RSOCIAL_NOME.Text))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Length(vCNPJ_CPF) <= 11) and (not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF', '', vCNPJ_CPF)))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Length(vCNPJ_CPF) > 11) and (not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ', '', vCNPJ_CPF)))) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtEMT_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR', dbedtCHR_VALOR_CHEQUE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_VALOR_CHEQUE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtCHR_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCHR_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO.AsDateTime < DMChequeRecebido.fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO.AsDateTime) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem := 'Data Vencimento não pode ser menor que Data de Emissão - VERIFIQUE';
    dbedtCHR_DT_VENCIMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
