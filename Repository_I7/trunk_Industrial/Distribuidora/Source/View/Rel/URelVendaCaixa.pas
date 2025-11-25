unit URelVendaCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask,
  cxTextEdit, JvExStdCtrls, JvCombobox, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxSkinsCore, dxSkinBlack,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmRelVendaCaixa = class(TFrmRelPadrao)
    pnlTopo: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpFechamento: TGroupBox;
    edtFechamento: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    pnlCaixa: TPanel;
    grpCaixa: TGroupBox;
    edtCaixa: TJvComboEdit;
    edtDescricaoCaixa: TcxTextEdit;
    pnlUsuario: TPanel;
    grpProduto: TGroupBox;
    edtUsuario: TJvComboEdit;
    edtNomeUsuario: TcxTextEdit;
    fdqryRel_Venda_Caixa: TFDQuery;
    pnlCliente: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    fdqryRel_Venda_Cupom: TFDQuery;
    fdqryRel_Venda_CupomCFI_EMPRESA: TIntegerField;
    fdqryRel_Venda_CupomCFI_ID: TIntegerField;
    fdqryRel_Venda_CupomCFI_NR_ITENS: TBCDField;
    fdqryRel_Venda_CupomCFI_SITUACAO: TStringField;
    fdqryRel_Venda_CupomCFI_USUARIO: TIntegerField;
    fdqryRel_Venda_CupomCFI_VALOR_TOTAL: TBCDField;
    fdqryRel_Venda_CupomCFI_ECF: TIntegerField;
    fdqryRel_Venda_CupomUSU_NOME: TStringField;
    fdqryRel_Venda_CupomCLI_FANTASIA_APELIDO: TStringField;
    fdqryRel_Venda_CupomCLI_RSOCIAL_NOME: TStringField;
    fdqryRel_Venda_CupomCFI_DT_EMISSAO: TDateField;
    fdqryRel_Venda_CupomECF_DESCRICAO: TStringField;
    fdqryRel_Venda_CupomCFI_CCF: TStringField;
    fdqryRel_Venda_CupomCFI_CLIENTE: TIntegerField;
    fdqryRel_Venda_Caixa_Forma_Pgto: TFDQuery;
    fdqryRel_Venda_Caixa_Forma_PgtoORCP_VALOR: TBCDField;
    fdqryRel_Venda_Caixa_Forma_PgtoORCP_ESPECIE_MOEDA: TStringField;
    fdqryRel_Venda_Caixa_Parcela: TFDQuery;
    fdqryRel_Venda_Caixa_ParcelaORCP_VALOR: TBCDField;
    fdqryRel_Venda_Caixa_ParcelaORCP_ESPECIE_MOEDA: TStringField;
    grpResumo: TGroupBox;
    cbbResumo: TJvComboBox;
    fdqryRel_Venda_Cupom_Forma_Pgto: TFDQuery;
    fdqryRel_Venda_Cupom_Forma_PgtoCFIP_VALOR: TBCDField;
    fdqryRel_Venda_Cupom_Forma_PgtoCFIP_ESPECIE_MOEDA: TStringField;
    fdqryRel_Venda_Cupom_Parcela: TFDQuery;
    fdqryRel_Venda_CupomCFI_VALOR_TROCO: TBCDField;
    fdqryRel_Venda_Cupom_ParcelaCFIP_VALOR: TBCDField;
    fdqryRel_Venda_Cupom_ParcelaCFIP_ESPECIE_MOEDA: TStringField;
    fdqryRel_Venda_CupomCFI_COO: TStringField;
    grpTipoData: TGroupBox;
    cbbTipoData: TJvComboBox;
    grpVendedor: TGroupBox;
    edtCodigoVendedor: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    fdqryRel_Venda_Caixa_ParcelaORCP_ORCAMENTO: TIntegerField;
    fdqryRel_Venda_CaixaORC_EMPRESA: TIntegerField;
    fdqryRel_Venda_CaixaORC_ID: TIntegerField;
    fdqryRel_Venda_CaixaORC_NR_ITENS: TBCDField;
    fdqryRel_Venda_CaixaORC_VALOR_TROCO: TBCDField;
    fdqryRel_Venda_CaixaORC_STATUS: TStringField;
    fdqryRel_Venda_CaixaORC_USUARIO: TIntegerField;
    fdqryRel_Venda_CaixaORC_VALOR_TOTAL: TBCDField;
    fdqryRel_Venda_CaixaORC_CLIENTE: TIntegerField;
    fdqryRel_Venda_CaixaORC_ECF: TIntegerField;
    fdqryRel_Venda_CaixaVDR_FANTASIA_APELIDO: TStringField;
    fdqryRel_Venda_CaixaCLI_FANTASIA_APELIDO: TStringField;
    fdqryRel_Venda_CaixaCLI_RSOCIAL_NOME: TStringField;
    fdqryRel_Venda_CaixaORC_DT_EMISSAO: TDateField;
    fdqryRel_Venda_CaixaECF_DESCRICAO: TStringField;
    fdqryRel_Venda_CaixaMEDIA_ITENS_POR_VENDA: TBCDField;
    fdqryRel_Venda_CaixaDIAS_TRABALHADOS: TIntegerField;
    fdqryRel_Venda_CaixaMEDIA_VENDAS_POR_DIA: TBCDField;
    fdqryRel_Venda_CaixaMEDIA_TICKET_VENDA: TBCDField;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCaixaExit(Sender: TObject);
    procedure edtCaixaButtonClick(Sender: TObject);
    procedure edtUsuarioExit(Sender: TObject);
    procedure edtUsuarioButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoVendedorButtonClick(Sender: TObject);
    procedure edtCodigoVendedorExit(Sender: TObject);
  private
    { Private declarations }
    procedure ImprimirRelatorioSistemaN();
    procedure ImprimirRelatorioSistemaS();

    procedure AbrirQueryRelVenda();
    procedure AbrirQueryRelVendaFormaPgto();
    procedure AbrirQueryRelVendaParcela();

    procedure FecharQueryRelVenda();
    procedure FecharQueryRelVendaFormaPgto();

    procedure AbrirQueryRelVendaFiscal();
    procedure AbrirQueryRelVendaFormaPgtoFiscal();
    procedure AbrirQueryRelVendaParcelaFiscal();

    procedure AbrirQueryRelCupons();
    procedure AbrirQueryRelCuponsFormaPgto();
    procedure AbrirQueryRelCuponsParcela(pCupom: integer);

    procedure FecharQueryRelCupons();
    procedure FecharQueryRelCuponsFormaPgto();
    procedure CarregarDadosCaixa();
    procedure CarregarDadosUsuario();
    procedure CarregarDadosCliente();
    procedure CarregarDadosVendedor;
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  FrmRelVendaCaixa: TFrmRelVendaCaixa;
  vLinha: Integer;
  vSistema, vStatus, vFiltro, vTipoData: string;
  vDataInicial, vDataFinal: TDate;
  vCaixa, vUsuario, vCliente, vFechamento, vVendedor: Integer;


implementation

{$R *.dfm}

uses UClassGlobal, UDMBase, UClassECF, UntPesquisar, UDMECF, UClassUsuario,
  UDMUsuario, UClassCliente, UDMCliente, UDMVendedor, UClassVendedor;

procedure TFrmRelVendaCaixa.AbrirQueryRelCupons;
var
  SqlPadrao: String;
