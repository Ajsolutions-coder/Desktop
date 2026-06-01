unit UClassCupomExpresso;

interface

uses
  UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, UDMCupomExpresso,
  Vcl.Dialogs, Vcl.Controls, System.StrUtils, Forms, frxClass, frxPrinter, ACBrDFeUtil,
  ACBrECF, ACBrDeviceSerial, ACBrBal, Math, System.Classes;

type
  TParametrosNotaFiscal = record
    AID: Integer;
    ANFCe: String;
    ASerie: Integer;
    AAcaoNota: string;
    ALote: string;
    AEmpresa: Integer;
    ACliente: Integer;
    AVendedor: Integer;
    ATabelaPreco: Integer;
  end;

type
  TCupomExpresso = class
  public type
    TModoSelecaoProduto = (spEstoque, spPrecoAproximado, spAleatorio);

  public
    class procedure AbrirListaFormaPagto;
    class procedure AbrirListaOrcamento(const pID: integer);
    class procedure FecharTabelas;

    class procedure GerarItensPorValor(const AValorDesejado: Currency;
      const AModo: TModoSelecaoProduto; const AOrigem: String = ''; const ALimparTabela: Boolean = True);
    class procedure AdicionarItens(const ARestante: Currency; var ASeq: Integer);
    class function TotalItensSelecionados: Currency;
    class function ContarProdutosDiferentes: Integer;
    class function CalcularDesconto(const AValorDesejado: Currency): Currency;
    class function ProdutoPermitidoCupomExpresso(const AProduto: Integer): Boolean;
    class procedure AjustarItemParaFecharValor(const AValorDesejado: Currency);

    class procedure AcrescentarItensNaVenda(const AOrcamento: Integer; const AOrigem: string = '');
    class procedure MontarCupomExpresso(const AValorDesejado: Currency;
      const AModo: TModoSelecaoProduto; const AOrcamento: Integer = 0; const AOrigem: string = '');
    class procedure FecharValorRestante(const ARestante: Currency; var ASeq: Integer);

    class function GerarNotaFiscal(const AParam: TParametrosNotaFiscal): Integer;
    class procedure GerarNotaFiscalItens;
    class procedure EmitirNFCe(const AParam: TParametrosNotaFiscal);
    class procedure GerarFinanceiro;
  end;

implementation

uses
  UClassNotaFiscalEmitida, UDMNFCe, UManNotaFiscalEmitida, ULoadingNFe, UDMNotaFiscalEmitida,
  UClassNaturezaOperacao, UClassCidade, UClassProdutoTributacao, UClassProduto,
  UClassCliente, UClassNCMTributoMsg, UClassNCMGrupo, UClassVendedor;

{ TCupomExpresso }

class function TCupomExpresso.ProdutoPermitidoCupomExpresso(const AProduto: Integer): Boolean;
var
  Qry: TFDQuery;
begin
  Result := False;

  if AProduto <= 0 then
    Exit;

  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := DMBase.fdconBase;
    Qry.Transaction := DMBase.fdtrnsBase;

    Qry.SQL.Clear;
    Qry.SQL.Add('select first 1');
    Qry.SQL.Add('    p.prd_id');
    Qry.SQL.Add('from tb_produto p');
    Qry.SQL.Add('where p.prd_empresa = :emp');
    Qry.SQL.Add('  and p.prd_id = :prd_id');
    Qry.SQL.Add('  and coalesce(p.prd_cupom_expresso, ''N'') = ''S''');

    Qry.ParamByName('emp').AsInteger := TGlobal.GetInstance.EmpId;
    Qry.ParamByName('prd_id').AsInteger := AProduto;
    Qry.Open;

    Result := not Qry.IsEmpty;
  finally
    FreeAndNil(Qry);
  end;
end;

class procedure TCupomExpresso.AbrirListaFormaPagto;
begin
  DMCupomExpresso.fdqryLISTA_FORMA_PGTO.Close;
  DMCupomExpresso.fdqryLISTA_FORMA_PGTO.ParamByName('fpg_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomExpresso.fdqryLISTA_FORMA_PGTO.Open;
end;

class procedure TCupomExpresso.AbrirListaOrcamento(const pID: integer);
begin
  DMCupomExpresso.fdqryORCAMENTO_ITEM.Close;
  DMCupomExpresso.fdqryORCAMENTO_ITEM.ParamByName('empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMCupomExpresso.fdqryORCAMENTO_ITEM.ParamByName('id_venda').AsInteger := pID;
  DMCupomExpresso.fdqryORCAMENTO_ITEM.Open;
end;

class procedure TCupomExpresso.AcrescentarItensNaVenda(const AOrcamento: Integer; const AOrigem: string = '');
var
  vSeq: Integer;
  vQuantidade: Double;
  vValorTotal: Currency;
  vValorUnitario: Currency;
  vProduto: Integer;
begin
  if AOrcamento > 0 then
    AbrirListaOrcamento(AOrcamento);

  if not (DMCupomExpresso.fdqryORCAMENTO_ITEM.Active) or (DMCupomExpresso.fdqryORCAMENTO_ITEM.IsEmpty) then
    Exit;

  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Open;

  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Last;
  vSeq := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_SEQUENCIAL').AsInteger;

  DMCupomExpresso.fdqryORCAMENTO_ITEM.DisableControls;
  try
    DMCupomExpresso.fdqryORCAMENTO_ITEM.First;

    while not DMCupomExpresso.fdqryORCAMENTO_ITEM.Eof do
    begin
      vProduto := DMCupomExpresso.fdqryORCAMENTO_ITEM.FieldByName('ORCI_PRODUTO').AsInteger;

      // Nova regra:
      // Produto marcado como PRD_CUPOM_EXPRESSO = 'N' não entra no Cupom Expresso.
      if not ProdutoPermitidoCupomExpresso(vProduto) then
      begin
        DMCupomExpresso.fdqryORCAMENTO_ITEM.Next;
        Continue;
      end;

      vQuantidade := DMCupomExpresso.fdqryORCAMENTO_ITEM.FieldByName('ORCI_QUANTIDADE').AsFloat;
      vValorTotal := DMCupomExpresso.fdqryORCAMENTO_ITEM.FieldByName('ORCI_VALOR_TOTAL').AsCurrency;
      vValorUnitario := IfThen(vQuantidade > 0, vValorTotal / vQuantidade, 0);

      Inc(vSeq);
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Append;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_SEQUENCIAL').AsInteger := vSeq;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRODUTO').AsInteger := vProduto;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_DESCRICAO').AsString := DMCupomExpresso.fdqryORCAMENTO_ITEM.FieldByName('PRD_DESCRICAO').AsString;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_UNIDADE').AsString := DMCupomExpresso.fdqryORCAMENTO_ITEM.FieldByName('ORCI_UNIDADE').AsString;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_QUANTIDADE').AsFloat := vQuantidade;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_UNITARIO').AsCurrency := SimpleRoundTo(vValorUnitario, -2);
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRECO_PRODUTO').AsCurrency := DMCupomExpresso.fdqryORCAMENTO_ITEM.FieldByName('ORCI_VALOR_UNITARIO').AsCurrency;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency := SimpleRoundTo(vValorTotal, -2);
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_ORIGEM').AsString := AOrigem;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Post;

      DMCupomExpresso.fdqryORCAMENTO_ITEM.Next;
    end;
  finally
    DMCupomExpresso.fdqryORCAMENTO_ITEM.EnableControls;
  end;
