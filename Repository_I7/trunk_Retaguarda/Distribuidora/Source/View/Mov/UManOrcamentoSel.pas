unit UManOrcamentoSel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxCalc, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.StdCtrls, JvToolEdit, cxTextEdit, Vcl.Mask, JvExMask, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils, FireDAC.Comp.Client,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus,
  dxDateRanges, dxScrollbarAnnotations, cxButtons;

type
  TfrmManOrcamentoSel = class(TFrmManPadrao)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    pnlCabecalho: TPanel;
    Label6: TLabel;
    Label4: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    edtRazaoSocial: TcxTextEdit;
    edtCodCliente: TJvComboEdit;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1ORC_SELECIONAR_NFCE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_TIPO_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCLI_TELEFONE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_DT_FATURAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_DESCONTO_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_ACRESCIMO_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_PERC_COMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_VALOR_COMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_NR_NF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_COMANDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_STATUS_DELIVERY: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COL_APELIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1ORC_TIPO_ENTREGA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1NFE_FORMA_DESC_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1NF_DATA_SAIDA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1NF_HORA_SAIDA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORC_USU_CANCELOU: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1ORC_USU_DT_CANCELADO: TcxGridDBColumn;
    cxgrdbclmnORC_LISTA_PGTO: TcxGridDBColumn;
    cxgrdbclmnORC_DEVOLVIDO: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnItensDBTableView1CadastroDBTableView2ORCP_PARCELA: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1CadastroDBTableView2ORCP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1CadastroDBTableView2ORCP_VALOR: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView3: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView3ORCP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3ORCP_VALOR: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    procedure CarregarDadosCliente();
    procedure MarcarOrcamentos(str: string);
    procedure IncluirOrcamentoItem();
    procedure DesmarcarOrcamentos();

    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManOrcamentoSel: TfrmManOrcamentoSel;
  vSqlPadrao: string;

implementation

uses
  UDMOrcamento, UClassOrcamento, UDMNotaFiscalEmitida, UClassCliente, UClassGlobal, UClassNotaFiscalEmitida, UClassProduto, UClassNCM, UClassNCMGrupo, UDMBase;

{$R *.dfm}

procedure TfrmManOrcamentoSel.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManOrcamentoSel.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMOrcamento.fdqryORCAMENTO_SEL.Active) then
    begin
      if (DMOrcamento.fdqryORCAMENTO_SEL.State in [dsEdit, dsInsert]) then
        DMOrcamento.fdqryORCAMENTO_SEL.Post;
      Self.IncluirOrcamentoItem();
    end;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryORCAMENTO_SEL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManOrcamentoSel.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    Self.MarcarOrcamentos('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoSel.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Emissão Inicial não pode ser maior que a Data de Emissão Final');
      edtVenctoInicial.SetFocus;
    end;
    Self.DesmarcarOrcamentos;
    UClassOrcamento.FiltrarQuerySelecionarOrcamento(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
                                                    StrToIntDef(edtCodCliente.Text, 0),
                                                    edtVenctoInicial.Date,
                                                    edtVenctoFinal.Date);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryORCAMENTO_SEL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoSel.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    Self.MarcarOrcamentos('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrcamentoSel.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (edtCodCliente.Text = EmptyStr) then
  begin
    edtRazaoSocial.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodCliente.Text));
  try
    edtRazaoSocial.Text := vCliente.CliRSocialNome;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        edtCodCliente.Clear;
        edtRazaoSocial.Clear;
        edtCodCliente.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManOrcamentoSel.DesmarcarOrcamentos;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE TB_ORCAMENTO                            ');
    Query.SQL.Add(' SET TB_ORCAMENTO.ORC_SELECIONAR_NFCE = ''N''   ');

    Query.SQL.Add(' where  (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');

    if (StrToIntDef(edtCodCliente.Text, 0) > 0) then
      Query.SQL.Add('    and (tb_orcamento.orc_cliente = ' + QuotedStr(edtCodCliente.Text) + ') ');

    Query.SQL.Add('    and ((tb_orcamento.orc_status <> ''C'') and (tb_orcamento.orc_status <> ''I'')) ');

    if (edtVenctoFinal.Date >= edtVenctoInicial.Date) and (edtVenctoFinal.Date > 0) then
      Query.SQL.Add(' and ( tb_orcamento.orc_dt_Emissao between ' + TGlobal.GetInstance.DataSQL(edtVenctoInicial.Date) + ' and ' + TGlobal.GetInstance.DataSQL(edtVenctoFinal.Date) + ')');

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmManOrcamentoSel.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir Query Selecionar Recebimentos
  cxgrdbtblvwCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  vSqlPadrao := DMOrcamento.fdqryORCAMENTO_SEL.SQL.Text;
  // Selecionar Orcamento
