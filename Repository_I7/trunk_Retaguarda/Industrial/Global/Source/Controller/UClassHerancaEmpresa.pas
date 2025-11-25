unit UClassHerancaEmpresa;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Dialogs;

  procedure IniciarProgresso();
  procedure ConfiguraProgresso(pTabela: string; pTotalReg: Integer);
  procedure MostraStatus(pTabela: string; pContador: Integer);
  procedure MostraMensagem(pMensagem: string);

  function RetornaDadosEmpresaHeranca(pEmpresa: string): Integer;

  procedure ExportandoProdutos(pEmpresaDestino: Integer);
  procedure ExportarGrupoEmpresasHeranca(pEmpresaDestino: Integer);
  procedure ExportarMarcaEmpresasHeranca(pEmpresaDestino: Integer);
  procedure ExportarSubGrupoEmpresasHeranca(pEmpresaDestino: Integer);
  procedure ExportarLigacaoEmpresasHeranca(pEmpresaDestino: Integer);
  procedure ExportarProdutoEmpresasHeranca(pEmpresaDestino: Integer);
  procedure ExportarProdTributosEmpresasHeranca(pEmpresaDestino: Integer);
  procedure ExportarProdUnidadeEmpresasHeranca(pEmpresaDestino: Integer);
  procedure ExportarProdGradeEmpresasHeranca(pEmpresaDestino: Integer);
  procedure ExportarCodigoBarrasEmpresasHeranca(pEmpresaDestino: Integer);

  procedure ExportandoClienteGrupo(pEmpresaDestino: Integer);
  procedure ExportandoCliente(pEmpresaDestino: Integer);

  procedure ExportandoVendedor(pEmpresaDestino: Integer);
  procedure ExportandoTransportador(pEmpresaDestino: Integer);
  procedure ExportandoFornecedor(pEmpresaDestino: Integer);
  procedure ExportandoTabelaPreco(pEmpresaDestino: Integer);
  procedure ExportandoFormaPgto(pEmpresaDestino: Integer);
  procedure ExportandoFormaPgtoParcelas(pEmpresaDestino: Integer);

  procedure AtualizarEstoqueProdutosHeranca(pEmpresa, pProduto: Integer);
  function RetornarEstoqueProduto(pEmpresa, pProdutoId: Integer; pTransacao: TFDTransaction = nil): Currency;
  function RetornarEstoqueProdutoNF(pEmpresa, pProdutoId: Integer; pTransacao: TFDTransaction = nil): Currency;

implementation

uses
  UDMEmpresa, UClassEmpresa, UClassExportarCadastro, UManHerancaEmpresa;

procedure IniciarProgresso();
begin
  frmManHerancaEmpresa.gProduto.Position := 0;
  frmManHerancaEmpresa.gCliente.Position := 0;
  frmManHerancaEmpresa.gVendedor.Position := 0;
  frmManHerancaEmpresa.gTransportador.Position := 0;
  frmManHerancaEmpresa.gFornecedor.Position := 0;
  frmManHerancaEmpresa.gTabelaPreco.Position := 0;
  frmManHerancaEmpresa.gFormaPgto.Position := 0;
end;

procedure ConfiguraProgresso(pTabela: string; pTotalReg: Integer);
begin
  if not(frmManHerancaEmpresa = nil) then
  begin
    if (pTabela = 'PRODUTO') then
      frmManHerancaEmpresa.gProduto.Properties.Max := pTotalReg
    else
    if (pTabela = 'CLIENTE') then
      frmManHerancaEmpresa.gCliente.Properties.Max := pTotalReg
    else
    if (pTabela = 'VENDEDOR') then
      frmManHerancaEmpresa.gVendedor.Properties.Max := pTotalReg
    else
    if (pTabela = 'TRANSPORTADOR') then
      frmManHerancaEmpresa.gTransportador.Properties.Max := pTotalReg
    else
    if (pTabela = 'FORNECEDOR') then
      frmManHerancaEmpresa.gFornecedor.Properties.Max := pTotalReg
    else
    if (pTabela = 'TABELA_PRECO') then
      frmManHerancaEmpresa.gTabelaPreco.Properties.Max := pTotalReg
    else
    if (pTabela = 'FORMA_PGTO') then
      frmManHerancaEmpresa.gFormaPgto.Properties.Max := pTotalReg;
  end;
end;

procedure MostraStatus(pTabela: string; pContador: Integer);
begin
  if not(frmManHerancaEmpresa = nil) then
  begin
    if (pTabela = 'PRODUTO') then
    begin
      frmManHerancaEmpresa.gProduto.Position := pContador;
      frmManHerancaEmpresa.gProduto.Refresh;
    end
    else
    if (pTabela = 'CLIENTE') then
    begin
      frmManHerancaEmpresa.gCliente.Position := pContador;
      frmManHerancaEmpresa.gCliente.Refresh;
    end
    else
    if (pTabela = 'VENDEDOR') then
    begin
      frmManHerancaEmpresa.gVendedor.Position := pContador;
      frmManHerancaEmpresa.gVendedor.Refresh;
    end
    else
    if (pTabela = 'TRANSPORTADOR') then
    begin
      frmManHerancaEmpresa.gTransportador.Position := pContador;
      frmManHerancaEmpresa.gTransportador.Refresh;
    end
    else
    if (pTabela = 'FORNECEDOR') then
    begin
      frmManHerancaEmpresa.gFornecedor.Position := pContador;
      frmManHerancaEmpresa.gFornecedor.Refresh;
    end
    else
    if (pTabela = 'TABELA_PRECO') then
    begin
      frmManHerancaEmpresa.gTabelaPreco.Position := pContador;
      frmManHerancaEmpresa.gTabelaPreco.Refresh;
    end
    else
    if (pTabela = 'FORMA_PGTO') then
    begin
      frmManHerancaEmpresa.gFormaPgto.Position := pContador;
      frmManHerancaEmpresa.gFormaPgto.Refresh;
    end
  end;
end;

procedure MostraMensagem(pMensagem: string);
begin
  if not(frmManHerancaEmpresa = nil) then
  begin
    frmManHerancaEmpresa.lblStatus.Caption := pMensagem;
    frmManHerancaEmpresa.lblStatus.Refresh;
  end;
end;

function RetornaDadosEmpresaHeranca(pEmpresa: string): Integer;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select tb_empresa.emp_id, tb_empresa.emp_fantasia ');
    Query.SQL.Add('from tb_empresa ');
    Query.SQL.Add('where ');
    Query.SQL.Add('  (tb_empresa.emp_fantasia = :empresa) ');
    Query.ParamByName('empresa').AsString := pEmpresa;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('emp_id').AsInteger
    else
      Result := 0;
  finally
    FreeAndNil(Query);
  end;
end;

procedure ExportandoProdutos(pEmpresaDestino: Integer);
begin
  //Exporto Grupo dos produtos
  UClassHerancaEmpresa.MostraMensagem('Exportando Grupo');
  UClassHerancaEmpresa.ExportarGrupoEmpresasHeranca(pEmpresaDestino);
  //Exporto Marca dos produtos
  UClassHerancaEmpresa.MostraMensagem('Exportando Marca');
  UClassHerancaEmpresa.ExportarMarcaEmpresasHeranca(pEmpresaDestino);
  //Exporto subGrupo dos produtos
  UClassHerancaEmpresa.MostraMensagem('Exportando Sub-Grupo');
  UClassHerancaEmpresa.ExportarSubGrupoEmpresasHeranca(pEmpresaDestino);
  //Exporto Ligação dos produtos
  UClassHerancaEmpresa.MostraMensagem('Exportando Ligação');
  UClassHerancaEmpresa.ExportarLigacaoEmpresasHeranca(pEmpresaDestino);
  //Exporto os produtos
  UClassHerancaEmpresa.MostraMensagem('Exportando Produto');
  UClassHerancaEmpresa.ExportarProdutoEmpresasHeranca(pEmpresaDestino);
  //Exporto os produtos tributação
  UClassHerancaEmpresa.MostraMensagem('Exportando Tributos do Produto');
  UClassHerancaEmpresa.ExportarProdTributosEmpresasHeranca(pEmpresaDestino);
  //Exporto unidades do produto
  UClassHerancaEmpresa.MostraMensagem('Exportando Unidades');
  UClassHerancaEmpresa.ExportarProdUnidadeEmpresasHeranca(pEmpresaDestino);
  //Exporto unidades do produto
  UClassHerancaEmpresa.MostraMensagem('Exportando Grade');
  UClassHerancaEmpresa.ExportarProdGradeEmpresasHeranca(pEmpresaDestino);
  //Exporto unidades do produto
  UClassHerancaEmpresa.MostraMensagem('Exportando Código de Barras');
  UClassHerancaEmpresa.ExportarCodigoBarrasEmpresasHeranca(pEmpresaDestino);
  //Limpa Msg
  UClassHerancaEmpresa.MostraMensagem('');
