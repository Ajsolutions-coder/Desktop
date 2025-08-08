unit UManProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer, cxTextEdit, cxDBEdit,
  JvDBCombobox, Data.DB, cxGridLevel, cxGridCustomTableView, cxGridDBTableView,
  cxGrid, Vcl.Mask, JvBaseEdits, JvDBControls, Vcl.ExtDlgs, IniFiles,
  cxDBLookupComboBox,
  UDMProdGrupo, UDMProdSubGrupo, UntPesquisar,
  UManProdSubGrupo,
  cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxCheckBox, cxImageComboBox,
  Vcl.ImgList, dxGDIPlusClasses, JvToolEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxGridTableView, cxGridCustomView, cxMemo,
  JvExStdCtrls, JvCombobox, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, System.StrUtils, System.ImageList, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinscxPCPainter;

type
  TFrmManProduto = class(TFrmManPadrao)
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl5: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwAuditoria: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    lblStatus: TLabel;
    pnlTopo: TPanel;
    pnlTopoEsquerda: TPanel;
    grpDadosProduto: TGroupBox;
    lbl36: TLabel;
    lbl37: TLabel;
    lbl38: TLabel;
    lbl39: TLabel;
    btnAlterarSubgrupo: TSpeedButton;
    btnIncluirSubGrupo: TSpeedButton;
    btnPesquisarSubGrupo: TSpeedButton;
    lbl41: TLabel;
    lbl42: TLabel;
    btnAlterarGrupo: TSpeedButton;
    btnIncluirGrupo: TSpeedButton;
    btnPesquisarGrupo: TSpeedButton;
    lbl35: TLabel;
    btnAlterarLigacao: TSpeedButton;
    btnIncluirLigacao: TSpeedButton;
    btnPesquisarLigacao: TSpeedButton;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    dbcbbPRD_STATUS: TJvDBComboBox;
    dbcbbPRD_GRUPO: TcxDBLookupComboBox;
    dbcbbPRD_SUBGRUPO: TcxDBLookupComboBox;
    dbedtPRD_ID: TcxDBTextEdit;
    dbcbbPRD_TIPO_PRODUTO: TJvDBComboBox;
    dbcbbPRD_LIGACAO: TcxDBLookupComboBox;
    grpDadosVenda: TGroupBox;
    lbl43: TLabel;
    lbl44: TLabel;
    lbl32: TLabel;
    lbl20: TLabel;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    dbedtPRD_LUCRO: TJvDBCalcEdit;
    dbcbbPRD_UN_VENDA: TcxDBLookupComboBox;
    dbedtPRD_QTDE_CAIXA: TJvDBCalcEdit;
    grpDadosCompra: TGroupBox;
    lbl31: TLabel;
    lbl14: TLabel;
    lbl21: TLabel;
    lbl1: TLabel;
    dbcbbPRD_UN_COMPRA: TcxDBLookupComboBox;
    dbedtPRD_PRECO_CUSTO: TJvDBCalcEdit;
    dbedtPRD_CAIXA_MASTER: TJvDBCalcEdit;
    dbedtPRD_PRECO_CUSTO_LIQ: TJvDBCalcEdit;
    grpEstoque: TGroupBox;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    lbl56: TLabel;
    dbedtPRD_ESTOQUE_MINIMO_NF: TJvDBCalcEdit;
    dbedtPRD_ESTOQUE_MINIMO: TJvDBCalcEdit;
    dbcbbPRD_CONTROLA_ESTOQUE: TJvDBComboBox;
    dbedtESTOQUE_PRODUTO_NF4: TcxDBTextEdit;
    dbedtESTOQUE_PRODUTO3: TcxDBTextEdit;
    dbedtESTOQUE_RESERVADO: TcxDBTextEdit;
    pnl1: TPanel;
    pgcImagemCobBarrasPromocao: TPageControl;
    tsImagem: TTabSheet;
    pnlImagem: TPanel;
    pnlFoto: TPanel;
    imgProduto: TImage;
    btnLimparImagem: TBitBtn;
    btnCarregarImagem: TBitBtn;
    tsCodBarras: TTabSheet;
    pnlCodigoBar: TPanel;
    btnExcluirCodBarras: TSpeedButton;
    btnIncluirCodBarras: TSpeedButton;
    btnBarras: TSpeedButton;
    edtCodigoBarras: TcxTextEdit;
    dlgPictureProduto: TOpenPictureDialog;
    pgcICMS: TPageControl;
    tsRegimeNormal: TTabSheet;
    pnlICMSRegimeNormal: TPanel;
    lbl11: TLabel;
    lbl57: TLabel;
    btnAlterarCest: TSpeedButton;
    btnIncluirCest: TSpeedButton;
    dbcbbPRDT_ICMS_CST: TJvDBComboBox;
    pnlCodigoBarras: TPanel;
    cxgrdCodigoBarras: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw2PRDC_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw2PRDC_PRINCIPAL: TcxGridDBColumn;
    cxgrdbtblvw2PRDC_CONVERSAO: TcxGridDBColumn;
    cxgrdlvl2: TcxGridLevel;
    dbedtPRDT_CEST: TJvDBComboEdit;
    lbl6: TLabel;
    dbcbbPRDT_TRIBUTACAO_ECF: TJvDBComboBox;
    dbedtPRDT_ICMS_ALIQ: TJvDBCalcEdit;
    lbl12: TLabel;
    lbl7: TLabel;
    btnCest: TBitBtn;
    lbl34: TLabel;
    dbedtPRD_NCM: TJvDBComboEdit;
    btnIncluirNCM: TSpeedButton;
    btnAlterarNCM: TSpeedButton;
    tsMovimentacao: TTabSheet;
    tsMovimentacaoNF: TTabSheet;
    pnlMovimentacoes: TPanel;
    pnlCabecalho: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    lblEstoque: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    dbedtPRD_ID2: TcxDBTextEdit;
    dbedtPRD_DESCRICAO2: TcxDBTextEdit;
    dbedtESTOQUE_PRODUTO: TJvDBCalcEdit;
    dbedtCUSTO_MEDIO: TJvDBCalcEdit;
    dbedtFC_VALOR_ESTOQUE: TJvDBCalcEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwMovProduto: TcxGridDBTableView;
    cxgrdbtblvwMovProdutoPRDM_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_TIPO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_DT_MOVIMENTO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoESTOQUE_ATUAL: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_HISTORICO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_CUSTO_UN: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_CUSTO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoPRDM_USUARIO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoUSU_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnl4: TPanel;
    pnl5: TPanel;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    dbedtPRD_ID4: TcxDBTextEdit;
    dbedtPRD_DESCRICAO4: TcxDBTextEdit;
    dbedtESTOQUE_PRODUTO_NF: TJvDBCalcEdit;
    dbedtCUSTO_MEDIO_NF: TJvDBCalcEdit;
    dbedtFC_VALOR_ESTOQUE_NF: TJvDBCalcEdit;
    cxgrdMovProdutoNF: TcxGrid;
    cxgrdbtblvwMovProdutoNF: TcxGridDBTableView;
    cxgrdbclmnMovProdutoNFPMNF_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_TIPO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_DT_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFESTOQUE_ATUAL: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_HISTORICO: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoNFPMNF_CUSTO_UN: TcxGridDBColumn;
    cxgrdbtblvwMovProdutoNFPMNF_CUSTO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFPMNF_USUARIO: TcxGridDBColumn;
    cxgrdbclmnMovProdutoNFUSU_NOME: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
