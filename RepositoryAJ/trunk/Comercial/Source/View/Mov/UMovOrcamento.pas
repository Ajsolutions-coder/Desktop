unit UMovOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses,
  cxContainer, cxTextEdit, cxCurrencyEdit, cxDBEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxExtEditorProducers, dxPScxEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList,
  system.IniFiles, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  cxButtons, IdUDPServer, IdGlobal, IdSocketHandle, IdBaseComponent,
  IdComponent, IdUDPBase, System.StrUtils, UClassGlobal, System.DateUtils,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxCheckBox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, Vcl.ComCtrls,
  UClassFechamentoCaixa, UDMFechamentoCaixa, Vcl.OleCtrls, SHDocVw, UCadPadrao, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxMaskEdit, cxDropDownEdit, UMovPadrao,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar, cxLabel,
  cxDBLabel, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls;

type
  TFrmMovOrcamento = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    grpTroco: TGroupBox;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DESCONTO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ACRESCIMO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_PERC_COMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_TIPO_MOVIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_NF: TcxGridDBColumn;
    N1: TMenuItem;
    FechamentodeCaixa1: TMenuItem;
    CTRLRSangria1: TMenuItem;
    CTRLSSuprimento1: TMenuItem;
    cxgrdCadastroDBTableView1ORC_COMANDA: TcxGridDBColumn;
    PromissriaMatricial1: TMenuItem;
    PromissriaConfigurada1: TMenuItem;
    CTRlAAlterarStatusDelivery1: TMenuItem;
    cxgrdCadastroDBTableView1ORC_STATUS_DELIVERY: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_TIPO_ENTREGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    N2: TMenuItem;
    F9NFCe1: TMenuItem;
    CTRLIInutilizarNFCe1: TMenuItem;
    F12Exportar1: TMenuItem;
    cxgrdCadastroDBTableView1NFE_FORMA_DESC_EMISSAO: TcxGridDBColumn;
    tmrContinuo: TTimer;
    CTRLNFechamentodeCaixaNFCe1: TMenuItem;
    CTRLF10ExcluirVendasporPerodo1: TMenuItem;
    PromissoriaPrVenda1: TMenuItem;
    cxgrdCadastroDBTableView1ORC_SELECIONAR_NFCE: TcxGridDBColumn;
    mniAtualizarNFCeverso801: TMenuItem;
    mniN4: TMenuItem;
    gridItensDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    gridItensDBTableView1CadastroDBTableView2ORCP_PARCELA: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView2ORCP_VALOR: TcxGridDBColumn;
    gridItensDBTableView1CadastroDBTableView2ORCP_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn;
    mniCTRLAInutilizarNFCeAutomtico1: TMenuItem;
    gridItensDBTableView1NF_DATA_SAIDA: TcxGridDBColumn;
    gridItensDBTableView1NF_HORA_SAIDA: TcxGridDBColumn;
    gridItensDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    gridItensDBTableView1ORC_USU_CANCELOU: TcxGridDBColumn;
    gridItensDBTableView1ORC_USU_DT_CANCELADO: TcxGridDBColumn;
    pnlPendencia: TPanel;
    lblMsgPendencia: TLabel;
    tmrPendencia: TTimer;
    tmrAtualizar: TTimer;
    statPrincipal: TStatusBar;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbtblvwCadastroDBTableView3: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView3ORCP_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3ORCP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnORC_LISTA_PGTO: TcxGridDBColumn;
    cxgrdbclmnORC_DEVOLVIDO: TcxGridDBColumn;
    mniCTRLXIniciaroCaixa1: TMenuItem;
    cxgrdbclmnCLI_TELEFONE: TcxGridDBColumn;
    btnConsultarPreco: TcxButton;
    grpNumPreVenda: TGroupBox;
    edtNumeroVenda: TJvCalcEdit;
    grpTipoEmissao: TGroupBox;
    btnAlterarEmissao: TSpeedButton;
    dbcbbEMPN_GERAL_FORMA_EMISSAO_NFCE: TJvDBComboBox;
    btnNFe: TcxButton;
    GroupBox2: TGroupBox;
    chkSelecionarXml: TcxCheckBox;
    dblblORC_VALOR_TROCO: TcxDBLabel;
    grpStatusSefaz: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    tmrAbertura: TTimer;
    procedure btnIncluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnConsultarPrecoClick(Sender: TObject);
    procedure FechamentodeCaixa1Click(Sender: TObject);
    procedure CTRLRSangria1Click(Sender: TObject);
    procedure CTRLSSuprimento1Click(Sender: TObject);
    procedure CTRLMMapadeMesas1Click(Sender: TObject);
    procedure CTRLTBalcoTouch1Click(Sender: TObject);
    procedure PromissriaMatricial1Click(Sender: TObject);
    procedure PromissriaConfigurada1Click(Sender: TObject);
    procedure btnStatusDeliveryClick(Sender: TObject);
    procedure F12Exportar1Click(Sender: TObject);
    procedure CTRLIInutilizarNFCe1Click(Sender: TObject);
    procedure F9NFCe1Click(Sender: TObject);
    procedure btnNFeClick(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnAlterarEmissaoClick(Sender: TObject);
    procedure tmrContinuoTimer(Sender: TObject);
    procedure CTRLNFechamentodeCaixaNFCe1Click(Sender: TObject);
    procedure CTRLF10ExcluirVendasporPerodo1Click(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure PromissoriaPrVenda1Click(Sender: TObject);
    procedure cxgrdCadastroDBTableView1ORC_SELECIONAR_NFCEPropertiesChange(
      Sender: TObject);
    procedure mniAtualizarNFCeverso801Click(Sender: TObject);
    procedure mniCTRLAInutilizarNFCeAutomtico1Click(Sender: TObject);
    procedure edtNumeroVendaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tmrPendenciaTimer(Sender: TObject);
    procedure tmrAtualizarTimer(Sender: TObject);
    procedure pmOpcoesPopup(Sender: TObject);
    procedure mniCTRLXIniciaroCaixa1Click(Sender: TObject);
    procedure mniF7LimparFiltro1Click(Sender: TObject);
    procedure btnLimparFiltroClick(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure chkSelecionarXmlPropertiesEditValueChanged(Sender: TObject);
    procedure tmrAberturaTimer(Sender: TObject);
    procedure FormResize(Sender: TObject);

  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioManutencaoNFCe();
    procedure AbrirFormularioManutencaoStatus();
    procedure EmitirSuprimentoSangria(pTipo: string);
    procedure AbrirTelaMesa();
    procedure HabilitarBotoesOrcamento();
    procedure SelecionarProdutos();
    function SelecionarProdutosNFCe(): Boolean;
    procedure InutilizarNFCe();
    procedure TransmitirNFCe(pIdOrcamento, pNFCe: Integer; pLote: string; pAcaoNota: string = 'I');
    procedure AbrirFormularioNota();
    procedure EnviarLoteNFCe();
    procedure ImprimirLoteNFCe();
    procedure GerarImpressaoPromissoria(pIdNFCe: Integer);
    procedure TransmitirNotaFiscalLote(pLote: string = '');
    procedure TransmitirLote();
    procedure VerificaStatusSEFAZ();

    procedure HabilitaDesabilitaPendencias();
    procedure ZerarTempo();

    //Caixa
    procedure VerificaCxInicioDia(pVerifica: Boolean; vMostaCxIni: Boolean = False);
    procedure HabilitarBotoesCaixa();

  public
    { Public declarations }
    vAbrirVenda, vStatuServicoNFCe: Boolean;
    vIdOrigemNFCe, vIdNFCe, vSerieNFCe, vCodNFCe, vQtdeViasPrazoNFCe: Integer;

  end;

var
  FrmMovOrcamento: TFrmMovOrcamento;
  vTotEscape: Integer;
  vTransmitindo: Boolean;
  vTimePreparacao: TDateTime;
  vDiaIniciadoCx: TIniciarDiaCx;
  vCxAberto: Boolean;
  PermissaoInut: TPermissao;
  Permissao: TPermissao;
  vTirarNFCe: Boolean;

implementation

{$R *.dfm}

uses UDMOrcamento, UManOrcamento, UClassOrcamento,
  UClassRegistroUtilizado, UDMBase, UFtrOrcamento, UManFechamentoCaixa,
  UManOrcamentoTipoMovimento, UManConsultaProduto, UFrmOrcamentoSuprimentoSangria, UCadOrcamentoConfig, UFrmManMapaMesaTouch,
  UFrmManTecladoComandaTouch, UFrmManAlteraStatusDelivery,
  UManOrcamentoExportar, UManNotaFiscalEmitida, UManNotaFiscalInutilizada, UDMPedidoVenda, UClassPedidoVenda,
  UManPedidoVendaFat, UClassNotaFiscalEmitida, ULoadingNFe, UDMNotaFiscalEmitida, UClassEmpresa, UDMEmpresa, UPrincipal,
  UManExcluindoDadosOrcamento, UManNFCe, UDMNFCe, UManInutilizacaoAutomarica, ULoadingNFCe, UManDevolucaoProduto, UManOrcamentoDadosFiscais, UClassBorderoRecebimento, UDMBorderoRecebimento, UManInicioDia, UFrmManPDV;

{ TFrmMovOrcamento }


procedure TFrmMovOrcamento.AbrirFormularioManutencao;
var
  vStatusPreVenda, vStatusAtual: string;
  frmEscolhido: TForm;
begin
  try
    tmrAtualizar.Enabled := False;
    vStatusPreVenda := EmptyStr;

    if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
    begin
      if (tmrContinuo.Interval > 1000) then
        tmrContinuo.Interval := 1000;
      tmrContinuo.Enabled := False;
    end
    else
    begin
      if (vAcaoManutencao = 'A') then
      begin
        vStatusAtual := UClassOrcamento.RetornaStatusPreVenda(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
        if ((vStatusAtual = 'F') or (vStatusAtual = 'I')) then
        begin
          MessageDlg('PRÉ-VENDA já foi FINALIZADA.', mtWarning, [mbOk], 0);
          DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
          Exit;
        end;
        if (vStatusAtual = 'C') then
        begin
          MessageDlg('PRÉ-VENDA foi CANCELADA.', mtWarning, [mbOk], 0);
          DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
          Exit;
        end;
      end;
    end;

    TGlobal.GetInstance.vTirarNFCe := False;
    vIdOrigemNFCe := 0;

    if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
    begin
      if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString)) then
      begin
        MessageDlg(vMensagem, mtWarning, [mbOK], 0);
        Exit;
      end
      else
        UClassRegistroUtilizado.IncluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString, vAcaoManutencao);
    end;

    if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    if (DMOrcamento.fdqryTB_ECFECF_PDV_NOVO.AsString = 'S') then
      frmEscolhido := TfrmManPDV.Create(Self, vAcaoManutencao, ParametroAbertura)
    else
      frmEscolhido := TFrmManOrcamento.Create(Self, vAcaoManutencao, ParametroAbertura);


    if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString <> 'C') then
    begin
      try
        ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
        frmEscolhido.ShowModal;
      finally
        frmEscolhido.Release;
        UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
      end;
    end
    else
    begin
      try
        if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'D') then
          vAcaoManutencao := 'A';

        vAbrirVenda := True;
        ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
        frmEscolhido.ShowModal
      finally
        frmEscolhido.Release;
        UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
      end;
    end;

    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;

    if not(DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
      DMOrcamento.fdqryLISTA_PARCELAS_ORCAMENTO.Refresh;

    if (vAcaoManutencao = 'I') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.first;

    cxgrdCadastro.SetFocus;
    HabilitarBotoesOrcamento;

    vStatusPreVenda := UClassOrcamento.RetornaStatusUltimaPreVenda(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);

    if (vAcaoManutencao = 'I') then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
      begin
        //S = Somente Venda
        //P = Escolher Produto
        //D = Emitir NFCe ao gravar
        if (vStatusPreVenda <> 'C') then
        begin
          vTirarNFCe := TGlobal.GetInstance.vTirarNFCe;
          if ((DMOrcamento.fdqryTB_ECFECF_PRE_VENDA.AsString = 'D') or (vTirarNFCe)) then //Se deu tudo certo emite o NFC-e
          begin
            if (TGlobal.GetInstance.EmpCrt = 99) then
            begin
              UClassOrcamento.AbrirQueryPreVendaDadosFiscais(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
              if (DMOrcamento.fdqryLISTA_DADOS_FISCAIS.RecordCount > 0) then
              begin
                try
                  frmManOrcamentoDadosFiscais := TFrmManOrcamentoDadosFiscais.Create(Self, 'V', ParametroAbertura);
                  if (FrmManOrcamentoDadosFiscais.ShowModal = mrOk) then
                  begin
                    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
                    cxgrdCadastro.SetFocus;
                    DMOrcamento.fdqryLISTA_ORCAMENTO.Filtered := False;
                    btnNFe.Enabled := True;
                    vTransmitindo := False;
                    //Habilita pendencias
                    HabilitaDesabilitaPendencias;
                    Exit;
                  end;
                finally
                  DMOrcamento.fdqryLISTA_DADOS_FISCAIS.Close;
                  frmManOrcamentoDadosFiscais.Release;
                end;
              end;
            end;

            vIdOrigemNFCe := TGlobal.GetInstance.vIdOrigemNFCe;
            if (UClassOrcamento.VerificarSeOrcamentoTemPgto(vIdOrigemNFCe) > 0) then
            begin
              TransmitirNFCe(vIdOrigemNFCe, 0, 'N');

              //Atualiza o status da comanda
              UClassNotaFiscalEmitida.AlterarStatusPreVenda(vIdOrigemNFCe, 'I', DMOrcamento.fdtrnsOrcamento);
            end;

            if ((UClassOrcamento.RetornaStatusUltimaNFCe(vIdNFCe) = 'T') or
               (UClassOrcamento.RetornaTipoEmissaoUltimaNFCe(vIdNFCe) = '9'))
            then
            begin
              if (UClassOrcamento.VerificarSeOrcamentoTemPgto(vIdOrigemNFCe, 'PZ') > 0) then
              begin
                if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
                  UClassOrcamento.GerarReimpressãoPromissoria(vIdOrigemNFCe);
              end;
            end;
          end;
        end;
      end;
    end;

    if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
    begin
      if (vStatusPreVenda = 'C') then
        tmrContinuo.Enabled := False
      else
        tmrContinuo.Enabled := True;
    end;

    //Habilita pendencias
    HabilitaDesabilitaPendencias;
    tmrAtualizar.Enabled := True;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      tmrAtualizar.Enabled := True;
    end;
  end;
end;

procedure TFrmMovOrcamento.AbrirFormularioManutencaoNFCe;
begin
  if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsString = EmptyStr) then
    Exit;

  if (vAcaoManutencao <> 'V') then
  begin
    if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'T') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status TRANSMITIDA.');

    if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'E') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status ENVIADA POR EMAIL.');

    if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar NFC-e com Status CANCELADA.');
  end;

  try
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
  //Habilita pendencias
  HabilitaDesabilitaPendencias;
