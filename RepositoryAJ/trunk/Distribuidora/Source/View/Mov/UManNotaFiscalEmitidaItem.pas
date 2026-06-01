unit UManNotaFiscalEmitidaItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, System.StrUtils,
  cxContainer, cxEdit, cxTextEdit, Vcl.Mask,
  JvDBControls, cxDBEdit,
  JvDBCombobox,
  cxDBLookupComboBox, UDMProduto, UManProduto, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxCurrencyEdit, JvExStdCtrls, JvCombobox,
  JvExMask, JvToolEdit, JvBaseEdits, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxCheckBox, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, System.IniFiles, Vcl.DBCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons,
  dxSkinWXI, dxUIAClasses, dxBarBuiltInMenu, cxPC;

type
  TFrmManNotaFiscalEmitidaItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label19: TLabel;
    Label2: TLabel;
    dbedtNFI_SEQUENCIA: TcxDBTextEdit;
    dbedtNFI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtNFI_QUANTIDADE: TJvDBCalcEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label12: TLabel;
    dbedtNFI_VALOR_UNITARIO: TJvDBCalcEdit;
    Label9: TLabel;
    Label11: TLabel;
    dbedtNFI_CFOP: TJvDBComboEdit;
    dbedtNFI_NCM: TJvDBComboEdit;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    Label23: TLabel;
    dbcbbNFI_TIPO_PRODUTO: TJvDBComboBox;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtNFI_UNIDADE: TJvDBComboEdit;
    lblConvUnidades: TLabel;
    edtDescricaoConversao: TcxTextEdit;
    lblQtdeMovEstoque: TLabel;
    dbedtNFI_QTDE_ESTOQUE: TJvDBCalcEdit;
    grpTotais: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl27: TLabel;
    dbedtNFI_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtNFI_VALOR_DESCONTO: TJvDBCalcEdit;
    dbedtNFI_VALOR_DESPESAS: TJvDBCalcEdit;
    dbedtNFI_VALOR_SUB_TOTAL: TcxDBCurrencyEdit;
    dbedtNFI_VALOR_FRETE: TJvDBCalcEdit;
    dbedtNFI_VALOR_SEGURO: TJvDBCalcEdit;
    dbchkNFI_CALCULA_IMPOSTO: TcxDBCheckBox;
    tsImportacao: TcxTabSheet;
    Panel4: TPanel;
    Label24: TLabel;
    dbedtNFDI_NUMERO: TcxDBTextEdit;
    Label25: TLabel;
    dbedtNFDI_DT_DI: TJvDBDateEdit;
    Label26: TLabel;
    dbedtNFDI_LOCAL_DESEMB: TcxDBTextEdit;
    Label27: TLabel;
    dbcbbNFDI_UF_DESEMB: TJvDBComboBox;
    Label28: TLabel;
    dbedtNFDI_DT_DESEMB: TJvDBDateEdit;
    Label29: TLabel;
    dbcbbNFDI_VIA_TRANSP: TJvDBComboBox;
    Label30: TLabel;
    dbedtNFDI_VALOR_AFRMM: TJvDBCalcEdit;
    Label31: TLabel;
    dbcbbNFDI_INTERMEDIO: TJvDBComboBox;
    Label32: TLabel;
    dbedtNFDI_CNPJ_ADQ: TcxDBTextEdit;
    Label33: TLabel;
    dbcbbNFDI_UF_ADQ: TJvDBComboBox;
    Label34: TLabel;
    dbedtNFDI_EXPORTADOR: TcxDBTextEdit;
    Label35: TLabel;
    dbedtNFDI_ADICAO: TcxDBTextEdit;
    Label36: TLabel;
    dbedtNFDI_COD_FABRICANTE: TcxDBTextEdit;
    Label37: TLabel;
    dbedtNFDI_VALOR_DESC: TJvDBCalcEdit;
    Label38: TLabel;
    cxDBTextEdit7: TcxDBTextEdit;
    pgcTributacao: TcxPageControl;
    tsICMS: TcxTabSheet;
    pgcICMS: TcxPageControl;
    tsSimplesNacional: TcxTabSheet;
    pnlTributacaoSN: TPanel;
    Label58: TLabel;
    Label59: TLabel;
    Label61: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl10: TLabel;
    Label60: TLabel;
    dbedtNFI_ICMS_CRED_VALOR: TJvDBCalcEdit;
    dbedtNFI_ICMS_CRED_ALIQ: TJvDBCalcEdit;
    dbcbbNFI_ICMS_CSOSN: TJvDBComboBox;
    dbedtNFI_ICMS_BC1: TJvDBCalcEdit;
    dbedtNFI_ICMS_VALOR1: TJvDBCalcEdit;
    dbedtNFI_ICMS_ALIQ1: TJvDBCalcEdit;
    dbedtNFI_ICMS_RED_BC1: TJvDBCalcEdit;
    dbedtNFI_CEST_2: TJvDBComboEdit;
    dbcbbNFI_ICMS_ORIGEM: TJvDBComboBox;
    tsRegimeNormal: TcxTabSheet;
    pnlTributacaoNormal: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label57: TLabel;
    Label6: TLabel;
    lbl9: TLabel;
    Label97: TLabel;
    Label98: TLabel;
    Label96: TLabel;
    Label103: TLabel;
    Label104: TLabel;
    Label105: TLabel;
    Label106: TLabel;
    dbedtNFI_ICMS_BC: TJvDBCalcEdit;
    dbedtNFI_ICMS_VALOR: TJvDBCalcEdit;
    dbedtNFI_ICMS_ALIQ: TJvDBCalcEdit;
    dbcbbNFI_ICMS_CST: TJvDBComboBox;
    dbedtNFI_ICMS_RED_BC: TJvDBCalcEdit;
    dbedtNFI_CEST: TJvDBComboEdit;
    dbedtNFI_ICMS_DESON_VALOR: TJvDBCalcEdit;
    dbcbbNFI_MOT_DESON: TJvDBComboBox;
    dbedtNFI_COD_BENEF: TcxDBTextEdit;
    dbcbbNFI_ICMS_ORIGEM2: TJvDBComboBox;
    dbedtNFI_ICMS_DIF_VALOR: TJvDBCalcEdit;
    dbedtNFI_ICMS_DIF_ALIQ: TJvDBCalcEdit;
    dbedtNFI_ICMS_VALOR_OP: TJvDBCalcEdit;
    tsICMSST: TcxTabSheet;
    pnlICMSST: TPanel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    lbl4: TLabel;
    Label7: TLabel;
    Label88: TLabel;
    Label89: TLabel;
    Label90: TLabel;
    dbedtNFI_ICMS_ST_BC: TJvDBCalcEdit;
    dbedtNFI_ICMS_ST_VALOR: TJvDBCalcEdit;
    dbedtNFI_ICMS_ST_ALIQ: TJvDBCalcEdit;
    dbedtNFI_ICMS_MVA: TJvDBCalcEdit;
    dbedtNFI_ICMS_ST_RED_BC: TJvDBCalcEdit;
    dbedtNFI_ICMS_ST_VALOR_RET: TJvDBCalcEdit;
    dbedtNFI_ICMS_ST_BC_RET: TJvDBCalcEdit;
    dbedtNFI_ICMS_SUBSTITUO: TJvDBCalcEdit;
    tsFCP: TcxTabSheet;
    pnlFCP: TPanel;
    Label68: TLabel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    dbedtNFI_FCP_ICMS_BC: TJvDBCalcEdit;
    dbedtNFI_FCP_ICMS_VALOR: TJvDBCalcEdit;
    dbedtNFI_FCP_ICMS_ALIQ: TJvDBCalcEdit;
    dbedtNFI_FCP_ST_BC: TJvDBCalcEdit;
    dbedtNFI_FCP_ST_VALOR: TJvDBCalcEdit;
    dbedtNFI_FCP_ST_ALIQ: TJvDBCalcEdit;
    dbedtNFI_FCP_ST_RET_BC: TJvDBCalcEdit;
    dbedtNFI_FCP_ST_RET_VALOR: TJvDBCalcEdit;
    dbedtNFI_FCP_ST_RET_ALIQ: TJvDBCalcEdit;
    dbedtNFI_PERC_ST: TJvDBCalcEdit;
    tsIPI: TcxTabSheet;
    pnlIPI: TPanel;
    Label17: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    Label45: TLabel;
    dbedtNFI_IPI_ALIQ: TJvDBCalcEdit;
    dbedtNFI_IPI_VALOR: TJvDBCalcEdit;
    dbcbbNFI_IPI_CST: TJvDBComboBox;
    dbedtNFI_IPI_BC: TJvDBCalcEdit;
    tsPIS: TcxTabSheet;
    pnlPIS: TPanel;
    Label18: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    lbl12: TLabel;
    dbcbbNFI_PIS_CST: TJvDBComboBox;
    dbedtNFI_PIS_BC: TJvDBCalcEdit;
    dbedtNFI_PIS_VALOR: TJvDBCalcEdit;
    dbedtNFI_PIS_ALIQ: TJvDBCalcEdit;
    dbedtNFI_PIS_NAT_REC: TcxDBTextEdit;
    tsCONFINS: TcxTabSheet;
    Panel1: TPanel;
    Label21: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    lbl11: TLabel;
    dbedtNFI_CONFINS_BC: TJvDBCalcEdit;
    dbedtNFI_CONFINS_VALOR: TJvDBCalcEdit;
    dbedtNFI_CONFINS_ALIQ: TJvDBCalcEdit;
    dbcbbNFI_CONFINS_CST: TJvDBComboBox;
    dbedtNFI_CONFINS_NAT_REC: TcxDBTextEdit;
    tsPartIcms: TcxTabSheet;
    Panel3: TPanel;
    Label8: TLabel;
    Label10: TLabel;
    Label22: TLabel;
    Label42: TLabel;
    Label50: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    dbedtNFI_ICMS_BC_UF_DEST: TJvDBCalcEdit;
    dbedtNFI_ICMS_VALOR_DIFAL: TJvDBCalcEdit;
    dbedtNFI_ICMS_ALIQ_INTER: TJvDBCalcEdit;
    dbedtNFI_ICMS_ALIQ_UF_DEST: TJvDBCalcEdit;
    dbedtNFI_ICMS_PARTILHA: TJvDBCalcEdit;
    dbedtNFI_FCP_ALIQ: TJvDBCalcEdit;
    dbedtNFI_FCP_VALOR: TJvDBCalcEdit;
    dbedtNFI_ICMS_VALOR_UF_ORIGEM: TJvDBCalcEdit;
    dbedtNFI_ICMS_VALOR_UF_DEST: TJvDBCalcEdit;
    tsImportacaoValor: TcxTabSheet;
    Panel5: TPanel;
    Label44: TLabel;
    Label43: TLabel;
    Label41: TLabel;
    Label40: TLabel;
    Label39: TLabel;
    dbedtNFI_BC_II: TJvDBCalcEdit;
    dbedtNFI_VALOR_IOF: TJvDBCalcEdit;
    dbedtNFI_VALOR_II: TJvDBCalcEdit;
    dbedtNFI_ALIQ_II: TJvDBCalcEdit;
    dbedtNFI_DESP_ADUANEIRAS: TJvDBCalcEdit;
    tsFCI: TcxTabSheet;
    pnlFCI: TPanel;
    Label46: TLabel;
    Label47: TLabel;
    dbedtNFI_CONTEUDO_IMPORTACAO: TJvDBCalcEdit;
    dbedtNFI_CODIGO_FCI: TcxDBTextEdit;
    tsOutros: TcxTabSheet;
    pnl1: TPanel;
    lbl13: TLabel;
    lbl14: TLabel;
    dbedtNFI_PEDIDO: TDBEdit;
    dbedtNFI_PEDIDO_ITEM: TDBEdit;
    tsIRRF: TcxTabSheet;
    Panel2: TPanel;
    Label49: TLabel;
    Label66: TLabel;
    Label78: TLabel;
    dbedtNFI_VALOR_BC_IRRF: TJvDBCalcEdit;
    dbedtNFI_VALOR_IRRF: TJvDBCalcEdit;
    dbedtNFI_ALIQ_IRRF: TJvDBCalcEdit;
    dbedtNFI_DEV_PERC: TJvDBCalcEdit;
    dbedtNFI_DEV_VALOR_IPI: TJvDBCalcEdit;
    lblVlrIPIDevolvido: TLabel;
    lblPercIPIDevolvido: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtNFI_PRODUTOExit(Sender: TObject);
    procedure dbedtNFI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtNFI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtNFI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtNFI_ICMS_ALIQExit(Sender: TObject);
    procedure dbedtNFI_ICMS_ST_ALIQExit(Sender: TObject);
    procedure dbedtNFI_IPI_ALIQExit(Sender: TObject);
    procedure dbedtNFI_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtNFI_VALOR_DESPESASExit(Sender: TObject);
    procedure dbedtNFI_NCMButtonClick(Sender: TObject);
    procedure dbedtNFI_CFOPButtonClick(Sender: TObject);
    procedure dbedtNFI_NCMExit(Sender: TObject);
    procedure dbedtNFI_CFOPExit(Sender: TObject);
    procedure dbedtNFI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNFI_NCMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNFI_CFOPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbcbbNFI_ICMS_CSTExit(Sender: TObject);
    procedure dbedtNFI_UNIDADEButtonClick(Sender: TObject);
    procedure dbedtNFI_ICMS_RED_BCExit(Sender: TObject);
    procedure dbedtNFI_ICMS_MVAExit(Sender: TObject);
    procedure dbedtNFI_ICMS_ST_RED_BCExit(Sender: TObject);
    procedure dbedtNFI_CESTButtonClick(Sender: TObject);
    procedure dbedtNFI_CEST_2ButtonClick(Sender: TObject);
    procedure dbedtNFI_CEST_2Exit(Sender: TObject);
    procedure dbedtNFI_CESTExit(Sender: TObject);
    procedure dbedtNFI_ICMS_ALIQ_UF_DESTExit(Sender: TObject);
    procedure dbedtNFI_ICMS_VALOR_DIFALExit(Sender: TObject);
    procedure dbedtNFI_ICMS_PARTILHAExit(Sender: TObject);
    procedure dbedtNFI_FCP_ALIQExit(Sender: TObject);
    procedure dbedtNFI_ICMS_VALOR_UF_DESTExit(Sender: TObject);
    procedure dbedtNFI_ICMS_VALOR_UF_ORIGEMExit(Sender: TObject);
    procedure dbcbbNFI_ICMS_CSOSNExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto(pAtualizar: Boolean = False);
    procedure CarregarDadosNCM();
    procedure CarregarDadosCEST();
    procedure CarregarDadosCFOP();
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure LerConfiguracao();
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalEmitidaItem: TFrmManNotaFiscalEmitidaItem;
  SqlChassi: string;
  vMostrarInativo: Boolean;