end;

class procedure TCupomExpresso.AdicionarItens(const ARestante: Currency; var ASeq: Integer);
begin
  FecharValorRestante(ARestante, ASeq);
end;

class function TCupomExpresso.CalcularDesconto(const AValorDesejado: Currency): Currency;
begin
  Result := SimpleRoundTo(Max(0, TotalItensSelecionados - AValorDesejado), -2);
end;

class procedure TCupomExpresso.FecharTabelas;
begin
  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Close;
  DMCupomExpresso.fdqryLISTA_FORMA_PGTO.Close;
  DMCupomExpresso.fdqryORCAMENTO_ITEM.Close;
end;

class procedure TCupomExpresso.FecharValorRestante(const ARestante: Currency; var ASeq: Integer);
var
  qryAux: TFDQuery;
  vPreco: Currency;
begin
  if ARestante <= 0.01 then
    Exit;

  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Open;

  qryAux := TFDQuery.Create(nil);
  try
    qryAux.Connection := DMBase.fdconBase;
    qryAux.Transaction := DMBase.fdtrnsBase;

    qryAux.SQL.Clear;
    qryAux.SQL.Add('select first 1');
    qryAux.SQL.Add('    p.prd_id,');
    qryAux.SQL.Add('    p.prd_descricao,');
    qryAux.SQL.Add('    p.prd_un_venda,');
    qryAux.SQL.Add('    p.prd_preco_venda,');
    qryAux.SQL.Add('    p.prd_estoque_nf');
    qryAux.SQL.Add('from tb_produto p');
    qryAux.SQL.Add('where p.prd_empresa = :emp');
    qryAux.SQL.Add('  and coalesce(p.prd_estoque_nf, 0) > 0');
    qryAux.SQL.Add('  and coalesce(p.prd_preco_venda, 0) > 0');
    qryAux.SQL.Add('  and coalesce(p.prd_status, ''A'') <> ''I''');
    qryAux.SQL.Add('  and coalesce(p.prd_cupom_expresso, ''N'') = ''S''');
    qryAux.SQL.Add('  and p.prd_preco_venda >= :valor');
    qryAux.SQL.Add('  and (p.prd_preco_venda * 0.90) <= :valor');
    qryAux.SQL.Add('order by p.prd_preco_venda asc');

    qryAux.ParamByName('emp').AsInteger := TGlobal.GetInstance.EmpId;
    qryAux.ParamByName('valor').AsCurrency := ARestante;
    qryAux.Open;

    if qryAux.IsEmpty then
      Exit;

    vPreco := qryAux.FieldByName('PRD_PRECO_VENDA').AsCurrency;

    Inc(ASeq);

    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Append;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_SEQUENCIAL').AsInteger := ASeq;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRODUTO').AsInteger := qryAux.FieldByName('PRD_ID').AsInteger;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_DESCRICAO').AsString := qryAux.FieldByName('PRD_DESCRICAO').AsString;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_UNIDADE').AsString := qryAux.FieldByName('PRD_UN_VENDA').AsString;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_QUANTIDADE').AsFloat := 1;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_UNITARIO').AsCurrency := vPreco;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRECO_PRODUTO').AsCurrency := vPreco;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency := vPreco;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_ORIGEM').AsString := 'GERADO';
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Post;

  finally
    qryAux.Free;
  end;
end;

class procedure TCupomExpresso.GerarItensPorValor(const AValorDesejado: Currency;
  const AModo: TModoSelecaoProduto; const AOrigem: String = ''; const ALimparTabela: Boolean = True);
type
  TProdutoCupom = record
    Produto: Integer;
    Descricao: string;
    Unidade: string;
    PrecoVenda: Currency;
    Estoque: Double;
  end;
