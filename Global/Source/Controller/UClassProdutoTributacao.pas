unit UClassProdutoTributacao;

interface

uses UClassGlobal, UDMProduto, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Graphics, System.Classes, Vcl.Imaging.jpeg, Vcl.Dialogs, StrUtils,
  Controls, cxGridDBTableView, Forms, Variants, FireDAC.Stan.Option, ACBrValidador, System.Math, UClassProduto;

Type
  TProdutoTributo = Class
  Protected
    FPrdtProduto: integer;
    FPrdtTipoProduto: string;
    FPrdtRegraTributaria: integer;
    FPrdtIcmsCst: string;
    FPrdtIcmsAliq: Currency;
    FPrdtIcmsBC: Currency;
    FPrdtIcmsModBC: integer;
    FPrdtIcmsRedBC: Currency;
    FPrdtIcmsStAliq: Currency;
    FPrdtIcmsStModBC: integer;
    FPrdtIcmsStRedBC: Currency;
    FPrdtIpiCst: string;
    FPrdtIpiAliq: Currency;
    FPrdtIpiEnq: string;
    FPrdtIpiCstEnt: string;
    FPrdtIpiAliqEnt: Currency;
    FPrdtPisCst: string;
    FPrdtPisCstEntrada: string;
    FPrdtPisNat: string;
    FPrdtPisAliqSai: Currency;
    FPrdtPisAliqEnt: Currency;
    FPrdtConfinsCst: string;
    FPrdtConfinsAliqSai: Currency;
    FPrdtConfinsAliqEnt: Currency;
    FPrdtIcmsOrigem: string;
    FPrdtIcmsCsosn: string;
    FPrdtIcmsAliqCred: Currency;
    FPrdtIcmsMVA: Currency;
    FPrdtTributacaoECF: string;
    FPrdtGrupoTrib: integer;
    FPrdtCest: string;
    FPrdtFCPAliq: Currency;
    FPrdtFCPSTAliq: Currency;
    FPrdtDifAliq: Currency;
    FPrdtCodBenef: string;
    FPrdtMotDeson: integer;
    FPrdtNCM: string;
    FPrdtCodCredPresumido: string;
    FPrdtCredPresumidoAliq: Currency;

    FPrdtICMSValorRet: Currency;
    FPrdtSTBCRet: Currency;
    FPrdtSTValorRet: Currency;
    FPrdtFCPSTBCRet: Currency;
    FPrdtFCPSTValorRet: Currency;
    FPrdtFCPSTAliqRet: Currency;

    FPrdtICMSMono        : Currency;
    FPrdtICMSMonoReten   : Currency;
    FPrdtICMSRedMono     : Currency;
    FPrdtICMSMonoRet     : Currency;
    FPrdtICMSMotRedMono  : String;
    FPrdtMonoDifAliq     : Currency;

  Published
    destructor Destroy; override;
    property PrdtProduto: integer read FPrdtProduto write FPrdtProduto;
    property PrdtTipoProduto: string read FPrdtTipoProduto write FPrdtTipoProduto;
    property PrdtRegraTributaria: integer read FPrdtRegraTributaria write FPrdtRegraTributaria;
    property PrdtIcmsCst: string read FPrdtIcmsCst write FPrdtIcmsCst;
    property PrdtIcmsAliq: Currency read FPrdtIcmsAliq write FPrdtIcmsAliq;
    property PrdtIcmsBCValor: Currency read FPrdtIcmsBC write FPrdtIcmsBC;
    property PrdtIcmsModBC: integer read FPrdtIcmsModBC write FPrdtIcmsModBC;
    property PrdtIcmsRedBC: Currency read FPrdtIcmsRedBC write FPrdtIcmsRedBC;
    property PrdtIcmsStAliq: Currency read FPrdtIcmsStAliq write FPrdtIcmsStAliq;
    property PrdtIcmsStModBC: integer read FPrdtIcmsStModBC write FPrdtIcmsStModBC;
    property PrdtIcmsStRedBC: Currency read FPrdtIcmsStRedBC write FPrdtIcmsStRedBC;

    property PrdtIpiCst: string read FPrdtIpiCst write FPrdtIpiCst;
    property PrdtIpiAliq: Currency read FPrdtIpiAliq write FPrdtIpiAliq;
    property PrdtIpiCstEnt: string read FPrdtIpiCstEnt write FPrdtIpiCstEnt;
    property PrdtIpiAliqEnt: Currency read FPrdtIpiAliqEnt write FPrdtIpiAliqEnt;
    property PrdtIpiEnq: string read FPrdtIpiEnq write FPrdtIpiEnq;
    property PrdtPisCst: string read FPrdtPisCst write FPrdtPisCst;
    property PrdtPisCstEntrada: string read FPrdtPisCstEntrada write FPrdtPisCstEntrada;
    property PrdtPisNat: string read FPrdtPisNat write FPrdtPisNat;
    property PrdtPisAliqSai: Currency read FPrdtPisAliqSai write FPrdtPisAliqSai;
    property PrdtPisAliqEnt: Currency read FPrdtPisAliqEnt write FPrdtPisAliqEnt;
    property PrdtConfinsCst: string read FPrdtConfinsCst write FPrdtConfinsCst;
    property PrdtConfinsAliqSai: Currency read FPrdtConfinsAliqSai write FPrdtConfinsAliqSai;
    property PrdtConfinsAliqEnt: Currency read FPrdtConfinsAliqEnt write FPrdtConfinsAliqEnt;
    property PrdtIcmsOrigem: string read FPrdtIcmsOrigem write FPrdtIcmsOrigem;
    property PrdtIcmsCsosn: string read FPrdtIcmsCsosn write FPrdtIcmsCsosn;
    property PrdtIcmsAliqCred: Currency read FPrdtIcmsAliqCred write FPrdtIcmsAliqCred;
    property PrdtIcmsMVA: Currency read FPrdtIcmsMVA write FPrdtIcmsMVA;
    property PrdtTributacaoECF: string read FPrdtTributacaoECF write FPrdtTributacaoECF;
    property PrdtGrupoTrib: integer read FPrdtGrupoTrib write FPrdtGrupoTrib;
    property PrdtCest: string read FPrdtCest write FPrdtCest;
    property PrdtFCPAliq: Currency read FPrdtFCPAliq write FPrdtFCPAliq;
    property PrdtFCPSTAliq: Currency read FPrdtFCPSTAliq write FPrdtFCPSTAliq;
    property PrdtDifAliq: Currency read FPrdtDifAliq write FPrdtDifAliq;
    property PrdtCodBenef: string read FPrdtCodBenef write FPrdtCodBenef;
    property PrdtMotDeson: integer read FPrdtMotDeson write FPrdtMotDeson;
    property PrdtCodCredPresumido: string read FPrdtCodCredPresumido write FPrdtCodCredPresumido;
    property PrdtCredPresumidoAliq: Currency read FPrdtCredPresumidoAliq write FPrdtCredPresumidoAliq;

    property PrdtICMSValorRet: Currency read FPrdtICMSValorRet write FPrdtICMSValorRet;
    property PrdtSTBCRet: Currency read FPrdtSTBCRet write FPrdtSTBCRet;
    property PrdtSTValorRet: Currency read FPrdtSTValorRet write FPrdtSTValorRet;
    property PrdtFCPSTBCRet: Currency read FPrdtFCPSTBCRet write FPrdtFCPSTBCRet;
    property PrdtFCPSTValorRet: Currency read FPrdtFCPSTValorRet write FPrdtFCPSTValorRet;
    property PrdtFCPSTAliqRet: Currency read FPrdtFCPSTAliqRet write FPrdtFCPSTAliqRet;

    property PrdtICMSMono        : Currency  read  FPrdtICMSMono       write FPrdtICMSMono      ;
    property PrdtICMSMonoReten   : Currency  read  FPrdtICMSMonoReten  write FPrdtICMSMonoReten ;
    property PrdtICMSRedMono     : Currency  read  FPrdtICMSRedMono    write FPrdtICMSRedMono   ;
    property PrdtICMSMonoRet     : Currency  read  FPrdtICMSMonoRet    write FPrdtICMSMonoRet   ;
    property PrdtICMSMotRedMono  : String    read  FPrdtICMSMotRedMono write FPrdtICMSMotRedMono;
    property PrdtMonoDifAliq     : Currency  read  FPrdtMonoDifAliq    write FPrdtMonoDifAliq   ;
    property PrdtNCM: string read FPrdtNCM write FPrdtNCM;

    // Tributos
    class procedure AbrirQueryTributo(pProduto, pEmpresa: integer);
    class function RetornarDadosProdutoTributo(pProdutoId: integer): TProdutoTributo;
    class procedure AtualizarGrupoRepasseICMSProdutos(pRegistros: TCxGridDBTableView);
    class procedure AtualizarGrupoRepasse(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
    class function BuscarDadosRepasseICMS(pProduto: integer; pTransacao: TFDTransaction): TProdutoItem;
    class procedure IncluirProdTributacaoEmpresas();
    class procedure ExcluirProdutoTributacao(pProduto: integer; pEmpresa: Integer = 0);
    class function RetornarDescricaoTipoProduto(valor: String): String;
    class procedure IniciarCadastro(Acao: string; pAbertura: TParametro; pEmpresa: integer);
    class procedure FinalizarCadastro(Botao, Acao: string);
    class function TrocarEmpresaTributacao(pAberturaProduto: TParametro; pAcao: String): Boolean;
    class procedure PreencherTipoProduto(ParametroAbertura: TParametro; pAcao: String);
    class procedure AtualizarGrupoTributacaoProdutos(pRegistros: TCxGridDBTableView);
    class procedure CopiarTributacaoEmpresa(pEmpresa: Integer; pRegistros: TCxGridDBTableView);
    class procedure AtualizarTributacaoEmpresa(pEmpresa: Integer; pProduto:Integer);
    class procedure AtualizarQuery(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction; pCampoEmpresa: String = ''; pEmp: Integer = 0);
  End;
    var
      QryTributosAnterior, QryTributosNovo: TFDQuery;

implementation

{ TProdutoTributo }

uses USplash, UClassAuditoria, UntPesquisar, UClassGrupoTributacao, UClassEmpresa, UClassProdutoComb, UDMProdutoComb, UDMProdutoMed, UClassProdutoMed, UClassProdutoServico;

class procedure TProdutoTributo.AbrirQueryTributo(pProduto, pEmpresa: integer);
begin
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.Close;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.ParamByName('prdt_empresa').AsInteger := pEmpresa;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.ParamByName('prdt_produto').AsInteger := pProduto;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.Open();
end;

class procedure TProdutoTributo.AtualizarGrupoRepasse(pProdutoMov: TProdutoItem; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
  vProdutoTributo: TProdutoTributo;
begin
  vProdutoTributo := TProdutoTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update tb_produto_tributo set                                             ');
    Query.SQL.Add('        tb_produto_tributo.prdt_icms_valor_ret   = :prdt_icms_valor_ret,   ');
    Query.SQL.Add('        tb_produto_tributo.prdt_st_bc_ret        = :prdt_st_bc_ret,        ');
    Query.SQL.Add('        tb_produto_tributo.prdt_st_valor_ret     = :prdt_st_valor_ret,     ');
    Query.SQL.Add('        tb_produto_tributo.prdt_fcp_st_bc_ret    = :prdt_fcp_st_bc_ret,    ');
    Query.SQL.Add('        tb_produto_tributo.prdt_fcp_st_valor_ret = :prdt_fcp_st_valor_ret, ');
    Query.SQL.Add('        tb_produto_tributo.prdt_fcp_st_aliq_ret  = :prdt_fcp_st_aliq_ret   ');
    Query.SQL.Add(' where                                                                     ');
    Query.SQL.Add('   (tb_produto_tributo.prdt_empresa = :prdt_empresa)                       ');
    Query.SQL.Add('   and                                                                     ');
    Query.SQL.Add('   (tb_produto_tributo.prdt_produto = :prdt_produto)                       ');

    Query.ParamByName('prdt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdt_produto').AsInteger := pProdutoMov.PrdmProduto;
    Query.ParamByName('prdt_icms_valor_ret').AsCurrency := pProdutoMov.PrdmICMSValor;
    Query.ParamByName('prdt_st_bc_ret').AsCurrency := pProdutoMov.PrdmSTBC;
    Query.ParamByName('prdt_st_valor_ret').AsCurrency := pProdutoMov.PrdmSTValor;
    Query.ParamByName('prdt_fcp_st_bc_ret').AsCurrency := pProdutoMov.PrdmFCPSTBC;
    Query.ParamByName('prdt_fcp_st_valor_ret').AsCurrency := pProdutoMov.PrdmFCPSTValor;
    Query.ParamByName('prdt_fcp_st_aliq_ret').AsCurrency := pProdutoMov.PrdmFCPSTAliq;
    Query.ExecSQL;

  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoTributo.AtualizarGrupoRepasseICMSProdutos(
  pRegistros: TCxGridDBTableView);
var
  vProdutoMov: TProdutoItem;
  I, vProd: integer;
begin
  ConstruiSplash('Atualizando Grupos Repasse', 'V', True);
  FrmSplash.pbProgresso.Position := 1;
  FrmSplash.pbProgresso.Properties.Min := 1;
  FrmSplash.pbProgresso.Properties.Max := pRegistros.Controller.SelectedRecordCount;
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      FrmSplash.pbProgresso.Position := I + 1;
      FrmSplash.pbProgresso.Refresh;

      if (I mod 10 = 0) then
        Application.ProcessMessages;

      vProd := integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('PRD_ID').Index]);

      vProdutoMov := Self.BuscarDadosRepasseICMS(vProd, DMProduto.fdtrnsProduto);
      if (vProdutoMov.PrdmProduto > 0) then
        Self.AtualizarGrupoRepasse(vProdutoMov, DMProduto.fdtrnsProduto);
    end;
  finally
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
    DestruirSplash();
  end;
