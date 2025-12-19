unit UClassImportacaoProduto;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils, UClassProduto, UClassProdGrupo, UClassProdMarca;

  function IncluirProduto(objProduto : TProduto; objProdutoTributo : TProdutoTributo) : boolean;
  procedure IncluirTributacaoProduto(pEmpresa : Integer; objProdutoTributo : TProdutoTributo; pTransacao: TFDTransaction);
  procedure IncluirCodigosBarras(Empresa, IdProduto: Integer; CodBarras, Sequencia, Principal : string; pTransacao: TFDTransaction); // SeCaixa : Verifica se é codigo de barras da caixa.

    procedure IncluirDadosDiversos(Empresa: Integer; CodBarras, vFornec: string; vBruto, vOuro : Currency; pTransacao: TFDTransaction);


  procedure IncluirMovimentacaoImportacaoProduto(Empresa, IdProduto: Integer; Estoque : Currency; Mensgem : string; pTransacao: TFDTransaction);
  procedure IncluirMovimentacaoImportacaoProdutoNF(Empresa, IdProduto: Integer; Estoque : Currency; Mensgem : string; pTransacao: TFDTransaction);
  procedure IncluirProdutoNutricional(Empresa, IdProduto: Integer; Descricao : String; pTransacao: TFDTransaction);
  procedure IncluirProdutoGrupo(Empresa : Integer; objProdutoGrupo : TProdGrupo; pTransacao: TFDTransaction);
  procedure IncluirProdutoMarca(Empresa : Integer; objProdutoMarca : TProdMarca; pTransacao: TFDTransaction);

  function IncluirProdutoSimpleSoft(objProduto : TProduto; objProdutoTributo : TProdutoTributo) : boolean;
  function IncluirProdutoSimpleSoftUnidade(objProduto : TProduto) : boolean;
  function IncluirProdutoSimpleSoftPreco(objProduto : TProduto) : boolean;

implementation

uses UDMBase, UDMImportacaoGDOR, UClassGlobal;

function IncluirProduto(objProduto : TProduto; objProdutoTributo : TProdutoTributo) : boolean;
var
  Query : TFDQuery;