//  UClassOrcamento.FiltrarQuerySelecionarOrcamento(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger,
//                                                  StrToIntDef(edtCodCliente.Text, 0),
//                                                  0,
//                                                  0);

  edtCodCliente.Text := IntToStr(ParametroAbertura.pInteger02);
  CarregarDadosCliente;

  cxgrdCadastro.SetFocus;
end;

procedure TfrmManOrcamentoSel.IncluirOrcamentoItem;
var
  pAbertura: TParametro;
  pObjCliente: TCliente;
  pObjNCMTributacao: TNCMTributo;
  vProduto: TProduto;
  vTipoProd, vVaiAgrupar: string;
  Query: TFDQuery;
begin
  // Limpar itens já lançados na nota atual
  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
  //   Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;

  // Abrir Query e percorrer importando os itens
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMOrcamento.fdtrnsOrcamento;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  select                                                                                           ');
    Query.SQL.Add('       tb_orcamento_item.orci_unidade,                                                             ');
    Query.SQL.Add('       tb_produto.prd_ncm,                                                                         ');
    Query.SQL.Add('       tb_produto.prd_descricao,                                                                   ');
    Query.SQL.Add('       avg(tb_produto.prd_preco_custo) as prd_preco_custo,                                         ');
    Query.SQL.Add('       tb_orcamento_item.orci_produto,                                                             ');
    Query.SQL.Add('       tb_orcamento_item.orci_produto_digitado,                                                    ');
    Query.SQL.Add('       tb_orcamento_item.orci_status,                                                              ');
    Query.SQL.Add('       tb_orcamento_item.orci_grade,                                                               ');
    Query.SQL.Add('       sum(tb_orcamento_item.orci_quantidade) as orci_quantidade,                                  ');
    Query.SQL.Add('       sum(tb_orcamento_item.orci_valor_total) as orci_valor_total,                                ');
    Query.SQL.Add('       sum(tb_orcamento_item.orci_sub_total) as orci_sub_total,                                    ');
    Query.SQL.Add('       tb_orcamento_item.orci_fator_conversao,                                                     ');
    Query.SQL.Add('       tb_orcamento_item.orci_qtde_conversao,                                                      ');
    Query.SQL.Add('       tb_orcamento_item.orci_valor_unitario,                                                      ');
    Query.SQL.Add('       sum(coalesce(tb_orcamento_item.orci_acrescimo_rateado, 0)) as orci_acrescimo_rateado,       ');
    Query.SQL.Add('       sum(coalesce(tb_orcamento_item.orci_desconto_rateado, 0)) as orci_desconto_rateado,         ');
    Query.SQL.Add('       tb_orcamento_item.orci_valor_desconto,                                                      ');
    Query.SQL.Add('       tb_orcamento_item.orci_valor_acrescimo,                                                     ');
    Query.SQL.Add('       tb_produto_tributo.prdt_empresa,                                                            ');
    Query.SQL.Add('       tb_produto_tributo.prdt_produto,                                                            ');
    Query.SQL.Add('       tb_produto_tributo.prdt_tipo_produto,                                                       ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_cst,                                                           ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_aliq,                                                          ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_mod_bc,                                                        ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_st_mod_bc,                                                     ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_st_aliq,                                                       ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_st_red_bc,                                                     ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_red_bc,                                                        ');
    Query.SQL.Add('       tb_produto_tributo.prdt_ipi_cst,                                                            ');
    Query.SQL.Add('       tb_produto_tributo.prdt_ipi_aliq,                                                           ');
    Query.SQL.Add('       tb_produto_tributo.prdt_pis_cst_sai,                                                        ');
    Query.SQL.Add('       tb_produto_tributo.prdt_pis_nat,                                                            ');
    Query.SQL.Add('       tb_produto_tributo.prdt_pis_aliq_sai,                                                       ');
    Query.SQL.Add('       tb_produto_tributo.prdt_pis_cst_ent,                                                        ');
    Query.SQL.Add('       tb_produto_tributo.prdt_pis_aliq_ent,                                                       ');
    Query.SQL.Add('       tb_produto_tributo.prdt_confins_cst_sai,                                                    ');
    Query.SQL.Add('       tb_produto_tributo.prdt_confins_nat,                                                        ');
    Query.SQL.Add('       tb_produto_tributo.prdt_confins_aliq_sai,                                                   ');
    Query.SQL.Add('       tb_produto_tributo.prdt_confins_cst_ent,                                                    ');
    Query.SQL.Add('       tb_produto_tributo.prdt_confins_aliq_ent,                                                   ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_origem,                                                        ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_csosn,                                                         ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_mva,                                                           ');
    Query.SQL.Add('       tb_produto_tributo.prdt_icms_aliq_cred                                                      ');
    Query.SQL.Add('   from tb_orcamento_item                                                                          ');
    Query.SQL.Add('      left outer join tb_produto on (tb_orcamento_item.orci_empresa = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto = tb_produto.prd_id) ');
    Query.SQL.Add('      left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto) ');
    Query.SQL.Add('      left outer join tb_orcamento on (tb_orcamento.orc_empresa = tb_orcamento_item.orci_empresa) and (tb_orcamento.orc_id = tb_orcamento_item.orci_orcamento) ');

    Query.SQL.Add(' where  (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ') ');

    if (StrToIntDef(edtCodCliente.Text, 0) > 0) then
      Query.SQL.Add('    and (tb_orcamento.orc_cliente = ' + QuotedStr(edtCodCliente.Text) + ') ');

    Query.SQL.Add('    and ((tb_orcamento.orc_status <> ''C'') and (tb_orcamento.orc_status <> ''I'')) ');

    if (edtVenctoFinal.Date >= edtVenctoInicial.Date) and (edtVenctoFinal.Date > 0) then
      Query.SQL.Add(' and ( tb_orcamento.orc_dt_Emissao between ' + TGlobal.GetInstance.DataSQL(edtVenctoInicial.Date) + ' and ' + TGlobal.GetInstance.DataSQL(edtVenctoFinal.Date) + ')');

    Query.SQL.Add('      and                                                                                          ');
    Query.SQL.Add('         (coalesce(tb_orcamento.orc_selecionar_nfce, ''S'') = ''S'')                               ');
    Query.SQL.Add('                                                                                                   ');
    Query.SQL.Add('    group by                                                                                       ');
    Query.SQL.Add('           tb_orcamento_item.orci_unidade,                                                         ');
    Query.SQL.Add('           tb_produto.prd_ncm,                                                                     ');
    Query.SQL.Add('           tb_produto.prd_descricao,                                                               ');
    Query.SQL.Add('           tb_orcamento_item.orci_produto,                                                         ');
    Query.SQL.Add('           tb_orcamento_item.orci_produto_digitado,                                                ');
    Query.SQL.Add('           tb_orcamento_item.orci_status,                                                          ');
    Query.SQL.Add('           tb_orcamento_item.orci_grade,                                                           ');
    Query.SQL.Add('           tb_orcamento_item.orci_valor_unitario,                                                  ');
    Query.SQL.Add('           tb_orcamento_item.orci_fator_conversao,                                                 ');
    Query.SQL.Add('           tb_orcamento_item.orci_qtde_conversao,                                                  ');
    Query.SQL.Add('           tb_orcamento_item.orci_valor_desconto,                                                  ');
    Query.SQL.Add('           tb_orcamento_item.orci_valor_acrescimo,                                                 ');
    Query.SQL.Add('           tb_orcamento_item.orci_selecionado,                                                     ');
    Query.SQL.Add('           tb_produto_tributo.prdt_empresa,                                                        ');
    Query.SQL.Add('           tb_produto_tributo.prdt_produto,                                                        ');
    Query.SQL.Add('           tb_produto_tributo.prdt_tipo_produto,                                                   ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_cst,                                                       ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_aliq,                                                      ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_mod_bc,                                                    ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_st_mod_bc,                                                 ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_st_aliq,                                                   ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_st_red_bc,                                                 ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_red_bc,                                                    ');
    Query.SQL.Add('           tb_produto_tributo.prdt_ipi_cst,                                                        ');
    Query.SQL.Add('           tb_produto_tributo.prdt_ipi_aliq,                                                       ');
    Query.SQL.Add('           tb_produto_tributo.prdt_pis_cst_sai,                                                    ');
    Query.SQL.Add('           tb_produto_tributo.prdt_pis_nat,                                                        ');
    Query.SQL.Add('           tb_produto_tributo.prdt_pis_aliq_sai,                                                   ');
    Query.SQL.Add('           tb_produto_tributo.prdt_pis_cst_ent,                                                    ');
    Query.SQL.Add('           tb_produto_tributo.prdt_pis_aliq_ent,                                                   ');
    Query.SQL.Add('           tb_produto_tributo.prdt_confins_cst_sai,                                                ');
    Query.SQL.Add('           tb_produto_tributo.prdt_confins_nat,                                                    ');
    Query.SQL.Add('           tb_produto_tributo.prdt_confins_aliq_sai,                                               ');
    Query.SQL.Add('           tb_produto_tributo.prdt_confins_cst_ent,                                                ');
    Query.SQL.Add('           tb_produto_tributo.prdt_confins_aliq_ent,                                               ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_origem,                                                    ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_csosn,                                                     ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_mva,                                                       ');
    Query.SQL.Add('           tb_produto_tributo.prdt_icms_aliq_cred                                                  ');
    Query.SQL.Add('   order by prd_descricao                                                                          ');

    //Query.ParamByName('orci_empresa').AsInteger := TGlobal.GetInstance.EmpId;