implementation

{$R *.dfm}

uses UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassGlobal, UClassProduto,
  UntPesquisar, UClassNCM, UClassCFOP, UClassNaturezaOperacao, UClassCliente,
  UClassFornecedor, UFrmPesquisarProduto, UClassNCMGrupo, UClassCEST, UDMCest, UManNFCe;

procedure TFrmManNotaFiscalEmitidaItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    grpItem.Enabled := (Acao = 'I') or (Acao = 'A');
    grpTotais.Enabled := (Acao = 'I') or (Acao = 'A');

    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger in [2, 4]) then
    begin
      lblPercIPIDevolvido.Visible := True;
      lblVlrIPIDevolvido.Visible := True;
      dbedtNFI_DEV_PERC.Visible := True;
      dbedtNFI_DEV_VALOR_IPI.Visible := True;
    end;

    AjustarcontrolesTela('UN');

    CarregarDadosProduto;

    // Produto e Chassi Não podem ser alterados
    dbedtNFI_PRODUTO.Enabled := (Acao <> 'A');

    // Impostos
    if (TGlobal.GetInstance.EmpCrt = 1) then
    begin
      pgcICMS.ActivePage :=  tsSimplesNacional;
    end
    else
      pgcICMS.ActivePage :=  tsRegimeNormal;

    tsImportacaoValor.TabVisible := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S';
    tsImportacao.TabVisible := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S';

    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcTributacao.ActivePage := tsICMS;
    if (Acao = 'I') then
      dbedtNFI_PRODUTO.SetFocus;
    dbedtNFI_PRODUTO.Enabled := (Acao <> 'A');
    if (Acao = 'A') then
      dbedtNFI_DESCRICAO.SetFocus;
  end
  else
  if (pSituacao = 'UN') then
  begin
    lblConvUnidades.Visible       := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString <> EmptyStr;
    lblQtdeMovEstoque.Visible     := lblConvUnidades.Visible;
    edtDescricaoConversao.Visible := lblConvUnidades.Visible;
    dbedtNFI_QTDE_ESTOQUE.Visible := lblConvUnidades.Visible;
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString = 'M') then
      edtDescricaoConversao.Text := 'MULTIPLICAR POR ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsString
    else
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString = 'D') then
      edtDescricaoConversao.Text := 'DIVIDIR POR ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsString;
  end
  else
  if (pSituacao = 'CST') then
  begin
    dbedtNFI_ICMS_BC.Enabled :=  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [00, 10, 51, 20, 70, 90];
    dbedtNFI_ICMS_ALIQ.Enabled :=  dbedtNFI_ICMS_BC.Enabled;
    dbedtNFI_ICMS_VALOR.Enabled := dbedtNFI_ICMS_BC.Enabled;
    dbedtNFI_ICMS_RED_BC.Enabled :=  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [20, 30, 70, 90];

    dbedtNFI_ICMS_ST_BC.Enabled    := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 70, 90];
    dbedtNFI_ICMS_ST_ALIQ.Enabled  := dbedtNFI_ICMS_ST_BC.Enabled;
    dbedtNFI_ICMS_ST_VALOR.Enabled := dbedtNFI_ICMS_ST_BC.Enabled;
    dbedtNFI_ICMS_ST_RED_BC.Enabled :=  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [30, 70, 90];
    dbedtNFI_ICMS_MVA.Enabled      := dbedtNFI_ICMS_ST_BC.Enabled;

    dbedtNFI_CEST.Enabled := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 60, 70, 90];
  end
  else
  if (pSituacao = 'CSOSN') then
  begin
    dbedtNFI_ICMS_BC.Enabled :=  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '900';
    dbedtNFI_ICMS_ALIQ1.Enabled :=  dbedtNFI_ICMS_BC.Enabled;
    dbedtNFI_ICMS_VALOR1.Enabled := dbedtNFI_ICMS_BC.Enabled;
    dbedtNFI_ICMS_RED_BC1.Enabled :=  dbedtNFI_ICMS_BC.Enabled;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtNFI_PRODUTO.Enabled) then
      dbedtNFI_PRODUTO.SetFocus
    else
      dbedtNFI_DESCRICAO.SetFocus;

    CarregarDadosProduto(True);
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalEmitida.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') OR (Acao = 'A')) then
    begin
      if not(TGlobal.GetInstance.EmpnVenderEstNegNFe = 'S') then
      begin
        if (UClassNotaFiscalEmitida.VerificaSeTemEstoque < 0) then
          raise Exception.Create('Produto com estoque insuficiente.');
      end;
    end;

    //Verifico se é nfc-e e se pode ser fracionado
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString = '65') then
    begin
      if (UClassNotaFiscalEmitida.VerificaSeProdutoPodeserFracionado(dbedtNFI_QUANTIDADE.Value) = False) then
        Exit;
    end;

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Item da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.CarregarDadosCEST;
var
  vCEST: TCEST;