end;

class function TProdutoTributo.BuscarDadosRepasseICMS(pProduto: integer; pTransacao: TFDTransaction): TProdutoItem;
var
  vProdutoMov: TProdutoItem;
  Query: TFDQuery;
begin
  vProdutoMov := TProdutoItem.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('   select first 1                       ');
    Query.SQL.Add('       coalesce(tb_nota_fiscal_item.nfi_icms_st_valor_ret, 0) as nfi_icms_st_valor_ret,  ');
    Query.SQL.Add('       coalesce(tb_nota_fiscal_item.nfi_icms_st_bc_ret, 0) as nfi_icms_st_bc_ret,        ');
    Query.SQL.Add('       coalesce(tb_nota_fiscal_item.nfi_icms_substituo, 0) as nfi_icms_substituo,        ');
    Query.SQL.Add('       coalesce(tb_nota_fiscal_item.nfi_fcp_st_ret_aliq, 0) as nfi_fcp_st_ret_aliq,      ');
    Query.SQL.Add('       coalesce(tb_nota_fiscal_item.nfi_fcp_st_ret_valor, 0) as nfi_fcp_st_ret_valor,    ');
    Query.SQL.Add('       coalesce(tb_nota_fiscal_item.nfi_fcp_st_ret_bc, 0) as nfi_fcp_st_ret_bc,          ');
    Query.SQL.Add('       coalesce(tb_nota_fiscal_item.nfi_qtde_estoque, 1) as nfi_qtde_estoque,            ');
    Query.SQL.Add('       tb_nota_fiscal.nf_dt_emissao,                                                     ');
    Query.SQL.Add('       tb_nota_fiscal.nf_id,                                                             ');
    Query.SQL.Add('       tb_nota_fiscal_item.nfi_sequencia                                                 ');
    Query.SQL.Add('   from tb_nota_fiscal_item                                                              ');
    Query.SQL.Add('      left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) ');
    Query.SQL.Add('                                     and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add('   where                                                                                  ');
    Query.SQL.Add('      (                                                                                   ');
    Query.SQL.Add('         (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                                 ');
    Query.SQL.Add('      and                                                                                 ');
    Query.SQL.Add('         (tb_nota_fiscal_item.nfi_produto = :nfi_produto)                                 ');
    Query.SQL.Add('      and                                                                                 ');
    Query.SQL.Add('         (tb_nota_fiscal_item.nfi_icms_st_valor_ret > 0)                                  ');
    Query.SQL.Add('      and                                                                                 ');
    Query.SQL.Add('         (tb_nota_fiscal.nf_emitir_receber = ''R'')                                       ');
    Query.SQL.Add('      )                                                                                   ');
    Query.SQL.Add('   order by tb_nota_fiscal.nf_dt_emissao desc, tb_nota_fiscal.nf_id desc, tb_nota_fiscal_item.nfi_sequencia desc ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfi_produto').AsInteger := pProduto;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoMov.PrdmSTBC := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_icms_st_bc_ret').AsCurrency
                                                            / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmSTValor := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_icms_st_valor_ret').AsCurrency
                                                               / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmICMSValor := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_icms_substituo').AsCurrency
                                                                 / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmFCPSTBC := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_fcp_st_ret_bc').AsCurrency
                                                               / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmFCPSTAliq := TGlobal.GetInstance.Arredondar(Query.FieldByName('nfi_fcp_st_ret_aliq').AsCurrency, 2);
      vProdutoMov.PrdmFCPSTValor := TGlobal.GetInstance.Arredondar((Query.FieldByName('nfi_fcp_st_ret_valor').AsCurrency
                                                                  / Query.FieldByName('nfi_qtde_estoque').AsCurrency), 2);
      vProdutoMov.PrdmProduto := pProduto;
    end
    else
      vProdutoMov.PrdmProduto := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoMov;
end;

class procedure TProdutoTributo.CopiarTributacaoEmpresa(pEmpresa: Integer;
  pRegistros: TCxGridDBTableView);
var
  I, vProd: integer;
  Query: TFDQuery;
begin
  ConstruiSplash('Copiando Tributação', 'V', True);
  FrmSplash.pbProgresso.Position := 1;
  FrmSplash.pbProgresso.Properties.Min := 1;
  FrmSplash.pbProgresso.Properties.Max := pRegistros.Controller.SelectedRecordCount;
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      FrmSplash.pbProgresso.Position := I + 1;
      FrmSplash.pbProgresso.Refresh;
      if (I mod 10 = 0) then
        Application.ProcessMessages;

      vProd := integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('PRD_ID').Index]);

      Query := TFDQuery.Create(nil);
      try
        Query.Connection := DMBase.fdconBase;
        Query.Transaction := DMProduto.fdtrnsProduto;
        Query.Close;
        Query.SQL.Clear;

        Query.SQL.Add(' select TB_PRODUTO_TRIBUTO.* from TB_PRODUTO_TRIBUTO  ');
        Query.SQL.Add(' where (PRDT_PRODUTO = :PRDT_PRODUTO)                 ');
        Query.SQL.Add(' and (PRDT_EMPRESA = :PRDT_EMPRESA)                   ');
        Query.ParamByName('PRDT_PRODUTO').AsInteger := vProd;
        Query.ParamByName('PRDT_EMPRESA').AsInteger := pEmpresa;
        Query.Open;

        TProdutoTributo.ExcluirProdutoTributacao(vProd, TGlobal.GetInstance.EmpId);

        TGlobal.GetInstance.DuplicarQuery(Query, 'PRDT_EMPRESA',
                                        TGlobal.GetInstance.EmpId,
                                        DMProduto.fdtrnsProduto);

        UClassAuditoria.AuditarQuery('TB_PRODUTO',
                                     'PRODUTOS TRIBUTOS',
                                     IntToStr(vProd),
                                     'TRIBUTAÇÃO COPIADA DA EMPRESA ' + IntToStr(pEmpresa) + ' PARA EMPRESA ' + IntToStr(TGlobal.GetInstance.EmpId),
                                     'A',
                                     getNow,
                                     nil,
                                     nil,
                                     DMProduto.fdtrnsProduto,
                                     TGlobal.GetInstance.UsuId,
                                     '0');
        Query.Close;
      finally
        FreeAndNil(Query);
      end;
    end;


  finally
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
    DestruirSplash();
  end;
