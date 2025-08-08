unit UManSenhaLiberacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxTextEdit, cxDBEdit,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  dxGDIPlusClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  UClassAuditoria;

type
  TFrmManSenhaLiberacao = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    dbedtSEN_LIB_SENHA: TcxDBTextEdit;
    dbedtSEN_LIB_CONFIRMACAO_SENHA: TcxDBTextEdit;
    dbedtSEN_LIB_ID: TcxDBTextEdit;
    dbedtSEN_LIB_DATA_CADASTRO: TJvDBDateEdit;
    cbbSEN_LIB_STATUS: TJvDBComboBox;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img2: TImage;
    img3: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    dbcbbSEN_LIB_USUARIO: TcxDBLookupComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManSenhaLiberacao: TFrmManSenhaLiberacao;

implementation

{$R *.dfm}

uses UClassGlobal, UClassSenhaLiberacao, UDMSenhaLiberacao, UDMAuditoria,
  UDMUsuario;

{ TFrmManSenhaLiberacao }

procedure TFrmManSenhaLiberacao.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManSenhaLiberacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Senha?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSenhaLiberacao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSenhaLiberacao.fdqryTB_LIB_SENHA), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManSenhaLiberacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    if ((Acao = 'E') and (MessageDlg('Deseja excluir a Senha?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    if UClassSenhaLiberacao.VerificaDuplicidadeSenha(DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_SENHA.AsString) = False then
    begin
      if ((DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_SENHA.AsString) = (DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_CONFIRMACAO_SENHA.AsString)) then
      begin
        UClassSenhaLiberacao.FinalizarCadastro('CON', Acao);
        Self.Close;
      end
      else
      MessageBox(Handle, 'SENHAS NÃO CONFEREM. POR FAVOR VERIFIQUE!', '<<<   Controle de Cadastro de Senhas   >>>', MB_OK + MB_ICONSTOP);
    end
    else
      MessageBox(Handle, 'SENHA JÁ CADASTRADA. ENTRE COM OUTRA SENHA.', '<<<   Controle de Cadastro de Senhas   >>>', MB_OK + MB_ICONSTOP);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSenhaLiberacao.fdqryTB_LIB_SENHA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSenhaLiberacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManSenhaLiberacao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSenhaLiberacao.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbSEN_LIB_USUARIO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSenhaLiberacao.fdqryTB_LIB_SENHA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

procedure TFrmManSenhaLiberacao.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_SENHA_LIBERACAO', DMSenhaLiberacao.fdqryTB_LIB_SENHASEN_LIB_ID.AsString, DMSenhaLiberacao.transSenhaLiberacao, False);
end;

function TFrmManSenhaLiberacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA DE CADASTRO', dbedtSEN_LIB_DATA_CADASTRO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSEN_LIB_DATA_CADASTRO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'STATUS', cbbSEN_LIB_STATUS.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cbbSEN_LIB_STATUS.SetFocus;
    Result := False;
    Exit;
  end;

  If not(TGlobal.GetInstance.ValidarCampos(mensagem, 'USUARIO', dbcbbSEN_LIB_USUARIO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbSEN_LIB_USUARIO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SENHA', dbedtSEN_LIB_SENHA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSEN_LIB_SENHA.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONFIRMAÇÃO DE SENHA', dbedtSEN_LIB_CONFIRMACAO_SENHA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSEN_LIB_CONFIRMACAO_SENHA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