//    Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlorcsel.txt');
    Query.Open();
    Query.First;
    try
      while not(Query.Eof) do
      begin
        // Testando NCM
        if (Query.FieldByName('prdt_icms_csosn').AsString = EmptyStr) and (tglobal.GetInstance.EmpCrt = 1) then
          raise Exception.Create('Produto: ' + Query.FieldByName('orci_produto').AsString + ' - ' + Query.FieldByName('prd_descricao').AsString + sLineBreak +
                                 'não possui CSOSN cadastrada.');

        vProduto := UClassProduto.RetornarDadosProduto(Query.FieldByName('orci_produto').AsInteger);

        try
          // Inserir Nota Fiscal Item
          UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);

            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := Query.FieldByName('orci_produto').AsInteger;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := Query.FieldByName('prd_descricao').AsString;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := Query.FieldByName('orci_quantidade').AsFloat;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := (Query.FieldByName('orci_sub_total').AsFloat / Query.FieldByName('orci_quantidade').AsFloat);
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := Query.FieldByName('orci_fator_conversao').AsString;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := Query.FieldByName('orci_qtde_conversao').AsFloat;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CUSTO.AsFloat             := Query.FieldByName('prd_preco_custo').AsFloat;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_STATUS.AsString           := Query.FieldByName('orci_status').AsString;
            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO.AsString := Query.FieldByName('orci_produto_digitado').AsString;

            // Apenas desconto rateado
