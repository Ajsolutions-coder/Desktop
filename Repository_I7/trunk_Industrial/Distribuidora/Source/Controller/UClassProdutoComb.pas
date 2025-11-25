unit UClassProdutoComb;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, SysUtils;

type
  TProdutoComb = class
  protected
    FPrdcProduto: integer;
    FPrdcANP: integer;
    FPrdcDescANP: String;
    FPrdcPGLP: Currency;
    FPrdcPGNn: Currency;
    FPrdcPGNi: Currency;
    FPrdcCFOP: String;
    FPrdcUNTrib: String;
    FPrdcQtdeTrib: Double;
    FPrdcPercBiodisel: Double;
    FPrdcCFOPInter: String;
    FPrdcCFOPEnt: String;
    FPrdcCFOPInterEnt: String;

  Published
    property PrdcProduto: integer read FPrdcProduto write FPrdcProduto;
    property PrdcANP: integer read FPrdcANP write FPrdcANP;
    property PrdcDescANP: String read FPrdcDescANP write FPrdcDescANP;
    property PrdcPGLP: Currency read FPrdcPGLP write FPrdcPGLP;
    property PrdcPGNn: Currency read FPrdcPGNn write FPrdcPGNn;
    property PrdcPGNi: Currency read FPrdcPGNi write FPrdcPGNi;
    property PrdcCFOP: String read FPrdcCFOP write FPrdcCFOP;
    property PrdcUNTrib: String read FPrdcUNTrib write FPrdcUNTrib;
    property PrdcQtdeTrib: Double read FPrdcQtdeTrib write FPrdcQtdeTrib;
    property PrdcPercBiodisel: Double read FPrdcPercBiodisel write FPrdcPercBiodisel;
    property PrdcCFOPInter: String read FPrdcCFOPInter write FPrdcCFOPInter;
    property PrdcCFOPEnt: String read FPrdcCFOPEnt write FPrdcCFOPEnt;
    property PrdcCFOPInterEnt: String read FPrdcCFOPInterEnt write FPrdcCFOPInterEnt;

    class function RetonarProdutoCombustivel(pProduto: integer): TProdutoComb;
    class procedure AbrirQueryCombustivel(pAbertura: TParametro);
    class procedure IncluirProdutoCombustivel(pAbertura: TParametro);
    class procedure ExcluirProdutoCombustivel(pProduto: integer);
    class procedure AbrirQueryCombOrigem(pProduto: Integer);
    class procedure IncluirCombustivelOrigem(pProduto, pOrigem: Integer; pUF: String; pPercOrigem: Currency);
    class procedure IncluirProdutoCombOrigem(pProduto, pCodUF, pOrigem: Integer; pPercOrigem: Currency);
    class procedure ExcluirProdutoCombOrigem(pProduto: integer; pCodUF: Integer = 0);
  end;


implementation

uses UDMBase, UDMProdutoComb, UDMProduto, UClassEstado;

{ TProdutoComb }

class procedure TProdutoComb.AbrirQueryCombOrigem(pProduto: Integer);
begin
  DMProdutoComb.fdqryLISTA_PRODUTO_COMB_ORIGEM.Close;
  DMProdutoComb.fdqryLISTA_PRODUTO_COMB_ORIGEM.ParamByName('pcbo_produto').AsInteger := pProduto;
  DMProdutoComb.fdqryLISTA_PRODUTO_COMB_ORIGEM.Open;
end;

class procedure TProdutoComb.AbrirQueryCombustivel(pAbertura: TParametro);
begin
  DMProdutoComb.fdqryTB_PRODUTO_COMB.Close;
  DMProdutoComb.fdqryTB_PRODUTO_COMB.ParamByName('prdc_produto').AsInteger := pAbertura.pInteger01;
  DMProdutoComb.fdqryTB_PRODUTO_COMB.Open;

  TProdutoComb.AbrirQueryCombOrigem(DMProdutoComb.fdqryTB_PRODUTO_COMBPRDC_PRODUTO.Asinteger);
end;