end;

procedure TFrmMovOrcamento.AbrirFormularioManutencaoStatus;
begin
  try
    if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    try
      ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
      frmManAlteraStatusDelivery := TfrmManAlteraStatusDelivery.Create(Self, 'A', ParametroAbertura);
      frmManAlteraStatusDelivery.ShowModal;
    finally
      frmManAlteraStatusDelivery.Release;
    end;

    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.AbrirFormularioNota;
begin
  if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  try
    ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'NFE', ParametroAbertura);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovOrcamento.AbrirTelaMesa;
begin
//  if (DMOrcamento.fdqryTB_ECFECF_RESTAURANTE.AsString = 'S') then
//  begin
//    Application.CreateForm(TfrmManMapaMesaTouch, frmManMapaMesaTouch);
//    try
//      frmManMapaMesaTouch.ShowModal
//    finally
//      FreeAndNil(frmManMapaMesaTouch);
//      FreeAndNil(FrmFtrOrcamento);
//      FrmMovOrcamento.Release;
//      FrmMovOrcamento := nil;
//    end;
//  end;
end;

procedure TFrmMovOrcamento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsString = EmptyStr) then
    AbrirFormularioManutencao
  else
    AbrirFormularioManutencaoNFCe;
end;

procedure TFrmMovOrcamento.btnCancelarClick(Sender: TObject);
var
  vAberturaNF: TParametro;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> EmptyStr) and (vAcaoManutencao = 'C') then
  begin
    if (MessageDlg('Deseja realmente inutilizar a NFC-e?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      btnStatusClick(Self);

      if (vStatuServicoNFCe <> False) then
      begin
        // Inutilizar NF-e
        UClassNotaFiscalEmitida.InutilizarNotasFiscais(TGlobal.GetInstance.EmpNFCeSerie,
                                                       DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsInteger,
                                                       DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsInteger,
                                                       YearOf(DMOrcamento.fdqryLISTA_ORCAMENTONF_DATA_SAIDA.AsDateTime),
                                                       TGlobal.GetInstance.UsuId,
                                                       TGlobal.GetInstance.EmpnWsAmbienteNFCe,
                                                       '65',
                                                       'ERRO NA DIGITACAO DO NFC-E',
                                                       'D');
      end;

      vAberturaNF.pInteger01 := UClassNotaFiscalEmitida.RetornarIdNFCe(DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsInteger,
                                                                       TGlobal.GetInstance.EmpNFCeSerie);
      if (vAberturaNF.pInteger01 > 0) then
      begin
        try
          FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'E', vAberturaNF);
          UClassNotaFiscalEmitida.IniciarCadastro('E', vAberturaNF);
          UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'E');
        finally
          FreeAndNil(FrmManNotaFiscalEmitida);
        end;
      end;

      DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
      cxgrdCadastro.SetFocus;
      HabilitarBotoesOrcamento;
      //Habilita pendencias
      HabilitaDesabilitaPendencias;
    end;
  end
  else
    AbrirFormularioManutencao;
end;

procedure TFrmMovOrcamento.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  tmrAtualizar.Enabled := False;
  Application.CreateForm(TfrmCadOrcamentoConfig, frmCadOrcamentoConfig);
  try
    frmCadOrcamentoConfig.ShowModal;
  finally
    FreeAndNil(frmCadOrcamentoConfig);
  end;

  //Carrogo as configurações
  UClassOrcamento.CarregarConfiguracaoECF;
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);

  if (DMOrcamento.fdqryTB_ECF.RecordCount > 0) then
  begin
    //Habilito os botões
    if not(DMOrcamento.fdqryTB_ECF.Active) then
    begin
      btnIncluir.Enabled := False;
      btnExcluir.Enabled := False;
      btnAlterar.Enabled := False;
      btnCancelar.Enabled := False;
      //btnExportar.Enabled := False;
      btnImprimir.Enabled := False;
    end
    else
    if (not(TGlobal.GetInstance.UsuarioSistema) and not(TGlobal.GetInstance.Demo)) then
    begin
      Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
      btnIncluir.Enabled := (Permissao.pIncluir = 'S');
      btnExcluir.Enabled := (Permissao.pExcluir = 'S');
      btnAlterar.Enabled := (Permissao.pAlterar = 'S');
      btnCancelar.Enabled := (Permissao.pCancelar = 'S');
      //btnExportar.Enabled := True;
      btnImprimir.Enabled := True;
    end;

    if (TGlobal.GetInstance.EmpNFCeSerie > 0) then
    begin
//      grpRetornoNFCe.Visible := True;
      grpStatusSefaz.Visible := True;
      grpTipoEmissao.Visible := True;
      F9NFCe1.Visible := True;
      CTRLIInutilizarNFCe1.Visible := True;
    end
    else
    begin
      //grpRetornoNFCe.Visible := False;
      grpStatusSefaz.Visible := False;
      grpTipoEmissao.Visible := False;
      F9NFCe1.Visible := False;
      CTRLIInutilizarNFCe1.Visible := False;
    end;

    btnNFe.Enabled := (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0); //(vSerieNFCe > 0);

    if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_CAIXA_RECEBER.AsString = 'S') then
    begin
      tmrAtualizar.Enabled := True;
      edtNumeroVenda.SetFocus;
    end
    else
      grpNumPreVenda.Visible := False;

    if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
    begin
      tmrAtualizar.Enabled := True;
      statPrincipal.Visible := True;
      ZerarTempo;
    end;

    //Venda Continua
    if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
      keybd_event(VK_F2, 0, 0, 0);
  end;

  HabilitarBotoesOrcamento;

  HabilitarBotoesCaixa;
