unit UClassProdutoPreco;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Graphics, System.Classes, Vcl.Imaging.jpeg, Vcl.Dialogs, StrUtils,
  UClassProduto, Variants, Data.FmtBcd;

Type
  TValorUnitario = record
    pValorUnitario: Currency;
    pStatusValor: string;
  end;

  TProdutoPreco = Class
  Protected

  Private


  Published

    class function CalcularPrecoVenda(pCusto, pLucro: Currency;CasasDecimais: Integer = 4): Currency;
    class function CalcularLucro(pMoeda: integer; pCusto, pVenda: Currency): Currency;
    class function VerificarPromocaoQtde(pProduto: integer; pQtde: Currency; vObjProduto: TProduto = nil): TValorUnitario;
    class function VerificarPromocaoData(pProduto: TProduto): TValorUnitario;
    class function VerificarTabelaPreco(pProduto: TProduto; pTabela: integer; pTipoTabela, pUn: string; pValorTabela: Currency; pTipoPreco: String): TValorUnitario;
    class function VerificarPromocaoEncarte(pDataVenda: TDate;
                                  pProduto: TProduto;
                                  pQtde: Currency;
                                  pUnid: string = '';
                                  pComFormaPgto: boolean = True): TValorUnitario;

    class function VerificarSeTemPromocaoEncarte(pDataVenda: TDate;
                                       pProduto: TProduto;
                                       pQtde: Currency;
                                       pUnid: string = '';
                                       pComFormaPgto: boolean = True): Integer;
    class function RetornarValorUnitario(pProduto,
                                   pTabela: integer;
                                   pTipoTabela,
                                   pUn: string;
                                   pData: TDate;
                                   pQtde,
                                   pValorTabela: Currency;
                                   pTipoPreco: String;
                                   pValorSabor: Currency = 0;
                                   pConsideraPromocao: Boolean = true;
                                   pComFormaPgto: Boolean = true): TValorUnitario;
    class function RetornarValorTotalComposicaoKit(pProduto: integer): Currency;
    class function RetornarProcentagemItemKit(pProdutoKit, pProduto: integer; pQtde, pUnitarioKit: Currency): Currency;
    class function RetornarValorUnitarioItemKit(pProdutoKit, pProduto: integer; pQtde, pUnitarioKit: Currency): Currency;
    class function RetornarCasasDecimaisProduto(pProduto: Integer): Integer;
    class procedure AtualizarPrecoRapido(pProduto: integer; pVenda, pLucro, pCusto: Currency; pSeqUN: integer; pDescricao: string; pTransacao: TFDTransaction;pPrecoMinimoPerc: Currency =0 );
    class function RetornarPromocaoQtde(pProdutoId: integer; pQtde: Currency; vObjProduto: TProduto = nil): Currency;

    class procedure ExcluirProdutoPreco(pProduto: integer; pEmpresa: Integer = 0);
    class procedure AbrirQueryPreco(pProduto, pEmpresa: integer);
    class procedure AbrirQueryListaPreco(pProduto, pEmpresa: integer);
    class procedure FecharQueryListaPreco;
    class procedure AtualizarListaPreco;
    class procedure AtualizarPreco;
    class procedure IniciarCadastro(Acao: string; pAbertura: TParametro; pEmpresa: integer);
    class procedure FinalizarCadastro(Botao, Acao: string);
    class procedure incluirPrecoOutrasEmpresas(ProdutoID: Integer; pValorCusto: Real = 0);
    class procedure ExcluirTodosProdutoPreco(pProduto, pEmpresaAtual: Integer);

    class var
      QryPrecoAnterior, QryPrecoNovo: TFDQuery;
  End;

implementation

{ TProdutoPreco }

uses UDMProdutoConf, UClassTabelaPreco,
  UDMProduto, UDMProdutoPreco, UClassAuditoria;

class procedure TProdutoPreco.AbrirQueryPreco(pProduto, pEmpresa: integer);
begin
  DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Close;
  DMProdutoPreco.fdqryTB_PRODUTO_PRECO.ParamByName('PRDP_EMPRESA').AsInteger := pEmpresa;
  DMProdutoPreco.fdqryTB_PRODUTO_PRECO.ParamByName('PRDP_PRODUTO').AsInteger := pProduto;
  DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Open;
end;

class procedure TProdutoPreco.AbrirQueryListaPreco(pProduto, pEmpresa: integer);
begin
  DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.Close;
  DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.ParamByName('PRDP_EMPRESA').AsInteger := pEmpresa;
  DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.ParamByName('PRDP_PRODUTO').AsInteger := pProduto;
  DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.Open;
end;

class procedure TProdutoPreco.FecharQueryListaPreco;
begin
  DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.Close;
end;

class procedure TProdutoPreco.AtualizarListaPreco;
var pAbertura: TParametro;
begin
  if not(DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.RecordCount > 0) then
    exit;

  DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.first ;
  while not(DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.Eof) do
  begin
    if (DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOFC_PRECO_VENDA.AsCurrency > 0) then
    begin
      pAbertura.pInteger01 := DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOPRDP_PRODUTO.asInteger;
      if (DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOPRDP_PRECO_VENDA.AsCurrency <> Tglobal.GetInstance.Arredondar(DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOFC_PRECO_VENDA.AsCurrency, 2))  then
      begin
          IniciarCadastro('A', pAbertura,  DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOPRDP_EMPRESA.asInteger);
          DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_PRECO_VENDA.asCurrency :=  Tglobal.GetInstance.Arredondar(DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOFC_PRECO_VENDA.AsCurrency, 2);
          DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_MARKUP.asCurrency := CalcularLucro(1, DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_CUSTO_TOTAL.asCurrency, DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_PRECO_VENDA.asCurrency);
          FinalizarCadastro('CON', 'A');
      end;
    end;
    DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.next;
  end;
