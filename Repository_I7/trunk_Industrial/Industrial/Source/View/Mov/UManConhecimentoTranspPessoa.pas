unit UManConhecimentoTranspPessoa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask,
  JvToolEdit, JvDBControls, cxTextEdit, cxDBEdit, Vcl.Buttons, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls,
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
  dxSkinXmas2008Blue;

type
  TFrmManConhecimentoTranspPessoas = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    btnConsultarCNPJCPF: TSpeedButton;
    dbedtCTP_FANTASIA: TcxDBTextEdit;
    dbedtCTP_NOME: TcxDBTextEdit;
    dbedtCTP_IE: TcxDBTextEdit;
    dbedtCTP_ID: TcxDBTextEdit;
    grpEndereco: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    dbedtCTP_ENDERECO: TcxDBTextEdit;
    dbedtCTP_COMPLEMENTO: TcxDBTextEdit;
    dbedtCTP_NUMERO: TcxDBTextEdit;
    dbedtCTP_BAIRRO: TcxDBTextEdit;
    dbcbbCTP_CIDADE: TcxDBLookupComboBox;
    Label6: TLabel;
    dbedtCTP_ISUF: TcxDBTextEdit;
    dbedtCTP_UF: TcxDBTextEdit;
    dbedtCTP_COD_MUNICIPIO: TcxDBTextEdit;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label16: TLabel;
    dbedtCTP_TELEFONE: TcxDBTextEdit;
    dbedtCTP_EMAIL: TcxDBTextEdit;
    dbmskCTP_CNPJ_CPF: TcxDBMaskEdit;
    dbmskCTP_CEP: TcxDBMaskEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbcbbCTP_CIDADEExit(Sender: TObject);
    procedure dbmskCTP_CNPJ_CPFExit(Sender: TObject);
    procedure dbmskCTP_CNPJ_CPFEnter(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: String);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCidade();
  public
    { Public declarations }
  end;

var
  FrmManConhecimentoTranspPessoas: TFrmManConhecimentoTranspPessoas;

implementation

{$R *.dfm}

uses UDMConhecimentoTranspPessoa, UClassConhecimentoTranspPessoa, UClassGlobal,
  UDMCidade, UClassCidade;

procedure TFrmManConhecimentoTranspPessoas.AjustarControleTela(
  pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));

  if (pSituacao = 'SHOW')then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if ((Acao = 'I') or (Acao = 'A')) then
      dbmskCTP_CNPJ_CPF.SetFocus;
  end
  else
  if (pSituacao = 'PERMISSOES')then
  begin
    btnCancelar.Visible := False;
  end;
end;

procedure TFrmManConhecimentoTranspPessoas.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Usuário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassConhecimentoTranspPessoa.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspPessoas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Usuário?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassConhecimentoTranspPessoa.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspPessoas.CarregarDadosCidade;
var
  vCidade: TCidade;
begin
  if (not (DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger > 0)) then
    exit;
  vCidade := UClassCidade.RetornarDadosCidade(DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.AsInteger, EmptyStr);
  try
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.AsString     := vCidade.CidNome;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.AsString   := vCidade.CidCodMunicipio;
      if (vCidade.CidCep <> EmptyStr) then
        DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString             := vCidade.CidCep;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.AsString              := vCidade.CidUF;
    end;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE.Clear;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CIDADE_NOME.Clear;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_COD_MUNICIPIO.Clear;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.Clear;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_UF.Clear;
      dbcbbCTP_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManConhecimentoTranspPessoas.dbcbbCTP_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspPessoas.dbmskCTP_CNPJ_CPFEnter(
  Sender: TObject);
begin
  inherited;
  dbmskCTP_CNPJ_CPF.Properties.EditMask := '';
end;

procedure TFrmManConhecimentoTranspPessoas.dbmskCTP_CNPJ_CPFExit(
  Sender: TObject);
begin
  inherited;
  if (Length(DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString) = 14) then
    dbmskCTP_CNPJ_CPF.Properties.EditMask := '00\.000\.000\\0000-00;0;_'
  else
    dbmskCTP_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManConhecimentoTranspPessoas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMCidade.fdqryPESQUISA_CIDADE.Close;
end;

procedure TFrmManConhecimentoTranspPessoas.FormShow(Sender: TObject);
begin
  inherited;
  try
    DMCidade.fdqryPESQUISA_CIDADE.Open();
    UClassConhecimentoTranspPessoa.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOA), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManConhecimentoTranspPessoas.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CNPF / CPF', dbmskCTP_CNPJ_CPF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmskCTP_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'Razão Social / Nome', dbmskCTP_CNPJ_CPF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmskCTP_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;
    // Validar CNPJ
  if (Length(DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString) = 14) then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.Clear;
      dbmskCTP_CNPJ_CPF.SetFocus;
       Result := False;
      Exit;
    end;

   // Validar IE
    if  not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',dbedtCTP_UF.Text , DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_IE.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtCTP_IE.SetFocus;
      Result := false;
     Exit;
    end;
  end
  else
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CNPJ_CPF.Clear;
      dbmskCTP_CNPJ_CPF.SetFocus;
       Result := False;
      Exit;
    end;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtCTP_ENDERECO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTP_ENDERECO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtCTP_NUMERO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTP_NUMERO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtCTP_BAIRRO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTP_BAIRRO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbCTP_CIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbCTP_CIDADE.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', dbmskCTP_CEP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmskCTP_CEP.SetFocus;
    Result := False;
    Exit;
  end;
  // Validar Cep
  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMConhecimentoTranspPessoa.fdqryTB_CONHECIMENTO_TRANSP_PESSOACTP_CEP.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmskCTP_CEP.SetFocus;
    Result := false;
    Exit;
  end;

  Result := True;
end;

end.