end;

procedure TFrmMovOrcamento.btnConsultarPrecoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManConsultaProduto, FrmManConsultaProduto);
  try
    FrmManConsultaProduto.ShowModal;
  finally
    FreeAndNil(FrmManConsultaProduto);
  end;
end;

procedure TFrmMovOrcamento.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.AlterarSelecaoNFCe('N');
    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  if not(UClassOrcamento.VerificarPermissao('Filtrar Orçamento')) then
  exit;

  try
//    btnFiltrar.Enabled := False;
//    btnLimparFiltro.Enabled := True;
//    btnLimparFiltro.Visible := True;

    if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
      tmrAtualizar.Enabled := False;

    FrmFtrOrcamento.ShowModal;
    UClassOrcamento.AlterarSelecaoNFCe('N');
    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
    //Habilita pendencias
    HabilitaDesabilitaPendencias;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if not(UClassOrcamento.RetornaQtdeSelecionado > 0) then
  begin
    if (DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsString = EmptyStr) then
      UClassOrcamento.ImprimirTicketOrcamento(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger, True)
    else
    begin
      try
        ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL.AsInteger;
        FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'NFE', ParametroAbertura);
        UClassNotaFiscalEmitida.IniciarCadastro('V', ParametroAbertura);
        FrmManNotaFiscalEmitida.btnImprimirClick(Self);
      finally
        UClassNotaFiscalEmitida.FinalizarCadastro('V', 'CON');
        FrmManNotaFiscalEmitida.Release;
      end;
    end;
  end
  else
  begin
    ImprimirLoteNFCe;
    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
    cxgrdCadastro.SetFocus;
  end;
end;

procedure TFrmMovOrcamento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_ORCAMENTO', 'orc_empresa');
    if (DMOrcamento.fdqryTB_ECFECF_SOLICITA_TIPO_MOVIMENTO.AsString = 'S') then
    try
      begin
        Application.CreateForm(TFrmManOrcamentoTipoMovimento, FrmManOrcamentoTipoMovimento);
        FrmManOrcamentoTipoMovimento.ShowModal;
      end;
      if (FrmManOrcamentoTipoMovimento.ModalResult = mrOk) then
      begin
        ParametroAbertura.pString01 := FrmManOrcamentoTipoMovimento.vParametroMovimento.pString01;
        AbrirFormularioManutencao;
      end
      else
      begin
        ParametroAbertura.pString01 := EmptyStr;
        Exit;
      end;
    finally
      FrmManOrcamentoTipoMovimento.Release;
      FreeAndNil(FrmManOrcamentoTipoMovimento);
    end
    else
    begin
      ParametroAbertura.pString01 := 'V';
      AbrirFormularioManutencao;
    end;

    vIdNFCe := 0;
    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E : Exception do
    begin
      vIdNFCe := 0;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.btnLimparFiltroClick(Sender: TObject);
begin
  inherited;
//  btnFiltrar.Enabled := True;
//  btnLimparFiltro.Enabled := False;
//  btnLimparFiltro.Visible := False;

  if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
    tmrAtualizar.Enabled := True;

  // Abrir a Query que apresenta os dados no GRID
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
end;

procedure TFrmMovOrcamento.btnAlterarEmissaoClick(Sender: TObject);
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
    FrmPrincipal.CarregarParametrosSistema();
    vComponenteConfigurado := False;
    btnStatusClick(Self);
  finally
    FreeAndNil(vHintNFe);
  end;
end;

procedure TFrmMovOrcamento.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.AlterarSelecaoNFCe('S');
    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.btnNFeClick(Sender: TObject);
begin
  //inherited;
  btnNFe.Enabled := False;
  vTransmitindo := True;
  if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'C') then
    raise Exception.Create('Pré-Venda cancelada.');

  if not(UClassOrcamento.RetornaQtdeSelecionado > 0) then
  begin
    try
      //Salvo o status para poder cancelar
      vStatusAnt := DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString;

      if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'C') then
        raise Exception.Create('NFC-e Cancelada.');

      if not(UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger) > 0) then
        raise Exception.Create('Pré-Venda sem pagamento.');

      if (DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsInteger > 0) then
      begin
        if (UClassOrcamento.VerificarSeTemItemNaNFCe(DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger,
                                                     DMOrcamento.fdqryLISTA_ORCAMENTONF_SERIE.AsInteger) > 0)
        then
        begin
          if ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'T') and
             (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'E') and
             (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'C'))
          then
          begin
            if (DMOrcamento.fdqryLISTA_ORCAMENTONF_MODELO.AsString = '65') then
            begin
              if (DMOrcamento.fdqryLISTA_ORCAMENTONFE_FORMA_EMISSAO.AsString <> '9') then
              begin
                if ((DMOrcamento.fdqryLISTA_ORCAMENTONF_DATA_SAIDA.AsDateTime <> getDate) or
                    (DMOrcamento.fdqryLISTA_ORCAMENTONF_DT_EMISSAO.AsDateTime <> getDate) or
                    (DMOrcamento.fdqryLISTA_ORCAMENTONF_HORA_SAIDA.AsDateTime <> GetTime))
                then
                  UClassOrcamento.AtualizaDataHoraNFCe(DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger);
              end;
            end;
          end;

          AbrirFormularioNota
        end
        else
        begin
          TransmitirNFCe(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger,
                         DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger,
                         'N',
                         'A');
        end;
      end
      else
      begin
        if (TGlobal.GetInstance.EmpCrt = 99) then //pediram pra tirar era só nas empreass CRT = 1
        begin
          UClassOrcamento.AbrirQueryPreVendaDadosFiscais(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
          if (DMOrcamento.fdqryLISTA_DADOS_FISCAIS.RecordCount > 0) then
          begin
            try
              frmManOrcamentoDadosFiscais := TFrmManOrcamentoDadosFiscais.Create(Self, 'V', ParametroAbertura);
              if (FrmManOrcamentoDadosFiscais.ShowModal = mrOk) then
              begin
                DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
                cxgrdCadastro.SetFocus;
                DMOrcamento.fdqryLISTA_ORCAMENTO.Filtered := False;
                btnNFe.Enabled := True;
                vTransmitindo := False;
                //Habilita pendencias
                HabilitaDesabilitaPendencias;
                Exit;
              end;
            finally
              DMOrcamento.fdqryLISTA_DADOS_FISCAIS.Close;
              frmManOrcamentoDadosFiscais.Release;
            end;
          end
          else
            TransmitirNFCe(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger, 0, 'N');
        end
        else
          TransmitirNFCe(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger, 0, 'N');
      end;

      //Atualiza o status da comanda
      UClassNotaFiscalEmitida.AlterarStatusPreVenda(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger,
                                                    'I',
                                                    DMOrcamento.fdtrnsOrcamento);

      DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
      cxgrdCadastro.SetFocus;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
        if not(FrmLoadingNFe = nil) then
          FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
        btnNFe.Enabled := True;
        vTransmitindo := False;
      end;
    end;
  end
  else
  begin
    try
      FrmLoadingNFCe := TFrmLoadingNFCe.Create(nil, 'Preparando NFC-e', '');
      DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
      EnviarLoteNFCe;
    finally
      if not(FrmLoadingNFCe = nil) then
        FrmLoadingNFCe.Close;
      FreeAndNil(FrmLoadingNFCe);
    end;
  end;

  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Filtered := False;
  btnNFe.Enabled := True;
  vTransmitindo := False;
  //Habilita pendencias
  HabilitaDesabilitaPendencias;
end;

procedure TFrmMovOrcamento.btnStatusClick(Sender: TObject);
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

procedure TFrmMovOrcamento.btnStatusDeliveryClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoStatus;
end;

procedure TFrmMovOrcamento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovOrcamento.chkSelecionarXmlPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if chkSelecionarXml.Checked then
      UClassOrcamento.AlterarSelecaoNFCe('S')
    else
      UClassOrcamento.AlterarSelecaoNFCe('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.CTRLF10ExcluirVendasporPerodo1Click(Sender: TObject);
begin
  inherited;
  try
    ParametroAbertura.pString01 := 'EXCLUIR';
    frmManExcluirDadosOrcamento := TfrmManExcluirDadosOrcamento.Create(Self, '', ParametroAbertura);
    frmManExcluirDadosOrcamento.btnCancelar.Visible := False;
    frmManExcluirDadosOrcamento.ShowModal;
    MessageDlg('Dados excluidos com sucesso.' , mtWarning, [mbOk], 0);
  finally
    frmManExcluirDadosOrcamento.Release;
  end;
end;

procedure TFrmMovOrcamento.CTRLIInutilizarNFCe1Click(Sender: TObject);
begin
  inherited;
  InutilizarNFCe;
end;

procedure TFrmMovOrcamento.CTRLMMapadeMesas1Click(Sender: TObject);
begin
  inherited;
//  Application.CreateForm(TfrmManMapaMesaTouch, FrmManMapaMesaTouch);
//  try
//    FrmManMapaMesaTouch.ShowModal;
//  finally
//    FreeAndNil(FrmManMapaMesaTouch);
//  end;
//  //Atualiza tela
//  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
end;

procedure TFrmMovOrcamento.CTRLNFechamentodeCaixaNFCe1Click(Sender: TObject);
var
  vParametroFechamento: TParametro;
begin
  inherited;
  try
    vParametroFechamento.pInteger01 := 0;
    vParametroFechamento.pInteger02 := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    vParametroFechamento.pString01 := 'S';

    vParametroFechamento.pString02 := DMOrcamento.fdqryTB_ECFECF_FC_CX_IMPORTADO.AsString;

    FrmManFechamentoCaixa := TFrmManFechamentoCaixa.Create(Self, 'I', vParametroFechamento);
    FrmManFechamentoCaixa.vDelivery := False;
    FrmManFechamentoCaixa.ShowModal;
  finally
    FrmManFechamentoCaixa.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  if (vAcaoManutencao = 'I') then
    DMOrcamento.fdqryLISTA_ORCAMENTO.first;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovOrcamento.CTRLRSangria1Click(Sender: TObject);
begin
  inherited;
  if (UClassOrcamento.VerificarPermissao('Sangria')) then
    EmitirSuprimentoSangria('R');
end;

procedure TFrmMovOrcamento.CTRLSSuprimento1Click(Sender: TObject);
begin
  inherited;
  if (UClassOrcamento.VerificarPermissao('Suprimento')) then
    EmitirSuprimentoSangria('S');
end;

procedure TFrmMovOrcamento.CTRLTBalcoTouch1Click(Sender: TObject);
begin
  inherited;
//  Application.CreateForm(TfrmManTecladoComandaTouch, frmManTecladoComandaTouch);
//  try
//    frmManTecladoComandaTouch.ShowModal;
//  finally
//    FreeAndNil(frmManTecladoComandaTouch);
//  end;
//  //Atualiza tela
//  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
end;

procedure TFrmMovOrcamento.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if (vCxAberto = True) then
  begin
    HabilitarBotoesOrcamento;

    if (((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'F') or
       (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'I')) and
       (DMOrcamento.fdqryTB_ECFECF_HABILITAR_CANCELAR_FAT.AsString = 'S'))
    then
      btnCancelar.Caption := 'Can. Fat. [F11]'
    else
      btnCancelar.Caption := 'Cancelar [F11]';
  end;
end;

procedure TFrmMovOrcamento.cxgrdCadastroDBTableView1ORC_SELECIONAR_NFCEPropertiesChange(
  Sender: TObject);
begin
  inherited;
  // Gravar selecao
  if (DMOrcamento.fdqryLISTA_ORCAMENTO.State in [dsEdit, dsInsert]) then
  begin

    if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'C') then
    begin
      DMOrcamento.fdqryLISTA_ORCAMENTO.Cancel;
      raise Exception.Create('Pré-Venda Cancelada.');
    end;

    if not(UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger) > 0) then
    begin
      DMOrcamento.fdqryLISTA_ORCAMENTO.Cancel;
      raise Exception.Create('Pré-Venda sem pagamento.');
    end;

    DMOrcamento.fdqryLISTA_ORCAMENTO.Post;
  end;