//    Label4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCarregarImagemClick(Sender: TObject);
    procedure btnPesquisarSubGrupoClick(Sender: TObject);
    procedure btnIncluirSubGrupoClick(Sender: TObject);
    procedure btnAlterarSubgrupoClick(Sender: TObject);
    procedure dbedtPRD_LUCROExit(Sender: TObject);
    procedure dbedtPRD_PRECO_VENDAExit(Sender: TObject);
    procedure btnIncluirLigacaoClick(Sender: TObject);
    procedure btnAlterarLigacaoClick(Sender: TObject);
    procedure btnPesquisarLigacaoClick(Sender: TObject);
    procedure dbcbbPRD_TIPO_PRODUTOExit(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbcbbPRD_LIGACAOExit(Sender: TObject);
    procedure dbcbbPRD_GRUPOExit(Sender: TObject);
    procedure btnPesquisarGrupoClick(Sender: TObject);
    procedure btnIncluirGrupoClick(Sender: TObject);
    procedure btnAlterarGrupoClick(Sender: TObject);
    procedure dbcbbPRD_GRUPOEditing(Sender: TObject; var CanEdit: Boolean);
    procedure dbedtPRD_PRECO_CUSTOExit(Sender: TObject);
    procedure btnLimparImagemClick(Sender: TObject);
    procedure btnIncluirCodBarrasClick(Sender: TObject);
    procedure btnExcluirCodBarrasClick(Sender: TObject);
    procedure dbedtPRD_VALOR_PROMExit(Sender: TObject);
    procedure dbcbbPRD_STATUSExit(Sender: TObject);
    procedure dbcbbPRD_LIGACAOPropertiesEditValueChanged(Sender: TObject);
    procedure cxgrdbtblvwAuditoriaColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure dbedtPRD_DESCRICAOKeyPress(Sender: TObject; var Key: Char);
    procedure edtCodigoBarrasKeyPress(Sender: TObject; var Key: Char);
    procedure btnBarrasClick(Sender: TObject);
    procedure btnCestClick(Sender: TObject);
    procedure dbedtPRDT_CESTButtonClick(Sender: TObject);
    procedure dbedtPRD_NCMButtonClick(Sender: TObject);
    procedure dbedtPRD_NCMExit(Sender: TObject);
    procedure dbedtPRD_NCMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbPRDT_ICMS_CSTExit(Sender: TObject);
    procedure dbedtPRDT_CESTExit(Sender: TObject);
    procedure btnIncluirNCMClick(Sender: TObject);
    procedure btnAlterarNCMClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela();
    procedure CarregarDadosLigacao();
    procedure CarregarImagemProduto;
    procedure AtualizaStatus();
    procedure PintarMarkup();
    procedure EncontrarCest();
    procedure CarregarDadosNCM();
    procedure CarregarDadosCEST();

  public
    { Public declarations }
  end;

var
  FrmManProduto: TFrmManProduto;
  vAcaoChassi, vAcaoUnid, vAcaoGrade, vAcaoComposicao, vAcaoPromocao, vAcaoTabelaServ, vAcaoGradeIdent, vCardapioEntrada: string;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UClassAuditoria, UDMAuditoria,
  UClassProdLigacao, UManProdGrupo,  UClassProdSubGrupo, UDMBase,
  UManProdLigacao, UDMProdLigacao, UCadCEST, UClassCEST, UClassNCM, UDMCest, UManNCM;

procedure TFrmManProduto.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage   := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;
  grpDadosProduto.Enabled    := ((Acao = 'I') or (Acao = 'A'));
  grpDadosVenda.Enabled      := ((Acao = 'I') or (Acao = 'A'));
  grpDadosCompra.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  pnlCodigoBar.Enabled       := ((Acao = 'I') or (Acao = 'A'));
  btnCest.Visible            := ((Acao = 'I') or (Acao = 'A'));

  btnLimparImagem.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  btnCarregarImagem.Enabled   := ((Acao = 'I') or (Acao = 'A'));
  edtCodigoBarras.Enabled     := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirCodBarras.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirCodBarras.Enabled := ((Acao = 'I') or (Acao = 'A'));
//  btnIncluirCest.Visible := btnConfirmar.Visible;
//  btnIncluirCest.Enabled := btnConfirmar.Enabled;

  grpDadosCompra.Visible := (TGlobal.GetInstance.UsuVerCusto <> 'N');
  pgcImagemCobBarrasPromocao.ActivePage := tsCodBarras;

  // Custo
  dbcbbPRD_TIPO_PRODUTO.Enabled := ((Acao = 'I') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'N') or (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = EmptyStr));

  if ((Acao = 'A') or (Acao = 'V') or (Acao = 'E')) then
    CarregarImagemProduto;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  AtualizaStatus;

  dbedtPRD_PRECO_VENDA.Enabled := not(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0);
  dbedtPRD_LUCRO.Enabled := dbedtPRD_PRECO_VENDA.Enabled;

  if (Acao = 'I') then
    dbcbbPRD_TIPO_PRODUTO.SetFocus
  else
  if (Acao = 'A') then
    dbedtPRD_DESCRICAO.SetFocus;

  //Pintar Markup
  PintarMarkup;

  //Guardo o código do Cardapio
  vCardapioEntrada := DMProduto.fdqryTB_PRODUTOPRD_CODIGO_CARDAPIO.AsString;