//            if (DMNFCe.fdqryTB_NFCeECF_DESCONTO_NFCE.AsString <> 'S') then
//            begin
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO.AsFloat    := Query.FieldByName('orci_valor_desconto').AsFloat +
                                                                                           Query.FieldByName('orci_desconto_rateado').AsFloat;

              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS.AsFloat    := Query.FieldByName('orci_valor_acrescimo').AsFloat +
                                                                                           Query.FieldByName('orci_acrescimo_rateado').AsFloat;
//            end;

            if (Query.FieldByName('orci_unidade').AsString <> EmptyStr) then
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString        := Query.FieldByName('orci_unidade').AsString;

            DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := Query.FieldByName('prdt_tipo_produto').AsString;

            if (Query.FieldByName('prd_ncm').AsString <> EmptyStr) then
              DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString           := Query.FieldByName('prd_ncm').AsString;

            // Tributação Produto
            UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);

            UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem('I');

          UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

        finally
          FreeAndNil(vProduto);
        end;

        Query.Next;
      end;
    except
      on E : Exception do
      begin
        raise Exception.Create('Erro ao carregar Tributação produto: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + sLineBreak + e.Message);
      end;
    end;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

procedure TfrmManOrcamentoSel.MarcarOrcamentos(str: string);
var
  registro: TBookmark;
begin
  if not(DMOrcamento.fdqryORCAMENTO_SEL.Active) then
    Exit;
  registro := DMOrcamento.fdqryORCAMENTO_SEL.GetBookmark;
  try
    DMOrcamento.fdqryORCAMENTO_SEL.First;
    while not(DMOrcamento.fdqryORCAMENTO_SEL.Eof) do
    begin
      DMOrcamento.fdqryORCAMENTO_SEL.Edit;
      DMOrcamento.fdqryORCAMENTO_SELORC_SELECIONAR_NFCE.AsString := str;
      DMOrcamento.fdqryORCAMENTO_SEL.Post;
      DMOrcamento.fdqryORCAMENTO_SEL.Next
    end;
  finally
    if (registro <> nil) and (DMOrcamento.fdqryORCAMENTO_SEL.RecordCount > 0) then
    begin
      DMOrcamento.fdqryORCAMENTO_SEL.GotoBookmark(registro);
      DMOrcamento.fdqryORCAMENTO_SEL.FreeBookmark(registro);
    end;
    DMOrcamento.fdqryORCAMENTO_SEL.EnableControls;
  end;
end;

end.