end;

procedure TFrmMovOrcamento.edtNumeroVendaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  vStatusPreVenda, vStatusAtual: string;
begin
  inherited;
  TGlobal.GetInstance.vTirarNFCe := False;
  if (Key = VK_RETURN) then
  begin
    tmrAtualizar.Enabled := False;
    UClassOrcamento.FiltrarQueryOrcamento(EmptyStr,
                                          edtNumeroVenda.Text,
                                          EmptyStr,
                                          EmptyStr,
                                          EmptyStr,
                                          EmptyStr,
                                          EmptyStr,
                                          0,
                                          0);
    //se achei entro pra finalizar
    if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount > 0) then
    begin
      if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'D') then
      begin
        if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString)) then
        begin
          MessageDlg(vMensagem, mtWarning, [mbOK], 0);
          Exit;
        end
        else
          UClassRegistroUtilizado.IncluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString, vAcaoManutencao);

        try
          ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
          FrmManOrcamento := TFrmManOrcamento.Create(Self, 'A', ParametroAbertura);
          //keybd_event(VK_END, 0, 0, 0);
          FrmManOrcamento.ShowModal;
        finally
          FrmManOrcamento.Release;
          edtNumeroVenda.Clear;
          UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
        end;
        if not(DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
          Exit;
      end;
    end;

    vStatusPreVenda := UClassOrcamento.RetornaStatusUltimaPreVenda(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);

    if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
    begin
      //S = Somente Venda
      //P = Escolher Produto
      //D = Emitir NFCe ao gravar
      if (vStatusPreVenda <> 'C') then
      begin
        if ((DMOrcamento.fdqryTB_ECFECF_PRE_VENDA.AsString = 'D') or (TGlobal.GetInstance.vTirarNFCe)) then //Se deu tudo certo emite o NFC-e
        begin
          if (TGlobal.GetInstance.EmpCrt = 99) then
          begin
            UClassOrcamento.AbrirQueryPreVendaDadosFiscais(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
            if (DMOrcamento.fdqryLISTA_DADOS_FISCAIS.RecordCount > 0) then
            begin
              try
                frmManOrcamentoDadosFiscais := TFrmManOrcamentoDadosFiscais.Create(Self, 'V', ParametroAbertura);
                if (FrmManOrcamentoDadosFiscais.ShowModal = mrOk) then
                begin
                  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
                  cxgrdCadastro.SetFocus;
                  DMOrcamento.fdqryLISTA_ORCAMENTO.Filtered := False;
                  btnNFe.Enabled := True;
                  vTransmitindo := False;
                  //Habilita pendencias
                  HabilitaDesabilitaPendencias;
                  Exit;
                end;
              finally
                DMOrcamento.fdqryLISTA_DADOS_FISCAIS.Close;
                frmManOrcamentoDadosFiscais.Release;
              end;
            end;
          end;

          if (UClassOrcamento.VerificarSeOrcamentoTemPgto(ParametroAbertura.pInteger01) > 0) then
          begin
            TransmitirNFCe(ParametroAbertura.pInteger01, 0, 'N');

            //Atualiza o status da comanda
            UClassNotaFiscalEmitida.AlterarStatusPreVenda(ParametroAbertura.pInteger01, 'I', DMOrcamento.fdtrnsOrcamento);
          end;

          if ((UClassOrcamento.RetornaStatusUltimaNFCe(vIdNFCe) = 'T') or
             (UClassOrcamento.RetornaTipoEmissaoUltimaNFCe(vIdNFCe) = '9'))
          then
          begin
            if (UClassOrcamento.VerificarSeOrcamentoTemPgto(ParametroAbertura.pInteger01, 'PZ') > 0) then
            begin
              if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
                UClassOrcamento.GerarReimpressãoPromissoria(ParametroAbertura.pInteger01);
            end;
          end;
        end;
      end;
    end;

    if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'C') then
      MessageDlg('VENDA CANCELADA.', mtWarning, [mbOK], 0)
    else
    if ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'F') or
       (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'I'))
    then
      MessageDlg('VENDA JÁ FOI RECEBIDA.', mtWarning, [mbOK], 0);

    //FILTRA TODOS OS DADOS
    UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
    edtNumeroVenda.Clear;
    tmrAtualizar.Enabled := True;
  end;
end;

procedure TFrmMovOrcamento.F12Exportar1Click(Sender: TObject);
begin
  inherited;
  SelecionarProdutos;
end;

procedure TFrmMovOrcamento.F9NFCe1Click(Sender: TObject);
var
  vAberturaNF: TParametro;
  vIdNFCe: Integer;
begin
  inherited;
  if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
  begin
    try
      //Salvo o status para poder cancelar
      vStatusAnt := DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString;

      if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'C') then
        raise Exception.Create('NFC-e Cancelada.');

      if not(UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger) > 0) then
        raise Exception.Create('Pré-Venda sem pagamento.');

      if (DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsInteger > 0) then
        AbrirFormularioNota
      else
        TransmitirNFCe(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger, 0, 'N'); //AbrirFormularioFaturamento;

      DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
      cxgrdCadastro.SetFocus;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      end;
    end;
  end
  else
    MessageDlg('NFC-e não configurada.', mtWarning, [mbOk], 0);
end;

procedure TFrmMovOrcamento.FechamentodeCaixa1Click(Sender: TObject);
var
  vParametroFechamento: TParametro;
begin
  inherited;
  try
    vParametroFechamento.pInteger01 := 0;
    vParametroFechamento.pInteger02 := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    vParametroFechamento.pString01 := 'N';

    vParametroFechamento.pString02 := DMOrcamento.fdqryTB_ECFECF_FC_CX_IMPORTADO.AsString;
    vParametroFechamento.pInteger03 := DMOrcamento.fdqryTB_ECFECF_CAIXA.AsInteger;
    vParametroFechamento.pData01 := 0;

    FrmManFechamentoCaixa := TFrmManFechamentoCaixa.Create(Self, 'I', vParametroFechamento);
    FrmManFechamentoCaixa.vDelivery := False;
    if (FrmManFechamentoCaixa.ShowModal = mrOk) then
      VerificaCxInicioDia(False, True)
    else
      VerificaCxInicioDia(True);
  finally
    FrmManFechamentoCaixa.Release;
  end;

  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;

  if (vAcaoManutencao = 'I') then
    DMOrcamento.fdqryLISTA_ORCAMENTO.first;

  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovOrcamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassOrcamento.FecharQueryECF;
  UClassOrcamento.FecharQueryLista();
  DMEmpresa.fdqryTB_EMP_CONF_NFE.Close;
  DMFechamentoCaixa.fdqryTB_FX_CX_CONFIG.Close;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
  DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Text := SqlPadrao;
  DMNFCe.fdqryTB_NFCe.Close;
end;

procedure TFrmMovOrcamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Tecla [CTRL+G] - Abrir Gaveta
  if ((Shift = [ssCtrl]) and (Key = Ord('G'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Abrir Gaveta')) then
      UClassOrcamento.AbrirGaveta;
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('R'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Sangria')) then
      EmitirSuprimentoSangria('R');
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('S'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Suprimento')) then
      EmitirSuprimentoSangria('S');
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('F'))) then
  begin
    FechamentodeCaixa1Click(Sender);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('M'))) then
  begin
    CTRLMMapadeMesas1Click(Sender);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('T'))) then
  begin
    CTRLTBalcoTouch1Click(Sender);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('P'))) then
  begin
    PromissoriaPrVenda1Click(Sender);
    Exit;
  end;
  //Tecla [CTRL+I] - INICIAR O DIA
  if ((Shift = [ssCtrl]) and (Key = Ord('X'))) then
  begin
    mniCTRLXIniciaroCaixa1Click(Sender);
    Exit;
  end;
  if ((Key = VK_F5) and (btnConsultarPreco.Enabled)) then
  begin
    btnConsultarPreco.Click;
    Exit;
  end;
  if ((Key = VK_F9) and (btnNFe.Enabled)) then
  begin
    btnNFeClick(Self);
    Exit;
  end;
  if ((Key = VK_F12) and (TGlobal.GetInstance.UsuFinalizarOrcamento <> 'N')) then
  begin
    F12Exportar1Click(Self);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('I'))) then
  begin
    CTRLIInutilizarNFCe1Click(Sender);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = VK_F10)) then
  begin
    CTRLF10ExcluirVendasporPerodo1Click(Sender);
    Exit;
  end;
