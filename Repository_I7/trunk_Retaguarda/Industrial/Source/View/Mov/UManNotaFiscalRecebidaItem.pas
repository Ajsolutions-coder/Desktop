
unit UManNotaFiscalRecebidaItem;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer, cxEdit, JvCombobox,
  JvDBCombobox, cxTextEdit, JvDBControls, cxDBEdit, Vcl.Mask,
  UDMNotaFiscalRecebida,
  cxDBLookupComboBox,
  UClassNotaFiscalRecebida, UClassGlobal, UClassCFOP, UClassNCM, UClassProduto,
  UntPesquisar, UManProdCor, UDMProdCor, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxCurrencyEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, JvExStdCtrls, JvBaseEdits, JvExMask, JvToolEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle,
  dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxCheckBox;

type
  TFrmManNotaFiscalRecebidaItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label19: TLabel;
    Label12: TLabel;
    Label23: TLabel;
    dbedtNFI_SEQUENCIA: TcxDBTextEdit;
    dbedtNFI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    tsVeiculo: TTabSheet;
    pnlDadosVeiculo: TPanel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label30: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label38: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label40: TLabel;
    Label49: TLabel;
    btnPesquisarCor: TSpeedButton;
    dbcbbNFIV_TIPO_OPERACAO: TJvDBComboBox;
    dbcbbNFIV_CONDICAO_VEICULO: TJvDBComboBox;
    dbedtNFIV_CHASSI: TcxDBTextEdit;
    dbedtNFIV_ANO_FABRICACAO: TcxDBTextEdit;
    dbedtNFIV_SERIE: TcxDBTextEdit;
    dbedtNFIV_PESO_LIQUIDO: TJvDBCalcEdit;
    dbedtNFIV_PESO_BRUTO: TJvDBCalcEdit;
    dbedtNFIV_NUMERO_MOTOR: TcxDBTextEdit;
    dbcbbNFIV_TIPO_COMBUSTIVEL: TJvDBComboBox;
    dbcbbNFIV_COR_DENATRAN: TJvDBComboBox;
    dbedtNFIV_ANO_MODELO: TcxDBTextEdit;
    dbedtNFIV_COR_MONTADORA: TcxDBTextEdit;
    dbedtNFIV_COR_DESCRICAO: TcxDBTextEdit;
    dbcbbNFIV_CONDICAO_CHASSI: TJvDBComboBox;
    dbedtNFIV_CMT: TJvDBCalcEdit;
    grpRenavam: TGroupBox;
    Label37: TLabel;
    Label39: TLabel;
    Label41: TLabel;
    dbedtNFIV_MARCA_MODELO: TcxDBTextEdit;
    dbcbbNFIV_ESPECIE_VEICULO: TJvDBComboBox;
    dbcbbNFIV_TIPO_VEICULO: TJvDBComboBox;
    dbcbbNFIV_RESTRICAO: TJvDBComboBox;
    dbedtNFIV_POTENCIA: TJvDBCalcEdit;
    dbedtNFIV_CILINDRADAS: TJvDBCalcEdit;
    dbedtNFIV_LOTACAO: TJvDBCalcEdit;
    dbedtNFIV_DIST_ENTRE_EIXOS: TJvDBCalcEdit;
    dbcbbNFIV_TIPO_PINTURA: TJvDBComboBox;
    dbcbbNFIV_PROD_COR: TcxDBLookupComboBox;
    btnAlterarCor: TSpeedButton;
    btnIncluirCor: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    grpImpostos: TGroupBox;
    pgcTributacao: TPageControl;
    tsICMS: TTabSheet;
    pnlICMS: TPanel;
    lbl1: TLabel;
    pgcICMS: TPageControl;
    tsSimplesNacional: TTabSheet;
    pnl1: TPanel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtNFI_ICMS_CRED_VALOR: TJvDBCalcEdit;
    dbedtNFI_ICMS_CRED_ALIQ: TJvDBCalcEdit;
    dbcbbNFI_ICMS_CSOSN: TJvDBComboBox;
    tsRegimeNormal: TTabSheet;
    pnlTributacaoNormal: TPanel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtNFI_ICMS_BC: TJvDBCalcEdit;
    dbedtNFI_ICMS_VALOR: TJvDBCalcEdit;
    dbedtNFI_ICMS_ALIQ: TJvDBCalcEdit;
    dbcbbNFI_ICMS_CST: TJvDBComboBox;
    dbcbbNFI_ICMS_ORIGEM: TJvDBComboBox;
    tsIPI: TTabSheet;
    pnlIPI: TPanel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    dbedtNFI_IPI_ALIQ: TJvDBCalcEdit;
    dbedtNFI_IPI_VALOR: TJvDBCalcEdit;
    dbcbbNFI_IPI_CST: TJvDBComboBox;
    tsPIS: TTabSheet;
    pnlPIS: TPanel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    lbl15: TLabel;
    dbcbbNFI_PIS_CST: TJvDBComboBox;
    dbedtNFI_PIS_BC: TJvDBCalcEdit;
    dbedtNFI_PIS_VALOR: TJvDBCalcEdit;
    dbedtNFI_PIS_ALIQ: TJvDBCalcEdit;
    tsCONFINS: TTabSheet;
    pnl2: TPanel;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl18: TLabel;
    lbl19: TLabel;
    dbedtNFI_CONFINS_BC: TJvDBCalcEdit;
    dbedtNFI_CONFINS_VALOR: TJvDBCalcEdit;
    dbedtNFI_CONFINS_ALIQ: TJvDBCalcEdit;
    dbcbbNFI_CONFINS_CST: TJvDBComboBox;
    tsICMSST: TTabSheet;
    pnlICMSST: TPanel;
    lblQtdeMovEstoque: TLabel;
    dbedtNFI_QTDE_ESTOQUE: TJvDBCalcEdit;
    lblQtdeConversao: TLabel;
    dbedtNFI_QTDE_CONVERSAO: TJvDBCalcEdit;
    lbl26: TLabel;
    dbcbbNFI_FATOR_CONVERSAO: TJvDBComboBox;
    lblFatorConv: TLabel;
    cbbConverterUnidade: TJvComboBox;
    dbcbbNFI_UNIDADE: TcxDBLookupComboBox;
    lbl23: TLabel;
    dbedtNFI_ICMS_RED_BC: TJvDBCalcEdit;
    dbcbbNFI_TIPO_PRODUTO: TJvDBComboBox;
    grpTotais: TGroupBox;
    Label8: TLabel;
    Label7: TLabel;
    Label6: TLabel;
    lbl24: TLabel;
    lbl25: TLabel;
    lbl27: TLabel;
    dbedtNFI_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtNFI_VALOR_DESCONTO: TJvDBCalcEdit;
    dbedtNFI_VALOR_DESPESAS: TJvDBCalcEdit;
    dbedtNFI_VALOR_SUB_TOTAL: TcxDBCurrencyEdit;
    dbedtNFI_VALOR_FRETE: TJvDBCalcEdit;
    dbedtNFI_VALOR_SEGURO: TJvDBCalcEdit;
    Label66: TLabel;
    Label67: TLabel;
    dbedtNFI_GRADE: TJvDBComboEdit;
    edtDescricaoGrade: TcxTextEdit;
    Label2: TLabel;
    Label10: TLabel;
    dbedtNFI_DESCRICAO: TcxDBTextEdit;
    dbedtNFI_CODIGO: TcxDBTextEdit;
    dbedtNFI_QUANTIDADE: TJvDBCalcEdit;
    dbchkNFI_CALCULA_IMPOSTO: TcxDBCheckBox;
    dbedtNFI_NCM: TJvDBComboEdit;
    dbedtNFI_CFOP: TJvDBComboEdit;
    dbedtNFI_VALOR_UNITARIO: TJvDBCalcEdit;
    Label11: TLabel;
    Label9: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    dbedtNFI_ICMS_ST_BC: TJvDBCalcEdit;
    dbedtNFI_ICMS_ST_VALOR: TJvDBCalcEdit;
    dbedtNFI_ICMS_ST_ALIQ: TJvDBCalcEdit;
    dbedtNFI_ICMS_MVA: TJvDBCalcEdit;
    dbedtNFI_ICMS_ST_RED_BC: TJvDBCalcEdit;
    tsFCP: TTabSheet;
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
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtNFI_ALIQ_IPIExit(Sender: TObject);
    procedure dbedtNFI_ALIQ_STExit(Sender: TObject);
    procedure dbedtNFI_ALIQ_ICMSChange(Sender: TObject);
    procedure dbedtNFI_CFOPButtonClick(Sender: TObject);
    procedure dbedtNFI_CFOPExit(Sender: TObject);
    procedure dbedtNFI_CFOPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNFI_NCMButtonClick(Sender: TObject);
    procedure dbedtNFI_NCMExit(Sender: TObject);
    procedure dbedtNFI_NCMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNFI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtNFI_PRODUTOExit(Sender: TObject);
    procedure dbedtNFI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNFI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtNFI_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtNFI_VALOR_DESPESASExit(Sender: TObject);
    procedure dbedtNFI_VALOR_UNITARIOExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtNFIV_CHASSIExit(Sender: TObject);
    procedure btnIncluirCorClick(Sender: TObject);
    procedure btnAlterarCorClick(Sender: TObject);
    procedure btnPesquisarCorClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbedtNFI_ICMS_BCExit(Sender: TObject);
    procedure dbedtNFI_ICMS_ALIQExit(Sender: TObject);
    procedure dbedtNFI_ICMS_ST_BCExit(Sender: TObject);
    procedure dbedtNFI_ICMS_ST_ALIQExit(Sender: TObject);
    procedure dbedtNFI_IPI_ALIQExit(Sender: TObject);
    procedure dbedtNFI_IPI_VALORExit(Sender: TObject);
    procedure cbbConverterUnidadeChange(Sender: TObject);
    procedure dbedtNFI_GRADEExit(Sender: TObject);
    procedure dbedtNFI_GRADEEnter(Sender: TObject);
    procedure dbedtNFI_GRADEButtonClick(Sender: TObject);
    procedure dbedtNFI_GRADEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNFI_ICMS_MVAExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto();
    procedure CarregarDadosNCM();
    procedure CarregarDadosCFOP();
    procedure CarregarDadosGrade();
    procedure AjustarcontrolesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalRecebidaItem: TFrmManNotaFiscalRecebidaItem;
  vGradeControle: Integer;

