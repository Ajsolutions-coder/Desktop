unit UManSoftHouse;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, dxGDIPlusClasses,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, JvBaseEdits, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, System.IniFiles,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray;

type
  TfrmManSoftHouse = class(TFrmManPadrao)
    grpECF: TGroupBox;
    lblCodigo: TLabel;
    lblDescricao: TLabel;
    dbedtSFT_ID: TcxDBTextEdit;
    dbedtSFT_RAZAO_SOCIAL: TcxDBTextEdit;
    Label1: TLabel;
    dbedtSFT_CONTATO: TcxDBTextEdit;
    Label2: TLabel;
    dbedtSFT_CNPJ: TcxDBTextEdit;
    Label3: TLabel;
    dbedtSFT_IE: TcxDBTextEdit;
    Label4: TLabel;
    dbedtSFT_IM: TcxDBTextEdit;
    Label5: TLabel;
    dbedtSFT_ENDERECO: TcxDBTextEdit;
    Label6: TLabel;
    dbedtSFT_NUMERO: TcxDBTextEdit;
    dbedtSFT_COMPLEMENTO: TcxDBTextEdit;
    Label7: TLabel;
    dbedtSFT_BAIRRO: TcxDBTextEdit;
    Label8: TLabel;
    Label11: TLabel;
    cbbSFT_CIDADE: TcxDBLookupComboBox;
    lbUF: TLabel;
    Label18: TLabel;
    dbedtCLI_CEP: TcxDBTextEdit;
    Label12: TLabel;
    Label19: TLabel;
    lbCodMunicipio: TLabel;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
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
    grpPAFECF: TGroupBox;
    Label9: TLabel;
    dbedtSFT_PAF_NOME: TcxDBTextEdit;
    Label10: TLabel;
    dbedtSFT_PAF_NOME_EXE: TcxDBTextEdit;
    Label13: TLabel;
    dbedtSFT_PAF_VERSAO_EXE: TcxDBTextEdit;
    Label14: TLabel;
    dbedtSFT_PAF_VERSAO_ER: TcxDBTextEdit;
    dbedtSFT_PAF_NUMERO_LAUDO: TcxDBTextEdit;
    Label15: TLabel;
    dbedtSFT_PAF_MD5: TcxDBTextEdit;
    Label16: TLabel;
    dbedtSFT_PAF_LINGUAGEM: TcxDBTextEdit;
    Label17: TLabel;
    dbedtSFT_PAF_SO: TcxDBTextEdit;
    Label20: TLabel;
    dbedtSFT_PAF_BANCO_DADOS: TcxDBTextEdit;
    Label21: TLabel;
    dbedtSFT_EMAIL: TcxDBTextEdit;
    Label22: TLabel;
    dbedtSFT_TELEFONE: TcxDBTextEdit;
    Label23: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbbSFT_CIDADEExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade;
    procedure GravarIni;
  public
    { Public declarations }
  end;

var
  frmManSoftHouse: TfrmManSoftHouse;

implementation

{$R *.dfm}

uses UDMSoftHouse, UClassSoftHouse, UDMCidade, UClassAuditoria, UDMAuditoria,
  UClassGlobal, UClassCidade;

{ TfrmManSoftHouse }

procedure TfrmManSoftHouse.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //Abrir Query Cidade
  UClassCidade.AbrirQueryLista;
  CarregarDadosCidade();

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TfrmManSoftHouse.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Soft House?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSoftHouse.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSoftHouse.fdqryTB_SOFTHOUSE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSoftHouse.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Soft House?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSoftHouse.FinalizarCadastro('CON', Acao);
    //Gravo o ini
    GravarIni;
    //Fecho o formulario
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSoftHouse.fdqryTB_SOFTHOUSE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSoftHouse.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMSoftHouse.fdqryTB_SOFTHOUSESFT_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMSoftHouse.fdqryTB_SOFTHOUSESFT_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMSoftHouse.fdqryTB_SOFTHOUSESFT_CEP.AsString = EmptyStr)then
      DMSoftHouse.fdqryTB_SOFTHOUSESFT_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMSoftHouse.fdqryTB_SOFTHOUSESFT_CIDADE.Clear;
      cbbSFT_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TfrmManSoftHouse.cbbSFT_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSoftHouse.fdqryTB_SOFTHOUSE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSoftHouse.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  //Fechar Query Cidade
  UClassCidade.FecharQueryLista;
end;

procedure TfrmManSoftHouse.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSoftHouse.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtSFT_RAZAO_SOCIAL.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSoftHouse.fdqryTB_SOFTHOUSE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;


procedure TfrmManSoftHouse.GravarIni;
  Var ArqINI : String ;
      INI : TIniFile ;
begin
  ArqINI := ChangeFileExt(Application.ExeName, 'PDV.ini' ) ;

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteBool('RFD','GerarRFD', True);
     INI.WriteString('RFD','DirRFD', ExtractFilePath(Application.ExeName));
     INI.WriteString('RFD','SH_RazaoSocial', DMSoftHouse.fdqryTB_SOFTHOUSESFT_RAZAO_SOCIAL.AsString);
     INI.WriteString('RFD','SH_CNPJ', DMSoftHouse.fdqryTB_SOFTHOUSESFT_CNPJ.AsString);
     INI.WriteString('RFD','SH_IE', DMSoftHouse.fdqryTB_SOFTHOUSESFT_IE.AsString);
     INI.WriteString('RFD','SH_IM', DMSoftHouse.fdqryTB_SOFTHOUSESFT_IM.AsString);
     INI.WriteString('RFD','SH_Aplicativo', DMSoftHouse.fdqryTB_SOFTHOUSESFT_PAF_NOME.AsString);
     INI.WriteString('RFD','SH_NumeroAplicativo', '01');
     INI.WriteString('RFD','SH_VersaoAplicativo', DMSoftHouse.fdqryTB_SOFTHOUSESFT_PAF_VERSAO_EXE.AsString);
     INI.WriteString('RFD','SH_Linha1', '');
     INI.WriteString('RFD','SH_Linha2', '');
  finally
     INI.Free ;
  end ;
end;

end.