begin
  fdqryRel_Venda_Cupom.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Venda_Cupom);
  fdqryRel_Venda_Cupom.SQL.Clear;
  fdqryRel_Venda_Cupom.SQL.Add(SqlPadrao);
  fdqryRel_Venda_Cupom.SQL.Add(' where (tb_cupom_fiscal.cfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  //Status venda
  if (vStatus <> EmptyStr) then
    fdqryRel_Venda_Cupom.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao = ' + QuotedStr(vStatus) + ')' )
  else
    fdqryRel_Venda_Cupom.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao <> ''C'')' );

  //Fechamento venda
  if (vFechamento > 0) then
    fdqryRel_Venda_Cupom.SQL.Add(' and (tb_cupom_fiscal.cfi_fechamento_caixa = ' + IntToStr(vFechamento) + ')' );

  //Código pedido do cliente
  if (vCliente > 0) then
    fdqryRel_Venda_Cupom.SQL.Add(' and (tb_cupom_fiscal.cfi_cliente = ' + IntToStr(vCliente) + ')' );

  //Código vendedor
  if (vVendedor > 0) then
    fdqryRel_Venda_Cupom.SQL.Add(' and (tb_cupom_fiscal.cfi_vendedor = ' + IntToStr(vVendedor) + ')' );

  //Código pedido do Caixa
  if (vCaixa > 0) then
    fdqryRel_Venda_Cupom.SQL.Add(' and (tb_cupom_fiscal.cfi_ecf = ' + IntToStr(vCaixa) + ')' );

  //Código pedido do usuário
  if (vUsuario > 0) then
    fdqryRel_Venda_Cupom.SQL.Add(' and (tb_cupom_fiscal.cfi_usuario = ' + IntToStr(vUsuario) + ')' );

  //Data Entrega
  if ((vDataInicial  > 0) and (vDataFinal >= vDataInicial)) then
    fdqryRel_Venda_Cupom.SQL.Add(' and (tb_cupom_fiscal.cfi_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );

  fdqryRel_Venda_Cupom.SQL.Add(' order by tb_cupom_fiscal.cfi_ecf, tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal.cfi_id');


  fdqryRel_Venda_Cupom.Open();
end;

procedure TFrmRelVendaCaixa.AbrirQueryRelCuponsFormaPgto;
var
  SqlPadrao: String;
begin
  fdqryRel_Venda_Cupom_Forma_Pgto.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Venda_Cupom_Forma_Pgto);
  fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Clear;
  fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(SqlPadrao);
  fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' where (tb_cupom_fiscal.cfi_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  //Status venda
  if (vStatus <> EmptyStr) then
    fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao = ' + QuotedStr(vStatus) + ')' )
  else
    fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' and (tb_cupom_fiscal.cfi_situacao <> ''C'')' );
  //Fechamento venda
  if (vFechamento > 0) then
    fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' and (tb_cupom_fiscal.cfifechamento_caixa = ' + IntToStr(vFechamento) + ')' );
  //Código pedido do cliente
  if (vCliente > 0) then
    fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' and (tb_cupom_fiscal.cfi_cliente = ' + IntToStr(vCliente) + ')' );
  //Código pedido do Caixa
  if (vCaixa > 0) then
    fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' and (tb_cupom_fiscal.cfi_ecf = ' + IntToStr(vCaixa) + ')' );
  //Código pedido do usuário
  if (vUsuario > 0) then
    fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' and (tb_cupom_fiscal.cfi_usuario = ' + IntToStr(vUsuario) + ')' );
  //Data Entrega
  if ((vDataInicial  > 0) and (vDataFinal >= vDataInicial)) then
    fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' and (tb_cupom_fiscal.cfi_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );

  fdqryRel_Venda_Cupom_Forma_Pgto.SQL.Add(' group by tb_cupom_fiscal_parcela.cfip_especie_moeda');

  fdqryRel_Venda_Cupom_Forma_Pgto.Open();
end;

