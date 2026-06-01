unit UManPedidoVenda;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.Graphics,
  Vcl.ExtCtrls, ACBrCEP, System.Variants,
  cxContainer, cxEdit,
  Data.DB, cxGridLevel,
  cxGridDBTableView, cxGrid, cxMemo,
  cxDBEdit, JvDBControls, JvCombobox,
  JvDBCombobox, Vcl.Mask, cxTextEdit, UManCliente, UDMCliente, UManFormaPagto,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, JvToolEdit, JvExStdCtrls, JvBaseEdits,
  cxCurrencyEdit, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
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
  dxSkinscxPCPainter, cxGridBandedTableView, cxCheckBox, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, cxGridCustomPopupMenu, cxGridPopupMenu, cxGridExportLink, Winapi.ShellAPI,
  System.ImageList, Vcl.DBCtrls, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons, UClassEndereco, UDMEndereco, UManEndereco,
  cxCalendar, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, dxSkinWXI, dxUIAClasses;

type
  TFrmManPedidoVenda = class(TFrmManPadrao)
    grpInformacoes: TGroupBox;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pmOpcoes: TPopupMenu;
    Exportar1: TMenuItem;
    ImprimirDados: TMenuItem;
    ExportarrExcel: TMenuItem;
    ExportarTexto1: TMenuItem;
    ExportarHTML: TMenuItem;
    ExpandirAgrupamentos1: TMenuItem;
    FecharGrupos1: TMenuItem;
    SalvarGrade1: TMenuItem;
    RestaurarGradeDefault1: TMenuItem;
    ilImagem: TImageList;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    grpCabecalho: TGroupBox;
    lbl12: TLabel;
    lbl20: TLabel;
    lbl5: TLabel;
    btnOrcamento: TSpeedButton;
    dbcbbPEV_STATUS: TJvDBComboBox;
    dbedtPEV_ID: TcxDBTextEdit;
    dbedtPEV_DT_EMISSAO: TJvDBDateEdit;
    btnPlano: TcxButton;
    pnlItens: TPanel;
    pnlControlesItens: TPanel;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbndtblvwItensPedidoBandedTableView1: TcxGridBandedTableView;
    cxgrdbtblvwGrade: TcxGridDBTableView;
    cxgrdbtblvwGradePEVG_GRADE: TcxGridDBColumn;
    cxgrdbtblvwGradeGRA_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGradePEVG_QUANTIDADE: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbclmnItensPRO_CO_PROCEDIMENTO: TcxGridDBColumn;
    cxgrdbclmnItensPRO_NO_PROCEDIMENTO: TcxGridDBColumn;
    cxgrdbclmnItensPRO_TP_COMPLEXIBILIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPRO_TP_SEXO: TcxGridDBColumn;
    cxgrdbclmnItensPRO_STATUS: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmnItensPEVI_VALOR_TOTAL: TcxGridDBColumn;
    dbcbbPEV_TABELA_PRECO: TcxDBLookupComboBox;
    lbl6: TLabel;
    dbedtFC_TOTAL_NOTA: TcxDBCurrencyEdit;
    lbl13: TLabel;
    pmPlano: TPopupMenu;
    mniNovoPlano: TMenuItem;
    mniEditarPlano: TMenuItem;
    pmCliente: TPopupMenu;
    mniNovoCliente: TMenuItem;
    mniEditarCliente: TMenuItem;
    pmTipoGuia: TPopupMenu;
    mniNovoTipoGuia: TMenuItem;
    mniEditarTipoGuia: TMenuItem;
    pmMedico: TPopupMenu;
    mniNovoMedico: TMenuItem;
    mniEditarMedico: TMenuItem;
    pmFormaPgto: TPopupMenu;
    mniNovoFormaPgto: TMenuItem;
    mniEditarPgto: TMenuItem;
    pgcCliente: TPageControl;
    tsClienteCadastro: TTabSheet;
    pnlCliente: TPanel;
    tsDadosCliente: TTabSheet;
    pnlDadosDigitados: TPanel;
    grpCliente: TGroupBox;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl7: TLabel;
    lbl26: TLabel;
    dbedtPEV_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtPEV_IE_RG: TcxDBTextEdit;
    dbedtPEV_UF: TcxDBTextEdit;
    dbedtPEV_BAIRRO: TcxDBTextEdit;
    dbedtPEV_NUMERO: TcxDBTextEdit;
    dbedtPEV_ENDERECO: TcxDBTextEdit;
    grp1: TGroupBox;
    cxButton1: TcxButton;
    dbedtPEV_CLIENTE: TJvDBComboEdit;
    lbl171: TLabel;
    Label1: TLabel;
    dbedtPEV_DEPENDENTE: TJvDBComboEdit;
    cxButton2: TcxButton;
    cbbPEV_CLIENTE1: TcxDBLookupComboBox;
    cbbPEV_DEPENDENTE1: TcxDBLookupComboBox;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl81: TLabel;
    lbl10: TLabel;
    dbcbbPEV_FORNECEDOR: TcxDBLookupComboBox;
    btnTipoGuia: TcxButton;
    btnMedico: TcxButton;
    dbcbbPEV_FORMA_PAGAMENTO: TcxDBLookupComboBox;
    btnFormaPgto: TcxButton;
    dbcbbPEV_PARCELAS: TJvDBComboBox;
    dbcbbPEV_TIPO_GUIA: TcxDBLookupComboBox;
    cbbPEV_CIDADE: TcxDBLookupComboBox;
    dbedtPEV_CEP: TcxDBMaskEdit;
    lbl1: TLabel;
    pmDependente: TPopupMenu;
    mniNovoDependente: TMenuItem;
    mniEditarDependente: TMenuItem;
    cxdbmskdtPEV_CNPJ_CPF: TcxDBMaskEdit;
    edtCli_Nome_RazaoSocial: TcxTextEdit;
    Label2: TLabel;
    imgAtencao: TImage;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEExit(Sender: TObject);
    procedure dbedtPEV_CLIENTEButtonClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnLancarItensClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure btnBoletoClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure SalvarGrade1Click(Sender: TObject);
    procedure RestaurarGradeDefault1Click(Sender: TObject);
    procedure ImprimirDadosClick(Sender: TObject);
    procedure ExportarrExcelClick(Sender: TObject);
    procedure ExportarTexto1Click(Sender: TObject);
    procedure ExportarHTMLClick(Sender: TObject);
    procedure ExpandirAgrupamentos1Click(Sender: TObject);
    procedure FecharGrupos1Click(Sender: TObject);
    procedure btnOrcamentoClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure dbedtPEV_CLIENTEEnter(Sender: TObject);
    procedure mniNovoPlanoClick(Sender: TObject);
    procedure mniNovoClienteClick(Sender: TObject);
    procedure mniNovoTipoGuiaClick(Sender: TObject);
    procedure mniNovoMedicoClick(Sender: TObject);
    procedure mniNovoFormaPgtoClick(Sender: TObject);
    procedure mniEditarPlanoClick(Sender: TObject);
    procedure mniEditarClienteClick(Sender: TObject);
    procedure mniEditarTipoGuiaClick(Sender: TObject);
    procedure mniEditarMedicoClick(Sender: TObject);
    procedure mniEditarPgtoClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbcbbPEV_TABELA_PRECOPropertiesEditValueChanged(Sender: TObject);
    procedure dbedtPEV_CEPExit(Sender: TObject);
    procedure mniNovoDependenteClick(Sender: TObject);
    procedure mniEditarDependenteClick(Sender: TObject);
    procedure dbedtPEV_DEPENDENTEButtonClick(Sender: TObject);
    procedure cbbPEV_CLIENTE1Exit(Sender: TObject);
    procedure dbcbbPEV_TABELA_PRECOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cxdbmskdtPEV_CNPJ_CPFExit(Sender: TObject);
    procedure dbedtPEV_RSOCIAL_NOMEExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure PedirLiberacao(pMsg: string = '');
    procedure AbrirFormularioManutencaoItem;
    procedure CarregarDadosCidade;
    procedure CarregarDadosCliente;
    procedure CarregarDadosEmpresa;

  public
    { Public declarations }
  end;

