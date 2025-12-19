unit UManNotaFiscalRecebidaImpCTe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, JvToolEdit, cxTextEdit, Vcl.Mask, JvExMask, JvDBControls,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxCheckBox, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxProgressBar,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManNotaFiscalRecebidaImpCTe = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label73: TLabel;
    btnAlterarServico: TSpeedButton;
    btnIncluirServico: TSpeedButton;
    Label74: TLabel;
    dbedtNF_NAT_OP: TJvDBComboEdit;
    edtDescNatOp: TcxTextEdit;
    dbedtNF_CFOP: TJvDBComboEdit;
    dbedtNF_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    grpNotasFiscais: TGroupBox;
    pnlTitulo: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    edtCarga: TcxTextEdit;
    edtNrCTe: TcxTextEdit;
    cbbEmpresa: TcxLookupComboBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CTE_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MODALIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_REMETENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REM_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEST_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_IND_TOMADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TOMARDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_IND_LOTACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TIPO_SERV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CARGA_ORDEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RETIRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_NAT_OP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CFOP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_EXPEDIDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RECEBEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_EMITIR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VEICULO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RNTRC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_BC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_RED_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CRED_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CRED_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_BC_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_INTER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_PARTILHA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DIFAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FCP_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FCP_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_PROD_PRED: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_OUT_CAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FORMA_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pbProgresso: TcxProgressBar;
    lbl1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtNF_NAT_OPButtonClick(Sender: TObject);
    procedure dbedtNF_NAT_OPExit(Sender: TObject);
    procedure dbedtNF_CFOPButtonClick(Sender: TObject);
    procedure dbedtNF_CFOPExit(Sender: TObject);
    procedure dbedtNF_PRODUTOExit(Sender: TObject);
    procedure dbedtNF_PRODUTOButtonClick(Sender: TObject);
    procedure btnIncluirServicoClick(Sender: TObject);
    procedure btnAlterarServicoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtNF_NAT_OPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtNF_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherFiltros();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosNatOp();
    procedure CarregarDadosCFOP();
    procedure CarregarDadosProduto();
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalRecebidaImpCTe: TFrmManNotaFiscalRecebidaImpCTe;
  vDataInicial, vDataFinal: TDate;
  vEmpresa, vCarga, vNrCte: String;
  vHint: THintWindow;
implementation

{$R *.dfm}

uses UDMNotaFiscalRecebida, UClassGlobal, UDMEmpresa, UClassNotaFiscalRecebida,
  UClassConhecimentoTransp, UClassNaturezaOperacao, UClassCFOP, UClassProduto,
  UntPesquisar, UDMNaturezaOperacao, UDMCfop, UDMProduto, UManProduto;

