unit UFrmManCaixaEmail;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxTextEdit, cxDBEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxMemo,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, UClassGlobal;

type
  TfrmManCaixaEmail = class(TFrmManPadrao)
    grpDestinatario: TGroupBox;
    pnl1: TPanel;
    grpEmail: TGroupBox;
    lbl4: TLabel;
    lbl6: TLabel;
    dbedtCXE_EMAIL: TcxDBMemo;
    GroupBox1: TGroupBox;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    dbedtCXE_ID: TcxDBTextEdit;
    lbl10: TLabel;
    edtUsuario: TcxTextEdit;
    lblUsuario: TLabel;
    dbedtCXE_DATA_ENVIO: TcxDBTextEdit;
    Label9: TLabel;
    dbedtCXE_ASSUNTO: TcxDBTextEdit;
    gridItensDBTableView1ItensCXEE_CLIENTE: TcxGridDBColumn;
    gridItensDBTableView1ItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableView1ItensCLI_EMAIL: TcxGridDBColumn;
    btnImportarEMail: TBitBtn;
    btnExcluirCliente: TBitBtn;
    btnEnviarEmail: TBitBtn;
    gridItensDBTableView1CXEE_ENVIADO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnImportarEMailClick(Sender: TObject);
    procedure btnExcluirClienteClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnEnviarEmailClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManCaixaEmail: TfrmManCaixaEmail;
  vListaDestinatarios: TStringList;

implementation

uses
  UDMCaixaEmail, UClassCaixaEmail, UDMHospedagem, UClassHospedagem, ULoadingNFe, UClassUsuario, UDMBase;

{$R *.dfm}

procedure TfrmManCaixaEmail.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do envio de E-Mail?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassCaixaEmail.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCaixaEmail.fdqryTB_CX_EMAIL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCaixaEmail.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o envio de E-Mail?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCaixaEmail.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCaixaEmail.fdqryTB_CX_EMAIL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCaixaEmail.btnEnviarEmailClick(Sender: TObject);
begin
  inherited;
  //Tela de Aguarde
  if not Assigned(FrmLoadingNFe) then
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando pedido por E-mail', 'E')
  else
    FrmLoadingNFe.mmoResposta.Lines.Add('Enviando pedido por E-mail');

  if (DMCaixaEmail.fdqryLISTA_ENVIADOS.RecordCount > 0) then
  begin
    DMCaixaEmail.fdqryLISTA_ENVIADOS.First;
  end
  else
  begin
    MessageDlg('LISTA DE DESTINATARIO VAZIA. VERIFIQUE.', mtInformation, [mbOk], 0);
    Exit;
  end;

  while not DMCaixaEmail.fdqryLISTA_ENVIADOS.Eof do
  begin
    try
      vListaDestinatarios.Add(Trim(DMCaixaEmail.fdqryLISTA_ENVIADOSCLI_EMAIL.AsString));

      FrmLoadingNFe.mmoResposta.Lines.Add(DMCaixaEmail.fdqryLISTA_ENVIADOSCLI_RSOCIAL_NOME.AsString);

      // Enviar e-mail
      UClassCaixaEmail.EnviarEmailCliente(Trim(DMCaixaEmail.fdqryTB_CX_EMAILCXE_ASSUNTO.AsString),
                                          Trim(DMCaixaEmail.fdqryTB_CX_EMAILCXE_EMAIL.AsString),
                                          vListaDestinatarios);

      DMCaixaEmail.fdqryLISTA_ENVIADOS.edit;
        DMCaixaEmail.fdqryLISTA_ENVIADOSCXEE_ENVIADO.AsString := 'S';
      DMCaixaEmail.fdqryLISTA_ENVIADOS.Post;

      FrmLoadingNFe.mmoResposta.Lines.Add('E-Mail enviado com sucesso.');

      vListaDestinatarios.Delete(vListaDestinatarios.Count - 1);
    except
      FrmLoadingNFe.mmoResposta.Lines.Add('Erro ao enviar E-mail.');
    end;

    DMCaixaEmail.fdqryLISTA_ENVIADOS.Next;
  end;

  MessageDlg('PRONTO. PROCESSO EXECUTADO..', mtInformation, [mbOk], 0);

  FrmLoadingNFe.Close;
  FreeAndNil(FrmLoadingNFe);

  btnCancelar.Enabled := False;

  if (DMCaixaEmail.fdtrnsCaixaEmail.Active) then
    DMCaixaEmail.fdtrnsCaixaEmail.Commit;
end;

procedure TfrmManCaixaEmail.btnExcluirClienteClick(Sender: TObject);
begin
  inherited;
  //Excluir clientes
  if (DMCaixaEmail.fdqryLISTA_ENVIADOS.RecordCount > 0) then
  begin
    UClassCaixaEmail.ExcluirListaClientes(DMCaixaEmail.fdqryTB_CX_EMAILCXE_ID.AsInteger,
                                          DMCaixaEmail.fdqryLISTA_ENVIADOSCXEE_CLIENTE.AsInteger);
    //Refresh
    DMCaixaEmail.fdqryLISTA_ENVIADOS.Refresh;
  end;
end;

procedure TfrmManCaixaEmail.btnImportarEMailClick(Sender: TObject);
begin
  inherited;
  try
    //Excluir clientes
    UClassCaixaEmail.ExcluirListaClientes(DMCaixaEmail.fdqryTB_CX_EMAILCXE_ID.AsInteger);
    //Abrir query de cliente
    UClassCaixaEmail.AbrirQueryListaCliente;
    //Incluir registros no bordero
    UClassCaixaEmail.IncluirListaClientes();
    //Refresh
    DMCaixaEmail.fdqryLISTA_ENVIADOS.Refresh;
  finally
    UClassCaixaEmail.FecharQueryListaCliente;
  end;
end;

procedure TfrmManCaixaEmail.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
  begin
    btnImportarEMail.Click;
    Key := VK_SHIFT;
    Exit;
  end
  else
  if (Key = VK_F9) then
  begin
    btnEnviarEmail.Click;
    Key := VK_SHIFT;
    Exit;
  end
  else
  if (Key = VK_F10) then
  begin
    btnExcluirCliente.Click;
    Key := VK_SHIFT;
    Exit;
  end;
end;

procedure TfrmManCaixaEmail.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCaixaEmail.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCaixaEmail.fdqryTB_CX_EMAILCXE_ID.AsInteger;
    if (Acao = 'I') or (Acao = 'A') then
      dbedtCXE_ASSUNTO.SetFocus;

    btnImportarEMail.Visible := (Acao = 'I') or (Acao = 'A');
    btnEnviarEmail.Visible := (Acao = 'I') or (Acao = 'A');
    btnExcluirCliente.Visible := (Acao = 'I') or (Acao = 'A');

    vListaDestinatarios := TStringList.Create;
    edtUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMCaixaEmail.fdqryTB_CX_EMAILCXE_USUARIO.AsInteger).UsuNome;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCaixaEmail.fdqryTB_CX_EMAIL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManCaixaEmail.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ASSUNTO', dbedtCXE_ASSUNTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCXE_ASSUNTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'E-MAIL', dbedtCXE_EMAIL.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCXE_EMAIL.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