end;

class procedure TProdutoTributo.AtualizarTributacaoEmpresa(pEmpresa: Integer;
  pProduto: Integer);
var
  I, vProd: integer;
  Query, Empresas: TFDQuery;
begin
  try
    Empresas := TFDQuery.Create(nil);
    Empresas.Connection := DMBase.fdconBase;
    Empresas.Transaction := DMProduto.fdtrnsProduto;
    Empresas.Close;
    Empresas.SQL.Clear;
    Empresas.SQL.Add(' select tb_empresa.emp_id       ');
    Empresas.SQL.Add(' from tb_empresa                ');
    Empresas.SQL.Add(' where                          ');
    Empresas.SQL.Add('  (tb_empresa.emp_id <> :emp_id) ');
    Empresas.SQL.Add('  and                            ');
    Empresas.SQL.Add('  (tb_empresa.emp_compartilhar_trib = ''S'') ');
    Empresas.ParamByName('emp_id').AsInteger := pEmpresa;
    Empresas.Open;
    if Empresas.RecordCount = 0  then
     exit;

    ConstruiSplash('Copiando Tributação', 'V', True);
    FrmSplash.pbProgresso.Position := 1;
    FrmSplash.pbProgresso.Properties.Min := 1;
    FrmSplash.pbProgresso.Properties.Max := Empresas.RecordCount;

    Query := TFDQuery.Create(nil);
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' select tb_produto_tributo.prdt_empresa,  ');
    Query.SQL.Add(' tb_produto_tributo.prdt_produto,         ');
    Query.SQL.Add(' tb_produto_tributo.prdt_tipo_produto,    ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_cst,        ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_aliq,       ');
    Query.SQL.Add(' tb_produto_tributo.prdt_ipi_cst,         ');
    Query.SQL.Add(' tb_produto_tributo.prdt_ipi_aliq,        ');
    Query.SQL.Add(' tb_produto_tributo.prdt_pis_cst_sai,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_pis_nat,         ');
    Query.SQL.Add(' tb_produto_tributo.prdt_pis_aliq_sai,    ');
    Query.SQL.Add(' tb_produto_tributo.prdt_pis_cst_ent,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_pis_aliq_ent,    ');
    Query.SQL.Add(' tb_produto_tributo.prdt_confins_cst_sai, ');
    Query.SQL.Add(' tb_produto_tributo.prdt_confins_nat,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_confins_aliq_sai,');
    Query.SQL.Add(' tb_produto_tributo.prdt_confins_cst_ent, ');
    Query.SQL.Add(' tb_produto_tributo.prdt_confins_aliq_ent,');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_origem,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_csosn,      ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_aliq_cred,  ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_mva,        ');
    Query.SQL.Add(' tb_produto_tributo.prdt_tributacao_ecf,  ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_mod_bc,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_st_mod_bc,  ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_st_aliq,    ');
    Query.SQL.Add(' tb_produto_tributo.prdt_grupo_trib,      ');
    Query.SQL.Add(' tb_produto_tributo.prdt_cest,            ');
    Query.SQL.Add(' tb_produto_tributo.prdt_cest_ncm,        ');
    Query.SQL.Add(' tb_produto_tributo.prdt_ipi_cst_ent,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_ipi_aliq_ent,    ');
    Query.SQL.Add(' tb_produto_tributo.prdt_ipi_enq,         ');
    Query.SQL.Add(' tb_produto_tributo.prdt_fcp_aliq,        ');
    Query.SQL.Add(' tb_produto_tributo.prdt_fcp_st_aliq,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_mot_deson,       ');
    Query.SQL.Add(' tb_produto_tributo.prdt_cod_benef,       ');
    Query.SQL.Add(' tb_produto_tributo.prdt_dif_aliq,        ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_bc,         ');
    Query.SQL.Add(' tb_produto_tributo.prdt_tipo_credito,    ');
    Query.SQL.Add(' tb_produto_tributo.prdt_contrib_social,  ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_red_bc,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_st_red_bc,  ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_mono,       ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_mono_reten, ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_red_mono,   ');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_mot_red_mono,');
    Query.SQL.Add(' tb_produto_tributo.prdt_icms_mono_ret,    ');
    Query.SQL.Add(' tb_produto_tributo.prdt_mono_dif_aliq,     ');
    Query.SQL.Add(' tb_produto_tributo.prdt_amparo_legal_imendes,');
    Query.SQL.Add(' tb_produto_tributo.prdt_cod_cred_presumido, ');
    Query.SQL.Add(' tb_produto_tributo.prdt_cred_presumido_aliq, ');
    Query.SQL.Add(' tb_produto_tributo.prdt_regra_tributaria     ');
    Query.SQL.Add('  from TB_PRODUTO_TRIBUTO  ');
    Query.SQL.Add(' where (PRDT_PRODUTO = :PRDT_PRODUTO)                 ');
    Query.SQL.Add(' and (PRDT_EMPRESA = :PRDT_EMPRESA)                   ');
    Query.ParamByName('PRDT_PRODUTO').AsInteger := pProduto;
    Query.ParamByName('PRDT_EMPRESA').AsInteger := pEmpresa;
    Query.Open;

    while not(Empresas.Eof) do
    begin
        FrmSplash.pbProgresso.Position := FrmSplash.pbProgresso.Position + 1;
        FrmSplash.pbProgresso.Refresh;
        Application.ProcessMessages;

        TProdutoTributo.AtualizarQuery(Query, 'PRDT_EMPRESA',
                                          Empresas.FieldByName('EMP_ID').asInteger,
                                          DMProduto.fdtrnsProduto);
        UClassAuditoria.AuditarQuery('TB_PRODUTO',
                                       'PRODUTOS TRIBUTOS',
                                       IntToStr(pProduto),
                                       'TRIBUTAÇÃO ATUALIZADA DA EMPRESA ' + IntToStr(pEmpresa) + ' PARA EMPRESA ' + Empresas.FieldByName('EMP_ID').asString,
                                       'A', getNow, nil, nil,
                                       DMProduto.fdtrnsProduto,
                                       TGlobal.GetInstance.UsuId,
                                       '0');

        Empresas.next;
    end;

  finally
    FreeAndNil(Empresas);
    FreeAndNil(Query);
    DestruirSplash();
  end;