var
  qryProdutos: TFDQuery;
  vProdutos: array of TProdutoCupom;
  vQtdSelecionada: array of Integer;
  vSeq: Integer;
  vLimiteBruto: Currency;

  procedure CarregarProdutos;
  var
    vIdx: Integer;
  begin
    SetLength(vProdutos, 0);

    qryProdutos.Close;
    qryProdutos.SQL.Clear;
    qryProdutos.SQL.Add('select first 500');
    qryProdutos.SQL.Add('    p.prd_id,');
    qryProdutos.SQL.Add('    p.prd_descricao,');
    qryProdutos.SQL.Add('    p.prd_un_venda,');
    qryProdutos.SQL.Add('    p.prd_preco_venda,');
    qryProdutos.SQL.Add('    p.prd_estoque_nf');
    qryProdutos.SQL.Add('from tb_produto p');
    qryProdutos.SQL.Add('where p.prd_empresa = :emp');
    qryProdutos.SQL.Add('  and coalesce(p.prd_estoque_nf, 0) >= 1');
    qryProdutos.SQL.Add('  and coalesce(p.prd_preco_venda, 0) > 0');
    qryProdutos.SQL.Add('  and coalesce(p.prd_status, ''A'') <> ''I''');
    qryProdutos.SQL.Add('  and coalesce(p.prd_cupom_expresso, ''N'') = ''S''');
    qryProdutos.SQL.Add('  and p.prd_preco_venda <= :limite_bruto');

    if AModo = spEstoque then
      qryProdutos.SQL.Add('order by p.prd_estoque_nf desc, p.prd_preco_venda desc')
    else if AModo = spPrecoAproximado then
      qryProdutos.SQL.Add('order by p.prd_preco_venda desc')
    else
      qryProdutos.SQL.Add('order by p.prd_preco_venda desc, p.prd_id');

    qryProdutos.ParamByName('emp').AsInteger := TGlobal.GetInstance.EmpId;
    qryProdutos.ParamByName('limite_bruto').AsCurrency := vLimiteBruto;
    qryProdutos.Open;

    qryProdutos.First;
    while not qryProdutos.Eof do
    begin
      vIdx := Length(vProdutos);
      SetLength(vProdutos, vIdx + 1);

      vProdutos[vIdx].Produto    := qryProdutos.FieldByName('PRD_ID').AsInteger;
      vProdutos[vIdx].Descricao  := qryProdutos.FieldByName('PRD_DESCRICAO').AsString;
      vProdutos[vIdx].Unidade    := qryProdutos.FieldByName('PRD_UN_VENDA').AsString;
      vProdutos[vIdx].PrecoVenda := qryProdutos.FieldByName('PRD_PRECO_VENDA').AsCurrency;
      vProdutos[vIdx].Estoque    := qryProdutos.FieldByName('PRD_ESTOQUE_NF').AsFloat;

      qryProdutos.Next;
    end;
  end;

  procedure EmbaralharProdutos;
  var
    I, J: Integer;
    Tmp: TProdutoCupom;
  begin
    if Length(vProdutos) <= 1 then
      Exit;

    Randomize;

    for I := High(vProdutos) downto 1 do
    begin
      J := Random(I + 1);
      Tmp := vProdutos[I];
      vProdutos[I] := vProdutos[J];
      vProdutos[J] := Tmp;
    end;
  end;

  function TotalBrutoSelecionado: Currency;
  var
    I: Integer;
  begin
    Result := 0;

    for I := 0 to High(vProdutos) do
    begin
      if vQtdSelecionada[I] > 0 then
        Result := Result + SimpleRoundTo(vProdutos[I].PrecoVenda * vQtdSelecionada[I], -2);
    end;

    Result := SimpleRoundTo(Result, -2);
  end;

  function ProdutosDiferentesSelecionados: Integer;
  var
    I: Integer;
  begin
    Result := 0;

    for I := 0 to High(vQtdSelecionada) do
    begin
      if vQtdSelecionada[I] > 0 then
        Inc(Result);
    end;
  end;

  function PodeAdicionarProduto(const AIndice: Integer; const ATotalAtual: Currency): Boolean;
  begin
    Result := False;

    if AIndice < 0 then
      Exit;

    if AIndice > High(vProdutos) then
      Exit;

    if vProdutos[AIndice].PrecoVenda <= 0 then
      Exit;

    if vQtdSelecionada[AIndice] >= Trunc(vProdutos[AIndice].Estoque) then
      Exit;

    if SimpleRoundTo(ATotalAtual + vProdutos[AIndice].PrecoVenda, -2) > vLimiteBruto then
      Exit;

    Result := True;
  end;

  function EscolherProximoProduto(const ATotalAtual: Currency; const AMinProdutosDiferentes: Integer): Integer;
  var
    I: Integer;
    vRestante: Currency;
    vMelhorPreco: Currency;
    vMelhorEstoque: Double;
    vPrecisaProdutoDiferente: Boolean;
  begin
    Result := -1;

    vRestante := SimpleRoundTo(AValorDesejado - ATotalAtual, -2);
    vPrecisaProdutoDiferente := ProdutosDiferentesSelecionados < AMinProdutosDiferentes;

    // ============================================================
    // [F7] MAIOR ESTOQUE
    // Aqui o critério principal é ESTOQUE, não preço.
    // Vai pegando o produto com maior estoque e aumentando quantidade,
    // respeitando o limite bruto e sem repetir produto em outra linha.
    // ============================================================
    if AModo = spEstoque then
    begin
      vMelhorEstoque := -1;
      vMelhorPreco := 0;

      for I := 0 to High(vProdutos) do
      begin
        // Enquanto precisa ter produtos diferentes,
        // não deixa aumentar quantidade de produto já escolhido.
        if vPrecisaProdutoDiferente and (vQtdSelecionada[I] > 0) then
          Continue;

        if not PodeAdicionarProduto(I, ATotalAtual) then
          Continue;

        // Prioridade 1: maior estoque
        // Prioridade 2: maior preço, em caso de empate no estoque
        if (vProdutos[I].Estoque > vMelhorEstoque) or
           ((vProdutos[I].Estoque = vMelhorEstoque) and (vProdutos[I].PrecoVenda > vMelhorPreco)) then
        begin
          Result := I;
          vMelhorEstoque := vProdutos[I].Estoque;
          vMelhorPreco := vProdutos[I].PrecoVenda;
        end;
      end;

      Exit;
    end;

    // ============================================================
    // [F8] PREÇO VENDA APROXIMADO / [F9] ALEATÓRIO
    // Mantém a lógica anterior para essas opções.
    // ============================================================

    // 1) Primeiro tenta escolher um produto que já faça o total bater ou passar,
    // sem passar do limite bruto permitido.
    vMelhorPreco := 0;

    for I := 0 to High(vProdutos) do
    begin
      if vPrecisaProdutoDiferente and (vQtdSelecionada[I] > 0) then
        Continue;

      if not PodeAdicionarProduto(I, ATotalAtual) then
        Continue;

      if (vProdutos[I].PrecoVenda >= vRestante) and
         (SimpleRoundTo(ATotalAtual + vProdutos[I].PrecoVenda, -2) <= vLimiteBruto) then
      begin
        if (Result = -1) or (vProdutos[I].PrecoVenda < vMelhorPreco) then
        begin
          Result := I;
          vMelhorPreco := vProdutos[I].PrecoVenda;
        end;
      end;
    end;

    if Result >= 0 then
      Exit;

    // 2) Se ainda falta bastante, pega o maior produto possível sem passar do restante.
    vMelhorPreco := 0;

    for I := 0 to High(vProdutos) do
    begin
      if vPrecisaProdutoDiferente and (vQtdSelecionada[I] > 0) then
        Continue;

      if not PodeAdicionarProduto(I, ATotalAtual) then
        Continue;

      if vProdutos[I].PrecoVenda <= vRestante then
      begin
        if vProdutos[I].PrecoVenda > vMelhorPreco then
        begin
          Result := I;
          vMelhorPreco := vProdutos[I].PrecoVenda;
        end;
      end;
    end;

    if Result >= 0 then
      Exit;

    // 3) Última tentativa: pega qualquer produto que caiba no limite bruto.
    for I := 0 to High(vProdutos) do
    begin
      if vPrecisaProdutoDiferente and (vQtdSelecionada[I] > 0) then
        Continue;

      if PodeAdicionarProduto(I, ATotalAtual) then
      begin
        Result := I;
        Exit;
      end;
    end;
  end;

  function TentarMontarCupom(const AMinProdutosDiferentes: Integer): Boolean;
  var
    I: Integer;
    vTotalAtual: Currency;
    vIndiceProduto: Integer;
    vTentativas: Integer;
    vQtdAdicionar: Integer;
    vQtdDisponivel: Integer;
    vQtdNecessaria: Integer;
    vQtdTeste: Integer;
    vPrecisaProdutoDiferente: Boolean;

    function SimularFechaComQuantidade(const AIndiceProduto, AQtd: Integer; const ATotalAtual: Currency): Boolean;
    var
      vTotalBruto: Currency;
    begin
      Result := False;

      if AQtd <= 0 then
        Exit;

      vTotalBruto := SimpleRoundTo(
        ATotalAtual + (vProdutos[AIndiceProduto].PrecoVenda * AQtd),
        -2
      );

      Result :=
        (vTotalBruto >= AValorDesejado) and
        (vTotalBruto <= vLimiteBruto);
    end;

  begin
    Result := False;

    SetLength(vQtdSelecionada, Length(vProdutos));

    for I := 0 to High(vQtdSelecionada) do
      vQtdSelecionada[I] := 0;

    vTotalAtual := 0;
    vTentativas := 0;

    while vTentativas < 300 do
    begin
      Inc(vTentativas);

      if (vTotalAtual >= AValorDesejado) and
         (vTotalAtual <= vLimiteBruto) and
         (ProdutosDiferentesSelecionados >= AMinProdutosDiferentes) then
      begin
        Result := True;
        Exit;
      end;

      if vTotalAtual >= vLimiteBruto then
        Break;

      vIndiceProduto := EscolherProximoProduto(vTotalAtual, AMinProdutosDiferentes);

      if vIndiceProduto < 0 then
        Break;

      vQtdDisponivel := Trunc(vProdutos[vIndiceProduto].Estoque) - vQtdSelecionada[vIndiceProduto];

      if vQtdDisponivel <= 0 then
        Continue;

      vPrecisaProdutoDiferente := ProdutosDiferentesSelecionados < AMinProdutosDiferentes;

      // Enquanto precisa de variedade, coloca só 1 unidade
      // para garantir pelo menos 2 produtos diferentes.
      if vPrecisaProdutoDiferente and (vQtdSelecionada[vIndiceProduto] = 0) then
        vQtdAdicionar := 1
      else
      begin
        // Calcula a quantidade para chegar no valor desejado,
        // sem jogar direto até o limite bruto.
        vQtdNecessaria := Ceil((AValorDesejado - vTotalAtual) / vProdutos[vIndiceProduto].PrecoVenda);

        if vQtdNecessaria < 1 then
          vQtdNecessaria := 1;

        if vQtdNecessaria > vQtdDisponivel then
          vQtdNecessaria := vQtdDisponivel;

        vQtdAdicionar := 0;

        // Testa a quantidade necessária e pequenas variações.
        // Isso evita cair em total que depois não fecha por arredondamento.
        for vQtdTeste := vQtdNecessaria to vQtdNecessaria + 10 do
        begin
          if vQtdTeste > vQtdDisponivel then
            Break;

          if SimularFechaComQuantidade(vIndiceProduto, vQtdTeste, vTotalAtual) then
          begin
            vQtdAdicionar := vQtdTeste;
            Break;
          end;
        end;

        // Se ainda não fecha, adiciona uma unidade e continua tentando.
        if vQtdAdicionar <= 0 then
          vQtdAdicionar := 1;
      end;

      if vQtdAdicionar > vQtdDisponivel then
        vQtdAdicionar := vQtdDisponivel;

      if SimpleRoundTo(vTotalAtual + (vProdutos[vIndiceProduto].PrecoVenda * vQtdAdicionar), -2) > vLimiteBruto then
      begin
        vQtdAdicionar := Trunc((vLimiteBruto - vTotalAtual) / vProdutos[vIndiceProduto].PrecoVenda);

        if vQtdAdicionar <= 0 then
          Break;
      end;

      vQtdSelecionada[vIndiceProduto] := vQtdSelecionada[vIndiceProduto] + vQtdAdicionar;

      vTotalAtual := SimpleRoundTo(
        vTotalAtual + (vProdutos[vIndiceProduto].PrecoVenda * vQtdAdicionar),
        -2
      );
    end;
  end;

  procedure InserirProdutoSelecionado(const AIndiceProduto: Integer; const AQuantidade: Integer);
  var
    vTotalItem: Currency;
  begin
    if AQuantidade <= 0 then
      Exit;

    Inc(vSeq);

    vTotalItem := SimpleRoundTo(vProdutos[AIndiceProduto].PrecoVenda * AQuantidade, -2);

    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Append;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_SEQUENCIAL').AsInteger := vSeq;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRODUTO').AsInteger := vProdutos[AIndiceProduto].Produto;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_DESCRICAO').AsString := vProdutos[AIndiceProduto].Descricao;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_UNIDADE').AsString := vProdutos[AIndiceProduto].Unidade;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_QUANTIDADE').AsFloat := AQuantidade;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_UNITARIO').AsCurrency := vProdutos[AIndiceProduto].PrecoVenda;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRECO_PRODUTO').AsCurrency := vProdutos[AIndiceProduto].PrecoVenda;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency := vTotalItem;

    if AOrigem <> EmptyStr then
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_ORIGEM').AsString := AOrigem
    else
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_ORIGEM').AsString := 'GERADO';

    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Post;
  end;

  procedure InserirItensSelecionados;
  var
    I: Integer;
  begin
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EmptyDataSet;
    vSeq := 0;

    for I := 0 to High(vProdutos) do
    begin
      if vQtdSelecionada[I] > 0 then
        InserirProdutoSelecionado(I, vQtdSelecionada[I]);
    end;
  end;