implementation

{$R *.dfm}

uses UManProduto, UDMProduto, UFrmPesquisarProduto;

{ TFrmManNotaFincalRecebidaItem }

procedure TFrmManNotaFiscalRecebidaItem.AjustarcontrolesTela(pSituacao: string);
var
  vPodeAlterarItens: Boolean;
begin
  if (pSituacao = 'SHOW') then
  begin
    // Só pode alterar Itens se Chassis não foram vendidos e não houve acerto de estoque para os produtos da nota com data maior que a da emissao dessa nota
//    vPodeAlterarItens := UClassNotaFiscalRecebida.VerificarChassisDisponiveis(mensagem,DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    vPodeAlterarItens := True;
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
    tsVeiculo.TabVisible := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'V');
    dbedtNFI_QUANTIDADE.Enabled := (Acao = 'I') or ((DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString <> 'V') and (vPodeAlterarItens));
    pnlDadosVeiculo.Enabled := (Acao = 'I') or (Acao = 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcTributacao.ActivePage := tsICMS;
    if (Acao = 'I') then
      dbedtNFI_PRODUTO.SetFocus;

    if (Acao = 'A') then
      dbedtNFI_DESCRICAO.SetFocus;
    CarregarDadosProduto;
    CarregarDadosGrade;
    // Produto e Chassi Não podem ser alterados
    dbedtNFI_PRODUTO.Enabled := (Acao <> 'A');
    dbcbbNFIV_PROD_COR.Enabled := (Acao <> 'A');
    btnPesquisarCor.Enabled := (Acao <> 'A');
    btnIncluirCor.Enabled := (Acao <> 'A');
    btnAlterarCor.Enabled := (Acao <> 'A');
    dbedtNFIV_CHASSI.Enabled := (Acao <> 'A');

    // Impostos
    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString <> EmptyStr) then
    begin
      pgcICMS.ActivePage :=  tsSimplesNacional;
    end
    else
      pgcICMS.ActivePage :=  tsRegimeNormal;

    if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString <> EmptyStr) then
      cbbConverterUnidade.ItemIndex := 1;

    AjustarcontrolesTela('CONV.UN');
  end
  else
  if (pSituacao = 'CONV.UN') then
  begin
    // Habilitar / Desabilitar Campos e labels para converter estoque
    lblFatorConv.Visible       := (cbbConverterUnidade.ItemIndex = 1);
    lblQtdeConversao.Visible     := lblFatorConv.Visible;
    lblQtdeMovEstoque.Visible     := lblFatorConv.Visible;

    dbcbbNFI_FATOR_CONVERSAO.Visible  := lblFatorConv.Visible;
    dbedtNFI_QTDE_CONVERSAO.Visible := lblFatorConv.Visible;
    dbedtNFI_QTDE_ESTOQUE.Visible := lblFatorConv.Visible;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.btnAlterarCorClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PROD_COR.AsInteger > 0))then
      Exit;
    vAberturaLigacao.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PROD_COR.AsInteger;
    try
      FrmManProdCor := TFrmManProdCor.Create(Self, 'A', vAberturaLigacao);
      FrmManProdCor.ShowModal;
    finally
      FrmManProdCor.Release;
    end;
    DMProdCor.fdqryPESQUISA_COR.Refresh;
  finally
    dbcbbNFIV_PROD_COR.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger;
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
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalRecebida.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Item da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalRecebida.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.btnIncluirCorClick(Sender: TObject);
var
  vAberturaCor: TParametro;