var
  FrmManPedidoVenda: TFrmManPedidoVenda;
  vAcaoItem, vAcaoOP: string;
  vAcaoEntrega: string;
  vAjustarCliente, vAjustarFormaPagto, vTipoTabela: string;
  vAjusteCliente, vAjusteFormaPagto: Currency;
  vFormaPgto: Integer;
  vClientePermiteDesconto: string;
  vBloquearEstoque, vClienteBloqueado, vFimContrato: Boolean;
  vControleCliente, vControleNatOp: integer;

implementation

{$R *.dfm}

uses UClassPedidoVenda, UDMPedidoVenda, UClassGlobal, UClassCliente,
  UntPesquisar, UClassFormaPagto, UDMVendedor, UDMFormaPagto,
  UClassBoleto, UDMBoleto, UManBoletoConf,
  UClassTabelaPreco, UDMTabelaPreco, UManTabelaPreco,
  UClassAuditoria, UCadBoletoConf, UClassCaixa, UDMCaixa,
  UDMBase, UManLiberacaoSenha,
  UClassUsuario, UClassColaborador, UDMColaborador, UDMAuditoria, UDMDiversos,
  UDMFornecedor, UManTipoGuia, UManFornecedor, UManPedidoVendaItem, UClassDependente, UDMCidade, UManDependente, UClassCidade, UClassRegistroUtilizado;