begin
  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Open;

  if ALimparTabela then
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EmptyDataSet;

  if AValorDesejado <= 0 then
    Exit;

  if DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.IsEmpty then
    vSeq := 0
  else
  begin
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Last;
    vSeq := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_SEQUENCIAL').AsInteger;
  end;

  // Como acréscimo é proibido e desconto máximo é 10%,
  // o total bruto dos produtos precisa ficar entre:
  // AValorDesejado e AValorDesejado / 0.90.
  vLimiteBruto := SimpleRoundTo(AValorDesejado / 0.90, -2);

  qryProdutos := TFDQuery.Create(nil);
  try
    qryProdutos.Connection := DMBase.fdconBase;
    qryProdutos.Transaction := DMBase.fdtrnsBase;

    CarregarProdutos;

    if Length(vProdutos) = 0 then
    begin
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EmptyDataSet;
      Exit;
    end;

    if AModo = spAleatorio then
      EmbaralharProdutos;

    // Primeiro tenta com no mínimo 2 produtos diferentes.
    // Cada produto pode ter quantidade maior que 1.
    if TentarMontarCupom(2) then
    begin
      InserirItensSelecionados;
      AjustarItemParaFecharValor(AValorDesejado);

      if Abs(TotalItensSelecionados - AValorDesejado) <= 0.01 then
        Exit;
    end;

    // Se não conseguir com 2 produtos diferentes,
    // tenta com 1 produto apenas, mas podendo aumentar a quantidade.
    if TentarMontarCupom(1) then
    begin
      InserirItensSelecionados;
      AjustarItemParaFecharValor(AValorDesejado);

      if Abs(TotalItensSelecionados - AValorDesejado) <= 0.01 then
        Exit;
    end;

    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EmptyDataSet;

  finally
    qryProdutos.Free;
  end;