end;

procedure TFrmManProduto.AtualizaStatus;
begin
  lblStatus.Caption := dbcbbPRD_STATUS.Text;
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'A') then
    lblStatus.Color   := $0044E140
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'I') then
    lblStatus.Color   := clRed
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'L') then
    lblStatus.Color   := clSilver
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString = 'P') then
    lblStatus.Color   := $00FF8000;
end;

procedure TFrmManProduto.btnCestClick(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmCadCEST, FrmCadCEST);
    FrmCadCEST.ShowModal;
  finally
    FreeAndNil(FrmCadCEST);
  end;
end;

procedure TFrmManProduto.btnAlterarGrupoClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger;
    try
      FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'A', vAberturaMarca);
      FrmManProdGrupo.ShowModal;
    finally
      FrmManProdGrupo.Release;
    end;
    DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
  finally
    dbcbbPRD_GRUPO.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarLigacaoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (DMProduto.fdqryTB_PRODUTO.State in [dsEdit, dsInsert]) then
    DMProduto.fdqryTB_PRODUTO.Post;
  if (DMProduto.fdtrnsProduto.Active) then
    DMProduto.fdtrnsProduto.CommitRetaining;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0))then
      Exit;
    vAberturaLigacao.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger;
    try
      FrmManProdLigacao := TFrmManProdLigacao.Create(Self, 'A', vAberturaLigacao);
      FrmManProdLigacao.ShowModal;
    finally
      FrmManProdLigacao.Release;
    end;
    DMProdLigacao.fdqryLISTA_LIGACAO.Refresh;
    DMProduto.fdqryTB_PRODUTO.Refresh;
    DMProduto.fdqryTB_PRODUTO.Edit;
    CarregarDadosLigacao;
  finally
    dbcbbPRD_LIGACAO.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_NCM.AsInteger > 0))then
      Exit;
    vAberturaNCM.pString01 := DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString;
    try
      FrmManNCM := TFrmManNCM.Create(Self, 'A', vAberturaNCM);
      FrmManNCM.ShowModal;
    finally
      FrmManNCM.Release;
    end;
  finally
    dbedtPRD_NCM.SetFocus;
  end;
