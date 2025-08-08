unit URelVendaCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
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
    fdqryRel_Venda_CaixaORC_EMPRESA: TIntegerField;
    fdqryRel_Venda_CaixaORC_ID: TIntegerField;
    fdqryRel_Venda_CaixaORC_NR_ITENS: TBCDField;
    fdqryRel_Venda_CaixaORC_USUARIO: TIntegerField;
    fdqryRel_Venda_CaixaORC_VALOR_TOTAL: TBCDField;
    fdqryRel_Venda_CaixaORC_CLIENTE: TIntegerField;
    fdqryRel_Venda_CaixaORC_ECF: TIntegerField;
    fdqryRel_Venda_CaixaCLI_FANTASIA_APELIDO: TStringField;
    fdqryRel_Venda_CaixaCLI_RSOCIAL_NOME: TStringField;
    fdqryRel_Venda_CaixaORC_DT_EMISSAO: TDateField;
    fdqryRel_Venda_CaixaECF_DESCRICAO: TStringField;
    fdqryRel_Venda_CaixaORC_STATUS: TStringField;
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
    fdqryRel_Venda_CaixaORC_VALOR_TROCO: TBCDField;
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
    fdqryRel_Venda_Caixa_ParcelaORCP_ORCAMENTO: TIntegerField;
    fdqryRel_Venda_CaixaVDR_FANTASIA_APELIDO: TStringField;
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtCaixaExit(Sender: TObject);
    procedure edtUsuarioExit(Sender: TObject);
    procedure edtUsuarioButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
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

uses UClassGlobal, UDMBase, UntPesquisar, UClassUsuario,
  UDMUsuario, UClassCliente, UDMCliente;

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
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(fdqryRel_Venda_Caixa);
  fdqryRel_Venda_Caixa.SQL.Clear;
  fdqryRel_Venda_Caixa.SQL.Add(SqlPadrao);
  fdqryRel_Venda_Caixa.SQL.Add(' where (tb_orcamento.orc_empresa = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');

  //Status venda
  if (vStatus = EmptyStr) then
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_status <> ''C'')' )
  else
  if (vStatus = 'D') then
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_status = ''D'') ')
  else
  if (vStatus = 'F') then
  begin
    fdqryRel_Venda_Caixa.SQL.Add(' and ((tb_orcamento.orc_status = ''F'') or (tb_orcamento.orc_status = ''I'')) ' )
  end
  else
  if (vStatus = 'C') then
    fdqryRel_Venda_Caixa.SQL.Add(' and (tb_orcamento.orc_status = ''C'')' );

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
  if (vStatus <> EmptyStr) then
  begin
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status = ' + QuotedStr(vStatus) + ')' );
  end
  else
  begin
    fdqryRel_Venda_Caixa_Forma_Pgto.SQL.Add(' and (tb_orcamento.orc_status <> ''I'')' );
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
  if (vStatus <> EmptyStr) then
  begin
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status = ' + QuotedStr(vStatus) + ')' );
  end
  else
  begin
    fdqryRel_Venda_Caixa_Parcela.SQL.Add(' and (tb_orcamento.orc_status <> ''I'')' );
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
        AbrirQueryRelVendaFormaPgto();
        AbrirQueryRelVendaParcela();
        if (fdqryRel_Venda_Caixa.RecordCount > 0) then
          ImprimirRelatorioSistemaN
        else
          MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
      finally
        FecharQueryRelVenda;
        FecharQueryRelVendaFormaPgto;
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
begin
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
begin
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
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa('C'), 800, 600);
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
begin
end;

procedure TFrmRelVendaCaixa.ImprimirRelatorioSistemaN;
begin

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

  vVendedor := 0;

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

end.