procedure TFrmManPedidoVenda.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (vTipoTabela = 'S') then
  begin
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, ''))) then
      raise Exception.Create(mensagem);
  end;

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;

  try
    vAberturaItem.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    vAberturaItem.pInteger02 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA.AsInteger;
    FrmManPedidoVendaItem := TFrmManPedidoVendaItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManPedidoVendaItem.ShowModal;
  finally
    FrmManPedidoVendaItem.Release;
  end;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;

  UClassPedidoVenda.CalcularValorPedidoVenda(Acao);

  if ((Acao = 'I') or (Acao = 'A')) then
  begin
    UClassPedidoVenda.CalcularValorPedidoVenda(Acao);
  end;

  AjustarControlesTela('ITENS');

  cxgrdItensPedido.SetFocus;
end;

procedure TFrmManPedidoVenda.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais

  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'DP') or (Acao = 'A'));

  grpInformacoes.Enabled := ((Acao = 'I') or (Acao = 'DP') or (Acao = 'A'));

  // Itens
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));

  // Habilitar controles conforme Configuração
  cxgrdbtblvwItens.OptionsData.Editing         := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP.AsString = 'S');
  cxgrdbtblvwItens.OptionsSelection.CellSelect := (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_GERAR_OP.AsString = 'S');

  btnOrcamento.Enabled := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O');

  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
    btnOrcamento.Hint := 'Alterar para Orçamento'
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
    btnOrcamento.Hint := 'Alterar para Pedido de Venda';

  tsDadosCliente.TabVisible := vTipoTabela = 'N';
  tsClienteCadastro.TabVisible := not(vTipoTabela = 'N');

  if (pSituacao = 'SHOW') then
  begin
    vBloquearEstoque := False;

    CarregarDadosCliente;
    CarregarDadosCidade;
    CarregarDadosEmpresa;

    btnOrcamento.Enabled := (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O');

    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
      btnOrcamento.Hint := 'Alterar para Orçamento'
    else
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
      btnOrcamento.Hint := 'Alterar para Pedido de Venda';

    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BOTAO_IMPRESSAO_OS.AsString <> 'S') then
      btnConfirmar.Enabled := (Acao <> 'I')
    else
      btnConfirmar.Enabled := True;

    if (Acao = 'I') then
      dbcbbPEV_TABELA_PRECO.SetFocus;

    if (Acao = 'A') then
      btnIncluirItem.SetFocus;

  end
  else
  if (pSituacao = 'ITENS') then
  begin
    btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
    cxgrdItensPedido.SetFocus;


    if vFimContrato then
    begin
      btnCancelar.Enabled := True;
      btnConfirmar.Enabled := False;
    end
    else
    begin
      btnCancelar.Enabled := (Acao <> 'A');
      btnConfirmar.Enabled := True;
    end;

  end;