end;

procedure TFrmManProduto.btnAlterarSubgrupoClick(Sender: TObject);
var
  vAberturaSubGrupo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.AsInteger > 0))then
      Exit;
    vAberturaSubGrupo.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.AsInteger;
    try
      FrmManProdSubGrupo := TFrmManProdSubGrupo.Create(Self, 'A', vAberturaSubGrupo);
      FrmManProdSubGrupo.ShowModal;
    finally
      FrmManProdSubGrupo.Release;
    end;
    DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Refresh;
  finally
    dbcbbPRD_SUBGRUPO.SetFocus;
    // Abrir lookups denovo (ManSubGrupo tem lookup para grupos e pode fechar a query de lookup de grupo)
    UClassProduto.AbrirQueryLookup;
  end;
end;

procedure TFrmManProduto.btnBarrasClick(Sender: TObject);
var
  i, fak, sum : Integer;
  vCodigo: string;
Begin
  inherited;
  sum := 0;
  vCodigo := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
  fak := Length(vCodigo);
  edtCodigoBarras.Text := EmptyStr;

  for i := 1 to Length(vCodigo) do
  begin
    if (fak mod 2) = 0 then
      sum := sum + (StrToInt(vCodigo[i])*1)
    else
      sum := sum + (StrToInt(vCodigo[i])*3);
    dec(fak);
  end;

  if (sum mod 10) = 0 then
    edtCodigoBarras.Text := vCodigo + '0'
  else
    edtCodigoBarras.Text := vCodigo + IntToStr(10-(sum mod 10));

  btnIncluirCodBarrasClick(Sender);