begin
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString = EmptyStr) then
    Exit;
  vCEST := UClassCEST.RetornarDadosCEST(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCEST.CestCodigo = EmptyStr) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.Clear;
        raise Exception.Create('CEST informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vCEST);
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (dbedtNFI_CFOP.Text = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCFOP.CfopCodigo = EmptyStr) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.Clear;
        dbedtNFI_CFOP.SetFocus;
        raise Exception.Create('CFOP informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.CarregarDadosNCM;
var
  vNCM: TNCM;
  vProduto: TProduto;
begin
  if (dbedtNFI_NCM.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString);
  try
    if (Acao = 'I') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.Clear;
        dbedtNFI_NCM.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
      vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
      try
        UClassNotaFiscalEmitida.CarregarTributacao(Acao, vProduto);
      finally
        FreeAndNil(vProduto);
      end;
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.CarregarDadosProduto(pAtualizar: Boolean);
var
  vProduto: TProduto;
  vObjNCMTributacao: TNCMTributo;
  vObjCliente: TCliente;
  vObjFornecedor: TFornecedor;
  vObjNatOp: TNaturezaOperacao;
  vUFDestinatario: string;
begin
  if (dbedtNFI_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') or (pAtualizar) then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.Clear;
        dbedtNFI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;

      if (vMostrarInativo = False) then
      begin
        if (vProduto.PrdStatus = 'I') then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.Clear;
          edtDescricaoProduto.Clear;
          dbedtNFI_PRODUTO.SetFocus;
          raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
        end;
      end;

      if (vProduto.PrdTipoProduto = 'S') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtNFI_PRODUTO.SetFocus;
        raise Exception.Create('Produto do tipo SERVIÇO não pode ser informada na Nota Fiscal.');
      end;

      // Carregar Dados Produtos
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString         := vProduto.PrdDescricao;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString      := vProduto.PrdTipoProduto;

      if (Acao = 'I') then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString  := vProduto.PrdUNVenda;

        if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORNECEDOR.AsInteger > 0) then
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat     := vProduto.PrdPrecoCusto
        else
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat     := vProduto.PrdPrecoVenda;
      end;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CUSTO.AsCurrency           := vProduto.PrdPrecoCusto;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString               := vProduto.PrdNCM;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO.AsCurrency    := vProduto.PrdPesoLiquido;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_BRUTO.AsCurrency      := vProduto.PrdPesoBruto;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA.AsCurrency := vProduto.PrdMetragemCubica;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString          := vProduto.PrdProdTributo.PrdtIcmsCst;

      if MatchText(vProduto.PrdProdTributo.PrdtIcmsCst, ['10', '30', '60', '70', '201', '202', '203', '500']) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString := vProduto.PrdProdTributo.PrdtCEST
      else
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.Clear;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_NAT_REC.AsString       := vProduto.PrdProdTributo.PrdtPisNat;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_NAT_REC.AsString   := vProduto.PrdProdTributo.PrdtConfinsNat;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF.AsCurrency       := vProduto.PrdProdTributo.PrdtIRRFAliq;

      // Tributação Produto
      try
        UClassNotaFiscalEmitida.CarregarTributacao(Acao, vProduto);
      except
        // Não disparar erro para inclusão manual de Nfe
      end;

      vObjNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger);
      try
        if (vObjNatOp.NopCfop = '7102') then
        begin
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString := 'KG';
          DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString := '71179000';
        end;

      finally

      end;

      UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);

      // Se não for Simples Nacional
      if (TGlobal.GetInstance.EmpCrt <> 1) then
        AjustarcontrolesTela('CST');

      if not(TGlobal.GetInstance.EmpnVenderEstNegNFe = 'S') then
      begin
        if (vProduto.PrdEstoque < 0) then
          raise Exception.Create('Produto com estoque negativo.');
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbcbbNFI_ICMS_CSOSNExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
  AjustarcontrolesTela('CSOSN');
