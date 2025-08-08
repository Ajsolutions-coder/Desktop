unit UMovNFCe;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao,

  Data.DB,
  Vcl.StdCtrls,
  cxGridDBTableView,
  Vcl.Buttons, Vcl.ExtCtrls, ShellApi, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPSPrVwRibbon, dxPSPrVwAdv, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  System.ImageList, cxCheckBox, cxButtons, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxContainer, cxTextEdit, cxCurrencyEdit, cxDBEdit, cxLabel,
  cxDBLabel, UManFechamentoCaixaNFCe, System.UITypes, FireDAC.Stan.Param,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList;

type
  TFrmMovNFCe = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PEDIDO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DESTINATARIO: TcxGridDBColumn;
    btnNFe: TBitBtn;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    ilNotaFiscal: TImageList;
    cxgrdCadastroDBTableView1NF_VALOR_PRODUTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ENTRADA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SUBSERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DATA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_HORA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_CAMINHO_PDF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdCadastroDBTableView1NF_EMAIL_DEST: TcxGridDBColumn;
    btnEmail: TBitBtn;
    AtualizarStatus1: TMenuItem;
    btnConfiguracao: TBitBtn;
    grpStatusSefaz: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    grpTipoEmissao: TGroupBox;
    btnIncluirCliente: TSpeedButton;
    dbcbbEMPN_GERAL_FORMA_EMISSAO_NFCE: TJvDBComboBox;
    grpTroco: TGroupBox;
    tmr1: TTimer;
    cxdblbl1: TcxDBLabel;
    pnlDigitada: TPanel;
    img4: TImage;
    lblAberto: TLabel;
    pnlGerada: TPanel;
    Label6: TLabel;
    img6: TImage;
    pnlPendente: TPanel;
    Label1: TLabel;
    img2: TImage;
    pnlTransmitida: TPanel;
    Label4: TLabel;
    img5: TImage;
    pnlEmail: TPanel;
    Label2: TLabel;
    img3: TImage;
    pnlCancelada: TPanel;
    Label5: TLabel;
    img7: TImage;
    pnlDenegada: TPanel;
    Label3: TLabel;
    img1: TImage;
    mniN1: TMenuItem;
    mniCTRLRSangria1: TMenuItem;
    mniN2: TMenuItem;
    mniCTRLSSuprimento1: TMenuItem;
    gridItensDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn;
    mniN3: TMenuItem;
    mniCTRLPImprimirPromissria1: TMenuItem;
    mniCTRlFFechamentodeCaixa1: TMenuItem;
    gridItensDBTableView1NF_VENDEDOR: TcxGridDBColumn;
    gridItensDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    gridItensDBTableView1NF_FECHAMENTO_CAIXA: TcxGridDBColumn;
    pnlPendencia: TPanel;
    lblMsgPendencia: TLabel;
    tmrPendencia: TTimer;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnNFeClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure ImportarXML1Click(Sender: TObject);
    procedure AtualizarStatus1Click(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure tmr1Timer(Sender: TObject);
    procedure mniCTRLRSangria1Click(Sender: TObject);
    procedure mniCTRLSSuprimento1Click(Sender: TObject);
    procedure mniCTRLPImprimirPromissria1Click(Sender: TObject);
    procedure mniCTRlFFechamentodeCaixa1Click(Sender: TObject);
    procedure tmrPendenciaTimer(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioManutencaoNFCe();
    procedure AbrirManutencaoXML;
    procedure AbrirTelaSuprimentoSangria(pTipo: string);
    procedure GerarImpressaoPromissoria(pIdNFCe: Integer);
    procedure VerificaStatusSEFAZ();
    procedure HabilitaDesabilitaPendencias();

    function RetornaQtdeNFCeSelecionado(): Integer;



  public
    { Public declarations }
    procedure TransmitirNFCe();
    var
      vIdNFCe: Integer;
  end;

var
  FrmMovNFCe: TFrmMovNFCe;
  mensagem: string;
  vComponenteConfigurado, vStatusVerificado, vStatuServicoNFCe: Boolean;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassNotaFiscalEmitida,
  UClassGlobal, UManNFCeEmail,
  UManNotaFiscalImportarXML, UManNFCe, UCadECF, ULoadingNFe, UDMEmpresa, UClassEmpresa, UDMNFCe, UManNotaFiscalEmitida, UManNotaFiscalInutilizada, UFtrNFCe, UFrmNFCeSuprimentoSangria,
  UFrmNFCePesquisaCliente, UFrmNFCePesquisaProduto;

procedure TFrmMovNFCe.AbrirFormularioManutencao;
begin
  if (DMNFCe.fdqryLISTA_NOTA_NFCE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    if (vAcaoManutencao = 'I') then
    begin
      if (DMNFCe.fdqryTB_NFCeECF_TROCA_EMISSAO_AUTOMATICA.AsString = 'S') then
        VerificaStatusSEFAZ;
    end;

    ParametroAbertura.pString01 := 'NFCE';
    ParametroAbertura.pInteger01 := DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
    frmManNFCe := TfrmManNFCe.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManNFCe.ShowModal;
  finally
    frmManNFCe.Release;
  end;

  if ((vAcaoManutencao = 'I') or (vAcaoManutencao = 'A')) then
  begin
    if (UClassNotaFiscalEmitida.RetornarValorRecebidoNFCe(vIdNFCe) > 0) then
      TransmitirNFCe;

    if ((UClassNotaFiscalEmitida.RetornaStatusUltimaNFCe(vIdNFCe) = 'T') or
       (UClassNotaFiscalEmitida.RetornaTipoEmissaoUltimaNFCe(vIdNFCe) = '9'))
    then
    begin
      if (UClassNotaFiscalEmitida.VerificarSeNFCeTemPgto(vIdNFCe, 'PZ') > 0) then
      begin
        if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
          GerarImpressaoPromissoria(vIdNFCe);
      end;
    end;
  end;

  DMNFCe.fdqryLISTA_NOTA_NFCE.Refresh;
  cxgrdCadastro.SetFocus;

  //Habilita pendencias
  HabilitaDesabilitaPendencias;
end;

procedure TFrmMovNFCe.AbrirFormularioManutencaoNFCe;
begin
  if (DMNFCe.fdqryLISTA_NOTA_NFCE.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pString01 := 'NFCE';
    ParametroAbertura.pInteger01 := DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger;
    frmManNotaFiscalEmitida := TfrmManNotaFiscalEmitida.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManNotaFiscalEmitida.ShowModal;
  finally
    frmManNotaFiscalEmitida.Release;
  end;
  DMNFCe.fdqryLISTA_NOTA_NFCE.Refresh;
  cxgrdCadastro.SetFocus;
  //Habilita pendencias
  HabilitaDesabilitaPendencias;
end;

procedure TFrmMovNFCe.AbrirManutencaoXML;
begin
//  Application.CreateForm(TFrmManNotaFiscalImportarXML, FrmManNotaFiscalImportarXML);
//  try
//    FrmManNotaFiscalImportarXML.ShowModal;
//  finally
//    FreeAndNil(FrmManNotaFiscalImportarXML);
//    DMNotaFiscalEmitida.fdqryLISTA_NOTA_FISCAL.Refresh;
//  end;
end;

procedure TFrmMovNFCe.AbrirTelaSuprimentoSangria(pTipo: string);
var
  ParametroAberturaSupSan: TParametro;
begin
    //Abre tela para digitar o suprimento
  if (pTipo = 'S') then
    ParametroAberturaSupSan.pString01 := 'Suprimento'
  else
  if (pTipo = 'R') then
    ParametroAberturaSupSan.pString01 := 'Sangria';
  try
    FrmNFCeSuprimentoSangria := TFrmNFCeSuprimentoSangria.Create(Self, '', ParametroAberturaSupSan);
    if (FrmNFCeSuprimentoSangria.ShowModal = mrOk) then
    begin
      MessageDlg(ParametroAberturaSupSan.pString01 + ' emitido com sucesso.' , mtWarning, [mbOk], 0);
    end;
  finally
    FreeAndNil(FrmNFCeSuprimentoSangria);
  end;
end;

procedure TFrmMovNFCe.AtualizarStatus1Click(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.VerificarSelecaoNotasPendentesNFCe('STATUS');
    UClassNotaFiscalEmitida.AtualizasStatusTodasNFCe();
    MessageDlg('Status das NFC-e atualizado com sucesso!', mtInformation, [mbOk], 0);
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNFCe.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'T') then
      raise Exception.Create('Não é possível Alterar Nota Fiscal com Status TRANSMITIDA.');
    if (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Alterar Nota Fiscal com Status ENVIADA POR EMAIL.');
    if (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Nota Fiscal com Status CANCELADA.');
    if not(UClassNotaFiscalEmitida.VerificarAcertoEstoque(mensagem, DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger)) then
      if (MessageDlg(mensagem, mtConfirmation, mbYesNo, 0) = mrNo) then
         Exit;
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNFCe.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmCadECF, frmCadECF);
  try
    frmCadECF.ShowModal;
  finally
    FreeAndNil(frmCadECF);
    CarregarConfiguracaoNFCe;
  end;
end;

procedure TFrmMovNFCe.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.AlterarSelecaoNFCe('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNFCe.btnEmailClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManNFCeEmail, FrmManNFCeEmail);
  try
    FrmManNFCeEmail.ShowModal;
  finally
    FreeAndNil(FrmManNFCeEmail);
  end;
  //Habilita pendencias
  HabilitaDesabilitaPendencias;
end;

procedure TFrmMovNFCe.btnExcluirClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'T') then
      raise Exception.Create('Não é possível Excluir Nota Fiscal com Status TRANSMITIDA.');
    if (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Excluir Nota Fiscal com Status ENVIADA POR EMAIL.');
    if (DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Excluir Nota Fiscal com Status CANCELADA.');
    if not(DMNFCe.fdqryLISTA_NOTA_NFCENF_STATUS.AsString = 'D') then
      raise Exception.Create('Só é possível Excluir Nota Fiscal com Status DIGITADA.');

    try
      ParametroAbertura.pString01 := 'NFCE';
      ParametroAbertura.pString02 := 'ERRO NA DIGITACAO DA NFC-E';
      ParametroAbertura.pInteger02 := DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger;
      ParametroAbertura.pInteger03 := DMNFCe.fdqryLISTA_NOTA_NFCENF_NUMERO.AsInteger;

      FrmManNotaFiscalInutilizada := TFrmManNotaFiscalInutilizada.Create(Self, 'A', ParametroAbertura);
      FrmManNotaFiscalInutilizada.ShowModal
    finally
      ParametroAbertura.pString01 := EmptyStr;
      ParametroAbertura.pString02 := EmptyStr;
      ParametroAbertura.pInteger02 := 0;
      ParametroAbertura.pInteger03 := 0;
      FrmManNotaFiscalInutilizada.Release;
      DMNFCe.fdqryLISTA_NOTA_NFCE.Refresh;
      cxgrdCadastro.SetFocus;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNFCe.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrNFCe.ShowModal;
end;

procedure TFrmMovNFCe.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.ImprimirNFCeSelecionadas;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
  //Habilita pendencias
  HabilitaDesabilitaPendencias;
end;

procedure TFrmMovNFCe.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_NOTA_FISCAL', 'nf_empresa');
    AbrirFormularioManutencao;
    if (DMNFCe.fdqryLISTA_NOTA_NFCE.RecordCount > 0) then
      DMNFCe.fdqryLISTA_NOTA_NFCE.First;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNFCe.btnIncluirClienteClick(Sender: TObject);
var
  vHintNFe: THintWindow;
begin
  inherited;
  // CARREGAR PARÂMETROS DO SISTEMA
  vHintNFe := TGlobal.GetInstance.MensagemAviso('ATUALIZANDO PARAMETROS DO SISTEMA...', 1000);
  try
    if (DMEmpresa.fdqryTB_EMP_CONF_NFE.State in [dsEdit, dsInsert]) then
      DMEmpresa.fdqryTB_EMP_CONF_NFE.Post;
    TGlobal.GetInstance.CarregarParametrosSistema(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.UsuId);
    vComponenteConfigurado := False;
    btnStatusClick(Self);
  finally
    FreeAndNil(vHintNFe);
  end;
end;

procedure TFrmMovNFCe.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.AlterarSelecaoNFCe('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovNFCe.btnNFeClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'NFE';
  AbrirFormularioManutencaoNFCe;
end;

procedure TFrmMovNFCe.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    //Tela de Aguarde
    if (FrmLoadingNFe = nil) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Verificando disponibilidade da SEFAZ', '')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Verificando disponibilidade da SEFAZ');

    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      Sleep(4000);
      lblStatus.Caption := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo, True));
    finally
      vStatusVerificado := True;
      vStatuServicoNFCe := True;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      vStatuServicoNFCe := False;
      lblStatus.Caption := 'INATIVO OU INOPERANTE';
      //MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovNFCe.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovNFCe.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  DesmarcarTodosNotasFiscaisNFCe(DMNFCe.fdtrnsNFCe);
  UClassNotaFiscalEmitida.FecharQueryListaNFCe();
  DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Text := SqlPadrao;
  //FreeAndNil(FrmFtrNotaFiscalEmitida);
  FrmMovNFCe.Release;
  FrmMovNFCe := nil;
end;

procedure TFrmMovNFCe.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Shift = [ssCtrl]) and (Key = Ord('R'))) then
  begin
    mniCTRLRSangria1Click(Self);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('S'))) then
  begin
    mniCTRLSSuprimento1Click(Self);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('F'))) then
  begin
    mniCTRlFFechamentodeCaixa1Click(Sender);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = VK_F9)) then
  begin
    mniCTRLPImprimirPromissria1Click(Self);
    Exit;
  end;
  if (key = vk_F9) then
  begin
    btnNFe.Click;
  end;
