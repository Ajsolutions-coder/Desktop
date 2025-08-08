unit UManTransportador;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer,
  cxDBLookupComboBox, JvDBCombobox,
  JvDBControls, cxTextEdit, cxDBEdit,
  Data.DB,
  cxGridLevel,
  cxGridDBTableView, cxGrid, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, dxGDIPlusClasses, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvCombobox,
  Vcl.Mask, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, cxMemo;

type
  TfrmManTransportador = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    dbedtTRANSP_FANTASIA: TcxDBTextEdit;
    dbedtTRANSP_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtTRANSP_CPF_CNPJ: TcxDBTextEdit;
    dbedtTRANSP_ID: TcxDBTextEdit;
    dbedtTRANSP_DT_CADASTRO: TJvDBDateEdit;
    dbcbbTRANSP_STATUS: TJvDBComboBox;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    dbedtTRANSP_TELEFONE: TcxDBTextEdit;
    dbedtTRANSP_FAX: TcxDBTextEdit;
    dbedtTRANS_CELULAR: TcxDBTextEdit;
    dbedtTRANSP_EMAIL: TcxDBTextEdit;
    dbedtTRANSP_CONTATO: TcxDBTextEdit;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Label17: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    dbmmoTRANSP_OBSERVACAO: TcxDBMemo;
    dbedtTRANSP_IE_RG: TcxDBTextEdit;
    lbl5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtTRANSP_CPF_CNPJExit(Sender: TObject);
    procedure dbedtTRANSP_CPF_CNPJKeyPress(Sender: TObject; var Key: Char);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure FormatarCampos();
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
  public
    { Public declarations }
  end;

var
  frmManTransportador: TfrmManTransportador;
  vCNPJ_CPF, vCEP, vIE: String;

implementation

{$R *.dfm}

uses UClassGlobal, UDMTransportador, UClassCidade, UClassTransportador,
  UClassAuditoria, UDMAuditoria;

procedure TFrmManTransportador.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  vCNPJ_CPF := DMTransportador.fdqryTB_TRANSPORTADORTRANSP_CPF_CNPJ.Value;
  vCEP := DMTransportador.fdqryTB_TRANSPORTADORTRANSP_CEP.Value;
  CarregarDadosCidade();
  FormatarCampos();

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TFrmManTransportador.CarregarDadosCidade;
begin
end;

procedure TfrmManTransportador.dbedtTRANSP_CPF_CNPJExit(Sender: TObject);
begin
  inherited;
  vCNPJ_CPF := dbedtTRANSP_CPF_CNPJ.Text;
  FormatarCampos();
end;

procedure TfrmManTransportador.dbedtTRANSP_CPF_CNPJKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

function TfrmManTransportador.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL', dbedtTRANSP_RSOCIAL_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTRANSP_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;

  // Validar CNPJ
  if (DMTransportador.fdqryTB_TRANSPORTADORTRANSP_TIPO_PESSOA.AsString = 'J') then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', vCNPJ_CPF)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMTransportador.fdqryTB_TRANSPORTADORTRANSP_CPF_CNPJ.Clear;
      dbedtTRANSP_CPF_CNPJ.SetFocus;
       Result := False;
      Exit;
    end
    else
      DMTransportador.fdqryTB_TRANSPORTADORTRANSP_CPF_CNPJ.AsString := vCNPJ_CPF;
  end
  else
  if (DMTransportador.fdqryTB_TRANSPORTADORTRANSP_TIPO_PESSOA.AsString = 'F') then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', vCNPJ_CPF)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMTransportador.fdqryTB_TRANSPORTADORTRANSP_CPF_CNPJ.Clear;
      dbedtTRANSP_CPF_CNPJ.SetFocus;
       Result := False;
      Exit;
    end
    else
      DMTransportador.fdqryTB_TRANSPORTADORTRANSP_CPF_CNPJ.AsString := vCNPJ_CPF;
  end;
  if UClassTransportador.ExisteCNPJCPF(DMTransportador.fdqryTB_TRANSPORTADORTRANSP_ID.AsInteger, vCNPJ_CPF) then
  begin
    mensagem := TGlobal.GetInstance.iif(DMTransportador.fdqryTB_TRANSPORTADORTRANSP_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMTransportador.fdqryTB_TRANSPORTADORTRANSP_CPF_CNPJ.Clear;
    dbedtTRANSP_CPF_CNPJ.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

procedure TfrmManTransportador.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Transportador?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTransportador.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransportador.fdqryTB_TRANSPORTADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTransportador.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaTransportador = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os transportadores de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Transportador?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTransportador.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransportador.fdqryTB_TRANSPORTADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTransportador.FormatarCampos;
begin
  if dbedtTRANSP_CPF_CNPJ.Text <> EmptyStr then
  begin
    if (DMTransportador.fdqryTB_TRANSPORTADORTRANSP_TIPO_PESSOA.Value = 'F') then
      dbedtTRANSP_CPF_CNPJ.Text := TGlobal.getInstance.FormatarCampo('CPF', dbedtTRANSP_CPF_CNPJ.Text)
    else if DMTransportador.fdqryTB_TRANSPORTADORTRANSP_TIPO_PESSOA.Value = 'J' then
      dbedtTRANSP_CPF_CNPJ.Text := TGlobal.getInstance.FormatarCampo('CNPJ', dbedtTRANSP_CPF_CNPJ.Text);
  end;
end;

procedure TfrmManTransportador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManTransportador.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Transportador';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_TRANSPORTADOR', 'transp_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransportador.fdqryTB_TRANSPORTADOR), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
  try
    UClassTransportador.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransportador.fdqryTB_TRANSPORTADOR), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTransportador.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_TRANSPORTADOR', DMTransportador.fdqryTB_TRANSPORTADORTRANSP_ID.AsString, DMTransportador.fdtransTransportador);
    exit;
  end;

  if (pgcManutencao.ActivePage = tsObservacao) then
  begin
    dbmmoTRANSP_OBSERVACAO.SetFocus;
    Exit;
  end;

end;

end.