end;

procedure TFrmMovOrcamento.FormResize(Sender: TObject);
var
  WorkArea: TRect;
begin
  if WindowState = wsMaximized then
  begin
    // Obtém a área de trabalho disponível (excluindo a barra de tarefas)
    WorkArea := Screen.WorkAreaRect;
    // Ajusta o tamanho e a posição do formulário
    Top := WorkArea.Top;
    Left := WorkArea.Left;
    Width := WorkArea.Right - WorkArea.Left;
    Height := WorkArea.Bottom - WorkArea.Top;
  end;
end;

procedure TFrmMovOrcamento.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Orcamento';

  inherited;
end;

procedure TFrmMovOrcamento.GerarImpressaoPromissoria(pIdNFCe: Integer);
begin
  try
    // Abrir Query promissorias do orcamento
    if FileExists(DMNFCe.fdqryTB_NFCeECF_ARQUIVO_PROMISSORIA.AsString) then
    begin
      DMNFCe.fdqryIMP_NFCe.Close;
      DMNFCe.fdqryIMP_NFCe.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      DMNFCe.fdqryIMP_NFCe.ParamByName('nf_id').AsInteger := pIdNFCe;
      DMNFCe.fdqryIMP_NFCe.Open();

      UClassNotaFiscalEmitida.AbrirQueryImpressaoPromissorias(pIdNFCe);

      DMNFCe.fdqryIMP_PROMISSORIAS.First;
      while not(DMNFCe.fdqryIMP_PROMISSORIAS.Eof) do
      begin
        // Abrir o arquivo para impressão
        DMNFCe.frxPromissorias.Clear;
        DMNFCe.frxPromissorias.LoadFromFile(DMNFCe.fdqryTB_NFCeECF_ARQUIVO_PROMISSORIA.AsString);
        DMNFCe.frxPromissorias.variables['vNomeEmpresa']:= QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMNFCe.frxPromissorias.PrintOptions.ShowDialog := False;
        DMNFCe.frxPromissorias.PrepareReport();
        DMNFCe.frxPromissorias.Print; //ShowReport();
        DMNFCe.fdqryIMP_PROMISSORIAS.Next;
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovOrcamento.HabilitaDesabilitaPendencias;
var
  vTotPen: Integer;
begin
  vTotPen := 0;
  if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL.AsString = 'S') then
  begin
    if (vCxAberto = True) then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
      begin
        vTotPen := UClassOrcamento.VerificarNFCePendentes(DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger);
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
      end
      else
      begin
        tmrPendencia.Enabled := False;
        pnlPendencia.Visible := False;
      end;
    end
    else
    begin
      lblMsgPendencia.Caption := 'CAIXA FECHADO. APERTE [CTRL + X] PARA INICIAR O DIA!';
      tmrPendencia.Enabled := True;
      pnlPendencia.Visible := True;
      lblMsgPendencia.Left := -(lblMsgPendencia.Width);
    end;
  end
  else
  begin
    if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
    begin
      vTotPen := UClassOrcamento.VerificarNFCePendentes(DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger);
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
    end
  end;
end;

procedure TFrmMovOrcamento.HabilitarBotoesCaixa;
begin
  HabilitaDesabilitaPendencias;

  if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL.AsString = 'S') then
  begin
    if (vCxAberto = True) then
    begin
      btnIncluir.Enabled := True;
      btnExcluir.Enabled := True;
      btnAlterar.Enabled := True;
      btnCancelar.Enabled := True;
      btnImprimir.Enabled := True;
    end
    else
    begin
      btnIncluir.Enabled := False;
      btnExcluir.Enabled := False;
      btnAlterar.Enabled := False;
      btnCancelar.Enabled := False;
      btnImprimir.Enabled := False;
    end;
  end
  else
  begin
    btnIncluir.Enabled := True;
    btnExcluir.Enabled := True;
    btnAlterar.Enabled := True;
    btnCancelar.Enabled := True;
    btnImprimir.Enabled := True;
  end;
end;

procedure TFrmMovOrcamento.HabilitarBotoesOrcamento;
begin
  if (not(TGlobal.GetInstance.UsuarioSistema) and not(TGlobal.GetInstance.Demo)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (Permissao.pCancelar = 'S');
    btnImprimir.Enabled := True;

    if (vTransmitindo = False) then
      btnNFe.Enabled := (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0);
  end;

  if (DMOrcamento.fdqryLISTA_ORCAMENTONF_NUMERO.AsString = EmptyStr) then
  begin
    btnAlterar.Enabled  := ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'D') and
                            (Permissao.pAlterar = 'S'));

    btnCancelar.Enabled := ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString <> 'C') and
                            (Permissao.pCancelar = 'S'));

    if (not(vCodNFCe > 0) and (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0)) then
    begin
      if (vTransmitindo = False) then
      begin
        btnNFe.Enabled := ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'T') and
                           (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'E') and
                           (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'C'));
      end;
    end;
  end
  else
  begin
    btnAlterar.Enabled :=  (Permissao.pAlterar = 'S') and
                           ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'T') and
                            (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'E') and
                            (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'C'));

    btnCancelar.Enabled := (Permissao.pCancelar = 'S') and
                           ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'T') and
                            (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'E') and
                            (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'C') and
                            (DMOrcamento.fdqryLISTA_ORCAMENTOORC_FECHAMENTO_CAIXA.AsString = EmptyStr));
    if (vTransmitindo = False) then
    begin
//      btnNFe.Enabled := ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'T') and
//                         (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'E') and
//                         (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'C'));
    end;
  end;
end;

procedure TFrmMovOrcamento.ImprimirLoteNFCe;
var
  vStatusAnt: string;
  AberturaNF: TParametro;
  vMensagemErro: string;
  vRegistro, vQtdeSel: Integer;

begin
  //Salvo o status para poder cancelar

  vRegistro := 0;
  vQtdeSel := 0;

  vMensagemErro := EmptyStr;
  DMOrcamento.fdqryLISTA_ORCAMENTO.DisableControls;
  // Preencher NF-e
  try
    DMOrcamento.fdqryLISTA_ORCAMENTO.First;
    while not(DMOrcamento.fdqryLISTA_ORCAMENTO.Eof) do
    begin
      if ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString = 'S') and
         ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'T') or
         (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'E')))
      then
      begin
        vQtdeSel := vQtdeSel + 1;

        try
          ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL.AsInteger;
          FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, 'NFE', ParametroAbertura);
          UClassNotaFiscalEmitida.IniciarCadastro('V', ParametroAbertura);
          FrmManNotaFiscalEmitida.btnImprimirClick(Self);
        finally
          UClassNotaFiscalEmitida.FinalizarCadastro('V', 'CON');
          FrmManNotaFiscalEmitida.Release;
        end;

      end;

      DMOrcamento.fdqryLISTA_ORCAMENTO.Edit;
        DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString := 'N';
      DMOrcamento.fdqryLISTA_ORCAMENTO.Post;

      DMOrcamento.fdqryLISTA_ORCAMENTO.Next;
    end;

    if (vQtdeSel = 0) then
      vMensagemErro := 'Nenhum registro foi selecionado - VERIFIQUE!';

    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);
  finally
    if (vRegistro > 0) then
      DMOrcamento.fdqryLISTA_ORCAMENTO.Locate('ORC_ID', vRegistro);

    DMOrcamento.fdqryLISTA_ORCAMENTO.EnableControls;
  end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovOrcamento.InutilizarNFCe;
begin
  try
    ParametroAbertura.pString01 := 'NFCE';
    ParametroAbertura.pInteger02 := TGlobal.GetInstance.EmpNFCeSerie;
    FrmManNotaFiscalInutilizada := TFrmManNotaFiscalInutilizada.Create(Self, 'A', ParametroAbertura);
    FrmManNotaFiscalInutilizada.ShowModal;
  finally
    ParametroAbertura.pString01 := EmptyStr;
    ParametroAbertura.pInteger02 := 0;
    FrmManNotaFiscalInutilizada.Release;
    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
    cxgrdCadastro.SetFocus;
  end;
end;

procedure TFrmMovOrcamento.mniAtualizarNFCeverso801Click(Sender: TObject);
begin
  inherited;
  begin
    try
      ParametroAbertura.pString01 := 'ATUALIZAR';
      frmManExcluirDadosOrcamento := TfrmManExcluirDadosOrcamento.Create(Self, '', ParametroAbertura);
      frmManExcluirDadosOrcamento.ShowModal;
    finally
      frmManExcluirDadosOrcamento.Release;
    end;
  end;
end;

procedure TFrmMovOrcamento.mniCTRLAInutilizarNFCeAutomtico1Click(
  Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManInutilizacaoAutomatica, frmManInutilizacaoAutomatica);
  try
    frmManInutilizacaoAutomatica.ShowModal;
  finally
    FreeAndNil(frmManInutilizacaoAutomatica);
  end;
end;

procedure TFrmMovOrcamento.mniCTRLXIniciaroCaixa1Click(Sender: TObject);
begin
  inherited;
  if (vCxAberto = False) then
    VerificaCxInicioDia(True, False);
end;

procedure TFrmMovOrcamento.mniF7LimparFiltro1Click(Sender: TObject);
begin
  inherited;
  // Abrir a Query que apresenta os dados no GRID
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
  tmrAtualizar.Enabled := True;
end;