end;

procedure TFrmMovNFCe.FormResize(Sender: TObject);
var
  vTmBotao, vTmLegenda: Integer;
begin
  inherited;
  //Self.WindowState    := wsMaximized;
  //Botoes
  vTmBotao            := Trunc((pnlControles.Width - 25) / 10);
  btnFiltrar.Width    := vTmBotao;
  btnVisualizar.Width := vTmBotao;
  btnIncluir.Width    := vTmBotao;
  btnAlterar.Width    := vTmBotao;
  btnExcluir.Width    := vTmBotao;
  btnNFe.Width        := vTmBotao;
  btnEmail.Width      := vTmBotao;
  btnImprimir.Width   := vTmBotao;
  btnOpcoes.Width     := vTmBotao;
  btnSair.Width       := vTmBotao;

  //Legendas
  vTmLegenda           := Trunc(grpLegenda.Width / 7);
  pnlDigitada.Width    := vTmLegenda;
  pnlGerada.Width      := vTmLegenda;
  pnlPendente.Width    := vTmLegenda;
  pnlTransmitida.Width := vTmLegenda;
  pnlEmail.Width       := vTmLegenda;
  pnlCancelada.Width   := vTmLegenda;
  pnlDenegada.Width    := vTmLegenda;
end;

procedure TFrmMovNFCe.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_NFCe';

  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;

  inherited;

  Self.Height := 675;
  Self.Width := 1120;

  // Guarda Sql Query
  SqlPadrao := DMNFCe.fdqryLISTA_NOTA_NFCE.SQL.Text;

  //Carrega Configuração do NFC-e
  UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;

  // Criar tela de filtro
  Application.CreateForm(TFrmFtrNFCe, FrmFtrNFCe);
  // Abrir a Query que apresenta os dados no GRID
  UClassNotaFiscalEmitida.FecharQueryListaNFCe;
  UClassNotaFiscalEmitida.AbrirQueryListaNFCe((DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger));
  cxgrdcadastro.SetFocus;

  vComponenteConfigurado := False;

  tmr1.Enabled := True;

  //Habilita pendencias
  HabilitaDesabilitaPendencias;