end;

class procedure TProdutoPreco.AtualizarPreco;
var pAbertura: TParametro;
begin
  if not(DMProdutoPreco.fdqryLISTA_PRODUTO_PRECO.RecordCount > 0) then
    exit;

  if (DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOFC_PRECO_VENDA.AsCurrency > 0) then
    begin
      pAbertura.pInteger01 := DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOPRDP_PRODUTO.asInteger;
      if (DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOPRDP_PRECO_VENDA.AsCurrency <> Tglobal.GetInstance.Arredondar(DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOFC_PRECO_VENDA.AsCurrency,2))  then
      begin
          IniciarCadastro('A', pAbertura,  DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOPRDP_EMPRESA.asInteger);
          DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_PRECO_VENDA.asCurrency :=  Tglobal.GetInstance.Arredondar(DMProdutoPreco.fdqryLISTA_PRODUTO_PRECOFC_PRECO_VENDA.AsCurrency,2);
          DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_MARKUP.asCurrency := CalcularLucro(1, DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_CUSTO_TOTAL.asCurrency, DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_PRECO_VENDA.asCurrency);
          FinalizarCadastro('CON', 'A');
      end;
    end;
end;

class procedure TProdutoPreco.AtualizarPrecoRapido(pProduto: integer; pVenda,
  pLucro, pCusto: Currency; pSeqUN: integer; pDescricao: string;
  pTransacao: TFDTransaction; pPrecoMinimoPerc: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;

    Query.Close;
    Query.SQL.Clear;

    if (pSeqUN > 0) then
    begin
      Query.SQL.Add(' update TB_PRODUTO_UNIDADE set                  ');
      Query.SQL.Add('    PRDU_PRECO_CUSTO = :PRD_PRECO_CUSTO,        ');
      Query.SQL.Add('    PRDU_LUCRO = :PRD_LUCRO,                    ');
      Query.SQL.Add('    PRDU_PRECO_VENDA = :PRD_PRECO_VENDA         ');
      Query.SQL.Add(' where                                          ');
      Query.SQL.Add('      (PRDU_PRODUTO = :PRD_ID)                  ');
      Query.SQL.Add('     and (PRDU_SEQUENCIA = :PRDU_SEQUENCIA)     ');
      Query.ParamByName('PRD_ID').AsInteger := pProduto;
      Query.ParamByName('PRDU_SEQUENCIA').AsInteger := pSeqUN;
      Query.ParamByName('PRD_PRECO_CUSTO').AsCurrency := pCusto;
      Query.ParamByName('PRD_LUCRO').AsCurrency := pLucro;
      Query.ParamByName('PRD_PRECO_VENDA').AsCurrency := pVenda;

      // ultima alteracao do produto
      Query.SQL.clear;
      Query.SQL.Add(' update TB_PRODUTO set                           ');
      Query.SQL.Add('    PRD_ULTIMA_ALTERACAO = :PRD_ULTIMA_ALTERACAO ');
      Query.SQL.Add(' where                                           ');
      Query.SQL.Add('      (PRD_ID = :PRD_ID)                         ');
      Query.ParamByName('PRD_ID').AsInteger := pProduto;
      Query.ParamByName('PRD_ULTIMA_ALTERACAO').AsDateTime := Now;

      Query.ExecSQL;

    end
    else
    begin
      if (DMProdutoConf.fdqryTB_PRODUTO_CONFPC_PRECO_POR_EMPRESA.AsString = 'S') then
      begin
        Query.SQL.Add(' update TB_PRODUTO_PRECO set                          ');
        Query.SQL.Add('    PRDP_CUSTO_TOTAL = :PRD_PRECO_CUSTO,         ');
        Query.SQL.Add('    PRDP_MARKUP = :PRD_LUCRO,                     ');
        if (pPrecoMinimoPerc > 0) then
        Query.SQL.Add('    PRDP_PRECO_MINIMO = :PRD_PRECO_MINIMO,        ');

        Query.SQL.Add('    PRDP_PRECO_VENDA = :PRD_PRECO_VENDA          ');
        Query.SQL.Add(' where                                          ');
        Query.SQL.Add('      (PRDP_PRODUTO = :PRD_ID)                        ');
        Query.SQL.Add(' and                                          ');
        Query.SQL.Add('      (PRDP_EMPRESA = :PRD_EMPRESA)                        ');
        Query.ParamByName('PRD_ID').AsInteger := pProduto;
        Query.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.Empid;
        Query.ParamByName('PRD_PRECO_CUSTO').AsCurrency := pCusto;
        Query.ParamByName('PRD_LUCRO').AsCurrency := pLucro;
        Query.ParamByName('PRD_PRECO_VENDA').AsCurrency := pVenda;
        if (pPrecoMinimoPerc > 0) then
          Query.ParamByName('PRD_PRECO_MINIMO').AsCurrency := pVenda * pPrecoMinimoPerc / 100;
        Query.ExecSQL;

        Query.SQL.Clear;
        Query.SQL.Add(' update TB_PRODUTO set                            ');
        if (pDescricao <> EmptyStr) then
          Query.SQL.Add('    PRD_DESCRICAO = :PRD_DESCRICAO,             ');
        Query.SQL.Add('    PRD_ULTIMA_ALTERACAO = :PRD_ULTIMA_ALTERACAO  ');
        Query.SQL.Add('   where                                          ');
        Query.SQL.Add('      (PRD_ID = :PRD_ID)                           ');
        Query.ParamByName('PRD_ID').AsInteger := pProduto;
        Query.ParamByName('PRD_ULTIMA_ALTERACAO').AsDateTime := Now;
        if (pDescricao <> EmptyStr) then
          Query.ParamByName('PRD_DESCRICAO').AsString := pDescricao;
        Query.ExecSQL;
      end
      else
      begin
        Query.SQL.Add(' update TB_PRODUTO set                          ');
        if (pDescricao <> EmptyStr) then
          Query.SQL.Add('    PRD_DESCRICAO = :PRD_DESCRICAO,         ');
        Query.SQL.Add('    PRD_PRECO_CUSTO = :PRD_PRECO_CUSTO,         ');
        Query.SQL.Add('    PRD_ULTIMA_ALTERACAO = :PRD_ULTIMA_ALTERACAO,         ');
        Query.SQL.Add('    PRD_LUCRO = :PRD_LUCRO,                     ');
        if (pPrecoMinimoPerc > 0) then
        Query.SQL.Add('    PRD_PRECO_MINIMO = :PRD_PRECO_MINIMO,        ');

        Query.SQL.Add('    PRD_PRECO_VENDA = :PRD_PRECO_VENDA          ');
        Query.SQL.Add(' where                                          ');
        Query.SQL.Add('      (PRD_ID = :PRD_ID)                        ');
        Query.ParamByName('PRD_ID').AsInteger := pProduto;
        Query.ParamByName('PRD_PRECO_CUSTO').AsCurrency := pCusto;
        Query.ParamByName('PRD_ULTIMA_ALTERACAO').AsDateTime := Now;
        Query.ParamByName('PRD_LUCRO').AsCurrency := pLucro;
        Query.ParamByName('PRD_PRECO_VENDA').AsCurrency := pVenda;
        if (pDescricao <> EmptyStr) then
          Query.ParamByName('PRD_DESCRICAO').AsString := pDescricao;

        if (pPrecoMinimoPerc > 0) then
          Query.ParamByName('PRD_PRECO_MINIMO').AsCurrency := pVenda * pPrecoMinimoPerc / 100;
        Query.ExecSQL;
      end;
    end;


  finally
    FreeAndNil(Query);
  end;
end;

class function TProdutoPreco.CalcularLucro(pMoeda: integer; pCusto,
  pVenda: Currency): Currency;
var
  vLucro, vVendaReais: Currency;
//  vMoeda: TMoeda;
begin
  vVendaReais := pVenda;
{  if (pMoeda > 1) then
  begin
    try
      vMoeda := UClassMoeda.RetornarDadosMoeda(pMoeda);
      vVendaReais := TGlobal.GetInstance.Arredondar((vMoeda.MdValor * pVenda), vMoeda.MdCasasDecimais);
    finally
      FreeAndNil(vMoeda);
    end;
  end;}

  vLucro := 0;

//  if (TGlobal.GetInstance.PcTipoCalcMarkup <> 'C') then
//  begin
//    if (pCusto > 0) then
//      vLucro := ((vVendaReais - pCusto) * 100 / pCusto);
//  end
//  else
//  begin
     if (pCusto > 0) then
      vLucro := (((vVendaReais - pCusto) / vVendaReais) * 100);
//  end;

  if (vLucro <= 0) then
    vLucro := 0;

  Result := vLucro;
end;

class function TProdutoPreco.CalcularPrecoVenda(pCusto, pLucro: Currency;
  CasasDecimais: Integer): Currency;
var
  vVenda: Currency;
begin
  if (CasasDecimais = Null) then
     CasasDecimais := 4;

  if (CasasDecimais < 2) then
     CasasDecimais := 2;

  vVenda := pCusto;
  if (pLucro <> 0) then
  begin

//    if (TGlobal.GetInstance.PcTipoCalcMarkup <> 'C') then
//    begin
//      // Baseado no preço de Custo
//      vVenda := TGlobal.GetInstance.Arredondar((pCusto + (pCusto * pLucro / 100)), CasasDecimais);
//    end
//    else
//    begin
      // Baseado na Venda
      // VENDA -> 100%
      // CUSTO -> 100% - MARKUP%
      // VENDA * (100% - MARKUP) = 100% * CUSTO
      // VENDA = 100% * CUSTO / (100% - MARKUP%)
      pLucro := (100 - pLucro) / 100;
      vVenda := TGlobal.GetInstance.Arredondar((pCusto / pLucro), CasasDecimais);
//    end;
  end;

  if (vVenda <= 0) then
    vVenda := 0;

  Result := vVenda;
end;

class procedure TProdutoPreco.ExcluirProdutoPreco(pProduto, pEmpresa: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_PRECO          ');
    Query.SQL.Add(' where    ');
    Query.SQL.Add('      (PRDP_PRODUTO = :PRDP_PRODUTO)  ');
    Query.ParamByName('PRDP_PRODUTO').AsInteger := pProduto;
    if (pEmpresa > 0) then
    begin
      Query.SQL.Add(' and (PRDP_EMPRESA = :PRDP_EMPRESA)  ');
      Query.ParamByName('PRDP_EMPRESA').AsInteger := pEmpresa;
    end;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TProdutoPreco.ExcluirTodosProdutoPreco(pProduto, pEmpresaAtual: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;

    Query.SQL.Add(' delete from TB_PRODUTO_PRECO          ');
    Query.SQL.Add(' where    ');
    Query.SQL.Add('      (PRDP_PRODUTO = :PRDP_PRODUTO)  ');
    Query.SQL.Add(' and (PRDP_EMPRESA <> :PRDP_EMPRESA)  ');

    Query.ParamByName('PRDP_PRODUTO').AsInteger := pProduto;
    Query.ParamByName('PRDP_EMPRESA').AsInteger := pEmpresaAtual;

    Query.ExecSQL;
  finally
    FreeAndNil(Query);
  end;
end;


class procedure TProdutoPreco.FinalizarCadastro(Botao, Acao: string);
var
  vProdutoID, vProdutoDescricao: string; // Variavel para armazenar ID e Nome para Auditoria
  vProduto: integer; // Variavel pra deletar ID
begin
  if not(DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Active) then
    Exit;

  vProduto := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;
  if (Botao = 'CON') then
  begin
    vProdutoID := DMProduto.fdqryTB_PRODUTOPRD_ID.AsString;
    vProdutoDescricao := 'Emp: ' + DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_EMPRESA.AsString +  ' Produto: ' + DMProduto.fdqryTB_PRODUTOPRD_CODIGO.AsString + ' - ' +DMProduto.fdqryTB_PRODUTOPRD_DESCRICAO.AsString;
    if (Acao = 'I') or (Acao = 'A') or (Acao = 'V') or (Acao = 'DP') then
    begin
      if (DMProdutoPreco.fdqryTB_PRODUTO_PRECO.State in [dsEdit, dsInsert]) then
        DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Post;

      incluirPrecoOutrasEmpresas(vProduto);
    end
    else if (Acao = 'E') then
    begin
      TProdutoPreco.ExcluirProdutoPreco(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
    end;

    // Auditar se for diferente de Visualizar
    if (Acao <> 'V') then
    begin
      if (Acao = 'A') then
      begin
        QryPrecoNovo := DMProdutoPreco.fdqryTB_PRODUTO_PRECO;
        UClassAuditoria.AuditarQuery('TB_PRODUTO',
                                     'PRODUTOS PREÇOS',
                                     vProdutoID,
                                     vProdutoDescricao,
                                     Acao,
                                     getNow,
                                     QryPrecoAnterior,
                                     QryPrecoNovo,
                                     DMProduto.fdtrnsProduto,
                                     TGlobal.GetInstance.
                                     UsuId);
      end;
    end;
  end;
  if (Botao = 'CAN') then
  begin
    if (Acao = 'I') or (Acao = 'DP') then
    begin
      TProdutoPreco.ExcluirProdutoPreco(DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger);
    end
    else
    begin
      // Cancelar Tributos
      if (DMProdutoPreco.fdqryTB_PRODUTO_PRECO.State in [dsEdit, dsInsert]) then
        DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Cancel;
    end;
  end;
  FreeAndNil(QryPrecoAnterior);
end;

class procedure TProdutoPreco.incluirPrecoOutrasEmpresas(ProdutoID: Integer; pValorCusto: Real = 0);
var
  QueryEmpresas, qryInsert: TFDQuery;
begin
  QueryEmpresas := TFDQuery.Create(nil);
  qryInsert := TFDQuery.Create(nil);
  try
    QueryEmpresas.Connection := DMBase.fdconBase;
    QueryEmpresas.Transaction := DMProduto.fdtrnsProduto;
    qryInsert.Connection := DMBase.fdconBase;
    qryInsert.Transaction := DMProduto.fdtrnsProduto;

    // Seleciona todas as empresas
    QueryEmpresas.SQL.Text := 'SELECT EMP_ID FROM TB_EMPRESA';
    QueryEmpresas.Open;

    while not QueryEmpresas.Eof do
    begin
      // Verifica se já existe registro para este produto e empresa
      qryInsert.SQL.Text :=
        'SELECT 1 FROM TB_PRODUTO_PRECO ' +
        'WHERE PRDP_PRODUTO = :ProdutoID ' +
        'AND PRDP_EMPRESA = :EmpresaID';
      qryInsert.ParamByName('ProdutoID').AsInteger := ProdutoID;
      qryInsert.ParamByName('EmpresaID').AsInteger := QueryEmpresas.FieldByName('EMP_ID').AsInteger;
      qryInsert.Open;

      if qryInsert.IsEmpty then
      begin
        // Insere registro com preços zerados
        if pValorCusto > 0 then
        begin
          qryInsert.SQL.Text :=
            'INSERT INTO TB_PRODUTO_PRECO (' +
            'PRDP_PRODUTO, PRDP_EMPRESA, PRDP_CUSTO_AQUISICAO, PRDP_CUSTO_CONTABIL, ' +
            'PRDP_CUSTO_TOTAL, PRDP_VALOR_LUCRO, PRDP_PRECO_COMPRA, PRDP_PRECO_VENDA, ' +
            'PRDP_MARKUP, PRDP_PRECO_MINIMO, PRDP_MARGEM_CONTRIBUICAO, PRDP_PRECO_MINIMO_PERC) ' +
            'VALUES (:ProdutoID, :EmpresaID, :pValorCusto, :pValorCusto, :pValorCusto, 0, :pValorCusto, 0, 0, 0, 0, 0)';
          qryInsert.ParamByName('ProdutoID').AsInteger := ProdutoID;
          qryInsert.ParamByName('EmpresaID').AsInteger := QueryEmpresas.FieldByName('EMP_ID').AsInteger;
          qryInsert.ParamByName('pValorCusto').AsFloat := pValorCusto;
          qryInsert.ExecSQL;
        end
        else
        begin
          qryInsert.SQL.Text :=
            'INSERT INTO TB_PRODUTO_PRECO (' +
            'PRDP_PRODUTO, PRDP_EMPRESA, PRDP_CUSTO_AQUISICAO, PRDP_CUSTO_CONTABIL, ' +
            'PRDP_CUSTO_TOTAL, PRDP_VALOR_LUCRO, PRDP_PRECO_COMPRA, PRDP_PRECO_VENDA, ' +
            'PRDP_MARKUP, PRDP_PRECO_MINIMO, PRDP_MARGEM_CONTRIBUICAO, PRDP_PRECO_MINIMO_PERC) ' +
            'VALUES (:ProdutoID, :EmpresaID, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)';
          qryInsert.ParamByName('ProdutoID').AsInteger := ProdutoID;
          qryInsert.ParamByName('EmpresaID').AsInteger := QueryEmpresas.FieldByName('EMP_ID').AsInteger;
          qryInsert.ExecSQL;
        end;
      end;

      QueryEmpresas.Next;
    end;

  finally
    QueryEmpresas.Free;
    qryInsert.Free;
  end;
end;


class procedure TProdutoPreco.IniciarCadastro(Acao: string;
  pAbertura: TParametro; pEmpresa: integer);
var
  vMoeda: integer;
begin
// Diego 10/09/2025 comentei pois da erro na função que o Lucas fez de alterar preços das empresas no produto.
//  if (DMProdutoConf.fdqryTB_PRODUTO_CONFPC_PRECO_POR_EMPRESA.AsString <> 'S') then
//    Exit;


  DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Close;
  if (Acao = 'I') or (Acao = 'A') or (Acao = 'DP') then
  begin
    AbrirQueryPreco(pAbertura.pInteger01, pEmpresa);

    if (DMProdutoPreco.fdqryTB_PRODUTO_PRECO.RecordCount = 0) then
    begin
      // Incluir registro Produto Tributos
      DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Insert;
      DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_EMPRESA.AsInteger := pEmpresa;
      DMProdutoPreco.fdqryTB_PRODUTO_PRECOPRDP_PRODUTO.AsInteger := DMProduto.fdqryTB_PRODUTOPRD_ID.AsInteger;

      // Comitar Produto Tributo para gravar no banco
      if (DMProdutoPreco.fdqryTB_PRODUTO_PRECO.State in [dsEdit, dsInsert]) then
        DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Post;
    end;

    DMProdutoPreco.fdqryTB_PRODUTO_PRECO.Edit;

  end;

  if (Acao = 'A') then
  begin
    QryPrecoAnterior := TFDQuery.Create(nil);
    QryPrecoAnterior.Connection := DMBase.fdconBase;
    QryPrecoAnterior.Transaction := DMProduto.fdtrnsProduto;
    QryPrecoAnterior.Close;
    QryPrecoAnterior.SQL.Clear;
    QryPrecoAnterior.SQL.Text := DMProdutoPreco.fdqryTB_PRODUTO_PRECO.SQL.Text;
    QryPrecoAnterior.ParamByName('prdp_empresa').AsInteger := pEmpresa;
    QryPrecoAnterior.ParamByName('prdp_produto').AsInteger := pAbertura.pInteger01;
    QryPrecoAnterior.Open;

  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQueryPreco(pAbertura.pInteger01, pEmpresa);
  end;
end;

class function TProdutoPreco.RetornarCasasDecimaisProduto(
  pProduto: Integer): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                                                ');
    Query.SQL.Add('    coalesce(tb_produto.PRD_CASAS_DECIMAIS_PRECO, 2) as PRD_CASAS_DECIMAIS_PRECO        ');
    Query.SQL.Add('from tb_produto                                                                        ');
    Query.SQL.Add('where                                                                                   ');
    Query.SQL.Add('      (tb_produto.prd_id = :prd_id) ');
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('PRD_CASAS_DECIMAIS_PRECO').AsInteger
    else
      Result := 2;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class function TProdutoPreco.RetornarProcentagemItemKit(pProdutoKit,
  pProduto: integer; pQtde, pUnitarioKit: Currency): Currency;
var
  vProduto: TProduto;
  vTotalItem, vValorTotalKit, vPorcentagem: Currency;
begin
  vValorTotalKit := RetornarValorTotalComposicaoKit(pProdutoKit);
  vProduto := UClassProduto.RetornarDadosProduto(pProduto);
  try
    vTotalItem := TGlobal.GetInstance.Arredondar((pQtde * vProduto.PrdPrecoVenda), 4);

    vPorcentagem := TGlobal.GetInstance.Arredondar((vTotalItem * 100 / vValorTotalKit), 4);

    Result := vPorcentagem;
  finally
    FreeAndNil(vProduto);
  end;
end;

class function TProdutoPreco.RetornarPromocaoQtde(pProdutoId: integer;
  pQtde: Currency; vObjProduto: TProduto): Currency;
var
  Query: TFDQuery;
  vValor: Currency;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select first 1                                                                                      ');
    Query.SQL.Add('     tb_produto_promocao.prdm_tipo_valor,                                                            ');
    Query.SQL.Add('     tb_produto_promocao.prdm_valor_prom,                                                            ');
    Query.SQL.Add('     tb_produto.prd_preco_venda                                                                      ');
    Query.SQL.Add(' from tb_produto_promocao                                                                            ');
    Query.SQL.Add(' inner join tb_produto on (tb_produto_promocao.prdm_produto = tb_produto.prd_id)                     ');
    Query.SQL.Add(' where                                                                                               ');
    Query.SQL.Add('       (tb_produto_promocao.prdm_produto = :prdm_produto)                                            ');
    Query.SQL.Add('    and                                                                                              ');
    Query.SQL.Add('       (:prdm_qtde between tb_produto_promocao.prdm_qtde_ini and tb_produto_promocao.prdm_qtde_fim)  ');
    Query.ParamByName('prdm_produto').AsInteger := pProdutoId;
    Query.ParamByName('prdm_qtde').AsCurrency := pQtde;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      if (Query.FieldByName('prdm_tipo_valor').AsString = 'P') then
      begin
        vValor := (Query.FieldByName('prd_preco_venda').AsCurrency * (100 - Query.FieldByName('prdm_valor_prom').AsCurrency) / 100);

        if vObjProduto <> nil then
           Result := TGlobal.GetInstance.Arredondar(vValor, 4)
        else
           Result := TGlobal.GetInstance.Arredondar(vValor, 2);

        Result := TGlobal.GetInstance.Arredondar(Result, 2);
      end
      else
        Result := Query.FieldByName('prdm_valor_prom').AsCurrency
    end
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class function TProdutoPreco.RetornarValorTotalComposicaoKit(
  pProduto: integer): Currency;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                               ');
    Query.SQL.Add('  coalesce(sum(coalesce(tb_produto_composicao.prdc_quantidade, 0) *   ');
    Query.SQL.Add('    iif(prod.prd_tipo_kit = ''C'',                                    ');
    Query.SQL.Add('        coalesce(tb_produto_composicao.prdc_valor_unitario, 0),       ');
    Query.SQL.Add('        coalesce(mat.prd_preco_venda, 0)))                            ');
    Query.SQL.Add('  , 0) as total                                                       ');
    Query.SQL.Add(' from tb_produto_composicao                                           ');
    Query.SQL.Add('   inner join tb_produto mat on                                       ');
    Query.SQL.Add('      (tb_produto_composicao.prdc_materia_prima = mat.prd_id)         ');
    Query.SQL.Add('   inner join tb_produto prod on                                       ');
    Query.SQL.Add('      (tb_produto_composicao.prdc_produto = prod.prd_id)              ');
    Query.SQL.Add('where                                                                 ');
    Query.SQL.Add('   (                                                                  ');
    Query.SQL.Add('     (tb_produto_composicao.prdc_produto = :prdc_produto)             ');
    Query.SQL.Add('   )                                                                  ');

    Query.ParamByName('prdc_produto').AsInteger := pProduto;
    Query.Open();
    Result := Query.FieldByName('total').AsCurrency;

  finally
    FreeAndNil(Query);
  end;
end;

class function TProdutoPreco.RetornarValorUnitario(pProduto, pTabela: integer;
  pTipoTabela, pUn: string; pData: TDate; pQtde, pValorTabela: Currency;
  pTipoPreco: String; pValorSabor: Currency; pConsideraPromocao,
  pComFormaPgto: Boolean): TValorUnitario;
// pTipoPreco V = Venda, C = CUSTO'
var
  vValorPromQtde, vValorProdutoTabela: Currency;
  vValorUnitario: TValorUnitario;
  vObjProduto: TProduto;
  vObjProdutoUn: TProdutoUnidade;
//  vObjMoeda: TMoeda;
  vTabelaPreco : TTabelaPreco;
  vNaoAplicarPromocao: string;
begin
  // 1º - Verificar Conversóo Unidade
  // 2? - Verifica promoção por quantidade
  // 3? - Verifica Promoção por data
  // 4? - Verifica Promoção por encarte
  // 5º - Verifica se produto existe na tabela de preço
  // 6? - Se produto não existir na tabela faz calculo com valor da capa da Tabela
  // 7? - Se não encontrar nenhuma das opções acima retorna valor do cadastro.

{  vObjProdutoUn := UClassProduto.RetornarDadosProdutoUnidade(pProduto, pUn, 'V');
  vObjProduto := UClassProduto.RetornarDadosProdutoVenda(pProduto);

  //Busco pra saber se pode aplicar o preço da promoção
  //S = não aplica
  //N = aplica
  vTabelaPreco := UClassTabelaPreco.RetornaDadosTabelaPreco(pTabela);
  try
    if ((vTabelaPreco.TbpId > 0) and (vTabelaPreco.TbpStatus <> 'I')) then
      vNaoAplicarPromocao := vTabelaPreco.TbpNaoAplicarPromocao
    else
      vNaoAplicarPromocao := 'N';
  finally
    freeAndNil(vTabelaPreco);
  end;

  try
    // se existe valor Sabor alimenta o preço de venda do produto com esse valor
    if (pValorSabor > 0) then
      vObjProduto.PrdPrecoVenda := pValorSabor;

    // Promoção por qtde só se não for conversão de unidade e não for preço de custo
    if (not(vObjProdutoUn.PrduSequencia > 0)) and (pTipoPreco <> 'C') and (pTipoPreco <> 'O') then
    begin
      if (vNaoAplicarPromocao = 'N') then
      begin
        if (pQtde > 0) and (pConsideraPromocao) then
        begin
          vValorUnitario := TProdutoPreco.VerificarPromocaoQtde(pProduto, pQtde, vObjProduto);
          if (vValorUnitario.pStatusValor <> '') then
          begin
            Result := vValorUnitario;
            exit;
          end;
        end;
      end;
    end;
    // Promoção por Data só se não for conversão de unidade
    if not(vObjProdutoUn.PrduSequencia > 0) and (pTipoPreco <> 'C') and (pTipoPreco <> 'O') and (pConsideraPromocao) then
    begin
      if (vNaoAplicarPromocao = 'N') then
      begin
        vValorUnitario := TProdutoPreco.VerificarPromocaoData(vObjProduto);
        if (vValorUnitario.pStatusValor <> '') then
        begin
          Result := vValorUnitario;
          exit;
        end;
      end;
    end;
    // Promoção por encarte
    if (pTipoPreco <> 'C') and (pTipoPreco <> 'O') and (pConsideraPromocao) then
    begin
      //Verifico o produto
      if (vNaoAplicarPromocao = 'N') then
      begin
        vValorUnitario := TProdutoPreco.VerificarPromocaoEncarte(pData, vObjProduto, pQtde, pUn, pComFormaPgto);

        if (vValorUnitario.pStatusValor <> '') then
        begin
          Result := vValorUnitario;
          exit;
        end;
      end;
    end;

    if (pTabela > 0) then
    begin
      if (vObjProdutoUn.PrduSequencia > 0) then
      begin
        vObjProduto.PrdPrecoCompra := vObjProdutoUn.PrduPrecoCompra;
        vObjProduto.PrdPrecoCusto := vObjProdutoUn.PrduPrecoCusto;
        vObjProduto.PrdPrecoVenda := vObjProdutoUn.PrduPrecoVenda;
      end;

      vValorUnitario := TProdutoPreco.VerificarTabelaPreco(vObjProduto, pTabela, pTipoTabela, pUn, pValorTabela, pTipoPreco);
      if (vValorUnitario.pStatusValor <> '') then
      begin
        Result := vValorUnitario;
        exit;
      end;
    end;

    if (vObjProdutoUn.PrduSequencia > 0) then
    begin
      vValorUnitario.pValorUnitario := iif((pTipoPreco = 'C'), vObjProdutoUn.PrduPrecoCusto, iif((pTipoPreco = 'O'), vObjProdutoUn.PrduPrecoCompra, vObjProdutoUn.PrduPrecoVenda));
      vValorUnitario.pStatusValor := iif((pTipoPreco = 'C'), 'C',iif((pTipoPreco = 'O'), 'O', 'U'));
      Result := vValorUnitario;
      exit;
    end;

    vValorUnitario.pValorUnitario := iif((pTipoPreco = 'C'), vObjProduto.PrdPrecoCusto, iif((pTipoPreco = 'O'),  vObjProduto.PrdPrecoCompra, vObjProduto.PrdPrecoVenda));

    vValorUnitario.pStatusValor := iif((pTipoPreco = 'C'), 'C',iif((pTipoPreco = 'O'), 'O', 'N'));

  finally
    if (vObjProduto.PrdMoeda > 1) then
    begin
      vObjMoeda := UClassMoeda.RetornarDadosMoeda(vObjProduto.PrdMoeda);
      try
        vValorUnitario.pValorUnitario := TGlobal.GetInstance.Arredondar((vObjProduto.PrdPrecoVenda * vObjMoeda.MdValor), vObjMoeda.MdCasasDecimais);
      finally
        FreeAndNil(vObjMoeda);
      end;
    end;
    FreeAndNil(vObjProduto);
    FreeAndNil(vObjProdutoUn);
  end;

  Result := vValorUnitario;    }
end;

class function TProdutoPreco.RetornarValorUnitarioItemKit(pProdutoKit,
  pProduto: integer; pQtde, pUnitarioKit: Currency): Currency;
var
  vProduto: TProduto;
  vTotalItem, vValorTotalKit, vPorcentagem: Currency;

begin
  vValorTotalKit := TProdutoPreco.RetornarValorTotalComposicaoKit(pProdutoKit);
  vProduto := UClassProduto.RetornarDadosProduto(pProduto);
  try
    vTotalItem := TGlobal.GetInstance.Arredondar((pQtde * vProduto.PrdPrecoVenda), 4);

    vPorcentagem := TGlobal.GetInstance.Arredondar((vTotalItem * 100 / vValorTotalKit), 4);

    Result := TGlobal.GetInstance.Arredondar(((pUnitarioKit * vPorcentagem / 100) / pQtde), 4);
  finally
    FreeAndNil(vProduto);
  end;
end;

class function TProdutoPreco.VerificarPromocaoData(
  pProduto: TProduto): TValorUnitario;
var
  vValorUnitario: TValorUnitario;
begin
//  vValorUnitario.pStatusValor := '';
//  vValorUnitario.pValorUnitario := 0;
//  // 2? - Verifica Promoção por data
//  if (pProduto.PrdDtIniProm <= getDate) and (getDate <= pProduto.PrdDtFimProm) then
//  begin
//    if (pProduto.PrdTipoValorProm = 'P') then
//    begin
//      vValorUnitario.pValorUnitario := TGlobal.GetInstance.Arredondar((pProduto.PrdPrecoVenda * (100 - pProduto.PrdValorProm) / 100), pProduto.PrdCasasDecimaisPreco);
//      vValorUnitario.pValorUnitario :=  ArredondarPreco(vValorUnitario.pValorUnitario);
//    end
//    else
//      vValorUnitario.pValorUnitario := pProduto.PrdValorProm;
//
//    vValorUnitario.pStatusValor := 'D';
//  end;
//  Result := vValorUnitario;
end;

class function TProdutoPreco.VerificarPromocaoEncarte(pDataVenda: TDate;
  pProduto: TProduto; pQtde: Currency; pUnid: string;
  pComFormaPgto: boolean): TValorUnitario;
var
  vValorUnitario: TValorUnitario;
  vEncarte: TPromocaoEnc;
  vEncarteQtde: TPromocaoEnc;
begin
  vValorUnitario.pStatusValor := '';
  vValorUnitario.pValorUnitario := 0;

  // 3? - Verifica Promoção por encarte
  try
    //Por  produto
    vEncarte := TPromocaoEnc.RetornarDadosEncarte(pDataVenda,
                                                  pProduto.PrdId,
                                                  pUnid,
                                                  0,
                                                  0,
                                                  pComFormaPgto);
    if (vEncarte.PrceId > 0) then
      exit;


    //Por SubGrupo
    if (pProduto.PrdSubGrupo > 0) then
    begin
      vEncarte := TPromocaoEnc.RetornarDadosEncarte(pDataVenda,
                                                    0,
                                                    EmptyStr,
                                                    pProduto.PrdSubGrupo,
                                                    0,
                                                    pComFormaPgto);
    end;
    if (vEncarte.PrceId > 0) then
      exit;

    //Por Grupo
    if (pProduto.PrdGrupo > 0) then
    begin
      vEncarte := TPromocaoEnc.RetornarDadosEncarte(pDataVenda,
                                                    0,
                                                    EmptyStr,
                                                    0,
                                                    pProduto.PrdGrupo,
                                                    pComFormaPgto);
    end;
    if (vEncarte.PrceId > 0) then
      exit;

  finally
    if (vEncarte.PrceId > 0) then
    begin
      //Aqui verifico se tem encarte por qtde e por período
      vEncarteQtde := TPromocaoEnc.RetornarDadosEncarteQtde(vEncarte.PrceId, pQtde);

      if (vEncarteQtde.PrcqVlrQtde > 0) then
      begin
        vEncarte.PrceTipoValor := vEncarteQtde.PrcqTpVlrQtde;
        vEncarte.PrceValor := vEncarteQtde.PrcqVlrQtde;

      end;

      if (vEncarte.PrceTipoValor = 'P') then
      begin
        vValorUnitario.pValorUnitario := TGlobal.GetInstance.Arredondar((pProduto.PrdPrecoVenda * (100 - vEncarte.PrceValor) / 100), pProduto.PrdCasasDecimaisPreco);
        vValorUnitario.pValorUnitario :=  ArredondarPreco(vValorUnitario.pValorUnitario);
      end
      else
        vValorUnitario.pValorUnitario := vEncarte.PrceValor;

      if vValorUnitario.pValorUnitario > 0 then
         vValorUnitario.pStatusValor := 'P';
    end;

    Result := vValorUnitario;
  end;
end;

class function TProdutoPreco.VerificarPromocaoQtde(pProduto: integer;
  pQtde: Currency; vObjProduto: TProduto): TValorUnitario;
var
  vValorUnitario: TValorUnitario;
  vValorPromQtde: Currency;
begin
  vValorUnitario.pStatusValor := '';
  vValorUnitario.pValorUnitario := 0;
  if (pQtde > 0) then
  begin
    vValorPromQtde := TProdutoPreco.RetornarPromocaoQtde(pProduto, pQtde,vObjProduto);
    if (vValorPromQtde > 0) then
    begin
      vValorUnitario.pValorUnitario := vValorPromQtde;
      vValorUnitario.pStatusValor := 'Q';
    end;
  end;
  Result := vValorUnitario;
end;

class function TProdutoPreco.VerificarSeTemPromocaoEncarte(pDataVenda: TDate;
  pProduto: TProduto; pQtde: Currency; pUnid: string;
  pComFormaPgto: boolean): Integer;
var
  vEncarte: TPromocaoEnc;
  vEncarteQtde: TPromocaoEnc;
begin
  Result := 0;
  // 3? - Verifica Promoção por encarte
  try
    //Por  produto
    vEncarte := TPromocaoEnc.RetornarDadosEncarte(pDataVenda,
                                                  pProduto.PrdId,
                                                  pUnid,
                                                  0,
                                                  0,
                                                  pComFormaPgto);
    if (vEncarte.PrceId > 0) then
      exit;


    //Por SubGrupo
    if (pProduto.PrdSubGrupo > 0) then
    begin
      vEncarte := TPromocaoEnc.RetornarDadosEncarte(pDataVenda,
                                                    0,
                                                    EmptyStr,
                                                    pProduto.PrdSubGrupo,
                                                    0,
                                                    pComFormaPgto);
    end;
    if (vEncarte.PrceId > 0) then
      exit;

    //Por Grupo
    if (pProduto.PrdGrupo > 0) then
    begin
      vEncarte := TPromocaoEnc.RetornarDadosEncarte(pDataVenda,
                                                    0,
                                                    EmptyStr,
                                                    0,
                                                    pProduto.PrdGrupo,
                                                    pComFormaPgto);
    end;
    if (vEncarte.PrceId > 0) then
      exit;

  finally
    if (vEncarte.PrceId > 0) then
      Result := 1;
  end;
end;

class function TProdutoPreco.VerificarTabelaPreco(pProduto: TProduto;
  pTabela: integer; pTipoTabela, pUn: string; pValorTabela: Currency;
  pTipoPreco: String): TValorUnitario;
var
  vValorUnitario: TValorUnitario;
  vValorProdutoTabela, vPrecoBase: Currency;
begin
  vValorUnitario.pStatusValor := '';
  vValorUnitario.pValorUnitario := 0;
  vValorProdutoTabela := UClassTabelaPreco.RetornarValorProdutoTabela(pTabela, pProduto.PrdID, pUn);
  if (vValorProdutoTabela > 0) then
  begin
    vValorUnitario.pValorUnitario := vValorProdutoTabela;
    vValorUnitario.pStatusValor := 'T';
  end
  else if (pValorTabela > 0) then
  begin
    //Por causa da transferencia entre empresas precisei modificar pra pegar o custoliq  Adriano
    // vPrecoBase := iif((pTipoPreco = 'C'), pProduto.PrdPrecoCusto, pProduto.PrdPrecoVenda);

    if (pTipoPreco = 'C') then
      vPrecoBase := pProduto.PrdPrecoCusto    //Preço custo
    else
    if (pTipoPreco = 'V') then
      vPrecoBase := pProduto.PrdPrecoVenda    //Preço venda
    else
    if (pTipoPreco = 'O') then
    begin
      if (pProduto.PrdPrecoCompra > 0) then
        vPrecoBase := pProduto.PrdPrecoCompra //Preço compra
      else
        vPrecoBase := pProduto.PrdPrecoCusto;  //Preço custo
    end;

    if (pTipoTabela = 'A') then
    begin
      pProduto.PrdPrecoVenda := TGlobal.GetInstance.Arredondar((vPrecoBase + (vPrecoBase * (pValorTabela / 100))), pProduto.PrdCasasDecimaisPreco);
      pProduto.PrdPrecoVenda := ArredondarPreco(pProduto.PrdPrecoVenda);
    end
    else
    begin
      pProduto.PrdPrecoVenda := TGlobal.GetInstance.Arredondar((vPrecoBase - (vPrecoBase * (pValorTabela / 100))), pProduto.PrdCasasDecimaisPreco);
      pProduto.PrdPrecoVenda := ArredondarPreco(pProduto.PrdPrecoVenda);
    end;

    vValorUnitario.pValorUnitario := pProduto.PrdPrecoVenda;
    vValorUnitario.pStatusValor := 'T';
  end;
  Result := vValorUnitario;
end;

end.