end;

//class procedure TCupomExpresso.MontarCupomExpresso(const AValorDesejado: Currency;
//  const AModo: TModoSelecaoProduto; const AOrcamento: Integer = 0; const AOrigem: string = '');
//var
//  vTotalFinal: Currency;
//begin
//  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
//    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Open;
//
//  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EmptyDataSet;
//
//  if AOrcamento > 0 then
//    AcrescentarItensNaVenda(AOrcamento, AOrigem);
//
//  GerarItensPorValor(AValorDesejado, AModo, 'GERADO', False);
//  AjustarItemParaFecharValor(AValorDesejado);
//
//  vTotalFinal := TotalItensSelecionados;
//
//  if Abs(AValorDesejado - vTotalFinal) > 0.01 then
//  begin
//    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EmptyDataSet;
//
//    raise Exception.Create(
//      'Não foi possível bater o valor informado sem acréscimo.' + sLineBreak +
//      'Regra aplicada: preço unitário nunca pode ficar acima do preço de venda e desconto máximo é 10%.' + sLineBreak +
//      'Valor informado: R$ ' + FormatFloat('0.00', AValorDesejado)
//    );
//  end;
//end;

class procedure TCupomExpresso.MontarCupomExpresso(const AValorDesejado: Currency;
  const AModo: TModoSelecaoProduto; const AOrcamento: Integer = 0; const AOrigem: string = '');
var
  vTotalFinal: Currency;
  vTentativas: Integer;

  procedure ReduzirUltimoItemEReajustar;
  var
    vQtd: Double;
  begin
    if DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.IsEmpty then
      Exit;

    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Last;
    vQtd := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_QUANTIDADE').AsFloat;

    if vQtd > 1 then
    begin
      // Tira 1 unidade do último item e tenta fechar com desconto
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Edit;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_QUANTIDADE').AsFloat := vQtd - 1;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_UNITARIO').AsCurrency :=
        DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRECO_PRODUTO').AsCurrency;
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency :=
        SimpleRoundTo(
          DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRECO_PRODUTO').AsCurrency * (vQtd - 1),
          -2
        );
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Post;
    end
    else
    begin
      // Última opção: remove o item inteiro e gera novamente do zero
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Delete;
    end;
  end;