end;

procedure TFrmMovNFCe.GerarImpressaoPromissoria(pIdNFCe: Integer);
var
  i: Integer;
begin
  try
    // Abrir Query promissorias do orcamento
    if FileExists(DMNFCe.fdqryTB_NFCeECF_ARQUIVO_PROMISSORIA.AsString) then
    begin
      i := 1;
      DMNFCe.fdqryIMP_NFCe.Close;
      DMNFCe.fdqryIMP_NFCe.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      DMNFCe.fdqryIMP_NFCe.ParamByName('nf_id').AsInteger := pIdNFCe;
      DMNFCe.fdqryIMP_NFCe.Open();

      UClassNotaFiscalEmitida.AbrirQueryImpressaoPromissorias(pIdNFCe);

      if (DMNFCe.fdqryTB_NFCeECF_TIPO_PROMISSORIA.AsString = 'S') then
      begin
        // Abrir o arquivo para impressão
        DMNFCe.frxPromissorias.Clear;
        DMNFCe.frxPromissorias.LoadFromFile(DMNFCe.fdqryTB_NFCeECF_ARQUIVO_PROMISSORIA.AsString);
        DMNFCe.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);

        // Mostrar opção para escolher a impressora
        if (DMNFCe.fdqryTB_NFCeECF_ORCAMENTO_MOSTRAR_IMP.AsString = 'N') then
          DMNFCe.frxPromissorias.PrintOptions.ShowDialog := False
        else
          DMNFCe.frxPromissorias.PrintOptions.ShowDialog := True;

        // Mostrar Preview
        if (DMNFCe.fdqryTB_NFCeECF_ORCAMENTO_MOSTRAR_PREVIEW.AsString = 'N') then
        begin
          DMNFCe.frxPromissorias.PrepareReport();
            for i := 1 to DMNFCe.fdqryTB_NFCeECF_QTDE_VIAS_PRAZO.AsInteger do
            begin
              DMNFCe.frxPromissorias.Print;
            end;
        end
        else
          DMNFCe.frxPromissorias.ShowReport();
      end
      else
      begin
        if (DMNFCe.fdqryIMP_PROMISSORIAS.RecordCount > 0) then
        begin

          DMNFCe.fdqryIMP_PROMISSORIAS.First;
          while not(DMNFCe.fdqryIMP_PROMISSORIAS.Eof) do
          begin
            UClassNotaFiscalEmitida.AbrirQueryImpressaoPromissoriasNFCe(pIdNFCe,
                                                                        DMNFCe.fdqryIMP_PROMISSORIASREC_DOCUMENTO.AsString);

            // Abrir o arquivo para impressão
            DMNFCe.frxPromissorias.Clear;
            DMNFCe.frxPromissorias.LoadFromFile(DMNFCe.fdqryTB_NFCeECF_ARQUIVO_PROMISSORIA.AsString);
            DMNFCe.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);

            // Mostrar opção para escolher a impressora
            if (DMNFCe.fdqryTB_NFCeECF_ORCAMENTO_MOSTRAR_IMP.AsString = 'N') then
              DMNFCe.frxPromissorias.PrintOptions.ShowDialog := False
            else
              DMNFCe.frxPromissorias.PrintOptions.ShowDialog := True;

            // Mostrar Preview
            if (DMNFCe.fdqryTB_NFCeECF_ORCAMENTO_MOSTRAR_PREVIEW.AsString = 'N') then
            begin
              DMNFCe.frxPromissorias.PrepareReport();
              DMNFCe.frxPromissorias.Print;
            end
            else
              DMNFCe.frxPromissorias.ShowReport();

            DMNFCe.fdqryIMP_PROMISSORIAS.Next;
          end;
        end;
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovNFCe.HabilitaDesabilitaPendencias;
var
  vTotPen: Integer;