class procedure TProdutoComb.ExcluirProdutoCombOrigem(pProduto: integer; pCodUF: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_COMB_ORIGEM     ');
    Query.SQL.Add(' where  (PCBO_PRODUTO = :PCBO_PRODUTO)  ');
    if (pCodUF > 0) then
      Query.SQL.Add(' and (PCBO_COD_UF = :PCBO_COD_UF)  ');

    Query.ParamByName('PRDC_PRODUTO').AsInteger := pProduto;
    if (pCodUF > 0) then
      Query.ParamByName('PCBO_COD_UF').AsInteger := pCodUF;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoComb.ExcluirProdutoCombustivel(pProduto: integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_COMB           ');
    Query.SQL.Add(' where  (PRDC_PRODUTO = :PRDC_PRODUTO)  ');

    Query.ParamByName('PRDC_PRODUTO').AsInteger := pProduto;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoComb.IncluirCombustivelOrigem(pProduto,
  pOrigem: Integer; pUF: String; pPercOrigem: Currency);
var
  Query: TFDQuery;
  vEstado: TEstado;
begin
  vEstado := UclassEstado.RetornaDadosEstado(0, pUF);
  try
    TProdutoComb.IncluirProdutoCombOrigem(pProduto, vEstado.EstId, pOrigem, pPercOrigem);
  finally
    FreeAndNil(vEstado);
  end;
end;

class procedure TProdutoComb.IncluirProdutoCombOrigem(pProduto, pCodUF, pOrigem: Integer; pPercOrigem: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add('  update or insert into TB_PRODUTO_COMB_ORIGEM (PCBO_PRODUTO,       ');
    Query.SQL.Add('                                                PCBO_COD_UF,        ');
    Query.SQL.Add('                                                PCBO_ORIGEM,        ');
    Query.SQL.Add('                                                PCBO_PERC_ORIGEM)   ');
    Query.SQL.Add('                                       values (:PCBO_PRODUTO,       ');
    Query.SQL.Add('                                               :PCBO_COD_UF,        ');
    Query.SQL.Add('                                               :PCBO_ORIGEM,        ');
    Query.SQL.Add('                                               :PCBO_PERC_ORIGEM)   ');
    Query.SQL.Add('  matching (PCBO_PRODUTO, PCBO_COD_UF)                              ');

    Query.ParamByName('PCBO_PRODUTO').AsInteger := pProduto;
    Query.ParamByName('PCBO_COD_UF').AsInteger := pCodUF;
    Query.ParamByName('PCBO_ORIGEM').AsInteger := pOrigem;
    Query.ParamByName('PCBO_PERC_ORIGEM').AsFloat := pPercOrigem;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoComb.IncluirProdutoCombustivel(pAbertura: TParametro);
begin
  DMProdutoComb.fdqryTB_PRODUTO_COMB.Close;

  // 1 - Abrir o dataset
  AbrirQueryCombustivel(pAbertura);

  // 2 - Incluir o novo registro
  DMProdutoComb.fdqryTB_PRODUTO_COMB.Insert;

  // 3 - Buscar o ultimo sequencial
  DMProdutoComb.fdqryTB_PRODUTO_COMBPRDC_EMPRESA.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_EMPRESA.AsInteger;
  DMProdutoComb.fdqryTB_PRODUTO_COMBPRDC_PRODUTO.AsInteger := pAbertura.pInteger01;
  DMProdutoComb.fdqryTB_PRODUTO_COMBPRDC_PGLP.AsCurrency := 0;
  DMProdutoComb.fdqryTB_PRODUTO_COMBPRDC_PGNN.AsCurrency := 0;
  DMProdutoComb.fdqryTB_PRODUTO_COMBPRDC_PGNI.AsCurrency := 0;
  DMProdutoComb.fdqryTB_PRODUTO_COMBPRDC_PESO_LIQ.AsCurrency := 0;
end;

class function TProdutoComb.RetonarProdutoCombustivel(
  pProduto: integer): TProdutoComb;
var
  Query: TFDQuery;
  vProdutoComb: TProdutoComb;
begin
  vProdutoComb := TProdutoComb.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                           ');
    Query.SQL.Add('     tb_produto_comb.prdc_produto,                                ');
    Query.SQL.Add('     tb_produto_comb.prdc_empresa,                                ');
    Query.SQL.Add('     tb_produto_comb.prdc_anp,                                    ');
    Query.SQL.Add('     tb_produto_comb.prdc_desc_anp,                               ');
    Query.SQL.Add('     tb_produto_comb.prdc_pglp,                                   ');
    Query.SQL.Add('     tb_produto_comb.prdc_pgnn,                                   ');
    Query.SQL.Add('     tb_produto_comb.prdc_pgni,                                   ');
    Query.SQL.Add('     tb_produto_comb.prdc_cfop,                                   ');
    Query.SQL.Add('     tb_produto_comb.prdc_cfop_inter,                             ');
    Query.SQL.Add('     tb_produto_comb.prdc_cfop_ent,                               ');
    Query.SQL.Add('     tb_produto_comb.prdc_cfop_inter_ent,                         ');
    Query.SQL.Add('     tb_produto_comb.prdc_un_trib,                                ');
    Query.SQL.Add('     tb_produto_comb.prdc_perc_biodisel,                          ');
    Query.SQL.Add('     tb_produto_comb.prdc_qtde_trib                                ');
    Query.SQL.Add(' from tb_produto_comb                                             ');
    Query.SQL.Add(' where                                                            ');
    Query.SQL.Add('    (                                                             ');
    Query.SQL.Add('       (tb_produto_comb.prdc_produto = :prdc_produto)             ');
    Query.SQL.Add('    )                                                             ');

    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.Open();
    if (Query.RecordCount > 0) then
    begin
      vProdutoComb.PrdcProduto := Query.FieldByName('prdc_produto').AsInteger;
      vProdutoComb.PrdcANP := Query.FieldByName('prdc_anp').AsInteger;
      vProdutoComb.PrdcDescANP := Query.FieldByName('prdc_desc_anp').AsString;
      vProdutoComb.PrdcPGLP := Query.FieldByName('prdc_pglp').AsCurrency;
      vProdutoComb.PrdcPGNn := Query.FieldByName('prdc_pgnn').AsCurrency;
      vProdutoComb.PrdcPGNi := Query.FieldByName('prdc_pgni').AsCurrency;
      vProdutoComb.PrdcCFOP := Query.FieldByName('prdc_cfop').AsString;
      vProdutoComb.PrdcCFOPInter := Query.FieldByName('prdc_cfop_inter').AsString;
      vProdutoComb.PrdcCFOPEnt := Query.FieldByName('prdc_cfop_ent').AsString;
      vProdutoComb.PrdcCFOPInterEnt := Query.FieldByName('prdc_cfop_inter_ent').AsString;
      vProdutoComb.PrdcUNTrib := Query.FieldByName('prdc_un_trib').AsString;
      vProdutoComb.PrdcPercBiodisel := Query.FieldByName('prdc_perc_biodisel').AsFloat;
      vProdutoComb.PrdcQtdeTrib := Query.FieldByName('prdc_qtde_trib').AsFloat;
    end
    else
    begin
      vProdutoComb.PrdcProduto := 0;
      vProdutoComb.PrdcANP := 0;
    end;

    Result := vProdutoComb;
  finally
    Query.Close;
    FreeAndNil(Query);
  end;
end;

end.