begin
  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Open;

  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EmptyDataSet;

  if AOrcamento > 0 then
    AcrescentarItensNaVenda(AOrcamento, AOrigem);

  GerarItensPorValor(AValorDesejado, AModo, 'GERADO', False);
  AjustarItemParaFecharValor(AValorDesejado);

  vTotalFinal := TotalItensSelecionados;

  // >>> CORREÇÃO: se passou do valor e ainda dá pra ajustar,
  // tenta reduzir a quantidade do último item e reajustar.
  // Faz até 5 tentativas pra não travar.
  vTentativas := 0;
  while (vTotalFinal - AValorDesejado > 0.01) and (vTentativas < 5)
        and not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.IsEmpty
  do
  begin
    Inc(vTentativas);
    ReduzirUltimoItemEReajustar;

    // Se ainda tem itens, tenta completar o que falta
    if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.IsEmpty then
    begin
      GerarItensPorValor(AValorDesejado, AModo, 'GERADO', False);
      AjustarItemParaFecharValor(AValorDesejado);
    end;

    vTotalFinal := TotalItensSelecionados;
  end;

  if Abs(AValorDesejado - vTotalFinal) > 0.01 then
  begin
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EmptyDataSet;

    raise Exception.Create(
      'Não foi possível bater o valor informado sem acréscimo.' + sLineBreak +
      'Regra aplicada: preço unitário nunca pode ficar acima do preço de venda e desconto máximo é 10%.' + sLineBreak +
      'Valor informado: R$ ' + FormatFloat('0.00', AValorDesejado) + sLineBreak +
      'Valor obtido: R$ ' + FormatFloat('0.00', vTotalFinal)
    );
  end;
end;


class procedure TCupomExpresso.AjustarItemParaFecharValor(const AValorDesejado: Currency);
const
  PERC_DESCONTO_MAXIMO = 10;
var
  vTotalAtual: Currency;
  vDiferenca: Currency;
  vQtd: Double;
  vPrecoOriginal: Currency;
  vValorAtualItem: Currency;
  vValorOriginalItem: Currency;
  vValorMinimoItem: Currency;
  vDescontoDisponivel: Currency;
  vDescontoAplicar: Currency;
  vNovoTotalItem: Currency;
  vNovoUnitario: Currency;
  vContador: Integer;
begin
  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
    Exit;

  if DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.IsEmpty then
    Exit;

  vTotalAtual := TotalItensSelecionados;
  vDiferenca := SimpleRoundTo(vTotalAtual - AValorDesejado, -2);

  // Se ficou faltando valor, não aumenta preço. Acréscimo proibido.
  if (Abs(vDiferenca) <= 0.001) or (vDiferenca < 0) then
    Exit;

  vContador := 0;

  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.DisableControls;
  try
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Last;

    while not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Bof do
    begin
      Inc(vContador);

      if vContador > DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.RecordCount + 5 then
        Break;

      if vDiferenca <= 0.001 then
        Break;

      vQtd := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_QUANTIDADE').AsFloat;
      vPrecoOriginal := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRECO_PRODUTO').AsCurrency;
      vValorAtualItem := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency;

      if vPrecoOriginal <= 0 then
        vPrecoOriginal := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_UNITARIO').AsCurrency;

      if (vQtd > 0) and (vPrecoOriginal > 0) and (vValorAtualItem > 0) then
      begin
        vValorOriginalItem := SimpleRoundTo(vPrecoOriginal * vQtd, -2);
        vValorMinimoItem := SimpleRoundTo(vValorOriginalItem * (1 - PERC_DESCONTO_MAXIMO / 100), -2);

        vDescontoDisponivel := SimpleRoundTo(vValorAtualItem - vValorMinimoItem, -2);

        if vDescontoDisponivel > 0 then
        begin
          if vDiferenca > vDescontoDisponivel then
            vDescontoAplicar := vDescontoDisponivel
          else
            vDescontoAplicar := vDiferenca;

          // >>> CORREÇÃO PRINCIPAL <
          // Calcula o novo TOTAL primeiro e mantém ele exato.
          // O unitário vira informativo (total / qtd, arredondado).
          // Isso resolve o caso "1 centavo dividido entre N unidades".
          vNovoTotalItem := SimpleRoundTo(vValorAtualItem - vDescontoAplicar, -2);

          // Garante que não passou do mínimo permitido
          if vNovoTotalItem < vValorMinimoItem then
            vNovoTotalItem := vValorMinimoItem;

          // Garante que não ficou maior que o original (sem acréscimo)
          if vNovoTotalItem > vValorOriginalItem then
            vNovoTotalItem := vValorOriginalItem;

          vNovoUnitario := SimpleRoundTo(vNovoTotalItem / vQtd, -2);

          vDescontoAplicar := SimpleRoundTo(vValorAtualItem - vNovoTotalItem, -2);

          if vDescontoAplicar > 0 then
          begin
            DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Edit;
            DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_UNITARIO').AsCurrency := vNovoUnitario;
            DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency := vNovoTotalItem;
            DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Post;

            vDiferenca := SimpleRoundTo(vDiferenca - vDescontoAplicar, -2);
          end;
        end;
      end;

      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Prior;
    end;

  finally
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EnableControls;
  end;
