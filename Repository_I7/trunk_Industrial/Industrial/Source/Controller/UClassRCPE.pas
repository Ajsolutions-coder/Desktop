unit UClassRCPE;

interface

uses UDmRCPE, SysUtils, Forms, ACBrSintegra, UClassGlobal, System.DateUtils, db, FireDAC.Comp.Client,
  UDMBase, StrUtils, Classes, Dialogs, UClassProduto, Vcl.Controls;

type
  TRCPEProdutos = class
    FRcpepEmpresa    : Integer;
    FRcpepRcpe       : Integer;
    FRcpepProduto    : Integer;
    FRcpepTotalEnt   : Currency;
    FRcpepTotalSaida : Currency;
    FRcpepNcm        : String;
    FRcpepUn         : String;
    FRcpepEstoqueAnt : Currency;
    FRcpepEstoque    : Currency;
    FRcpepValorUN    : Currency;

    Published
      property RcpepRcpe       : Integer  read FRcpepRcpe        write FRcpepRcpe;
      property RcpepProduto    : Integer  read FRcpepProduto     write FRcpepProduto;
      property RcpepTotalEnt   : Currency read FRcpepTotalEnt    write FRcpepTotalEnt;
      property RcpepTotalSaida : Currency read FRcpepTotalSaida  write FRcpepTotalSaida;
      property RcpepNcm        : String   read FRcpepNcm         write FRcpepNcm;
      property RcpepUn         : String   read FRcpepUn          write FRcpepUn;
      property RcpepEstoqueAnt : Currency read FRcpepEstoqueAnt  write FRcpepEstoqueAnt;
      property RcpepEstoque    : Currency read FRcpepEstoque  write FRcpepEstoque;
      property RcpepValorUN    : Currency read FRcpepValorUN  write FRcpepValorUN;
  end;

  TRCPEMovimentos = class
    FRcpemEmpresa   : Integer;
    FRcpemRcpe      : Integer;
    FRcpemProduto   : Integer;
    FRcpemEsp       : string;
    FRcpemSerie     : string;
    FRcpemNumero    : Integer;
    FRcpemData      : TDate;
    FRcpemCfop      : string;
    FRcpemSaidaEnt  : string;
    FRcpemCod       : Integer;
    FRcpemQtde      : Currency;
    FRcpemValor     : Currency;
    FRcpemValorIpi  : Currency;
    FRcpemValorUN   : Currency;
    FRcpemEstoque   : Currency;
    property RcpemRcpe      : Integer  read FRcpemRcpe             write FRcpemRcpe     ;
    property RcpemProduto   : Integer  read FRcpemProduto          write FRcpemProduto  ;
    property RcpemEsp       : string   read FRcpemEsp              write FRcpemEsp      ;
    property RcpemSerie     : string   read FRcpemSerie            write FRcpemSerie    ;
    property RcpemNumero    : Integer  read FRcpemNumero           write FRcpemNumero   ;
    property RcpemData      : TDate    read FRcpemData             write FRcpemData     ;
    property RcpemCfop      : string   read FRcpemCfop             write FRcpemCfop     ;
    property RcpemSaidaEnt  : string   read FRcpemSaidaEnt         write FRcpemSaidaEnt ;
    property RcpemCod       : Integer  read FRcpemCod              write FRcpemCod      ;
    property RcpemQtde      : Currency read FRcpemQtde             write FRcpemQtde     ;
    property RcpemValor     : Currency read FRcpemValor            write FRcpemValor    ;
    property RcpemValorIpi  : Currency read FRcpemValorIpi         write FRcpemValorIpi ;
    property RcpemValorUN   : Currency read FRcpemValorUN          write FRcpemValorUN  ;
    property RcpemEstoque   : Currency read FRcpemEstoque          write FRcpemEstoque  ;
  end;


procedure AbrirQueryLista;
procedure FecharQueryLista;
procedure AbrirQuery(pAbertura: TParametro);
procedure FecharQuery;
procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
procedure FinalizarCadastro(Botao, Acao: string);

// Produtos
procedure AbrirListaRCPEProdutos(pAbertura: TParametro);
procedure AbrirListaProdutos(pRCPE: Integer);
procedure ExcluirRCPEProduto(pFCI: integer; pProduto: Integer = 0);
procedure IncluirRCPEProduto(pRCPEProduto: TRCPEProdutos);

// Movimentos Produtos
procedure AbrirListaRCPEMovimentos(pAbertura: TParametro);
procedure AbrirListaMovProdutos(pProduto: integer; pDtInicial, pDtFinal: TDate);
procedure FiltrarQueryMovimentos(pProduto: Integer);
procedure ExcluirRCPEMovimentos(pRCPE: integer; pProduto: Integer = 0);
function SequencialRCPEMov(pRCPEMov, pProduto: Integer): Integer;
procedure IncluirRCPEMovimento(pRCPEMov: TRCPEMovimentos);
procedure AbrirRCPEMovimentosPeriodo(pDtInicial, pDtFinal: TDate; pRCPE: Integer = 0; pProduto: Integer = 0);

procedure CarregarMovimentosRCPE(pProduto: Integer; pEstoqueAnt: Currency = 0);
function RetornarMaiorValorVendaProduto(pProduto: Integer; pDtInicial, pDtFinal: TDate): Currency;
procedure CarregarProdutosRCPE();
procedure CalcularValorMovimento();
procedure RecalcularValorProdutoRCPE();
procedure CalcularValorRCPE();

procedure RecalcularEstoqueProduto();
procedure AtualizarEstoqueCustoProdutos();
procedure IncluirMovManual;
procedure ImprimirRCPE();
procedure ImprimirTodosRCPE();
procedure ImprimirRCPEPeriodo(pDtInicial, pDtFinal: TDate; pPagina, pProduto: integer; pPeriodo: string);
procedure ImprimirRCPEGrupo(pDtInicial, pDtFinal: TDate; pGrupo: integer);

procedure ReindexarMovimentosRCPE(pRCPE: Integer);

var
  vEstoqueProduto: Currency;
  vTotalProdEntrada, vTotalProdSaida, vValorUn: Currency;
  vHint: THintWindow;
implementation

