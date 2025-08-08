unit UManSuporteTecnico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit,
  JvDBControls, cxMaskEdit, cxSpinEdit, cxTimeEdit, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit,
  Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  TFrmManSuporteTecnico = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    Label6: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label3: TLabel;
    lbl12: TLabel;
    dbcbbSUP_STATUS: TJvDBComboBox;
    dbedtSUP_DT_INICIO: TJvDBDateEdit;
    dbedtSUP_ID: TcxDBTextEdit;
    dbedtSUP_DT_TERMINO: TJvDBDateEdit;
    bdedtSUP_HR_INICIO: TcxDBTimeEdit;
    bdedtSUP_HR_TERMINO: TcxDBTimeEdit;
    grpCliente: TGroupBox;
    lbl17: TLabel;
    lbl25: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl8: TLabel;
    edtNomeFantasiaApelido: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    dbedtSUP_CLIENTE: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    grpObservacao: TGroupBox;
    dbmmoSUP_DESCRICAO: TcxDBMemo;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label1: TLabel;
    btnAlteraContato: TSpeedButton;
    btnIncluirContato: TSpeedButton;
    Label2: TLabel;
    dbedtSUP_CONTATO: TJvDBComboEdit;
    edtNomeContato: TcxTextEdit;
    pnlMensagem: TPanel;
    GroupBox1: TGroupBox;
    grpAlerta: TGroupBox;
    dbmmoSUP_MENSAGEM_ALERTA: TcxDBMemo;
    grpInformacoesSuporte: TGroupBox;
    Label5: TLabel;
    dbedtSUP_DESC_RESUMIDA: TcxDBTextEdit;
    Label4: TLabel;
    dbcbbSUP_CATEGORIA: TJvDBComboBox;
    Label7: TLabel;
    Label8: TLabel;
    dbedtSUP_FORMULARIO: TJvDBComboEdit;
    edtDescricaoFormulario: TcxTextEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtSUP_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    Label9: TLabel;
    dbedtSUP_DT_LANCAMENTO: TcxDBTextEdit;
    Label10: TLabel;
    dbedtSUP_VERSAO: TcxDBTextEdit;
    Label11: TLabel;
    dbcbbSUP_SOFTWARE: TJvDBComboBox;
    edtEmail: TcxTextEdit;
    edtTelefone: TcxTextEdit;
    edtFax: TcxTextEdit;
    edtCelular: TcxTextEdit;
    mmoObservacao: TcxMemo;
    btnEspera: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);

    procedure dbedtSUP_CLIENTEExit(Sender: TObject);
    procedure dbedtSUP_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtSUP_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtSUP_FORMULARIOButtonClick(Sender: TObject);
    procedure dbedtSUP_FORMULARIOExit(Sender: TObject);
    procedure dbedtSUP_CONTATOButtonClick(Sender: TObject);
    procedure dbedtSUP_CONTATOExit(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnAlteraContatoClick(Sender: TObject);
    procedure btnIncluirContatoClick(Sender: TObject);
    procedure dbedtSUP_CONTATOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtSUP_FORMULARIOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnEsperaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

  private
    { Private declarations }
    function ValidarCampos(pSituacao: string; var mensagem: string): Boolean;
    procedure CarregarDadosCliente();
    procedure CarregarDadosFormulario;
    procedure CarregarDadosContato;
    procedure CarregarDadosUsuario;
    procedure AjustarControleTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManSuporteTecnico: TFrmManSuporteTecnico;

implementation

{$R *.dfm}

uses UDMSuporteTecnico, UClassGlobal, UClassSuporteTecnico, UClassCliente,
  UntPesquisar, UDMCliente, UDMFormulario, UClassFormulario, UDMContato,
  UClassContato, UManCliente, UManContato, UClassUsuario;

{ TFrmManSuporteTecnico }

procedure TFrmManSuporteTecnico.AjustarControleTela(pSituacao: string);
begin
  btnEspera.Visible := (Acao = 'I') or (Acao = 'A');
  btnEspera.Enabled := (Acao = 'I') or (Acao = 'A');
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosUsuario;
    CarregarDadosCliente;
    CarregarDadosContato;
    CarregarDadosFormulario;
    if (Acao = 'I') then
      dbedtSUP_CLIENTE.SetFocus
    else
    if (Acao = 'A') then
      dbedtSUP_DESC_RESUMIDA.SetFocus;
  end;
end;

procedure TFrmManSuporteTecnico.btnAlteraContatoClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CONTATO.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CONTATO.AsInteger;
  try
    FrmManContato := TFrmManContato.Create(Self, 'A', vAberturaCliente);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
  CarregarDadosContato;
end;

procedure TFrmManSuporteTecnico.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManSuporteTecnico.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Suporte Técnico?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSuporteTecnico.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSuporteTecnico.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos('FINALIZAR', mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E') and not(MessageDlg('Deseja excluir Suporte Técnico?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      Exit;
    if ((Acao = 'C') and not(MessageDlg('Deseja cancelar Suporte Técnico?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      Exit;
    UClassSuporteTecnico.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSuporteTecnico.btnEsperaClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos('ESPERA', mensagem)))   then
      raise Exception.Create(mensagem);
    UClassSuporteTecnico.FinalizarCadastro('ESP', Acao);
    podeFechar := True;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSuporteTecnico.fdqryTB_SUPORTE_TECNICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSuporteTecnico.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManSuporteTecnico.btnIncluirContatoClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManContato := TFrmManContato.Create(Self, 'I', vAberturaCliente);
    FrmManContato.ShowModal;
  finally
    FrmManContato.Release;
  end;
end;

procedure TFrmManSuporteTecnico.CarregarDadosCliente;
Var
  objCliente : TCliente;
begin
  edtRazaoSocial.Clear;
  edtNomeFantasiaApelido.Clear;
  edtCidade.Clear;
  edtUF.Clear;
  edtEmail.Clear;
  edtTelefone.Clear;
  edtCelular.Clear;
  mmoObservacao.Clear;

  objCliente := TCliente.Create;
  try
    if (not (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin

      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtSUP_CLIENTE.Clear;
      dbedtSUP_CLIENTE.SetFocus;
      Exit;
    end;
    //Carregando os campos
    edtRazaoSocial.Text    := objCliente.CliRSocialNome;
    edtNomeFantasiaApelido.Text := objCliente.CliFantasiaApelido;
    edtCidade.Text          := objCliente.CliCidade.CidNome;
    edtUF.Text              := objCliente.CliCidade.CidUF;
    edtEmail.Text           := objCliente.CliEmail;
    edtTelefone.Text        := objCliente.CliTelefone;
    edtCelular.Text         := objCliente.CliCelular;
    mmoObservacao.Text      := objCliente.CliObservacao;
    if (Acao = 'I') or (Acao = 'A') then
    begin

      // Verificar Mensagem de alerta
      dbmmoSUP_MENSAGEM_ALERTA.Lines := UClassCliente.MensagemAlertaFinanceiro(DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE.AsInteger);
    end;
  finally
    objCliente.Free;
  end;
end;

procedure TFrmManSuporteTecnico.CarregarDadosContato;
Var
  objContato : TContato;
begin
  edtNomeContato.Clear;
  objContato := TContato.Create;
  try
    if (not (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CONTATO.AsInteger > 0)) then
      exit;
    objContato := UClassContato.RetornaDadosContato(DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CONTATO.AsInteger);
    if (objContato.ConId = 0) then
    begin
      MessageDlg('Não existe Contato cadastrado para o ID informado.', mtWarning, [mbOK], 0);
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CONTATO.Clear;
      dbedtSUP_CONTATO.SetFocus;
      Exit;
    end;
    if (objContato.ConCliente <> DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE.AsInteger) then
    begin
      MessageDlg('Contato não pertence ao Cliente informado no Suporte - VERIFIQUE!', mtWarning, [mbOK], 0);
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CONTATO.Clear;
      dbedtSUP_CONTATO.SetFocus;
      Exit;
    end;
    edtNomeContato.Text      := objContato.ConNome;
  finally
    objContato.Free;
  end;
end;

procedure TFrmManSuporteTecnico.CarregarDadosFormulario;
Var
  objFormulario : TFormulario;
begin
  edtDescricaoFormulario.Clear;
  objFormulario := TFormulario.Create;
  try
    if (not (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_FORMULARIO.AsInteger > 0)) then
      exit;
    objFormulario := UClassFormulario.RetornaDadosFormulario(DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_FORMULARIO.AsInteger);
    if (objFormulario.FormId = 0) then
    begin
      MessageDlg('Não existe Formulario cadastrado para o ID informado', mtWarning, [mbOK], 0);
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_FORMULARIO.Clear;
      dbedtSUP_FORMULARIO.SetFocus;
      Exit;
    end;
    edtDescricaoFormulario.Text      := objFormulario.FormDescricao;
  finally
    objFormulario.Free;
  end;
end;

procedure TFrmManSuporteTecnico.CarregarDadosUsuario;
Var
  objUsuario : TUsuario;
begin
  edtNomeUsuario.Clear;
  objUsuario := TUsuario.Create;
  try
    if (not (DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_USUARIO.AsInteger > 0)) then
      exit;
    objUsuario := UClassUsuario.RetornarDadosUsuario(DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_USUARIO.AsInteger);
    edtNomeUsuario.Text := objUsuario.UsuNome;
  finally
    objUsuario.Free;
  end;
end;

procedure TFrmManSuporteTecnico.dbedtSUP_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManSuporteTecnico.dbedtSUP_CLIENTEExit(Sender: TObject);
begin
  inherited;
  try
    dbmmoSUP_MENSAGEM_ALERTA.Clear;
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSuporteTecnico.dbedtSUP_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtSUP_CLIENTE.text = EmptyStr) then
    dbedtSUP_CLIENTEButtonClick(self);
end;

procedure TFrmManSuporteTecnico.dbedtSUP_CONTATOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassContato.RetornarQueryPesquisa(DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE.AsInteger), 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Contatos';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CONTATO.AsInteger := DMContato.fdqryPESQUISAR_CONTATOCON_ID.AsInteger;
      CarregarDadosContato;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManSuporteTecnico.dbedtSUP_CONTATOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContato;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSuporteTecnico.dbedtSUP_CONTATOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtSUP_CONTATO.text = EmptyStr) then
    dbedtSUP_CONTATOButtonClick(self);
end;

procedure TFrmManSuporteTecnico.dbedtSUP_FORMULARIOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMFormulario.fdqryPESQUISAR_FORMULARIO, 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Formulários';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_FORMULARIO.AsInteger := DMFormulario.fdqryPESQUISAR_FORMULARIOFORM_ID.AsInteger;
      CarregarDadosFormulario;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManSuporteTecnico.dbedtSUP_FORMULARIOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFormulario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSuporteTecnico.dbedtSUP_FORMULARIOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtSUP_FORMULARIO.text = EmptyStr) then
    dbedtSUP_FORMULARIOButtonClick(self);
end;

procedure TFrmManSuporteTecnico.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) and (btnEspera.Visible) and (btnEspera.Enabled) then
  begin
    btnEspera.SetFocus;
    btnEspera.Click
  end;
end;

procedure TFrmManSuporteTecnico.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Caption := 'Finalizar [F12]';
  try
    UClassSuporteTecnico.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSuporteTecnico.fdqryTB_SUPORTE_TECNICOSUP_CLIENTE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManSuporteTecnico.ValidarCampos(pSituacao: string; var mensagem: string): Boolean;
begin
  Result := False;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtSUP_CLIENTE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSUP_CLIENTE.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'FINALIZAR') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO RESUMIDA', dbedtSUP_DESC_RESUMIDA.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtSUP_DESC_RESUMIDA.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