end;
//
//class procedure TCupomExpresso.AjustarItemParaFecharValor(const AValorDesejado: Currency);
//const
//  PERC_DESCONTO_MAXIMO = 10;
//var
//  vTotalAtual: Currency;
//  vDiferenca: Currency;
//  vQtd: Double;
//  vPrecoOriginal: Currency;
//  vValorAtualItem: Currency;
//  vValorOriginalItem: Currency;
//  vValorMinimoItem: Currency;
//  vDescontoDisponivel: Currency;
//  vDescontoAplicar: Currency;
//  vNovoTotalItem: Currency;
//  vNovoUnitario: Currency;
//  vContador: Integer;
//begin
//  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
//    Exit;
//
//  if DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.IsEmpty then
//    Exit;
//
//  vTotalAtual := TotalItensSelecionados;
//  vDiferenca := SimpleRoundTo(vTotalAtual - AValorDesejado, -2);
//
//  // Se ficou faltando valor, não aumenta preço.
//  // Acréscimo proibido.
//  if (Abs(vDiferenca) <= 0.01) or (vDiferenca < 0) then
//    Exit;
//
//  vContador := 0;
//
//  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.DisableControls;
//  try
//    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Last;
//
//    while not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Bof do
//    begin
//      Inc(vContador);
//
//      // Segurança para nunca travar
//      if vContador > DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.RecordCount + 5 then
//        Break;
//
//      if vDiferenca <= 0.01 then
//        Break;
//
//      vQtd := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_QUANTIDADE').AsFloat;
//      vPrecoOriginal := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRECO_PRODUTO').AsCurrency;
//      vValorAtualItem := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency;
//
//      if vPrecoOriginal <= 0 then
//        vPrecoOriginal := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_UNITARIO').AsCurrency;
//
//      if (vQtd > 0) and (vPrecoOriginal > 0) and (vValorAtualItem > 0) then
//      begin
//        vValorOriginalItem := SimpleRoundTo(vPrecoOriginal * vQtd, -2);
//        vValorMinimoItem := SimpleRoundTo(vValorOriginalItem * (1 - PERC_DESCONTO_MAXIMO / 100), -2);
//
//        vDescontoDisponivel := SimpleRoundTo(vValorAtualItem - vValorMinimoItem, -2);
//
//        if vDescontoDisponivel > 0 then
//        begin
//          if vDiferenca > vDescontoDisponivel then
//            vDescontoAplicar := vDescontoDisponivel
//          else
//            vDescontoAplicar := vDiferenca;
//
//          vNovoTotalItem := SimpleRoundTo(vValorAtualItem - vDescontoAplicar, -2);
//          vNovoUnitario := SimpleRoundTo(vNovoTotalItem / vQtd, -2);
//
//          // Segurança 1: desconto nunca maior que 10%
//          if vNovoUnitario < SimpleRoundTo(vPrecoOriginal * 0.90, -2) then
//            vNovoUnitario := SimpleRoundTo(vPrecoOriginal * 0.90, -2);
//
//          // Segurança 2: acréscimo nunca permitido
//          if vNovoUnitario > vPrecoOriginal then
//            vNovoUnitario := vPrecoOriginal;
//
//          vNovoTotalItem := SimpleRoundTo(vNovoUnitario * vQtd, -2);
//
//          vDescontoAplicar := SimpleRoundTo(vValorAtualItem - vNovoTotalItem, -2);
//
//          if vDescontoAplicar > 0 then
//          begin
//            DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Edit;
//            DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_UNITARIO').AsCurrency := vNovoUnitario;
//            DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency := vNovoTotalItem;
//            DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Post;
//
//            // Não chama TotalItensSelecionados aqui.
//            // Só reduz a diferença pelo desconto aplicado.
//            vDiferenca := SimpleRoundTo(vDiferenca - vDescontoAplicar, -2);
//          end;
//        end;
//      end;
//
//      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Prior;
//    end;
//
//  finally
//    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EnableControls;
//  end;
//end;

class function TCupomExpresso.ContarProdutosDiferentes: Integer;
var
  Lista: TStringList;
begin
  Result := 0;

  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
    Exit;

  if DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.IsEmpty then
    Exit;

  Lista := TStringList.Create;
  try
    Lista.Sorted := True;
    Lista.Duplicates := dupIgnore;

    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.DisableControls;
    try
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.First;

      while not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Eof do
      begin
        Lista.Add(DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_PRODUTO').AsString);
        DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Next;
      end;

    finally
      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.EnableControls;
    end;

    Result := Lista.Count;
  finally
    Lista.Free;
  end;
end;

class function TCupomExpresso.TotalItensSelecionados: Currency;
var
  vTotal: Currency;
begin
  vTotal := 0;
  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.First;
  while not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Eof do
  begin
    vTotal := vTotal + DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FieldByName('CE_VALOR_TOTAL').AsCurrency;
    DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Next;
  end;
  Result := SimpleRoundTo(vTotal, -2);
end;

{ --- MÉTODOS DE EMISSÃO E FINANCEIRO --- }

class function TCupomExpresso.GerarNotaFiscal(const AParam: TParametrosNotaFiscal): Integer;
var
  vAberturaNF: TParametro;
  vNatOp: TNaturezaOperacao;
begin
  Result := 0;

  if not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Active then
    Exit;

  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.FetchAll;
  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.First;

  try
    // abre/inclui a nota
    vAberturaNF.pString01  := AParam.ANFCe;
    vAberturaNF.pInteger01 := AParam.AID;
    vAberturaNF.pInteger03 := AParam.ASerie;

    UClassNotaFiscalEmitida.IniciarCadastro(AParam.AAcaoNota, vAberturaNF);

    vAberturaNF.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    Result := vAberturaNF.pInteger01;

    if (AParam.AAcaoNota = 'I') then
    begin
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString := '65';

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ORIGEM.AsString := AParam.ANFCe;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_NFENFE_CNF.AsInteger :=
        GerarCodigoDFe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger);

      vNatOp := UClassNaturezaOperacao.RetornarDadosNatOp(TGlobal.GetInstance.EmpnCodNatOperNFCe);
      try
        if (vNatOp.NopId <= 0) then
          raise Exception.Create('Não foi encontrado Natureza de Operação Padrão - VERIFIQUE!');

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO.AsInteger := vNatOp.NopId;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS.AsCurrency   := vNatOp.NopAliqCreditoIcms;
      finally
        FreeAndNil(vNatOp);
      end;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DATA_SAIDA.AsDateTime   := Date;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_DT_EMISSAO.AsDateTime   := Date;

      if (AParam.AId > 0) then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_PRE_VENDA.AsInteger     := AParam.AId;

      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TIPO_FRETE.AsString     := '9';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERACAO.AsString      := IntToStr(AParam.AId);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FINALIDADE.AsInteger    := 1;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString := 'N';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_TABELA_PRECO.AsInteger  := AParam.ATabelaPreco;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger      := AParam.AVendedor;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_FORMA_PAGTO.AsInteger   := DMCupomExpresso.fdqryLISTA_FORMA_PGTOFPG_ID.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString         := '65';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger         := DMNFCe.fdqryTB_NFCeECF_NFCE_SERIE.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE.AsInteger       := DMNFCe.fdqryTB_NFCeECF_CODIGO_CONSUMIDOR.AsInteger;
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA.AsString  := 'S';
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ECF.AsInteger           := DMNFCe.fdqryTB_NFCeECF_ID.AsInteger;

      if DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert] then
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Post;
    end;

    if not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL.Edit;

    //Gero os itens
    GerarNotaFiscalItens;

    UClassNotaFiscalEmitida.AtualizarQueryListaItens(vAberturaNF);
    UClassNotaFiscalEmitida.CalcularValorNotaFiscal('I');

    //Gera financeiro
    GerarFinanceiro;

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger :=
      UClassNotaFiscalEmitida.RetornaProximoNumeroNF(
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_MODELO.AsString,
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_SERIE.AsInteger,
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger
      );

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER.AsCurrency :=
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;

    UClassNotaFiscalEmitida.AtualizarQueryListaItens(vAberturaNF);
    UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'I', 'PRE-VENDA');

     if DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active then
      DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;

  except
    on E: Exception do
    begin
      if DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active then
        DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Rollback;

       raise Exception.Create(e.Message);
    end;
  end;
