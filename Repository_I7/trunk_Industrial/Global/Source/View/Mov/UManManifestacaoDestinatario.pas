unit UManManifestacaoDestinatario;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, ACBrNFe, Vcl.StdCtrls,
  Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls,

  Data.DB, cxGridLevel,
  cxGridDBTableView,
  cxGrid, cxTextEdit, JvCombobox,
  JvToolEdit, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  cxDBData, cxImageComboBox, cxContainer, Vcl.ImgList, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, Vcl.Mask, JvExMask,
  JvExStdCtrls, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, System.ImageList;

type
  TFrmManManifestacaoDestinatario = class(TFrmManPadrao)
    pnlFiltros: TPanel;
    cxgrdManifDest: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw1NFD_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_IE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_TIPO_NF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_VALOR: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_DIG_VAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_DH_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_SITUACAO_NF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_CONFIRMACAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_ULTIMO_NSU: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_DH_RESPOSTA: TcxGridDBColumn;
    pnlDadosNFe: TPanel;
    lbl1: TLabel;
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnConfNFe: TBitBtn;
    edtAmbiente: TcxTextEdit;
    pnlNFeCabecalho: TPanel;
    btnManifestar: TBitBtn;
    grp2: TGroupBox;
    btnPesquisarNotas: TBitBtn;
    btnDownloadXML: TBitBtn;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    lbl2: TLabel;
    lblAberto: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    lbl6: TLabel;
    img2: TImage;
    ilManifestacao: TImageList;
    cxgrdbclmncxgrdbtblvw1NFD_PROTOCOLO_CONFIRMACAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_COD_RETORNO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_MSG_RETORNO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_DH_CONFIRMACAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFD_NSU: TcxGridDBColumn;
    lbl7: TLabel;
    cbbManifestacao: TJvComboBox;
    lbl5: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    lbl8: TLabel;
    lbl9: TLabel;
    cbbSituacao: TJvComboBox;
    lbl10: TLabel;
    cbbTipoNF: TJvComboBox;
    btnFiltrar: TBitBtn;
    btnLancarNota: TBitBtn;
    cxgrdbclmncxgrdbtblvw1NUMERO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1MODELO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1SERIE: TcxGridDBColumn;
    btnStatus: TBitBtn;
    procedure btnPesquisarNotasClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFecharClick(Sender: TObject);
    procedure btnManifestarClick(Sender: TObject);
    procedure btnDownloadXMLClick(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfNFeClick(Sender: TObject);
    procedure btnLancarNotaClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure AbrirFormularioManutencaoNFeRecebida(pChave: string);
  public
    { Public declarations }
  end;

var
  FrmManManifestacaoDestinatario: TFrmManManifestacaoDestinatario;
  ok: Boolean;
  vComponenteConfigurado, vStatusVerificado: Boolean;
  vManifestacao, vSituacao, vTipoNF: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UDMManifestacaoDestinario, UClassManifestacaoDestinatario,
  UManManifestacaoDestinatarioConfirmacao, ULoadingNFe,
  UManManifestacaoDestinatarioConsNFe, UManEmpresa, UManNotaFiscalRecebida, UDMNotaFiscalEmitida;   //  ,  UManEmpresa;

procedure TFrmManManifestacaoDestinatario.btnManifestarClick(
  Sender: TObject);
begin
  inherited;
  if (DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.RecordCount = 0) then
    Exit;
  try
    Application.CreateForm(TFrmManManifestacaoDestinatarioConfirmacao, FrmManManifestacaoDestinatarioConfirmacao);
    FrmManManifestacaoDestinatarioConfirmacao.ShowModal;
  finally
    FreeAndNil(FrmManManifestacaoDestinatarioConfirmacao);
  end;
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Refresh;
end;

procedure TFrmManManifestacaoDestinatario.AbrirFormularioManutencaoNFeRecebida(pChave: string);
begin
  try
    ParametroAbertura.pInteger01 := 0;
    ParametroAbertura.pString01 := pChave;
    FrmManNotaFiscalRecebida := TFrmManNotaFiscalRecebida.Create(Self, 'I', ParametroAbertura);
    FrmManNotaFiscalRecebida.ShowModal;
  finally
    FrmManNotaFiscalRecebida.Release;    
    ParametroAbertura.pString01 := EmptyStr;
  end;                               
end;

procedure TFrmManManifestacaoDestinatario.btnConfNFeClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  vAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vAberturaEmpresa);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
  end;
  vComponenteConfigurado := False;
  if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
    edtAmbiente.Text := 'PRODUÇÃO'
  else
  if (TGlobal.GetInstance.EmpnWsAmbiente = 2) then
    edtAmbiente.Text := 'HOMOLOGAÇÃO';
end;