end;

procedure TFrmManPedidoVenda.PedirLiberacao(pMsg: string = '');
begin
  if (Assigned(FrmManLiberacaoSenha)) then
    Exit;

  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
  FrmManLiberacaoSenha.lblMsg.Caption := pMsg;
  FrmManLiberacaoSenha.Refresh;
  try
    if (FrmManLiberacaoSenha.ShowModal = mrOk) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_USUARIO_LIBERACAO.AsInteger  := FrmManLiberacaoSenha.vUsuarioLiberacao;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_SENHA_LIBERACAO.AsInteger    := FrmManLiberacaoSenha.vSenhaId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DT_LIBERACAO.AsDateTime      := getNow;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A';
    end
    else
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'B';

  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end
end;

procedure TFrmManPedidoVenda.btnBoletoClick(Sender: TObject);
var
  vStatusNF: string;
  vBoletoConf: integer;
begin
  inherited;
  try
    // Boletos
    vBoletoConf := UClassBoleto.RetornarConfiguracaoPadrao();
    if (vBoletoConf = 0) then
    begin
      if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
        try
          FrmCadBoletoConf.ShowModal;
        finally
          FreeAndNil(FrmCadBoletoConf);
        end;
      end
      else
        Exit;
    end;
    try
      UClassPedidoVenda.GerarBoletos(vBoletoConf);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      end;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'A', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
  end;
end;

procedure TFrmManPedidoVenda.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TFrmManPedidoVenda.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;;
end;

procedure TFrmManPedidoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Guia?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.btnConfirmarClick(Sender: TObject);
var
  vTabelaPreco : TTabelaPreco;
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR'))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Guia?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Guia?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    if True then

    //pega valor lookupcombobox
    try
      vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(dbcbbPEV_TABELA_PRECO.EditValue);

      if (vTabelaPreco.TbpId > 0) then
      begin
        if not(vTabelaPreco.TbpTipo = 'N') then
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CNPJ_CPF.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_IE_RG.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CEP.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_BAIRRO.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NUMERO.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CIDADE.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_UF.Clear;
        end
        else
        begin
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.Clear;
          DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE.Clear;
        end;
      end;
    Except
      //
    end;

    UClassPedidoVenda.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;;
end;

procedure TFrmManPedidoVenda.btnImportarClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
end;

procedure TFrmManPedidoVenda.btnIncluirClienteClick(Sender: TObject);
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

procedure TFrmManPedidoVenda.btnIncluirFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  vAberturaFormaPgto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
  end;
end;

procedure TFrmManPedidoVenda.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;;
end;

procedure TFrmManPedidoVenda.btnLancarItensClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'ITENS')))   then
      raise Exception.Create(mensagem);
    //Abro a tela de lancamento de itens
    AjustarControlesTela('ITENS');
    // Para Garantir gravação dos dados da capa da Nota fiscal
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDA.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Post;
    if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
      DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;
    // 6 - Colocar o dataset em modo de edição
    DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Edit;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.AlterarSelecaoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger, 'S');
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.btnOrcamentoClick(Sender: TObject);
begin
  inherited;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'O') then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'A'
  else
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString = 'A') then
    DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_STATUS.AsString := 'O';
  AjustarControlesTela('');
end;

procedure TFrmManPedidoVenda.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;;
end;

procedure TFrmManPedidoVenda.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  dbedtPEV_UF.Clear;
  if (not (DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger > 0)) then
    exit;
  try
    vCidade := UClassCidade.RetornarDadosCidade(DMCliente.fdqryTB_CLIENTECLI_CIDADE.AsInteger, EmptyStr);
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      cbbPEV_CIDADE.SetFocus;
    end;

    dbedtPEV_UF.Text := vCidade.CidUF;
  finally
    FreeAndNil(vCidade);
  end;
end;

procedure TFrmManPedidoVenda.CarregarDadosCliente;
Var
  objCliente : TCliente;
  vMensagem: string;
  i, vTotParc: Integer;