begin
  Result := False;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    with Query do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('update or insert into tb_produto(PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_DESCRICAO, PRD_GRUPO, PRD_REFERENCIA,    ');
        SQL.Add('                                 PRD_MARCA, PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_LUCRO,           ');
        SQL.Add('                                 PRD_PRECO_VENDA, PRD_NCM, PRD_PESO_LIQUIDO, PRD_PESO_BRUTO,                   ');
        SQL.Add('                                 PRD_CONTROLA_ESTOQUE, PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO,                   ');
        SQL.Add('                                 PRD_COMISSAO_PERC, PRD_CALCULA_COMISSAO, PRD_EDITADO, PRD_APLICA_DESCONTO,    ');
        SQL.Add('                                 PRD_ESTOQUE_MINIMO_NF, PRD_DT_CADASTRO, PRD_CAIXA_MASTER, PRD_BALANCA_CODIGO) ');
        SQL.Add('values (:PRD_EMPRESA, :PRD_ID, :PRD_STATUS,  :PRD_DESCRICAO, :PRD_GRUPO, :PRD_REFERENCIA, :PRD_MARCA,          ');
        SQL.Add('        :PRD_UN_COMPRA, :PRD_PRECO_CUSTO, :PRD_UN_VENDA, :PRD_LUCRO, :PRD_PRECO_VENDA, :PRD_NCM,               ');
        SQL.Add('        :PRD_PESO_LIQUIDO, :PRD_PESO_BRUTO, :PRD_CONTROLA_ESTOQUE, :PRD_ESTOQUE_MINIMO, :PRD_TIPO_PRODUTO,     ');
        SQL.Add('        :PRD_COMISSAO_PERC, :PRD_CALCULA_COMISSAO, :PRD_EDITADO, :PRD_APLICA_DESCONTO,                         ');
        SQL.Add('        :PRD_ESTOQUE_MINIMO_NF, :PRD_DT_CADASTRO, :PRD_CAIXA_MASTER, :PRD_BALANCA_CODIGO)                      ');
        SQL.Add('matching (PRD_EMPRESA, PRD_ID)'                                                                                 );
        ParamByName('PRD_EMPRESA').AsInteger            := UClassGlobal.TGlobal.GetInstance.EmpId;
        ParamByName('PRD_ID').AsInteger                 := objProduto.PrdID;

        //ParamByName('PRD_COD_BARRAS').AsInteger         := objProduto.PrdCodBarras;

        ParamByName('PRD_STATUS').AsString              := objProduto.PrdStatus;
        ParamByName('PRD_DESCRICAO').AsString           := objProduto.PrdDescricao;
        ParamByName('PRD_GRUPO').AsInteger              := objProduto.PrdGrupo;
        ParamByName('PRD_REFERENCIA').AsString          := objProduto.PrdReferencia;
        ParamByName('PRD_MARCA').AsInteger              := objProduto.PrdMarca;
        ParamByName('PRD_UN_COMPRA').AsString           := objProduto.PrdUNCompra;
        ParamByName('PRD_PRECO_CUSTO').AsCurrency       := objProduto.PrdPrecoCusto;
        ParamByName('PRD_UN_VENDA').AsString            := objProduto.PrdUNVenda;
        ParamByName('PRD_LUCRO').AsCurrency             := objProduto.PrdLucro;        //(Frac(objProduto.PrdPrecoVenda / objProduto.PrdPrecoCusto)) * 100;
        ParamByName('PRD_PRECO_VENDA').AsCurrency       := objProduto.PrdPrecoVenda;
        ParamByName('PRD_NCM').AsString                 := objProduto.PrdNCM;
        ParamByName('PRD_PESO_LIQUIDO').IsNull;
        ParamByName('PRD_PESO_BRUTO').IsNull;
        ParamByName('PRD_CONTROLA_ESTOQUE').AsString    := objProduto.PrdControlaEstoque;
        ParamByName('PRD_ESTOQUE_MINIMO').AsCurrency    := objProduto.PrdEstoqueMinimo;
        ParamByName('PRD_CAIXA_MASTER').AsCurrency      := objProduto.PrdCaixaMaster;
        ParamByName('PRD_TIPO_PRODUTO').AsString        := objProduto.PrdTipoProduto;
        ParamByName('PRD_COMISSAO_PERC').AsCurrency     := objProduto.PrdPercentualComissao;
        ParamByName('PRD_CALCULA_COMISSAO').AsString    := objProduto.PrdCalculaComissao;
        ParamByName('PRD_EDITADO').AsString             := 'S';
        ParamByName('PRD_APLICA_DESCONTO').AsString     := 'S';
        ParamByName('PRD_ESTOQUE_MINIMO_NF').AsCurrency := 1;
        ParamByName('PRD_BALANCA_CODIGO').AsInteger     := objProduto.PrdCodBalanca;
        ParamByName('PRD_DT_CADASTRO').AsDateTime       := now;

        ExecSQL;

        if DMBase.fdtrnsBase.Active then
          dmbase.fdtrnsBase.CommitRetaining;

      //  {Inclusão dos Códigos de Barras}
        if (objProduto.PrdCodBarras <> EmptyStr) then
          UClassImportacaoProduto.IncluirCodigosBarras(UClassGlobal.TGlobal.GetInstance.EmpId,
                                                       objProduto.PrdID, objProduto.PrdCodBarras, '1', 'S', DMBase.fdtrnsBase);
      //  {Inclusão da tributação}
        UClassImportacaoProduto.IncluirTributacaoProduto(UClassGlobal.TGlobal.GetInstance.EmpId, objProdutoTributo, DMBase.fdtrnsBase);

      //  {Inclusão do estoque FISCAL}
        UClassImportacaoProduto.IncluirMovimentacaoImportacaoProdutoNF(UClassGlobal.TGlobal.GetInstance.EmpId,
                                                       objProduto.PrdID, objProduto.PrdEstoque,
                                                       'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);

      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, Query), mtWarning, [mbOK], 0);
          Result := False;
          Exit;
        end;
      end;

      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;

      Result := True;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

function IncluirProdutoSimpleSoft(objProduto : TProduto; objProdutoTributo : TProdutoTributo) : boolean;
var
  Query : TFDQuery;