procedure TFrmManManifestacaoDestinatario.btnDownloadXMLClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsInteger > 0) then
      raise Exception.Create('Não é possível fazer Download de NF-e sem Manifestação - VERIFIQUE');

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Download XML', '')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Download XML');

    try
      UClassManifestacaoDestinatario.PesquisarNotasDestinadasDist(mensagem, '3', '',
                                                                  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO.AsString);
      MessageDlg(mensagem, mtInformation, [mbYes], 0)
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestacaoDestinatario.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManManifestacaoDestinatario.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    if (edtDataFinal.Date < edtDataInicial.Date) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    PreencherFiltros;
    UClassManifestacaoDestinatario.AbrirQuery(vManifestacao,
                                              vSituacao,
                                              vTipoNF,
                                              vDataInicial,
                                              vDataFinal);
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManManifestacaoDestinatario.btnLancarNotaClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO.AsInteger > 0) then
      raise Exception.Create('Não é possível Lançar NF-e sem Manifestação - VERIFIQUE');

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Download XML', '')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Download XML');

    try
      UClassManifestacaoDestinatario.PesquisarNotasDestinadasDist(mensagem, '3', '',
                                                                  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO.AsString);
      //MessageDlg(mensagem, mtInformation, [mbYes], 0)
    finally
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;

    AbrirFormularioManutencaoNFeRecebida(DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO.AsString);

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestacaoDestinatario.btnPesquisarNotasClick(
  Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManManifestacaoDestinatarioConsNFe, FrmManManifestacaoDestinatarioConsNFe);
    FrmManManifestacaoDestinatarioConsNFe.ShowModal;
  finally
    FreeAndNil(FrmManManifestacaoDestinatarioConsNFe);
  end;
  DMManifestacaoDestinatario.fdqryLISTA_NOTA_DESTINADA.Refresh;
end;

procedure TFrmManManifestacaoDestinatario.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestacaoDestinatario.ConfigurarComponenteNFE;
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      imgVerde.Visible := UClassManifestacaoDestinatario.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo);
    finally
      vStatusVerificado := True;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      lblStatus.Caption := 'INATIVO OU INOPERANTE';
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
  btnPesquisarNotas.Enabled := (vComponenteConfigurado and imgVerde.Visible);
  btnManifestar.Enabled := (vComponenteConfigurado and imgVerde.Visible);
  btnDownloadXML.Enabled := (vComponenteConfigurado and imgVerde.Visible);
end;

procedure TFrmManManifestacaoDestinatario.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassManifestacaoDestinatario.FecharQuery;
end;

procedure TFrmManManifestacaoDestinatario.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F12) and (btnManifestar.Enabled) then
    btnManifestarClick(Sender)
  else
  if (Key = VK_F1) and (btnFiltrar.Enabled) then
    btnFiltrarClick(Sender)
  else
  if (Key = VK_F2) and (btnPesquisarNotas.Enabled) then
    btnPesquisarNotasClick(Sender)
  else
  if (Key = VK_F3) and (btnDownloadXML.Enabled) then
    btnDownloadXMLClick(Sender)
  else
  if (Key = VK_F4) and (btnLancarNota.Enabled) then
    btnLancarNotaClick(Sender);
end;

procedure TFrmManManifestacaoDestinatario.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Visible := False;
  btnCancelar.Visible  := False;
  btnFechar.Visible    := True;

  vComponenteConfigurado := False;
  vStatusVerificado := False;
  pgcManutencao.ActivePage := tsDadosPrincipais;

  if (TGlobal.GetInstance.EmpnWsAmbiente = 1) then
    edtAmbiente.Text := 'PRODUÇÃO'
  else
  if (TGlobal.GetInstance.EmpnWsAmbiente = 2) then
    edtAmbiente.Text := 'HOMOLOGAÇÃO';
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestacaoDestinatario.ConfigurarComponenteNFE;

    if (not(vStatusVerificado)) then
      btnStatusClick(self);

    PreencherFiltros;
    // Abrir Query de Notas Destinadas
    UClassManifestacaoDestinatario.AbrirQuery(vManifestacao, vSituacao, vTipoNF, vDataInicial, vDataFinal);;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestacaoDestinatario.PreencherFiltros;
begin
  case cbbManifestacao.ItemIndex of
    0: vManifestacao := EmptyStr;
    1: vManifestacao := '0';
    2: vManifestacao := '4';
    3: vManifestacao := '1';
    4: vManifestacao := '2';
    5: vManifestacao := '3';
  end;

  case cbbSituacao.ItemIndex of
    0: vSituacao := EmptyStr;
    1: vSituacao := '1';
    2: vSituacao := '2';
    3: vSituacao := '3';
  end;

  case cbbTipoNF.ItemIndex of
    0: vTipoNF := EmptyStr;
    1: vTipoNF := '0';
    2: vTipoNF := '1';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

end.