begin
  inherited;
  vAberturaCor.pInteger01 := 0;
  try
    FrmManProdCor := TFrmManProdCor.Create(Self, 'I', vAberturaCor);
    FrmManProdCor.ShowModal;
  finally
    FrmManProdCor.Release;
  end;
  // Refresh Cor Incluído ficar Acessivel no Produto
  DMProdCor.fdqryPESQUISA_COR.Refresh;
end;

procedure TFrmManNotaFiscalRecebidaItem.btnIncluirProdutoClick(Sender: TObject);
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

procedure TFrmManNotaFiscalRecebidaItem.btnPesquisarCorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdCor.fdqryPESQUISA_COR, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cores de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PROD_COR.AsInteger := DMProdCor.fdqryPESQUISA_CORPCOR_ID.AsInteger;
      dbcbbNFIV_PROD_COR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (dbedtNFI_CFOP.Text = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString);
  try
    if (Acao = 'I') then
    begin
      if (vCFOP.CfopCodigo = EmptyStr) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.Clear;
        dbedtNFI_CFOP.SetFocus;
        raise Exception.Create('CFOP informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.CarregarDadosGrade;
var
  vGrade: TProdutoGrade;
begin
  edtDescricaoGrade.Clear;
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE.AsInteger > 0) then
    Exit;
  vGrade := UClassProduto.RetornarDadosProdutoGrade(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if not(vGrade.PrdgGrade > 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE.Clear;
        dbedtNFI_GRADE.SetFocus;
        raise Exception.Create('Grade informada não pertence ao produto - VERIFIQUE!');
      end;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO.AsString := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + '.' +
                                                                         DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString := edtDescricaoProduto.Text + ' - ' + vGrade.PrdgDescGrade;
      if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency > 0) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency := vGrade.PrdgPrecoVenda;
      UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
    end;
    edtDescricaoGrade.Text := vGrade.PrdgDescGrade;
  finally
    FreeAndNil(vGrade);
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (dbedtNFI_NCM.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString);
  try
    if (Acao = 'I') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.Clear;
        dbedtNFI_NCM.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (dbedtNFI_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.Clear;
        dbedtNFI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtNFI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
//      if (vProduto.PrdTipoProduto = 'S') then
//      begin
//        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.Clear;
//        edtDescricaoProduto.Clear;
//        dbedtNFI_PRODUTO.SetFocus;
//        raise Exception.Create('Produto do tipo SERVIÇO não pode ser informada na Nota Fiscal.');
//      end;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO.AsString := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString := vProduto.PrdDescricao;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString   := vProduto.PrdUNCompra;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat := vProduto.PrdPrecoCusto;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString := vProduto.PrdNCM;

      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_CONFIGNFC_CONVERSAO_UNIDADE.AsString <> 'V') and (vProduto.PrdCaixaMaster > 1) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString   := 'M';
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency  := vProduto.PrdCaixaMaster;
        cbbConverterUnidade.ItemIndex := 1;
        AjustarcontrolesTela('CONV.UN');
      end;

      // Impostos do produto
         // ICMS
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM.AsString := vProduto.PrdProdTributo.PrdtIcmsOrigem;
      // Se CRT 1 - SIMPLES NACIONAL
      if (TGlobal.GetInstance.EmpCrt = 1) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN.AsString := vProduto.PrdProdTributo.PrdtIcmsCsosn;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ.AsCurrency := vProduto.PrdProdTributo.PrdtIcmsAliqCred;
      end
      // Se CRT  2 - SIMPLES NACIONAL EXCESSO DO SUBLIMITE DA RECEITA BRUTA  ou 3 - TRIBUTAÇÃO NORMAL
      else
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST.AsString := vProduto.PrdProdTributo.PrdtIcmsCst;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ.AsCurrency := vProduto.PrdProdTributo.PrdtIcmsAliq;
      end;
      // IPI
      // Transformar CST IPI de Sáida em Entrada
      if (vProduto.PrdProdTributo.PrdtIpiCst = '99') then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString       := '49'
      else
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST.AsString       := '0' + Copy(vProduto.PrdProdTributo.PrdtIpiCst, 2, 1);

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ.AsCurrency := vProduto.PrdProdTributo.PrdtIpiAliq;
      // PIS
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST.AsString := vProduto.PrdProdTributo.PrdtPisCstEnt;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ.AsCurrency := vProduto.PrdProdTributo.PrdtPisAliqEnt;
      // CONFINS
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST.AsString := vProduto.PrdProdTributo.PrdtConfinsCstEnt;
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ.AsCurrency := vProduto.PrdProdTributo.PrdtConfinsAliqEnt;

      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UTILIZAR_GRADE.AsString    := vProduto.PrdUtilizarGrade;
      dbedtNFI_GRADE.Enabled := (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UTILIZAR_GRADE.AsString = 'S');

      UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);

      // Se Produto for do Tipo VEICULO habilita aba para preencher dados do Veiculo
      if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString = 'V') then
      begin
        dbedtNFI_PRODUTO.Enabled := False;
        tsVeiculo.TabVisible := True;
        UClassNotaFiscalRecebida.IncluirCadastroItemVeiculo(ParametroAbertura);
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_VEICULO.AsInteger := vProduto.PrdProdVeiculo.PrdvTipoVeiculo;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_ESPECIE_VEICULO.AsInteger := vProduto.PrdProdVeiculo.PrdvEspecieVeiculo;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_MARCA_MODELO.AsString := vProduto.PrdProdVeiculo.PrdvMarcaModelo;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_TIPO_COMBUSTIVEL.AsString := vProduto.PrdProdVeiculo.PrdvTipoCombustivel;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_PESO_BRUTO.AsCurrency := vProduto.PrdPesoBruto;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CMT.AsCurrency := vProduto.PrdProdVeiculo.PrdvCmt;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_POTENCIA.AsString := vProduto.PrdProdVeiculo.PrdvPotencia;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_CILINDRADAS.AsString := vProduto.PrdProdVeiculo.PrdvCilindradas;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_LOTACAO.AsInteger := vProduto.PrdProdVeiculo.PrdvLotacao;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM_VEICNFIV_DIST_ENTRE_EIXOS.AsString := vProduto.PrdProdVeiculo.PrdvDistEntreEixos;
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsInteger := 1;
        dbedtNFI_QUANTIDADE.Enabled := False;
        UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.cbbConverterUnidadeChange(
  Sender: TObject);