end;

procedure TFrmManProduto.btnIncluirGrupoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManProdGrupo := TFrmManProdGrupo.Create(Self, 'I', vAberturaLigacao);
    FrmManProdGrupo.ShowModal;
  finally
    FrmManProdGrupo.Release;
  end;
  // Refresh Grupo Incluído ficar Acessivel no Produto
  DMProdGrupo.fdqryLISTA_GRUPO.Refresh;
end;

procedure TFrmManProduto.btnIncluirCodBarrasClick(Sender: TObject);
var
  vProdCodBarras: TProdutoCodBarras;
begin
  inherited;
  if (edtCodigoBarras.Text = EmptyStr) then
    Exit;
  try
    try
      vProdCodBarras := UClassProduto.RetonarProdutoCodBarras(Trim(edtCodigoBarras.Text));
      try
        if (vProdCodBarras.PrdcProduto > 0) then
          raise Exception.Create('Código de Barras já pertence ao Produto de Código: ' + IntToStr(vProdCodBarras.PrdcProduto) + ' - VERIFIQUE');
      finally
        FreeAndNil(vProdCodBarras);
      end;

      UClassProduto.IncluirCodigoBarras(Trim(edtCodigoBarras.Text));
      UClassProduto.AbrirQueryCodBarras(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
      MessageDlg('Código Barras incluído com Sucesso!', mtInformation, [mbOk], 0);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
      end;
    end;
  finally
    edtCodigoBarras.SetFocus;
  end;
end;

procedure TFrmManProduto.btnIncluirLigacaoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManProdLigacao := TFrmManProdLigacao.Create(Self, 'I', vAberturaLigacao);
    FrmManProdLigacao.ShowModal;
  finally
    FrmManProdLigacao.Release;
  end;
  // Refresh Ligação Incluído ficar Acessivel no Produto
  DMProdLigacao.fdqryLISTA_LIGACAO.Refresh;
end;

procedure TFrmManProduto.btnIncluirNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  vAberturaNCM.pString01 := EmptyStr;
  try
    FrmManNCM := TFrmManNCM.Create(Self, 'I', vAberturaNCM);
    FrmManNCM.ShowModal;
  finally
    FrmManNCM.Release;
  end;
end;

procedure TFrmManProduto.btnIncluirSubGrupoClick(Sender: TObject);
var
  vAberturaSubGrupo: TParametro;
begin
  inherited;
  vAberturaSubGrupo.pInteger01 := 0;
  try
    FrmManProdSubGrupo := TFrmManProdSubGrupo.Create(Self, 'I', vAberturaSubGrupo);
    FrmManProdSubGrupo.ShowModal;
  finally
    FrmManProdSubGrupo.Release;
  end;
  // Refresh SubGrupo Incluído ficar Acessivel no Produto
  DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Refresh;
  // Abrir lookups denovo (ManSubGrupo tem lookup para grupos e pode fechar a query de lookup de grupo)
  UClassProduto.AbrirQueryLookup;
end;

procedure TFrmManProduto.btnLimparImagemClick(Sender: TObject);
begin
  inherited;
  DMProduto.fdqryTB_PRODUTOPRD_FOTO.Clear;
  imgProduto.Picture := nil;
end;

procedure TFrmManProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProduto.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnCarregarImagemClick(Sender: TObject);
var
  diretorio: string;
begin
  inherited;
  try
    diretorio := TGlobal.GetInstance.EmpcCaminhoFotosProd;
    if (diretorio = EmptyStr) then
      raise Exception.Create('Caminho das fotos deve ser informado no cadastro de empresa - Verifique');

    if not(DirectoryExists(diretorio)) then
      raise Exception.Create('Caminho das fotos informado não é válido - Verifique');

    if dlgPictureProduto.Execute then
    begin
      imgProduto.Picture.LoadFromFile(dlgPictureProduto.FileName);
      diretorio := diretorio + '\' + DMProduto.fdqryTB_PRODUTOPRD_ID.AsString +  ExtractFileExt(dlgPictureProduto.FileName);
      imgProduto.Picture.SaveToFile(diretorio);
      DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString + ExtractFileExt(dlgPictureProduto.FileName);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os produtos de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnExcluirCodBarrasClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Código de Barras do Produtos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassProduto.ExcluirCodigoBarrasProduto(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger, DMProduto.fdqryLISTA_CODIGO_BARRASPRDC_COD_BARRAS.AsString);
    DMProduto.fdqryLISTA_CODIGO_BARRAS.Refresh;
    MessageDlg('Código Barras excluído com Sucesso!', mtInformation, [mbOk], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.btnPesquisarSubGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.AsInteger := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsInteger;
      dbcbbPRD_SUBGRUPO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProduto.btnPesquisarGrupoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
      dbcbbPRD_GRUPO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProduto.btnPesquisarLigacaoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdLigacao.fdqryLISTA_LIGACAO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Ligação de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger := DMProdLigacao.fdqryLISTA_LIGACAOPLIG_ID.AsInteger;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProduto.CarregarDadosCEST;
var
  vCEST: TCEST;
begin
  if (dbedtPRDT_CEST.Text = EmptyStr) then
    Exit;
  vCEST := UClassCEST.RetornarDadosCEST(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString, DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCEST.CestCodigo = EmptyStr) then
      begin
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.Clear;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.Clear;
        dbedtPRDT_CEST.SetFocus;
        raise Exception.Create('CEST informado não Existe');
      end;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString := vCEST.CestNcm;
    end;
  finally
    FreeAndNil(vCEST);
  end;
end;

procedure TFrmManProduto.CarregarDadosLigacao;
var
  vLigacao: TProdLigacao;
begin
  if (dbcbbPRD_LIGACAO.Text = EmptyStr) then
    Exit;
  vLigacao := UClassProdLigacao.RetornarDadosLigacao(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vLigacao.PLigId = 0) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.Clear;
        dbcbbPRD_LIGACAO.SetFocus;
        raise Exception.Create('Ligação informado não Existe');
      end;
      DMProduto.fdqryTB_PRODUTOPRD_PRECO_VENDA.AsCurrency := vLigacao.PLigPrecoVenda;
      UClassProduto.CalcularLucro();
    end;
  finally
    FreeAndNil(vLigacao);
  end;
end;

procedure TFrmManProduto.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (dbedtPRD_NCM.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_NCM.Clear;
        dbedtPRD_NCM.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
      EncontrarCest;
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManProduto.CarregarImagemProduto;
var
  vArqImagem: String;
begin
  try
    vArqImagem := TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + DMProduto.fdqryTB_PRODUTOPRD_FOTO.AsString;
    imgProduto.Picture.LoadFromFile(vArqImagem);
  except
    //MessageDlg('Caminho da Imagem do Produto não foi encontrada!', mtWarning, [mbOK], 0);
  end;
end;

procedure TFrmManProduto.cxgrdbtblvwAuditoriaColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdbtblvwAuditoria.DataController.DataModeController.GridMode := False;
end;

procedure TFrmManProduto.dbcbbPRDT_ICMS_CSTExit(Sender: TObject);
begin
  inherited;
  EncontrarCest;
  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString = '00') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF.AsString := 'T'
  else
  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString = '60') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF.AsString := 'F'
  else
  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString = '40') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TRIBUTACAO_ECF.AsString := 'I';