begin
  Result := False;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    with Query do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('update or insert into tb_produto(PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_DESCRICAO, PRD_GRUPO,                                    ');
        SQL.Add('                                 PRD_NCM, PRD_CONTROLA_ESTOQUE, PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO,                          ');
        SQL.Add('                                 PRD_EDITADO, PRD_APLICA_DESCONTO, PRD_ESTOQUE_MINIMO_NF, PRD_DT_CADASTRO, PRD_BALANCA_CODIGO) ');
        SQL.Add('values (:PRD_EMPRESA, :PRD_ID, :PRD_STATUS, :PRD_DESCRICAO, :PRD_GRUPO,                                                        ');
        SQL.Add('        :PRD_NCM, :PRD_CONTROLA_ESTOQUE, :PRD_ESTOQUE_MINIMO, :PRD_TIPO_PRODUTO,                                               ');
        SQL.Add('        :PRD_EDITADO, :PRD_APLICA_DESCONTO, :PRD_ESTOQUE_MINIMO_NF, :PRD_DT_CADASTRO, :PRD_BALANCA_CODIGO)                     ');
        SQL.Add('matching (PRD_EMPRESA, PRD_ID)'                                                                                                 );
        ParamByName('PRD_EMPRESA').AsInteger            := UClassGlobal.TGlobal.GetInstance.EmpId;
        ParamByName('PRD_ID').AsInteger                 := objProduto.PrdID;
        ParamByName('PRD_STATUS').AsString              := objProduto.PrdStatus;
        ParamByName('PRD_DESCRICAO').AsString           := objProduto.PrdDescricao;
        ParamByName('PRD_GRUPO').AsInteger              := objProduto.PrdGrupo;
        ParamByName('PRD_CONTROLA_ESTOQUE').AsString    := objProduto.PrdControlaEstoque;
        ParamByName('PRD_ESTOQUE_MINIMO').AsCurrency    := objProduto.PrdEstoqueMinimo;
        ParamByName('PRD_TIPO_PRODUTO').AsString        := objProduto.PrdTipoProduto;
        ParamByName('PRD_EDITADO').AsString             := 'S';
        ParamByName('PRD_APLICA_DESCONTO').AsString     := 'S';
        ParamByName('PRD_ESTOQUE_MINIMO_NF').AsCurrency := 1;
        ParamByName('PRD_DT_CADASTRO').AsDateTime       := now;
        ParamByName('PRD_BALANCA_CODIGO').AsInteger     := objProduto.PrdCodBalanca;

        ExecSQL;

        if DMBase.fdtrnsBase.Active then
          dmbase.fdtrnsBase.CommitRetaining;

        UClassImportacaoProduto.IncluirTributacaoProduto(UClassGlobal.TGlobal.GetInstance.EmpId, objProdutoTributo, DMBase.fdtrnsBase);

        UClassImportacaoProduto.IncluirMovimentacaoImportacaoProdutoNF(UClassGlobal.TGlobal.GetInstance.EmpId,
                                                                       objProduto.PrdID, objProduto.PrdEstoque,
                                                                      'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);

        if (objProduto.PrdTipoProduto = 'B') then
         UClassImportacaoProduto.IncluirProdutoNutricional(1, objProduto.PrdID, objProduto.PrdDescricao, DMBase.fdtrnsBase);

      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, Query), mtWarning, [mbOK], 0);
          Result := False;
          Exit;
        end;
      end;

      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;

      Result := True;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

function IncluirProdutoSimpleSoftUnidade(objProduto : TProduto) : boolean;
var
  Query : TFDQuery;
begin
  Result := False;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    with Query do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('update or insert into tb_produto(PRD_EMPRESA, PRD_ID, PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_CAIXA_MASTER) ');
        SQL.Add('values (:PRD_EMPRESA, :PRD_ID, :PRD_UN_COMPRA, :PRD_PRECO_CUSTO, :PRD_UN_VENDA, :PRD_CAIXA_MASTER)                    ');
        SQL.Add('matching (PRD_EMPRESA, PRD_ID)'                                                                                        );
        ParamByName('PRD_EMPRESA').AsInteger            := UClassGlobal.TGlobal.GetInstance.EmpId;
        ParamByName('PRD_ID').AsInteger                 := objProduto.PrdID;

        //ParamByName('PRD_COD_BARRAS').AsInteger         := objProduto.PrdCodBarras;



        ParamByName('PRD_UN_COMPRA').AsString           := objProduto.PrdUNCompra;
        ParamByName('PRD_PRECO_CUSTO').AsCurrency       := objProduto.PrdPrecoCusto;
        ParamByName('PRD_UN_VENDA').AsString            := objProduto.PrdUNVenda;
        ParamByName('PRD_CAIXA_MASTER').AsCurrency      := objProduto.PrdCaixaMaster;
        ExecSQL;

        if DMBase.fdtrnsBase.Active then
          dmbase.fdtrnsBase.CommitRetaining;

      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, Query), mtWarning, [mbOK], 0);
          Result := False;
          Exit;
        end;
      end;

      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;

      Result := True;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

