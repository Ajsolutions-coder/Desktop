unit UManTelemarketing;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxDBEdit,
  cxMemo, JvDBControls, cxTextEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit,
  Vcl.Mask, JvExMask, JvToolEdit;

type
  TFrmManTelemarketing = class(TFrmManPadrao)
    pnl1: TPanel;
    gpbCabecalho: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl7: TLabel;
    dbedtEmissao: TJvDBDateEdit;
    dbedtSUP_ID: TcxDBTextEdit;
    bdedtSUP_HR_TERMINO: TcxDBTimeEdit;
    gpbCliente: TGroupBox;
    lbl17: TLabel;
    lbl25: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    lbl8: TLabel;
    lbl10: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    edtNomeFantasiaApelido: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    DbedtSUP_CLIENTE1: TJvDBComboEdit;
    edtRazaoSocial: TcxTextEdit;
    pnlMensagem: TPanel;
    gpb1: TGroupBox;
    mmoObservacao: TcxMemo;
    gpbAlerta: TGroupBox;
    dbmmoSUP_MENSAGEM_ALERTA: TcxDBMemo;
    edtEmail: TcxTextEdit;
    edtTelefone: TcxTextEdit;
    edtCelular: TcxTextEdit;
    gpbObservacao: TGroupBox;
    dbmmoSUP_DESCRICAO: TcxDBMemo;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure DbedtSUP_CLIENTE1ButtonClick(Sender: TObject);
    procedure DbedtSUP_CLIENTE1Exit(Sender: TObject);
    procedure DbedtSUP_CLIENTE1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(pSituacao: string; var mensagem: string): Boolean;
    procedure CarregarDadosCliente();
    procedure AjustarControleTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManTelemarketing: TFrmManTelemarketing;

implementation

{$R *.dfm}

uses UDMTelemarketing, UManCliente, UClassGlobal, UClassTelemarketing,
  UClassCliente, UntPesquisar, UDMCliente;

procedure TFrmManTelemarketing.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosCliente;
    if (Acao <> 'V') then dbedtEmissao.SetFocus;
  end;
end;

procedure TFrmManTelemarketing.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMTelemarketing.fdqryTB_TELEMARKETINGTMK_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMTelemarketing.fdqryTB_TELEMARKETINGTMK_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
  CarregarDadosCliente;
end;

procedure TFrmManTelemarketing.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Telemarketing?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassTelemarketing.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTelemarketing.fdqryTB_TELEMARKETING), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTelemarketing.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos('FINALIZAR', mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E') and not(MessageDlg('Deseja excluir Telemarketing?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      Exit;
    if ((Acao = 'C') and not(MessageDlg('Deseja cancelar Telemarketing?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      Exit;
    UClassTelemarketing.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTelemarketing.fdqryTB_TELEMARKETING), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTelemarketing.btnIncluirClienteClick(Sender: TObject);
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

procedure TFrmManTelemarketing.CarregarDadosCliente;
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
    if (not (DMTelemarketing.fdqryTB_TELEMARKETINGTMK_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMTelemarketing.fdqryTB_TELEMARKETINGTMK_CLIENTE.AsInteger);
    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin

      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      DbedtSUP_CLIENTE1.Clear;
      DbedtSUP_CLIENTE1.SetFocus;
      Exit;
    end;
    //Carregando os campos
    edtRazaoSocial.Text         := objCliente.CliRSocialNome;
    edtNomeFantasiaApelido.Text := objCliente.CliFantasiaApelido;
    edtCidade.Text              := objCliente.CliCidade.CidNome;
    edtUF.Text                  := objCliente.CliCidade.CidUF;
    edtEmail.Text               := objCliente.CliEmail;
    edtTelefone.Text            := objCliente.CliTelefone;
    edtCelular.Text             := objCliente.CliCelular;
    mmoObservacao.Text          := objCliente.CliObservacao;
    if (Acao = 'I') or (Acao = 'A') then
    begin

      // Verificar Mensagem de alerta
      dbmmoSUP_MENSAGEM_ALERTA.Lines := UClassCliente.MensagemAlertaFinanceiro(DMTelemarketing.fdqryTB_TELEMARKETINGTMK_CLIENTE.AsInteger);
    end;
  finally
    objCliente.Free;
  end;
end;

procedure TFrmManTelemarketing.DbedtSUP_CLIENTE1ButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMTelemarketing.fdqryTB_TELEMARKETINGTMK_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      CarregarDadosCliente;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManTelemarketing.DbedtSUP_CLIENTE1Exit(Sender: TObject);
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

procedure TFrmManTelemarketing.DbedtSUP_CLIENTE1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (DbedtSUP_CLIENTE1.text = EmptyStr) then
    DbedtSUP_CLIENTE1ButtonClick(self);
end;

procedure TFrmManTelemarketing.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Caption := 'Finalizar [F12]';
  try
    UClassTelemarketing.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTelemarketing.fdqryTB_TELEMARKETINGTMK_CLIENTE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManTelemarketing.ValidarCampos(pSituacao: string;
  var mensagem: string): Boolean;
begin
  Result := False;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', DbedtSUP_CLIENTE1.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DbedtSUP_CLIENTE1.SetFocus;
    Result := False;
    Exit;
  end;
  if (pSituacao = 'FINALIZAR') then
  begin
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO RESUMIDA', dbedtSUP_DESC_RESUMIDA.Text)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosPrincipais;
//      dbedtSUP_DESC_RESUMIDA.SetFocus;
//      Result := False;
//      Exit;
//    end;
  end;
  Result := True;
end;

end.