begin
  vTotParc := 3;
  objCliente := TCliente.Create;
  try
    if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger > 0)) then
      exit;
    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger);

    {Caso não encontrar CLIENTE para o ID informado}
    if (objCliente.CliId = 0) then
    begin
      MessageDlg('Não existe Cliente cadastrado para o ID informado', mtWarning, [mbOK], 0);
      dbedtPEV_CLIENTE.Clear;
      dbedtPEV_CLIENTE.SetFocus;
      Exit;
    end;

    vClienteBloqueado := (objCliente.CliBloquearFuncionario = 'S');
    imgAtencao.Visible := (objCliente.CliBloquearFuncionario = 'S');
    vFimContrato := (objCliente.CliFimContrato = 'S');

    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_EMP_TITULAR.AsInteger := objCliente.CliGrupo;

      if (objCliente.CliEspecial = 'S') then
      begin

        vTotParc := 5;

        dbcbbPEV_PARCELAS.Items.Clear;
        dbcbbPEV_PARCELAS.Values.Clear;
        for i := 1 to vTotParc do
        begin
          dbcbbPEV_PARCELAS.Items.Add(IntToStr(i));   // Adiciona ao Items (texto visível)
          dbcbbPEV_PARCELAS.Values.Add(IntToStr(i));  // Adiciona ao Values (valor armazenado)
        end;
      end;
    end;

    CarregarDadosEmpresa;
  finally
    objCliente.Free;
  end;
end;

procedure TFrmManPedidoVenda.CarregarDadosEmpresa;
Var
  objCliente : TCliente;
  vMensagem: string;
begin

  objCliente := TCliente.Create;

  edtCli_Nome_RazaoSocial.Clear;

  try
    if (not (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_EMP_TITULAR.AsInteger > 0)) then
      exit;

    //Carregando o objeto cliente;
    objCliente := UClassCliente.RetornarDadosCliente(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_EMP_TITULAR.AsInteger);

    edtCli_Nome_RazaoSocial.Text := objCliente.CliRSocialNome;
  finally
    objCliente.Free;
  end;
end;

procedure TFrmManPedidoVenda.cbbPEV_CLIENTE1Exit(Sender: TObject);
begin
  inherited;
  dbedtPEV_CLIENTEExit(Self);
end;

procedure TFrmManPedidoVenda.cxdbmskdtPEV_CNPJ_CPFExit(Sender: TObject);
Var
  objCliente : TCliente;
begin
  objCliente := TCliente.Create;
  try
    if (not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CNPJ_CPF.AsString = EmptyStr)) then
    begin
      objCliente := UClassCliente.RetornarDadosCliente(0,
                                                       DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CNPJ_CPF.AsString);
    end;

    if (objCliente.CliId > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger := objCliente.CliId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.AsString := objCliente.CliRSocialNome;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_IE_RG.AsString:= objCliente.CliIeRg;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CEP.AsString:= objCliente.CliCep;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NUMERO.AsString:= objCliente.CliNumero;
      dbedtPEV_CEPExit(Self);
      dbcbbPEV_TIPO_GUIA.SetFocus;
    end;
  finally
    FreeAndNil(objCliente);
  end;
end;

procedure TFrmManPedidoVenda.dbcbbPEV_TABELA_PRECOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
 if ((key = VK_RETURN) or (Key = VK_TAB)) then
  begin
//    Key := 0;
//
//    if (vTipoTabela = 'N') then
//      dbedtPEV_RSOCIAL_NOME.SetFocus
//    else
//      dbedtPEV_CLIENTE.SetFocus;
  pgcCliente.SetFocus;
  end;

end;

procedure TFrmManPedidoVenda.dbcbbPEV_TABELA_PRECOPropertiesEditValueChanged(
  Sender: TObject);
var
  vTabelaPreco : TTabelaPreco;
begin
  inherited;
  //pega valor lookupcombobox
  try
    vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(dbcbbPEV_TABELA_PRECO.EditValue);

    if (vTabelaPreco.TbpId > 0) then
    begin
      vTipoTabela := vTabelaPreco.TbpTipo;
      tsDadosCliente.TabVisible := vTipoTabela = 'N';
      tsClienteCadastro.TabVisible := not(vTipoTabela = 'N');
    end;

    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := False;

    if (vTipoTabela = 'N') then
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filter := '((FPG_ESPECIE_MOEDA <> ''BL'') AND (FPG_ESPECIE_MOEDA <> ''MN''))'
    else
      DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filter := '(FPG_ESPECIE_MOEDA <> ''MN'')';

    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Filtered := True;
  Except
    //
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CEP.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ENDERECO.AsString    := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False)));
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_BAIRRO.AsString      := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False)));

        pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
        pEstado := DMBase.ACBrCEP.Enderecos[i].UF;

        if (pCidade = 'Diamante-Ubá') then
          pCidade := 'DIAMANTE';

        if (pCidade = EmptyStr) then
        begin
          pCidade := 'UBA';
          pEstado := 'MG';
        end;

        pCidade := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False)));

        //Procuro estado
        if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
        begin
          if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
          begin
            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CIDADE.AsString := DMCidade.fdqryLISTA_CIDADECID_NOME.AsString;
            DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_UF.AsString := DMCidade.fdqryLISTA_CIDADEEST_SIGLA.AsString;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_CLIENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa('C'), 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Clientes';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;

      if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE.AsInteger > 0) then
        DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;

      CarregarDadosCliente;
      UClassPedidoVenda.AbrirQueryDependentePedido(DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger);
      DMPedidoVenda.fdqryLISTA_DEPENDENTE.Refresh;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_CLIENTEEnter(Sender: TObject);