function IncluirProdutoSimpleSoftPreco(objProduto : TProduto) : boolean;
var
  Query : TFDQuery;
begin
  Result := False;

  Query := TFDQuery.Create(nil);
  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMBase.fdtrnsBase;

  try
    with Query do
    begin
      try
        Close;
        SQL.Clear;
        SQL.Add('update or insert into tb_produto(PRD_EMPRESA, PRD_ID, PRD_PRECO_CUSTO, PRD_PRECO_VENDA)          ');
        SQL.Add('values (PRD_EMPRESA, PRD_ID, PRD_PRECO_CUSTO, PRD_PRECO_VENDA)                                   ');
        SQL.Add('matching (PRD_EMPRESA, PRD_ID)'                                                                  );
        ParamByName('PRD_EMPRESA').AsInteger            := UClassGlobal.TGlobal.GetInstance.EmpId;
        ParamByName('PRD_ID').AsInteger                 := objProduto.PrdID;
        ParamByName('PRD_PRECO_CUSTO').AsCurrency       := objProduto.PrdPrecoCusto;
        ParamByName('PRD_PRECO_VENDA').AsCurrency       := objProduto.PrdPrecoVenda;

        ExecSQL;

        if DMBase.fdtrnsBase.Active then
          dmbase.fdtrnsBase.CommitRetaining;

      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, Query), mtWarning, [mbOK], 0);
          Result := False;
          Exit;
        end;
      end;

      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;

      Result := True;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirCodigosBarras(Empresa, IdProduto: Integer; CodBarras, Sequencia, Principal : string; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update or insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_COD_BARRAS, PRDC_SEQUENCIA, ');
    Query.SQL.Add('                                             PRDC_PRINCIPAL)                                              ');
    Query.SQL.Add('values (:PRDC_EMPRESA, :PRDC_PRODUTO, :PRDC_COD_BARRAS, :PRDC_SEQUENCIA, :PRDC_PRINCIPAL)                 ');
    Query.SQL.Add('matching (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_COD_BARRAS)');
    Query.ParamByName('PRDC_EMPRESA').AsInteger   := Empresa;
    Query.ParamByName('PRDC_PRODUTO').AsInteger   := IdProduto;
    Query.ParamByName('PRDC_COD_BARRAS').AsString := CodBarras;
    Query.ParamByName('PRDC_SEQUENCIA').AsString  := Sequencia;
    Query.ParamByName('PRDC_PRINCIPAL').AsString  := Principal;
    Query.ExecSQL;
    Query.Close;
    pTransacao.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirDadosDiversos(Empresa: Integer; CodBarras, vFornec: string; vBruto, vOuro : Currency; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('update TB_PRODUTO                                             ');
    Query.SQL.Add('set                                                           ');
    Query.SQL.Add('PRD_FORNECEDOR = :PRD_FORNECEDOR,                             ');
    Query.SQL.Add('PRD_CUSTO1 = :PRD_CUSTO1,                                     ');
    Query.SQL.Add('PRD_CUSTO2 = :PRD_CUSTO2                                      ');
    Query.SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA) and                        ');
    Query.SQL.Add('(exists (select tb_prod_codigo_barras.prdc_produto            ');
    Query.SQL.Add(' from tb_prod_codigo_barras                                   ');
    Query.SQL.Add(' where                                                        ');
    Query.SQL.Add('(tb_prod_codigo_barras.prdc_empresa = tb_produto.prd_empresa) ');
    Query.SQL.Add('and                                                           ');
    Query.SQL.Add('(tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)      ');
    Query.SQL.Add('and                                                           ');
    Query.SQL.Add('(tb_prod_codigo_barras.prdc_cod_barras = :vCodBarra)          ');
    Query.SQL.Add('))                                                            ');
    Query.ParamByName('PRD_EMPRESA').AsInteger   := Empresa;
    Query.ParamByName('PRD_FORNECEDOR').AsString := vFornec;
    Query.ParamByName('PRD_CUSTO1').AsCurrency   := vBruto;
    Query.ParamByName('PRD_CUSTO2').AsCurrency   := vOuro;
    Query.ParamByName('vCodBarra').AsString   := CodBarras;
    Query.ExecSQL;

   if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;

  finally
    FreeAndNil(Query);
  end;

    //Query.SQL.Add('update into TB_PRODUTO (PRD_EMPRESA, PRD_FORNECEDOR, PRD_PRECO_VENDA_ATACADO, PRD_PRECO_VENDA_VAREJO');
    //Query.SQL.Add('values (:PRD_EMPRESA, :PRD_FORNECEDOR, :PRD_PRECO_VENDA_ATACADO, :PRD_PRECO_VENDA_VAREJO)                     ');
    //Query.SQL.Add('matching (PRD_EMPRESA, PRD_COD_BARRAS)');

end;

procedure IncluirTributacaoProduto(pEmpresa : Integer; objProdutoTributo : TProdutoTributo; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_PRODUTO_TRIBUTO (PRDT_EMPRESA,            ');
    Query.SQL.Add('                                  PRDT_PRODUTO,          ');
    Query.SQL.Add('                                  PRDT_TIPO_PRODUTO,     ');
    Query.SQL.Add('                                  PRDT_ICMS_CST,         ');
    Query.SQL.Add('                                  PRDT_ICMS_ALIQ,        ');
    Query.SQL.Add('                                  PRDT_IPI_CST,          ');
    Query.SQL.Add('                                  PRDT_IPI_ALIQ,         ');
    Query.SQL.Add('                                  PRDT_PIS_CST_SAI,      ');
    Query.SQL.Add('                                  PRDT_PIS_NAT,          ');
    Query.SQL.Add('                                  PRDT_PIS_ALIQ_SAI,     ');
    Query.SQL.Add('                                  PRDT_PIS_CST_ENT,      ');
    Query.SQL.Add('                                  PRDT_PIS_ALIQ_ENT,     ');
    Query.SQL.Add('                                  PRDT_CONFINS_CST_SAI,  ');
    Query.SQL.Add('                                  PRDT_CONFINS_NAT,      ');
    Query.SQL.Add('                                  PRDT_CONFINS_ALIQ_SAI, ');
    Query.SQL.Add('                                  PRDT_CONFINS_CST_ENT,  ');
    Query.SQL.Add('                                  PRDT_CONFINS_ALIQ_ENT, ');
    Query.SQL.Add('                                  PRDT_ICMS_ORIGEM,      ');
    Query.SQL.Add('                                  PRDT_ICMS_CSOSN,       ');
    Query.SQL.Add('                                  PRDT_ICMS_ALIQ_CRED,   ');
    Query.SQL.Add('                                  PRDT_ICMS_MVA,         ');
    Query.SQL.Add('                                  PRDT_CEST,             ');
    Query.SQL.Add('                                  PRDT_TRIBUTACAO_ECF)   ');
    Query.SQL.Add('                         values (:PRDT_EMPRESA,          ');
    Query.SQL.Add('                                 :PRDT_PRODUTO,          ');
    Query.SQL.Add('                                 :PRDT_TIPO_PRODUTO,     ');
    Query.SQL.Add('                                 :PRDT_ICMS_CST,         ');
    Query.SQL.Add('                                 :PRDT_ICMS_ALIQ,        ');
    Query.SQL.Add('                                 :PRDT_IPI_CST,          ');
    Query.SQL.Add('                                 :PRDT_IPI_ALIQ,         ');
    Query.SQL.Add('                                 :PRDT_PIS_CST_SAI,      ');
    Query.SQL.Add('                                 :PRDT_PIS_NAT,          ');
    Query.SQL.Add('                                 :PRDT_PIS_ALIQ_SAI,     ');
    Query.SQL.Add('                                 :PRDT_PIS_CST_ENT,      ');
    Query.SQL.Add('                                 :PRDT_PIS_ALIQ_ENT,     ');
    Query.SQL.Add('                                 :PRDT_CONFINS_CST_SAI,  ');
    Query.SQL.Add('                                 :PRDT_CONFINS_NAT,      ');
    Query.SQL.Add('                                 :PRDT_CONFINS_ALIQ_SAI, ');
    Query.SQL.Add('                                 :PRDT_CONFINS_CST_ENT,  ');
    Query.SQL.Add('                                 :PRDT_CONFINS_ALIQ_ENT, ');
    Query.SQL.Add('                                 :PRDT_ICMS_ORIGEM,      ');
    Query.SQL.Add('                                 :PRDT_ICMS_CSOSN,       ');
    Query.SQL.Add('                                 :PRDT_ICMS_ALIQ_CRED,   ');
    Query.SQL.Add('                                 :PRDT_ICMS_MVA,         ');
    Query.SQL.Add('                                 :PRDT_CEST,             ');
    Query.SQL.Add('                                 :PRDT_TRIBUTACAO_ECF)   ');
    Query.ParamByName('PRDT_EMPRESA').AsInteger           := pEmpresa;          //UClassGlobal.TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRDT_PRODUTO').AsInteger           := objProdutoTributo.PrdtProduto;
    Query.ParamByName('PRDT_TIPO_PRODUTO').AsString       := objProdutoTributo.PrdtTipoProduto;
    Query.ParamByName('PRDT_ICMS_CST').AsString           := objProdutoTributo.PrdtIcmsCst;
    Query.ParamByName('PRDT_TRIBUTACAO_ECF').AsString     := objProdutoTributo.PrdtTributacaoECF;
    Query.ParamByName('PRDT_ICMS_CSOSN').AsString         := objProdutoTributo.PrdtIcmsCsosn;
    Query.ParamByName('PRDT_ICMS_ALIQ').AsCurrency        := objProdutoTributo.PrdtIcmsAliq;
    Query.ParamByName('PRDT_IPI_CST').AsString            := objProdutoTributo.PrdtIpiCst;
    Query.ParamByName('PRDT_IPI_ALIQ').AsCurrency         := objProdutoTributo.PrdtIpiAliq;
    Query.ParamByName('PRDT_PIS_CST_SAI').AsString        := objProdutoTributo.PrdtPisCstSai;
    Query.ParamByName('PRDT_PIS_NAT').AsString            := objProdutoTributo.PrdtPisNat;
    Query.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency     := objProdutoTributo.PrdtPisAliqSai;
    Query.ParamByName('PRDT_PIS_CST_ENT').AsString        := objProdutoTributo.PrdtPisCstEnt;
    Query.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency     := objProdutoTributo.PrdtPisAliqEnt;
    Query.ParamByName('PRDT_CONFINS_CST_SAI').AsString    := objProdutoTributo.PrdtConfinsCstSai;
    Query.ParamByName('PRDT_CONFINS_NAT').AsString        := objProdutoTributo.PrdtConfinsNat;
    Query.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := objProdutoTributo.PrdtConfinsAliqSai;
    Query.ParamByName('PRDT_CONFINS_CST_ENT').AsString    := objProdutoTributo.PrdtConfinsCstEnt;
    Query.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := objProdutoTributo.PrdtConfinsAliqEnt;
    Query.ParamByName('PRDT_ICMS_ORIGEM').AsString        := objProdutoTributo.PrdtIcmsOrigem;
    Query.ParamByName('PRDT_ICMS_CSOSN').AsString         := objProdutoTributo.PrdtIcmsCsosn;
    Query.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency   := objProdutoTributo.PrdtIcmsAliqCred;
    Query.ParamByName('PRDT_CEST').AsString               := objProdutoTributo.PrdtCest;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirMovimentacaoImportacaoProduto(Empresa, IdProduto: Integer; Estoque : Currency; Mensgem : string; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_PRODUTO_MOVIMENTO (PRDM_EMPRESA,          ');
    Query.SQL.Add('                                  PRDM_PRODUTO,          ');
    Query.SQL.Add('                                  PRDM_SEQUENCIA,        ');
    Query.SQL.Add('                                  PRDM_TIPO,             ');
    Query.SQL.Add('                                  PRDM_DT_MOVIMENTO,     ');
    Query.SQL.Add('                                  PRDM_QUANTIDADE,       ');
    Query.SQL.Add('                                  PRDM_ORIGEM_MOVIMENTO, ');
    Query.SQL.Add('                                  PRDM_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                  PRDM_HISTORICO)        ');
    Query.SQL.Add('                         values (:PRDM_EMPRESA,          ');
    Query.SQL.Add('                                 :PRDM_PRODUTO,          ');
    Query.SQL.Add('                                 :PRDM_SEQUENCIA,        ');
    Query.SQL.Add('                                 :PRDM_TIPO,             ');
    Query.SQL.Add('                                 :PRDM_DT_MOVIMENTO,     ');
    Query.SQL.Add('                                 :PRDM_QUANTIDADE,       ');
    Query.SQL.Add('                                 :PRDM_ORIGEM_MOVIMENTO, ');
    Query.SQL.Add('                                 :PRDM_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                 :PRDM_HISTORICO)        ');
    Query.ParamByName('PRDM_EMPRESA').AsInteger           := Empresa;
    Query.ParamByName('PRDM_PRODUTO').AsInteger           := IdProduto;
    Query.ParamByName('PRDM_SEQUENCIA').AsInteger         := 1;
    Query.ParamByName('PRDM_TIPO').AsString               := 'ENT';
    Query.ParamByName('PRDM_DT_MOVIMENTO').AsDate         := getDate;
    Query.ParamByName('PRDM_QUANTIDADE').AsFloat          := Estoque;
    Query.ParamByName('PRDM_ORIGEM_MOVIMENTO').AsString   := 'CADASTRO';
    Query.ParamByName('PRDM_DT_LANCAMENTO').AsDateTime    := getNow;
    Query.ParamByName('PRDM_HISTORICO').AsString          := Mensgem;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirMovimentacaoImportacaoProdutoNF(Empresa, IdProduto: Integer; Estoque : Currency; Mensgem : string; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_PRODUTO_MOVIMENTO_NF (PMNF_EMPRESA,       ');
    Query.SQL.Add('                                  PMNF_PRODUTO,          ');
    Query.SQL.Add('                                  PMNF_SEQUENCIA,        ');
    Query.SQL.Add('                                  PMNF_TIPO,             ');
    Query.SQL.Add('                                  PMNF_DT_MOVIMENTO,     ');
    Query.SQL.Add('                                  PMNF_QUANTIDADE,       ');
    Query.SQL.Add('                                  PMNF_ORIGEM_NUMERO,    ');
    Query.SQL.Add('                                  PMNF_ORIGEM_MOVIMENTO, ');
    Query.SQL.Add('                                  PMNF_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                  PMNF_USUARIO,          ');
    Query.SQL.Add('                                  PMNF_HISTORICO,        ');
    Query.SQL.Add('                                  PMNF_PROD_COR,         ');
    Query.SQL.Add('                                  PMNF_ORIGEM_ITEM)      ');
    Query.SQL.Add('                         values (:PMNF_EMPRESA,          ');
    Query.SQL.Add('                                 :PMNF_PRODUTO,          ');
    Query.SQL.Add('                                 :PMNF_SEQUENCIA,        ');
    Query.SQL.Add('                                 :PMNF_TIPO,             ');
    Query.SQL.Add('                                 :PMNF_DT_MOVIMENTO,     ');
    Query.SQL.Add('                                 :PMNF_QUANTIDADE,       ');
    Query.SQL.Add('                                 :PMNF_ORIGEM_NUMERO,    ');
    Query.SQL.Add('                                 :PMNF_ORIGEM_MOVIMENTO, ');
    Query.SQL.Add('                                 :PMNF_DT_LANCAMENTO,    ');
    Query.SQL.Add('                                 :PMNF_USUARIO,          ');
    Query.SQL.Add('                                 :PMNF_HISTORICO,        ');
    Query.SQL.Add('                                 :PMNF_PROD_COR,         ');
    Query.SQL.Add('                                 :PMNF_ORIGEM_ITEM)      ');
    Query.ParamByName('PMNF_EMPRESA').AsInteger           := Empresa;
    Query.ParamByName('PMNF_PRODUTO').AsInteger           := IdProduto;
    Query.ParamByName('PMNF_SEQUENCIA').AsInteger         := 1;
    Query.ParamByName('PMNF_TIPO').AsString               := 'ENT';
    Query.ParamByName('PMNF_DT_MOVIMENTO').AsDate         := getDate;
    Query.ParamByName('PMNF_QUANTIDADE').AsFloat          := Estoque;
    Query.ParamByName('PMNF_ORIGEM_NUMERO').AsInteger     := 0;         //     Isnull;       //:= 0;
    Query.ParamByName('PMNF_ORIGEM_MOVIMENTO').AsString   := 'CADASTRO';
    Query.ParamByName('PMNF_DT_LANCAMENTO').AsDateTime    := getNow;
    Query.ParamByName('PMNF_USUARIO').IsNull;              //:= getNow;
    Query.ParamByName('PMNF_HISTORICO').AsString          := Mensgem;
    Query.ParamByName('PMNF_PROD_COR').IsNull;            //:= getNow;
    Query.ParamByName('PMNF_ORIGEM_ITEM').IsNull;         //:= getNow;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirProdutoNutricional(Empresa, IdProduto: Integer; Descricao : String; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := pTransacao;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('insert into TB_PRODUTO_NUTRICIONAL (PRDN_EMPRESA,          ');
    Query.SQL.Add('                                    PRDN_PRODUTO,          ');
    Query.SQL.Add('                                    PRDN_DESCRICAO)        ');
    Query.SQL.Add('                           values (:PRDN_EMPRESA,          ');
    Query.SQL.Add('                                   :PRDN_PRODUTO,          ');
    Query.SQL.Add('                                   :PRDN_DESCRICAO)        ');
    Query.ParamByName('PRDN_EMPRESA').AsInteger   := Empresa;
    Query.ParamByName('PRDN_PRODUTO').AsInteger   := IdProduto;
    Query.ParamByName('PRDN_DESCRICAO').AsString  := Descricao;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure IncluirProdutoGrupo(Empresa : Integer; objProdutoGrupo : TProdGrupo; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
   Query := TFDQuery.Create(nil);
  try
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update or insert into TB_PROD_GRUPO (PGRU_EMPRESA, PGRU_ID, PGRU_DESCRICAO)       ');
      Query.SQL.Add('                              values (:PGRU_EMPRESA, :PGRU_ID, :PGRU_DESCRICAO)    ');
      Query.SQL.Add('                            matching (PGRU_EMPRESA, PGRU_ID)                       ');
      Query.ParamByName('PGRU_EMPRESA').AsInteger  := Empresa;
      Query.ParamByName('PGRU_ID').AsInteger       := objProdutoGrupo.PGruId;
      Query.ParamByName('PGRU_DESCRICAO').AsString := objProdutoGrupo.PGruDescricao;
      Query.ExecSQL;
      Query.Close;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, Query), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
  finally
    FreeAndNil(Query);
  end;

  if DMBase.fdtrnsBase.Active then
    dmbase.fdtrnsBase.CommitRetaining;
end;

procedure IncluirProdutoMarca(Empresa : Integer; objProdutoMarca : TProdMarca; pTransacao: TFDTransaction);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    try
      Query.Connection := DMBase.fdconBase;
      Query.Transaction := pTransacao;
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add(' update or insert into TB_PROD_MARCA (PMAR_EMPRESA, PMAR_ID, PMAR_DESCRICAO)       ');
      Query.SQL.Add('                              values (:PMAR_EMPRESA, :PMAR_ID, :PMAR_DESCRICAO)    ');
      Query.SQL.Add('                            matching (PMAR_EMPRESA, PMAR_ID)                       ');
      Query.ParamByName('PMAR_EMPRESA').AsInteger  := Empresa;
      Query.ParamByName('PMAR_ID').AsInteger       := objProdutoMarca.PMarId;
      Query.ParamByName('PMAR_DESCRICAO').AsString := objProdutoMarca.PMarNome;
      Query.ExecSQL;
      Query.Close;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, Query), mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
  finally
    FreeAndNil(Query);
  end;

  if DMBase.fdtrnsBase.Active then
    dmbase.fdtrnsBase.CommitRetaining;
end;

end.