end;

procedure TFrmManProduto.dbcbbPRD_GRUPOEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  // Alterou grupo limpa o sub grupo
  if (DMProduto.fdqryTB_PRODUTO.State in [dsInsert, dsEdit]) then
    DMProduto.fdqryTB_PRODUTOPRD_SUBGRUPO.Clear;
end;

procedure TFrmManProduto.dbcbbPRD_GRUPOExit(Sender: TObject);
begin
  inherited;
  // Se foi informado valor no Grupo
  if (DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger > 0) then
  begin
    // Fecha Query Lookup e SubGrupo e chama abrir query lookups para Abrir SubGrupos do Grupo informado
    DMProdSubGrupo.fdqryPESQUISA_SUB_GRUPO.Close;
    UClassProdSubGrupo.AbrirQueryPesquisa(DMProduto.fdqryTB_PRODUTOPRD_GRUPO.AsInteger);
    // Habilita SubGrupo e joga foco
    dbcbbPRD_SUBGRUPO.Enabled := True;
    btnPesquisarSubGrupo.Enabled := True;
    dbcbbPRD_SUBGRUPO.SetFocus;
  end
  else  // Se não foi informado Grupo
  begin
    // Desabilita SubGrupo e limpa Valor
    dbcbbPRD_SUBGRUPO.Enabled := False;
    btnPesquisarSubGrupo.Enabled := False;
  end;
