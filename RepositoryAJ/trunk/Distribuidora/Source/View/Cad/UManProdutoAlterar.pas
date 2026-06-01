unit UManProdutoAlterar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvDBControls, cxDBEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, DB,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxBarBuiltInMenu, cxPC, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons, dxSkinWXI, dxUIAClasses,
  cxCheckBox;

type
  TFrmManProdutoAlterar = class(TFrmManPadrao)
    grpDadosFiscais: TGroupBox;
    Label26: TLabel;
    Label51: TLabel;
    lbl34: TLabel;
    btnAlterarNCM: TSpeedButton;
    btnIncluirNCM: TSpeedButton;
    Label29: TLabel;
    btnAlterarGrupoTrib: TSpeedButton;
    btnIncluirGrupoNCM: TSpeedButton;
    Label30: TLabel;
    dbcbbPRDT_TIPO_PRODUTO: TJvDBComboBox;
    dbcbbPRDT_ICMS_ORIGEM: TJvDBComboBox;
    dbedtPRD_NCM: TJvDBComboEdit;
    dbedtPRDT_GRUPO_TRIB: TJvDBComboEdit;
    edtGrupoTributacao: TcxTextEdit;
    pnlTopo: TPanel;
    grpDadosProduto: TGroupBox;
    lbl37: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dbcbbPRD_STATUS: TJvDBComboBox;
    dbedtPRD_GRUPO: TJvDBComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    dbedtPRD_SUB_GRUPO: TJvDBComboEdit;
    edtDescricaoSubGrupo: TcxTextEdit;
    dbedtPRD_MARCA: TJvDBComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    dbedtPRD_PRECO_VALOR: TJvDBCalcEdit;
    Label9: TLabel;
    dbcbbPRD_PRECO_ACAO: TJvDBComboBox;
    pgcICMS: TPageControl;
    tsSimplesNacional: TTabSheet;
    pnl2: TPanel;
    lbl9: TLabel;
    lbl10: TLabel;
    dbedtPRDT_ICMS_ALIQ_CRED: TJvDBCalcEdit;
    dbcbbPRDT_ICMS_CSOSN: TJvDBComboBox;
    GroupBox3: TGroupBox;
    Label10: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    dbedtPRDT_ICMS_ST_ALIQ2: TJvDBCalcEdit;
    dbedtPRDT_ICMS_MVA2: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_ALIQ2: TJvDBCalcEdit;
    tsRegimeNormal: TTabSheet;
    pnlICMSRegimeNormal: TPanel;
    lbl11: TLabel;
    lbl57: TLabel;
    btnAlterarCest: TSpeedButton;
    btnIncluirCest: TSpeedButton;
    Panel5: TPanel;
    grpICMS: TGroupBox;
    lbl12: TLabel;
    Label28: TLabel;
    Label52: TLabel;
    dbedtPRDT_ICMS_ALIQ: TJvDBCalcEdit;
    dbedtPRDT_ICMS_RED_BC: TJvDBCalcEdit;
    dbedtPRDT_FCP_ALIQ: TJvDBCalcEdit;
    grpICMSST: TGroupBox;
    Label33: TLabel;
    Label34: TLabel;
    lbl18: TLabel;
    Label53: TLabel;
    dbedtPRDT_ICMS_ST_ALIQ: TJvDBCalcEdit;
    dbedtPRDT_ICMS_ST_RED_BC: TJvDBCalcEdit;
    dbedtPRDT_ICMS_MVA: TJvDBCalcEdit;
    dbedtPRDT_FCP_ST_ALIQ: TJvDBCalcEdit;
    GroupBox1: TGroupBox;
    dbcbbPRDT_TRIBUTACAO_ECF: TJvDBComboBox;
    dbcbbPRDT_ICMS_CST: TJvDBComboBox;
    dbedtPRDT_CEST: TJvDBComboEdit;
    dbcbbPRD_TIPO_PRODUTO: TJvDBComboBox;
    lbl42: TLabel;
    cxPageControl1: TcxPageControl;
    tsIpi: TcxTabSheet;
    Panel1: TPanel;
    grpIPI: TGroupBox;
    Label19: TLabel;
    Label8: TLabel;
    dbedtPRDT_IPI_ALIQ: TJvDBCalcEdit;
    dbcbbPRDT_IPI_CST: TJvDBComboBox;
    tsPis: TcxTabSheet;
    tsCofins: TcxTabSheet;
    Panel2: TPanel;
    Panel3: TPanel;
    grpPIS: TGroupBox;
    Label38: TLabel;
    Label39: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label40: TLabel;
    dbedtPRDT_PIS_ALIQ_SAI: TJvDBCalcEdit;
    dbcbbPRDT_PIS_CST_SAI: TJvDBComboBox;
    dbcbbPRDT_PIS_CST_ENT: TJvDBComboBox;
    dbedtPRDT_PIS_ALIQ_ENT: TJvDBCalcEdit;
    dbedtPRDT_PIS_NAT: TcxDBTextEdit;
    grpCONFINS: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    dbedtPRDT_CONFINS_ALIQ_SAI: TJvDBCalcEdit;
    dbcbbPRDT_CONFINS_CST_SAI: TJvDBComboBox;
    dbcbbPRDT_CONFINS_CST_ENT: TJvDBComboBox;
    dbedtPRDT_CONFINS_ALIQ_ENT: TJvDBCalcEdit;
    dbedtPRDT_CONFINS_NAT: TcxDBTextEdit;
    dbcbbPRD_UN_VENDA: TcxDBLookupComboBox;
    lbl32: TLabel;
    lbl31: TLabel;
    dbcbbPRD_UN_COMPRA: TcxDBLookupComboBox;
    dbedtPRD_PRECO_CUSTO: TJvDBCalcEdit;
    Label14: TLabel;
    dbedtPRD_PRECO_VENDA: TJvDBCalcEdit;
    Label15: TLabel;
    Label11: TLabel;
    dbedtPRD_COMISSAO: TJvDBCalcEdit;
    dbedtPRD_MARKUP: TJvDBCalcEdit;
    Label16: TLabel;
    tsIRRF: TcxTabSheet;
    GroupBox4: TGroupBox;
    Label17: TLabel;
    dbedtPRDT_IRRF_ALIQ: TJvDBCalcEdit;
    cxDBCheckBox2: TcxDBCheckBox;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbPRDT_ICMS_CSTExit(Sender: TObject);
    procedure dbedtPRDT_GRUPO_TRIBButtonClick(Sender: TObject);
    procedure dbedtPRDT_GRUPO_TRIBExit(Sender: TObject);
    procedure dbedtPRD_NCMButtonClick(Sender: TObject);
    procedure dbedtPRD_NCMExit(Sender: TObject);
    procedure btnIncluirGrupoNCMClick(Sender: TObject);
    procedure btnAlterarGrupoTribClick(Sender: TObject);
    procedure btnIncluirNCMClick(Sender: TObject);
    procedure btnAlterarNCMClick(Sender: TObject);
    procedure btnIncluirCestClick(Sender: TObject);
    procedure btnAlterarCestClick(Sender: TObject);
    procedure dbedtPRDT_CESTButtonClick(Sender: TObject);
    procedure dbedtPRDT_CESTExit(Sender: TObject);
    procedure dbedtPRD_MARCAButtonClick(Sender: TObject);
    procedure dbedtPRD_GRUPOButtonClick(Sender: TObject);
    procedure dbedtPRD_SUB_GRUPOButtonClick(Sender: TObject);
    procedure dbedtPRD_MARCAExit(Sender: TObject);
    procedure dbedtPRD_GRUPOExit(Sender: TObject);
    procedure dbedtPRD_SUB_GRUPOExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure HabilitarCamposTributacao();
    procedure CarregarDadosGrupo;
    procedure CarregarDadosSubGrupo;
    procedure CarregarDadosMarca;
    procedure CarregarDadosNCM();
    procedure CarregarDadosNCMGrupo();
    procedure CarregarDadosTributo;
    procedure CarregarDadosCest;
    procedure EncontrarCest;
  public
    { Public declarations }
  end;