begin
  inherited;
  vControleCliente := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
end;

procedure TFrmManPedidoVenda.dbedtPEV_CLIENTEExit(Sender: TObject);
begin
  inherited;
  if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDA.Active) then
    exit;
  try

    CarregarDadosCliente;

    if not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE.AsInteger > 0) then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE.AsInteger := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;

    UClassPedidoVenda.AbrirQueryDependentePedido(StrToIntDef(dbedtPEV_CLIENTE.Text, 0));
    DMPedidoVenda.fdqryLISTA_DEPENDENTE.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_CLIENTEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtPEV_CLIENTE.text = EmptyStr) then
    dbedtPEV_CLIENTEButtonClick(self);
end;

procedure TFrmManPedidoVenda.dbedtPEV_DEPENDENTEButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa('D',
                                                                                DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger), 800, 600);
  FrmPesquisar.Caption := Self.Caption + 'Dependentes';
  try
    if frmPesquisar.ShowModal = mrOk then
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TFrmManPedidoVenda.dbedtPEV_RSOCIAL_NOMEExit(Sender: TObject);
Var
  objCliente : TCliente;
begin
  objCliente := TCliente.Create;
  try
    if (not(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.AsString = EmptyStr)) then
    begin
      objCliente := UClassCliente.RetornarDadosCliente(0,
                                                       EmptyStr,
                                                       EmptyStr,
                                                       False,
                                                       Trim(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.AsString));
    end;

    if (objCliente.CliId > 0) then
    begin
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger := objCliente.CliId;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CNPJ_CPF.AsString := objCliente.CliCnpjCpf;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_RSOCIAL_NOME.AsString := objCliente.CliRSocialNome;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_IE_RG.AsString:= objCliente.CliIeRg;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CEP.AsString:= objCliente.CliCep;
      DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_NUMERO.AsString:= objCliente.CliNumero;
      dbedtPEV_CEPExit(Self);
      dbcbbPEV_TIPO_GUIA.SetFocus;
    end;
  finally
    FreeAndNil(objCliente);
  end;
end;

procedure TFrmManPedidoVenda.ExpandirAgrupamentos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullExpand;
  cxgrdbtblvwItens.ViewData.Expand(True);
end;

