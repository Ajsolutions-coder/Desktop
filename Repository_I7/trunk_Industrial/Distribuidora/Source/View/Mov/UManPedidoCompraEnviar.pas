unit UManPedidoCompraEnviar;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, cxDBEdit,
  JvDBCombobox, JvDBControls,
  cxTextEdit,
  cxDBLookupComboBox, cxMemo, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvToolEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  TFrmManPedidoCompraEnviar = class(TFrmManPadrao)
    grpDadosPedido: TGroupBox;
    grpDadosEnvio: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    dbedtPDC_DT_EMISSAO: TJvDBDateEdit;
    dbcbbPDC_STATUS: TJvDBComboBox;
    dbedtPDC_ID: TcxDBTextEdit;
    lbl5: TLabel;
    dbedtPDC_DT_ENVIO: TJvDBDateEdit;
    grpDestinatario: TGroupBox;
    mmoListaDestinatarios: TcxMemo;
    edtDestinatarioEmail: TcxTextEdit;
    grpEmail: TGroupBox;
    mmoMensagem: TcxMemo;
    edtAssunto: TcxTextEdit;
    lbl4: TLabel;
    btnIncluirDestinatario: TSpeedButton;
    btnExcluiDestinatario: TSpeedButton;
    btnEnviarEmail: TBitBtn;
    mmoListaAnexos: TcxMemo;
    lbl6: TLabel;
    lbl8: TLabel;
    btnAnexar: TSpeedButton;
    btnExcluirAnexo: TSpeedButton;
    dlgOpen: TOpenDialog;
    lbl3: TLabel;
    lbl17: TLabel;
    edtFor_Nome_RazaoSocial: TcxTextEdit;
    dbedtPDC_FORNECEDOR: TcxDBTextEdit;
    procedure btnIncluirDestinatarioClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExcluiDestinatarioClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure btnAnexarClick(Sender: TObject);
    procedure btnExcluirAnexoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure PreencherEmailPadrao;
    procedure CarregarDadosFornecedor();

  public
    { Public declarations }
  end;

var
  FrmManPedidoCompraEnviar: TFrmManPedidoCompraEnviar;
  vListaDestinatarios, vListaAnexo: TStringList;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UClassPedidoCompra, UClassGlobal, ULoadingNFe,
  UClassFornecedor;

procedure TFrmManPedidoCompraEnviar.AjustarControlesTela(pSituacao: String);
begin
  if (pSituacao = 'SHOW') then
  begin
    PreencherEmailPadrao;

    dbedtPDC_DT_ENVIO.SetFocus;
  end
  else
  if (pSituacao = 'DEST') then
  begin
    mmoListaDestinatarios.Clear;
    mmoListaDestinatarios.Lines := vListaDestinatarios;
  end
  else
  if (pSituacao = 'ANEXO') then
  begin
    mmoListaAnexos.Clear;
    mmoListaAnexos.Lines := vListaAnexo;
  end;
end;

procedure TFrmManPedidoCompraEnviar.btnAnexarClick(Sender: TObject);
begin
  inherited;
  dlgOpen.Title := 'Selecione um arquivo para ser Anexado';
  dlgOpen.InitialDir := ExtractFileDir(application.ExeName);
  if dlgOpen.Execute then
   begin
     vListaAnexo.Add(dlgOpen.FileName);
     AjustarControlesTela('ANEXO');
   end;
   SetForegroundWindow(Handle);
end;