var
  FrmManProdutoAlterar: TFrmManProdutoAlterar;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UClassNCMGrupo,
  UClassNaturezaOperacao, UClassCEST, UntPesquisar, UDMNCMGrupo, UClassNCM,
  UManNCMGrupo, UManNCM, UManCEST, UDMCest, UDMProdMarca, UDMProdGrupo,
  UDMProdSubGrupo, UClassProdGrupo, UClassProdSubGrupo, UClassProdMarca, UClassUnidadeMedida;

procedure TFrmManProdutoAlterar.btnAlterarCestClick(Sender: TObject);
var
  vAberturaCest: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.AsInteger > 0))then
      Exit;
    vAberturaCest.pString01 := DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.AsString;
    try
      FrmManNCM := TFrmManNCM.Create(Self, 'A', vAberturaCest);
      FrmManNCM.ShowModal;
    finally
      FrmManNCM.Release;
    end;
  finally
    dbedtPRD_NCM.SetFocus;
  end;
end;

procedure TFrmManProdutoAlterar.btnAlterarGrupoTribClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.AsInteger > 0))then
    Exit;
  vAberturaGrupo.pInteger01 := DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.AsInteger;
  try
    FrmManNCMGrupo := TFrmManNCMGrupo.Create(Self, 'A', vAberturaGrupo);
    FrmManNCMGrupo.ShowModal;
  finally
    FrmManNCMGrupo.Release;
    dbedtPRDT_GRUPO_TRIB.SetFocus;
  end;