end;


destructor TProdutoTributo.Destroy;
begin
  inherited;
end;

class procedure TProdutoTributo.ExcluirProdutoTributacao(pProduto: integer; pEmpresa: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_TRIBUTO          ');
    Query.SQL.Add(' where    ');
    Query.SQL.Add('      (PRDT_PRODUTO = :PRDT_PRODUTO)  ');
    Query.ParamByName('PRDT_PRODUTO').AsInteger := pProduto;
    if (pEmpresa > 0) then
    begin
      Query.SQL.Add(' and (PRDT_EMPRESA = :PRDT_EMPRESA)  ');
      Query.ParamByName('PRDT_EMPRESA').AsInteger := pEmpresa;
    end;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoTributo.FinalizarCadastro(Botao, Acao: string);
var
  vProdutoID, vProdutoDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vProduto: integer; // Variavel pra deletar ID
  vEmpresa: TEmpresa;
begin
  vProduto := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vProdutoID := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
    vProdutoDescricao := 'Produto: ' + DMProduto.fdqryTB_PRODUTOPRD_ID.AsString + ' - ' +DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'DP') then
    begin
      if (DMProduto.fdqryTB_PRODUTO_TRIBUTO.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTO.Post;

      if (Acao = 'I') or (Acao = 'DP') or (Acao = 'A') then
      begin
        TProdutoTributo.IncluirProdTributacaoEmpresas();
      end;
      if (Acao = 'A') then
      begin
        try
          vEmpresa := UClassEmpresa.RetornarDadosEmpresa(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_EMPRESA.AsInteger);

//          if (vEmpresa.EmpCompartilharTrib = 'S') then
//            TProdutoTributo.AtualizarTributacaoEmpresa(DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_EMPRESA.AsInteger, DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
        finally
          FreeAndNil(vEmpresa);
        end;
      end
    end
    else if (Acao = 'E') then
    begin
      // Excluir Movimentações Produto
      TProdutoTributo.ExcluirProdutoTributacao(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'A') then
      begin
        QryTributosNovo := DMProduto.fdqryTB_PRODUTO_TRIBUTO;
        UClassAuditoria.AuditarQuery('TB_PRODUTO',
                                     'PRODUTOS TRIBUTOS',
                                     vProdutoID,
                                     vProdutoDescricao,
                                     Acao,
                                     getNow,
                                     QryTributosAnterior,
                                     QryTributosNovo,
                                     DMProduto.fdtrnsProduto,
                                     TGlobal.GetInstance.UsuId,
                                     '0');
      end;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'DP') then
    begin
      // Deletar Tributos
      TProdutoTributo.ExcluirProdutoTributacao(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
    end
    else
    begin
      // Cancelar Tributos
      if (DMProduto.fdqryTB_PRODUTO_TRIBUTO.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTO.Cancel;
    end;
  end;
  FreeAndNil(QryTributosAnterior);
end;

class procedure TProdutoTributo.IncluirProdTributacaoEmpresas;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select tb_empresa.emp_id       ');
    Query.SQL.Add(' from tb_empresa                ');
    Query.SQL.Add(' where                          ');
    Query.SQL.Add('  (tb_empresa.emp_id <> :emp_id) ');
    Query.SQL.Add('  and                            ');
    Query.SQL.Add('    not exists(select tb_produto_tributo.prdt_produto ');
    Query.SQL.Add('               from tb_produto_tributo                ');
    Query.SQL.Add('               where tb_produto_tributo.prdt_produto = :produto ');
    Query.SQL.Add('               and tb_produto_tributo.prdt_empresa = tb_empresa.emp_id  ) ');
    Query.ParamByName('emp_id').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('produto').AsInteger := DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PRODUTO.AsInteger;
    Query.Open;
    while not(Query.Eof) do
    begin
      TGlobal.GetInstance.DuplicarQuery(DMProduto.fdqryTB_PRODUTO_TRIBUTO, 'PRDT_EMPRESA', Query.FieldByName('emp_id').AsInteger,
        DMProduto.fdtrnsProduto);
      Query.Next;
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoTributo.PreencherTipoProduto(ParametroAbertura: TParametro; pAcao: String);
var vEmpresa: Integer;
begin

  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'S') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '09'
  else if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'M') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '01'
  else if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'U') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '07'
  else if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'E') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '02'
  else if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'R') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '03'
  else if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'P') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '04'
  else if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'A') then
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '08'
  else
    DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_TIPO_PRODUTO.AsString := '00';

  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'B') then
  begin
    UClassProduto.AbrirQueryNutricional(ParametroAbertura);
    if not(DMProduto.fdqryTB_PRODUTO_NUTRICIONALPRDN_PRODUTO.AsInteger > 0) then
    begin
      UClassProduto.IncluirProdutoNutricional(ParametroAbertura);
    end;
  end
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'C') then
  begin
    TProdutoComb.AbrirQueryCombustivel(ParametroAbertura);
    if not(DMProdutoComb.fdqryTB_PRODUTO_COMBPRDC_PRODUTO.AsInteger > 0) then
    begin
      TProdutoComb.IncluirProdutoCombustivel(ParametroAbertura);
    end;
  end
  else
  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'I') then
  begin
    TProdutoMed.AbrirQueryMedicamento(ParametroAbertura);
    if not(DMProdutoMed.fdqryTB_PRODUTO_MEDPMED_PRODUTO.AsInteger > 0) then
    begin
      TProdutoMed.IniciarCadastro(pAcao, ParametroAbertura);
    end;
  end;

  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'S') then
  begin
    TProdutoServico.AbrirQueryServico(ParametroAbertura);
    if not(DMProduto.fdqryTB_PRODUTO_SERVICOPRDS_PRODUTO.AsInteger > 0) then
    begin
      vEmpresa := iif((DMProduto.fdqryTB_PRODUTOPRD_EMPRESA.Asinteger > 0),
                    DMProduto.fdqryTB_PRODUTOPRD_EMPRESA.Asinteger,
                    TGlobal.GetInstance.EmpId);

      TProdutoServico.IniciarCadastro(pAcao, ParametroAbertura, vEmpresa);
    end;
  end;