begin
  vTotPen := 0;
  if (DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger > 0) then
  begin
    vTotPen := UClassNotaFiscalEmitida.VerificarNFCePendentes(DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger);
    if (vTotPen > 0) then
    begin
      lblMsgPendencia.Caption := 'Existe(m) ' +
                                 FormatFloat('###00', vTotPen) +
                                 ' NFC-e pendente(s) de transmissão.';
      tmrPendencia.Enabled := True;
      pnlPendencia.Visible := True;
      lblMsgPendencia.Left := -(lblMsgPendencia.Width);
    end
    else
    begin
      tmrPendencia.Enabled := False;
      pnlPendencia.Visible := False;
    end;
  end;
end;

procedure TFrmMovNFCe.ImportarXML1Click(Sender: TObject);
begin
  inherited;
  AbrirManutencaoXML;
end;

procedure TFrmMovNFCe.mniCTRlFFechamentodeCaixa1Click(Sender: TObject);
var
  vParametroFechamento: TParametro;
begin
  inherited;
  try
    vParametroFechamento.pInteger01 := 0;
    vParametroFechamento.pInteger02 := DMNFCe.fdqryTB_NFCeECF_ID.AsInteger;
    vParametroFechamento.pString01 := 'F';

    vParametroFechamento.pString02 := DMNFCe.fdqryTB_NFCeECF_FC_CX_IMPORTADO.AsString;
    vParametroFechamento.pInteger03 := DMNFCe.fdqryTB_NFCeECF_CAIXA.AsInteger;

    FrmManFechamentoCaixaNFCe := TFrmManFechamentoCaixaNFCe.Create(Self, 'I', vParametroFechamento);
    FrmManFechamentoCaixaNFCe.vDelivery := False;
    FrmManFechamentoCaixaNFCe.ShowModal;
  finally
    FrmManFechamentoCaixaNFCe.Release;
  end;
  DMNFCe.fdqryLISTA_NOTA_NFCE.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovNFCe.mniCTRLPImprimirPromissria1Click(Sender: TObject);
