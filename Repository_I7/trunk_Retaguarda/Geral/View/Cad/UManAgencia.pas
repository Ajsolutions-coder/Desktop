unit UManAgencia;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,

  cxContainer,
  cxDBLookupComboBox, cxTextEdit, cxDBEdit,
  JvDBControls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, Vcl.Mask, JvExMask, JvToolEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManAgencia = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    Label2: TLabel;
    dbedtBCA_NOME_AGENCIA: TcxDBTextEdit;
    Label5: TLabel;
    Label9: TLabel;
    btnAlterarBanco: TSpeedButton;
    btnIncluirBanco: TSpeedButton;
    btnPesquisarBanco: TSpeedButton;
    dbedtBCA_CODIGO_AGENCIA: TcxDBTextEdit;
    dbcbbBCA_CODIGO_BANCO: TcxDBLookupComboBox;
    grpEndereco: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    dbedtBCA_ENDERECO: TcxDBTextEdit;
    dbedtBCA_COMPLEMENTO: TcxDBTextEdit;
    dbedtBCA_NUMERO: TcxDBTextEdit;
    dbedtBCA_BAIRRO: TcxDBTextEdit;
    dbedtBCA_CEP: TcxDBTextEdit;
    dbcbbBCA_CIDADE: TcxDBLookupComboBox;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label20: TLabel;
    dbedtBCA_TELEFONE: TcxDBTextEdit;
    dbedtBCA_GERENTE: TcxDBTextEdit;
    Label6: TLabel;
    dbedtBCA_DATA_INICIO: TJvDBDateEdit;
    lbUF: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbBCA_CIDADEExit(Sender: TObject);
    procedure dbedtBCA_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCA_TELEFONEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCA_NOME_AGENCIAKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCA_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCA_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCA_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCA_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbcbbBCA_CIDADEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtBCA_GERENTEKeyPress(Sender: TObject; var Key: Char);
    procedure btnPesquisarBancoClick(Sender: TObject);
    procedure btnIncluirBancoClick(Sender: TObject);
    procedure btnAlterarBancoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCidade();
  public
    { Public declarations }
  end;

var
  FrmManAgencia: TFrmManAgencia;

implementation

{$R *.dfm}

uses UDMBanco, UDMAgencia, UClassAgencia, UClassGlobal, UClassCidade,
  UntPesquisar, UManBanco;

procedure TFrmManAgencia.btnAlterarBancoClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  if (DMAgencia.fdqryTB_AGENCIABCA_CODIGO_BANCO.AsString = EmptyStr)then
    Exit;
  vAberturaBanco.pString01 := DMAgencia.fdqryTB_AGENCIABCA_CODIGO_BANCO.AsString;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'A', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TFrmManAgencia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Agência Bancária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassAgencia.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBanco.fdqryTB_BANCO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAgencia.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Agência Bancária?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassAgencia.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBanco.fdqryTB_BANCO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAgencia.btnIncluirBancoClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pString01 := EmptyStr;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'I', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TFrmManAgencia.btnPesquisarBancoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryLISTA_BANCO, 620, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMAgencia.fdqryTB_AGENCIABCA_CODIGO_BANCO.AsString := DMBanco.fdqryLISTA_BANCOBCO_CODIGO_BANCO.AsString;
      dbcbbBCA_CODIGO_BANCO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManAgencia.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMAgencia.fdqryTB_AGENCIABCA_CODIGO_BANCO.AsString <> EmptyStr)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMAgencia.fdqryTB_AGENCIABCA_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMAgencia.fdqryTB_AGENCIABCA_CEP.AsString = EmptyStr)then
      DMAgencia.fdqryTB_AGENCIABCA_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMAgencia.fdqryTB_AGENCIABCA_CIDADE.Clear;
      dbcbbBCA_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManAgencia.dbcbbBCA_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAgencia.fdqryTB_AGENCIA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAgencia.dbcbbBCA_CIDADEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManAgencia.dbedtBCA_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManAgencia.dbedtBCA_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManAgencia.dbedtBCA_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManAgencia.dbedtBCA_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManAgencia.dbedtBCA_GERENTEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManAgencia.dbedtBCA_NOME_AGENCIAKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManAgencia.dbedtBCA_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManAgencia.dbedtBCA_TELEFONEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManAgencia.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassAgencia.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbBCA_CODIGO_BANCO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBanco.fdqryTB_BANCO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManAgencia.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO BANCO', dbcbbBCA_CODIGO_BANCO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbBCA_CODIGO_BANCO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO AGÊNCIA', dbedtBCA_CODIGO_AGENCIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBCA_CODIGO_AGENCIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtBCA_NOME_AGENCIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBCA_NOME_AGENCIA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