end;

class procedure TProdutoTributo.IniciarCadastro(Acao: string;
  pAbertura: TParametro; pEmpresa: integer);
var
  objProdutoMov: TProdutoItem;
  vMoeda: integer;
begin
  // se configuração não estiver aberta
//  TProdutoConf.AbrirqueryConf;
  DMProduto.fdqryTB_PRODUTO_TRIBUTO.Close;
  if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
  begin
    AbrirQueryTributo(pAbertura.pInteger01, pEmpresa);

    if (DMProduto.fdqryTB_PRODUTO_TRIBUTO.RecordCount = 0) then
    begin
      // Incluir registro Produto Tributos
      DMProduto.fdqryTB_PRODUTO_TRIBUTO.Insert;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_EMPRESA.AsInteger := pEmpresa;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PRODUTO.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MOD_BC.AsString := '3';
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ALIQ.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ALIQ.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_MVA.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_RED_BC.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_MOD_BC.AsString := '4';
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_ALIQ.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_FCP_ST_ALIQ.AsCurrency := 0;
      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ST_RED_BC.AsCurrency := 0;

      if (pAbertura.pString07 <> EmptyStr) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CEST.AsString := UpperCase(pAbertura.pString07);

//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_IPI_CST.AsString;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_IPI_ALIQ.AsCurrency;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ENQ.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_IPI_ENQ.AsString;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_CST_ENT.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_IPI_CST_ENT.AsString;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_IPI_ALIQ_ENT.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_IPI_ALIQ_ENT.AsCurrency;
//
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_SAI.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_PIS_CST_SAI.AsString;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_CST_ENT.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_PIS_CST_ENT.AsString;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_SAI.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_PIS_ALIQ_SAI.AsCurrency;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_PIS_ALIQ_ENT.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_PIS_ALIQ_ENT.AsCurrency;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_CST_SAI.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_PIS_CST_SAI.AsString;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_SAI.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_COFINS_ALIQ_SAI.AsCurrency;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_CONFINS_ALIQ_ENT.AsCurrency := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_COFINS_ALIQ_ENT.AsCurrency;
//
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_ICMS_CST.AsString;
//      DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_ICMS_CSOSN.AsString;
//      if (pAbertura.pInteger02 > -1) then
//        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString := IntToStr(pAbertura.pInteger02)
//      else
//        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_ORIGEM.AsString := DMProdutoConf.fdqryTB_PRODUTO_CONFPC_ICMS_ORIGEM.AsString;

      if  pAbertura.pString10 <> EmptyStr then
      begin
        if Length(pAbertura.pString10) = 2 then
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CST.asstring :=  pAbertura.pString10
        else
        DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_ICMS_CSOSN.asstring :=  pAbertura.pString10 ;
      end;
      PreencherTipoProduto(pAbertura, Acao);

      // Comitar Produto Tributo para gravar no banco
      if (DMProduto.fdqryTB_PRODUTO_TRIBUTO.State in [dsEdit, dsInsert]) then
        DMProduto.fdqryTB_PRODUTO_TRIBUTO.Post;

    end;

    DMProduto.fdqryTB_PRODUTO_TRIBUTO.Edit;

  end;
  if (Acao = 'A') then
  begin
    // Copiar Query Tributos para Auditar
    QryTributosAnterior := TFDQuery.Create(nil);
    QryTributosAnterior.Connection := DMBase.fdconBase;
    QryTributosAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryTributosAnterior.Close;
    QryTributosAnterior.SQL.Clear;
    QryTributosAnterior.SQL.Text := DMProduto.fdqryTB_PRODUTO_TRIBUTO.SQL.Text;
    QryTributosAnterior.ParamByName('prdt_empresa').AsInteger := pEmpresa;
    QryTributosAnterior.ParamByName('prdt_produto').AsInteger := pAbertura.pInteger01;
    QryTributosAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryTributo(pAbertura.pInteger01, pEmpresa);
  end;