procedure TFrmManPedidoCompraEnviar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Envio do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    UClassPedidoCompra.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraEnviar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ENVIADO_EMAIL.AsString <> 'S')
        and (MessageDlg('Email não foi enviado.' + sLineBreak + 'Tem certeza que deseja gravar o Pedido de Compra como enviado?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoCompra.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraEnviar.btnEnviarEmailClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem, 'EMAIL')))   then
      raise Exception.Create(mensagem);

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando pedido por E-mail', 'E')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Enviando pedido por E-mail');

    try
      // Validando NF-e
      UClassPedidoCompra.EnviarPedidoEmail(Trim(edtAssunto.Text),
                                           Trim(mmoMensagem.Text),
                                           vListaDestinatarios,
                                           vListaAnexo);
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    MessageDlg('EMAIL ENVIADO COM SUCESSO !!!', mtInformation, [mbOk], 0);
    // Gravar que Email foi enviado
    DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ENVIADO_EMAIL.AsString := 'S';
    btnCancelar.Enabled := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraEnviar.btnExcluiDestinatarioClick(Sender: TObject);
begin
  inherited;
  vListaDestinatarios.Delete(vListaDestinatarios.Count - 1);
  AjustarControlesTela('DEST');
end;

procedure TFrmManPedidoCompraEnviar.btnExcluirAnexoClick(Sender: TObject);
begin
  inherited;
  if (vListaAnexo.Count = 1) then
    Exit;
  vListaAnexo.Delete(vListaAnexo.Count - 1);
  AjustarControlesTela('ANEXO');
end;

procedure TFrmManPedidoCompraEnviar.btnIncluirDestinatarioClick(
  Sender: TObject);
begin
  inherited;
  if (edtDestinatarioEmail.Text <> EmptyStr)then
    vListaDestinatarios.Add(Trim(edtDestinatarioEmail.Text));
  AjustarControlesTela('DEST');
end;

procedure TFrmManPedidoCompraEnviar.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsString = EmptyStr) then
  begin
    edtFor_Nome_RazaoSocial.Clear;
    Exit;
  end;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(StrToInt(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsString));
  try
    edtFor_Nome_RazaoSocial.Text := vFornecedor.ForRSocialNome;
    if (vFornecedor.ForId = 0) then
    begin
      DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.Clear;
      edtFor_Nome_RazaoSocial.Clear;
      edtFor_Nome_RazaoSocial.SetFocus;
      raise Exception.Create('Fornecedor informado não existe.');
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManPedidoCompraEnviar.FormShow(Sender: TObject);
begin
  inherited;
  vListaDestinatarios := TStringList.Create;
  vListaAnexo := TStringList.Create;
  try
    UClassPedidoCompra.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PEDIDO_COMPRA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

procedure TFrmManPedidoCompraEnviar.PreencherEmailPadrao;
var
  vObjFornecedor: TFornecedor;
begin
    // Preencher Anexo
    vListaAnexo.Add(DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_CAMINHO_PEDIDO_ENVIADO.AsString+'\Pedido '+DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString + '.pdf');
    AjustarControlesTela('ANEXO');
    vObjFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_FORNECEDOR.AsInteger);
    try
      if (vObjFornecedor.ForEmail <> EmptyStr) then
      begin
        vListaDestinatarios.Add(vObjFornecedor.ForEmail);
        edtFor_Nome_RazaoSocial.Text := vObjFornecedor.ForRSocialNome;
      end;
    finally
      FreeAndNil(vObjFornecedor);
    end;
    AjustarControlesTela('DEST');
    // Preencher Assunto
    edtAssunto.Text := 'PEDIDO: ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_ID.AsString;
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_ASSUNTO.AsString <> EmptyStr) then
      edtAssunto.Text := edtAssunto.Text + ' - ' + DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_ASSUNTO.AsString;
    // Preencher Mensagem
    if (DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_MENSAGEM.AsString <> EmptyStr) then
      mmoMensagem.Lines.Text := DMPedidoCompra.fdqryTB_PEDIDO_COMPRA_CONFPDCC_MENSAGEM.AsString;
end;

function TFrmManPedidoCompraEnviar.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if (pSituacao = 'GRAVAR') then
  begin
    if not(DMPedidoCompra.fdqryTB_PEDIDO_COMPRAPDC_DT_ENVIO.AsDateTime > 0) then
    begin
      mensagem := ' O campo obrigatório DATA ENVIO está em branco! - VERIFIQUE';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPDC_DT_ENVIO.SetFocus;
      Result := False;
      Exit;
    end;
  end
  else
  if (pSituacao = 'EMAIL') then
  begin
    if (vListaDestinatarios.Count = 0) then
    begin
      mensagem := 'Não foi informado Destinatário para envio do E-mail - Verifique';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      edtAssunto.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ASSUNTO', edtAssunto.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      edtAssunto.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