end;

procedure TFrmManProduto.dbcbbPRD_LIGACAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosLigacao;
    UClassProduto.AtualizarStatusProduto(Acao);
    AtualizaStatus;
    dbedtPRD_PRECO_VENDA.Enabled := not(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0);
    dbedtPRD_LUCRO.Enabled := not(DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.AsInteger > 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbcbbPRD_LIGACAOPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if (dbcbbPRD_LIGACAO.Text = EmptyStr) then
      Exit;
    if (MessageDlg('Produto terá seu preço alterado. Confirma LIGAÇÃO do Produto?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      CarregarDadosLigacao;
      UClassProduto.AtualizarStatusProduto(Acao);
      AtualizaStatus;
    end
    else
    begin
      dbcbbPRD_LIGACAO.Text := EmptyStr;
      DMProduto.fdqryTB_PRODUTOPRD_LIGACAO.Clear;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbcbbPRD_STATUSExit(Sender: TObject);
begin
  inherited;
  UClassProduto.AtualizarStatusProduto(Acao);
  AtualizaStatus;
end;

procedure TFrmManProduto.dbcbbPRD_TIPO_PRODUTOExit(Sender: TObject);
begin
  inherited;
  // Definir Tipo Produto Tributos
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'S') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '09'
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'M') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '01'
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'U') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '07'
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'P') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '04';


  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
  begin
    if (MessageDlg('Confirma produto como Balança?', mtConfirmation, mbYesNo, 0) = mrNo) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'N';
      Exit;
    end;
    dbcbbPRD_TIPO_PRODUTO.Enabled := False;
    UClassProduto.IncluirProdutoNutricional(ParametroAbertura);
  end
  else
  // se for Veiculo habilita aba e inclui registro Query Produto Veiculos
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'V') then
  begin
    if (MessageDlg('Confirma produto como Veículo?', mtConfirmation, mbYesNo, 0) = mrNo) then
    begin
      DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString := 'N';
      Exit;
    end;
    dbcbbPRD_TIPO_PRODUTO.Enabled := False;
  end;
end;

procedure TFrmManProduto.dbedtPRDT_CESTButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCEST.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CEST';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString     := DMCEST.fdqryPESQUISA_CESTCEST_CODIGO.AsString;
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString := DMCEST.fdqryPESQUISA_CESTCEST_NCM.AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCEST.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRDT_CESTExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCEST;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_TRIBUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRD_DESCRICAOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManProduto.dbedtPRD_LUCROExit(Sender: TObject);
begin
  inherited;
  UClassProduto.CalcularPrecoVenda;
  PintarMarkup;
end;

procedure TFrmManProduto.dbedtPRD_NCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRD_NCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.dbedtPRD_NCMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((dbedtPRD_NCM.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtPRD_NCMButtonClick(Sender);
end;

procedure TFrmManProduto.dbedtPRD_PRECO_CUSTOExit(Sender: TObject);
begin
  inherited;
  if (Acao = 'A') then
  begin
    DMProduto.fdqryTB_PRODUTO.Refresh;
    DMProduto.fdqryTB_PRODUTO.Edit;
  end;
  UClassProduto.CalcularLucro;
  PintarMarkup;
end;

procedure TFrmManProduto.dbedtPRD_PRECO_VENDAExit(Sender: TObject);
begin
  inherited;
  UClassProduto.CalcularLucro;
  PintarMarkup;
end;

procedure TFrmManProduto.dbedtPRD_VALOR_PROMExit(Sender: TObject);
begin
  inherited;
  UClassProduto.AtualizarStatusProduto(Acao);
  AtualizaStatus;
end;

procedure TFrmManProduto.edtCodigoBarrasKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
//  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
//    key := #0;
end;

procedure TFrmManProduto.EncontrarCest;
var
  vCest: TCEST;
begin
  if (DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString = EmptyStr) and (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString <> EmptyStr) then
    Exit;
  vCest := UClassCEST.EncontrarCestNcm(DMProduto.fdqryTB_PRODUTOPRD_NCM.AsString);
  DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := vCest.CestCodigo;
  DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST_NCM.AsString := vCest.CestNcm;
end;

procedure TFrmManProduto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManProduto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_F2) and (btnCest.Enabled = True)) then
  begin
    btnCestClick(Self);
    Exit;
  end;