end;

procedure TFrmManNotaFiscalEmitidaItem.dbcbbNFI_ICMS_CSTExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
  AjustarcontrolesTela('CST');
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_ALIQExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_ALIQ_UF_DESTExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_MVAExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_PARTILHAExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_RED_BCExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_IPI_ALIQExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_ST_ALIQExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_ST_RED_BCExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_VALOR_DIFALExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_VALOR_UF_DESTExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_ICMS_VALOR_UF_ORIGEMExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_CESTButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCEST.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CEST';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString     := DMCEST.fdqryPESQUISA_CESTCEST_CODIGO.AsString;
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

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_CESTExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCEST;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_CEST_2ButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCEST.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CEST';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString     := DMCEST.fdqryPESQUISA_CESTCEST_CODIGO.AsString;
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

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_CEST_2Exit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCEST;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_CFOPButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := UClassCFOP.RetornarQueryPesquisa(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString).FieldByName('cfop_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_CFOPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOP;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_CFOPKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNFI_CFOP.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNFI_CFOPButtonClick(Sender);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_FCP_ALIQExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_NCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_NCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_NCMKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNFI_NCM.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNFI_NCMButtonClick(Sender);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  // Tirei Try Except para não disparar erro ao lançar manualmente item da nota  ass: Diego
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, vMostrarInativo);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtNFI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  //Tirei Try Except para não disparar erro ao lançar manualmente item da nota  ass: Diego
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNFI_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNFI_PRODUTOButtonClick(Sender);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_UNIDADEButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisaUnidade(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Unidades de Medidas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.AsCurrency;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_PRECO_VENDA.AsCurrency;
        UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
        AjustarcontrolesTela('UN');
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisaUnidade
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_VALOR_DESCONTOExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_VALOR_DESPESASExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.dbedtNFI_VALOR_UNITARIOExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalEmitidaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');
    LerConfiguracao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaItem.LerConfiguracao;
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    vMostrarInativo := ArquivoINI.ReadBool('NOTA FISCAL', 'Mostrar produtos inativos', vMostrarInativo);
  finally
    ArquivoINI.Free;
  end;
end;

function TFrmManNotaFiscalEmitidaItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', dbedtNFI_PRODUTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO DO ITEM', dbedtNFI_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UNIDADE DE MEDIDA', dbedtNFI_UNIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_UNIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NCM', dbedtNFI_NCM.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_NCM.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CFOP', dbedtNFI_CFOP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_CFOP.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat <= 0) then
  begin
    mensagem := 'VALOR UNITÁRIO não pode pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_VALOR_UNITARIO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger = 1) and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat <= 0) then
  begin
    mensagem := 'VALOR TOTAL não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;

  if  (TGlobal.GetInstance.EmpCrt = 1) then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CSOSN', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcICMS.ActivePage := tsSimplesNacional;
      dbcbbNFI_ICMS_CSOSN.SetFocus;
      Result := False;
      Exit;
    end;

//    if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '201')
//         or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '202')
//         or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '203')
//         or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString = '500')
//         or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency > 0))
//        and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString = EmptyStr) then
//    begin
//      mensagem := 'Campo CEST Obrigatório para produto com CSOSN: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString;
//      pgcManutencao.ActivePage := tsDadosPrincipais;
//      pgcICMS.ActivePage := tsSimplesNacional;
//      if (dbedtNFI_CEST_2.Enabled) then
//        dbedtNFI_CEST_2.SetFocus;
//      Result := False;
//      Exit;
//    end;
  end
  else // Se empresa não for SIMPLES NACIONAL informa CST
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CST', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      pgcICMS.ActivePage := tsRegimeNormal;
      if (dbcbbNFI_ICMS_CST.Enabled) then
        dbcbbNFI_ICMS_CST.SetFocus;
      Result := False;
      Exit;
    end;

//    if ((DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsInteger in [10, 30, 60, 70]) or (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR.AsCurrency > 0))
//        and (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CEST.AsString = EmptyStr) then
//    begin
//      mensagem := 'Campo CEST Obrigatório para produto com CST: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString;
//      pgcManutencao.ActivePage := tsDadosPrincipais;
//      pgcICMS.ActivePage := tsRegimeNormal;
//      if (dbedtNFI_CEST.Enabled) then
//        dbedtNFI_CEST.SetFocus;
//      Result := False;
//      Exit;
//    end;
  end;

  if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_IMPORTACAO.AsString = 'S') then
  begin
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO DI', dbedtNFDI_NUMERO.Text)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbedtNFDI_NUMERO.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA DI', dbedtNFDI_DT_DI.Text)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbedtNFDI_DT_DI.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'LOCAL DESEMBARQUE', dbedtNFDI_LOCAL_DESEMB.Text)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbedtNFDI_LOCAL_DESEMB.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UF DESEMBARQUE', dbedtNFDI_NUMERO.Text)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbcbbNFDI_UF_DESEMB.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA DESEMBARQUE', dbedtNFDI_DT_DESEMB.Text)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbedtNFDI_DT_DESEMB.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VIA TRANSPORTE', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_VIA_TRANSP.AsString)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbcbbNFDI_VIA_TRANSP.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORMA INTERMEDIAÇÃO', DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEM_DINFDI_INTERMEDIO.AsString)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbcbbNFDI_VIA_TRANSP.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO EXPORTADOR', dbedtNFDI_EXPORTADOR.Text)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbedtNFDI_EXPORTADOR.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO ADIÇÃO', dbedtNFDI_ADICAO.Text)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbedtNFDI_ADICAO.SetFocus;
      Result := False;
      Exit;
    end;
    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO FABRICANTE', dbedtNFDI_COD_FABRICANTE.Text)) then
    begin
      pgcManutencao.ActivePage := tsImportacao;
      dbedtNFDI_COD_FABRICANTE.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  Result := True;
end;

end.
