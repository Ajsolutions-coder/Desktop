unit UManClienteDelivery;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmManClienteDelivery = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    lbl1: TLabel;
    lbl3: TLabel;
    dbedtCLI_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtCLI_ID: TcxDBTextEdit;
    grpEndereco: TGroupBox;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lblUF: TLabel;
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    dbedtCLI_COMPLEMENTO: TcxDBTextEdit;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    cbbCLI_CIDADE: TcxDBLookupComboBox;
    dbedtCLI_CEP: TcxDBMaskEdit;
    dbedtCLI_TELEFONE: TcxDBTextEdit;
    lbl2: TLabel;
    dbedtCLI_CELULAR: TcxDBTextEdit;
    lbl5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cbbCLI_CIDADEExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCidade;
  public
    { Public declarations }
  end;

var
  frmManClienteDelivery: TfrmManClienteDelivery;

implementation

uses
  UDMCliente, UClassCliente, UClassGlobal, UDMAuditoria, UDMOrcamento, UDMCidade, UClassCidade;

{$R *.dfm}

procedure TfrmManClienteDelivery.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') + ' no Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassCliente.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteDelivery.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaCliente = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os clientes de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Cliente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    //Pego o codigo do novo cliente
    if (Acao = 'I') then
      DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger;

    UClassCliente.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteDelivery.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManClienteDelivery.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Cliente';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_CLIENTE', 'cli_empresa');

    UClassCliente.IniciarCadastro(Acao, ParametroAbertura);

    CarregarDadosCidade;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCLI_RSOCIAL_NOME.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManClienteDelivery.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMCliente.fdqryTB_CLIENTECLI_STATUS.AsString <> 'I') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL / NOME', dbedtCLI_RSOCIAL_NOME.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtCLI_RSOCIAL_NOME.SetFocus;
      Result := False;
      Exit;
    end;

//    if (DMCliente.fdqryTB_CLIENTECLI_TIPO_PESSOA.AsString <> 'C') then
//    begin
//      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtCLI_ENDERECO.Text)) then
//      begin
//        pgcManutencao.ActivePage := tsDadosPrincipais;
//        dbedtCLI_ENDERECO.SetFocus;
//        Result := False;
//        Exit;
//      end;
//
//      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtCLI_NUMERO.Text)) then
//      begin
//        pgcManutencao.ActivePage := tsDadosPrincipais;
//        dbedtCLI_NUMERO.SetFocus;
//        Result := False;
//        Exit;
//      end;
//
//      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtCLI_BAIRRO.Text)) then
//      begin
//        pgcManutencao.ActivePage := tsDadosPrincipais;
//        dbedtCLI_BAIRRO.SetFocus;
//        Result := False;
//        Exit;
//      end;
//
//      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', cbbCLI_CIDADE.Text)) then
//      begin
//        pgcManutencao.ActivePage := tsDadosPrincipais;
//        cbbCLI_CIDADE.SetFocus;
//        Result := False;
//        Exit;
//      end;
//
//      if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CEP', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
//      begin
//        pgcManutencao.ActivePage := tsDadosPrincipais;
//        dbedtCLI_CEP.SetFocus;
//        Result := False;
//        Exit;
//      end;
//      // Validar Cep
//      if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMCliente.fdqryTB_CLIENTECLI_CEP.AsString)) then
//      begin
//        pgcManutencao.ActivePage := tsDadosPrincipais;
//        dbedtCLI_CEP.SetFocus;
//        Result := false;
//        Exit;
//      end;
//    end;
    Result := True;
  end
  else
    Result := True;
end;

procedure TfrmManClienteDelivery.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lblUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger, EmptyStr);
    lblUF.Caption := vCidade.CidUF;

    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_CEP.AsString = EmptyStr)then
      DMCliente.fdqryTB_CLIENTECLI_CEP.AsString     := vCidade.CidCep;
    // Busca Regiao da cidade se estiver Incluindo ou alterando e Regiao estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger = 0) and (vCidade.CidRegiao > 0) then
      DMCliente.fdqryTB_CLIENTECLI_REGIAO.AsInteger := vCidade.CidRegiao;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMCliente.fdqryTB_CLIENTECLI_CIDADE.Clear;
      cbbCLI_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TfrmManClienteDelivery.cbbCLI_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.