procedure TFrmMovOrcamento.pmOpcoesPopup(Sender: TObject);
begin
  inherited;
  if (vCxAberto = True) then
  begin
    CTRlAAlterarStatusDelivery1.Visible      := (TGlobal.GetInstance.UsuPreVendaF6 = 'S');
    F12Exportar1.Visible                     := (TGlobal.GetInstance.UsuPreVendaF6 = 'S');
    mniCTRLAInutilizarNFCeAutomtico1.Visible := (TGlobal.GetInstance.UsuPreVendaF6 = 'S');
    CTRLIInutilizarNFCe1.Visible             := (TGlobal.GetInstance.UsuPreVendaF6 = 'S');
    CTRLF10ExcluirVendasporPerodo1.Visible   := (TGlobal.GetInstance.UsuPreVendaF6 = 'S');
    mniAtualizarNFCeverso801.Visible         := (TGlobal.GetInstance.UsuPreVendaF6 = 'S');
    CTRLNFechamentodeCaixaNFCe1.Visible      := True;
    mniCTRLXIniciaroCaixa1.Visible           := False;
    F9NFCe1.Visible                          := True;
    FechamentodeCaixa1.Visible               := True;
    CTRLRSangria1.Visible                    := True;
    CTRLSSuprimento1.Visible                 := True;
  end
  else
  begin
    CTRlAAlterarStatusDelivery1.Visible      := False;
    F12Exportar1.Visible                     := False;
    mniCTRLAInutilizarNFCeAutomtico1.Visible := False;
    CTRLIInutilizarNFCe1.Visible             := False;
    CTRLF10ExcluirVendasporPerodo1.Visible   := False;
    mniAtualizarNFCeverso801.Visible         := False;
    CTRLNFechamentodeCaixaNFCe1.Visible      := False;
    mniCTRLXIniciaroCaixa1.Visible           := True;
    F9NFCe1.Visible                          := False;
    FechamentodeCaixa1.Visible               := False;
    CTRLRSangria1.Visible                    := False;
    CTRLSSuprimento1.Visible                 := False;
  end;
  btnOpcoes.Refresh;
end;

procedure TFrmMovOrcamento.PromissriaConfigurada1Click(Sender: TObject);
begin
  inherited;
  UClassOrcamento.ImprimirPromissoriasRazao(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
end;

procedure TFrmMovOrcamento.PromissriaMatricial1Click(Sender: TObject);
begin
  inherited;
  UClassOrcamento.LeConfiguracaoOrcamento;
  UClassOrcamento.ImprimirPromissoriasFolha(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
end;

procedure TFrmMovOrcamento.PromissoriaPrVenda1Click(Sender: TObject);
begin
  inherited;
  UClassOrcamento.GerarReimpressãoPromissoria(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
end;

procedure TFrmMovOrcamento.SelecionarProdutos;
var
  vParametroExportar: TParametro;
  vAberturaNF: TParametro;
  vQtdeVias, i: integer;
begin
  inherited;

  if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'I') then
  begin
    MessageDlg(TGlobal.GetInstance.TraduzirErro('Pré-Venda já foi importada.', nil), mtInformation, [mbOK], 0);
    Exit;
  end;

  //Carrega configuração nfc-E
  UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;
  vSerieNFCe := DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger;
  vCodNFCe := DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger;
  vQtdeViasPrazoNFCe := DMNFCe.fdqryTB_NFCeECF_QTDE_VIAS_PRAZO.AsInteger;

  vQtdeVias := 1;
  i := 0;

  try
    vParametroExportar.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
    FrmManOrcamentoExportar := TFrmManOrcamentoExportar.Create(Self, 'A', vParametroExportar);
    if (FrmManOrcamentoExportar.ShowModal = mrOk) then
    begin
      if (vCodNFCe > 0) then
      begin
        try
          if (vQtdeViasPrazoNFCe > 0) then
            vQtdeVias := vQtdeViasPrazoNFCe;

          vIdNFCe := UClassOrcamento.GerarNotaFiscal(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger,
                                                     -1,
                                                     DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger,
                                                     'I');
          vAberturaNF.pInteger01 := vIdNFCe;
          vAberturaNF.pString10 := 'N';
          frmManNFCe := TfrmManNFCe.Create(nil, 'A', vAberturaNF);
          frmManNFCe.ShowModal;
        finally
          frmManNFCe.Release;
        end;

        try
          if (vIdNFCe > 0) then
          begin
            try
              //Carrega configuração nfc-e
              UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;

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

            if ((UClassNotaFiscalEmitida.RetornaStatusUltimaNFCe(vIdNFCe) = 'T') or
               (UClassNotaFiscalEmitida.RetornaTipoEmissaoUltimaNFCe(vIdNFCe) = '9'))
            then
            begin
              if (UClassNotaFiscalEmitida.VerificarSeNFCeTemPgto(vIdNFCe, 'PZ') > 0) then
              begin
                if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
                begin
                  for i := 1 to vQtdeVias do
                    GerarImpressaoPromissoria(vIdNFCe);
                end;
              end;
            end;
          end;

          //Incluir comanda
          UClassNotaFiscalEmitida.IncluirNFCePreVenda(vIdNFCe,
                                                      DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger,
                                                      0,
                                                      'F');
        finally
//          FrmManNotaFiscalEmitida.Release;
          if not(FrmLoadingNFe = nil) then
            FrmLoadingNFe.Close;
          FreeAndNil(FrmLoadingNFe);
        end;
      end;
    end;
  finally
    FrmManOrcamentoExportar.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
  vSerieNFCe := 0;
  vCodNFCe := 0;
  if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
    vSerieNFCe := DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger;
end;

function TFrmMovOrcamento.SelecionarProdutosNFCe: Boolean;
var
  vParametroExportar: TParametro;
begin
  try
    Result := False;
    vParametroExportar.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
    FrmManOrcamentoExportar := TFrmManOrcamentoExportar.Create(Self, 'I', vParametroExportar);
    if (FrmManOrcamentoExportar.ShowModal = mrOk) then
      Result := True;
  finally
    FrmManOrcamentoExportar.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovOrcamento.tmrAberturaTimer(Sender: TObject);
var
  pAberturaEmpresa: TParametro;
begin
  inherited;

  tmrPendencia.Enabled := False;
  pnlPendencia.Visible := False;

  // Guarda Sql Query
  SqlPadrao := DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Text;

  vSerieNFCe := 0;
  vCodNFCe := 0; //salvo a série para quando tiver o nfc-e sepado, pois, se não vai atrapalhar o ecf
                 //na hora de dar o F12

  //Carrega configuração pré-venda
  UClassOrcamento.CarregarConfiguracaoECF;

  if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
    vSerieNFCe := DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger;

  // Criar tela de filtro
  Application.CreateForm(TFrmFtrOrcamento, FrmFtrOrcamento);

  // Abrir a Query que apresenta os dados no GRID
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);

  if not(DMOrcamento.fdqryTB_ECF.Active) then
  begin
    btnIncluir.Enabled := False;
    btnExcluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnCancelar.Enabled := False;
    btnImprimir.Enabled := False;
  end;

  btnCancelar.Enabled := ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString <> 'C') and (Permissao.pCancelar = 'S'));
  btnAlterar.Enabled  := ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'D') and (Permissao.pAlterar = 'S'));

  vComponenteConfigurado := False;

  if (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0) then
  begin
    //grpRetornoNFCe.Visible := True;
    grpStatusSefaz.Visible := True;
    grpTipoEmissao.Visible := True;
    CTRLIInutilizarNFCe1.Visible := True;
    btnStatusClick(Self); //Verifico disponibilidade do sefaz

    //Abir configuração empresa
    pAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
    UClassEmpresa.AbrirQueryConfNFe(pAberturaEmpresa);
  end
  else
  begin
    //grpRetornoNFCe.Visible := False;
    grpStatusSefaz.Visible := False;
    grpTipoEmissao.Visible := False;
    F9NFCe1.Visible := False;
    CTRLIInutilizarNFCe1.Visible := False;
  end;

  btnNFe.Enabled := (DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger > 0); //(vSerieNFCe > 0);

  if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
    tmrContinuo.Enabled := True;

  if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_CAIXA_RECEBER.AsString = 'S') then
    edtNumeroVenda.SetFocus
  else
    grpNumPreVenda.Visible := False;

  if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    statPrincipal.Visible := True;
    ZerarTempo;
  end;

  //abrir configuração caixa pdv
  UClassFechamentoCaixa.AbrirQueryConf;

  vTransmitindo := False;

  //Habilita pendencias
  HabilitaDesabilitaPendencias;

  //Abrir Pemissão de Usuário
  cxgrdCadastroDBTableView1ORC_SELECIONAR_NFCE.Visible := (TGlobal.GetInstance.UsuPreVendaSelVarios = 'S');

  HabilitarBotoesOrcamento;

  PermissaoInut := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Nota_Fiscal_Inutilizada_NFCe');
  mniCTRLAInutilizarNFCeAutomtico1.Enabled := (PermissaoInut.pIncluir = 'S');
  CTRLIInutilizarNFCe1.Enabled := (PermissaoInut.pIncluir = 'S');
  btnFiltrar.Enabled := (TGlobal.GetInstance.UsuFiltrarOrcamento = 'S');

  VerificaCxInicioDia(True);
  HabilitarBotoesCaixa;

  tmrAbertura.Enabled := False;
end;

procedure TFrmMovOrcamento.tmrAtualizarTimer(Sender: TObject);
begin
  inherited;
  //Mostra horas
  //statPrincipal.Panels[0].Text := 'Data: ' + DateToStr(getDate) + '  -  Hora: ' + TimeToStr(getNow);
  //Se atualização estiver configurado
  if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    if (vTimePreparacao > STrToTime('00:00:00')) then
    begin
      vTimePreparacao := vTimePreparacao - StrToTime('00:00:01');
      statPrincipal.Panels[0].Text := 'Próxima atualização ' + TimeToStr(vTimePreparacao);
      if (TimeToStr(vTimePreparacao) = '00:00:00') then
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
        ZerarTempo;
      end;
    end;
  end;
end;

procedure TFrmMovOrcamento.tmrContinuoTimer(Sender: TObject);
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'C') then
    tmrContinuo.Enabled := False
  else
    btnIncluir.Click;