begin
  inherited;
  if (cbbConverterUnidade.ItemIndex = 1) and not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency > 1) then
  begin
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString := 'M';
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsCurrency := 1;
  end
  else
  if (cbbConverterUnidade.ItemIndex = 0) then
  begin
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString := EmptyStr;
    DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.IsNull;
  end;

  AjustarcontrolesTela('CONV.UN');
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFIV_CHASSIExit(Sender: TObject);
begin
  inherited;
//  try
//    if not(UClassNotaFiscalRecebida.ValidarChassi(mensagem, dbedtNFIV_CHASSI.Text)) then
//    begin
//      pgcManutencao.ActivePage := tsVeiculo;
//      dbedtNFIV_CHASSI.SetFocus;
//      raise Exception.Create(mensagem);
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_ALIQ_ICMSChange(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_ALIQ_IPIExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_ALIQ_STExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_CFOPButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP.AsString := UClassCFOP.RetornarQueryPesquisa(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString).FieldByName('cfop_codigo').AsString
      else
        dbedtNFI_CFOP.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_CFOPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOP;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_CFOPKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
    if ((dbedtNFI_CFOP.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNFI_CFOPButtonClick(Sender);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_GRADEButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.AbrirQueryPesquisaGrade(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger);
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProduto.fdqryPESQUISA_PRODUTO_GRADE, 900, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grade de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
        CarregarDadosGrade;
      end
      else
        dbedtNFI_GRADE.SetFocus;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_GRADEEnter(Sender: TObject);
begin
  inherited;
  vGradeControle := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE.AsInteger
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_GRADEExit(Sender: TObject);
begin
  inherited;
  if not(DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM.Active) then
    exit;
  try
    if (vGradeControle <> DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_GRADE.AsInteger) then
      DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsCurrency := 0;
    CarregarDadosGrade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_GRADEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNFI_GRADE.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNFI_GRADEButtonClick(Sender);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_ICMS_ALIQExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_ICMS_BCExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_ICMS_MVAExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_ICMS_ST_ALIQExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_ICMS_ST_BCExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_IPI_ALIQExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_IPI_VALORExit(Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_NCMButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString
      else
        dbedtNFI_NCM.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_NCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_NCMKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNFI_NCM.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNFI_NCMButtonClick(Sender);

end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtNFI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNFI_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNFI_PRODUTOButtonClick(Sender);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_QUANTIDADEExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_VALOR_DESCONTOExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_VALOR_DESPESASExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.dbedtNFI_VALOR_UNITARIOExit(
  Sender: TObject);
begin
  inherited;
  UClassNotaFiscalRecebida.CalcularValorNotaFiscalItem(Acao);
end;

procedure TFrmManNotaFiscalRecebidaItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManNotaFiscalRecebidaItem.ValidarCampos(
  var mensagem: string): Boolean;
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
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'UNIDADE DE MEDIDA', DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNFI_UNIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NCM', dbedtNFI_NCM.Text)) then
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
  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat <= 0) then
  begin
    mensagem := 'VALOR UNITÁRIO não pode pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFI_VALOR_UNITARIO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMNotaFiscalRecebida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL.AsFloat <= 0) then
  begin
    mensagem := 'VALOR TOTAL não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
 
  Result := True;
end;

end.