procedure AbrirQueryLista;
begin
  DMRCPE.fdqryLISTA_RCPE.Close;
  DMRCPE.fdqryLISTA_RCPE.ParamByName('rcpe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRCPE.fdqryLISTA_RCPE.Open();
end;

procedure FecharQueryLista;
begin
  DMRCPE.fdqryLISTA_RCPE.Close;
end;

procedure AbrirQuery(pAbertura: TParametro);
begin
  UClassRCPE.AbrirListaRCPEMovimentos(pAbertura);
  UClassRCPE.AbrirListaRCPEProdutos(pAbertura);
  //Abrir Query
  DMRCPE.fdqryTB_RCPE.Close;
  DMRCPE.fdqryTB_RCPE.ParamByName('rcpe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRCPE.fdqryTB_RCPE.ParamByName('rcpe_id').AsInteger := pAbertura.pInteger01;
  DMRCPE.fdqryTB_RCPE.Open;
end;

procedure FecharQuery;
begin
  DMRCPE.fdqryLISTA_RCPE_PRODUTO.Close;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Close;
  DMRCPE.fdqryTB_RCPE.Close;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMRCPE.fdtrnsRCPE.StartTransaction;
  DMRCPE.fdqryTB_RCPE.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    pAbertura.pInteger01 := 0;
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMRCPE.fdqryTB_RCPE.Insert;

    // 3 - Buscar o ultimo sequencial
    DMRCPE.fdqryTB_RCPERCPE_EMPRESA.AsInteger     := TGlobal.GetInstance.EmpId;
    DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger          := TGlobal.GetInstance.proximoID('TB_RCPE');
    pAbertura.pInteger01 := DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger;
    DMRCPE.fdqryTB_RCPERCPE_DT_EMISSAO.AsDateTime := getDate;
    DMRCPE.fdqryTB_RCPERCPE_DT_LANCAMENTO.AsDateTime := getNow;
    DMRCPE.fdqryTB_RCPERCPE_USUARIO.AsInteger     := TGlobal.GetInstance.UsuId;
    DMRCPE.fdqryTB_RCPERCPE_STATUS.AsString       := 'A';

    DMRCPE.fdqryTB_RCPE.Post;
    AbrirQuery(pAbertura);
    DMRCPE.fdqryTB_RCPE.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMRCPE.fdqryTB_RCPE.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') or (Acao = 'C') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

procedure FinalizarCadastro(Botao, Acao: string);
begin
  if (Botao = 'CON') then
  begin
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') then
    begin
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        vHint := TGlobal.GetInstance.MensagemAviso('Calculando RCPE', 0);
        try
          UClassRCPE.CalcularValorRCPE();
        finally
          FreeAndNil(vHint);
        end;
        if (DMRCPE.fdqryTB_RCPERCPE_STATUS.AsString = 'F') then
        begin
          vHint := TGlobal.GetInstance.MensagemAviso('Gravando estoque dos produtos', 0);
          try
            UClassRCPE.AtualizarEstoqueCustoProdutos();
          finally
            FreeAndNil(vHint);
          end;
        end;
      end;
      
      if (DMRCPE.fdqryTB_RCPE.State in [dsEdit, dsInsert]) then
        DMRCPE.fdqryTB_RCPE.Post;
    end
    else
    if (Acao = 'E') then
    begin
      UClassProduto.ExcluirMovimentacaoEstoqueNF('RCPE',
                                                 DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger,
                                                 0,
                                                 DMRCPE.fdtrnsRCPE);
      UClassProduto.ExcluirProdutoCusto('RCPE', DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger, DMRCPE.fdtrnsRCPE);
      UClassRCPE.ExcluirRCPEProduto(DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger);
      UClassRCPE.ExcluirRCPEMovimentos(DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger);
      DMRCPE.fdqryTB_RCPE.Delete;
    end
    else
    if (Acao = 'C') then
    begin
      UClassProduto.ExcluirMovimentacaoEstoqueNF('RCPE',
                                                 DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger,
                                                 0,
                                                 DMRCPE.fdtrnsRCPE);

      UClassProduto.ExcluirProdutoCusto('RCPE', DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger, DMRCPE.fdtrnsRCPE);
      DMRCPE.fdqryTB_RCPE.Edit;
      DMRCPE.fdqryTB_RCPERCPE_STATUS.AsString := 'C';
      DMRCPE.fdqryTB_RCPE.Post;
    end;
    if (DMRCPE.fdtrnsRCPE.Active) then
      DMRCPE.fdtrnsRCPE.Commit;
  end;
  if (Botao = 'CAN') then
  begin
    if (DMRCPE.fdqryTB_RCPE.State in [dsEdit]) then
      DMRCPE.fdqryTB_RCPE.Cancel;
    if (DMRCPE.fdtrnsRCPE.Active) then
      DMRCPE.fdtrnsRCPE.Rollback;
  end;
  UClassRCPE.FecharQuery;
end;

// Produtos
procedure AbrirListaRCPEProdutos(pAbertura: TParametro);
begin
  DMRCPE.fdqryLISTA_RCPE_PRODUTO.Close;
  DMRCPE.fdqryLISTA_RCPE_PRODUTO.ParamByName('rcpep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRCPE.fdqryLISTA_RCPE_PRODUTO.ParamByName('rcpep_rcpe').AsInteger := pAbertura.pInteger01;
  DMRCPE.fdqryLISTA_RCPE_PRODUTO.Open;
end;

procedure AbrirListaProdutos(pRCPE: Integer);
begin
  DMRCPE.fdqryLISTA_PRODUTO.Close;
  DMRCPE.fdqryLISTA_PRODUTO.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRCPE.fdqryLISTA_PRODUTO.ParamByName('rcpep_rcpe').AsInteger := pRCPE;
  DMRCPE.fdqryLISTA_PRODUTO.Open;
end;

procedure ExcluirRCPEProduto(pFCI: integer; pProduto: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRCPE.fdtrnsRCPE;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_rcpe_produto               ');
    Query.SQL.Add(' where (rcpep_empresa = :rcpep_empresa) and       ');
    Query.SQL.Add('      (rcpep_rcpe = :rcpep_rcpe)  ');
    if (pProduto > 0) then
      Query.SQL.Add(' and (rcpep_produto = :rcpep_produto)  ');

    Query.ParamByName('rcpep_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rcpep_rcpe').AsInteger := pFCI;
    if (pProduto > 0) then
      Query.ParamByName('rcpep_produto').AsInteger := pProduto;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirRCPEProduto(pRCPEProduto: TRCPEProdutos);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRCPE.fdtrnsRCPE;
    Query.SQL.Add('insert into TB_RCPE_PRODUTO (RCPEP_EMPRESA,    ');
    Query.SQL.Add('                             RCPEP_RCPE,       ');
    Query.SQL.Add('                             RCPEP_PRODUTO,    ');
    Query.SQL.Add('                             RCPEP_TOTAL_ENT,  ');
    Query.SQL.Add('                             RCPEP_TOTAL_SAIDA,');
    Query.SQL.Add('                             RCPEP_ESTOQUE,    ');
    Query.SQL.Add('                             RCPEP_ESTOQUE_ANT,');
    Query.SQL.Add('                             RCPEP_VALOR_UN,   ');
    Query.SQL.Add('                             RCPEP_NCM,        ');
    Query.SQL.Add('                             RCPEP_UN)         ');
    Query.SQL.Add('                    values (:RCPEP_EMPRESA,    ');
    Query.SQL.Add('                            :RCPEP_RCPE,       ');
    Query.SQL.Add('                            :RCPEP_PRODUTO,    ');
    Query.SQL.Add('                            :RCPEP_TOTAL_ENT,  ');
    Query.SQL.Add('                            :RCPEP_TOTAL_SAIDA,');
    Query.SQL.Add('                            :RCPEP_ESTOQUE,    ');
    Query.SQL.Add('                            :RCPEP_ESTOQUE_ANT,');
    Query.SQL.Add('                            :RCPEP_VALOR_UN,   ');
    Query.SQL.Add('                            :RCPEP_NCM,        ');
    Query.SQL.Add('                            :RCPEP_UN)         ');
    Query.ParamByName('rcpep_empresa').AsInteger      := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rcpep_rcpe').AsInteger         := pRCPEProduto.FRcpepRcpe;
    Query.ParamByName('rcpep_produto').AsInteger      := pRCPEProduto.FRcpepProduto;
    Query.ParamByName('rcpep_total_ent').AsCurrency   := pRCPEProduto.FRcpepTotalEnt;
    Query.ParamByName('rcpep_total_saida').AsCurrency := pRCPEProduto.FRcpepTotalSaida;
    Query.ParamByName('rcpep_estoque').AsCurrency     := pRCPEProduto.FRcpepEstoque;
    Query.ParamByName('rcpep_estoque_ant').AsCurrency := pRCPEProduto.FRcpepEstoqueAnt;
    Query.ParamByName('rcpep_ncm').AsString           := pRCPEProduto.FRcpepNcm;
    Query.ParamByName('rcpep_un').AsString            := pRCPEProduto.FRcpepUn;
    Query.ParamByName('rcpep_valor_un').AsCurrency    := pRCPEProduto.FRcpepValorUN;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

// Movimentos Produtos
procedure AbrirListaRCPEMovimentos(pAbertura: TParametro);
var
  SqlPadrao: String;
begin
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS);
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Clear;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Add(SqlPadrao);
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Add(' where (tb_rcpe_movimentos.rcpem_empresa = :rcpem_empresa) ');
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Add('   and (tb_rcpe_movimentos.rcpem_rcpe = :rcpem_rcpe)       ');
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Add('   and (tb_rcpe_movimentos.rcpem_saida_ent <> ''I'')       ');
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Add(' order by tb_rcpe_movimentos.rcpem_produto, ');
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Add('       tb_rcpe_movimentos.rcpem_data, ');
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Add('       tb_rcpe_movimentos.rcpem_saida_ent, ');
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.SQL.Add('       tb_rcpe_movimentos.rcpem_seq ');

  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.ParamByName('rcpem_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.ParamByName('rcpem_rcpe').AsInteger := pAbertura.pInteger01;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Open;

  // Filtrar Query Movimentos
  if (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Active) then
    UClassRCPE.FiltrarQueryMovimentos(DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger);
end;

procedure AbrirListaMovProdutos(pProduto: integer; pDtInicial, pDtFinal: TDate);
begin
  DMRCPE.fdqryLISTA_MOV_PRODUTOS.Close;
  DMRCPE.fdqryLISTA_MOV_PRODUTOS.ParamByName('pmnf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMRCPE.fdqryLISTA_MOV_PRODUTOS.ParamByName('pmnf_produto').AsInteger := pProduto;
  DMRCPE.fdqryLISTA_MOV_PRODUTOS.ParamByName('data_inicial').AsDate := pDtInicial;
  DMRCPE.fdqryLISTA_MOV_PRODUTOS.ParamByName('data_final').AsDate := pDtFinal;
  DMRCPE.fdqryLISTA_MOV_PRODUTOS.Open;
end;

procedure FiltrarQueryMovimentos(pProduto: Integer);
begin
  if not(DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Active) then
    exit;

  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Filtered := False;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Filter := 'rcpem_produto = ' + IntToStr(pProduto);
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Filtered := True;
end;

procedure ExcluirRCPEMovimentos(pRCPE: integer; pProduto: Integer = 0);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRCPE.fdtrnsRCPE;
    // Exclui todos os itens
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from tb_rcpe_movimentos               ');
    Query.SQL.Add(' where (rcpem_empresa = :rcpem_empresa) and       ');
    Query.SQL.Add('      (rcpem_rcpe = :rcpem_rcpe)  ');
    if (pProduto > 0) then
      Query.SQL.Add('  and (rcpem_produto = :rcpem_produto)  ');
    Query.ParamByName('rcpem_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rcpem_rcpe').AsInteger := pRCPE;
    if (pProduto > 0) then
      Query.ParamByName('rcpem_produto').AsInteger := pProduto;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function SequencialRCPEMov(pRCPEMov, pProduto: Integer): Integer;
var
  Query: TFDQuery;
  sequencial: Integer;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRCPE.fdtrnsRCPE;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select coalesce(max(tb_rcpe_movimentos.rcpem_seq), 0) + 1 sequencial ');
    Query.SQL.Add('from tb_rcpe_movimentos                                                    ');
    Query.SQL.Add('where                                                                       ');
    Query.SQL.Add('  (tb_rcpe_movimentos.rcpem_empresa = :rcpem_empresa) and                  ');
    Query.SQL.Add('  (tb_rcpe_movimentos.rcpem_rcpe = :rcpem_rcpe) and                        ');
    Query.SQL.Add('  (tb_rcpe_movimentos.rcpem_produto = :rcpem_produto)                      ');
    Query.ParamByName('rcpem_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('rcpem_rcpe').AsInteger := pRCPEMov;
    Query.ParamByName('rcpem_produto').AsInteger := pProduto;
    Query.Open;
    sequencial := Query.FieldByName('sequencial').AsInteger;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := sequencial;
end;

procedure CarregarMovimentosRCPE(pProduto: Integer; pEstoqueAnt: Currency);
var
  vRCPEMov: TRCPEMovimentos;
begin

  UClassRCPE.AbrirListaMovProdutos(pProduto, DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime, DMRCPE.fdqryTB_RCPERCPE_DT_FINAL.AsDateTime);
  try
    if (DMRCPE.fdqryLISTA_MOV_PRODUTOS.RecordCount > 0) then
    begin
      DMRCPE.fdqryLISTA_MOV_PRODUTOS.First;
      while not(DMRCPE.fdqryLISTA_MOV_PRODUTOS.Eof) do
      begin
        // Incluir Movimentos do Produto
        vRCPEMov := TRCPEMovimentos.Create;
        try
          vRCPEMov.RcpemRcpe     := DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger;
          vRCPEMov.RcpemProduto  := pProduto;
          vRCPEMov.RcpemEsp      := IfThen(DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_ORIGEM_MOVIMENTO.AsString = 'ORD.PROD', 'OP', 'NF');
          vRCPEMov.RcpemSerie    := DMRCPE.fdqryLISTA_MOV_PRODUTOSSERIE.AsString;
          vRCPEMov.RcpemNumero   := DMRCPE.fdqryLISTA_MOV_PRODUTOSNUMERO.AsInteger;
          vRCPEMov.RcpemData     := DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_DT_MOVIMENTO.AsDateTime;
          vRCPEMov.RcpemCfop     := DMRCPE.fdqryLISTA_MOV_PRODUTOSCFOP.AsString;
          vRCPEMov.RcpemSaidaEnt := IfThen(DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_TIPO.AsString = 'ENT', 'E', 'S');
          vRCPEMov.RcpemCod      := DMRCPE.fdqryLISTA_MOV_PRODUTOSCOD.AsInteger;
          vRCPEMov.RcpemQtde     := DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE.AsCurrency;

          // Se for ordem produção
          if (DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_ORIGEM_MOVIMENTO.AsString = 'ORD.PROD') then
          begin
            vRCPEMov.RcpemValorUN  := vValorUn;
            if (DMRCPE.fdqryLISTA_MOV_PRODUTOSPRD_TIPO_PRODUTO.AsString = 'P') then
            begin
              vRCPEMov.RcpemValor    := TGlobal.GetInstance.Arredondar(vRCPEMov.RcpemValorUN * DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE.AsCurrency, 2) ;
              vRCPEMov.RcpemValorIpi := 0;
            end
            else
            begin
              vRCPEMov.RcpemValor    := TGlobal.GetInstance.Arredondar(vValorUn * DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE.AsCurrency, 2) ;
              vRCPEMov.RcpemValorIpi := 0;
            end;
          end
          else
          begin
            vRCPEMov.RcpemValor    := DMRCPE.fdqryLISTA_MOV_PRODUTOSVALOR_TOTAL.AsCurrency - DMRCPE.fdqryLISTA_MOV_PRODUTOSVALOR_IPI.AsCurrency;
            vRCPEMov.RcpemValorIpi := DMRCPE.fdqryLISTA_MOV_PRODUTOSVALOR_IPI.AsCurrency;
            vRCPEMov.RcpemValorUN  := vRCPEMov.RcpemValor / vRCPEMov.RcpemQtde;
          end;

          if (DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_TIPO.AsString = 'ENT') then
          begin
            vEstoqueProduto := vEstoqueProduto + DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE.AsCurrency;
            vTotalProdEntrada := vTotalProdEntrada + DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE.AsCurrency;
          end
          else
          begin
            vEstoqueProduto := vEstoqueProduto - DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE.AsCurrency;
            vTotalProdSaida  := vTotalProdSaida + DMRCPE.fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE.AsCurrency;
          end;

          vRCPEMov.RcpemEstoque  := pEstoqueAnt;

          UClassRCPE.IncluirRCPEMovimento(vRCPEMov);
        finally
          FreeAndNil(vRCPEMov);
        end;
        DMRCPE.fdqryLISTA_MOV_PRODUTOS.Next;
      end;
    end
    else
    begin
      if (vEstoqueProduto > 0) then
      begin
        // Incluir Movimentos do Produto
        vRCPEMov := TRCPEMovimentos.Create;
        try
          vRCPEMov.RcpemRcpe     := DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger;
          vRCPEMov.RcpemProduto  := pProduto;
          vRCPEMov.RcpemEsp      := 'OP';
          vRCPEMov.RcpemSerie    := EmptyStr;
          vRCPEMov.RcpemNumero   := 0;
          vRCPEMov.RcpemData     := DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime;
          vRCPEMov.RcpemCfop     := EmptyStr;
          vRCPEMov.RcpemSaidaEnt := 'I';
          vRCPEMov.RcpemCod      := 0;
          vRCPEMov.RcpemQtde     := 0;
          vRCPEMov.RcpemEstoque  := vEstoqueProduto;

          UClassRCPE.IncluirRCPEMovimento(vRCPEMov);
        finally
          FreeAndNil(vRCPEMov);
        end;
      end;
    end;
  finally
    DMRCPE.fdqryLISTA_MOV_PRODUTOS.Close;
  end;
end;

function RetornarMaiorValorVendaProduto(pProduto: Integer; pDtInicial, pDtFinal: TDate): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRCPE.fdtrnsRCPE;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                     ');
    Query.SQL.Add('     first 1 coalesce(tb_nota_fiscal_item.nfi_valor_unitario, 0) as valor   ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                                   ');
    Query.SQL.Add('    inner join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add(' where                                                                            ');
    Query.SQL.Add('    (                                                                             ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                           ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_emitir_receber = ''E'')                                 ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_entrada_saida = ''S'')                                  ');
    Query.SQL.Add('       and                                                                        ');
    Query.SQL.Add('       ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E'')) ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_finalidade = 1)                                         ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_nota_fiscal.nf_dt_emissao between :dt_inicial and :dt_final)           ');
    Query.SQL.Add('    and                                                                           ');
    Query.SQL.Add('       (tb_nota_fiscal_item.nfi_produto = :nfi_produto)                           ');
    Query.SQL.Add('    )                                                                             ');
    Query.SQL.Add(' order by tb_nota_fiscal_item.nfi_valor_unitario desc                             ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('dt_inicial').AsDate     := pDtInicial;
    Query.ParamByName('dt_final').AsDate       := pDtFinal;
    Query.ParamByName('nfi_produto').AsInteger := pProduto;
    Query.Open;
    Result := Query.FieldByName('valor').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure CarregarProdutosRCPE();
var
  vRCPEProduto: TRCPEProdutos;
  vEstoqueAnt, vTotalEntrada, vTotalSaida: Currency;
begin
  vTotalEntrada := 0;
  vTotalSaida := 0;
  UClassRCPE.AbrirListaProdutos(DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger);
  try
    DMRCPE.fdqryLISTA_PRODUTO.First;
    while not(DMRCPE.fdqryLISTA_PRODUTO.Eof) do
    begin
      vEstoqueProduto := 0;
      vTotalProdEntrada := 0;
      vTotalProdSaida := 0;

      if (DMRCPE.fdqryLISTA_PRODUTOPRD_TIPO_PRODUTO.AsString = 'P') then
        vValorUn :=  ((UClassRCPE.RetornarMaiorValorVendaProduto(DMRCPE.fdqryLISTA_PRODUTOPRDT_PRODUTO.AsInteger,
                                                                 DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime,
                                                                 DMRCPE.fdqryTB_RCPERCPE_DT_FINAL.AsDateTime)) * 70 / 100)
      else
        vValorUn := UClassProduto.RetornarCustoMedioNF(DMRCPE.fdqryLISTA_PRODUTOPRDT_PRODUTO.AsInteger,
                                                       DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime);

      // Incluir Movimentos do Produto
      vEstoqueAnt := UClassProduto.RetornarEstoqueProdutoNF(DMRCPE.fdqryLISTA_PRODUTOPRDT_PRODUTO.AsInteger,
                                                            DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime - 1);
      vEstoqueProduto := vEstoqueAnt;

      UClassRCPE.CarregarMovimentosRCPE(DMRCPE.fdqryLISTA_PRODUTOPRDT_PRODUTO.AsInteger);

      // Incluir RCPE Produtos
      vRCPEProduto := TRCPEProdutos.Create;
      try
        vRCPEProduto.RcpepRcpe       := DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger;
        vRCPEProduto.RcpepProduto    := DMRCPE.fdqryLISTA_PRODUTOPRDT_PRODUTO.AsInteger;
        vRCPEProduto.RcpepTotalEnt   := vTotalProdEntrada;
        vRCPEProduto.RcpepTotalSaida := vTotalProdSaida;
        vRCPEProduto.RcpepNcm        := DMRCPE.fdqryLISTA_PRODUTOPRD_NCM.AsString;
        vRCPEProduto.RcpepUn         := DMRCPE.fdqryLISTA_PRODUTOPRD_UN_VENDA.AsString;
        vRCPEProduto.RcpepEstoqueAnt := vEstoqueAnt;
        vRCPEProduto.RcpepEstoque    := vEstoqueProduto;
        vRCPEProduto.RcpepValorUN    := vValorUn;

        UClassRCPE.IncluirRCPEProduto(vRCPEProduto);
      finally
        FreeAndNil(vRCPEProduto);
      end;
      vTotalEntrada := vTotalEntrada + vTotalProdEntrada;
      vTotalSaida := vTotalSaida + vTotalProdSaida;

      DMRCPE.fdqryLISTA_PRODUTO.Next;
    end;
    DMRCPE.fdqryTB_RCPERCPE_TOTAL_ENTRADAS.AsCurrency := vTotalSaida;
    DMRCPE.fdqryTB_RCPERCPE_TOTAL_SAIDAS.AsCurrency := vTotalSaida;
  finally
    DMRCPE.fdqryLISTA_PRODUTO.Close;
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.Refresh;
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Refresh;
  end;
end;

procedure IncluirRCPEMovimento(pRCPEMov: TRCPEMovimentos);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMRCPE.fdtrnsRCPE;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' insert into TB_RCPE_MOVIMENTOS(RCPEM_EMPRESA,       ');
    Query.SQL.Add('                                RCPEM_RCPE,          ');
    Query.SQL.Add('                                RCPEM_PRODUTO,       ');
    Query.SQL.Add('                                RCPEM_SEQ,           ');
    Query.SQL.Add('                                RCPEM_ESP,           ');
    Query.SQL.Add('                                RCPEM_SERIE,         ');
    Query.SQL.Add('                                RCPEM_NUMERO,        ');
    Query.SQL.Add('                                RCPEM_DATA,          ');
    Query.SQL.Add('                                RCPEM_CFOP,          ');
    Query.SQL.Add('                                RCPEM_SAIDA_ENT,     ');
    Query.SQL.Add('                                RCPEM_COD,           ');
    Query.SQL.Add('                                RCPEM_QTDE,          ');
    Query.SQL.Add('                                RCPEM_VALOR,         ');
    Query.SQL.Add('                                RCPEM_VALOR_UN,      ');
    Query.SQL.Add('                                RCPEM_VALOR_IPI,     ');
    Query.SQL.Add('                                RCPEM_ESTOQUE)       ');
    Query.SQL.Add('                       values (:RCPEM_EMPRESA,       ');
    Query.SQL.Add('                               :RCPEM_RCPE,          ');
    Query.SQL.Add('                               :RCPEM_PRODUTO,       ');
    Query.SQL.Add('                               :RCPEM_SEQ,           ');
    Query.SQL.Add('                               :RCPEM_ESP,           ');
    Query.SQL.Add('                               :RCPEM_SERIE,         ');
    Query.SQL.Add('                               :RCPEM_NUMERO,        ');
    Query.SQL.Add('                               :RCPEM_DATA,          ');
    Query.SQL.Add('                               :RCPEM_CFOP,          ');
    Query.SQL.Add('                               :RCPEM_SAIDA_ENT,     ');
    Query.SQL.Add('                               :RCPEM_COD,           ');
    Query.SQL.Add('                               :RCPEM_QTDE,          ');
    Query.SQL.Add('                               :RCPEM_VALOR,         ');
    Query.SQL.Add('                               :RCPEM_VALOR_UN,      ');
    Query.SQL.Add('                               :RCPEM_VALOR_IPI,     ');
    Query.SQL.Add('                               :RCPEM_ESTOQUE)       ');
    Query.ParamByName('RCPEM_EMPRESA').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('RCPEM_RCPE').AsInteger       := pRCPEMov.RcpemRcpe;
    Query.ParamByName('RCPEM_PRODUTO').AsInteger    := pRCPEMov.RcpemProduto;
    Query.ParamByName('RCPEM_SEQ').AsInteger        := UClassRCPE.SequencialRCPEMov(pRCPEMov.RcpemRcpe, pRCPEMov.RcpemProduto);
    Query.ParamByName('RCPEM_ESP').AsString         := pRCPEMov.RcpemEsp;
    Query.ParamByName('RCPEM_SERIE').AsString       := pRCPEMov.RcpemSerie;
    Query.ParamByName('RCPEM_NUMERO').AsInteger     := pRCPEMov.RcpemNumero;
    Query.ParamByName('RCPEM_DATA').AsDate          := pRCPEMov.RcpemData;
    Query.ParamByName('RCPEM_CFOP').AsString        := pRCPEMov.RcpemCfop;
    Query.ParamByName('RCPEM_SAIDA_ENT').asString   := pRCPEMov.RcpemSaidaEnt;
    Query.ParamByName('RCPEM_COD').AsInteger        := pRCPEMov.RcpemCod;
    Query.ParamByName('RCPEM_QTDE').AsCurrency      := pRCPEMov.RcpemQtde;
    Query.ParamByName('RCPEM_VALOR').AsCurrency     := pRCPEMov.RcpemValor;
    Query.ParamByName('RCPEM_VALOR_IPI').AsCurrency := pRCPEMov.RcpemValorIpi;
    Query.ParamByName('RCPEM_VALOR_UN').AsCurrency  := pRCPEMov.RcpemValorUN;
    Query.ParamByName('RCPEM_ESTOQUE').AsCurrency   := pRCPEMov.RcpemEstoque;
    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;

procedure AbrirRCPEMovimentosPeriodo(pDtInicial, pDtFinal: TDate; pRCPE: Integer = 0; pProduto: Integer = 0);
var
  SqlPadrao: String;
begin
  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.Close;
  SqlPadrao := TGlobal.GetInstance.RetornarCorpoSql(DMRCPE.fdqryREL_RCPE_MOVIMENTOS);
  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Clear;
  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add(SqlPadrao);
  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add(' where (tb_rcpe_movimentos.rcpem_empresa = :rcpem_empresa) ');
  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add('   and (tb_rcpe_movimentos.rcpem_saida_ent <> ''I'') ');

  if (pDtInicial > 0) then
    DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add('   and (tb_rcpe.rcpe_dt_inicial >= ' + TGlobal.GetInstance.DataSQL(pDtInicial) + ')       ');

  if (pDtFinal > 0) then
    DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add('   and (tb_rcpe.rcpe_dt_final <= ' + TGlobal.GetInstance.DataSQL(pDtFinal) + ')           ');

  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add('   and (tb_rcpe.rcpe_status <> ''C'')                      ');

  if (pRCPE > 0) then
    DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add('   and (tb_rcpe_movimentos.rcpem_rcpe = ' + IntToStr(pRCPE) + ') ');

  if (pProduto > 0) then
    DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add('   and (tb_rcpe_movimentos.rcpem_produto = ' + IntToStr(pProduto) + ') ');

  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.SQL.Add(' order by tb_rcpe_movimentos.rcpem_produto, tb_rcpe_movimentos.rcpem_data, tb_rcpe_movimentos.rcpem_saida_ent, tb_rcpe_movimentos.rcpem_seq');

  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.ParamByName('rcpem_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMRCPE.fdqryREL_RCPE_MOVIMENTOS.Open();
end;

procedure CalcularValorMovimento();
begin
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Edit;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar(DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR_UN.AsCurrency
                                                                                          * DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE.AsCurrency, 2) ;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Post;

  UClassRCPE.RecalcularValorProdutoRCPE;
end;

procedure RecalcularValorProdutoRCPE();
var
  registro: integer;
  vEstoque, vTotalSaida, vTotalEntrada: Double;
begin
  vTotalSaida := 0;
  vTotalEntrada := 0;


  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.DisableControls;
  try
    UClassRCPE.FiltrarQueryMovimentos(DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger);
    vEstoque := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_ESTOQUE_ANT.AsFloat;
    registro := DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SEQ.AsInteger;
    // Realcular valores das movimentações
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.First;
    while not(DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Eof) do
    begin
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Edit;
      if (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SAIDA_ENT.AsString = 'S') then
      begin
        vEstoque := vEstoque - DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE.AsFloat;
        DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESTOQUE.AsFloat := vEstoque;
        vTotalSaida := vTotalSaida + DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE.AsFloat;
      end
      else
      if (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SAIDA_ENT.AsString = 'E') then
      begin
        vEstoque := vEstoque + DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE.AsFloat;
        DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESTOQUE.AsFloat := vEstoque;
        vTotalEntrada := vTotalEntrada + DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE.AsFloat;
      end;
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Next;
    end;
    // Alterar valores do produto
    if DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.State in [dsEdit] then
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Post;
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.Edit;
    DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_ENT.AsFloat := vTotalEntrada;
    DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_SAIDA.AsFloat := vTotalSaida;
    DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_ESTOQUE.AsFloat := vEstoque;
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.Post;
  finally
    if (Registro > 0) and (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.RecordCount > 0) then
    begin
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Locate('rcpem_seq', registro);
    end;
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.EnableControls;
  end;
end;

procedure CalcularValorRCPE();
var
  registro: integer;
  vTotalSaida, vTotalEntrada: Double;
begin
  vTotalSaida := 0;
  vTotalEntrada := 0;        
  DMRCPE.fdqryLISTA_RCPE_PRODUTO.DisableControls;
  try
    // Realcular valores das movimentações
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.First;
    while not(DMRCPE.fdqryLISTA_RCPE_PRODUTO.Eof) do
    begin
      vTotalSaida := vTotalSaida + DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_SAIDA.AsFloat; 
      vTotalEntrada := vTotalEntrada + DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_ENT.AsFloat; 
      DMRCPE.fdqryLISTA_RCPE_PRODUTO.Next;
    end;     

    DMRCPE.fdqryTB_RCPERCPE_TOTAL_ENTRADAS.AsFloat := vTotalEntrada;
    DMRCPE.fdqryTB_RCPERCPE_TOTAL_SAIDAS.AsFloat := vTotalSaida; 
  finally
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.EnableControls;
  end;                                             
end;

procedure RecalcularEstoqueProduto();
var
  registro: Integer;
begin
  registro := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger;
  DMRCPE.fdqryLISTA_RCPE_PRODUTO.DisableControls;
  try
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.First;
    while not(DMRCPE.fdqryLISTA_RCPE_PRODUTO.Eof) do
    begin
      DMRCPE.fdqryLISTA_RCPE_PRODUTO.Edit;
      DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_ESTOQUE_ANT.AsFloat := UClassProduto.RetornarEstoqueProdutoNF(DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger,
                                                            DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime - 1);
      DMRCPE.fdqryLISTA_RCPE_PRODUTO.Post;

      UClassRCPE.RecalcularValorProdutoRCPE;
      DMRCPE.fdqryLISTA_RCPE_PRODUTO.Next;
    end;
  finally
    if (Registro > 0) and (DMRCPE.fdqryLISTA_RCPE_PRODUTO.RecordCount > 0) then
    begin
      DMRCPE.fdqryLISTA_RCPE_PRODUTO.Locate('rcpep_produto', registro);
    end;
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.EnableControls;
  end;
end;

procedure AtualizarEstoqueCustoProdutos();
var
  objProdutoMov: TProdutoItem;
  objProdutCusto: TProdutoCusto;
begin
  UClassProduto.ExcluirMovimentacaoEstoqueNF('RCPE',
                                             DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger,
                                             0,
                                             DMRCPE.fdtrnsRCPE);

  UClassProduto.ExcluirProdutoCusto('RCPE', DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger, DMRCPE.fdtrnsRCPE);

  DMRCPE.fdqryLISTA_RCPE_PRODUTO.DisableControls;
  try
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.First;
    while not(DMRCPE.fdqryLISTA_RCPE_PRODUTO.Eof) do
    begin
      objProdutoMov := TProdutoItem.Create;
      try
        objProdutoMov.PrdmProduto          := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger;
        objProdutoMov.PrdmOrigemMovimento  := 'RCPE';
        objProdutoMov.PrdmOrigemNumero     := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_RCPE.AsInteger;
        objProdutoMov.PrdmUsuario          := TGlobal.GetInstance.UsuId;
        objProdutoMov.PrdmQuantidade       := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_ESTOQUE.AsCurrency;
        objProdutoMov.PrdmDtLancamento     := getNow();
        objProdutoMov.PrdmDtMovimento      := DMRCPE.fdqryTB_RCPERCPE_DT_FINAL.AsDateTime;
        objProdutoMov.PrdmTipo             := 'FEC';
        objProdutoMov.PrdmHistorico        := 'AJUSTE ESTOQUE RCPE: '+ DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_RCPE.AsString;
        objProdutoMov.PrdmCustoUN          := 0;
        objProdutoMov.PrdmCusto            := 0;

        // Incluir Movimentação para o Produto
        UClassProduto.IncluirMovimentacaoProdutoNF(objProdutoMov, DMRCPE.fdtrnsRCPE);
      finally
        FreeAndNil(objProdutoMov);
      end;

      // Se for produto acabado att custo
      if (DMRCPE.fdqryLISTA_RCPE_PRODUTOPRD_TIPO_PRODUTO.AsString = 'P') and (DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_SAIDA.AsCurrency > 0) then
      begin
        // Incluir Produto Custo
        objProdutCusto := TProdutoCusto.Create;
        try
          objProdutCusto.PrdcProduto          := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger;
          objProdutCusto.PrdcDtMovimento      := DMRCPE.fdqryTB_RCPERCPE_DT_FINAL.AsDateTime;
          objProdutCusto.PrdcFornecedor       := 0;
          objProdutCusto.PrdcPrecoCusto       := DMRCPE.fdqryLISTA_RCPE_PRODUTOPRD_PRECO_CUSTO.AsCurrency;
          objProdutCusto.PrdcCustoAdicional   := 0;
          objProdutCusto.PrdcPrecoNota        := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_VALOR_UN.AsCurrency;
          objProdutCusto.PrdcLucro            := DMRCPE.fdqryLISTA_RCPE_PRODUTOPRD_LUCRO.AsCurrency;
          objProdutCusto.PrdcPrecoVenda       := DMRCPE.fdqryLISTA_RCPE_PRODUTOPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcOrigem           := 'RCPE';
          objProdutCusto.PrdcOrigemID         := DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger;
          objProdutCusto.PrdcOrigemItem       := 0;
          // Valores novos
          objProdutCusto.PrdcAlterarVenda     := 'N';
          objProdutCusto.PrdcSelecionado      := 'N';
          objProdutCusto.PrdcGondola          := 'N';
          objProdutCusto.PrdcPrecoVendaNovo   := DMRCPE.fdqryLISTA_RCPE_PRODUTOPRD_PRECO_VENDA.AsCurrency;
          objProdutCusto.PrdcPrecoCustoNovo   := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_VALOR_UN.AsCurrency;
          objProdutCusto.PrdcPrecoCustoLiq    := objProdutCusto.PrdcPrecoCustoNovo;

          if (objProdutCusto.PrdcPrecoCustoNovo > 0) then
            objProdutCusto.PrdcLucroNovo        := ((DMRCPE.fdqryLISTA_RCPE_PRODUTOPRD_PRECO_VENDA.AsCurrency - objProdutCusto.PrdcPrecoCustoNovo)
                                                    / objProdutCusto.PrdcPrecoCustoNovo * 100)
          else
            objProdutCusto.PrdcLucroNovo        := 0;

          objProdutCusto.PrdcPrecoVendaSug    := DMRCPE.fdqryLISTA_RCPE_PRODUTOPRD_PRECO_VENDA.AsCurrency;

          objProdutCusto.PrdcCustoPrateleira  := objProdutCusto.PrdcPrecoCustoNovo;

          // Incluir Movimentação para o Recebimento
          UClassProduto.IncluirProdutoCusto(objProdutCusto, DMRCPE.fdtrnsRCPE);

          UClassProduto.AtualizarCustoVenda(objProdutCusto, DMRCPE.fdtrnsRCPE);
        finally
          FreeAndNil(objProdutCusto);
        end;
      end;

      DMRCPE.fdqryLISTA_RCPE_PRODUTO.Next;
    end;
  finally
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.EnableControls;
  end;

  DMRCPE.fdqryTB_RCPERCPE_STATUS.AsString := 'F';
end;

procedure IncluirMovManual;
begin
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Insert;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_EMPRESA.AsInteger   := TGlobal.GetInstance.EmpId;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_RCPE.AsInteger      := DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_PRODUTO.AsInteger   := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger;
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SEQ.AsInteger       := UClassRCPE.SequencialRCPEMov(DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger, DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger);
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESP.AsString        := 'OP';
  DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR_UN.AsCurrency := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_VALOR_UN.AsCurrency;

end;

procedure ImprimirRCPE();
var
  vData: TDate;
begin
  UClassRCPE.AbrirRCPEMovimentosPeriodo(0, 0, DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger, DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger);
  try
    if (DMRCPE.fdqryREL_RCPE_MOVIMENTOS.RecordCount > 0) then
    begin
      vData := DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime - 1;
      DMRCPE.frxrprtRCPE.Variables['vData']  := vData;
      DMRCPE.frxrprtRCPE.Variables['vFolha'] := 1;
      DMRCPE.frxrprtRCPE.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado!', mtInformation, [mbOK], 0)
  finally
    DMRCPE.fdqryREL_RCPE_MOVIMENTOS.Close;
  end;
end;

procedure ImprimirTodosRCPE();
var
  vData: TDate;
begin
  UClassRCPE.AbrirRCPEMovimentosPeriodo(0, 0, DMRCPE.fdqryTB_RCPERCPE_ID.AsInteger, 0);
  try
    if (DMRCPE.fdqryREL_RCPE_MOVIMENTOS.RecordCount > 0) then
    begin
      vData := DMRCPE.fdqryTB_RCPERCPE_DT_INICIAL.AsDateTime - 1;
      DMRCPE.frxrprtRCPE.Variables['vData']  := vData;
      DMRCPE.frxrprtRCPE.Variables['vFolha'] := 1;
      DMRCPE.frxrprtRCPE.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado!', mtInformation, [mbOK], 0)
  finally
    DMRCPE.fdqryREL_RCPE_MOVIMENTOS.Close;
  end;
end;

procedure ImprimirRCPEPeriodo(pDtInicial, pDtFinal: TDate; pPagina, pProduto: integer; pPeriodo: string);
var
  vData: TDate;
begin
  UClassRCPE.AbrirRCPEMovimentosPeriodo(pDtInicial, pDtFinal, 0, pProduto);
  try
    if (DMRCPE.fdqryREL_RCPE_MOVIMENTOS.RecordCount > 0) then
    begin
      vData := pDtInicial - 1;
      DMRCPE.frxrprtRCPE.Variables['vData']  := vData;
      DMRCPE.frxrprtRCPE.Variables['vFolha'] := pPagina - 1;
      DMRCPE.frxrprtRCPE.Variables['vPeriodo']   := QuotedStr(pPeriodo);
      DMRCPE.frxrprtRCPE.ShowReport();
    end
    else
      MessageDlg('Nenhum registro encontrado!', mtInformation, [mbOK], 0)
  finally
    DMRCPE.fdqryREL_RCPE_MOVIMENTOS.Close;
  end;
end;

procedure ImprimirRCPEGrupo(pDtInicial, pDtFinal: TDate; pGrupo: integer);
var
  SqlPadrao: String;
begin
  DMRCPE.fdqryRCPE_GRUPO.Close;
  DMRCPE.fdqryRCPE_GRUPO.SQL.Clear;
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add(' select                                                                                                                      ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   tb_rcpe_produto.rcpep_produto,                                                                                            ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   tb_rcpe_produto.rcpep_un,                                                                                                 ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   tb_produto.prd_descricao,                                                                                                 ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   tb_produto.prd_grupo,                                                                                                     ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   tb_prod_grupo.pgru_descricao,                                                                                             ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   sum(tb_rcpe_produto.rcpep_total_ent) as rcpep_total_ent,                                                                  ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   sum(tb_rcpe_produto.rcpep_total_saida) as rcpep_total_saida,                                                              ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('  (select first 1                                                                                                            ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('       tb_rcpe_estoque_inicial.rcpep_estoque_ant                                                                             ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('    from tb_rcpe_produto tb_rcpe_estoque_inicial                                                                             ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('       left outer join tb_rcpe tb_rcpe_inicial on (tb_rcpe_inicial.rcpe_empresa = tb_rcpe_estoque_inicial.rcpep_empresa) and (tb_rcpe_inicial.rcpe_id = tb_rcpe_estoque_inicial.rcpep_rcpe) ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('    where                                                                                                                    ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('    (                                                                                                                        ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     (tb_rcpe_estoque_inicial.rcpep_empresa = :rcpem_empresa)                                                                ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     and (tb_rcpe_inicial.rcpe_dt_inicial >= :rcpe_dt_inicial)                                                               ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     and (tb_rcpe_inicial.rcpe_dt_final <= :rcpe_dt_final)                                                                   ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     and (tb_rcpe_inicial.rcpe_status <> ''C'')                                                                              ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     and (tb_rcpe_estoque_inicial.rcpep_produto = tb_rcpe_produto.rcpep_produto)                                             ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     )                                                                                                                       ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     order by tb_rcpe_inicial.rcpe_dt_inicial                                                                                ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   ) as rcpep_estoque_ant,                                                                                                   ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('  (select first 1                                                                                                            ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('       tb_rcpe_estoque_inicial.rcpep_estoque                                                                                 ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('    from tb_rcpe_produto tb_rcpe_estoque_inicial                                                                             ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('       left outer join tb_rcpe tb_rcpe_inicial on (tb_rcpe_inicial.rcpe_empresa = tb_rcpe_estoque_inicial.rcpep_empresa) and (tb_rcpe_inicial.rcpe_id = tb_rcpe_estoque_inicial.rcpep_rcpe) ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('    where                                                                                                                    ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('    (                                                                                                                        ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     (tb_rcpe_estoque_inicial.rcpep_empresa = :rcpem_empresa)                                                                ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     and (tb_rcpe_inicial.rcpe_dt_inicial >= :rcpe_dt_inicial)                                                               ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     and (tb_rcpe_inicial.rcpe_dt_final <= :rcpe_dt_final)                                                                   ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     and (tb_rcpe_inicial.rcpe_status <> ''C'')                                                                              ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     and (tb_rcpe_estoque_inicial.rcpep_produto = tb_rcpe_produto.rcpep_produto)                                             ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     )                                                                                                                       ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('     order by tb_rcpe_inicial.rcpe_dt_inicial desc                                                                           ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   ) as rcpep_estoque_atual                                                                                                  ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('from tb_rcpe_produto                                                                                                         ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('  left outer join tb_rcpe on (tb_rcpe.rcpe_empresa = tb_rcpe_produto.rcpep_empresa) and (tb_rcpe.rcpe_id = tb_rcpe_produto.rcpep_rcpe) ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('  left outer join tb_produto on (tb_rcpe_produto.rcpep_empresa = tb_produto.prd_empresa) and (tb_rcpe_produto.rcpep_produto = tb_produto.prd_id) ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('  left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_prod_grupo.pgru_id) ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add(' where (tb_rcpe_produto.rcpep_empresa = :rcpem_empresa) ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   and (tb_rcpe.rcpe_dt_inicial >= :rcpe_dt_inicial)       ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   and (tb_rcpe.rcpe_dt_final <= :rcpe_dt_final)           ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   and (tb_rcpe.rcpe_status <> ''C'')                      ');

  if (pGrupo > 0) then
    DMRCPE.fdqryRCPE_GRUPO.SQL.Add('   and (tb_prod_grupo.pgru_id = ' + IntToStr(pGrupo) + ') ');

  DMRCPE.fdqryRCPE_GRUPO.SQL.Add(' group by tb_rcpe_produto.rcpep_produto,                  ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('          tb_rcpe_produto.rcpep_un,                       ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('          tb_produto.prd_descricao,                       ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('          tb_produto.prd_grupo,                           ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add('          tb_prod_grupo.pgru_descricao                    ');
  DMRCPE.fdqryRCPE_GRUPO.SQL.Add(' order by tb_prod_grupo.pgru_descricao');

  DMRCPE.fdqryRCPE_GRUPO.ParamByName('rcpem_empresa').AsInteger := TGlobal.FInstance.GetInstance.EmpId;
  DMRCPE.fdqryRCPE_GRUPO.ParamByName('rcpe_dt_inicial').AsDate  := pDtInicial;
  DMRCPE.fdqryRCPE_GRUPO.ParamByName('rcpe_dt_final').AsDate    := pDtFinal;

//  DMRCPE.fdqryRCPE_GRUPO.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

  DMRCPE.fdqryRCPE_GRUPO.Open();
end;

procedure ReindexarMovimentosRCPE(pRCPE: Integer);
var
  vRCPEMov: TRCPEMovimentos;
  vAbertura: TParametro;
  vSaldo: Currency;
begin
  vAbertura.pInteger01 := pRCPE;
  UClassRCPE.AbrirListaRCPEProdutos(vAbertura);
  try
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.First;
    while not(DMRCPE.fdqryLISTA_RCPE_PRODUTO.Eof) do
    begin

      UClassRCPE.AbrirListaRCPEMovimentos(vAbertura);

      if (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.RecordCount = 0) then
      begin
        // Incluir Movimentos do Produto
        vRCPEMov := TRCPEMovimentos.Create;
        try
          vRCPEMov.RcpemRcpe     := DMRCPE.fdqryLISTA_RCPERCPE_ID.AsInteger;
          vRCPEMov.RcpemProduto  := DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger;
          vRCPEMov.RcpemEsp      := 'OP';
          vRCPEMov.RcpemSerie    := EmptyStr;
          vRCPEMov.RcpemNumero   := 0;
          vRCPEMov.RcpemData     := (DMRCPE.fdqryLISTA_RCPERCPE_DT_INICIAL.AsDateTime - 1);
          vRCPEMov.RcpemCfop     := EmptyStr;
          vRCPEMov.RcpemSaidaEnt := 'I';
          vRCPEMov.RcpemCod      := 0;
          vRCPEMov.RcpemQtde     := 0;

          vSaldo := UClassProduto.RetornarEstoqueProdutoNF(DMRCPE.fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO.AsInteger,
                                                           DMRCPE.fdqryLISTA_RCPERCPE_DT_INICIAL.AsDateTime - 1);
          vRCPEMov.RcpemEstoque  := vSaldo;

          if (vSaldo > 0) then
            UClassRCPE.IncluirRCPEMovimento(vRCPEMov);

        finally
          FreeAndNil(vRCPEMov);
        end;
      end;

      DMRCPE.fdqryLISTA_RCPE_PRODUTO.Next;
    end;
  finally
    DMRCPE.fdqryLISTA_RCPE_PRODUTO.Close;
    DMRCPE.fdqryLISTA_RCPE_MOVIMENTOS.Close;
  end;
end;

end.