begin
  inherited;
  if (UClassNotaFiscalEmitida.VerificarSeNFCeTemPgto(DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger, 'PZ') > 0) then
    GerarImpressaoPromissoria(DMNFCe.fdqryLISTA_NOTA_NFCENF_ID.AsInteger);
end;

procedure TFrmMovNFCe.mniCTRLRSangria1Click(Sender: TObject);
begin
  inherited;
  if (UClassNotaFiscalEmitida.VerificarPermissaoNFCe('Sangria')) then
    AbrirTelaSuprimentoSangria('R');
end;

procedure TFrmMovNFCe.mniCTRLSSuprimento1Click(Sender: TObject);
begin
  inherited;
  if (UClassNotaFiscalEmitida.VerificarPermissaoNFCe('Suprimento')) then
    AbrirTelaSuprimentoSangria('S');
end;

function TFrmMovNFCe.RetornaQtdeNFCeSelecionado: Integer;
begin

end;

procedure TFrmMovNFCe.tmr1Timer(Sender: TObject);
var
  pAberturaEmpresa: TParametro;
begin
  inherited;
  if (tmr1.Enabled = True) then
  begin
    tmr1.Enabled := False;

    FrmMovNFCe.WindowState := wsMaximized;
    FrmMovNFCe.Refresh;

    if (TGlobal.GetInstance.EmpNFCeSerie > 0) then
    begin
      grpStatusSefaz.Visible := True;
      grpTipoEmissao.Visible := True;
      btnNFe.Visible := True;
      btnStatusClick(Self); //Verifico disponibilidade do sefaz

      //Abir configuração empresa
      pAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
      UClassEmpresa.AbrirQueryConfNFe(pAberturaEmpresa);
    end
    else
    begin
      grpStatusSefaz.Visible := False;
      grpTipoEmissao.Visible := False;
      btnNFe.Visible := False;
    end;
  end;