end;

procedure ExportarGrupoEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PROD_GRUPO                                                   ');
    QueryExportar.SQL.Add(' where                                                                         ');
    QueryExportar.SQL.Add('     (TB_PROD_GRUPO.PGRU_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        vContador := vContador + 1;

        UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_PROD_GRUPO (PGRU_EMPRESA, PGRU_ID, PGRU_DESCRICAO, PGRU_FOTO, PGRU_MOSTRAR, PGRU_ORDEM, PGRU_EXPORTAR, PGRU_EXPORTAR_PEDIDO) ');
        Query.SQL.Add(' values (:PGRU_EMPRESA, :PGRU_ID, :PGRU_DESCRICAO, :PGRU_FOTO, :PGRU_MOSTRAR, :PGRU_ORDEM, :PGRU_EXPORTAR, :PGRU_EXPORTAR_PEDIDO)                      ');
        Query.SQL.Add(' matching (PGRU_EMPRESA, PGRU_ID)                                                                                                                      ');

        // Abrir Query de empresas que herdam dessa
        UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

        // Verificar se existem empresas que herdam
        if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
          Exit;

        // Percorre Empresas
        DMEmpresa.fdqryEMPRESAS_HERANCA.First;
        while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
        begin
          UClassExportarCadastro.ExportarCadastro(Query,
                                                  QueryExportar,
                                                  'PGRU_EMPRESA',
                                                  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
          DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
        end;

        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportarMarcaEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PROD_MARCA                                                    ');
    QueryExportar.SQL.Add(' where                                                                          ');
    QueryExportar.SQL.Add('     (TB_PROD_MARCA.PMAR_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' update or insert into TB_PROD_MARCA (PMAR_EMPRESA, PMAR_ID, PMAR_DESCRICAO, PMAR_APLICA_AJUSTE) ');
          Query.SQL.Add(' values (:PMAR_EMPRESA, :PMAR_ID, :PMAR_DESCRICAO, :PMAR_APLICA_AJUSTE)                          ');
          Query.SQL.Add(' matching (PMAR_EMPRESA, PMAR_ID)                                                                ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'PMAR_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportarSubGrupoEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PROD_SUB_GRUPO                                                    ');
    QueryExportar.SQL.Add(' where                                                                              ');
    QueryExportar.SQL.Add('     (TB_PROD_SUB_GRUPO.PSGR_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' update or insert into TB_PROD_SUB_GRUPO (PSGR_EMPRESA, PSGR_ID, PSGR_DESCRICAO, PSGR_GRUPO) ');
          Query.SQL.Add(' values (:PSGR_EMPRESA, :PSGR_ID, :PSGR_DESCRICAO, :PSGR_GRUPO)                              ');
          Query.SQL.Add(' matching (PSGR_EMPRESA, PSGR_ID)                                                            ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'PSGR_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportarLigacaoEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PROD_LIGACAO                                                      ');
    QueryExportar.SQL.Add(' where                                                                              ');
    QueryExportar.SQL.Add('     (TB_PROD_LIGACAO.PLIG_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )  ');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add('update or insert into TB_PROD_LIGACAO (PLIG_EMPRESA, PLIG_ID, PLIG_DESCRICAO, PLIG_PRECO_VENDA, PLIG_DT_INI_PROM, ');
          Query.SQL.Add('                                       PLIG_DT_FIM_PROM, PLIG_VALOR_PROM, PLIG_PRECO_CUSTO)                       ');
          Query.SQL.Add('values (:PLIG_EMPRESA, :PLIG_ID, :PLIG_DESCRICAO, :PLIG_PRECO_VENDA, :PLIG_DT_INI_PROM, :PLIG_DT_FIM_PROM,        ');
          Query.SQL.Add('        :PLIG_VALOR_PROM, :PLIG_PRECO_CUSTO)                                                                      ');
          Query.SQL.Add('matching (PLIG_EMPRESA, PLIG_ID)                                                                                  ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'PLIG_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportarProdutoEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PRODUTO                                                     ');
    QueryExportar.SQL.Add(' where                                                                        ');
    QueryExportar.SQL.Add('     (TB_PRODUTO.PRD_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )  ');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' update or insert into TB_PRODUTO (PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_COD_BARRAS, PRD_DESCRICAO, PRD_GRUPO,                    ');
          Query.SQL.Add('                                   PRD_SUBGRUPO, PRD_MARCA, PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_LUCRO,             ');
          Query.SQL.Add('                                   PRD_PRECO_VENDA, PRD_FOTO, PRD_NCM, PRD_LIGACAO, PRD_PESO_LIQUIDO, PRD_PESO_BRUTO,            ');
          Query.SQL.Add('                                   PRD_CONTROLA_ESTOQUE, PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO, PRD_LOCAL,                        ');
          Query.SQL.Add('                                   PRD_COMISSAO_PERC, PRD_CALCULA_COMISSAO, PRD_EDITADO, PRD_APLICA_DESCONTO,                    ');
          Query.SQL.Add('                                   PRD_COD_FILIAL, PRD_COD_BARRAS_CAIXA, PRD_COD_ATACADO, PRD_PRECO_CUSTO_ARMOL,                 ');
          Query.SQL.Add('                                   PRD_CAIXA_MASTER, PRD_QTDE_CAIXA, PRD_EXPORTAR, PRD_QTDE_ARMOL, PRD_ESTOQUE_MINIMO_NF,        ');
          Query.SQL.Add('                                   PRD_DT_CADASTRO, PRD_REFERENCIA, PRD_DT_ULTIMO_LANCAMENTO, PRD_OBSERVACAO,                    ');
          Query.SQL.Add('                                   PRD_CATALOGO, PRD_METRAGEM_CUBICA, PRD_DT_INI_PROM, PRD_DT_FIM_PROM, PRD_VALOR_PROM,          ');
          Query.SQL.Add('                                   PRD_BALANCA_TECLA, PRD_BALANCA_VALIDADE, PRD_BALANCA_TIPO, PRD_BALANCA_CODIGO,                ');
          Query.SQL.Add('                                   PRD_PRECO_TABLET, PRD_PRECO_CUSTO_LIQ, PRD_SELECIONADO, PRD_FRACIONADO,                       ');
          Query.SQL.Add('                                   PRD_SITE_DESCRICAO, PRD_SITE_ALTURA, PRD_SITE_LARGURA, PRD_SITE_COMPRIMENTO,                  ');
          Query.SQL.Add('                                   PRD_SITE_IMAGEM1, PRD_SITE_IMAGEM2, PRD_SITE_IMAGEM3, PRD_APLICA_DESCONTO_TABLET,             ');
          Query.SQL.Add('                                   PRD_LOCAL_PREPARO, PRD_ESTOQUE, PRD_ESTOQUE_NF, PRD_SITE_UN_VENDA,                            ');
          Query.SQL.Add('                                   PRD_SITE_QTDE_CAIXA, PRD_SITE_PRECO_VENDA, PRD_FATOR_VOLUME, PRD_VOLUME,                      ');
          Query.SQL.Add('                                   PRD_UTILIZAR_GRADE, PRD_CODIGO_CARDAPIO, PRD_LIMITE_DESCONTO, PRD_CUSTO_PRATELEIRA,           ');
          Query.SQL.Add('                                   PRD_CODIGO_ANP, PRD_PERCENTUAL_GLP, PRD_PERCENTUAL_GAS_NACIONAL,                              ');
          Query.SQL.Add('                                   PRD_PERCENTUAL_GAS_IMPORTADO, PRD_PRECO_KG_ICMS, PRD_KG_UNID_GLP, PRD_DESC_PROD_ANP,          ');
          Query.SQL.Add('                                   PRD_CONGELADOR, PRD_GELADEIRA, PRD_FORNECEDOR, PRD_CUSTO1, PRD_CUSTO2, PRD_CUSTO3,            ');
          Query.SQL.Add('                                   PRD_PERC1, PRD_PERC2, PRD_STATUS_CIRCULACAO, PRD_ESPECIAL, PRD_PRECO_VENDA_ATACADO,           ');
          Query.SQL.Add('                                   PRD_PRECO_VENDA_VAREJO, PRD_PRECO_VENDA_SHOPPING, PRD_MEDICAMENTO,                            ');
          Query.SQL.Add('                                   PRD_PRECO_MAX_CONSUMIDOR, PRD_CODIGO_ANVISA, PRD_RET_BASE_CFINAL_FORA,                        ');
          Query.SQL.Add('                                   PRD_RET_BASE_REVENDA_FORA, PRD_RET_BASE_CFINAL_DENTRO, PRD_RET_BASE_REVENDA_DENTRO,           ');
          Query.SQL.Add('                                   PRD_RET)                                                                                      ');
          Query.SQL.Add(' values (:PRD_EMPRESA, :PRD_ID, :PRD_STATUS, :PRD_COD_BARRAS, :PRD_DESCRICAO, :PRD_GRUPO, :PRD_SUBGRUPO, :PRD_MARCA,             ');
          Query.SQL.Add('         :PRD_UN_COMPRA, :PRD_PRECO_CUSTO, :PRD_UN_VENDA, :PRD_LUCRO, :PRD_PRECO_VENDA, :PRD_FOTO, :PRD_NCM,                     ');
          Query.SQL.Add('         :PRD_LIGACAO, :PRD_PESO_LIQUIDO, :PRD_PESO_BRUTO, :PRD_CONTROLA_ESTOQUE, :PRD_ESTOQUE_MINIMO, :PRD_TIPO_PRODUTO,        ');
          Query.SQL.Add('         :PRD_LOCAL, :PRD_COMISSAO_PERC, :PRD_CALCULA_COMISSAO, :PRD_EDITADO, :PRD_APLICA_DESCONTO, :PRD_COD_FILIAL,             ');
          Query.SQL.Add('         :PRD_COD_BARRAS_CAIXA, :PRD_COD_ATACADO, :PRD_PRECO_CUSTO_ARMOL, :PRD_CAIXA_MASTER, :PRD_QTDE_CAIXA,                    ');
          Query.SQL.Add('         :PRD_EXPORTAR, :PRD_QTDE_ARMOL, :PRD_ESTOQUE_MINIMO_NF, :PRD_DT_CADASTRO, :PRD_REFERENCIA,                              ');
          Query.SQL.Add('         :PRD_DT_ULTIMO_LANCAMENTO, :PRD_OBSERVACAO, :PRD_CATALOGO, :PRD_METRAGEM_CUBICA, :PRD_DT_INI_PROM,                      ');
          Query.SQL.Add('         :PRD_DT_FIM_PROM, :PRD_VALOR_PROM, :PRD_BALANCA_TECLA, :PRD_BALANCA_VALIDADE, :PRD_BALANCA_TIPO,                        ');
          Query.SQL.Add('         :PRD_BALANCA_CODIGO, :PRD_PRECO_TABLET, :PRD_PRECO_CUSTO_LIQ, :PRD_SELECIONADO, :PRD_FRACIONADO,                        ');
          Query.SQL.Add('         :PRD_SITE_DESCRICAO, :PRD_SITE_ALTURA, :PRD_SITE_LARGURA, :PRD_SITE_COMPRIMENTO, :PRD_SITE_IMAGEM1,                     ');
          Query.SQL.Add('         :PRD_SITE_IMAGEM2, :PRD_SITE_IMAGEM3, :PRD_APLICA_DESCONTO_TABLET, :PRD_LOCAL_PREPARO, :PRD_ESTOQUE,                    ');
          Query.SQL.Add('         :PRD_ESTOQUE_NF, :PRD_SITE_UN_VENDA, :PRD_SITE_QTDE_CAIXA, :PRD_SITE_PRECO_VENDA, :PRD_FATOR_VOLUME,                    ');
          Query.SQL.Add('         :PRD_VOLUME, :PRD_UTILIZAR_GRADE, :PRD_CODIGO_CARDAPIO, :PRD_LIMITE_DESCONTO, :PRD_CUSTO_PRATELEIRA,                    ');
          Query.SQL.Add('         :PRD_CODIGO_ANP, :PRD_PERCENTUAL_GLP, :PRD_PERCENTUAL_GAS_NACIONAL, :PRD_PERCENTUAL_GAS_IMPORTADO,                      ');
          Query.SQL.Add('         :PRD_PRECO_KG_ICMS, :PRD_KG_UNID_GLP, :PRD_DESC_PROD_ANP, :PRD_CONGELADOR, :PRD_GELADEIRA, :PRD_FORNECEDOR,             ');
          Query.SQL.Add('         :PRD_CUSTO1, :PRD_CUSTO2, :PRD_CUSTO3, :PRD_PERC1, :PRD_PERC2, :PRD_STATUS_CIRCULACAO, :PRD_ESPECIAL,                   ');
          Query.SQL.Add('         :PRD_PRECO_VENDA_ATACADO, :PRD_PRECO_VENDA_VAREJO, :PRD_PRECO_VENDA_SHOPPING, :PRD_MEDICAMENTO,                         ');
          Query.SQL.Add('         :PRD_PRECO_MAX_CONSUMIDOR, :PRD_CODIGO_ANVISA, :PRD_RET_BASE_CFINAL_FORA, :PRD_RET_BASE_REVENDA_FORA,                   ');
          Query.SQL.Add('         :PRD_RET_BASE_CFINAL_DENTRO, :PRD_RET_BASE_REVENDA_DENTRO, :PRD_RET)                                                    ');
          Query.SQL.Add(' matching (PRD_EMPRESA, PRD_ID)                                                                                                  ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'PRD_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);


            AtualizarEstoqueProdutosHeranca(DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger,
                                            QueryExportar.FieldByName('prd_id').AsInteger);

            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
          on E : Exception do
          begin
            MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
          end;
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportarProdTributosEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PRODUTO_TRIBUTO                                                      ');
    QueryExportar.SQL.Add(' where                                                                                 ');
    QueryExportar.SQL.Add('     (TB_PRODUTO_TRIBUTO.PRDT_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )  ');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add('update or insert into TB_PRODUTO_TRIBUTO (PRDT_EMPRESA, PRDT_PRODUTO, PRDT_TIPO_PRODUTO, PRDT_ICMS_CST, PRDT_ICMS_ALIQ,     ');
          Query.SQL.Add('                                          PRDT_IPI_CST, PRDT_IPI_ALIQ, PRDT_PIS_CST_SAI, PRDT_PIS_NAT,                      ');
          Query.SQL.Add('                                          PRDT_PIS_ALIQ_SAI, PRDT_PIS_CST_ENT, PRDT_PIS_ALIQ_ENT, PRDT_CONFINS_CST_SAI,     ');
          Query.SQL.Add('                                          PRDT_CONFINS_NAT, PRDT_CONFINS_ALIQ_SAI, PRDT_CONFINS_CST_ENT,                    ');
          Query.SQL.Add('                                          PRDT_CONFINS_ALIQ_ENT, PRDT_ICMS_ORIGEM, PRDT_ICMS_CSOSN, PRDT_ICMS_ALIQ_CRED,    ');
          Query.SQL.Add('                                          PRDT_ICMS_MVA, PRDT_TRIBUTACAO_ECF, PRDT_ICMS_MOD_BC, PRDT_ICMS_ST_MOD_BC,        ');
          Query.SQL.Add('                                          PRDT_ICMS_ST_ALIQ, PRDT_ICMS_ST_RED_BC, PRDT_ICMS_RED_BC, PRDT_GRUPO_TRIB,        ');
          Query.SQL.Add('                                          PRDT_CEST, PRDT_CEST_NCM, PRDT_CALCULA_FCI, PRDT_CODIGO_FCI,                      ');
          Query.SQL.Add('                                          PRDT_CONTEUDO_IMPORTACAO, PRDT_ULTIMO_FCI, PRDT_DT_FCI, PRDT_FCP_ALIQ,            ');
          Query.SQL.Add('                                          PRDT_FCP_ST_ALIQ, PRDT_FCP_ST_BC_RET, PRDT_FCP_ST_VALOR_RET, PRDT_ST_BC_RET,      ');
          Query.SQL.Add('                                          PRDT_ST_VALOR_RET, PRDT_ICMS_VALOR_RET, PRDT_FCP_ST_ALIQ_RET, PRDT_MOT_DESON,     ');
          Query.SQL.Add('                                          PRDT_COD_BENEF, PRDT_DIF_ALIQ, PRDT_IPI_CST_ENT, PRDT_IPI_ALIQ_ENT)               ');
          Query.SQL.Add('values (:PRDT_EMPRESA, :PRDT_PRODUTO, :PRDT_TIPO_PRODUTO, :PRDT_ICMS_CST, :PRDT_ICMS_ALIQ, :PRDT_IPI_CST,                   ');
          Query.SQL.Add('        :PRDT_IPI_ALIQ, :PRDT_PIS_CST_SAI, :PRDT_PIS_NAT, :PRDT_PIS_ALIQ_SAI, :PRDT_PIS_CST_ENT, :PRDT_PIS_ALIQ_ENT,        ');
          Query.SQL.Add('        :PRDT_CONFINS_CST_SAI, :PRDT_CONFINS_NAT, :PRDT_CONFINS_ALIQ_SAI, :PRDT_CONFINS_CST_ENT, :PRDT_CONFINS_ALIQ_ENT,    ');
          Query.SQL.Add('        :PRDT_ICMS_ORIGEM, :PRDT_ICMS_CSOSN, :PRDT_ICMS_ALIQ_CRED, :PRDT_ICMS_MVA, :PRDT_TRIBUTACAO_ECF,                    ');
          Query.SQL.Add('        :PRDT_ICMS_MOD_BC, :PRDT_ICMS_ST_MOD_BC, :PRDT_ICMS_ST_ALIQ, :PRDT_ICMS_ST_RED_BC, :PRDT_ICMS_RED_BC,               ');
          Query.SQL.Add('        :PRDT_GRUPO_TRIB, :PRDT_CEST, :PRDT_CEST_NCM, :PRDT_CALCULA_FCI, :PRDT_CODIGO_FCI, :PRDT_CONTEUDO_IMPORTACAO,       ');
          Query.SQL.Add('        :PRDT_ULTIMO_FCI, :PRDT_DT_FCI, :PRDT_FCP_ALIQ, :PRDT_FCP_ST_ALIQ, :PRDT_FCP_ST_BC_RET, :PRDT_FCP_ST_VALOR_RET,     ');
          Query.SQL.Add('        :PRDT_ST_BC_RET, :PRDT_ST_VALOR_RET, :PRDT_ICMS_VALOR_RET, :PRDT_FCP_ST_ALIQ_RET, :PRDT_MOT_DESON,                  ');
          Query.SQL.Add('        :PRDT_COD_BENEF, :PRDT_DIF_ALIQ, :PRDT_IPI_CST_ENT, :PRDT_IPI_ALIQ_ENT)                                             ');
          Query.SQL.Add('matching (PRDT_EMPRESA, PRDT_PRODUTO)                                                                                       ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'PRDT_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportarProdUnidadeEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PRODUTO_UNIDADE                                                      ');
    QueryExportar.SQL.Add(' where                                                                                 ');
    QueryExportar.SQL.Add('     (TB_PRODUTO_UNIDADE.PRDU_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )  ');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add('update or insert into TB_PRODUTO_UNIDADE (PRDU_EMPRESA, PRDU_PRODUTO, PRDU_SEQUENCIA, PRDU_UNIDADE,                  ');
          Query.SQL.Add('                                          PRDU_FATOR_CONVERSAO, PRDU_QUANTIDADE, PRDU_PRECO_VENDA, PRDU_COD_BARRAS)  ');
          Query.SQL.Add('values (:PRDU_EMPRESA, :PRDU_PRODUTO, :PRDU_SEQUENCIA, :PRDU_UNIDADE, :PRDU_FATOR_CONVERSAO, :PRDU_QUANTIDADE,       ');
          Query.SQL.Add('        :PRDU_PRECO_VENDA, :PRDU_COD_BARRAS)                                                                         ');
          Query.SQL.Add('matching (PRDU_EMPRESA, PRDU_PRODUTO, PRDU_SEQUENCIA)                                                                ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'PRDU_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportarProdGradeEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PRODUTO_GRADE                                                      ');
    QueryExportar.SQL.Add(' where                                                                                 ');
    QueryExportar.SQL.Add('     (TB_PRODUTO_GRADE.PRDG_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )  ');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add('update or insert into TB_PRODUTO_GRADE (PRDG_EMPRESA, PRDG_PRODUTO, PRDG_GRADE, PRDG_REFERENCIA, PRDG_PRECO_VENDA) ');
          Query.SQL.Add('values (:PRDG_EMPRESA, :PRDG_PRODUTO, :PRDG_GRADE, :PRDG_REFERENCIA, :PRDG_PRECO_VENDA)                            ');
          Query.SQL.Add('matching (PRDG_EMPRESA, PRDG_PRODUTO, PRDG_GRADE)                                                                  ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'PRDG_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportarCodigoBarrasEmpresasHeranca(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('PRODUTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_PROD_CODIGO_BARRAS                                                      ');
    QueryExportar.SQL.Add(' where                                                                                    ');
    QueryExportar.SQL.Add('     (TB_PROD_CODIGO_BARRAS.PRDC_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )  ');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('PRODUTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('PRODUTO', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add('update or insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_COD_BARRAS, PRDC_SEQUENCIA,    ');
          Query.SQL.Add('                                             PRDC_PRINCIPAL, PRDC_CONVERSAO)                                 ');
          Query.SQL.Add('values (:PRDC_EMPRESA, :PRDC_PRODUTO, :PRDC_COD_BARRAS, :PRDC_SEQUENCIA, :PRDC_PRINCIPAL, :PRDC_CONVERSAO)   ');
          Query.SQL.Add('matching (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_COD_BARRAS)                                                       ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'PRDC_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportandoClienteGrupo(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('CLIENTE', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_CLIENTE_GRUPO                                                   ');
    QueryExportar.SQL.Add(' where                                                                            ');
    QueryExportar.SQL.Add('     (TB_CLIENTE_GRUPO.CLIG_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('CLIENTE', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('CLIENTE', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' update or insert into TB_CLIENTE_GRUPO (CLIG_EMPRESA, CLIG_ID, CLIG_DESCRICAO) ');
          Query.SQL.Add(' values (:CLIG_EMPRESA, :CLIG_ID, :CLIG_DESCRICAO)                              ');
          Query.SQL.Add(' matching (CLIG_EMPRESA, CLIG_ID)                                               ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'CLIG_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;

  //Exportando cliente
  UClassHerancaEmpresa.ExportandoCliente(pEmpresaDestino);
end;

procedure ExportandoCliente(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('CLIENTE', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_CLIENTE                                                           ');
    QueryExportar.SQL.Add(' where                                                                              ');
    QueryExportar.SQL.Add('     (TB_CLIENTE.CLI_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ')');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('CLIENTE', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        try
          vContador := vContador + 1;

          UClassHerancaEmpresa.MostraStatus('CLIENTE', vContador);

          Query.Close;
          Query.SQL.Clear;
          Query.SQL.Add(' update or insert into TB_CLIENTE (CLI_EMPRESA, CLI_ID, CLI_TIPO_PESSOA, CLI_RSOCIAL_NOME, CLI_FANTASIA_APELIDO,               ');
          Query.SQL.Add('                                   CLI_CNPJ_CPF, CLI_IE_RG, CLI_ENDERECO, CLI_COMPLEMENTO, CLI_NUMERO, CLI_BAIRRO,             ');
          Query.SQL.Add('                                   CLI_CIDADE, CLI_CEP, CLI_TELEFONE, CLI_FAX, CLI_CELULAR, CLI_EMAIL, CLI_CONTATO,            ');
          Query.SQL.Add('                                   CLI_OBSERVACAO, CLI_DT_CADASTRO, CLI_DT_NASCIMENTO, CLI_STATUS, CLI_LIMITE_CREDITO,         ');
          Query.SQL.Add('                                   CLI_NACIONALIDADE, CLI_ESTADO_CIVIL, CLI_PROFISSAO, CLI_EDITADO, CLI_PRAZO, CLI_SALDO,      ');
          Query.SQL.Add('                                   CLI_COMPRADOR_AUTORIZADO_1, CLI_COMPRADOR_AUTORIZADO_2, CLI_TEL_COMP_AUTORIZADO_1,          ');
          Query.SQL.Add('                                   CLI_TEL_COMP_AUTORIZADO_2, CLI_ESP_PERCENTUAL_DESCONTO, CLI_ESPECIAL, CLI_FORMA_PGTO,       ');
          Query.SQL.Add('                                   CLI_AJUSTE, CLI_VENDEDOR, CLI_BLOQUEADO, CLI_AJUSTAR, CLI_REGIME,                           ');
          Query.SQL.Add('                                   CLI_FORMA_PAGTO_TABLET, CLI_ALTERAR_FORMA_PAGTO, CLI_TABELA_PRECO, CLI_GRUPO,               ');
          Query.SQL.Add('                                   CLI_NR_PARCELAS, CLI_INTERVALO, CLI_REGIAO, CLI_TIPO_TRIBUTACAO, CLI_GERAR_BOLETOS,         ');
          Query.SQL.Add('                                   CLI_VCTO_BOLETO, CLI_PORCENTAGEM_MENSALIDADE, CLI_VALOR_MENSALIDADE, CLI_DT_INICIO,         ');
          Query.SQL.Add('                                   CLI_PERMITE_DESCONTO, CLI_COMISSAO_PREPOSTO, CLI_SELECIONADO, CLI_PLANO_CONTAS,             ');
          Query.SQL.Add('                                   CLI_PRECO_VENDA_CUSTO, CLI_MENSAGEM_ALERTA, CLI_NOME_MAE, CLI_GERAR_13,                     ');
          Query.SQL.Add('                                   CLI_ENDERECO_ENTREGA, CLI_ENDERECO_COBRANCA, CLI_DIAS_CARENCIA, CLI_SUPERVISOR,             ');
          Query.SQL.Add('                                   CLI_REDESPACHO, CLI_TIPO_FRETE_RED, CLI_CONTRATO_RESPONSAVEL, CLI_CONTRATO_CPF,             ');
          Query.SQL.Add('                                   CLI_CONTRATO_CI, CLI_CONTRATO, CLI_DT_CONTRATO, CLI_CONVENIO, CLI_REDE,                     ');
          Query.SQL.Add('                                   CLI_TRABALHO_ENDERECO, CLI_TRABALHO_NUMERO, CLI_TRABALHO_COMPLEMENTO,                       ');
          Query.SQL.Add('                                   CLI_TRABALHO_BAIRRO, CLI_TRABALHO_CEP, CLI_TRABALHO_RAZAO, CLI_TRABALHO_TELEFONE,           ');
          Query.SQL.Add('                                   CLI_TRABALHO_CIDADE, CLI_TRABALHO_UF, CLI_GERAR_FINANCEIRO)                                 ');
          Query.SQL.Add(' values (:CLI_EMPRESA, :CLI_ID, :CLI_TIPO_PESSOA, :CLI_RSOCIAL_NOME, :CLI_FANTASIA_APELIDO, :CLI_CNPJ_CPF, :CLI_IE_RG,         ');
          Query.SQL.Add('         :CLI_ENDERECO, :CLI_COMPLEMENTO, :CLI_NUMERO, :CLI_BAIRRO, :CLI_CIDADE, :CLI_CEP, :CLI_TELEFONE, :CLI_FAX,            ');
          Query.SQL.Add('         :CLI_CELULAR, :CLI_EMAIL, :CLI_CONTATO, :CLI_OBSERVACAO, :CLI_DT_CADASTRO, :CLI_DT_NASCIMENTO, :CLI_STATUS,           ');
          Query.SQL.Add('         :CLI_LIMITE_CREDITO, :CLI_NACIONALIDADE, :CLI_ESTADO_CIVIL, :CLI_PROFISSAO, :CLI_EDITADO, :CLI_PRAZO,                 ');
          Query.SQL.Add('         :CLI_SALDO, :CLI_COMPRADOR_AUTORIZADO_1, :CLI_COMPRADOR_AUTORIZADO_2, :CLI_TEL_COMP_AUTORIZADO_1,                     ');
          Query.SQL.Add('         :CLI_TEL_COMP_AUTORIZADO_2, :CLI_ESP_PERCENTUAL_DESCONTO, :CLI_ESPECIAL, :CLI_FORMA_PGTO, :CLI_AJUSTE,                ');
          Query.SQL.Add('         :CLI_VENDEDOR, :CLI_BLOQUEADO, :CLI_AJUSTAR, :CLI_REGIME, :CLI_FORMA_PAGTO_TABLET, :CLI_ALTERAR_FORMA_PAGTO,          ');
          Query.SQL.Add('         :CLI_TABELA_PRECO, :CLI_GRUPO, :CLI_NR_PARCELAS, :CLI_INTERVALO, :CLI_REGIAO, :CLI_TIPO_TRIBUTACAO,                   ');
          Query.SQL.Add('         :CLI_GERAR_BOLETOS, :CLI_VCTO_BOLETO, :CLI_PORCENTAGEM_MENSALIDADE, :CLI_VALOR_MENSALIDADE, :CLI_DT_INICIO,           ');
          Query.SQL.Add('         :CLI_PERMITE_DESCONTO, :CLI_COMISSAO_PREPOSTO, :CLI_SELECIONADO, :CLI_PLANO_CONTAS, :CLI_PRECO_VENDA_CUSTO,           ');
          Query.SQL.Add('         :CLI_MENSAGEM_ALERTA, :CLI_NOME_MAE, :CLI_GERAR_13, :CLI_ENDERECO_ENTREGA, :CLI_ENDERECO_COBRANCA,                    ');
          Query.SQL.Add('         :CLI_DIAS_CARENCIA, :CLI_SUPERVISOR, :CLI_REDESPACHO, :CLI_TIPO_FRETE_RED, :CLI_CONTRATO_RESPONSAVEL,                 ');
          Query.SQL.Add('         :CLI_CONTRATO_CPF, :CLI_CONTRATO_CI, :CLI_CONTRATO, :CLI_DT_CONTRATO, :CLI_CONVENIO, :CLI_REDE,                       ');
          Query.SQL.Add('         :CLI_TRABALHO_ENDERECO, :CLI_TRABALHO_NUMERO, :CLI_TRABALHO_COMPLEMENTO, :CLI_TRABALHO_BAIRRO,                        ');
          Query.SQL.Add('         :CLI_TRABALHO_CEP, :CLI_TRABALHO_RAZAO, :CLI_TRABALHO_TELEFONE, :CLI_TRABALHO_CIDADE, :CLI_TRABALHO_UF,               ');
          Query.SQL.Add('         :CLI_GERAR_FINANCEIRO )                                                                                               ');
          Query.SQL.Add(' matching (CLI_EMPRESA, CLI_ID)                                                                                                ');

          // Abrir Query de empresas que herdam dessa
          UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

          // Verificar se existem empresas que herdam
          if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
            Exit;

          // Percorre Empresas
          DMEmpresa.fdqryEMPRESAS_HERANCA.First;
          while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
          begin
            UClassExportarCadastro.ExportarCadastro(Query,
                                                    QueryExportar,
                                                    'CLI_EMPRESA',
                                                    DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
            DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
          end;
        except
          //except silencioso
        end;
        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportandoVendedor(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('VENDEDOR', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_VENDEDOR                                                     ');
    QueryExportar.SQL.Add(' where                                                                         ');
    QueryExportar.SQL.Add('     (TB_VENDEDOR.VDR_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('VENDEDOR', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        vContador := vContador + 1;

        UClassHerancaEmpresa.MostraStatus('VENDEDOR', vContador);

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_VENDEDOR (VDR_EMPRESA, VDR_ID, VDR_TIPO_PESSOA, VDR_RSOCIAL_NOME, VDR_FANTASIA_APELIDO,        ');
        Query.SQL.Add('                                    VDR_CNPJ_CPF, VDR_IE_RG, VDR_ENDERECO, VDR_COMPLEMENTO, VDR_NUMERO, VDR_BAIRRO,      ');
        Query.SQL.Add('                                    VDR_CIDADE, VDR_CEP, VDR_TELEFONE, VDR_FAX, VDR_CELULAR, VDR_EMAIL, VDR_CONTATO,     ');
        Query.SQL.Add('                                    VDR_OBSERVACAO, VDR_DT_CADASTRO, VDR_DT_NASCIMENTO, VDR_STATUS, VDR_COMISSAO,        ');
        Query.SQL.Add('                                    VDR_SUPERVISOR, VDR_SENHA, VDR_LOGIN, VDR_OBJETIVO_VENDA, VDR_PREMIO_OBJ_VENDA,      ');
        Query.SQL.Add('                                    VDR_ADIMPLENCIA, VDR_PREMIO_ADIMPLENCIA, VDR_FORNECEDOR, VDR_COD_SUPERVISOR,         ');
        Query.SQL.Add('                                    VDR_SALDO_FLEX_CONCEDIDO, VDR_SALDO_FLEX_CONSOLIDADO, VDR_UTILIZA_SALDO_FLEX)        ');
        Query.SQL.Add(' values (:VDR_EMPRESA, :VDR_ID, :VDR_TIPO_PESSOA, :VDR_RSOCIAL_NOME, :VDR_FANTASIA_APELIDO, :VDR_CNPJ_CPF, :VDR_IE_RG,   ');
        Query.SQL.Add('         :VDR_ENDERECO, :VDR_COMPLEMENTO, :VDR_NUMERO, :VDR_BAIRRO, :VDR_CIDADE, :VDR_CEP, :VDR_TELEFONE, :VDR_FAX,      ');
        Query.SQL.Add('         :VDR_CELULAR, :VDR_EMAIL, :VDR_CONTATO, :VDR_OBSERVACAO, :VDR_DT_CADASTRO, :VDR_DT_NASCIMENTO, :VDR_STATUS,     ');
        Query.SQL.Add('         :VDR_COMISSAO, :VDR_SUPERVISOR, :VDR_SENHA, :VDR_LOGIN, :VDR_OBJETIVO_VENDA, :VDR_PREMIO_OBJ_VENDA,             ');
        Query.SQL.Add('         :VDR_ADIMPLENCIA, :VDR_PREMIO_ADIMPLENCIA, :VDR_FORNECEDOR, :VDR_COD_SUPERVISOR, :VDR_SALDO_FLEX_CONCEDIDO,     ');
        Query.SQL.Add('         :VDR_SALDO_FLEX_CONSOLIDADO, :VDR_UTILIZA_SALDO_FLEX)                                                           ');
        Query.SQL.Add(' matching (VDR_EMPRESA, VDR_ID)                                                                                          ');

        // Abrir Query de empresas que herdam dessa
        UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

        // Verificar se existem empresas que herdam
        if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
          Exit;

        // Percorre Empresas
        DMEmpresa.fdqryEMPRESAS_HERANCA.First;
        while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
        begin
          UClassExportarCadastro.ExportarCadastro(Query,
                                                  QueryExportar,
                                                  'VDR_EMPRESA',
                                                  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
          DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
        end;

        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportandoTransportador(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('TRANSPORTADOR', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_TRANSPORTADOR                                                      ');
    QueryExportar.SQL.Add(' where                                                                               ');
    QueryExportar.SQL.Add('     (TB_TRANSPORTADOR.TRANSP_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('TRANSPORTADOR', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        vContador := vContador + 1;

        UClassHerancaEmpresa.MostraStatus('TRANSPORTADOR', vContador);

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_TRANSPORTADOR (TRANSP_EMPRESA, TRANSP_ID, TRANSP_RSOCIAL_NOME, TRANSP_FANTASIA,                   ');
        Query.SQL.Add('                                         TRANSP_CPF_CNPJ, TRANSP_IE_RG, TRANSP_DT_CADASTRO, TRANSP_EMAIL,                   ');
        Query.SQL.Add('                                         TRANSP_ENDERECO, TRANSP_FAX, TRANSP_CIDADE, TRANSP_OBS, TRANSP_TIPO_PESSOA,        ');
        Query.SQL.Add('                                         TRANSP_PLACA, TRANSP_STATUS, TRANSP_CEP, TRANSP_NUMERO, TRANSP_COMPLEMENTO,        ');
        Query.SQL.Add('                                         TRANSP_BAIRRO, TRANSP_CONTATO, TRANSP_TELEFONE, TRANSP_CELULAR, TRANSP_PLACA_UF)   ');
        Query.SQL.Add(' values (:TRANSP_EMPRESA, :TRANSP_ID, :TRANSP_RSOCIAL_NOME, :TRANSP_FANTASIA, :TRANSP_CPF_CNPJ, :TRANSP_IE_RG,              ');
        Query.SQL.Add('         :TRANSP_DT_CADASTRO, :TRANSP_EMAIL, :TRANSP_ENDERECO, :TRANSP_FAX, :TRANSP_CIDADE, :TRANSP_OBS,                    ');
        Query.SQL.Add('         :TRANSP_TIPO_PESSOA, :TRANSP_PLACA, :TRANSP_STATUS, :TRANSP_CEP, :TRANSP_NUMERO, :TRANSP_COMPLEMENTO,              ');
        Query.SQL.Add('         :TRANSP_BAIRRO, :TRANSP_CONTATO, :TRANSP_TELEFONE, :TRANSP_CELULAR, :TRANSP_PLACA_UF)                              ');
        Query.SQL.Add(' matching (TRANSP_EMPRESA, TRANSP_ID)                                                                                       ');

        // Abrir Query de empresas que herdam dessa
        UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

        // Verificar se existem empresas que herdam
        if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
          Exit;

        // Percorre Empresas
        DMEmpresa.fdqryEMPRESAS_HERANCA.First;
        while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
        begin
          UClassExportarCadastro.ExportarCadastro(Query,
                                                  QueryExportar,
                                                  'TRANSP_EMPRESA',
                                                  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
          DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
        end;

        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportandoFornecedor(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('FORNECEDOR', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_FORNECEDOR                                                  ');
    QueryExportar.SQL.Add(' where                                                                        ');
    QueryExportar.SQL.Add('     (TB_FORNECEDOR.FOR_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('FORNECEDOR', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        vContador := vContador + 1;

        UClassHerancaEmpresa.MostraStatus('FORNECEDOR', vContador);

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_FORNECEDOR (FOR_EMPRESA, FOR_ID, FOR_TIPO_PESSOA, FOR_RSOCIAL_NOME, FOR_FANTASIA_APELIDO,         ');
        Query.SQL.Add('                                      FOR_CNPJ_CPF, FOR_IE_RG, FOR_ENDERECO, FOR_COMPLEMENTO, FOR_NUMERO, FOR_BAIRRO,       ');
        Query.SQL.Add('                                      FOR_CIDADE, FOR_CEP, FOR_TELEFONE, FOR_FAX, FOR_CELULAR, FOR_EMAIL, FOR_CONTATO,      ');
        Query.SQL.Add('                                      FOR_OBSERVACAO, FOR_DT_CADASTRO, FOR_DT_NASCIMENTO, FOR_STATUS, FOR_REGIME,           ');
        Query.SQL.Add('                                      FOR_PLANO_CONTAS, FOR_DOC_EXTERIOR, FOR_EXTERIOR, FOR_PARTICIPA_COTACAO,              ');
        Query.SQL.Add('                                      FOR_USUARIO_COTACAO, FOR_SENHA_COTACAO, FOR_TIPO_ASSINATURA, FOR_MULTIPLICADOR)       ');
        Query.SQL.Add(' values (:FOR_EMPRESA, :FOR_ID, :FOR_TIPO_PESSOA, :FOR_RSOCIAL_NOME, :FOR_FANTASIA_APELIDO, :FOR_CNPJ_CPF, :FOR_IE_RG,      ');
        Query.SQL.Add('         :FOR_ENDERECO, :FOR_COMPLEMENTO, :FOR_NUMERO, :FOR_BAIRRO, :FOR_CIDADE, :FOR_CEP, :FOR_TELEFONE, :FOR_FAX,         ');
        Query.SQL.Add('         :FOR_CELULAR, :FOR_EMAIL, :FOR_CONTATO, :FOR_OBSERVACAO, :FOR_DT_CADASTRO, :FOR_DT_NASCIMENTO, :FOR_STATUS,        ');
        Query.SQL.Add('         :FOR_REGIME, :FOR_PLANO_CONTAS, :FOR_DOC_EXTERIOR, :FOR_EXTERIOR, :FOR_PARTICIPA_COTACAO, :FOR_USUARIO_COTACAO,    ');
        Query.SQL.Add('         :FOR_SENHA_COTACAO, :FOR_TIPO_ASSINATURA, :FOR_MULTIPLICADOR)                                                      ');
        Query.SQL.Add(' matching (FOR_EMPRESA, FOR_ID)                                                                                             ');

        // Abrir Query de empresas que herdam dessa
        UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

        // Verificar se existem empresas que herdam
        if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
          Exit;

        // Percorre Empresas
        DMEmpresa.fdqryEMPRESAS_HERANCA.First;
        while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
        begin
          UClassExportarCadastro.ExportarCadastro(Query,
                                                  QueryExportar,
                                                  'FOR_EMPRESA',
                                                  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
          DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
        end;

        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportandoTabelaPreco(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('TABELA_PRECO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_TABELA_PRECO                                                   ');
    QueryExportar.SQL.Add(' where                                                                           ');
    QueryExportar.SQL.Add('     (TB_TABELA_PRECO.TBP_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('TABELA_PRECO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        vContador := vContador + 1;

        UClassHerancaEmpresa.MostraStatus('TABELA_PRECO', vContador);

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_TABELA_PRECO (TBP_EMPRESA, TBP_ID, TBP_STATUS, TBP_DESCRICAO, TBP_TIPO, TBP_DESCONTO_ACRESCIMO,  ');
        Query.SQL.Add('                                        TBP_FORMA_PAGTO, TBP_ALTERA_FORMA_PAGTO, TBP_COMISSAO, TBP_VALOR_EXCEDENTE,        ');
        Query.SQL.Add('                                        TBP_COMISSAO_SUPERVISOR, TBP_FILTRAR_PROMOCAO)                                     ');
        Query.SQL.Add(' values (:TBP_EMPRESA, :TBP_ID, :TBP_STATUS, :TBP_DESCRICAO, :TBP_TIPO, :TBP_DESCONTO_ACRESCIMO, :TBP_FORMA_PAGTO,         ');
        Query.SQL.Add('         :TBP_ALTERA_FORMA_PAGTO, :TBP_COMISSAO, :TBP_VALOR_EXCEDENTE, :TBP_COMISSAO_SUPERVISOR, :TBP_FILTRAR_PROMOCAO)    ');
        Query.SQL.Add(' matching (TBP_EMPRESA, TBP_ID)                                                                                            ');

        // Abrir Query de empresas que herdam dessa
        UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

        // Verificar se existem empresas que herdam
        if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
          Exit;

        // Percorre Empresas
        DMEmpresa.fdqryEMPRESAS_HERANCA.First;
        while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
        begin
          UClassExportarCadastro.ExportarCadastro(Query,
                                                  QueryExportar,
                                                  'TBP_EMPRESA',
                                                  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
          DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
        end;

        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure ExportandoFormaPgto(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  UClassHerancaEmpresa.MostraMensagem('Exportando Forma de Pgto');

  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('FORMA_PAGTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_FORMA_PAGTO                                                   ');
    QueryExportar.SQL.Add(' where                                                                          ');
    QueryExportar.SQL.Add('     (TB_FORMA_PAGTO.FPG_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('FORMA_PAGTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        vContador := vContador + 1;

        UClassHerancaEmpresa.MostraStatus('FORMA_PAGTO', vContador);

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_FORMA_PAGTO (FPG_EMPRESA, FPG_ID, FPG_DESCRICAO, FPG_DESCRICAO_RESUMIDA, FPG_NR_PARCELAS,        ');
        Query.SQL.Add('                                       FPG_ACRES_DESC, FPG_VALOR_ACRES_DESC, FPG_STATUS, FPG_ENTRADA, FPG_ESPECIE_MOEDA,   ');
        Query.SQL.Add('                                       FPG_TAXA_CARTAO, FPG_AJUSTAR, FPG_APLICAR_ACRES_DESC, FPG_EXPORTAR,                 ');
        Query.SQL.Add('                                       FPG_VALOR_MINIMO, FPG_NOTA_FISCAL, FPG_AJUSTE, FPG_APLICAR_DESPESA,                 ');
        Query.SQL.Add('                                       FPG_VALOR_DESPESA, FPG_VALOR_PEDIDO_DESPESA, FPG_FORMA_PAGTO_NFE, FPG_USAR_NFCE,    ');
        Query.SQL.Add('                                       FPG_USAR_NFE, FPG_PERMITIR_TROCO, FPG_ORDEM, FPG_IMPRIME_NO_PEDIDO,                 ');
        Query.SQL.Add('                                       FPG_PLANO_CONTAS, FPG_EMITIR_FINALIZAR, FPG_BANCO, FPG_BANCO_AGENCIA,               ');
        Query.SQL.Add('                                       FPG_NUMERO_CONTA)                                                                   ');
        Query.SQL.Add(' values (:FPG_EMPRESA, :FPG_ID, :FPG_DESCRICAO, :FPG_DESCRICAO_RESUMIDA, :FPG_NR_PARCELAS, :FPG_ACRES_DESC,                ');
        Query.SQL.Add('         :FPG_VALOR_ACRES_DESC, :FPG_STATUS, :FPG_ENTRADA, :FPG_ESPECIE_MOEDA, :FPG_TAXA_CARTAO, :FPG_AJUSTAR,             ');
        Query.SQL.Add('         :FPG_APLICAR_ACRES_DESC, :FPG_EXPORTAR, :FPG_VALOR_MINIMO, :FPG_NOTA_FISCAL, :FPG_AJUSTE, :FPG_APLICAR_DESPESA,   ');
        Query.SQL.Add('         :FPG_VALOR_DESPESA, :FPG_VALOR_PEDIDO_DESPESA, :FPG_FORMA_PAGTO_NFE, :FPG_USAR_NFCE, :FPG_USAR_NFE,               ');
        Query.SQL.Add('         :FPG_PERMITIR_TROCO, :FPG_ORDEM, :FPG_IMPRIME_NO_PEDIDO, :FPG_PLANO_CONTAS, :FPG_EMITIR_FINALIZAR, :FPG_BANCO,    ');
        Query.SQL.Add('         :FPG_BANCO_AGENCIA, :FPG_NUMERO_CONTA)                                                                            ');
        Query.SQL.Add(' matching (FPG_EMPRESA, FPG_ID)                                                                                            ');

        // Abrir Query de empresas que herdam dessa
        UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

        // Verificar se existem empresas que herdam
        if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
          Exit;

        // Percorre Empresas
        DMEmpresa.fdqryEMPRESAS_HERANCA.First;
        while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
        begin
          UClassExportarCadastro.ExportarCadastro(Query,
                                                  QueryExportar,
                                                  'FPG_EMPRESA',
                                                  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
          DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
        end;

        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;

  //Exporto as Parcelas
  UClassHerancaEmpresa.MostraMensagem('Exportando Parcelas da Forma de Pgto');
  UClassHerancaEmpresa.ExportandoFormaPgtoParcelas(pEmpresaDestino);
  UClassHerancaEmpresa.MostraMensagem('');
end;

procedure ExportandoFormaPgtoParcelas(pEmpresaDestino: Integer);
var
  Query, QueryExportar: TFDQuery;
  vContador: Integer;
begin
  Query := TFDQuery.Create(nil);
  QueryExportar := TFDQuery.Create(nil);

  Query.Connection := DMBase.fdconBase;
  Query.Transaction := DMEmpresa.fdtrnsEmpresa;

  QueryExportar.Connection := DMBase.fdconBase;
  QueryExportar.Transaction := DMEmpresa.fdtrnsEmpresa;

  try
    vContador := 0;

    UClassHerancaEmpresa.MostraStatus('FORMA_PGTO', 0);

    QueryExportar.Close;
    QueryExportar.SQL.Clear;
    QueryExportar.SQL.Add(' Select * from TB_FORMA_PAGTO_PARCELAS                                                    ');
    QueryExportar.SQL.Add(' where                                                                                    ');
    QueryExportar.SQL.Add('     (TB_FORMA_PAGTO_PARCELAS.FPGP_EMPRESA = ' + IntToStr(TGlobal.GetInstance.EmpId) + ' )');
    QueryExportar.Open();

    if (QueryExportar.RecordCount > 0) then
    begin
      QueryExportar.Last;
      QueryExportar.First;

      UClassHerancaEmpresa.ConfiguraProgresso('FORMA_PGTO', QueryExportar.RecordCount);

      while not(QueryExportar.Eof) do
      begin
        vContador := vContador + 1;

        UClassHerancaEmpresa.MostraStatus('FORMA_PGTO', vContador);

        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update or insert into TB_FORMA_PAGTO_PARCELAS (FPGP_EMPRESA, FPGP_FORMA_PAGTO, FPGP_SEQUENCIA, FPGP_PRAZO_DIAS, ');
        Query.SQL.Add('                                                FPGP_ESPECIE_MOEDA)                                              ');
        Query.SQL.Add(' values (:FPGP_EMPRESA, :FPGP_FORMA_PAGTO, :FPGP_SEQUENCIA, :FPGP_PRAZO_DIAS, :FPGP_ESPECIE_MOEDA)               ');
        Query.SQL.Add(' matching (FPGP_EMPRESA, FPGP_FORMA_PAGTO, FPGP_SEQUENCIA)                                                       ');

        // Abrir Query de empresas que herdam dessa
        UClassEmpresa.AbrirQueryEmpresaHeranca(TGlobal.GetInstance.EmpId, pEmpresaDestino);

        // Verificar se existem empresas que herdam
        if not(DMEmpresa.fdqryEMPRESAS_HERANCA.RecordCount > 0) then
          Exit;

        // Percorre Empresas
        DMEmpresa.fdqryEMPRESAS_HERANCA.First;
        while not(DMEmpresa.fdqryEMPRESAS_HERANCA.Eof) do
        begin
          UClassExportarCadastro.ExportarCadastro(Query,
                                                  QueryExportar,
                                                  'FPGP_EMPRESA',
                                                  DMEmpresa.fdqryEMPRESAS_HERANCAEMPC_EMPRESA.AsInteger);
          DMEmpresa.fdqryEMPRESAS_HERANCA.Next;
        end;

        QueryExportar.Next;
      end;
    end;
  finally
    FreeAndNil(Query);
    FreeAndNil(QueryExportar);
  end;
end;

procedure AtualizarEstoqueProdutosHeranca(pEmpresa, pProduto: Integer);
var
  vAberturaPedido: TParametro;
  pQuery, pQueryEstoque: TFDQuery;
begin
  try
    pQuery := TFDQuery.Create(nil);
    pQuery.Connection := DMBase.fdconBase;
    pQuery.Transaction := DMEmpresa.fdtrnsEmpresa;

    pQueryEstoque := TFDQuery.Create(nil);
    pQueryEstoque.Transaction := DMEmpresa.fdtrnsEmpresa;
    pQueryEstoque.Connection := DMBase.fdconBase;

    pQuery.Close;
    pQuery.SQL.Clear;
    pQuery.SQL.Add(' select * from tb_produto                   ');
    pQuery.SQL.Add(' where (tb_produto.prd_empresa = :pempresa) ');
    pQuery.SQL.Add('   and (tb_produto.prd_id = :prd_id)        ');
    pQuery.ParamByName('pempresa').AsInteger := pEmpresa;
    pQuery.ParamByName('prd_id').AsInteger := pProduto;
    pQuery.Open();
    pQuery.First;
    while not(pQuery.Eof) do
    begin
      pQueryEstoque.Close;
      pQueryEstoque.SQL.Clear;
      pQueryEstoque.SQL.Add(' update TB_PRODUTO set PRD_ESTOQUE = :pEstoque,                 ');
      pQueryEstoque.SQL.Add('                       PRD_ESTOQUE_NF = :pEstoqueNF             ');
      pQueryEstoque.SQL.Add(' where (tb_produto.prd_empresa = :pempresa)                     ');
      pQueryEstoque.SQL.Add('   and (tb_produto.prd_id = :prd_id)                            ');
      pQueryEstoque.ParamByName('pempresa').AsInteger := pEmpresa;
      pQueryEstoque.ParamByName('prd_id').AsInteger := pProduto;
      pQueryEstoque.ParamByName('pEstoque').AsCurrency := RetornarEstoqueProduto(pEmpresa, pProduto);
      pQueryEstoque.ParamByName('pEstoqueNF').AsCurrency := RetornarEstoqueProdutoNF(pEmpresa, pProduto);
      pQueryEstoque.ExecSQL;;
      pQueryEstoque.Close;
      pQuery.Next;
    end;
  finally
    pQuery.Close;
    FreeAndNil(pQuery);
  end;
end;

function RetornarEstoqueProduto(pEmpresa, pProdutoId: Integer; pTransacao: TFDTransaction = nil): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    if (pTransacao <> nil) then
      Query.Transaction := pTransacao
    else
      Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto ');
    Query.SQL.Add('from tb_produto                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := pEmpresa;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.Open;
    vEstoque := Query.FieldByName('estoque_produto').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEstoque;
end;

function RetornarEstoqueProdutoNF(pEmpresa, pProdutoId: Integer; pTransacao: TFDTransaction = nil): Currency;
var
  Query: TFDQuery;
  vEstoque: Currency;
begin
  Result := 0;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    if (pTransacao <> nil) then
      Query.Transaction := pTransacao
    else
      Query.Transaction := DMBase.fdtrnsBase;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('select                                                    ');
    Query.SQL.Add(' (select coalesce (produto_estoque, 0) from sp_produto_estoque_nf (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as estoque_produto ');
    Query.SQL.Add('from tb_produto                                           ');
    Query.SQL.Add('where                                                     ');
    Query.SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)             ');
    Query.SQL.Add('   and (tb_produto.prd_id = :prd_id) ');
    Query.ParamByName('prd_empresa').AsInteger := pEmpresa;
    Query.ParamByName('prd_id').AsInteger := pProdutoId;
    Query.Open;
    vEstoque := Query.FieldByName('estoque_produto').AsCurrency;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vEstoque;
end;

end.