procedure TFrmManNotaFiscalRecebidaImpCTe.btnAlterarServicoClick(
  Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtNF_PRODUTO.Enabled) then
      dbedtNF_PRODUTO.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    pnlDados.Enabled := False;
    pnlControles.Enabled := False;
    pbProgresso.Position := 0;
    pbProgresso.Visible := True;
    try
      UClassNotaFiscalRecebida.ImportarCTes;
    finally
      pnlDados.Enabled := True;
      pnlControles.Enabled := True;
    end;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.AlterarSelecaoCTes('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Active) and (StrToIntDef(vEmpresa, 0) > 0) then
      UClassConhecimentoTransp.DesmarcarTodosCTes(DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida, StrToIntDef(vEmpresa, 0));

    if (cbbEmpresa.Text = EmptyStr) then
    begin
      cbbEmpresa.SetFocus;
      raise Exception.Create('Empresa não informada - VERIFIQUE!!!');
    end;

    PreencherFiltros();

    if not(vDataFinal > 0) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Emissão Final não informada - VERIFIQUE!!!');
    end;

    if (vDataFinal < vDataInicial) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Emissão Final não pode ser menor que a Emissão Inicial - VERIFIQUE!!!');
    end;

    vHint := TGlobal.GetInstance.MensagemAviso('Buscando CT-es ... Aguarde', 0);
    try
      UClassNotaFiscalRecebida.AbrirQuerySelCTe(vEmpresa, vCarga, vNrCte, vDataInicial, vDataFinal);
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.btnIncluirServicoClick(
  Sender: TObject);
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

procedure TFrmManNotaFiscalRecebidaImpCTe.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.AlterarSelecaoCTes('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_CFOP.AsString = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_CFOP.AsString);
  try
    if (vCFOP.CfopCodigo = EmptyStr) then
    begin
      DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_CFOP.Clear;
      dbedtNF_CFOP.SetFocus;
      raise Exception.Create('CFOP informado não Existe');
    end;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.CarregarDadosNatOp;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  edtDescNatOp.Clear;
  if not(DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_NAT_OP.AsInteger > 0) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_NAT_OP.AsInteger);
  edtDescNatOp.Text := vNaturezaOperacao.NopDescricaoNF;

  DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_CFOP.AsString := vNaturezaOperacao.NopCfop;
  if (vNaturezaOperacao.NopId = 0) then
  begin
    DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_NAT_OP.Clear;
    edtDescNatOp.Clear;
    dbedtNF_NAT_OP.SetFocus;
    raise Exception.Create('Natureza de operação informada não Existe');
  end;
  if (vNaturezaOperacao.NopEmitirReceber = 'E') then
  begin
    DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_NAT_OP.Clear;
    edtDescNatOp.Clear;
    dbedtNF_NAT_OP.SetFocus;
    raise Exception.Create('Natureza de operação informada deve ser de RECEBIMENTO');
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.AsString = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.Clear;
      dbedtNF_PRODUTO.SetFocus;
      raise Exception.Create('Serviço informado não Existe');
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.Clear;
      dbedtNF_PRODUTO.SetFocus;
      raise Exception.Create('Serviço informado INATIVO');
    end;
    if (vProduto.PrdTipoProduto <> 'S') then
    begin
      DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.Clear;
      dbedtNF_PRODUTO.SetFocus;
      raise Exception.Create('Produto informado não é do tipo SERVIÇO');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.dbedtNF_CFOPButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa('S'), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_CFOP.AsString := DMCFOP.fdqryPESQUISA_CFOPCFOP_CODIGO.AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.dbedtNF_CFOPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOP;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.dbedtNF_NAT_OPButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('R'), 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_NAT_OP.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
        dbedtNF_NAT_OP.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.dbedtNF_NAT_OPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.dbedtNF_NAT_OPKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNF_NAT_OP.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNF_NAT_OPButtonClick(Sender);
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.dbedtNF_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(False, False, True), 800, 600);
  try
    DMProduto.fdqryPESQUISA_PRODUTO.Filtered := False;
    DMProduto.fdqryPESQUISA_PRODUTO.Filter   := 'prd_tipo_produto = ''SERVIÇO''';
    DMProduto.fdqryPESQUISA_PRODUTO.Filtered := True;
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Serviço';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAONF_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtNF_PRODUTO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      DMProduto.fdqryPESQUISA_PRODUTO.Filtered := False;
      UClassProduto.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.dbedtNF_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.dbedtNF_PRODUTOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtNF_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtNF_PRODUTOButtonClick(Sender);
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Active) and (StrToIntDef(vEmpresa, 0) > 0) then
    UClassConhecimentoTransp.DesmarcarTodosCTes(DMNotaFiscalRecebida.fdtrnsNotaFiscalRecebida, StrToIntDef(vEmpresa, 0));
  DMNotaFiscalRecebida.fdqrySEL_CONHECIMENTO_TRANSP.Close;
  DMEmpresa.fdqryLISTA_EMPRESA.Close;
  DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAO.Close;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.FormShow(Sender: TObject);
begin
  inherited;
  pbProgresso.Visible := False;
  DMEmpresa.fdqryLISTA_EMPRESA.Open;
  DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAO.Open;
  DMNotaFiscalRecebida.fdmtbNF_CAMPOS_PADRAO.edit;
  edtDataInicial.Date := getDate;
  edtDataFinal.Date := getDate;
  dbedtNF_NAT_OP.SetFocus;
  //cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
end;

procedure TFrmManNotaFiscalRecebidaImpCTe.PreencherFiltros;
begin
  vEmpresa     := DMEmpresa.fdqryLISTA_EMPRESAEMP_ID.AsString;
  vCarga       := edtCarga.Text;
  vNrCte       := edtNrCTe.Text;
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

function TFrmManNotaFiscalRecebidaImpCTe.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NATUREZA OPERAÇÃO', dbedtNF_NAT_OP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNF_NAT_OP.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CFOP', dbedtNF_CFOP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNF_CFOP.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SERVIÇO', dbedtNF_PRODUTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNF_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