end;

procedure TFrmManProdutoAlterar.btnAlterarNCMClick(Sender: TObject);
var
  vAberturaNCM: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsInteger > 0))then
      Exit;
    vAberturaNCM.pString01 := DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString;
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

procedure TFrmManProdutoAlterar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManProdutoAlterar.btnConfirmarClick(Sender: TObject);
var
  vNumeroProdutos: Integer;
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if (MessageDlg('Deseja Alterar os Produtos?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;

    // Gravar MemTable
    if (DMProduto.fdmtbPRODUTO_ALTERAR.State in [dsEdit, dsInsert]) then
      DMProduto.fdmtbPRODUTO_ALTERAR.Post;

    vNumeroProdutos := UClassProduto.AlterarProdutosSelecionados();
    MessageDlg(IntToStr(vNumeroProdutos) + ' produtos Alterados!', mtInformation, [mbOK], 0);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.btnIncluirCestClick(Sender: TObject);
var
  vAberturaCest: TParametro;
begin
  inherited;
  vAberturaCest.pString01 := EmptyStr;
  try
    FrmManCest := TFrmManCest.Create(Self, 'I', vAberturaCest);
    FrmManCest.ShowModal;
  finally
    FrmManCest.Release;
  end;
end;

procedure TFrmManProdutoAlterar.btnIncluirGrupoNCMClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    FrmManNCMGrupo := TFrmManNCMGrupo.Create(Self, 'I', vAberturaTransportador);
    FrmManNCMGrupo.ShowModal;
  finally
    FrmManNCMGrupo.Release;
    dbedtPRDT_GRUPO_TRIB.SetFocus;
  end;
end;

procedure TFrmManProdutoAlterar.btnIncluirNCMClick(Sender: TObject);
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

procedure TFrmManProdutoAlterar.CarregarDadosCest;
var
  vCEST: TCEST;
begin
  if (dbedtPRDT_CEST.Text = EmptyStr) then
    Exit;
  vCEST := UClassCEST.RetornarDadosCEST(DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.AsString, DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST_NCM.AsString);
  try
    if (vCEST.CestCodigo = EmptyStr) then
    begin
      DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.Clear;
      DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST_NCM.Clear;
      dbedtPRDT_CEST.SetFocus;
      raise Exception.Create('CEST informado não Existe');
    end;
    DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST_NCM.AsString := vCEST.CestNcm;
  finally
    FreeAndNil(vCEST);
  end;
end;

procedure TFrmManProdutoAlterar.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  if (dbedtPRD_GRUPO.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(DMProduto.fdmtbPRODUTO_ALTERARPRD_GRUPO.AsInteger);
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      DMProduto.fdmtbPRODUTO_ALTERARPRD_GRUPO.Clear;
      dbedtPRD_GRUPO.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TFrmManProdutoAlterar.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  if (dbedtPRD_MARCA.Text = EmptyStr) then
  begin
    edtDescricaoMarca.Clear;
    Exit;
  end;
  vProdMarca := UClassProdMarca.RetornaDadosMarca(StrToInt(dbedtPRD_MARCA.Text));
  try
    if (vProdMarca.PMarId = 0) then
    begin
      edtDescricaoMarca.Clear;
      DMProduto.fdmtbPRODUTO_ALTERARPRD_MARCA.Clear;
      dbedtPRD_MARCA.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;

end;

procedure TFrmManProdutoAlterar.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (dbedtPRD_NCM.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.Clear;
        dbedtPRD_NCM.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vNCM);
  end;

end;

procedure TFrmManProdutoAlterar.CarregarDadosNCMGrupo;
var
  vNCMGrupo : TNCMGrupo;
begin
  dbedtPRD_NCM.Enabled := True;
  dbcbbPRDT_ICMS_CST.Enabled := True;
  pnlICMSRegimeNormal.Enabled := True;
  edtGrupoTributacao.Clear;
  if not(DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.AsInteger > 0) then
    Exit;
  vNCMGrupo := UClassNCMGrupo.RetornarDadosNCMGrupo(DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.AsInteger);
  try
    edtGrupoTributacao.Text := vNCMGrupo.NcmgDescricao;
    if (vNCMGrupo.NcmgId = 0) then
    begin
      DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.Clear;
      edtGrupoTributacao.Clear;
      dbedtPRDT_GRUPO_TRIB.SetFocus;
      raise Exception.Create('Grupo de Tributação informada não existe.');
    end;
    DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString := vNCMGrupo.NcmgNCM;
    dbedtPRD_NCM.Enabled := False;
    dbcbbPRDT_ICMS_CST.Enabled := False;
    EncontrarCest;
    CarregarDadosTributo;
    if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsString = EmptyStr) then
      raise Exception.Create('Grupo de Tributação não possui tributação cadastrada para esse produto - VERIFIQUE');
  finally
    FreeAndNil(vNCMGrupo);
  end;
end;

procedure TFrmManProdutoAlterar.CarregarDadosSubGrupo;
var
  vProdGrupo: TProdSubGrupo;
begin
  if (dbedtPRD_SUB_GRUPO.Text = EmptyStr) then
  begin
    edtDescricaoSubGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdSubGrupo.RetornaDadosSubGrupo(DMProduto.fdmtbPRODUTO_ALTERARPRD_SUB_GRUPO.AsInteger);
  try
    if (vProdGrupo.PSubGrupId = 0) then
    begin
      edtDescricaoSubGrupo.Clear;
      DMProduto.fdmtbPRODUTO_ALTERARPRD_SUB_GRUPO.Clear;
      dbedtPRD_SUB_GRUPO.SetFocus;
      raise Exception.Create('[Sub Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PSubGrupoNome;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TFrmManProdutoAlterar.CarregarDadosTributo;
var
  vObjNCMTributacao: TNCMTributo;
  vObjNatOpPadrao: TNaturezaOperacao;
  vTipoProd: string;
  vGrupoTrib: Integer;
begin
  // Buscar tributação do ncm
  vObjNatOpPadrao := UClassNaturezaOperacao.RetornarNatOpPadrao('E');
  try
    // Buscar tributação do ncm
    if (vObjNatOpPadrao.NopCfopGrupo > 0) then
    begin
      try
        if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_TIPO_PRODUTO.AsString = '04') then
          vTipoProd := 'I'
        else
        if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_TIPO_PRODUTO.AsString = '00') then
          vTipoProd := 'C';

        vGrupoTrib := DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.AsInteger;
        vObjNCMTributacao := UClassNCMGrupo.RetornarDadosTributo(vGrupoTrib, vObjNatOpPadrao.NopCfopGrupo, DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString, TGlobal.GetInstance.EstSigla, 'T', vTipoProd);

        // Se Encontrar tributação no NCM
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ORIGEM.AsString   := vObjNCMTributacao.NcmtIcmsOrigem;
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsString      := vObjNCMTributacao.NcmtIcmsCst;
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ALIQ.AsFloat      := vObjNCMTributacao.NcmtIcmsAliq;
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_RED_BC.AsFloat    := vObjNCMTributacao.NcmtIcmsRedBc;
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_ALIQ.AsFloat   := vObjNCMTributacao.NcmtIcmsStAliq;
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_MVA.AsFloat       := vObjNCMTributacao.NcmtIcmsStMva;
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_ST_RED_BC.AsFloat := vObjNCMTributacao.NcmtIcmsStRedBc;
      finally
        FreeAndNil(vObjNCMTributacao);
      end;
    end;
  finally
    FreeAndNil(vObjNatOpPadrao);
  end;
  HabilitarCamposTributacao;
end;

procedure TFrmManProdutoAlterar.dbcbbPRDT_ICMS_CSTExit(Sender: TObject);
begin
  inherited;
  HabilitarCamposTributacao;
  EncontrarCest;
end;

procedure TFrmManProdutoAlterar.dbedtPRDT_CESTButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCEST.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CEST';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.AsString     := DMCEST.fdqryPESQUISA_CESTCEST_CODIGO.AsString;
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST_NCM.AsString := DMCEST.fdqryPESQUISA_CESTCEST_NCM.AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCEST.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRDT_CESTExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCEST;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRDT_GRUPO_TRIBButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCMGrupo.RetornarQueryPesquisa(), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Tributação';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdmtbPRODUTO_ALTERARPRDT_GRUPO_TRIB.AsInteger := DMNCMGrupo.fdqryPESQUISA_NCM_GRUPONCMG_ID.AsInteger;
        CarregarDadosNCMGrupo;
        dbedtPRDT_GRUPO_TRIB.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCMGrupo.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRDT_GRUPO_TRIBExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCMGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRD_GRUPOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdmtbPRODUTO_ALTERARPRD_GRUPO.AsInteger := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsInteger;
      CarregarDadosGrupo;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRD_GRUPOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRD_MARCAButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdMarca.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdmtbPRODUTO_ALTERARPRD_MARCA.AsInteger := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsInteger;
      CarregarDadosMarca;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdMarca.AbrirQueryLista;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRD_MARCAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosMarca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRD_NCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRD_NCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRD_SUB_GRUPOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProdSubGrupo.AbrirQueryLista;
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdSubGrupo.fdqryLISTA_SUB_GRUPO, 688, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Sub Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdmtbPRODUTO_ALTERARPRD_SUB_GRUPO.AsInteger := DMProdSubGrupo.fdqryLISTA_SUB_GRUPOPSGR_ID.AsInteger;
      CarregarDadosSubGrupo;
    end;
  finally
    FrmPesquisar.Release;
    UClassProdGrupo.FecharQueryLista;
  end;
end;

procedure TFrmManProdutoAlterar.dbedtPRD_SUB_GRUPOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSubGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoAlterar.EncontrarCest;
var
  vCest: TCEST;
begin
  if (DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString = EmptyStr) and (DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.AsString <> EmptyStr) then
    Exit;
  vCest := UClassCEST.EncontrarCestNcm(DMProduto.fdmtbPRODUTO_ALTERARPRD_NCM.AsString);
  DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST.AsString := vCest.CestCodigo;
  DMProduto.fdmtbPRODUTO_ALTERARPRDT_CEST_NCM.AsString := vCest.CestNcm;
end;

procedure TFrmManProdutoAlterar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMProduto.fdmtbPRODUTO_ALTERAR.Close;
end;

procedure TFrmManProdutoAlterar.FormShow(Sender: TObject);
begin
  Acao := 'A';
  inherited;
  if (TGlobal.GetInstance.EmpCrt = 1) then
    pgcICMS.ActivePage := tsSimplesNacional
  else
    pgcICMS.ActivePage := tsRegimeNormal;
  tsDadosPrincipais.Visible := True;
  DMProduto.fdmtbPRODUTO_ALTERAR.Open;
  DMProduto.fdmtbPRODUTO_ALTERAR.Insert;

  // Abrir Query Unidades
  UClassUnidadeMedida.AbrirQueryPesquisa;
end;

procedure TFrmManProdutoAlterar.HabilitarCamposTributacao;
begin
  if (DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsString = EmptyStr) then
  begin
    dbedtPRDT_ICMS_ALIQ.Enabled      := False;
    dbedtPRDT_ICMS_RED_BC.Enabled    := False;
    dbedtPRDT_ICMS_ST_ALIQ.Enabled   := False;
    dbedtPRDT_ICMS_MVA.Enabled       := False;
    dbedtPRDT_ICMS_ST_RED_BC.Enabled := False;
    Exit;
  end;

  dbedtPRDT_ICMS_ALIQ.Enabled      :=  DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsInteger in [00, 10, 20, 70, 90];
  dbedtPRDT_ICMS_RED_BC.Enabled    :=  DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsInteger in [20, 70];
  dbedtPRDT_ICMS_ST_ALIQ.Enabled   :=  DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsInteger in [10, 70];
  dbedtPRDT_ICMS_MVA.Enabled       :=  DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsInteger in [10, 70];
  dbedtPRDT_ICMS_ST_RED_BC.Enabled :=  DMProduto.fdmtbPRODUTO_ALTERARPRDT_ICMS_CST.AsInteger in [70];

  if (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = EmptyStr) then
  begin
    dbedtPRDT_ICMS_ST_ALIQ2.Enabled   := False;
    dbedtPRDT_ICMS_MVA2.Enabled       := False;
    dbedtPRDT_FCP_ST_ALIQ2.Enabled   := False;
  end
  else
  begin
    dbedtPRDT_ICMS_ST_ALIQ2.Enabled   :=  (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsInteger in [201, 202, 203]) or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '900');
    dbedtPRDT_ICMS_MVA2.Enabled       :=  (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsInteger in [201, 202, 203]) or (DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString = '900');
    dbedtPRDT_FCP_ST_ALIQ2.Enabled   := dbedtPRDT_ICMS_ST_ALIQ2.Enabled;
  end;
end;

function TFrmManProdutoAlterar.ValidarCampos(var mensagem: string): Boolean;
begin
//  if ((DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_ACAO.AsString <> EmptyStr) and not(DMProduto.fdmtbPRODUTO_ALTERARPRD_MARKUP.AsCurrency > 0)) then
//  begin
//    mensagem := 'Valor para alteração de preço não informada - Verifique!';
//    dbedtPRD_PRECO_VALOR.SetFocus;
//    Result := False;
//    exit;
//  end;
//  if ((DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_ACAO.AsString = EmptyStr) and (DMProduto.fdmtbPRODUTO_ALTERARPRD_PRECO_VALOR.AsCurrency > 0)) then
//  begin
//    mensagem := 'Ação para alteração de preço não informada - Verifique!';
//    dbcbbPRD_PRECO_ACAO.SetFocus;
//    Result := False;
//    exit;
//  end;
  Result := True;
end;

end.