procedure TFrmRelVendaCaixa.AbrirQueryRelCuponsParcela(pCupom: integer);
begin
  fdqryRel_Venda_Cupom_Parcela.Close;
  fdqryRel_Venda_Cupom_Parcela.ParamByName('cfip_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  fdqryRel_Venda_Cupom_Parcela.ParamByName('cfi_id').AsInteger := pCupom;
  fdqryRel_Venda_Cupom_Parcela.Open;
end;

procedure TFrmRelVendaCaixa.AbrirQueryRelVenda();
var
  SqlPadrao: String;
begin
  fdqryRel_Venda_Caixa.Close;
  fdqryRel_Venda_Caixa.SQL.Clear;
  fdqryRel_Venda_Caixa.SQL.Add(' WITH resumo_vendas AS (                                                                         ');
  fdqryRel_Venda_Caixa.SQL.Add('    SELECT                                                                                       ');
  fdqryRel_Venda_Caixa.SQL.Add('        o.orc_empresa,                                                                           ');
  fdqryRel_Venda_Caixa.SQL.Add('        COUNT(DISTINCT CAST(o.orc_dt_faturamento AS DATE)) AS dias_trabalhados,                  ');
  fdqryRel_Venda_Caixa.SQL.Add('        SUM(o.orc_valor_total) AS total_vendas,                                                  ');
  fdqryRel_Venda_Caixa.SQL.Add('        SUM(o.orc_nr_itens) AS total_itens,                                                      ');
  fdqryRel_Venda_Caixa.SQL.Add('        COUNT(o.orc_id) AS total_vendas_realizadas                                               ');
  fdqryRel_Venda_Caixa.SQL.Add('    FROM tb_orcamento o                                                                          ');
  fdqryRel_Venda_Caixa.SQL.Add('    WHERE (o.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
  fdqryRel_Venda_Caixa.SQL.Add('        AND o.orc_status <> ''C''                                                                ');

  if (vTipoData = 'E') then
  begin
    if ((vDataInicial > 0) and (vDataFinal >= vDataInicial)) then
      fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
  end
  else
  if (vTipoData = 'F') then
  begin
    if ((vDataInicial > 0) and (vDataFinal >= vDataInicial)) then
      fdqryRel_Venda_Caixa.SQL.Add(' and (cast(o.orc_dt_faturamento as Date) between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
  end;

  fdqryRel_Venda_Caixa.SQL.Add('    GROUP BY o.orc_empresa                                                                       ');
  fdqryRel_Venda_Caixa.SQL.Add(' )                                                                                               ');
  fdqryRel_Venda_Caixa.SQL.Add(' SELECT                                                                                          ');
  fdqryRel_Venda_Caixa.SQL.Add('    o.orc_empresa,                                                                               ');
  fdqryRel_Venda_Caixa.SQL.Add('    o.orc_id,                                                                                    ');
  fdqryRel_Venda_Caixa.SQL.Add('    o.orc_nr_itens,                                                                              ');
  fdqryRel_Venda_Caixa.SQL.Add('    o.orc_valor_troco,                                                                           ');
  fdqryRel_Venda_Caixa.SQL.Add('    CASE o.orc_status                                                                            ');
  fdqryRel_Venda_Caixa.SQL.Add('        WHEN ''D'' THEN ''DIGITADO''                                                             ');
  fdqryRel_Venda_Caixa.SQL.Add('        WHEN ''F'' THEN ''FECHADO''                                                              ');
  fdqryRel_Venda_Caixa.SQL.Add('        WHEN ''I'' THEN ''IMPORTADO''                                                            ');
  fdqryRel_Venda_Caixa.SQL.Add('        WHEN ''C'' THEN ''CANCELADO''                                                            ');
  fdqryRel_Venda_Caixa.SQL.Add('    END AS orc_status,                                                                           ');
  fdqryRel_Venda_Caixa.SQL.Add('    o.orc_usuario,                                                                               ');
  fdqryRel_Venda_Caixa.SQL.Add('    o.orc_valor_total,                                                                           ');
  fdqryRel_Venda_Caixa.SQL.Add('    o.orc_cliente,                                                                               ');
  fdqryRel_Venda_Caixa.SQL.Add('    o.orc_ecf,                                                                                   ');
  fdqryRel_Venda_Caixa.SQL.Add('    v.vdr_fantasia_apelido,                                                                      ');
  fdqryRel_Venda_Caixa.SQL.Add('    CASE                                                                                         ');
  fdqryRel_Venda_Caixa.SQL.Add('        WHEN TRIM(c.cli_fantasia_apelido) <> ''''                                                ');
  fdqryRel_Venda_Caixa.SQL.Add('        THEN c.cli_fantasia_apelido                                                              ');
  fdqryRel_Venda_Caixa.SQL.Add('        ELSE c.cli_rsocial_nome                                                                  ');
  fdqryRel_Venda_Caixa.SQL.Add('    END AS cli_fantasia_apelido,                                                                 ');
  fdqryRel_Venda_Caixa.SQL.Add('    c.cli_rsocial_nome,                                                                          ');
  fdqryRel_Venda_Caixa.SQL.Add('    CASE :tipo_data                                                                              ');
  fdqryRel_Venda_Caixa.SQL.Add('        WHEN ''E'' THEN o.orc_dt_emissao                                                         ');
  fdqryRel_Venda_Caixa.SQL.Add('        WHEN ''F'' THEN CAST(o.orc_dt_faturamento AS DATE)                                       ');
  fdqryRel_Venda_Caixa.SQL.Add('    END AS orc_dt_emissao,                                                                       ');
  fdqryRel_Venda_Caixa.SQL.Add('    e.ecf_descricao,                                                                             ');
  fdqryRel_Venda_Caixa.SQL.Add('                                                                                                 ');
  fdqryRel_Venda_Caixa.SQL.Add('    -- Métricas calculadas (agora usando JOIN com a CTE)                                        ');
  fdqryRel_Venda_Caixa.SQL.Add('    r.total_itens / NULLIF(r.total_vendas_realizadas, 0) AS media_itens_por_venda,               ');
  fdqryRel_Venda_Caixa.SQL.Add('    r.dias_trabalhados,                                                                          ');
  fdqryRel_Venda_Caixa.SQL.Add('    r.total_vendas / NULLIF(r.dias_trabalhados, 0) AS media_vendas_por_dia,                      ');
  fdqryRel_Venda_Caixa.SQL.Add('    r.total_vendas / NULLIF(r.total_vendas_realizadas, 0) AS media_ticket_venda                  ');
  fdqryRel_Venda_Caixa.SQL.Add('                                                                                                 ');
  fdqryRel_Venda_Caixa.SQL.Add(' FROM tb_orcamento o                                                                             ');
  fdqryRel_Venda_Caixa.SQL.Add(' JOIN resumo_vendas r ON o.orc_empresa = r.orc_empresa                                           ');
  fdqryRel_Venda_Caixa.SQL.Add(' LEFT JOIN tb_vendedor v ON (o.orc_empresa = v.vdr_empresa) AND (o.orc_vendedor = v.vdr_id)      ');
  fdqryRel_Venda_Caixa.SQL.Add(' LEFT JOIN tb_cliente c ON (o.orc_empresa = c.cli_empresa) AND (o.orc_cliente = c.cli_id)        ');
  fdqryRel_Venda_Caixa.SQL.Add(' LEFT JOIN tb_ecf e ON (o.orc_empresa = e.ecf_empresa) AND (o.orc_ecf = e.ecf_id)                ');

  fdqryRel_Venda_Caixa.SQL.Add(' where (o.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  //Status venda
  if (vStatus = EmptyStr) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_status <> ''C'')' )
  else
  if (vStatus = 'D') then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_status = ''D'') ')
  else
  if (vStatus = 'F') then
    fdqryRel_Venda_Caixa.SQL.Add(' and ((o.orc_status = ''F'') or (o.orc_status = ''I'')) ' )
  else
  if (vStatus = 'I') then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_status = ''I'')' )
  else
  if (vStatus = 'C') then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_status = ''C'')' );

  //Fechamento venda
  if (vFechamento > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_fechamento_caixa = ' + IntToStr(vFechamento) + ')' );

  //Código pedido do cliente
  if (vCliente > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_cliente = ' + IntToStr(vCliente) + ')' );

  //Código pedido do Caixa
  if (vCaixa > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_ecf = ' + IntToStr(vCaixa) + ')' );

  //Código pedido do usuário
  if (vUsuario > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_usuario = ' + IntToStr(vUsuario) + ')' );

  //Código vendedor
  if (vVendedor > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_vendedor = ' + IntToStr(vVendedor) + ')' );

  if ((vDataInicial > 0) and (vDataFinal >= vDataInicial)) then
  begin
    if (vTipoData = 'E') then
      fdqryRel_Venda_Caixa.SQL.Add(' and (o.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' )
    else
    if (vTipoData = 'F') then
      fdqryRel_Venda_Caixa.SQL.Add(' and (cast(o.orc_dt_faturamento as Date) between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
  end;

  fdqryRel_Venda_Caixa.SQL.Add(' order by o.orc_ecf, o.orc_dt_emissao, o.orc_id');

  fdqryRel_Venda_Caixa.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcaixa.txt');
  fdqryRel_Venda_Caixa.ParamByName('tipo_data').AsString := vTipoData;
  fdqryRel_Venda_Caixa.Open();
end;

procedure TFrmRelVendaCaixa.AbrirQueryRelVendaFiscal;
var
  SqlPadrao: String;
begin
  fdqryRel_Venda_Caixa.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Venda_Caixa);
  fdqryRel_Venda_Caixa.SQL.Clear;
  fdqryRel_Venda_Caixa.SQL.Add(SqlPadrao);
  fdqryRel_Venda_Caixa.SQL.Add(' where (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  //Status venda
  if (vStatus <> EmptyStr) then
  begin
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_status = ' + QuotedStr(vStatus) + ')' );
  end
  else
  begin
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_status = ''I'')' );
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_status <> ''C'')' );
  end;

  //Fechamento venda
  if (vFechamento > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_fechamento_caixa = ' + IntToStr(vFechamento) + ')' );

  //Código pedido do cliente
  if (vCliente > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_cliente = ' + IntToStr(vCliente) + ')' );

  //Código pedido do Caixa
  if (vCaixa > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_ecf = ' + IntToStr(vCaixa) + ')' );

  //Código pedido do usuário
  if (vUsuario > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_usuario = ' + IntToStr(vUsuario) + ')' );

  //Código vendedor
  if (vVendedor > 0) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_vendedor = ' + IntToStr(vVendedor) + ')' );

  //Data Entrega
  if ((vDataInicial > 0) and (vDataFinal >= vDataInicial)) then
  begin
    if (vTipoData = 'E') then
      fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' )
    else
    if (vTipoData = 'F') then
      fdqryRel_Venda_Caixa.SQL.Add(' and (cast(tb_orcamento.orc_dt_faturamento as Date) between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
  end;

  fdqryRel_Venda_Caixa.SQL.Add(' order by tb_orcamento.orc_ecf, tb_orcamento.orc_dt_emissao, tb_orcamento.orc_id');

  fdqryRel_Venda_Caixa.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcaixa.txt');

  fdqryRel_Venda_Caixa.Open();
end;

procedure TFrmRelVendaCaixa.AbrirQueryRelVendaFormaPgto;
var
  SqlPadrao: String;
begin
  fdqryRel_Venda_Caixa_Forma_Pgto.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Venda_Caixa_Forma_Pgto);
  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Clear;
  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(SqlPadrao);

  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' where (tb_orcamento_parcela.orcp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

 //Status venda
  if (vStatus = EmptyStr) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status <> ''C'')' )
  else
  if (vStatus = 'D') then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status = ''D'') ')
  else
  if (vStatus = 'F') then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and ((tb_orcamento.orc_status = ''F'') or (tb_orcamento.orc_status = ''I'')) ' )
  else
  if (vStatus = 'I') then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status = ''I'')' )
  else
  if (vStatus = 'C') then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status = ''C'')' );

  //Fechamento venda
  if (vFechamento > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_fechamento_caixa = ' + IntToStr(vFechamento) + ')' );

  //Código pedido do cliente
  if (vCliente > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_cliente = ' + IntToStr(vCliente) + ')' );

  //Código pedido do Caixa
  if (vCaixa > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_ecf = ' + IntToStr(vCaixa) + ')' );

  //Código pedido do usuário
  if (vUsuario > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_usuario = ' + IntToStr(vUsuario) + ')' );

  //Código vendedor
  if (vVendedor > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_vendedor = ' + IntToStr(vVendedor) + ')' );

  //Data Entrega
  if ((vDataInicial > 0) and (vDataFinal >= vDataInicial)) then
  begin
    if (vTipoData = 'E') then
      fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' )
    else
    if (vTipoData = 'F') then
      fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (cast(tb_orcamento.orc_dt_faturamento as Date) between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
  end;

  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' group by tb_orcamento_parcela.orcp_especie_moeda');

  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcaixaformapgto.txt');

  fdqryRel_Venda_Caixa_Forma_Pgto.Open();
end;

procedure TFrmRelVendaCaixa.AbrirQueryRelVendaFormaPgtoFiscal;
var
  SqlPadrao: String;
begin
  fdqryRel_Venda_Caixa_Forma_Pgto.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Venda_Caixa_Forma_Pgto);
  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Clear;
  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(SqlPadrao);

  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' where (tb_orcamento_parcela.orcp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  //Status venda
  if (vStatus <> EmptyStr) then
  begin
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status = ' + QuotedStr(vStatus) + ')' );
  end
  else
  begin
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status = ''I'')' );
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status <> ''C'')' );
  end;

  //Fechamento venda
  if (vFechamento > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_fechamento_caixa = ' + IntToStr(vFechamento) + ')' );

  //Código pedido do cliente
  if (vCliente > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_cliente = ' + IntToStr(vCliente) + ')' );

  //Código pedido do Caixa
  if (vCaixa > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_ecf = ' + IntToStr(vCaixa) + ')' );

  //Código pedido do usuário
  if (vUsuario > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_usuario = ' + IntToStr(vUsuario) + ')' );

  //Código vendedor
  if (vVendedor > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_vendedor = ' + IntToStr(vVendedor) + ')' );

  //Data Entrega
  if ((vDataInicial > 0) and (vDataFinal >= vDataInicial)) then
  begin
    if (vTipoData = 'E') then
      fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' )
    else
    if (vTipoData = 'F') then
      fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (cast(tb_orcamento.orc_dt_faturamento as Date) between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
  end;

  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' group by tb_orcamento_parcela.orcp_especie_moeda');

  fdqryRel_Venda_Caixa_Forma_Pgto.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcaixaformapgto.txt');

  fdqryRel_Venda_Caixa_Forma_Pgto.Open();
end;

procedure TFrmRelVendaCaixa.AbrirQueryRelVendaParcela();
var
  SqlPadrao: String;
begin
  fdqryRel_Venda_Caixa_Parcela.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Venda_Caixa_Parcela);
  fdqryRel_Venda_Caixa_Parcela.SQL.Clear;
  fdqryRel_Venda_Caixa_Parcela.SQL.Add(SqlPadrao);

  fdqryRel_Venda_Caixa_Parcela.SQL.Add(' where (tb_orcamento_parcela.orcp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  //Status venda
  if (vStatus = EmptyStr) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status <> ''C'')' )
  else
  if (vStatus = 'D') then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status = ''D'') ')
  else
  if (vStatus = 'F') then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and ((tb_orcamento.orc_status = ''F'') or (tb_orcamento.orc_status = ''I'')) ' )
  else
  if (vStatus = 'I') then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status = ''I'')' )
  else
  if (vStatus = 'C') then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status = ''C'')' );

  //Fechamento venda
  if (vFechamento > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_fechamento_caixa = ' + IntToStr(vFechamento) + ')' );

  //Código pedido do cliente
  if (vCliente > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_cliente = ' + IntToStr(vCliente) + ')' );

  //Código pedido do Caixa
  if (vCaixa > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_ecf = ' + IntToStr(vCaixa) + ')' );

  //Código pedido do usuário
  if (vUsuario > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_usuario = ' + IntToStr(vUsuario) + ')' );

  //Código vendedor
  if (vVendedor > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_vendedor = ' + IntToStr(vVendedor) + ')' );

  //Data Entrega
  if ((vDataInicial > 0) and (vDataFinal >= vDataInicial)) then
  begin
    if (vTipoData = 'E') then
      fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' )
    else
    if (vTipoData = 'F') then
      fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (cast(tb_orcamento.orc_dt_faturamento as Date) between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
  end;

  fdqryRel_Venda_Caixa_Parcela.SQL.Add(' group by tb_orcamento_parcela.orcp_orcamento, tb_orcamento_parcela.orcp_especie_moeda');

  fdqryRel_Venda_Caixa_Parcela.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcaixaparc.txt');

  fdqryRel_Venda_Caixa_Parcela.Open();
end;

procedure TFrmRelVendaCaixa.AbrirQueryRelVendaParcelaFiscal;
var
  SqlPadrao: String;
begin
  fdqryRel_Venda_Caixa_Parcela.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Venda_Caixa_Parcela);
  fdqryRel_Venda_Caixa_Parcela.SQL.Clear;
  fdqryRel_Venda_Caixa_Parcela.SQL.Add(SqlPadrao);

  fdqryRel_Venda_Caixa_Parcela.SQL.Add(' where (tb_orcamento_parcela.orcp_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  //Status venda
  if (vStatus <> EmptyStr) then
  begin
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status = ' + QuotedStr(vStatus) + ')' );
  end
  else
  begin
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status = ''I'')' );
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status <> ''C'')' );
  end;

  //Fechamento venda
  if (vFechamento > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_fechamento_caixa = ' + IntToStr(vFechamento) + ')' );

  //Código pedido do cliente
  if (vCliente > 0) then
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_cliente = ' + IntToStr(vCliente) + ')' );

  //Código pedido do Caixa
  if (vCaixa > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_ecf = ' + IntToStr(vCaixa) + ')' );

  //Código pedido do usuário
  if (vUsuario > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_usuario = ' + IntToStr(vUsuario) + ')' );

  //Código vendedor
  if (vVendedor > 0) then
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_vendedor = ' + IntToStr(vVendedor) + ')' );

  //Data Entrega
  if ((vDataInicial > 0) and (vDataFinal >= vDataInicial)) then
  begin
    if (vTipoData = 'E') then
      fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_dt_emissao between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' )
    else
    if (vTipoData = 'F') then
      fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (cast(tb_orcamento.orc_dt_faturamento as Date) between ' + TGlobal.GetInstance.DataSQL(vDataInicial) + ' and ' + TGlobal.GetInstance.DataSQL(vDataFinal) + ')' );
  end;

  fdqryRel_Venda_Caixa_Parcela.SQL.Add(' group by tb_orcamento_parcela.orcp_orcamento, tb_orcamento_parcela.orcp_especie_moeda');

  fdqryRel_Venda_Caixa_Parcela.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlcaixaparc.txt');

  fdqryRel_Venda_Caixa_Parcela.Open();
end;

procedure TFrmRelVendaCaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros; //Preencho as variaveis necessarias

    if (vSistema = 'N') then
    begin
      try
        AbrirQueryRelVenda();
        if (fdqryRel_Venda_Caixa.RecordCount > 0) then
        begin
          AbrirQueryRelVendaFormaPgto();
          AbrirQueryRelVendaParcela();

          ImprimirRelatorioSistemaN
        end
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      finally
        FecharQueryRelVenda;
        FecharQueryRelVendaFormaPgto;
        fdqryRel_Venda_Caixa_Parcela.Close;
      end;
    end
    else
    if (vSistema = 'S') then
    begin
      try
        AbrirQueryRelCupons();
        AbrirQueryRelCuponsFormaPgto();

        if (fdqryRel_Venda_Cupom.RecordCount > 0) then
          ImprimirRelatorioSistemaS;

        AbrirQueryRelVendaFiscal();
        AbrirQueryRelVendaFormaPgtoFiscal();
        AbrirQueryRelVendaParcelaFiscal();

        if (fdqryRel_Venda_Caixa.RecordCount > 0) then
          ImprimirRelatorioSistemaN;

        if not((fdqryRel_Venda_Cupom.RecordCount + fdqryRel_Venda_Caixa.RecordCount) > 0) then
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      finally
        FecharQueryRelCupons;
        FecharQueryRelCuponsFormaPgto;
        FecharQueryRelVenda;
        FecharQueryRelVendaFormaPgto;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendaCaixa.CarregarDadosCaixa;
var
  vCaixa: TECF;
begin
  edtDescricaoCaixa.Clear;
  if (edtCaixa.Text = EmptyStr) then
    Exit;
  vCaixa := UClassECF.RetornarDadosECF(StrToInt(edtCaixa.Text));
  try
    if (vCaixa.ECFId = 0) then
    begin
      edtCaixa.Clear;
      edtCaixa.SetFocus;
      raise Exception.Create('Caixa informado não existe.');
    end;
    edtDescricaoCaixa.Text := vCaixa.ECFDescricao;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmRelVendaCaixa.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
    if (vCliente.CliId = 0) then
    begin
      edtNomeCliente.Clear;
      edtCodigoCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Cliente informado não existe.');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmRelVendaCaixa.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Clear;
  if (edtUsuario.Text = EmptyStr) then
    Exit;

  vUsuario := UClassUsuario.RetornarDadosUsuario(StrToInt(edtUsuario.Text));
  try
    if (vUsuario.UsuId = 0) then
    begin
      edtUsuario.Clear;
      edtUsuario.SetFocus;
      raise Exception.Create('Usuário informado não existe.');
    end;
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmRelVendaCaixa.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  edtNomeVendedor.Clear;
  if (edtCodigoVendedor.Text = '0') then
  begin
    edtNomeVendedor.Text := 'SEM VENDEDOR';
    Exit;
  end;
  if (edtCodigoVendedor.Text = EmptyStr) then
  begin
    edtNomeVendedor.Clear;
    Exit;
  end;
  vVendedor := UClassVendedor.RetornarDadosVendedor(StrToInt(edtCodigoVendedor.Text));
  try
    if (vVendedor.VdrId = 0) then
    begin
      edtCodigoVendedor.Clear;
      edtCodigoVendedor.SetFocus;
      raise Exception.Create('Vendedor informado não existe.');
    end;
    edtCodigoVendedor.Text := IntToStr(vVendedor.VdrId);
    edtNomeVendedor.Text := vVendedor.VdrApelido;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmRelVendaCaixa.edtCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassECF.RetornaQueryPesquisa, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCaixa.Text := DMECF.fdqryPESQUISA_ECFECF_ID.AsString;
      CarregarDadosCaixa;
      edtCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelVendaCaixa.edtCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendaCaixa.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsString;
        CarregarDadosCliente;
        btnConfirmar.SetFocus;
      end
      else
        edtCodigoCliente.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendaCaixa.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCliente;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendaCaixa.edtCodigoVendedorButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVendedor.RetornarQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Vendedor';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoVendedor.Text := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsString;
        CarregarDadosVendedor;
        edtCodigoVendedor.SetFocus;
      end
      else
        edtCodigoVendedor.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassVendedor.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendaCaixa.edtCodigoVendedorExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVendedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendaCaixa.edtUsuarioButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtUsuario.Text := DMUsuario.fdqryPESQUISA_USUARIOUSU_ID.AsString;
      CarregarDadosUsuario;
      edtUsuario.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelVendaCaixa.edtUsuarioExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosUsuario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelVendaCaixa.FecharQueryRelCupons;
begin
  fdqryRel_Venda_Cupom.Close;
end;

procedure TFrmRelVendaCaixa.FecharQueryRelCuponsFormaPgto;
begin
  fdqryRel_Venda_Cupom_Forma_Pgto.Close;
end;

procedure TFrmRelVendaCaixa.FecharQueryRelVenda;
begin
  fdqryRel_Venda_Caixa.Close;
  fdqryRel_Venda_Caixa_Parcela.Close;
end;

procedure TFrmRelVendaCaixa.FecharQueryRelVendaFormaPgto;
begin
  fdqryRel_Venda_Caixa_Forma_Pgto.Close;
end;

procedure TFrmRelVendaCaixa.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
end;

procedure TFrmRelVendaCaixa.ImprimirRelatorioSistemaS;
var
  vDataControle: TDate;
  vCaixaControle: Integer;
  vQtdeVendaCaixa: Integer;
  vItensVendaCaixa: Integer;
  vValorVendaCaixa: Currency;
  vQtdeVendaData: Integer;
  vItensVendaData: Integer;
  vValorVendaData: Currency;
  vQtdeVendaTotal: Integer;
  vItensVendaTotal: Integer;
  vValorVendaTotal: Currency;
  vValorTrocoTotal: Currency;

  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
  procedure CalcularTotais();
  begin
    vQtdeVendaData := vQtdeVendaData + 1;
    vItensVendaData := vItensVendaData + fdqryRel_Venda_CupomCFI_NR_ITENS.AsInteger;
    vValorVendaData := vValorVendaData + fdqryRel_Venda_CupomCFI_VALOR_TOTAL.AsCurrency;

    vQtdeVendaCaixa  := vQtdeVendaCaixa + 1;
    vItensVendaCaixa := vItensVendaCaixa + fdqryRel_Venda_CupomCFI_NR_ITENS.AsInteger;
    vValorVendaCaixa := vValorVendaCaixa + fdqryRel_Venda_CupomCFI_VALOR_TOTAL.AsCurrency;

    vQtdeVendaTotal  := vQtdeVendaTotal + 1;
    vItensVendaTotal := vItensVendaTotal + fdqryRel_Venda_CupomCFI_NR_ITENS.AsInteger;
    vValorVendaTotal := vValorVendaTotal + fdqryRel_Venda_CupomCFI_VALOR_TOTAL.AsCurrency;
    vValorTrocoTotal := vValorTrocoTotal + fdqryRel_Venda_CupomCFI_VALOR_TROCO.AsCurrency;
  end;
begin
  vDataControle := 0;
  vCaixaControle := 0;

  vQtdeVendaCaixa := 0;
  vItensVendaCaixa := 0;
  vValorVendaCaixa := 0;
  vQtdeVendaData := 0;
  vItensVendaData := 0;
  vValorVendaData := 0;
  vQtdeVendaTotal := 0;
  vItensVendaTotal := 0;
  vValorVendaTotal := 0;
  vValorTrocoTotal := 0;
  RDprint.Abrir;
  try
    fdqryRel_Venda_Cupom.First;
    while not(fdqryRel_Venda_Cupom.Eof) do
    begin
      // se Caixa atual diferente de Caixa de controle imprime data
      if (vCaixaControle <> fdqryRel_Venda_CupomCFI_ECF.AsInteger) then
      begin
        vDataControle := 0;
        vQtdeVendaCaixa := 0;
        vItensVendaCaixa := 0;
        vValorVendaCaixa := 0;
        RDprint.ImpF(vLinha, 02, 'CAIXA: ' + FormatFloat('0000', fdqryRel_Venda_CupomCFI_ECF.AsInteger) + ' - ' + fdqryRel_Venda_CupomECF_DESCRICAO.AsString, [comp12, negrito]);
        IncrementaLinha;
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
      end;

      // se data atual diferente da data de controle imprime data
      if (vDataControle <> fdqryRel_Venda_CupomCFI_DT_EMISSAO.AsDateTime) then
      begin
        vQtdeVendaData := 0;
        vItensVendaData := 0;
        vValorVendaData := 0;
        RDprint.ImpF(vLinha, 01, 'DATA: ' + FormatDateTime('dd/mm/yyy', fdqryRel_Venda_CupomCFI_DT_EMISSAO.AsDateTime), [comp12, negrito]);
        IncrementaLinha;
      end;

      if (cbbResumo.ItemIndex = 0) then
      begin
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
      end;

      RDprint.ImpF(vLinha, 01, fdqryRel_Venda_CupomCFI_SITUACAO.AsString, [comp12]);
      RDprint.ImpF(vLinha, 12, fdqryRel_Venda_CupomCFI_COO.AsString, [comp12]);
      RDprint.ImpVal(vLinha, 22, '0000000', fdqryRel_Venda_CupomCFI_CLIENTE.AsInteger, [comp12]);
      RDprint.ImpF(vLinha, 30, Copy(fdqryRel_Venda_CupomCLI_FANTASIA_APELIDO.AsString, 01, 29), [comp12]);
      RDprint.ImpF(vLinha, 60, Copy(fdqryRel_Venda_CupomUSU_NOME.AsString, 01, 18), [comp12]);
      RDprint.ImpVal(vLinha, 79, '###,##0', fdqryRel_Venda_CupomCFI_NR_ITENS.AsInteger, [comp12]);
      RDprint.ImpVal(vLinha, 87, '###,##0.00', fdqryRel_Venda_CupomCFI_VALOR_TOTAL.AsCurrency, [comp12]);
      IncrementaLinha;

      //Resumo de pagamento
      if (cbbResumo.ItemIndex = 0) then
      begin
        try
          AbrirQueryRelCuponsParcela(fdqryRel_Venda_CupomCFI_ID.AsInteger);
          if (fdqryRel_Venda_Cupom_Parcela.RecordCount > 0) then
          begin
            RDprint.LinhaH(vLinha, 79, 96, 0, false);
            IncrementaLinha;
            fdqryRel_Venda_Cupom_Parcela.First;
            while not(fdqryRel_Venda_Cupom_Parcela.Eof) do
            begin
              RDprint.Impf(vLinha, 79, fdqryRel_Venda_Cupom_ParcelaCFIP_ESPECIE_MOEDA.AsString, []);
              RDprint.ImpVal(vLinha, 87, '###,##0.00', fdqryRel_Venda_Cupom_ParcelaCFIP_VALOR.AsCurrency, []);
              IncrementaLinha;
              fdqryRel_Venda_Cupom_Parcela.Next;
              //Tem Troco
              if (fdqryRel_Venda_Cupom_Parcela.Eof = True) and (fdqryRel_Venda_CupomCFI_VALOR_TROCO.AsCurrency > 0) then
              begin
                RDprint.Impf(vLinha, 79, 'TROCO', []);
                RDprint.ImpVal(vLinha, 87, '###,##0.00', fdqryRel_Venda_CupomCFI_VALOR_TROCO.AsCurrency, []);
                IncrementaLinha;
              end;
            end;
          end;
        finally
          fdqryRel_Venda_Cupom_Parcela.Close;
        end;
      end;

      vDataControle  := fdqryRel_Venda_CupomCFI_DT_EMISSAO.AsDateTime;
      vCaixaControle := fdqryRel_Venda_CupomCFI_ECF.AsInteger;
      CalcularTotais;

      fdqryRel_Venda_Cupom.Next;

       // imprime totalizador por data
      if (vDataControle <> fdqryRel_Venda_CupomCFI_DT_EMISSAO.AsDateTime) or (vCaixaControle <> fdqryRel_Venda_CupomCFI_ECF.AsInteger) or (fdqryRel_Venda_Cupom.Eof) then
      begin
        RDprint.ImpF(vLinha, 01, 'TOTAL REGISTRO(S):                                            TOTAL DATA :', [comp12, negrito]);
        RDprint.ImpVal(vLinha, 20, '###,##0', vQtdeVendaData, [comp12]);
        RDprint.ImpVal(vLinha, 75, '###,###,##0', vItensVendaData, [comp12]);
        RDprint.ImpVal(vLinha, 87, '###,##0.00', vValorVendaData, [comp12]);
        IncrementaLinha;
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
      end;

      // Imprimir Total do caixa
      if (vCaixaControle <> fdqryRel_Venda_CupomCFI_ECF.AsInteger) or (fdqryRel_Venda_Cupom.Eof) then
      begin
        RDprint.ImpF(vLinha, 01, 'TOTAL REGISTRO(S):                                           TOTAL CAIXA :', [comp12, negrito]);
        RDprint.ImpVal(vLinha, 20, '###,##0', vQtdeVendaCaixa, [comp12]);
        RDprint.ImpVal(vLinha, 75, '###,###,##0', vItensVendaCaixa, [comp12]);
        RDprint.ImpVal(vLinha, 87, '###,##0.00', vValorVendaCaixa, [comp12]);
        IncrementaLinha;
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
      end;
    end;

    RDprint.ImpF(vLinha, 01, ' QTDE VENDAS(S):                    TOTAL ITENS:                     VALOR TOTAL:              ', [comp12, negrito]);
    RDprint.ImpVal(vLinha, 20, '###,##0', vQtdeVendaTotal, [comp12]);
    RDprint.ImpVal(vLinha, 51, '###,###,##0', vItensVendaTotal, [comp12]);
    RDprint.ImpVal(vLinha, 87, '###,##0.00', vValorVendaTotal, [comp12]);
    IncrementaLinha;

    //Imprimir resumo do fechamento
    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;
    RDprint.Impf(vLinha, 02, 'RESUMO DO CAIXA', [negrito]);
    IncrementaLinha;
    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;

    fdqryRel_Venda_Cupom_Forma_Pgto.First;
    while not(fdqryRel_Venda_Cupom_Forma_Pgto.Eof) do
    begin
      RDprint.Impf(vLinha, 02, fdqryRel_Venda_Cupom_Forma_PgtoCFIP_ESPECIE_MOEDA.AsString, []);
      RDprint.ImpVal(vLinha, 16, '###,##0.00', fdqryRel_Venda_Cupom_Forma_PgtoCFIP_VALOR.AsCurrency, []);
      IncrementaLinha;

      fdqryRel_Venda_Cupom_Forma_Pgto.Next;

      if (fdqryRel_Venda_Cupom_Forma_Pgto.Eof = True) then
      begin
        RDprint.Impf(vLinha, 02, 'TROCO', []);
        RDprint.ImpVal(vLinha, 16, '###,##0.00', vValorTrocoTotal, []);
        IncrementaLinha;
      end;
    end;

    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;
  finally
    RDprint.Fechar;
  end;
end;

procedure TFrmRelVendaCaixa.ImprimirRelatorioSistemaN;
var
  vDataControle: TDate;
  vCaixaControle: Integer;
  vQtdeVendaCaixa: Integer;
  vItensVendaCaixa: Integer;
  vValorVendaCaixa: Currency;
  vQtdeVendaData: Integer;
  vItensVendaData: Integer;
  vValorVendaData: Currency;
  vQtdeVendaTotal: Integer;
  vItensVendaTotal: Integer;
  vValorVendaTotal: Currency;
  vValorTrocoTotal: Currency;
  vTotalRecebido: Currency;
  vMedia_Itens_Por_Venda: Currency;
  vDias_Trabalhados: Integer;
  vMedia_Vendas_Por_Dia: Currency;
  vMedia_Ticket_Venda: Currency;
  procedure IncrementaLinha();
  begin
    if (vLinha = 65) then
      RDprint.Novapagina
    else
      vLinha := vLinha + 1;
  end;
  procedure CalcularTotais();
  begin
    vQtdeVendaData := vQtdeVendaData + 1;
    vItensVendaData := vItensVendaData + fdqryRel_Venda_CaixaORC_NR_ITENS.AsInteger;
    vValorVendaData := vValorVendaData + fdqryRel_Venda_CaixaORC_VALOR_TOTAL.AsCurrency;

    vQtdeVendaCaixa  := vQtdeVendaCaixa + 1;
    vItensVendaCaixa := vItensVendaCaixa + fdqryRel_Venda_CaixaORC_NR_ITENS.AsInteger;
    vValorVendaCaixa := vValorVendaCaixa + fdqryRel_Venda_CaixaORC_VALOR_TOTAL.AsCurrency;

    vQtdeVendaTotal  := vQtdeVendaTotal + 1;
    vItensVendaTotal := vItensVendaTotal + fdqryRel_Venda_CaixaORC_NR_ITENS.AsInteger;
    vValorVendaTotal := vValorVendaTotal + fdqryRel_Venda_CaixaORC_VALOR_TOTAL.AsCurrency;
    vValorTrocoTotal := vValorTrocoTotal + fdqryRel_Venda_CaixaORC_VALOR_TROCO.AsCurrency;
  end;
begin
  vDataControle := 0;
  vCaixaControle := 0;

  vQtdeVendaCaixa := 0;
  vItensVendaCaixa := 0;
  vValorVendaCaixa := 0;
  vQtdeVendaData := 0;
  vItensVendaData := 0;
  vValorVendaData := 0;
  vQtdeVendaTotal := 0;
  vItensVendaTotal := 0;
  vValorVendaTotal := 0;
  vValorTrocoTotal := 0;
  vTotalRecebido := 0;
  vMedia_Itens_Por_Venda := 0;
  vDias_Trabalhados := 0;
  vMedia_Vendas_Por_Dia := 0;
  vMedia_Ticket_Venda := 0;

  RDprint.Abrir;
  try
    fdqryRel_Venda_Caixa.First;
    while not(fdqryRel_Venda_Caixa.Eof) do
    begin
      // se Caixa atual diferente de Caixa de controle imprime data
      if (vCaixaControle <> fdqryRel_Venda_CaixaORC_ECF.AsInteger) then
      begin
        vDataControle := 0;
        vQtdeVendaCaixa := 0;
        vItensVendaCaixa := 0;
        vValorVendaCaixa := 0;
        RDprint.ImpF(vLinha, 02, 'CAIXA: ' + FormatFloat('0000', fdqryRel_Venda_CaixaORC_ECF.AsInteger) + ' - ' + fdqryRel_Venda_CaixaECF_DESCRICAO.AsString, [comp12, negrito]);
        IncrementaLinha;
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
      end;

      // se data atual diferente da data de controle imprime data
      if (vDataControle <> fdqryRel_Venda_CaixaORC_DT_EMISSAO.AsDateTime) then
      begin
        vQtdeVendaData := 0;
        vItensVendaData := 0;
        vValorVendaData := 0;
        RDprint.ImpF(vLinha, 01, cbbTipoData.Text +': ' + FormatDateTime('dd/mm/yyy', fdqryRel_Venda_CaixaORC_DT_EMISSAO.AsDateTime), [comp12, negrito]);
        IncrementaLinha;
      end;

      if (cbbResumo.ItemIndex = 0) then
      begin
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
      end;

      RDprint.ImpF(vLinha, 01, fdqryRel_Venda_CaixaORC_STATUS.AsString, [comp12]);
      RDprint.ImpVal(vLinha, 11, '000000000', fdqryRel_Venda_CaixaORC_ID.AsInteger, [comp12]);
      RDprint.ImpVal(vLinha, 22, '0000000', fdqryRel_Venda_CaixaORC_CLIENTE.AsInteger, [comp12]);
      RDprint.ImpF(vLinha, 30, Copy(fdqryRel_Venda_CaixaCLI_FANTASIA_APELIDO.AsString, 01, 28), [comp12]);
      RDprint.ImpF(vLinha, 60, Copy(fdqryRel_Venda_CaixaVDR_FANTASIA_APELIDO.AsString, 01, 18), [comp12]);
      RDprint.ImpVal(vLinha, 79, '###,##0', fdqryRel_Venda_CaixaORC_NR_ITENS.AsInteger, [comp12]);
      RDprint.ImpVal(vLinha, 87, '###,##0.00', fdqryRel_Venda_CaixaORC_VALOR_TOTAL.AsCurrency, [comp12]);
      IncrementaLinha;

      //Resumo de pagamento
      if (cbbResumo.ItemIndex = 0) then
      begin
        if (fdqryRel_Venda_Caixa_Parcela.RecordCount > 0) then
        begin
          fdqryRel_Venda_Caixa_Parcela.Filtered := True;
          fdqryRel_Venda_Caixa_Parcela.Filter := 'orcp_orcamento = ' + fdqryRel_Venda_CaixaORC_ID.AsString;

          RDprint.LinhaH(vLinha, 79, 96, 0, false);
          IncrementaLinha;
          fdqryRel_Venda_Caixa_Parcela.First;
          while not(fdqryRel_Venda_Caixa_Parcela.Eof) do
          begin
            RDprint.Impf(vLinha, 79, fdqryRel_Venda_Caixa_ParcelaORCP_ESPECIE_MOEDA.AsString, []);
            RDprint.ImpVal(vLinha, 87, '###,##0.00', fdqryRel_Venda_Caixa_ParcelaORCP_VALOR.AsCurrency, []);
            IncrementaLinha;
            fdqryRel_Venda_Caixa_Parcela.Next;
            //Tem Troco
            if (fdqryRel_Venda_Caixa_Parcela.Eof = True) and (fdqryRel_Venda_CaixaORC_VALOR_TROCO.AsCurrency > 0) then
            begin
              RDprint.Impf(vLinha, 79, 'TROCO', []);
              RDprint.ImpVal(vLinha, 87, '###,##0.00', fdqryRel_Venda_CaixaORC_VALOR_TROCO.AsCurrency, []);
              IncrementaLinha;
            end;
          end;
        end;
      end;

      vMedia_Itens_Por_Venda := fdqryRel_Venda_CaixaMEDIA_ITENS_POR_VENDA.AsCurrency;
      vDias_Trabalhados := fdqryRel_Venda_CaixaDIAS_TRABALHADOS.AsInteger;
      vMedia_Vendas_Por_Dia := fdqryRel_Venda_CaixaMEDIA_VENDAS_POR_DIA.AsCurrency;
      vMedia_Ticket_Venda := fdqryRel_Venda_CaixaMEDIA_TICKET_VENDA.AsCurrency;

      vDataControle := fdqryRel_Venda_CaixaORC_DT_EMISSAO.AsDateTime;
      vCaixaControle := fdqryRel_Venda_CaixaORC_ECF.AsInteger;
      CalcularTotais;
      fdqryRel_Venda_Caixa.Next;

      // Imprimir Total do caixa
      if (vCaixaControle <> fdqryRel_Venda_CaixaORC_ECF.AsInteger) or (fdqryRel_Venda_Caixa.Eof) then
      begin
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
        RDprint.ImpF(vLinha, 01, ' QTDE VENDAS:                       TOTAL ITENS:                     TOTAL CAIXA:              ', [comp12, negrito]);
        RDprint.ImpVal(vLinha, 20, '###,##0', vQtdeVendaCaixa, [comp12]);
        RDprint.ImpVal(vLinha, 51, '###,###,##0', vItensVendaCaixa, [comp12]);
        RDprint.ImpVal(vLinha, 83, '##,###,##0.00', vValorVendaCaixa, [comp12]);
        IncrementaLinha;
        RDprint.LinhaH(vLinha, 01, 96, 0, false);
        IncrementaLinha;
      end;

    end;

    RDprint.ImpF(vLinha, 01, ' QTDE VENDAS:                       TOTAL ITENS:                     VALOR TOTAL:              ', [comp12, negrito]);
    RDprint.ImpVal(vLinha, 20, '###,##0', vQtdeVendaTotal, [comp12]);
    RDprint.ImpVal(vLinha, 51, '###,###,##0', vItensVendaTotal, [comp12]);
    RDprint.ImpVal(vLinha, 83, '##,###,##0.00', vValorVendaTotal, [comp12]);
    IncrementaLinha;

    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;

    RDprint.ImpF(vLinha, 01, ' *** MEDIA POR DIA *** ', [comp12, negrito]);
    IncrementaLinha;

    RDprint.ImpF(vLinha, 01, ' TRABALHADO: ', [comp12, negrito]);
    RDprint.ImpVal(vLinha, 14, '###0', vDias_Trabalhados, [comp12]);

    RDprint.ImpF(vLinha, 20, 'MEDIA ITENS: ', [comp12, negrito]);
    RDprint.ImpVal(vLinha, 34, '###.#0', vMedia_Itens_Por_Venda, [comp12]);

    RDprint.ImpF(vLinha, 42, 'MEDIA VENDIDA: ', [comp12, negrito]);
    RDprint.ImpVal(vLinha, 58, '#,##0.00', vMedia_Vendas_Por_Dia, [comp12]);

    RDprint.ImpF(vLinha, 71, 'MEDIA TICKET: ', [comp12, negrito]);
    RDprint.ImpVal(vLinha, 83, '##,###,##0.00', vMedia_Ticket_Venda, [comp12]);
    IncrementaLinha;

    //Imprimir resumo do fechamento
    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;
    RDprint.Impf(vLinha, 02, 'RESUMO DO CAIXA', [negrito]);
    IncrementaLinha;
    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;

    fdqryRel_Venda_Caixa_Forma_Pgto.First;
    while not(fdqryRel_Venda_Caixa_Forma_Pgto.Eof) do
    begin
      RDprint.Impf(vLinha, 02, fdqryRel_Venda_Caixa_Forma_PgtoORCP_ESPECIE_MOEDA.AsString, []);
      RDprint.ImpVal(vLinha, 30, '###,##0.00', fdqryRel_Venda_Caixa_Forma_PgtoORCP_VALOR.AsCurrency, []);
      IncrementaLinha;

      vTotalRecebido := vTotalRecebido + fdqryRel_Venda_Caixa_Forma_PgtoORCP_VALOR.AsCurrency;

      fdqryRel_Venda_Caixa_Forma_Pgto.Next;
    end;

    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;

    RDprint.Impf(vLinha, 02, 'VALOR TOTAL', [negrito]);
    RDprint.ImpVal(vLinha, 30, '###,##0.00', vTotalRecebido, [negrito]);
    IncrementaLinha;

    RDprint.LinhaH(vLinha, 01, 96, 0, false);
    IncrementaLinha;
  finally
    RDprint.Fechar;
  end;
end;

procedure TFrmRelVendaCaixa.PreencherFiltros;
begin
  vSistema    := '';
  vStatus     := '';
  vCliente    := 0;
  vCaixa      := 0;
  vUsuario    := 0;
  vFechamento := 0;
  vFiltro     := '';
  vTipoData    := '';

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  //Sistema
  case (cbbTipoData.ItemIndex) of
    0: vTipoData := 'F';
    1: vTipoData := 'E';
  end;

  if (vDataFinal > 0) then
    vFiltro := cbbTipoData.Text + ': ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  //Sistema
  case (cbbSistema.ItemIndex) of
    0: vSistema := 'S';
    1: vSistema := 'N';
  end;

  //Status do pedido: ABERTO, FATURADO, CANCELADO.
  case (cbbStatus.ItemIndex) of
    0: vStatus := EmptyStr;
    1: vStatus := 'D';
    2: vStatus := 'F';
//    3: vStatus := 'I';
    3: vStatus := 'C';
    4: vStatus := 'I';
  end;

  vFiltro := vFiltro + ' \\ Sistema: ' + cbbSistema.Text;
  vFiltro := vFiltro + ' \\ Status: ' + cbbStatus.Text;

  //Pego código do cliente
  if (edtCodigoCliente.Text <> EmptyStr) then
  begin
    vCliente := StrToInt(edtCodigoCliente.Text);
    vFiltro := vFiltro + ' \\ Cliente: ' + edtNomeCliente.Text;
  end;

  //Pego código do Caixa
  if (edtCaixa.Text <> EmptyStr) then
  begin
    vCaixa := StrToInt(edtCaixa.Text);
    vFiltro := vFiltro + ' \\ Caixa: ' + edtDescricaoCaixa.Text;
  end;

  //Pego código do Caixa
  if (edtCodigoVendedor.Text <> EmptyStr) then
  begin
    vVendedor := StrToInt(edtCodigoVendedor.Text);
    vFiltro := vFiltro + ' \\ Vendedor: ' + edtNomeVendedor.Text;
  end;

  //Pego código do Usuario
  if (edtUsuario.Text <> EmptyStr) then
  begin
    vUsuario := StrToInt(edtUsuario.Text);
    vFiltro := vFiltro + ' \\ Usuário: ' + edtUsuario.Text;
  end;

  //Pego código do Fechamento
  if (edtFechamento.Text <> EmptyStr) then
  begin
    vFechamento := StrToInt(edtFechamento.Text);
    vFiltro := vFiltro + ' \\ Fechamento: ' + edtFechamento.Text;
  end;

end;

procedure TFrmRelVendaCaixa.RDprintNewPage(Sender: TObject; Pagina: Integer);
begin
  inherited;
{
         10        20        30        40        50        60        70        80        90
1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                              RAZAO SOCIAL DA EMPRESA
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
 RELATORIO DE VENDAS POR CAIXAS           EMISSAO: 01/01/9999   PAG: 999
------------------------------------------------------------------------------------------------
 STATUS   COD VENDA  CLIENTE RAZAO SOCIAL                    USUARIO         ITENS    VLR VENDA
------------------------------------------------------------------------------------------------
 CAIXA: 0001 - XXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
DATA: XX/XX/XXXX
IMPORTADO 000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXX 999.999 999.999,00
CANCELADO 000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXX 999.999 999.999,00
DIGITADO  000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXX 999.999 999.999,00
FECHADO   000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXX 999.999 999.999,00
TOTAL REGISTRO(S): 999.999                                   TOTAL DATA : 999.999.999 999.999,99

DATA: XX/XX/XXXX
IMPORTADO 000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
CANCELADO 000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
DIGITADO  000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
FECHADO   000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
TOTAL REGISTRO(S): 999.999                                   TOTAL DATA : 999.999.999 999.999,99

 TOTAL REGISTRO(S): 999.999                                  TOTAL CAIXA: 999.999.999 999.999,99
------------------------------------------------------------------------------------------------
 CAIXA: 0001 - XXXXXXXXXXXXXXXXXXXXXXXXXX
------------------------------------------------------------------------------------------------
DATA: XX/XX/XXXX
IMPORTADO 000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
CANCELADO 000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
DIGITADO  000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
FECHADO   000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
DATA: XX/XX/XXXX
IMPORTADO 000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
CANCELADO 000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
DIGITADO  000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00
FECHADO   000000001  0000001 XXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXX 999.999 999.999,00

 TOTAL REGISTRO(S): 999.999                                  TOTAL CAIXA: 999.999.999 999.999,99
------------------------------------------------------------------------------------------------
 QTDE VENDAS(S): 999.999            TOTAL ITENS:  999.999.999        VALOR TOTAL: 99.999.999,99
 }

  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [comp12, negrito]);
  RDprint.ImpF(03, 02, vFiltro, [comp20, negrito]);
  RDprint.ImpF(04, 02, ('RELATORIO DE VENDAS POR CAIXAS'), [comp12, negrito]);
  RDprint.ImpF(04, 63, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), [comp12,  negrito]);
  RDprint.ImpF(04, 89, 'PAG: ' + IntToStr(Pagina), [comp12,  negrito]);
  RDprint.LinhaH(05, 01, 96, 0, false);
  RDprint.ImpF(06, 02, 'STATUS   COD VENDA  CLIENTE RAZAO SOCIAL                   VENDEDOR         ITENS    VLR VENDA', [comp12, negrito]);
  RDprint.LinhaH(07, 01, 96, 0, false);
  vLinha := 8;
end;

end.