end;

procedure TFrmMovOrcamento.tmrPendenciaTimer(Sender: TObject);
begin
  inherited;
  if lblMsgPendencia.Left = pnlPendencia.Width then
    lblMsgPendencia.Left := -(lblMsgPendencia.Width)
  else
    lblMsgPendencia.Left := lblMsgPendencia.Left + 1;
end;

procedure TFrmMovOrcamento.TransmitirLote;
var
  vNotaLote: Boolean;
begin
  //Atualiza status
  FrmLoadingNFCe.mmoResposta.Lines.Add('Gerando NFC-e');
  // Preencher NF-e
  vNotaLote := UClassNotaFiscalEmitida.PreencherDadosNFe();
  // Gerar NF-e
  UClassNotaFiscalEmitida.GerarNotaFiscal();
  // Validando NF-e
  FrmLoadingNFCe.mmoResposta.Lines.Add('Assinando NFC-e');
  UClassNotaFiscalEmitida.AssinarNotaFiscal();
  // Validando NF-e
  FrmLoadingNFCe.mmoResposta.Lines.Add('Validando NFC-e');
  UClassNotaFiscalEmitida.ValidarNotaFiscal();

  FrmLoadingNFCe.mmoResposta.Lines.Add('Transmitindo NFC-e');
  // Transmitindo NF-e
  TransmitirNotaFiscalLote('LOTE');
end;

procedure TFrmMovOrcamento.TransmitirNFCe(pIdOrcamento, pNFCe: Integer; pLote: string; pAcaoNota: string = 'I');
var
  vAberturaNF: TParametro;
  vPodeEmitir : Boolean;