end;

class function TProdutoTributo.RetornarDadosProdutoTributo(
  pProdutoId: integer): TProdutoTributo;
var
  Query: TFDQuery;
  vProdutoTributo: TProdutoTributo;
begin
  vProdutoTributo := TProdutoTributo.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                   ');
    Query.SQL.Add('    tb_produto_tributo.prdt_produto,                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_tipo_produto,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_regra_tributaria,            ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_cst,                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_aliq,                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_aliq,                   ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_bc,                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_mva,                    ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_icms_mod_bc, 3) as prdt_icms_mod_bc, ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_icms_st_mod_bc, 4) as prdt_icms_st_mod_bc, ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_st_aliq,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_st_aliq,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_st_red_bc,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_red_bc,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_ipi_cst,                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_ipi_aliq,                    ');
    Query.SQL.Add('    tb_produto_tributo.prdt_ipi_cst_ent,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_ipi_aliq_ent,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_ipi_enq,                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_cst_sai,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_nat,                     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_aliq_sai,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_cst_ent,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_pis_aliq_ent,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_cst_sai,             ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_aliq_sai,            ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_cst_ent,             ');
    Query.SQL.Add('    tb_produto_tributo.prdt_confins_aliq_ent,            ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_origem,                 ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_csosn,                  ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_aliq_cred,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_grupo_trib,                  ');
    Query.SQL.Add('    tb_produto_tributo.prdt_tributacao_ecf,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_cest,                        ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_st_aliq_ret,             ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_valor_ret,              ');
    Query.SQL.Add('    tb_produto_tributo.prdt_st_valor_ret,                ');
    Query.SQL.Add('    tb_produto_tributo.prdt_st_bc_ret,                   ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_st_valor_ret,            ');
    Query.SQL.Add('    tb_produto_tributo.prdt_fcp_st_bc_ret,               ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_cred_presumido_aliq, 0) as prdt_cred_presumido_aliq, ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_mot_deson, 0) as prdt_mot_deson, ');
    Query.SQL.Add('    tb_produto_tributo.prdt_cod_cred_presumido,                   ');
    Query.SQL.Add('    tb_produto_tributo.prdt_cod_benef,                   ');
    Query.SQL.Add('    tb_produto_tributo.prdt_dif_aliq,                    ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_icms_mono, 0) as prdt_icms_mono,             ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_icms_mono_reten, 0) as prdt_icms_mono_reten, ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_icms_red_mono, 0) as prdt_icms_red_mono,     ');
    Query.SQL.Add('    tb_produto_tributo.prdt_icms_mot_red_mono,                                    ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_icms_mono_ret, 0) as prdt_icms_mono_ret,     ');
    Query.SQL.Add('    coalesce(tb_produto_tributo.prdt_mono_dif_aliq, 0) as prdt_mono_dif_aliq      ');
    Query.SQL.Add('from tb_produto_tributo                                  ');
    Query.SQL.Add('where                                                    ');
    Query.SQL.Add('      (tb_produto_tributo.prdt_empresa = :prdt_empresa)  ');
    Query.SQL.Add('   and                                                   ');
    Query.SQL.Add('      (tb_produto_tributo.prdt_produto = :prdt_produto)  ');

    Query.ParamByName('prdt_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('prdt_produto').AsInteger := pProdutoId;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vProdutoTributo.PrdtProduto := Query.FieldByName('prdt_produto').AsInteger;
      vProdutoTributo.PrdtTipoProduto := Query.FieldByName('prdt_tipo_produto').AsString;
      vProdutoTributo.PrdtRegraTributaria := Query.FieldByName('prdt_regra_tributaria').AsInteger;
      vProdutoTributo.PrdtIcmsCst := Query.FieldByName('prdt_icms_cst').AsString;
      vProdutoTributo.PrdtIcmsAliq := Query.FieldByName('prdt_icms_aliq').AsCurrency;
      vProdutoTributo.PrdtIcmsBCValor := Query.FieldByName('prdt_icms_bc').AsCurrency;
      vProdutoTributo.PrdtFCPAliq := Query.FieldByName('prdt_fcp_aliq').AsCurrency;
      vProdutoTributo.PrdtIcmsModBC := Query.FieldByName('prdt_icms_mod_bc').AsInteger;
      vProdutoTributo.PrdtIcmsStModBC := Query.FieldByName('prdt_icms_st_mod_bc').AsInteger;
      vProdutoTributo.PrdtIcmsStAliq := Query.FieldByName('prdt_icms_st_aliq').AsCurrency;
      vProdutoTributo.PrdtFCPSTAliq := Query.FieldByName('prdt_fcp_st_aliq').AsCurrency;
      vProdutoTributo.PrdtIcmsStRedBC := Query.FieldByName('prdt_icms_st_red_bc').AsCurrency;
      vProdutoTributo.PrdtIcmsRedBC := Query.FieldByName('prdt_icms_red_bc').AsCurrency;
      vProdutoTributo.PrdtIcmsMVA := Query.FieldByName('prdt_icms_mva').AsCurrency;
      vProdutoTributo.PrdtIpiCst := Query.FieldByName('prdt_ipi_cst').AsString;
      vProdutoTributo.PrdtIpiAliq := Query.FieldByName('prdt_ipi_aliq').AsCurrency;
      vProdutoTributo.PrdtIpiEnq := Query.FieldByName('prdt_ipi_enq').AsString;
      vProdutoTributo.PrdtIpiCstEnt := Query.FieldByName('prdt_ipi_cst_ent').AsString;
      vProdutoTributo.PrdtIpiAliqEnt := Query.FieldByName('prdt_ipi_aliq_ent').AsCurrency;
      vProdutoTributo.PrdtPisCst := Query.FieldByName('prdt_pis_cst_sai').AsString;
      vProdutoTributo.PrdtPisNat := Query.FieldByName('prdt_pis_nat').AsString;
      vProdutoTributo.PrdtPisCstEntrada := Query.FieldByName('prdt_pis_cst_ent').AsString;
      vProdutoTributo.PrdtPisAliqSai := Query.FieldByName('prdt_pis_aliq_sai').AsCurrency;
      vProdutoTributo.PrdtPisAliqEnt := Query.FieldByName('prdt_pis_aliq_ent').AsCurrency;
      vProdutoTributo.PrdtConfinsCst := Query.FieldByName('prdt_pis_cst_sai').AsString;
      vProdutoTributo.PrdtConfinsAliqSai := Query.FieldByName('prdt_confins_aliq_sai').AsCurrency;
      vProdutoTributo.PrdtConfinsAliqEnt := Query.FieldByName('prdt_confins_aliq_ent').AsCurrency;
      vProdutoTributo.PrdtFCPAliq := Query.FieldByName('prdt_fcp_aliq').AsCurrency;
      vProdutoTributo.PrdtFCPSTAliq := Query.FieldByName('prdt_fcp_st_aliq').AsCurrency;
      vProdutoTributo.PrdtIcmsAliqCred := Query.FieldByName('prdt_icms_aliq_cred').AsCurrency;
      vProdutoTributo.PrdtIcmsOrigem := Query.FieldByName('prdt_icms_origem').AsString;
      vProdutoTributo.PrdtIcmsCsosn := Query.FieldByName('prdt_icms_csosn').AsString;
      vProdutoTributo.PrdtIcmsAliqCred := Query.FieldByName('prdt_icms_aliq_cred').AsCurrency;
      if (Query.FieldByName('prdt_icms_aliq').AsCurrency > 0) then
        vProdutoTributo.PrdtTributacaoECF := Query.FieldByName('prdt_icms_aliq').AsString
      else
        vProdutoTributo.PrdtTributacaoECF := Query.FieldByName('prdt_tributacao_ecf').AsString;
      vProdutoTributo.PrdtGrupoTrib := Query.FieldByName('prdt_grupo_trib').AsInteger;
      vProdutoTributo.PrdtCest := Query.FieldByName('prdt_cest').AsString;
      vProdutoTributo.PrdtMotDeson := Query.FieldByName('prdt_mot_deson').AsInteger;
      vProdutoTributo.PrdtCodBenef := Query.FieldByName('prdt_cod_benef').AsString;
      vProdutoTributo.PrdtDifAliq := Query.FieldByName('prdt_dif_aliq').AsCurrency;
      vProdutoTributo.PrdtCodCredPresumido := Query.FieldByName('prdt_cod_cred_presumido').AsString;
      vProdutoTributo.PrdtCredPresumidoAliq := Query.FieldByName('prdt_cred_presumido_aliq').AsCurrency;

      vProdutoTributo.PrdtFCPSTBCRet := Query.FieldByName('prdt_fcp_st_bc_ret').AsCurrency;
      vProdutoTributo.PrdtFCPSTValorRet := Query.FieldByName('prdt_fcp_st_valor_ret').AsCurrency;
      vProdutoTributo.PrdtFCPSTAliqRet := Query.FieldByName('prdt_fcp_st_aliq_ret').AsCurrency;
      vProdutoTributo.PrdtICMSValorRet := Query.FieldByName('prdt_icms_valor_ret').AsCurrency;
      vProdutoTributo.PrdtSTBCRet := Query.FieldByName('prdt_st_bc_ret').AsCurrency;
      vProdutoTributo.PrdtSTValorRet := Query.FieldByName('prdt_st_valor_ret').AsCurrency;

      vProdutoTributo.PrdtIcmsMono                := Query.FieldByName('prdt_icms_mono').AsCurrency;
      vProdutoTributo.PrdtICMSMonoReten           := Query.FieldByName('prdt_icms_mono_reten').AsCurrency;
      vProdutoTributo.PrdtICMSRedMono             := Query.FieldByName('prdt_icms_red_mono').AsCurrency;
      vProdutoTributo.PrdtICMSMotRedMono          := Query.FieldByName('prdt_icms_mot_red_mono').AsString;
      vProdutoTributo.PrdtIcmsMonoRet             := Query.FieldByName('prdt_icms_mono_ret').AsCurrency;
      vProdutoTributo.PrdtFCPSTAliq               := Query.FieldByName('prdt_mono_dif_aliq').AsCurrency;
    end
    else
    begin
      vProdutoTributo.PrdtProduto := 0;
      vProdutoTributo.PrdtIcmsCst := '';
      vProdutoTributo.PrdtIcmsCsosn := '';
    end;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vProdutoTributo;
end;

class function TProdutoTributo.RetornarDescricaoTipoProduto(valor: String): String;
var
  vDescricao: String;
begin
  if (valor = '00') then
    vDescricao := '00-MERCADORIA PARA REVENDA'
  else if (valor = '01') then
    vDescricao := '01-MATÉRIA-PRIMA'
  else if (valor = '02') then
    vDescricao := '02-EMBALAGEM'
  else if (valor = '03') then
    vDescricao := '03-PRODUTO EM PROCESSO'
  else if (valor = '04') then
    vDescricao := '04-PRODUTO ACABADO'
  else if (valor = '05') then
    vDescricao := '05-SUBPRODUTO'
  else if (valor = '06') then
    vDescricao := '06-PRODUTO INTERMEDIÁRIO'
  else if (valor = '07') then
    vDescricao := '07-MATERIAL DE USO E CONSUMO'
  else if (valor = '08') then
    vDescricao := '08-ATIVO IMOBILIZADO'
  else if (valor = '09') then
    vDescricao := '09-SERVIÇOS'
  else if (valor = '10') then
    vDescricao := '10-OUTROS INSUMOS'
  else if (valor = '99') then
    vDescricao := '99-OUTRAS';

  Result := vDescricao;
end;


class function TProdutoTributo.TrocarEmpresaTributacao(pAberturaProduto: TParametro; pAcao: String): Boolean;
var
  vEmpresa: Integer;
begin
  Result := False;
  try
    vEmpresa := DMProduto.fdqryTB_PRODUTO_TRIBUTOPRDT_EMPRESA.Asinteger;
    FrmPesquisar := TFrmPesquisar.Create(nil, DMProduto.fdqryPESQUISA_EMPRESA, 600, 500);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Empresa';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        if (vEmpresa = DMProduto.fdqryPESQUISA_EMPRESAEMP_ID.Asinteger) then
          exit;

        Self.FinalizarCadastro('CON', pAcao);
        Self.IniciarCadastro(pAcao, pAberturaProduto, DMProduto.fdqryPESQUISA_EMPRESAEMP_ID.Asinteger);
        Result := True;
      end;
    finally
      FreeAndNil(FrmPesquisar);
      DMProduto.fdqryPESQUISA_EMPRESA.Close;
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

class procedure TProdutoTributo.AtualizarGrupoTributacaoProdutos(
  pRegistros: TCxGridDBTableView);
var
  vProduto: TProduto;
  I, vProd, VGrupoTrib: integer;
begin
  ConstruiSplash('Atualizando Grupos Tributação', 'V', True);
  FrmSplash.pbProgresso.Position := 1;
  FrmSplash.pbProgresso.Properties.Min := 1;
  FrmSplash.pbProgresso.Properties.Max := pRegistros.Controller.SelectedRecordCount;
  try
    for I := 0 to pRegistros.Controller.SelectedRecordCount - 1 do
    begin
      FrmSplash.pbProgresso.Position := I + 1;
      FrmSplash.pbProgresso.Refresh;
      if (I mod 10 = 0) then
        Application.ProcessMessages;

      vProd := integer(pRegistros.DataController.Values[pRegistros.Controller.SelectedRecords[I].RecordIndex,
        pRegistros.GetColumnByFieldName('PRD_ID').Index]);

      vProduto := uClassProduto.RetornarDadosProduto(vProd);

      if (vProduto.Prdid > 0) and (vProduto.PrdNCM <> '') then
      begin
         VGrupoTrib := UClassGrupoTributacao.RetornarGrupoTribNCM(vProduto.PrdNCM);
         if VGrupoTrib > 0 then
           begin
             vProduto.PrdProdTributo.PrdtGrupoTrib := VGrupoTrib;
             UClassProduto.AtualizarGrupoTributacao(vProduto, DmProduto.fdtrnsProduto);
           end;
      end;

    end;
  finally
    FreeAndNil(vProduto);
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
    DestruirSplash();
  end;
end;

class procedure TProdutoTributo.AtualizarQuery(pQuery: TFDQuery; pCampoID: String; pID: Integer; pTransacao: TFDTransaction; pCampoEmpresa: String = '';
  pEmp: Integer = 0);
var
  NovaQuery: TFDQuery;
  I, j: Integer;
  vCampo: TField;
begin
  NovaQuery := TFDQuery.Create(nil);
  try
    NovaQuery.FieldOptions.AutoCreateMode := acCombineAlways;
    NovaQuery.Connection := DMBase.fdconBase;
    NovaQuery.Transaction := pTransacao;
    NovaQuery.Close;
    NovaQuery.SQL.Clear;
    NovaQuery.SQL.Text := TGlobal.GetInstance.RetornarCorpoSql(pQuery);
    NovaQuery.SQL.Add(' where (PRDT_PRODUTO = :PRDT_PRODUTO) ');
    NovaQuery.SQL.Add(' and (PRDT_EMPRESA = :PRDT_EMPRESA)   ');
    NovaQuery.ParamByName('PRDT_PRODUTO').asInteger := pQuery.FieldByName('PRDT_PRODUTO').AsINteger;
    NovaQuery.ParamByName('PRDT_EMPRESA').asInteger := pID;
    NovaQuery.Open;
    If NovaQuery.RecordCount = 0 then
    exit;

    NovaQuery.Edit;

    for I := 0 to NovaQuery.Fields.Count - 1 do
    begin
      vCampo := pQuery.FindField(NovaQuery.Fields[I].FieldName);
      if (vCampo <> Nil) then
      begin
        // Qdo campo for unico ou não quiser copiá-lo colocar tag do field com valor 1
        if not(NovaQuery.Fields[I].FieldName = pCampoID) and not(NovaQuery.Fields[I].FieldName = pCampoEmpresa)
           and not(NovaQuery.Fields[I].ReadOnly)
           and (vCampo.Tag <> 1 )
           and not (RightStr(NovaQuery.Fields[I].FieldName, 5) = '_GUID') // lucas para nao enviar o guiid dos registros
  //         and (Copy(NovaQuery.Fields[I].FieldName, 1, 5) <> 'CAMPO') // comentado diego 14/10/2023 para duplicar os campos extras
           then
           NovaQuery.Fields[I].Value := vCampo.Value;
      end;
    end;
    NovaQuery.Post;
  finally
    FreeAndNil(NovaQuery);
  end;
end;





end.