end;


class procedure TCupomExpresso.GerarNotaFiscalItens;
var
  pAbertura: TParametro;
  vProduto: TProduto;
  vTemNumero: Integer;
begin
  vTemNumero := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_NUMERO.AsInteger;

  // Limpar itens já lançados na nota atual
  UClassNotaFiscalEmitida.ExcluirNotaFiscalItem(
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger
  );

  // Abrir Query Nota Fiscal Item
  pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
  pAbertura.pInteger02 := 0;

  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.refresh;
  vTemNumero := DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.RecordCount;

  DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.First;
  try
    while not DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Eof do
    begin
      vProduto := UClassProduto.RetornarDadosProduto(DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_PRODUTO.AsInteger);

      try
        UClassNotaFiscalEmitida.IniciarCadastroItem('I', pAbertura);

        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsInteger         := DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_PRODUTO.AsInteger;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO.AsString        := DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_DESCRICAO.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE.AsFloat        := DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_QUANTIDADE.AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO.AsFloat    := DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_VALOR_UNITARIO.AsFloat;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO.AsString  := vProduto.PrdFatorConv;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO.AsFloat    := vProduto.PrdQtdeConversao;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_CUSTO.AsFloat             := vProduto.PrdPrecoCusto;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_STATUS.AsString           := 'A';
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO.AsString := DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_PRODUTO.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE.AsString          := DMCupomExpresso.fdqryLISTA_CUPOM_EXPRESSOCE_UNIDADE.AsString;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO.AsString     := vProduto.PrdTipoProduto;
        DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_NCM.AsString              := vProduto.PrdNCM;

        UClassNotaFiscalEmitida.CarregarTributacao('I', vProduto);
        UClassNotaFiscalEmitida.CalcularValorNotaFiscalItem('I');
        UClassNotaFiscalEmitida.FinalizarCadastroItem('CON', 'I');

      finally
        FreeAndNil(vProduto);
      end;

      DMCupomExpresso.fdmtbLISTA_CUPOM_EXPRESSO.Next;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao carregar Tributação produto: ' + DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO.AsString + sLineBreak + e.Message);
    end;
  end;
end;

class procedure TCupomExpresso.EmitirNFCe(const AParam: TParametrosNotaFiscal);
var
  vAberturaNF: TParametro;
  vIdNFCe: integer;
begin
  UClassNotaFiscalEmitida.CarregarConfiguracaoNFCe;
  vIdNFCe := GerarNotaFiscal(AParam);

  if (vIdNFCe > 0) then
  begin
    vAberturaNF.pInteger01 := vIdNFCe;
    try
      FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'NFE', vAberturaNF);
      UClassNotaFiscalEmitida.IniciarCadastro('NFE', vAberturaNF);
      FrmManNotaFiscalEmitida.btnGerarClick(nil);
    finally
      FrmManNotaFiscalEmitida.Release;
    end;
  end;
end;

class procedure TCupomExpresso.GerarFinanceiro;
var
  vPercComissao: Currency;
  vVendedor: TVendedor;
begin
  UClassNotaFiscalEmitida.AbrirQueryListaRecebidosNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);

  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Insert;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_EMPRESA.AsInteger          := TGlobal.GetInstance.EmpId;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_NOTA_FISCAL.AsInteger      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_SEQ_PGTO.AsInteger         := UClassNotaFiscalEmitida.ProximaOrdemPgtoNFCe(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_ID.AsInteger);
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_FORMA_PGTO.AsInteger       := DMNFCe.fdqryLISTA_FORMA_PGTOFPG_ID.AsInteger;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA.AsString     := DMCupomExpresso.fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA.AsString;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE.AsString := DMCupomExpresso.fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE.AsString;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_PGTO.AsCurrency      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
    DMNFCe.fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_DCTO.AsCurrency      := DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VALOR_TOTAL.AsCurrency;
  DMNFCe.fdqryLISTA_NOTA_NFCE_PG.Post;


  vVendedor := UClassVendedor.RetornarDadosVendedor(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_VENDEDOR.AsInteger);

  vPercComissao := IfThen(vVendedor.VdrId > 0, vVendedor.VdrComissao, 0);

  FreeAndNil(vVendedor);

  UClassNotaFiscalEmitida.GerarFinanceiroNFCe(vPercComissao, 'NFCE');
end;

end.