begin
  //Verifica Status Sefaz
  if (DMOrcamento.fdqryTB_ECFECF_TROCA_EMISSAO_AUTOMATICA.AsString = 'S') then
    VerificaStatusSEFAZ;

  if (UClassOrcamento.VerificarSeExistePreVendaNFCe(pIdOrcamento) > 0) then
    Exit;

  try
    vPodeEmitir := True;

    if (pLote = 'LOTE') then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_HABILITAR_VENDA_AGRUPADA.AsString = 'S') then  //agrupado
        vPodeEmitir := (UClassOrcamento.RetornarValorGrupoPodeExportar(pIdOrcamento) > 0);
    end;

    if (vPodeEmitir = True) then
    begin
      vIdNFCe := UClassOrcamento.GerarNotaFiscal(pIdOrcamento,
                                                 pNFCe,
                                                 DMOrcamento.fdqryTB_ECFECF_NFCE_SERIE.AsInteger,
                                                 pAcaoNota,
                                                 pLote);

      vAberturaNF.pInteger01 := vIdNFCe;
      vAberturaNF.pString10 := pLote;

      if not(pLote = 'LOTE') then
      begin
        FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', vAberturaNF);
        UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNF);
        FrmManNotaFiscalEmitida.btnGerarClick(nil);
      end
      else
      begin
        UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNF);

        if ((DMOrcamento.fdqryTB_ECFECF_HABILITAR_VENDA_AGRUPADA.AsString = 'S') and (vPodeEmitir = True)) then  //agrupado
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NFCE_NAO_EXPORTAR.AsString := 'S';

        FrmLoadingNFCe.mmoResposta.Lines.Add('Transmitindo NFC-e: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);
        TransmitirLote;
      end;

      //se não tiver pedindo pra transmitir ao gravar ele passa aqui
      //se não, tem uma condição no botão f2
      if (DMOrcamento.fdqryTB_ECFECF_PRE_VENDA.AsString <> 'D') then
      begin
        if (UClassOrcamento.RetornaStatusUltimaNFCe(vIdNFCe) = 'T') then
        begin
          if (UClassOrcamento.VerificarSeOrcamentoTemPgto(pIdOrcamento, 'PZ') > 0) then
          begin
            if (MessageDlg('Deseja Imprimir Notinhas do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
              UClassOrcamento.GerarReimpressãoPromissoria(pIdOrcamento);
          end;
        end;
      end;
    end
  finally
    vAberturaNF.pInteger01 := 0;
    vAberturaNF.pInteger03 := 0;
    if not(pLote = 'LOTE') then
    begin
      if (TGlobal.GetInstance.VerificaFormularioAberto(TFrmManNotaFiscalEmitida)) then
        FrmManNotaFiscalEmitida.Release;
      if not(FrmLoadingNFe = nil) then
        FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
  end;
end;

procedure TFrmMovOrcamento.TransmitirNotaFiscalLote(pLote: string);
var
  vChaveNfe, vRecibo, vProcolo, vCaminhoXML, vMsgRetorno : String;
  vCodigoRetorno: Integer;
  vDataHora: TDateTime;
begin
  if (not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML.IsNull)) then
  begin
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Clear;

    CarregarComponenteNFe('NFCE');

    try
      DMNotaFiscalEmitida.ACBrNFeNota.Enviar(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL.AsString,
                                             False,
                                             True);

      vCodigoRetorno := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat;
      vMsgRetorno := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo;
      vProcolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Protocolo;
      vRecibo   := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.Recibo;
      vCaminhoXML := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].NomeArq;
      vDataHora  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.dhRecbto;

      vChaveNfe := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].chDFe;

      if not(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt = EmptyStr) then
        vProcolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].nProt
      else
        vProcolo  := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.Protocolo;
    except
      vCodigoRetorno := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.cStat;
      vMsgRetorno := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Enviar.xMotivo;
    end;

    if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := vCodigoRetorno;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := vMsgRetorno;
    //DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString := vChaveNfe;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT.AsString := vProcolo;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_RECIBO.AsString := vRecibo;

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString <> '65') then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := (FormatDateTime('yyyymm',getNow) + '\NFe\' + ExtractFileName(vCaminhoXML))
    else
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT.AsString := (FormatDateTime('yyyymm',getNow) + '\NFCe\' + ExtractFileName(vCaminhoXML));

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS.AsDateTime := vDataHora;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_XML.AsString := DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].XML;

    // Salvar XML
    if not(DirectoryExists(TGlobal.GetInstance.EmpnCaminhoNFe + FormatDateTime('yyyymm',getNow) + '\NFe\')) then
      CreateDir(TGlobal.GetInstance.EmpnCaminhoNFe + FormatDateTime('yyyymm',getNow) + '\NFe\');

    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.Items[0].GravarXML('', TGlobal.GetInstance.EmpnCaminhoLOG);

    // Atualizar Status NF
    if (vCodigoRetorno = 0) then
      UclassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,'V', DMOrcamento.fdtrnsOrcamento)
    else
      UclassNotaFiscalEmitida.AtualizarStatusNotaFiscal(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,'T', DMOrcamento.fdtrnsOrcamento);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF.AsString := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO.AsString + '.PDF';

     // Salvar PDF
    DMNotaFiscalEmitida.ACBrNFeNota.NotasFiscais.ImprimirPDF;

    // Gravar Codigo erro
    if (DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Count > 0) then
    begin
      if not(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.State in [dsEdit, dsInsert]) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFE.Edit;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].cStat;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString := DMNotaFiscalEmitida.ACBrNFeNota.WebServices.Retorno.NFeRetorno.ProtDFe.Items[0].xMotivo;
    end;
  end;
end;

procedure TFrmMovOrcamento.VerificaCxInicioDia(pVerifica: Boolean; vMostaCxIni: Boolean = False);
var
  vDataMovimento: TDate;
  vDiferencaData, vCaixaPadrao: integer;
  objGravarDia: TGravarIniciarDia;
begin
  //Verifico se posso iniciar o dia
  //abrir configuração caixa pdv
  UClassFechamentoCaixa.AbrirQueryConf;
  vCxAberto := False;
  HabilitarBotoesCaixa;
  vCaixaPadrao := 0;

  vDiaIniciadoCx := UClassFechamentoCaixa.VerificaSeDiaIniciadoCx(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
  try

    if ((DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL.AsString = 'S') and (TGlobal.GetInstance.EmpTipoEmpresa <> 'H')) then
    begin

      if ((vDiaIniciadoCx.CxDtCaixa < getDate) and (vDiaIniciadoCx.CxDiaFechado = 'N')) then
      begin
        if (MessageDlg('O caixa não foi fechado. Deseja fechar?', mtConfirmation, mbYesNo, 0) = mrYes)
        then
        begin
          FechamentodeCaixa1Click(Self);
          vDiaIniciadoCx.CxDiaFechado := 'S';
        end
        else
        begin
          vDiaIniciadoCx.CxDiaFechado := 'S';
          Exit;
        end;
      end
      else
      if ((vDiaIniciadoCx.CxDtCaixa <= getDate) and ((vDiaIniciadoCx.CxDiaFechado = 'S') or (vDiaIniciadoCx.CxDiaFechado = EmptyStr))) then
      begin
        if vMostaCxIni = False then
        begin
          if (MessageDlg('O caixa não foi iniciado. Deseja abrir?', mtConfirmation, mbYesNo, 0) = mrYes)
          then
          begin
            objGravarDia := TGravarIniciarDia.Create;

            objGravarDia.CxCaixa := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
            objGravarDia.CxDtCaixa := getDate;
            objGravarDia.CxFechado := 'N';
            objGravarDia.CxLocal := DMOrcamento.fdqryTB_ECFECF_DESCRICAO.AsString;

            UClassFechamentoCaixa.IncluirInicioDiaCx(objGravarDia, 'ABRINDO');

            vDiaIniciadoCx.CxDiaFechado := 'N';

            if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsInteger > 0) then
              vCaixaPadrao := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsInteger;

            UClassOrcamento.IncluirSuprimentoSagria(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger,
                                                    'S',
                                                    'DN',
                                                     'ABERTURA DO CAIXA',
                                                    vDiaIniciadoCx.CxValorSup,
                                                    vCaixaPadrao);

            //Se for no fast
            try
              UClassOrcamento.ImprimirSuprimentoSangria(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger,
                                                        'S',
                                                        'DINHEIRO',
                                                        'ABERTURA DO CAIXA',
                                                        vDiaIniciadoCx.CxValorSup);
            except
              exit;
            end;

          end
          else
          begin
            vDiaIniciadoCx.CxDiaFechado := 'S';
            Exit;
          end;
        end
        else
        begin
          vDiaIniciadoCx.CxDiaFechado := 'S';
          Exit;
        end;
      end
      else
      if ((vDiaIniciadoCx.CxDiaFechado = 'S') and (pVerifica = True)) then
      begin

        objGravarDia := TGravarIniciarDia.Create;

        objGravarDia.CxCaixa := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
        objGravarDia.CxDtCaixa := getDate;
        objGravarDia.CxFechado := 'N';
        objGravarDia.CxLocal := DMOrcamento.fdqryTB_ECFECF_DESCRICAO.AsString;

        UClassFechamentoCaixa.IncluirInicioDiaCx(objGravarDia, 'ABRINDO');

        //vDiaIniciadoCx.CxDiaFechado := 'N';

        if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsInteger > 0) then
          vCaixaPadrao := DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CX_PADRAO_SUPRIMENTO.AsInteger;

        UClassOrcamento.IncluirSuprimentoSagria(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger,
                                                'S',
                                                'DN',
                                                'ABERTURA DO CAIXA',
                                                vDiaIniciadoCx.CxValorSup,
                                                vCaixaPadrao);

        //Se for no fast
        try
          UClassOrcamento.ImprimirSuprimentoSangria(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger,
                                                    'S',
                                                    'DINHEIRO',
                                                    'ABERTURA DO CAIXA',
                                                    vDiaIniciadoCx.CxValorSup);
        except
          exit;
        end;
      end
      else
      begin
        if (pVerifica = True) then
        begin
          vCxAberto := True;
          if (vMostaCxIni = True) then //Quando clica em opções dar msg que já está aberto
            MessageDlg('Caixa do dia já está aberto.', mtInformation, [mbOK], 0);
          exit;
        end;
      end;
    end
    else
      vCxAberto := True;
  finally
    if (DMFechamentoCaixa.fdqryTB_FX_CX_CONFIGFCG_CONTROLAR_SALDO_INICIAL.AsString = 'S') then
    begin
      if not(vDiaIniciadoCx.CxDiaFechado = EmptyStr) then
        vCxAberto := (vDiaIniciadoCx.CxDiaFechado = 'N');
    end;

    if ((TGlobal.GetInstance.EmpTipoEmpresa = 'B') and (vDiaIniciadoCx.CxDiaFechado = EmptyStr)) then
    begin
      vDiaIniciadoCx.CxDiaFechado := 'N';
      vCxAberto := (vDiaIniciadoCx.CxDiaFechado = 'N');
    end;

    HabilitarBotoesCaixa;
  end;
end;

procedure TFrmMovOrcamento.VerificaStatusSEFAZ;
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

procedure TFrmMovOrcamento.ZerarTempo;
begin
  vTimePreparacao := StrToTime('00:00:' + FormatFloat('00', DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger));
end;

procedure TFrmMovOrcamento.EmitirSuprimentoSangria(pTipo: string);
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
    FrmOrcamentoSuprimentoSangria := TFrmOrcamentoSuprimentoSangria.Create(Self, '', ParametroAberturaSupSan);
    if (FrmOrcamentoSuprimentoSangria.ShowModal = mrOk) then
    begin
      MessageDlg(ParametroAberturaSupSan.pString01 + ' emitido com sucesso.' , mtWarning, [mbOk], 0);
    end;
  finally
    FreeAndNil(FrmOrcamentoSuprimentoSangria);
  end;
end;

procedure TFrmMovOrcamento.EnviarLoteNFCe();
var
  vStatusAnt: string;
  AberturaNF: TParametro;
  vMensagemErro: string;
  vRegistro, vQtdeSel, vQtdeTrans: Integer;
  vDestinatario: string;
begin
  //Salvo o status para poder cancelar
  vStatusAnt := DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString;
  vRegistro := 0;
  vQtdeSel := 0;
  vQtdeTrans := 0;

  vMensagemErro := EmptyStr;
  DMOrcamento.fdqryLISTA_ORCAMENTO.DisableControls;
  DMOrcamento.fdqryLISTA_ORCAMENTO.First;
  // Preencher NF-e
  try
    while not(DMOrcamento.fdqryLISTA_ORCAMENTO.Eof) do
    begin
      if ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE.AsString = 'S') and
         ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'D') or
          (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'A') or
          (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'G') or
          (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'V') or
          (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = EmptyStr)))
      then
      begin
        vQtdeSel := vQtdeSel + 1;

        if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = 'C') then
          raise Exception.Create('NFC-e Cancelada.');

        if not(UClassOrcamento.VerificarSeOrcamentoTemPgto(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger) > 0) then
          raise Exception.Create('Pré-Venda sem pagamento.');

        if (TGlobal.GetInstance.EmpCrt = 99) then
        begin
          UClassOrcamento.AbrirQueryPreVendaDadosFiscais(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger);
          if (DMOrcamento.fdqryLISTA_DADOS_FISCAIS.RecordCount > 0) then
          begin
            try
              frmManOrcamentoDadosFiscais := TFrmManOrcamentoDadosFiscais.Create(Self, 'V', ParametroAbertura);
              if (FrmManOrcamentoDadosFiscais.ShowModal = mrOk) then
              begin
                DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
                cxgrdCadastro.SetFocus;
                DMOrcamento.fdqryLISTA_ORCAMENTO.Filtered := False;
                btnNFe.Enabled := True;
                vTransmitindo := False;
                //Habilita pendencias
                HabilitaDesabilitaPendencias;
                Exit;
              end;
            finally
              DMOrcamento.fdqryLISTA_DADOS_FISCAIS.Close;
              frmManOrcamentoDadosFiscais.Release;
            end;
          end;
        end;

        //if (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString = EmptyStr) then
        if (DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsString = EmptyStr) then
        begin
          TransmitirNFCe(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger,
                         DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger,
                         'LOTE');

          FrmLoadingNFCe.mmoResposta.Lines.Add(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsString +
                                               ' - ' +
                                               DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString);

          UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');
          AberturaNF.pString10 := EmptyStr;
        end
        else
        begin
          if (UClassOrcamento.VerificarSeTemItemNaNFCe(DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger,
                                                       DMOrcamento.fdqryLISTA_ORCAMENTONF_SERIE.AsInteger) > 0)
          then
          begin
            if ((DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'T') and
               (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'E') and
               (DMOrcamento.fdqryLISTA_ORCAMENTONF_STATUS.AsString <> 'C'))
            then
            begin
              if (DMOrcamento.fdqryLISTA_ORCAMENTONF_MODELO.AsString = '65') then
              begin
                if (DMOrcamento.fdqryLISTA_ORCAMENTONFE_FORMA_EMISSAO.AsString <> '9') then
                begin
                  if ((DMOrcamento.fdqryLISTA_ORCAMENTONF_DATA_SAIDA.AsDateTime <> getDate) or
                      (DMOrcamento.fdqryLISTA_ORCAMENTONF_DT_EMISSAO.AsDateTime <> getDate) or
                      (DMOrcamento.fdqryLISTA_ORCAMENTONF_HORA_SAIDA.AsDateTime <> GetTime))
                  then
                    UClassOrcamento.AtualizaDataHoraNFCe(DMOrcamento.fdqryLISTA_ORCAMENTONF_ID.AsInteger);
                end;
              end;
            end;
          end;

          FrmLoadingNFCe.lblAguarde.Caption := 'Aguarde... Transmitindo ' +
                                               IntToStr(vQtdeSel) +
                                               ' de ' +
                                               IntToStr(UClassOrcamento.RetornaQtdeSelecionado) +
                                               sLineBreak +
                                               'Total transmitido ' +
                                               IntToStr(vQtdeTrans) +
                                               ' de ' +
                                               IntToStr(UClassOrcamento.RetornaQtdeSelecionado);
          FrmLoadingNFCe.lblAguarde.Refresh;

          try
            AberturaNF.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL.AsInteger;
            AberturaNF.pString10 := 'LOTE';

            //FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', AberturaNF);
            UClassNotaFiscalEmitida.IniciarCadastro('NFE', AberturaNF);

            FrmLoadingNFCe.mmoResposta.Lines.Add(IntToStr(vQtdeSel) + ' - Transmitindo NFC-e: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsString);
            TransmitirLote;

            FrmLoadingNFCe.mmoResposta.Lines.Add(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsString + ' - ' +
                                                 DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO.AsString);

            if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO.AsInteger = 100) then
            begin
              vQtdeTrans := vQtdeTrans + 1;
              FrmLoadingNFCe.lblAguarde.Caption := 'Aguarde... Transmitindo ' +
                                                   IntToStr(vQtdeSel) +
                                                   ' de ' +
                                                   IntToStr(DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount) +
                                                   sLineBreak +
                                                   'Total transmitida ' +
                                                   IntToStr(vQtdeTrans) +
                                                   ' de ' +
                                                   IntToStr(DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount);
              FrmLoadingNFCe.lblAguarde.Refresh;
            end;

            FrmLoadingNFCe.mmoResposta.Lines.Add('');
          finally
            UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'NFE');
            AberturaNF.pString10 := EmptyStr;
          end;
        end;

        //Atualiza o status da comanda
        UClassNotaFiscalEmitida.AlterarStatusPreVenda(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger,
                                                      'I',
                                                      DMOrcamento.fdtrnsOrcamento);

      end;

      FrmLoadingNFCe.lblAguarde.Refresh;

      DMOrcamento.fdqryLISTA_ORCAMENTO.Next;
    end;

    if (vQtdeSel = 0) then
      vMensagemErro := 'Nenhum registro foi selecionado - VERIFIQUE!';

    if (vMensagemErro <> EmptyStr) then
      MessageDlg(vMensagemErro, mtWarning, [mbOk], 0);

  finally
    if (vRegistro > 0) then
      DMOrcamento.fdqryLISTA_ORCAMENTO.Locate('ORC_ID', vRegistro);

    DMOrcamento.fdqryLISTA_ORCAMENTO.EnableControls;
  end;
end;

end.