end;

procedure TFrmManProduto.FormShow(Sender: TObject);
var
  vCodigoProduto: integer;
  vTexto: String;
  vProduto: Tproduto;
begin
  vAction := 'act_Cad_Produto';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_PRODUTO', 'prd_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;

  if (TGlobal.GetInstance.EmpcInformarCodProduto = 'S') and (Acao = 'I') then
  begin
    vTexto := EmptyStr;
    if (inputQuery('Código Produto', 'Informe o Código', vTexto)) then
      vCodigoProduto := StrToIntDef(vTexto, 0)
    else
    begin
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;

    if not(vCodigoProduto > 0) then
    begin
      MessageDlg('Código não é valido.', mtWarning, [mbOk], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
      Exit;
    end;
    vProduto := UClassProduto.RetornarDadosProduto(vCodigoProduto);
    try
      if (vProduto.PrdID > 0) then
      begin
        MessageDlg('Já existem produto com código informado.', mtWarning, [mbOk], 0);
        podeFechar := True;
        PostMessage(Self.Handle, WM_CLOSE, 0, 0);
        Exit;
      end;
    finally
      FreeAndNil(vProduto);
    end;
    ParametroAbertura.pInteger01 := vCodigoProduto;
  end;

  try
    UClassProduto.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
    AjustarControlesTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProduto.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_PRODUTO', DMProduto.fdqryTB_PRODUTOPRD_ID.AsString, DMProduto.fdtrnsProduto);
  end
  else
  if (pgcManutencao.ActivePage = tsMovimentacao) then
  begin
    // Abrir Query Movimentação Produtos
    if not(DMProduto.fdqryLISTA_PRODUTO_MOV.Active) then
      UclassProduto.AbrirQueryMov(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end
  else
  if (pgcManutencao.ActivePage = tsMovimentacaoNF) then
  begin
    // Abrir Query Movimentação Produtos NF
    if not(DMProduto.fdqryLISTA_PRODUTO_MOV_NF.Active) then
      UclassProduto.AbrirQueryMovNF(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
  end
end;

procedure TFrmManProduto.PintarMarkup;
begin
  if ((TGlobal.GetInstance.EmpcMarkupMin > 0) and (TGlobal.GetInstance.EmpcMarkupMax > 0)) then
  begin
    if (DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsCurrency > TGlobal.GetInstance.EmpcMarkupMin) and
       (DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsCurrency <= TGlobal.GetInstance.EmpcMarkupMax)
    then
    begin
      dbedtPRD_LUCRO.Font.Style:= [fsBold];
      dbedtPRD_LUCRO.Color := $0000EAEA;
    end
    else
    if (TGlobal.GetInstance.EmpcMarkupMin >= DMProduto.fdqryTB_PRODUTOPRD_LUCRO.AsCurrency) then
    begin
      dbedtPRD_LUCRO.Font.Style:= [fsBold];
      dbedtPRD_LUCRO.Color := $009F9FFF;
    end
    else
    begin
      dbedtPRD_LUCRO.Font.Style:= [fsBold];
      dbedtPRD_LUCRO.Color := $00C1FF84;
    end;
  end;
end;

function TFrmManProduto.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMProduto.fdqryTB_PRODUTOPRD_STATUS.AsString <> 'I') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtPRD_DESCRICAO.Text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtPRD_DESCRICAO.SetFocus;
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

end.