procedure TFrmManPedidoVenda.ExportarHTMLClick(Sender: TObject);
begin
  inherited;
  ExportGridToHTML('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.html', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.html'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoVenda.ExportarrExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.xls', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.xls'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoVenda.ExportarTexto1Click(Sender: TObject);
begin
  inherited;
  ExportGridToText('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.txt', cxgrdItensPedido, False);
  ShellExecute(Handle, 'open', pchar('Itens Pedido ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString + '.txt'), nil, nil, SW_SHOW);
end;

procedure TFrmManPedidoVenda.FecharGrupos1Click(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwItens.DataController.Groups.FullCollapse;
  cxgrdbtblvwItens.ViewData.Collapse(True);
end;

procedure TFrmManPedidoVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassRegistroUtilizado.ExcluirRegistroUtilizado('GUIA', IntToStr(ParametroAbertura.pInteger01));
end;

procedure TFrmManPedidoVenda.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F2) and (btnIncluirItem.Enabled) and (btnIncluirItem.Visible)  then
    btnIncluirItem.Click
  else
  if (Key = VK_F3) and (btnAlterarItem.Enabled) and (btnAlterarItem.Visible) then
    btnAlterarItem.Click
  else
  if (Key = VK_F4) and (btnVisualizarItem.Enabled) and (btnVisualizarItem.Visible) then
    btnVisualizarItem.Click
  else
  if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible)  then
    btnExcluirItem.Click;
end;

procedure TFrmManPedidoVenda.FormShow(Sender: TObject);
begin
  inherited;
  try
    // Abrir layout Grade Salva
    if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
      cxgrdbtblvwItens.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
    //    .......................................................................................................................
    UClassPedidoVenda.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    UClassRegistroUtilizado.IncluirRegistroUtilizado('GUIA',
                                                     IntToStr(ParametroAbertura.pInteger01),
                                                     vAcaoManutencao);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPedidoVenda.ImprimirDadosClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinterLink1.PDFExportOptions.Title := 'Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
  dxComponentPrinterLink1.PDFExportOptions.DefaultFileName := 'Itens Pedido: ' + DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString;
  dxComponentPrinterLink1.Preview;
end;

procedure TFrmManPedidoVenda.mniNovoDependenteClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsString = EmptyStr)then
    raise Exception.Create('Cliente não informado, informe e tente novamente.');

  vAbertura.pInteger01 := 0;
  try
    vAbertura.pInteger02 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
    frmManDependente := TfrmManDependente.Create(Self, 'I', vAbertura);
    FrmManDependente.ShowModal;
  finally
    FrmManDependente.Release;
    DMPedidoVenda.fdqryLISTA_DEPENDENTE.Refresh;
  end;
end;



procedure TFrmManPedidoVenda.mniEditarClienteClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsString = EmptyStr)then
      Exit;
    vAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_CLIENTE.AsInteger;
    try
      FrmManCliente := TFrmManCliente.Create(Self, 'A', vAbertura);
      FrmManCliente.ShowModal;
    finally
      FrmManCliente.Release;
    end;
  finally
    DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Refresh;;
  end;
end;

procedure TFrmManPedidoVenda.mniEditarDependenteClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE.AsString = EmptyStr)then
      Exit;
    vAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_DEPENDENTE.AsInteger;
    try
      frmManDependente := TfrmManDependente.Create(Self, 'A', vAbertura);
      frmManDependente.ShowModal;
    finally
      frmManDependente.Release;
    end;
  finally
    DMPedidoVenda.fdqryLISTA_DEPENDENTE.Refresh;;
  end;
end;

procedure TFrmManPedidoVenda.mniEditarMedicoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORNECEDOR.AsString = EmptyStr)then
      Exit;
    vAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORNECEDOR.AsInteger;
    try
      FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAbertura);
      FrmManFornecedor.ShowModal;
    finally
      FrmManFornecedor.Release;
    end;
  finally
    DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;;
  end;
end;

procedure TFrmManPedidoVenda.mniEditarPgtoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsString = EmptyStr)then
      Exit;
    vAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO.AsInteger;
    try
      FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAbertura);
      FrmManFormaPagto.ShowModal;
    finally
      FrmManFormaPagto.Release;
    end;
  finally
    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Refresh;;
  end;
end;

procedure TFrmManPedidoVenda.mniEditarPlanoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsString = EmptyStr)then
      Exit;
    vAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO.AsInteger;
    try
      frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'A', vAbertura);
      frmManTabelaPreco.ShowModal;
    finally
      frmManTabelaPreco.Release;
    end;
  finally
    DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Refresh;;
  end;
end;