end;

procedure TFrmMovNFCe.tmrPendenciaTimer(Sender: TObject);
begin
  inherited;
  if lblMsgPendencia.Left = pnlPendencia.Width then
    lblMsgPendencia.Left := -(lblMsgPendencia.Width)
  else
    lblMsgPendencia.Left := lblMsgPendencia.Left + 1;
end;

procedure TFrmMovNFCe.TransmitirNFCe;
var
  vAberturaNF: TParametro;
begin
  try
    vAberturaNF.pInteger01 := vIdNFCe;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', vAberturaNF);
    UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNF);
    FrmManNotaFiscalEmitida.btnGerarClick(nil);
  finally
    FrmManNotaFiscalEmitida.Release;
    if not(FrmLoadingNFe = nil) then
      FrmLoadingNFe.Close;
    FreeAndNil(FrmLoadingNFe);
  end;
end;

procedure TFrmMovNFCe.VerificaStatusSEFAZ;
begin
  try
    try
      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo, True));

      if (dbcbbEMPN_GERAL_FORMA_EMISSAO_NFCE.ItemIndex = 1) then
      begin
        dbcbbEMPN_GERAL_FORMA_EMISSAO_NFCE.ItemIndex := 0;

        UClassNotaFiscalEmitida.AlteraTipoEmissaoNFCe(1);

        TGlobal.GetInstance.CarregarParametrosSistema(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.UsuId);
      end;

      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');

    finally
      vStatusVerificado := True;
      vStatuServicoNFCe := True;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      vStatuServicoNFCe := False;
      lblStatus.Caption := 'INATIVO OU INOPERANTE';

      if not(dbcbbEMPN_GERAL_FORMA_EMISSAO_NFCE.ItemIndex = 1) then
      begin
        dbcbbEMPN_GERAL_FORMA_EMISSAO_NFCE.ItemIndex := 1;

        UClassNotaFiscalEmitida.AlteraTipoEmissaoNFCe(9);

        TGlobal.GetInstance.CarregarParametrosSistema(TGlobal.GetInstance.EmpId, TGlobal.GetInstance.UsuId);

        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE('NFCE');
      end;
    end;
  end;
end;

end.