procedure TFrmManPedidoVenda.mniEditarTipoGuiaClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_GUIA.AsString = EmptyStr)then
      Exit;
    vAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_TIPO_GUIA.AsInteger;
    try
      frmManTipoGuia := TfrmManTipoGuia.Create(Self, 'A', vAbertura);
      frmManTipoGuia.ShowModal;
    finally
      frmManTipoGuia.Release;
    end;
  finally
    DMDiversos.fdqryPESQUISA_TIPO_GUIA.Refresh;;
  end;
end;

procedure TFrmManPedidoVenda.mniNovoClienteClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAbertura);
    FrmManCliente.ShowModal;
  finally
    FrmManCliente.Release;
    DMCliente.fdqryPESQUISA_CLIENTE.Refresh;
  end;
end;

procedure TFrmManPedidoVenda.mniNovoFormaPgtoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAbertura);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    DMFormaPagto.fdqryPESQUISA_FORMA_PAGTO.Refresh;
  end;
end;

procedure TFrmManPedidoVenda.mniNovoMedicoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'I', vAbertura);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
  end;
end;

procedure TFrmManPedidoVenda.mniNovoPlanoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    frmManTabelaPreco := TfrmManTabelaPreco.Create(Self, 'I', vAbertura);
    frmManTabelaPreco.ShowModal;
  finally
    frmManTabelaPreco.Release;
    DMTabelaPreco.fdqryPESQUISA_TABELA_PRECO.Refresh;
  end;
end;

procedure TFrmManPedidoVenda.mniNovoTipoGuiaClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    frmManTipoGuia := TfrmManTipoGuia.Create(Self, 'I', vAbertura);
    frmManTipoGuia.ShowModal;
  finally
    frmManTipoGuia.Release;
    DMDiversos.fdqryPESQUISA_TIPO_GUIA.Refresh;
  end;
end;

procedure TFrmManPedidoVenda.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
    AjustarControlesTela('');
//  else
//  if (pgcManutencao.ActivePage = tsAuditoria) then
//    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PEDIDO_VENDA', DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsString, DMPedidoVenda.fdtrnsPedidoVenda);
end;

procedure TFrmManPedidoVenda.RestaurarGradeDefault1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('ARQUIVO DE CONFIGURAÇÃO DELETADO', 2000);
    DeleteFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

procedure TFrmManPedidoVenda.SalvarGrade1Click(Sender: TObject);
begin
  inherited;
  try
    vHint := TGlobal.GetInstance.MensagemAviso('GRADE SALVA COM SUCESSO', 1500);
    if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
      CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

    cxgrdbtblvwItens.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');
  finally
    FreeAndNil(vHint);
  end;
end;

function TFrmManPedidoVenda.ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO', dbedtPEV_ID.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPEV_ID.SetFocus;
    Result := False;
    Exit;
  end;
  if (vTipoTabela = 'S') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtPEV_CLIENTE.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPEV_CLIENTE.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  if (vTipoTabela = 'N') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CLIENTE', dbedtPEV_RSOCIAL_NOME.Text)) then
    begin
      pgcCliente.ActivePage := tsDadosCliente;
      dbedtPEV_RSOCIAL_NOME.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO PLANO', dbcbbPEV_TABELA_PRECO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPEV_TABELA_PRECO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO GUIA', dbcbbPEV_TIPO_GUIA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPEV_TIPO_GUIA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'MÉDICO', dbcbbPEV_FORNECEDOR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPEV_FORNECEDOR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PAGAMENTO', dbcbbPEV_FORMA_PAGAMENTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPEV_FORMA_PAGAMENTO.SetFocus;
    Result := False;
    Exit;
  end;

  if (pSituacao = 'GRAVAR') then
  begin
    if (DMPedidoVenda.fdqryPEDIDO_VENDA_CONFIGPVC_BOTAO_IMPRESSAO_OS.AsString <> 'S') then
    begin
      if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
      begin
        mensagem := 'Guia deve possuir Procedimentos - VERIFIQUE';
        Result := False;
        Exit;
      end;
    end;

    if (vClienteBloqueado and (DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 150)) then
    begin
      mensagem := 'Valor da Guia não pode ser maior que R$150,00. - VERIFIQUE!';
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
