unit UClassImportacaoWGestor;

interface
  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB;

  procedure AbrirConexaoMDB(Caminho : string);
  procedure CarregarEmpresas;
  procedure FinalizarTransacoes;
  //Parmasoft
  procedure ImportarClienteMDB;
  procedure ImportarProdutoMDB;
  procedure ImportarGrupoMDB;
  procedure ImportarMarcaMDB;
  procedure ImportarLigacaoMDB;
  procedure ImportarFornecedorMDB;
  procedure ImportarFinanceiroMDB();
  procedure ImportarVendedorMDB;
  procedure ImportarComandaMDB;
  procedure ImportarComposicaoMDB;
  procedure IncluirTributacaoProduto(Empresa, IdProduto, Grupo_Tributacao: Integer; Classificacao_Tributaria, Cst_Ipi, Cst_Pis_Saida, Natureza_Pis,
                                     Cst_Pis_Entrada, Cst_Cofins_Saida, Natureza_Cofins, Cst_Cofins_Entrada, Origem_Icms, Csosn_Icms : string;
                                     Aliquota_ICMS, Aliquota_Ipi, Aliquota_Pis_Saida, Aliquota_Pis_Entrada, Aliquota_Cofins_Saida,
                                     Aliquota_Cofins_Entrada, Credito_Aliquota_Icms : Currency; pTransacao: TFDTransaction);
  procedure CorrigeMovimentacao(TipoEstoque : String; DataMovimentacao : TDate); //Corrige a primeira linha de movimentação do estoque.
  procedure AtualizaDataUltimaEntrada; //Atualiza data da ultima entrada no produto Armol.
  procedure AtualizaQuantidadeCaixaMaster; //Atualiza a quantidade das caixas master dos produtos.
  procedure AtualizaPrecoVenda;
  Procedure AtualizaPrecoCotacao(Empresa, IdLigacao : Integer; LigPrecoVenda : Currency);
  procedure AtualizaProdutoLigacao;
  Procedure LimparTabelasImportacao();

  //Atualização de financeiro do TekSystem
  procedure AtualizaFinanceiroComercial(CaminhoDB : string);


  //Funções
  function RetornaCodMunicipio(NomeCidade : String) : string;
  function RetornaMeuCodigoCidade(CodMunicipio : String) : integer;
  function AtualizarEstoque(Empresa, IdProduto : Integer; Estoque : Currency; TipoEstoque : String; DataMovimento : TDate) : Boolean;
  function ClienteImportado(IdCliente : Integer) : Integer;
  function DuplicidadeFornecedor(CNPJ, CPF : string; Tipo : integer) : Integer;

  //Exportação
  procedure ExportarGrupo(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
  procedure ExportarMarca(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
  procedure ExportarSubGrupo(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
  procedure ExportarProduto(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
  procedure ExportarProdutoTributo(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);

  //Exportação MDB
  procedure ExportarProdutoMDB(pCaminhoDB : string);


implementation

uses UDMBase, UManImportacaoWGestor, UDMImportacaoWGestor, UClassGlobal,
  UClassRecebimento, UClassCliente, UClassRegiao, UClassImportacaoProduto, UClassImportacaoDados, UClassProduto, UMovExportacaoWgestor;

procedure ExportarGrupo(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
var
  QryOrigem, QryDestino: TFDQuery;
  dtsProduto : TDataSource;
begin
   QryOrigem := TFDQuery.Create(nil);
   QryOrigem.Connection := DMBase.fdconBase;
   QryOrigem.Transaction := pTransacao;

   QryDestino := TFDQuery.Create(nil);
   QryDestino.Connection := DMBase.fdconBase;
   QryDestino.Transaction := pTransacao;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := QryOrigem;

  try
    with QryOrigem do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select PGRU_EMPRESA, PGRU_ID, PGRU_DESCRICAO');
      SQL.Add('from TB_PROD_GRUPO where PGRU_EMPRESA = :PGRU_EMPRESA ');
      ParamByName('PGRU_EMPRESA').AsInteger := pEmpresaOrigem;
      Open;
    end;

    with frmImportacaoWgestor do
    begin
      gridExportacao.DataSource := nil;
      gridExportacao.Columns.Clear;
      QryOrigem.DisableControls;
      gridExportacao.DataSource := dtsProduto;
      QryOrigem.EnableControls;
    end;

    QryOrigem.First;

    with QryDestino do
    begin
      while not (QryOrigem.Eof) do
      begin
        SQL.Clear;
        SQL.Add('insert into TB_PROD_GRUPO (PGRU_EMPRESA, PGRU_ID, PGRU_DESCRICAO)');
        SQL.Add('values (:PGRU_EMPRESA, :PGRU_ID, :PGRU_DESCRICAO)');
        ParamByName('PGRU_EMPRESA').AsInteger  := pEmpresaDestino;
        ParamByName('PGRU_ID').AsInteger       := QryOrigem.FieldByName('PGRU_ID').AsInteger;
        ParamByName('PGRU_DESCRICAO').AsString := QryOrigem.FieldByName('PGRU_DESCRICAO').AsString;
        ExecSQL();

        QryOrigem.Next;
      end;
      UClassImportacaoDados.AtualizaSequencial(pEmpresaDestino, QryOrigem.FieldByName('PGRU_ID').AsInteger, 'TB_PROD_GRUPO');
    end;
  finally
    FreeAndNil(QryOrigem);
    FreeAndNil(QryDestino);
  end;
end;

procedure ExportarMarca(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
var
  QryOrigem, QryDestino: TFDQuery;
  dtsProduto : TDataSource;
begin
   QryOrigem := TFDQuery.Create(nil);
   QryOrigem.Connection := DMBase.fdconBase;
   QryOrigem.Transaction := pTransacao;

   QryDestino := TFDQuery.Create(nil);
   QryDestino.Connection := DMBase.fdconBase;
   QryDestino.Transaction := pTransacao;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := QryOrigem;

  try
    with QryOrigem do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select PMAR_EMPRESA, PMAR_ID, PMAR_DESCRICAO');
      SQL.Add('from TB_PROD_MARCA where PMAR_EMPRESA = :PMAR_EMPRESA ');
      ParamByName('PMAR_EMPRESA').AsInteger := pEmpresaOrigem;
      Open;
    end;

    with frmImportacaoWgestor do
    begin
      gridExportacao.DataSource := nil;
      gridExportacao.Columns.Clear;
      QryOrigem.DisableControls;
      gridExportacao.DataSource := dtsProduto;
      QryOrigem.EnableControls;
    end;

    QryOrigem.First;

    with QryDestino do
    begin
      while not (QryOrigem.Eof) do
      begin
        SQL.Clear;
        SQL.Add('insert into TB_PROD_MARCA (PMAR_EMPRESA, PMAR_ID, PMAR_DESCRICAO)');
        SQL.Add('values (:PMAR_EMPRESA, :PMAR_ID, :PMAR_DESCRICAO) ');
        ParamByName('PMAR_EMPRESA').AsInteger  := pEmpresaDestino;
        ParamByName('PMAR_ID').AsInteger       := QryOrigem.FieldByName('PMAR_ID').AsInteger;
        ParamByName('PMAR_DESCRICAO').AsString := QryOrigem.FieldByName('PMAR_DESCRICAO').AsString;
        ExecSQL();

        QryOrigem.Next;
      end;
      UClassImportacaoDados.AtualizaSequencial(pEmpresaDestino, QryOrigem.FieldByName('PMAR_ID').AsInteger, 'TB_PROD_MARCA');
    end;
  finally
    FreeAndNil(QryOrigem);
    FreeAndNil(QryDestino);
  end;
end;

procedure ExportarSubGrupo(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
var
  QryOrigem, QryDestino: TFDQuery;
  dtsProduto : TDataSource;
begin
   QryOrigem := TFDQuery.Create(nil);
   QryOrigem.Connection := DMBase.fdconBase;
   QryOrigem.Transaction := pTransacao;

   QryDestino := TFDQuery.Create(nil);
   QryDestino.Connection := DMBase.fdconBase;
   QryDestino.Transaction := pTransacao;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := QryOrigem;

  try
    with QryOrigem do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select PSGR_EMPRESA, PSGR_ID, PSGR_DESCRICAO, PSGR_GRUPO');
      SQL.Add('from TB_PROD_SUB_GRUPO where PSGR_EMPRESA = :PSGR_EMPRESA ');
      ParamByName('PSGR_EMPRESA').AsInteger := pEmpresaOrigem;
      Open;
    end;

    with frmImportacaoWgestor do
    begin
      gridExportacao.DataSource := nil;
      gridExportacao.Columns.Clear;
      QryOrigem.DisableControls;
      gridExportacao.DataSource := dtsProduto;
      QryOrigem.EnableControls;
    end;

    QryOrigem.First;

    with QryDestino do
    begin
      while not (QryOrigem.Eof) do
      begin
        SQL.Clear;
        SQL.Add('insert into TB_PROD_SUB_GRUPO (PSGR_EMPRESA, PSGR_ID, PSGR_DESCRICAO, PSGR_GRUPO)');
        SQL.Add('values (:PSGR_EMPRESA, :PSGR_ID, :PSGR_DESCRICAO, :PSGR_GRUPO)   ');
        ParamByName('PSGR_EMPRESA').AsInteger  := pEmpresaDestino;
        ParamByName('PSGR_ID').AsInteger       := QryOrigem.FieldByName('PSGR_ID').AsInteger;
        ParamByName('PSGR_DESCRICAO').AsString := QryOrigem.FieldByName('PSGR_DESCRICAO').AsString;
        ParamByName('PSGR_GRUPO').AsInteger    := QryOrigem.FieldByName('PSGR_GRUPO').AsInteger;
        ExecSQL();

        QryOrigem.Next;
      end;
      UClassImportacaoDados.AtualizaSequencial(pEmpresaDestino, QryOrigem.FieldByName('PSGR_ID').AsInteger, 'TB_PROD_SUB_GRUPO');
    end;
  finally
    FreeAndNil(QryOrigem);
    FreeAndNil(QryDestino);
  end;
end;

procedure ExportarProduto(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
var
  QryOrigem, QryDestino: TFDQuery;
  dtsProduto : TDataSource;
begin
   QryOrigem := TFDQuery.Create(nil);
   QryOrigem.Connection := DMBase.fdconBase;
   QryOrigem.Transaction := pTransacao;

   QryDestino := TFDQuery.Create(nil);
   QryDestino.Connection := DMBase.fdconBase;
   QryDestino.Transaction := pTransacao;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := QryOrigem;

  try
    with QryOrigem do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_COD_BARRAS, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO, PRD_MARCA,              ');
      SQL.Add('       PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_LUCRO, PRD_PRECO_VENDA, PRD_FOTO, PRD_NCM, PRD_LIGACAO,        ');
      SQL.Add('       PRD_PESO_LIQUIDO, PRD_PESO_BRUTO, PRD_CONTROLA_ESTOQUE, PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO, PRD_LOCAL,         ');
      SQL.Add('       PRD_COMISSAO_PERC, PRD_CALCULA_COMISSAO, PRD_EDITADO, PRD_APLICA_DESCONTO, PRD_COD_FILIAL, PRD_COD_BARRAS_CAIXA, ');
      SQL.Add('       PRD_COD_ATACADO, PRD_PRECO_CUSTO_ARMOL, PRD_CAIXA_MASTER, PRD_QTDE_CAIXA, PRD_EXPORTAR, PRD_QTDE_ARMOL,          ');
      SQL.Add('       PRD_ESTOQUE_MINIMO_NF, PRD_DT_CADASTRO, PRD_REFERENCIA, PRD_DT_ULTIMO_LANCAMENTO, PRD_OBSERVACAO, PRD_CATALOGO,  ');
      SQL.Add('       PRD_METRAGEM_CUBICA, PRD_DT_INI_PROM, PRD_DT_FIM_PROM, PRD_VALOR_PROM, PRD_BALANCA_TECLA, PRD_BALANCA_VALIDADE,  ');
      SQL.Add('       PRD_BALANCA_TIPO, PRD_BALANCA_CODIGO, PRD_PRECO_TABLET                                                           ');
      SQL.Add('from TB_PRODUTO where PRD_EMPRESA = :PRD_EMPRESA                                                                        ');
      ParamByName('PRD_EMPRESA').AsInteger := pEmpresaOrigem;
      Open;
    end;

    with frmImportacaoWgestor do
    begin
      gridExportacao.DataSource := nil;
      gridExportacao.Columns.Clear;
      QryOrigem.DisableControls;
      gridExportacao.DataSource := dtsProduto;
      QryOrigem.EnableControls;
    end;

    QryOrigem.First;

    with QryDestino do
    begin
      while not (QryOrigem.Eof) do
      begin
        SQL.Clear;
        SQL.Add('insert into TB_PRODUTO (PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_COD_BARRAS, PRD_DESCRICAO, PRD_GRUPO, PRD_SUBGRUPO,');
        SQL.Add('                        PRD_MARCA, PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_LUCRO, PRD_PRECO_VENDA, PRD_FOTO,');
        SQL.Add('                        PRD_NCM, PRD_LIGACAO, PRD_PESO_LIQUIDO, PRD_PESO_BRUTO, PRD_CONTROLA_ESTOQUE,');
        SQL.Add('                        PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO, PRD_LOCAL, PRD_COMISSAO_PERC, PRD_CALCULA_COMISSAO,');
        SQL.Add('                        PRD_EDITADO, PRD_APLICA_DESCONTO, PRD_COD_FILIAL, PRD_COD_BARRAS_CAIXA, PRD_COD_ATACADO,');
        SQL.Add('                        PRD_PRECO_CUSTO_ARMOL, PRD_CAIXA_MASTER, PRD_QTDE_CAIXA, PRD_EXPORTAR, PRD_QTDE_ARMOL,');
        SQL.Add('                        PRD_ESTOQUE_MINIMO_NF, PRD_DT_CADASTRO, PRD_REFERENCIA, PRD_DT_ULTIMO_LANCAMENTO,');
        SQL.Add('                        PRD_OBSERVACAO, PRD_CATALOGO, PRD_METRAGEM_CUBICA, PRD_DT_INI_PROM, PRD_DT_FIM_PROM,');
        SQL.Add('                        PRD_VALOR_PROM, PRD_BALANCA_TECLA, PRD_BALANCA_VALIDADE, PRD_BALANCA_TIPO, PRD_BALANCA_CODIGO,');
        SQL.Add('                        PRD_PRECO_TABLET)');
        SQL.Add('values (:PRD_EMPRESA, :PRD_ID, :PRD_STATUS, :PRD_COD_BARRAS, :PRD_DESCRICAO, :PRD_GRUPO, :PRD_SUBGRUPO, :PRD_MARCA,');
        SQL.Add('        :PRD_UN_COMPRA, :PRD_PRECO_CUSTO, :PRD_UN_VENDA, :PRD_LUCRO, :PRD_PRECO_VENDA, :PRD_FOTO, :PRD_NCM,');
        SQL.Add('        :PRD_LIGACAO, :PRD_PESO_LIQUIDO, :PRD_PESO_BRUTO, :PRD_CONTROLA_ESTOQUE, :PRD_ESTOQUE_MINIMO, :PRD_TIPO_PRODUTO,');
        SQL.Add('        :PRD_LOCAL, :PRD_COMISSAO_PERC, :PRD_CALCULA_COMISSAO, :PRD_EDITADO, :PRD_APLICA_DESCONTO, :PRD_COD_FILIAL,');
        SQL.Add('        :PRD_COD_BARRAS_CAIXA, :PRD_COD_ATACADO, :PRD_PRECO_CUSTO_ARMOL, :PRD_CAIXA_MASTER, :PRD_QTDE_CAIXA,');
        SQL.Add('        :PRD_EXPORTAR, :PRD_QTDE_ARMOL, :PRD_ESTOQUE_MINIMO_NF, :PRD_DT_CADASTRO, :PRD_REFERENCIA,');
        SQL.Add('        :PRD_DT_ULTIMO_LANCAMENTO, :PRD_OBSERVACAO, :PRD_CATALOGO, :PRD_METRAGEM_CUBICA, :PRD_DT_INI_PROM,');
        SQL.Add('        :PRD_DT_FIM_PROM, :PRD_VALOR_PROM, :PRD_BALANCA_TECLA, :PRD_BALANCA_VALIDADE, :PRD_BALANCA_TIPO,');
        SQL.Add('        :PRD_BALANCA_CODIGO, :PRD_PRECO_TABLET)');
        ParamByName('PRD_EMPRESA').AsInteger            := pEmpresaDestino;
        ParamByName('PRD_ID').AsInteger                 := QryOrigem.FieldByName('PRD_ID').AsInteger;
        ParamByName('PRD_STATUS').AsString              := QryOrigem.FieldByName('PRD_STATUS').AsString;
        ParamByName('PRD_COD_BARRAS').AsString          := QryOrigem.FieldByName('PRD_COD_BARRAS').AsString;
        ParamByName('PRD_DESCRICAO').AsString           := QryOrigem.FieldByName('PRD_DESCRICAO').AsString;
        ParamByName('PRD_GRUPO').AsInteger              := QryOrigem.FieldByName('PRD_GRUPO').AsInteger;

        if (QryOrigem.FieldByName('PRD_SUBGRUPO').AsInteger > 0) then
          ParamByName('PRD_SUBGRUPO').AsInteger         := QryOrigem.FieldByName('PRD_SUBGRUPO').AsInteger
        else
          ParamByName('PRD_SUBGRUPO').IsNull;

        ParamByName('PRD_MARCA').AsInteger              := QryOrigem.FieldByName('PRD_MARCA').AsInteger;
        ParamByName('PRD_UN_COMPRA').AsString           := QryOrigem.FieldByName('PRD_UN_COMPRA').AsString;
        ParamByName('PRD_PRECO_CUSTO').AsCurrency       := QryOrigem.FieldByName('PRD_PRECO_CUSTO').AsCurrency;
        ParamByName('PRD_UN_VENDA').AsString            := QryOrigem.FieldByName('PRD_UN_VENDA').AsString;
        ParamByName('PRD_LUCRO').AsCurrency             := QryOrigem.FieldByName('PRD_LUCRO').AsCurrency;
        ParamByName('PRD_PRECO_VENDA').AsCurrency       := QryOrigem.FieldByName('PRD_PRECO_VENDA').AsCurrency;
        ParamByName('PRD_FOTO').AsString                := QryOrigem.FieldByName('PRD_FOTO').AsString;
        ParamByName('PRD_NCM').AsString                 := QryOrigem.FieldByName('PRD_NCM').AsString;
        ParamByName('PRD_LIGACAO').AsInteger            := QryOrigem.FieldByName('PRD_LIGACAO').AsInteger;
        ParamByName('PRD_PESO_LIQUIDO').AsCurrency      := QryOrigem.FieldByName('PRD_PESO_LIQUIDO').AsCurrency;
        ParamByName('PRD_PESO_BRUTO').AsCurrency        := QryOrigem.FieldByName('PRD_PESO_BRUTO').AsCurrency;
        ParamByName('PRD_CONTROLA_ESTOQUE').AsString    := QryOrigem.FieldByName('PRD_CONTROLA_ESTOQUE').AsString;
        ParamByName('PRD_ESTOQUE_MINIMO').AsInteger     := QryOrigem.FieldByName('PRD_ESTOQUE_MINIMO').AsInteger;
        ParamByName('PRD_TIPO_PRODUTO').AsString        := QryOrigem.FieldByName('PRD_TIPO_PRODUTO').AsString;
        ParamByName('PRD_LOCAL').AsString               := QryOrigem.FieldByName('PRD_LOCAL').AsString;
        ParamByName('PRD_COMISSAO_PERC').AsCurrency     := QryOrigem.FieldByName('PRD_COMISSAO_PERC').AsCurrency;
        ParamByName('PRD_CALCULA_COMISSAO').AsString    := QryOrigem.FieldByName('PRD_CALCULA_COMISSAO').AsString;
        ParamByName('PRD_EDITADO').AsString             := QryOrigem.FieldByName('PRD_EDITADO').AsString;
        ParamByName('PRD_APLICA_DESCONTO').AsString     := QryOrigem.FieldByName('PRD_APLICA_DESCONTO').AsString;
        ParamByName('PRD_COD_FILIAL').AsString          := QryOrigem.FieldByName('PRD_COD_FILIAL').AsString;
        ParamByName('PRD_COD_BARRAS_CAIXA').AsString    := QryOrigem.FieldByName('PRD_COD_BARRAS_CAIXA').AsString;
        ParamByName('PRD_COD_ATACADO').AsString         := QryOrigem.FieldByName('PRD_COD_ATACADO').AsString;
        ParamByName('PRD_PRECO_CUSTO_ARMOL').AsCurrency := QryOrigem.FieldByName('PRD_PRECO_CUSTO_ARMOL').AsCurrency;
        ParamByName('PRD_CAIXA_MASTER').AsCurrency      := QryOrigem.FieldByName('PRD_CAIXA_MASTER').AsCurrency;
        ParamByName('PRD_QTDE_CAIXA').AsCurrency        := QryOrigem.FieldByName('PRD_QTDE_CAIXA').AsCurrency;
        ParamByName('PRD_EXPORTAR').AsString            := QryOrigem.FieldByName('PRD_EXPORTAR').AsString;
        ParamByName('PRD_QTDE_ARMOL').AsCurrency        := QryOrigem.FieldByName('PRD_QTDE_ARMOL').AsCurrency;
        ParamByName('PRD_ESTOQUE_MINIMO_NF').AsCurrency := QryOrigem.FieldByName('PRD_ESTOQUE_MINIMO_NF').AsCurrency;
        ParamByName('PRD_DT_CADASTRO').AsDate           := QryOrigem.FieldByName('PRD_DT_CADASTRO').AsDateTime;
        ParamByName('PRD_REFERENCIA').AsString          := QryOrigem.FieldByName('PRD_REFERENCIA').AsString;
        ParamByName('PRD_DT_ULTIMO_LANCAMENTO').AsDate  := QryOrigem.FieldByName('PRD_DT_ULTIMO_LANCAMENTO').AsDateTime;
        ParamByName('PRD_OBSERVACAO').AsBlob            := QryOrigem.FieldByName('PRD_OBSERVACAO').AsString;
        ParamByName('PRD_CATALOGO').AsInteger           := QryOrigem.FieldByName('PRD_CATALOGO').AsInteger;
        ParamByName('PRD_METRAGEM_CUBICA').AsCurrency   := QryOrigem.FieldByName('PRD_METRAGEM_CUBICA').AsCurrency;
        ParamByName('PRD_DT_INI_PROM').AsDate           := QryOrigem.FieldByName('PRD_DT_INI_PROM').AsDateTime;
        ParamByName('PRD_DT_FIM_PROM').AsDate           := QryOrigem.FieldByName('PRD_DT_FIM_PROM').AsDateTime;
        ParamByName('PRD_VALOR_PROM').AsCurrency        := QryOrigem.FieldByName('PRD_VALOR_PROM').AsCurrency;
        ParamByName('PRD_BALANCA_TECLA').AsInteger      := QryOrigem.FieldByName('PRD_BALANCA_TECLA').AsInteger;
        ParamByName('PRD_BALANCA_VALIDADE').AsInteger   := QryOrigem.FieldByName('PRD_BALANCA_VALIDADE').AsInteger;
        ParamByName('PRD_BALANCA_TIPO').AsInteger       := QryOrigem.FieldByName('PRD_BALANCA_TIPO').AsInteger;
        ParamByName('PRD_BALANCA_CODIGO').AsInteger     := QryOrigem.FieldByName('PRD_BALANCA_CODIGO').AsInteger;
        ParamByName('PRD_PRECO_TABLET').AsCurrency      := QryOrigem.FieldByName('PRD_PRECO_TABLET').AsCurrency;
        ExecSQL();

        IncluirMovimentacaoImportacaoProduto(pEmpresaDestino, QryOrigem.FieldByName('PRD_ID').AsInteger, 0, 'INCLUSAO DE ITEM PELA EXPORTACAO DA EMPRESA ' + IntToStr(pEmpresaOrigem), DMBase.fdtrnsBase);
        IncluirMovimentacaoImportacaoProdutoNF(pEmpresaDestino, QryOrigem.FieldByName('PRD_ID').AsInteger, 0, 'INCLUSAO DE ITEM PELA EXPORTACAO DA EMPRESA ' + IntToStr(pEmpresaOrigem), DMBase.fdtrnsBase);

        QryOrigem.Next;
      end;
      UClassImportacaoDados.AtualizaSequencial(pEmpresaDestino, QryOrigem.FieldByName('PRD_ID').AsInteger, 'TB_PRODUTO');
      ExportarProdutoTributo(pEmpresaOrigem, pEmpresaDestino, dmbase.fdtrnsBase);
    end;

  finally
    FreeAndNil(QryOrigem);
    FreeAndNil(QryDestino);
  end;
end;

procedure ExportarProdutoTributo(pEmpresaOrigem, pEmpresaDestino : integer; pTransacao : TFDTransaction);
var
  QryOrigem, QryDestino: TFDQuery;
  dtsProdutoTributo : TDataSource;
begin
    QryOrigem := TFDQuery.Create(nil);
   QryOrigem.Connection := DMBase.fdconBase;
   QryOrigem.Transaction := pTransacao;

   QryDestino := TFDQuery.Create(nil);
   QryDestino.Connection := DMBase.fdconBase;
   QryDestino.Transaction := pTransacao;

  dtsProdutoTributo := TDataSource.Create(nil);
  dtsProdutoTributo.DataSet := QryOrigem;

  try
    with QryOrigem do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select PRDT_EMPRESA, PRDT_PRODUTO, PRDT_TIPO_PRODUTO, PRDT_ICMS_CST, PRDT_ICMS_ALIQ, PRDT_IPI_CST, PRDT_IPI_ALIQ,              ');
      SQL.Add('       PRDT_PIS_CST_SAI, PRDT_PIS_NAT, PRDT_PIS_ALIQ_SAI, PRDT_PIS_CST_ENT, PRDT_PIS_ALIQ_ENT, PRDT_CONFINS_CST_SAI,        ');
      SQL.Add('       PRDT_CONFINS_NAT, PRDT_CONFINS_ALIQ_SAI, PRDT_CONFINS_CST_ENT, PRDT_CONFINS_ALIQ_ENT, PRDT_ICMS_ORIGEM, ');
      SQL.Add('       PRDT_ICMS_CSOSN, PRDT_ICMS_ALIQ_CRED, PRDT_ICMS_MVA, PRDT_TRIBUTACAO_ECF, PRDT_ICMS_MOD_BC, PRDT_ICMS_ST_MOD_BC,          ');
      SQL.Add('       PRDT_ICMS_ST_ALIQ, PRDT_ICMS_ST_RED_BC, PRDT_ICMS_RED_BC, PRDT_GRUPO_TRIB  ');
      SQL.Add('from TB_PRODUTO_TRIBUTO where PRDT_EMPRESA = :PRDT_EMPRESA                                                                        ');
      ParamByName('PRDT_EMPRESA').AsInteger := pEmpresaOrigem;
      Open;
    end;

    with frmImportacaoWgestor do
    begin
      gridExportacao.DataSource := nil;
      gridExportacao.Columns.Clear;
      QryOrigem.DisableControls;
      gridExportacao.DataSource := dtsProdutoTributo;
      QryOrigem.EnableControls;
    end;

    QryOrigem.First;

    with QryDestino do
    begin
      while not (QryOrigem.Eof) do
      begin
        SQL.Clear;
        SQL.Add('insert into TB_PRODUTO_TRIBUTO (PRDT_EMPRESA, PRDT_PRODUTO, PRDT_TIPO_PRODUTO, PRDT_ICMS_CST, PRDT_ICMS_ALIQ,');
        SQL.Add('                                PRDT_IPI_CST, PRDT_IPI_ALIQ, PRDT_PIS_CST_SAI, PRDT_PIS_NAT, PRDT_PIS_ALIQ_SAI,');
        SQL.Add('                                PRDT_PIS_CST_ENT, PRDT_PIS_ALIQ_ENT, PRDT_CONFINS_CST_SAI, PRDT_CONFINS_NAT,');
        SQL.Add('                                PRDT_CONFINS_ALIQ_SAI, PRDT_CONFINS_CST_ENT, PRDT_CONFINS_ALIQ_ENT, PRDT_ICMS_ORIGEM,');
        SQL.Add('                                PRDT_ICMS_CSOSN, PRDT_ICMS_ALIQ_CRED, PRDT_ICMS_MVA, PRDT_TRIBUTACAO_ECF,');
        SQL.Add('                                PRDT_ICMS_MOD_BC, PRDT_ICMS_ST_MOD_BC, PRDT_ICMS_ST_ALIQ, PRDT_ICMS_ST_RED_BC,');
        SQL.Add('                                PRDT_ICMS_RED_BC, PRDT_GRUPO_TRIB)');
        SQL.Add('values (:PRDT_EMPRESA, :PRDT_PRODUTO, :PRDT_TIPO_PRODUTO, :PRDT_ICMS_CST, :PRDT_ICMS_ALIQ, :PRDT_IPI_CST,');
        SQL.Add('        :PRDT_IPI_ALIQ, :PRDT_PIS_CST_SAI, :PRDT_PIS_NAT, :PRDT_PIS_ALIQ_SAI, :PRDT_PIS_CST_ENT, :PRDT_PIS_ALIQ_ENT,');
        SQL.Add('        :PRDT_CONFINS_CST_SAI, :PRDT_CONFINS_NAT, :PRDT_CONFINS_ALIQ_SAI, :PRDT_CONFINS_CST_ENT, :PRDT_CONFINS_ALIQ_ENT,');
        SQL.Add('        :PRDT_ICMS_ORIGEM, :PRDT_ICMS_CSOSN, :PRDT_ICMS_ALIQ_CRED, :PRDT_ICMS_MVA, :PRDT_TRIBUTACAO_ECF,');
        SQL.Add('        :PRDT_ICMS_MOD_BC, :PRDT_ICMS_ST_MOD_BC, :PRDT_ICMS_ST_ALIQ, :PRDT_ICMS_ST_RED_BC, :PRDT_ICMS_RED_BC,');
        SQL.Add('        :PRDT_GRUPO_TRIB)');
        ParamByName('PRDT_EMPRESA').AsInteger           := pEmpresaDestino;
        ParamByName('PRDT_PRODUTO').AsInteger           := QryOrigem.FieldByName('PRDT_PRODUTO').AsInteger;
        ParamByName('PRDT_TIPO_PRODUTO').AsString       := QryOrigem.FieldByName('PRDT_TIPO_PRODUTO').AsString;
        ParamByName('PRDT_ICMS_CST').AsString           := QryOrigem.FieldByName('PRDT_ICMS_CST').AsString;
        ParamByName('PRDT_ICMS_ALIQ').AsCurrency        := QryOrigem.FieldByName('PRDT_ICMS_ALIQ').AsCurrency;
        ParamByName('PRDT_IPI_CST').AsString            := QryOrigem.FieldByName('PRDT_IPI_CST').AsString;
        ParamByName('PRDT_IPI_ALIQ').AsCurrency         := QryOrigem.FieldByName('PRDT_IPI_ALIQ').AsCurrency;
        ParamByName('PRDT_PIS_CST_SAI').AsString        := QryOrigem.FieldByName('PRDT_PIS_CST_SAI').AsString;
        ParamByName('PRDT_PIS_NAT').AsString            := QryOrigem.FieldByName('PRDT_PIS_NAT').AsString;
        ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency     := QryOrigem.FieldByName('PRDT_PIS_ALIQ_SAI').AsCurrency;
        ParamByName('PRDT_PIS_CST_ENT').AsString        := QryOrigem.FieldByName('PRDT_PIS_CST_ENT').AsString;
        ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency     := QryOrigem.FieldByName('PRDT_PIS_ALIQ_ENT').AsCurrency;
        ParamByName('PRDT_CONFINS_CST_SAI').AsString    := QryOrigem.FieldByName('PRDT_CONFINS_CST_SAI').AsString;
        ParamByName('PRDT_CONFINS_NAT').AsString        := QryOrigem.FieldByName('PRDT_CONFINS_NAT').AsString;
        ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := QryOrigem.FieldByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency;
        ParamByName('PRDT_CONFINS_CST_ENT').AsString    := QryOrigem.FieldByName('PRDT_CONFINS_CST_ENT').AsString;
        ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := QryOrigem.FieldByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency;
        ParamByName('PRDT_ICMS_ORIGEM').AsString        := QryOrigem.FieldByName('PRDT_ICMS_ORIGEM').AsString;
        ParamByName('PRDT_ICMS_CSOSN').AsString         := QryOrigem.FieldByName('PRDT_ICMS_CSOSN').AsString;
        ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency   := QryOrigem.FieldByName('PRDT_ICMS_ALIQ_CRED').AsCurrency;
        ParamByName('PRDT_ICMS_MVA').AsCurrency         := QryOrigem.FieldByName('PRDT_ICMS_MVA').AsCurrency;
        ParamByName('PRDT_TRIBUTACAO_ECF').AsString     := QryOrigem.FieldByName('PRDT_TRIBUTACAO_ECF').AsString;
        ParamByName('PRDT_ICMS_MOD_BC').AsString        := QryOrigem.FieldByName('PRDT_ICMS_MOD_BC').AsString;
        ParamByName('PRDT_ICMS_ST_MOD_BC').AsInteger    := QryOrigem.FieldByName('PRDT_ICMS_ST_MOD_BC').AsInteger;
        ParamByName('PRDT_ICMS_ST_ALIQ').AsCurrency     := QryOrigem.FieldByName('PRDT_ICMS_ST_ALIQ').AsCurrency;
        ParamByName('PRDT_ICMS_ST_RED_BC').AsCurrency   := QryOrigem.FieldByName('PRDT_ICMS_ST_RED_BC').AsCurrency;
        ParamByName('PRDT_ICMS_RED_BC').AsCurrency      := QryOrigem.FieldByName('PRDT_ICMS_RED_BC').AsCurrency;

        if (QryOrigem.FieldByName('PRDT_GRUPO_TRIB').AsInteger > 0) then
          ParamByName('PRDT_GRUPO_TRIB').AsInteger        := QryOrigem.FieldByName('PRDT_GRUPO_TRIB').AsInteger
        else
          ParamByName('PRDT_GRUPO_TRIB').IsNull;
        ExecSQL();

        QryOrigem.Next;
      end;
    end;

  finally
    FreeAndNil(QryOrigem);
    FreeAndNil(QryDestino);
  end;
  MessageDlg('FIM DA EXPORTAÇÃO DE PRODUTOS.',  mtInformation, [mbOK], 0);
end;

procedure ExportarProdutoMDB(pCaminhoDB : string);
var
  QryOrigem, QryDestino: TFDQuery;
  dtsProduto : TDataSource;
begin
  QryOrigem := TFDQuery.Create(nil);
  QryOrigem.Connection := DMBase.fdconBase;
  QryOrigem.Transaction := DMBase.fdtrnsBase;

  DMImportacaoWGestor.conWgestor.Params.Database := Trim(pCaminhoDB);

  QryDestino := TFDQuery.Create(nil);
  QryDestino.Connection := DMImportacaoWGestor.conWgestor;
//  QryDestino.Transaction := DMBase.fdtrnsBase;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := QryOrigem;

  try
    with QryOrigem do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select                                                                                                     ');
      SQL.Add('    tb_produto.prd_empresa,                                                                                ');
      SQL.Add('    tb_produto.prd_id,                                                                                     ');
      SQL.Add('    tb_produto.prd_status,                                                                                 ');
      SQL.Add('    tb_produto.prd_cod_barras,                                                                             ');
      SQL.Add('    tb_produto.prd_descricao,                                                                              ');
      SQL.Add('    tb_produto.prd_grupo,                                                                                  ');
      SQL.Add('    tb_produto.prd_subgrupo,                                                                               ');
      SQL.Add('    tb_produto.prd_marca,                                                                                  ');
      SQL.Add('    tb_produto.prd_un_compra,                                                                              ');
      SQL.Add('    tb_produto.prd_preco_custo,                                                                            ');
      SQL.Add('    tb_produto.prd_un_venda,                                                                               ');
      SQL.Add('    tb_produto.prd_lucro,                                                                                  ');
      SQL.Add('    tb_produto.prd_preco_venda,                                                                            ');
      SQL.Add('    tb_produto.prd_foto,                                                                                   ');
      SQL.Add('    tb_produto.prd_ncm,                                                                                    ');
      SQL.Add('    tb_produto.prd_ligacao,                                                                                ');
      SQL.Add('    tb_produto.prd_peso_liquido,                                                                           ');
      SQL.Add('    tb_produto.prd_peso_bruto,                                                                             ');
      SQL.Add('    tb_produto.prd_controla_estoque,                                                                       ');
      SQL.Add('    tb_produto.prd_estoque_minimo,                                                                         ');
      SQL.Add('    tb_produto.prd_tipo_produto,                                                                           ');
      SQL.Add('    tb_produto.prd_local,                                                                                  ');
      SQL.Add('    tb_produto.prd_comissao_perc,                                                                          ');
      SQL.Add('    tb_produto.prd_calcula_comissao,                                                                       ');
      SQL.Add('    tb_produto.prd_editado,                                                                                ');
      SQL.Add('    tb_produto.prd_aplica_desconto,                                                                        ');
      SQL.Add('    tb_produto.prd_cod_filial,                                                                             ');
      SQL.Add('    tb_produto.prd_cod_barras_caixa,                                                                       ');
      SQL.Add('    tb_produto.prd_cod_atacado,                                                                            ');
      SQL.Add('    tb_produto.prd_preco_custo_armol,                                                                      ');
      SQL.Add('    tb_produto.prd_caixa_master,                                                                           ');
      SQL.Add('    tb_produto.prd_qtde_caixa,                                                                             ');
      SQL.Add('    tb_produto.prd_exportar,                                                                               ');
      SQL.Add('    tb_produto.prd_qtde_armol,                                                                             ');
      SQL.Add('    tb_produto.prd_estoque_minimo_nf,                                                                      ');
      SQL.Add('    tb_produto.prd_dt_cadastro,                                                                            ');
      SQL.Add('    tb_produto.prd_referencia,                                                                             ');
      SQL.Add('    tb_produto.prd_dt_ultimo_lancamento,                                                                   ');
      SQL.Add('    tb_produto.prd_observacao,                                                                             ');
      SQL.Add('    tb_produto.prd_catalogo,                                                                               ');
      SQL.Add('    tb_produto.prd_metragem_cubica,                                                                        ');
      SQL.Add('    tb_produto.prd_dt_ini_prom,                                                                            ');
      SQL.Add('    tb_produto.prd_dt_fim_prom,                                                                            ');
      SQL.Add('    tb_produto.prd_valor_prom,                                                                             ');
      SQL.Add('    tb_produto.prd_balanca_tecla,                                                                          ');
      SQL.Add('    tb_produto.prd_balanca_validade,                                                                       ');
      SQL.Add('    tb_produto.prd_balanca_tipo,                                                                           ');
      SQL.Add('    tb_produto.prd_balanca_codigo,                                                                         ');
      SQL.Add('    tb_produto.prd_preco_tablet,                                                                           ');
      SQL.Add('    tb_produto.prd_preco_custo_liq,                                                                        ');
      SQL.Add('    tb_produto.prd_selecionado,                                                                            ');
      SQL.Add('    tb_produto_comanda.prdc_cod_referencia,                                                                ');
      SQL.Add('    tb_produto_comanda.prdc_descricao_referencia,                                                          ');
      SQL.Add('    tb_produto_comanda.prdc_ref01,                                                                         ');
      SQL.Add('    tb_produto_comanda.prdc_ref02,                                                                         ');
      SQL.Add('    tb_produto_comanda.prdc_imprime_comanda,                                                               ');
      SQL.Add('    tb_produto_comanda.prdc_imagem,                                                                        ');
      SQL.Add('    tb_produto_tributo.prdt_icms_cst,                                                                      ');
      SQL.Add('    tb_produto_tributo.prdt_tipo_produto,                                                                  ');
      SQL.Add('    tb_produto_tributo.prdt_icms_aliq,                                                                     ');
      SQL.Add('    tb_produto_tributo.prdt_tributacao_ecf,                                                                ');
      SQL.Add('        (select first 1 tb_prod_codigo_barras.prdc_cod_barras from tb_prod_codigo_barras                   ');
      SQL.Add('        where (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                          ');
      SQL.Add('           and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)                                    ');
      SQL.Add('           and (tb_prod_codigo_barras.prdc_principal =  ''S'')                                             ');
      SQL.Add('     ) as prdc_cod_barras                                                                                  ');
      SQL.Add('from tb_produto                                                                                            ');
      SQL.Add('   left outer join tb_produto_comanda on (tb_produto.prd_empresa = tb_produto_comanda.prdc_empresa)        ');
      SQL.Add('                                          and (tb_produto.prd_id = tb_produto_comanda.prdc_id)             ');
      SQL.Add('   left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa)        ');
      SQL.Add('                                          and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)        ');
      SQL.Add('                                          and (tb_produto.prd_id = tb_produto_comanda.prdc_id)             ');
      SQL.Add('where                                                                                                      ');
      SQL.Add('   (                                                                                                       ');
      SQL.Add('      (tb_produto.prd_empresa = :prd_empresa)                                                              ');
      SQL.Add('   )                                                                                                       ');
      SQL.Add('order by tb_produto.prd_id                                                                                 ');
      ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
      Open;
    end;

    with FrmManExportacaoWgestor do
    begin
      pbExportar.Max := QryOrigem.RecordCount;
      pbExportar.Min := 0;
      pbExportar.Position := 0;
    end;

    QryOrigem.First;

    with QryDestino do
    begin
      while not (QryOrigem.Eof) do
      begin
        SQL.Clear;
        SQL.Add('insert into Cadprodu ([Codigo produto], [Descricao produto], [Descricao reduzida], [Codigo marca], [Codigo grupo], [Tipo codigo],');
        SQL.Add('                 [Codigo de barra], [Codigo de barra paf ecf], [Unidade compra], [Unidade venda], [Fator conversao], ');
        SQL.Add('                 [Clastribut], [Icms venda], [Pesavel], ' + {[Codigo balança], [Digito balanca], [Tecla da balanca], [Indicebal], [Valbalan],}'');
        SQL.Add('                 [Preco de custo], [Preco de venda], [Lucro], [Estoque fiscal], [Estoque fisico], [Valorstr],');
        SQL.Add('                 [Codicms], [Campfr1], [Campfr2], [Pis], [Especial], [Status do produto], [Codigo referencia], [Descricao referencia],');
        SQL.Add('                 [Caminho_foto])');
        SQL.Add('values (:Codigo_produto, :Descricao_produto, :Descricao_reduzida, :Codigo_marca, :Codigo_grupo, :Tipo_codigo, :Codigo_de_barra, :Codigo_de_barra_paf_ecf,');
        SQL.Add('        :Unidade_compra, :Unidade_venda, :Fator_conversao, :Clastribut, :Icms_venda, :Pesavel,');
//        SQL.Add('        :Codigo_balanca, :Digito_balanca, :Tecla_da_balanca, :Indicebal, :Valbalan, ');
        SQL.Add('        :Preco_de_custo, :Preco_de_venda, :Lucro, :Estoque_fiscal, :Estoque_fisico, :Valorstr, :Codicms,');
        SQL.Add('        :Campfr1, :Campfr2, :Pis, :Especial, :Status_do_produto,');
        SQL.Add('        :Codigo_referencia, :Descricao_referencia, :Caminho_foto)');
        ParamByName('Codigo_produto').AsInteger         := QryOrigem.FieldByName('PRD_ID').AsInteger;
        ParamByName('Descricao_produto').AsString       := QryOrigem.FieldByName('PRD_DESCRICAO').AsString;
        ParamByName('Descricao_reduzida').AsString      := Copy(QryOrigem.FieldByName('PRD_DESCRICAO').AsString, 0, 18);
        ParamByName('Codigo_grupo').AsInteger           := QryOrigem.FieldByName('PRD_GRUPO').AsInteger;

        if (QryOrigem.FieldByName('PRD_TIPO_PRODUTO').AsString = 'N') then
          ParamByName('Tipo_codigo').AsString           := 'NORMAL'
        else
          ParamByName('Tipo_codigo').AsString           := 'BALANCA';

        if (QryOrigem.FieldByName('PRD_STATUS').AsString <> 'A') then
          ParamByName('Status_do_produto').AsString     := 'INATIVO'
        else
          ParamByName('Status_do_produto').AsString     := 'ATIVO';

        ParamByName('Codigo_de_barra').AsString         := QryOrigem.FieldByName('PRDC_COD_BARRAS').AsString;
        ParamByName('Codigo_de_barra_paf_ecf').AsString := QryOrigem.FieldByName('PRDC_COD_BARRAS').AsString;
        ParamByName('Codigo_marca').AsInteger           := QryOrigem.FieldByName('PRD_MARCA').AsInteger;
        ParamByName('Unidade_compra').AsString          := QryOrigem.FieldByName('PRD_UN_COMPRA').AsString;
        ParamByName('Fator_conversao').AsCurrency       := 1; //QryOrigem.FieldByName('PRD_PRECO_CUSTO').AsCurrency;
        ParamByName('Unidade_venda').AsString           := QryOrigem.FieldByName('PRD_UN_VENDA').AsString;
        ParamByName('Clastribut').AsString              := QryOrigem.FieldByName('PRDT_ICMS_CST').AsString;
        ParamByName('Preco_de_custo').AsCurrency        := QryOrigem.FieldByName('PRD_PRECO_CUSTO').AsCurrency;
        ParamByName('Preco_de_venda').AsCurrency        := QryOrigem.FieldByName('PRD_PRECO_VENDA').AsCurrency;
        ParamByName('Icms_venda').AsString              := QryOrigem.FieldByName('PRDT_ICMS_ALIQ').AsString;

        if (QryOrigem.FieldByName('PRD_TIPO_PRODUTO').AsString = 'B') then
        begin
          ParamByName('Pesavel').AsInteger              := 1;
//          ParamByName('Codigo_balanca').AsInteger       := QryOrigem.FieldByName('PRD_BALANCA_CODIGO').AsInteger;
//          ParamByName('Digito balanca').AsInteger       := QryOrigem.FieldByName('PRD_PESO_LIQUIDO').AsCurrency;
//          ParamByName('Tecla_da_balanca').AsString      := QryOrigem.FieldByName('PRD_BALANCA_TECLA').AsString;
//          ParamByName('Indicebal').AsString               := QryOrigem.FieldByName('PRD_CONTROLA_ESTOQUE').AsString;
//          ParamByName('Valbalan').AsInteger               := QryOrigem.FieldByName('PRD_ESTOQUE_MINIMO').AsInteger;
        end
        else
        begin
          ParamByName('Pesavel').AsInteger              := 0;
//          ParamByName('Codigo_balanca').AsInteger       := 0;
//          ParamByName('Tecla_da_balanca').AsString      := EmptyStr;
        end;

        ParamByName('Lucro').AsCurrency                 := QryOrigem.FieldByName('PRD_LUCRO').AsCurrency;
        ParamByName('Estoque_fiscal').AsCurrency        := UClassProduto.RetornarEstoqueProdutoNF(QryOrigem.FieldByName('PRD_ID').AsInteger);
        ParamByName('Estoque_fisico').AsCurrency        := UClassProduto.RetornarEstoqueProduto(QryOrigem.FieldByName('PRD_ID').AsInteger);
        ParamByName('Valorstr').AsString                := EmptyStr;

        if (QryOrigem.FieldByName('PRDT_ICMS_CST').AsString = '00') then
        begin
          ParamByName('Codicms').AsString := '02';
        end
        else
        if (QryOrigem.FieldByName('PRDT_ICMS_CST').AsString = '40') then
        begin
          ParamByName('Codicms').AsString := '05';
        end
        else
        if (QryOrigem.FieldByName('PRDT_ICMS_CST').AsString = '60') then
        begin
          ParamByName('Codicms').AsString := '04';
        end;

        ParamByName('Campfr1').AsString                 := QryOrigem.FieldByName('PRDC_REF01').AsString;
        ParamByName('Campfr2').AsString                 := QryOrigem.FieldByName('PRDC_REF02').AsString;
        ParamByName('Pis').AsString                     := 'N';
        ParamByName('Especial').AsString                := 'N';
        ParamByName('Codigo_referencia').AsInteger      := QryOrigem.FieldByName('PRDC_COD_REFERENCIA').AsInteger;
        ParamByName('Descricao_referencia').AsString    := QryOrigem.FieldByName('PRDC_DESCRICAO_REFERENCIA').AsString;
        ParamByName('Caminho_foto').AsString            := QryOrigem.FieldByName('PRDC_IMAGEM').AsString;

//        raise Exception.Create(QryDestino.SQL.Text);
        ExecSQL();

        FrmManExportacaoWgestor.pbExportar.Position := FrmManExportacaoWgestor.pbExportar.Position + 1;

        QryOrigem.Next;
      end;
    end;
  finally
    FreeAndNil(QryOrigem);
    FreeAndNil(QryDestino);
  end;
end;

procedure ImportarClienteMDB;
var
  qryCliente, qryWGestor: TFDQuery;
  dtsCliente : TdataSource;
  iCodCliente : Integer;
  cCpf, cIdentidade, cCnpj, cInscricao : string;

begin
  qryCliente := TFDQuery.Create(nil);
  qryCliente.Connection := DMBase.fdconBase;
  qryCliente.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsCliente := TDataSource.Create(nil);
  dtsCliente.DataSet := qryWgestor;

  cCpf := EmptyStr;
  cIdentidade := EmptyStr;
  cCnpj := EmptyStr;
  cInscricao := EmptyStr;

  with qryWGestor do
  begin
    Close;
    SQL.Clear;
    SQL.Text := 'select [Codigo cliente], [Nome cliente], [Tipo cliente], [Cpf], [C g c], [Carteira identidade], [Inscricao estadual], ' +
     ' [Endereco], [Numero], [Bairro], [Complemento_entrega], [Fax], [E-mail], [Observacao], [Status do cliente], [Limite de credito], ' +
     ' [Cidade], [Cep], [Estado], [Telefone], [Data cadastro], [Dtnascim], [Tipo pessoa], [Est civil], [Prazo], [Pessoa_autorizada_1], ' +
     ' [Pessoa_autorizada_2], [Regiao], [Codigo vendedor], [Nome fantazia] from Cadclien order by [Codigo cliente]';
    Open;
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsCliente;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  iCodCliente := 1;
  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryCliente do
    begin//Aqui faço a cópia do cliente do Wgestor para o Retaguarda. Caso exista no comunica o registro, ele apenas altera.
      Close; //Se não houver o registro ele insere.
      SQL.Clear;
      SQL.Add('update or insert into tb_cliente(cli_empresa, cli_id, cli_tipo_pessoa, cli_rsocial_nome, cli_fantasia_apelido, cli_cnpj_cpf,             ');
      SQL.Add('                                 cli_ie_rg, cli_endereco, cli_numero, cli_complemento, cli_cep, cli_bairro, cli_cidade,                  ');
      SQL.Add('                                 cli_telefone, cli_fax, cli_celular, cli_email, cli_contato, cli_observacao,                             ');
      SQL.Add('                                 cli_dt_cadastro, cli_dt_nascimento, cli_status, cli_limite_credito,                                     ');
      SQL.Add('                                 cli_nacionalidade, cli_estado_civil, cli_profissao, cli_editado, cli_prazo, cli_comprador_autorizado_1, ');
      SQL.Add('                                 cli_comprador_autorizado_2, cli_regiao, cli_regime, cli_vendedor, cli_nr_parcelas, cli_intervalo)       ');
      SQL.Add('values (:cli_empresa, :cli_id, :cli_tipo_pessoa, :cli_rsocial_nome, :cli_fantasia_apelido, :cli_cnpj_cpf, :cli_ie_rg,                    ');
      SQL.Add('        :cli_endereco, :cli_numero, :cli_complemento, :cli_cep, :cli_bairro, :cli_cidade, :cli_telefone, :cli_fax, :cli_celular,         ');
      SQL.Add('        :cli_email, :cli_contato, :cli_observacao, :cli_dt_cadastro, :cli_dt_nascimento, :cli_status, :cli_limite_credito,               ');
      SQL.Add('        :cli_nacionalidade, :cli_estado_civil, :cli_profissao, :cli_editado, :cli_prazo, :cli_comprador_autorizado_1,                    ');
      SQL.Add('        :cli_comprador_autorizado_2, :cli_regiao, :cli_regime, :cli_vendedor, :cli_nr_parcelas, :cli_intervalo)                          ');
      SQL.Add('matching (cli_empresa, cli_id)'                                                                                                           );
      ParamByName('cli_empresa').AsInteger            := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;//recebe empresa que o cadastro abriu.
      ParamByName('cli_id').AsInteger                 := qryWGestor.FieldByName('Codigo cliente').AsInteger; //iCodCliente;
      if (qryWGestor.FieldByName('Tipo pessoa').AsInteger = 0) then
      begin      //Pessoa física
        cCpf        := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWGestor.FieldByName('Cpf').AsString);
        cIdentidade := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWGestor.FieldByName('Carteira identidade').AsString);

        ParamByName('cli_tipo_pessoa').AsString       := 'F';
        ParamByName('cli_cnpj_cpf').AsString          := Copy(cCpf, 0, 14);
        ParamByName('cli_ie_rg').AsString             := Copy(cIdentidade, 0, 18);
      end
      else       //Pessoa jurídica
      if (qryWGestor.FieldByName('Tipo pessoa').AsInteger = 1) then
      begin
        cCnpj      := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWGestor.FieldByName('C g c').AsString);
        cInscricao := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWGestor.FieldByName('Inscricao estadual').AsString);

        ParamByName('cli_tipo_pessoa').AsString       := 'J';
        ParamByName('cli_cnpj_cpf').AsString          := Copy(cCnpj, 0, 14);
        ParamByName('cli_ie_rg').AsString             := Copy(cInscricao, 0, 18);
      end;
      ParamByName('cli_rsocial_nome').AsString        := Trim(Copy(qryWGestor.FieldByName('Nome cliente').AsString, 0, 100));
      ParamByName('cli_fantasia_apelido').AsString    := Trim(Copy(qryWGestor.FieldByName('Nome fantazia').AsString, 0, 100));
      ParamByName('cli_endereco').AsString            := Trim(Copy(qryWGestor.FieldByName('Endereco').AsString, 0, 100));
      ParamByName('cli_numero').AsString              := Trim(Copy(qryWGestor.FieldByName('Numero').AsString, 0, 10));
      ParamByName('cli_complemento').AsString         := Trim(Copy(qryWGestor.FieldByName('Complemento_entrega').AsString, 0, 20));
      ParamByName('cli_cep').AsString                 := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWGestor.FieldByName('Cep').AsString), 0, 10));
      ParamByName('cli_bairro').AsString              := Trim(Copy(qryWGestor.FieldByName('Bairro').AsString, 0, 50));
     {Para obter o código correto da cidade}
      if (RetornaCodMunicipio(qryWGestor.FieldByName('Cidade').AsString) = 'CIDADE NAO ENCONTRADA') or
         (RetornaMeuCodigoCidade(RetornaCodMunicipio(qryWGestor.FieldByName('Cidade').AsString)) = 0) then
      begin
        ParamByName('cli_observacao').AsString        := Copy(qryWGestor.FieldByName('Cidade').AsString, 0, 100);
        ParamByName('cli_cidade').IsNull              //:= RetornaMeuCodigoCidade('3169901'); //ou meter um null
      end
      else
      begin
        ParamByName('cli_cidade').AsInteger           := RetornaMeuCodigoCidade(RetornaCodMunicipio(qryWGestor.FieldByName('Cidade').AsString));
        ParamByName('cli_observacao').AsString        := Trim(Copy(qryWGestor.FieldByName('Observacao').AsString, 0, 100));
      end;
      ParamByName('cli_telefone').AsString            := Trim(Copy(qryWGestor.FieldByName('Telefone').AsString, 0, 20));
      ParamByName('cli_fax').AsString                 := Trim(Copy(qryWGestor.FieldByName('Fax').AsString, 0, 20));
      ParamByName('cli_celular').AsString             := EmptyStr;
      ParamByName('cli_email').AsString               := Trim(Copy(qryWGestor.FieldByName('E-mail').AsString, 0, 50));
      ParamByName('cli_contato').AsString             := EmptyStr;
      ParamByName('cli_dt_cadastro').AsDate           := getNow;
      ParamByName('cli_dt_nascimento').AsDate         := qryWGestor.FieldByName('Dtnascim').AsDateTime;
      if (qryWGestor.FieldByName('Status do cliente').AsString = 'ATIVO') or (qryWGestor.FieldByName('Status do cliente').AsString = EmptyStr)then
        ParamByName('cli_status').AsString            := 'A'
      else
        ParamByName('cli_status').AsString            := 'I';
      ParamByName('cli_limite_credito').AsCurrency    := qryWGestor.FieldByName('Limite de credito').AsCurrency;
      ParamByName('cli_nacionalidade').AsString       := EmptyStr;
      ParamByName('cli_estado_civil').AsString        := Trim(Copy(qryWGestor.FieldByName('Est civil').AsString, 0, 50));
      ParamByName('cli_profissao').AsString           := EmptyStr;
      ParamByName('cli_editado').AsString             := 'S';
      ParamByName('cli_prazo').AsInteger              := qryWGestor.FieldByName('Prazo').AsInteger;
      ParamByName('cli_comprador_autorizado_1').AsString := Trim(qryWGestor.FieldByName('Pessoa_autorizada_1').AsString);
      ParamByName('cli_comprador_autorizado_2').AsString := Trim(qryWGestor.FieldByName('Pessoa_autorizada_2').AsString);
      ParamByName('cli_nr_parcelas').AsInteger          := 1;
      ParamByName('cli_intervalo').AsInteger            := 30;

      if (qryWGestor.FieldByName('Codigo vendedor').AsInteger < 1) then
        ParamByName('cli_vendedor').IsNull
      else
        ParamByName('cli_vendedor').AsInteger := qryWGestor.FieldByName('Codigo vendedor').AsInteger;

      if (UClassRegiao.RetornaDadosRegiao(qryWGestor.FieldByName('Regiao').AsInteger).RegId > 0) then
        ParamByName('cli_regiao').AsInteger := qryWGestor.FieldByName('Regiao').AsInteger;

      if (qryWGestor.FieldByName('Tipo cliente').AsInteger = 1) then
        ParamByName('cli_regime').AsString := 'C' {Consumidor final}
      else
      if (qryWGestor.FieldByName('Tipo cliente').AsInteger = 2) then
        ParamByName('cli_regime').AsString := 'M' {Micro empreendedor}
      else
      if (qryWGestor.FieldByName('Tipo cliente').AsInteger = 3) then
        ParamByName('cli_regime').AsString := 'I' {Indústria}
      else
      if (qryWGestor.FieldByName('Tipo cliente').AsInteger = 4) then
        ParamByName('cli_regime').AsString := 'S' {Simples Nacional}
      else
      if (qryWGestor.FieldByName('Tipo cliente').AsInteger = 5) then
        ParamByName('cli_regime').AsString := 'P' {Produtor Rural}
      else
      if (qryWGestor.FieldByName('Tipo cliente').AsInteger = 6) then
        ParamByName('cli_regime').AsString := 'N'; {Normal}

      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;

    qryWGestor.Next;
    inc(iCodCliente);
  end;                                                                               {iCodCliente -1}
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('Codigo cliente').AsInteger, 'TB_CLIENTE');

  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Clientes concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE CLIENTES',  mtInformation, [mbOK], 0);
end;

procedure ImportarProdutoMDB;
var
  qryProduto, qryWGestor, qryDuplicidade: TFDQuery;
  dtsProduto : TdataSource;
  sCodMarca, SequencialBalanca, SequencialNutricional : Integer;
begin
  qryProduto := TFDQuery.Create(nil);
  qryProduto.Connection := DMBase.fdconBase;
  qryProduto.Transaction := DMBase.fdtrnsBase;

  qryWgestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  qryDuplicidade := TFDQuery.Create(nil);
  qryDuplicidade.Connection := DMImportacaoWGestor.conWgestor;

  dtsProduto := TDataSource.Create(nil);
  dtsProduto.DataSet := qryWgestor;

  SequencialBalanca := 0;
  SequencialNutricional := 0;

  with qryWGestor do
  begin
    Close;      //Sql do produto Wgestor
    SQL.Clear;
    SQL.Text := 'SELECT Cadprodu.[Codigo produto],            ' +
                '       Cadprodu.[Descricao produto],         ' +
                '       Cadprodu.[Codigo atacado],            ' +
                '       Cadprodu.[Descricao reduzida],        ' +
                '       Cadprodu.[Status do produto],         ' +
                '       Cadprodu.[Codigo marca],              ' +
                '       Cadprodu.[Codliga],                   ' +
                '       Cadprodu.[Unidade venda],             ' +
                '       Cadprodu.[Ncm sh],                    ' +
                '       Cadprodu.[Caixa_master],              ' +
                '       Cadprodu.[Preco de caixa],            ' +
                '       Cadprodu.[Fator Conversao],           ' +
                '       Cadprodu.Fator_divisao,               ' +
                '       Cadprodu.[Codigo fabricante],         ' +
                '       Cadprodu.[Data ultima entrada],       ' +
                '       Cadprodu.[Tem_desconto],              ' +
                '       Cadprodu.[Preco de custo],            ' +
                '       Cadprodu.[Codigo grupo],              ' +
                '       Cadprodu.[Tipo codigo],               ' +
                '       Cadprodu.[Codigo de barra],           ' +
                '       Cadprodu.[Codigo de barra paf ecf],   ' +
                '       Cadprodu.[Codigo de barra caixa],     ' +
                '       Cadprodu.[Unidade compra],            ' +
                '       Cadprodu.Lucro,                       ' +
                '       Cadprodu.Comissao,                    ' +
                '       Cadprodu.[Custo medio],               ' +
                '       Cadprodu.[Preco de venda],            ' +
                '       Cadprodu.Peso,                        ' +    // Peso Bruto
                '       Cadprodu.Peso2,                       ' +    // Peso liquido
                {Tributações}
                '       Cadprodu.Clastribut,                  ' +
                '       Cadprodu.[Icms venda],                ' +
                '       Cadprodu.[Valorstr],                  ' +
                '       Cadprodu.[Codicms],                   ' +
                '       Cadprodu.[Cofins],                    ' +
                '       Cadprodu.[Pis],                       ' +
                '       Cadprodu.[Aliquota piscofins],        ' +
                '       Cadprodu.[Mva],                       ' +
                '       Cadprodu.[Aliq interna],              ' +
                '       Cadprodu.[Tem_ipi],                   ' +
                '       Cadprodu.[Aliq_ipi],                  ' +
                '       Cadprodu.[Indice_pis],                ' +
                '       Cadprodu.[Indice_cofins],             ' +
                '       Cadprodu.[Indice_ipi],                ' +
                '       Cadprodu.[Indice_icms],               ' +
                '       Cadprodu.[Indice_tipo],               ' +
                '       Cadprodu.[Aliq_pis],                  ' +
                '       Cadprodu.[Aliq_cofins],               ' +
                '       Cadprodu.[Indice_pis_saida],          ' +
                '       Cadprodu.[Indice_cofins_saida],       ' +
                '       Cadprodu.[Aliq_pis_saida],            ' +
                '       Cadprodu.[Aliq_cofins_saida],         ' +
                '       Cadprodu.[Nat_rec_de_cofins],         ' +
                '       Cadprodu.[Nat_rec_de_pis],            ' +
                '       Cadprodu.[Aliq_cson],                 ' +
                '       Cadprodu.[Aliq_icms_sped],            ' +
                '       Cadprodu.[Controle_produto],          ' +
                {Estoque}
                '       Cadprodu.[Estoque fiscal],            ' +
                '       Cadprodu.[Estoque fisico],            ' +
                '       Cadprodu.[Estoque minimo],            ' +
                '       Cadprodu.Controla,                    ' +
                {Balança}
                '       Cadprodu.[Pesavel],                   ' +
                '       Cadprodu.[Codigo balança],            ' +
                '       Cadprodu.[Digito balanca],            ' +
                '       Cadprodu.[Tecla da balanca],          ' +
                '       Cadprodu.[Indicebal],                 ' +
                '       Cadprodu.[Valbalan]                   ' +
                'FROM Cadprodu                                ' +
                'ORDER BY Cadprodu.[Codigo produto]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsProduto;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWgestor.Open();
  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryProduto do
    begin//Aqui faço a cópia do produto do Wgestor para o Retaguarda. Caso exista no comunica o registro, ele apenas altera.
      Close; //Se não houver o registro ele insere.
      SQL.Clear;
      SQL.Add('update or insert into tb_produto(PRD_EMPRESA, PRD_ID, PRD_STATUS, PRD_DESCRICAO, PRD_GRUPO,                                                      ');
      SQL.Add('                                 PRD_SUBGRUPO, PRD_MARCA, PRD_UN_COMPRA, PRD_PRECO_CUSTO, PRD_UN_VENDA, PRD_LUCRO,                               ');
      SQL.Add('                                 PRD_PRECO_VENDA, PRD_FOTO, PRD_NCM, PRD_LIGACAO, PRD_PESO_LIQUIDO, PRD_PESO_BRUTO,                              ');
      SQL.Add('                                 PRD_CONTROLA_ESTOQUE, PRD_ESTOQUE_MINIMO, PRD_TIPO_PRODUTO, PRD_LOCAL,                                          ');
      SQL.Add('                                 PRD_COMISSAO_PERC, PRD_CALCULA_COMISSAO, PRD_EDITADO, PRD_APLICA_DESCONTO,                                      ');
      SQL.Add('                                 PRD_COD_FILIAL, PRD_COD_ATACADO, PRD_PRECO_CUSTO_ARMOL, PRD_BALANCA_TECLA, PRD_BALANCA_VALIDADE,                ');
      SQL.Add('                                 PRD_BALANCA_TIPO, PRD_BALANCA_CODIGO, PRD_CAIXA_MASTER, PRD_QTDE_CAIXA, PRD_EXPORTAR,                           ');
      SQL.Add('                                 PRD_QTDE_ARMOL, PRD_ESTOQUE_MINIMO_NF, PRD_DT_CADASTRO, PRD_DT_ULTIMO_LANCAMENTO)                               ');
      SQL.Add('values (:PRD_EMPRESA, :PRD_ID, :PRD_STATUS,  :PRD_DESCRICAO, :PRD_GRUPO, :PRD_SUBGRUPO, :PRD_MARCA,                                              ');
      SQL.Add('        :PRD_UN_COMPRA, :PRD_PRECO_CUSTO, :PRD_UN_VENDA, :PRD_LUCRO, :PRD_PRECO_VENDA, :PRD_FOTO, :PRD_NCM,                                      ');
      SQL.Add('        :PRD_LIGACAO, :PRD_PESO_LIQUIDO, :PRD_PESO_BRUTO, :PRD_CONTROLA_ESTOQUE, :PRD_ESTOQUE_MINIMO, :PRD_TIPO_PRODUTO,                         ');
      SQL.Add('        :PRD_LOCAL, :PRD_COMISSAO_PERC, :PRD_CALCULA_COMISSAO, :PRD_EDITADO, :PRD_APLICA_DESCONTO, :PRD_COD_FILIAL,                              ');
      SQL.Add('        :PRD_COD_ATACADO, :PRD_PRECO_CUSTO_ARMOL, :PRD_BALANCA_TECLA, :PRD_BALANCA_VALIDADE, :PRD_BALANCA_TIPO, :PRD_BALANCA_CODIGO,             ');
      SQL.Add('        :PRD_CAIXA_MASTER, :PRD_QTDE_CAIXA, :PRD_EXPORTAR, :PRD_QTDE_ARMOL, :PRD_ESTOQUE_MINIMO_NF, :PRD_DT_CADASTRO, :PRD_DT_ULTIMO_LANCAMENTO) ');
      SQL.Add('matching (PRD_EMPRESA, PRD_ID)'                                                                                                                   );

      ParamByName('PRD_EMPRESA').AsInteger             := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;//recebe empresa que o cadastro abriu.
      ParamByName('PRD_ID').AsInteger                  := qryWGestor.FieldByName('Codigo produto').AsInteger;

      if (qryWGestor.FieldByName('Status do produto').AsString = 'ATIVO') or (qryWGestor.FieldByName('Status do produto').AsString = EmptyStr)then
        ParamByName('PRD_STATUS').AsString             := 'A'
      else
        ParamByName('PRD_STATUS').AsString             := 'I';

      ParamByName('PRD_DESCRICAO').AsString            := Trim(Copy(qryWGestor.FieldByName('Descricao produto').AsString, 0, 100));
      ParamByName('PRD_GRUPO').AsInteger               := qryWGestor.FieldByName('Codigo grupo').AsInteger;
      ParamByName('PRD_SUBGRUPO').IsNull;

      sCodMarca := qryWGestor.FieldByName('Codigo marca').AsInteger;

      qryDuplicidade.Close;
      qryDuplicidade.SQL.Clear;
      qryDuplicidade.SQL.Add('select [Codigo marca] from Cadprodu where [Codigo marca] = ' + qryWGestor.FieldByName('Codigo marca').AsString);
      qryDuplicidade.Open;

      if (qryDuplicidade.RecordCount >= 1) or (UClassGlobal.TGlobal.GetInstance.IsNumerico(qryWGestor.FieldByName('Codigo marca').AsString) = False) then
        ParamByName('PRD_MARCA').AsInteger             := qryWGestor.FieldByName('Codigo marca').AsInteger
      else
        ParamByName('PRD_MARCA').AsInteger             := 1;

      ParamByName('PRD_UN_COMPRA').AsString            := Copy(qryWGestor.FieldByName('Unidade compra').AsString, 0, 2);
      ParamByName('PRD_PRECO_CUSTO').AsCurrency        := qryWGestor.FieldByName('Preco de custo').AsCurrency;
      ParamByName('PRD_UN_VENDA').AsString             := Copy(qryWGestor.FieldByName('Unidade venda').AsString, 0, 2);
      ParamByName('PRD_LUCRO').AsCurrency              := qryWGestor.FieldByName('Lucro').AsCurrency;
      ParamByName('PRD_PRECO_VENDA').AsCurrency        := qryWGestor.FieldByName('Preco de venda').AsCurrency;
      ParamByName('PRD_FOTO').AsString                 := EmptyStr;
      ParamByName('PRD_NCM').AsString                  := Copy(qryWGestor.FieldByName('Ncm sh').AsString, 0, 8);

      if (qryWGestor.FieldByName('Codliga').AsInteger > 0) then
      begin
        ParamByName('PRD_STATUS').AsString             := 'L';
        ParamByName('PRD_LIGACAO').AsInteger           := qryWGestor.FieldByName('Codliga').AsInteger;
        AtualizaPrecoCotacao(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('Codliga').AsInteger, qryWGestor.FieldByName('Preco de venda').AsCurrency);
      end
      else
        ParamByName('PRD_LIGACAO').IsNull;

      ParamByName('PRD_PESO_LIQUIDO').AsCurrency := qryWGestor.FieldByName('Peso2').AsCurrency;
      ParamByName('PRD_PESO_BRUTO').AsCurrency   := qryWGestor.FieldByName('Peso').AsCurrency;

      if (qryWGestor.FieldByName('Controla').AsString = 'SIM') or (qryWGestor.FieldByName('Controla').AsString = EmptyStr) then
        ParamByName('prd_controla_estoque').AsString := 'S'
      else
        ParamByName('prd_controla_estoque').AsString := 'N';

      ParamByName('PRD_ESTOQUE_MINIMO').AsInteger    := qryWGestor.FieldByName('Estoque minimo').AsInteger;

      {Produto só é considerado balança se: For pesável;
                                            For do tipo BALANCA;
                                            Seu código de barras for inferior à 10000. (Depois do problema do Big está liberado pra importar códigos maiores) }

      if (qryWGestor.FieldByName('Pesavel').AsInteger <> 1) or (qryWGestor.FieldByName('Tipo codigo').AsString <> 'BALANCA') then
        ParamByName('PRD_TIPO_PRODUTO').AsString     := 'N'
      else                                                    {(qryWGestor.FieldByName('Codigo de barra paf ecf').AsLargeInt < 10000) and}
      if (qryWGestor.FieldByName('Pesavel').AsInteger = 1) or (qryWGestor.FieldByName('Tipo codigo').AsString = 'BALANCA') then
      begin
        if (qryWGestor.FieldByName('Codigo balança').AsInteger > SequencialBalanca) then
          SequencialBalanca := qryWGestor.FieldByName('Codigo balança').AsInteger;

        ParamByName('PRD_TIPO_PRODUTO').AsString      := 'B';
        ParamByName('PRD_BALANCA_TECLA').AsInteger    := qryWGestor.FieldByName('Tecla da balanca').AsInteger;
        ParamByName('PRD_BALANCA_CODIGO').AsInteger   := qryWGestor.FieldByName('Codigo balança').AsInteger;
        ParamByName('PRD_BALANCA_VALIDADE').AsInteger := qryWGestor.FieldByName('Valbalan').AsInteger;

        if (Copy(qryWGestor.FieldByName('Unidade venda').AsString, 0, 2) = 'KG') then
          ParamByName('PRD_BALANCA_TIPO').AsInteger   := 0
        else
        if (Copy(qryWGestor.FieldByName('Unidade venda').AsString, 0, 2) = 'UN') then
          ParamByName('PRD_BALANCA_TIPO').AsInteger   := 1
        else
          ParamByName('PRD_BALANCA_TIPO').AsInteger   := 2;
      end;

      ParamByName('PRD_LOCAL').AsString              := EmptyStr;
      ParamByName('PRD_COMISSAO_PERC').IsNull;
      ParamByName('PRD_CALCULA_COMISSAO').AsString   := 'S';
      ParamByName('PRD_EDITADO').AsString            := 'S';

      if qryWGestor.FieldByName('Tem_desconto').AsString = 'SIM' then
        ParamByName('PRD_APLICA_DESCONTO').AsString  := 'S'
      else
        ParamByName('PRD_APLICA_DESCONTO').AsString  := 'N';

      if (qryWGestor.FieldByName('Codigo fabricante').AsString = EmptyStr) then
        ParamByName('PRD_COD_FILIAL').IsNull
      else
        ParamByName('PRD_COD_FILIAL').asString       := Copy(qryWGestor.FieldByName('Codigo fabricante').AsString, 0, 20);

      if (qryWGestor.FieldByName('Codigo atacado').AsString = EmptyStr) then
        ParamByName('PRD_COD_ATACADO').IsNull
      else
        ParamByName('PRD_COD_ATACADO').AsString      := qryWGestor.FieldByName('Codigo atacado').AsString;

      ParamByName('PRD_PRECO_CUSTO_ARMOL').AsCurrency  := qryWGestor.FieldByName('Custo medio').AsCurrency;
      ParamByName('PRD_CAIXA_MASTER').AsCurrency       := qryWGestor.FieldByName('Fator_divisao').AsCurrency;
      ParamByName('PRD_QTDE_CAIXA').AsCurrency         := qryWGestor.FieldByName('Caixa_master').AsCurrency;
      ParamByName('PRD_EXPORTAR').AsString             := 'S';
      ParamByName('PRD_QTDE_ARMOL').AsCurrency         := qryWGestor.FieldByName('Fator Conversao').AsCurrency;
      ParamByName('PRD_ESTOQUE_MINIMO_NF').IsNull;
      ParamByName('PRD_DT_CADASTRO').AsDateTime        := getNow;
      ParamByName('PRD_DT_ULTIMO_LANCAMENTO').AsDateTime := qryWGestor.FieldByName('Data ultima entrada').AsDateTime;

      try
        ExecSQL;
      except
        on E : Exception do
        begin
          MessageDlg('Erro no Produto de Código: '  + qryWGestor.FieldByName('Codigo produto').AsString +
                     '.  Verifique no BDCOMERC.MDB e importe novamente.', mtWarning, [mbOK], 0);
        end;
      end;
      if DMBase.fdtrnsBase.Active then
        DMBase.fdtrnsBase.CommitRetaining;

      //Inclusão dos Códigos de Barras do produto nas referidas tabelas

      {Se for produto de balança incluo um registro de Nutricionais}
      if (qryWGestor.FieldByName('Pesavel').AsInteger = 1) and (qryWGestor.FieldByName('Codigo de barra').AsLargeInt < 10000) then
        UclassImportacaoProduto.IncluirProdutoNutricional(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger,
                                                          qryWGestor.FieldByName('Codigo produto').AsInteger,
                                                          Trim(Copy(qryWGestor.FieldByName('Descricao produto').AsString, 0, 100)),
                                                          DMBase.fdtrnsBase);

      //Se houver código de barras ECF
      if (qryWGestor.FieldByName('Codigo de barra').AsString <> EmptyStr) then   {Voltar para paf ecf}
        UclassImportacaoProduto.IncluirCodigosBarras(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, qryWGestor.FieldByName('Codigo produto').AsInteger,
                                                     qryWGestor.FieldByName('Codigo de barra').AsString, '1', 'S', DMBase.fdtrnsBase);

      //Se houver código de barras de Caixa
      if (qryWgestor.FieldByName('Codigo de barra caixa').AsString <> EmptyStr) then
        UclassImportacaoProduto.IncluirCodigosBarras(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, qryWGestor.FieldByName('Codigo produto').AsInteger,
                                                     qryWGestor.FieldByName('Codigo de barra caixa').AsString, '2', 'N', DMBase.fdtrnsBase);

      //Para controlar a tributação
      IncluirTributacaoProduto(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, qryWGestor.FieldByName('Codigo produto').AsInteger, qryWGestor.FieldByName('Controle_produto').AsInteger,
                               qryWGestor.FieldByName('Clastribut').AsString, qryWGestor.FieldByName('Indice_ipi').AsString,
                               qryWGestor.FieldByName('Indice_pis_saida').AsString, qryWGestor.FieldByName('Nat_rec_de_pis').AsString,
                               qryWGestor.FieldByName('Indice_pis').AsString, qryWGestor.FieldByName('Indice_cofins_saida').AsString,
                               qryWGestor.FieldByName('Nat_rec_de_cofins').AsString, qryWGestor.FieldByName('Indice_cofins').AsString,
                               '0', qryWGestor.FieldByName('Aliq_cson').AsString,
                               qryWGestor.FieldByName('Icms venda').AsCurrency, qryWGestor.FieldByName('Aliq_ipi').AsCurrency,
                               qryWGestor.FieldByName('Aliq_pis_saida').AsCurrency, qryWGestor.FieldByName('Aliq_pis').AsCurrency,
                               qryWGestor.FieldByName('Aliq_cofins_saida').AsCurrency, qryWGestor.FieldByName('Aliq_cofins').AsCurrency,
                               0, DMBase.fdtrnsBase);

      //Para controlar o esqtoque vou inserir uma linha na movimentação REAL
      UclassImportacaoProduto.IncluirMovimentacaoImportacaoProduto(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, qryWGestor.FieldByName('Codigo produto').AsInteger,
                                                                   qryWGestor.FieldByName('Estoque fisico').AsFloat, 'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);

      //Para controlar o esqtoque FISCAL (Notas fiscais)
      UclassImportacaoProduto.IncluirMovimentacaoImportacaoProdutoNF(DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger, qryWGestor.FieldByName('Codigo produto').AsInteger,
                                                                     qryWGestor.FieldByName('Estoque fiscal').AsFloat, 'IMPORTAÇÃO DE DADOS COM INCLUSÃO DE LINHA DE INVENTÁRIO', DMBase.fdtrnsBase);

    end;
    qryWGestor.Next;
  end;
  {Atualizo o sequencial do Produto}
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('Codigo produto').AsInteger, 'TB_PRODUTO');

  {Atualizo o sequencial da Balança}
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, SequencialBalanca, 'TB_PRODUTO_BALANCA');

  {Atualizo o sequencial dos Nutricionais}
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, SequencialBalanca, 'TB_PRODUTO_NUTRICIONAL');

  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Produtos Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE PRODUTOS',  mtInformation, [mbOK], 0);
end;

Procedure LimparTabelasImportacao();
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  qry.Connection := DMBase.fdconBase;
  qry.Transaction := DMBase.fdtrnsBase;

  with qry do
  begin
    try
      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_BORDERO_RECEBIMENTO_ITEM');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_BORDERO_RECEBIMENTO_ITEM');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_BORDERO_RECEBIMENTO');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_BORDERO_RECEBIMENTO');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_RECEBIMENTO_ITEM');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_RECEBIMENTO_ITEM');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_RECEBIMENTO');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_RECEBIMENTO');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PRODUTO_MOVIMENTO');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PRODUTO_MOVIMENTO');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PRODUTO_MOVIMENTO_NF');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PRODUTO_MOVIMENTO_NF');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PRODUTO_TRIBUTO');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PRODUTO_TRIBUTO');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PRODUTO_NUTRICIONAL');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PRODUTO_NUTRICIONAL');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PROD_CODIGO_BARRAS');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PROD_CODIGO_BARRAS');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PROD_LIGACAO');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PROD_LIGACAO');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PRODUTO');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PRODUTO');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_CLIENTE');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_CLIENTE');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_FORNECEDOR');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_FORNECEDOR');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PROD_GRUPO');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PROD_GRUPO');
      end;

      try
        Close;
        SQL.Clear;
        SQL.Add('delete from TB_PROD_MARCA');
        ExecSQL;
      except
        raise Exception.Create('Erro ao deletar TB_PROD_MARCA');
      end;

    finally
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
  end;
end;

procedure ImportarVendedorMDB;
var
  qryVendedor, qryWGestor: TFDQuery;
  dtsVendedor : TdataSource;
begin
  qryVendedor := TFDQuery.Create(nil);
  qryVendedor.Connection := DMBase.fdconBase;
  qryVendedor.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsVendedor := TDataSource.Create(nil);
  dtsVendedor.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;
    SQL.Clear;
    SQL.Text := 'SELECT Vendedor.[Codigo vendedor], Vendedor.[Nome vendedor], Vendedor.[Comissao], Vendedor.[Nome reduzido], Vendedor.[Cpf], ' +
                '       Vendedor.[Endereco], Vendedor.[Numero], Vendedor.[Bairro], Vendedor.[Cidade], Vendedor.[Cep], Vendedor.[Estado], ' +
                '       Vendedor.[Senha], Vendedor.[Telefone], Vendedor.[E-mail] FROM Vendedor '                                         +
                'ORDER BY Vendedor.[Codigo vendedor]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsVendedor;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryVendedor do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into TB_VENDEDOR (VDR_EMPRESA, VDR_ID, VDR_TIPO_PESSOA, VDR_RSOCIAL_NOME, VDR_FANTASIA_APELIDO,');
      SQL.Add('                                   VDR_CNPJ_CPF, VDR_IE_RG, VDR_ENDERECO, VDR_COMPLEMENTO, VDR_NUMERO, VDR_BAIRRO,');
      SQL.Add('                                   VDR_CIDADE, VDR_CEP, VDR_TELEFONE, VDR_FAX, VDR_CELULAR, VDR_EMAIL, VDR_CONTATO,');
      SQL.Add('                                   VDR_OBSERVACAO, VDR_DT_CADASTRO, VDR_DT_NASCIMENTO, VDR_STATUS, VDR_COMISSAO,');
      SQL.Add('                                   VDR_SUPERVISOR, VRD_SENHA)');
      SQL.Add('values (:VDR_EMPRESA, :VDR_ID, :VDR_TIPO_PESSOA, :VDR_RSOCIAL_NOME, :VDR_FANTASIA_APELIDO, :VDR_CNPJ_CPF, :VDR_IE_RG,');
      SQL.Add('        :VDR_ENDERECO, :VDR_COMPLEMENTO, :VDR_NUMERO, :VDR_BAIRRO, :VDR_CIDADE, :VDR_CEP, :VDR_TELEFONE, :VDR_FAX,');
      SQL.Add('        :VDR_CELULAR, :VDR_EMAIL, :VDR_CONTATO, :VDR_OBSERVACAO, :VDR_DT_CADASTRO, :VDR_DT_NASCIMENTO, :VDR_STATUS,');
      SQL.Add('        :VDR_COMISSAO, :VDR_SUPERVISOR, :VRD_SENHA)');
      SQL.Add('matching (VDR_EMPRESA, VDR_ID)');
      ParamByName('VDR_EMPRESA').AsInteger         := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
      ParamByName('VDR_ID').AsInteger              := qryWGestor.FieldByName('Codigo vendedor').AsInteger;
      ParamByName('VDR_TIPO_PESSOA').IsNull;
      ParamByName('VDR_RSOCIAL_NOME').AsString     := qryWGestor.FieldByName('Nome vendedor').AsString;
      ParamByName('VDR_FANTASIA_APELIDO').AsString := qryWGestor.FieldByName('Nome reduzido').AsString;
      ParamByName('VDR_CNPJ_CPF').AsString         := qryWGestor.FieldByName('Cpf').AsString;
      ParamByName('VDR_IE_RG').IsNull;
      ParamByName('VDR_ENDERECO').AsString         := qryWGestor.FieldByName('Endereco').AsString;
      ParamByName('VDR_COMPLEMENTO').IsNull;
      ParamByName('VDR_NUMERO').AsString           := qryWGestor.FieldByName('Numero').AsString;
      ParamByName('VDR_BAIRRO').AsString           := qryWGestor.FieldByName('Bairro').AsString;
      ParamByName('VDR_CIDADE').Isnull;//AsInteger          := qryWGestor.FieldByName('Cidade').AsInteger;
      ParamByName('VDR_CEP').AsString              := qryWGestor.FieldByName('Cep').AsString;
      ParamByName('VDR_TELEFONE').AsString         := qryWGestor.FieldByName('Telefone').AsString;
      ParamByName('VDR_FAX').IsNull;
      ParamByName('VDR_CELULAR').IsNull;
      ParamByName('VDR_EMAIL').AsString            := qryWGestor.FieldByName('E-mail').AsString;
      ParamByName('VDR_CONTATO').IsNull;
      ParamByName('VDR_OBSERVACAO').IsNull;
      ParamByName('VDR_DT_CADASTRO').AsDate        := UClassGlobal.getDate;
      ParamByName('VDR_DT_NASCIMENTO').IsNull;
      ParamByName('VDR_STATUS').AsString           := 'A';
      ParamByName('VDR_COMISSAO').AsCurrency       := qryWGestor.FieldByName('Comissao').AsCurrency;
      ParamByName('VDR_SUPERVISOR').IsNull;
      ParamByName('VRD_SENHA').AsString            := qryWGestor.FieldByName('Senha').AsString;
      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
    qryWGestor.Next;
  end;
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('Codigo vendedor').AsInteger, 'TB_VENDEDOR');
  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Vendedores Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE VENDEDORES',  mtInformation, [mbOK], 0);
end;

procedure ImportarComandaMDB;
var
  qryComanda, qryWGestor: TFDQuery;
  dtsComanda : TdataSource;
begin
  qryComanda := TFDQuery.Create(nil);
  qryComanda.Connection := DMBase.fdconBase;
  qryComanda.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsComanda := TDataSource.Create(nil);
  dtsComanda.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;
    SQL.Clear;
    SQL.Text := 'SELECT Cadprodu.[Codigo produto], Cadprodu.[Campfr1], Cadprodu.[Campfr2], ' +
                '       Cadprodu.[Caminho_foto], Cadprodu.[Imprime_comanda] '                +
                'FROM Cadprodu '                                                             +
                'ORDER BY Cadprodu.[Codigo produto]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsComanda;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryComanda do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into TB_PRODUTO_COMANDA (PRDC_EMPRESA, PRDC_ID, PRDC_REF01, PRDC_REF02, PRDC_IMAGEM, PRDC_IMPRIME_COMANDA)');
      SQL.Add('values (:PRDC_EMPRESA, :PRDC_ID, :PRDC_REF01, :PRDC_REF02, :PRDC_IMAGEM, :PRDC_IMPRIME_COMANDA)');
      SQL.Add('matching (PRDC_EMPRESA, PRDC_ID)');

      ParamByName('PRDC_EMPRESA').AsInteger := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
      ParamByName('PRDC_ID').AsInteger      := qryWGestor.FieldByName('Codigo produto').AsInteger;
      ParamByName('PRDC_REF01').AsString    := qryWGestor.FieldByName('Campfr1').AsString;
      ParamByName('PRDC_REF02').AsString    := qryWGestor.FieldByName('Campfr2').AsString;
      ParamByName('PRDC_IMAGEM').AsString   := qryWGestor.FieldByName('Caminho_foto').AsString;

      if (qryWGestor.FieldByName('Imprime_comanda').AsString <> 'NAO') then
        ParamByName('PRDC_IMPRIME_COMANDA').AsString := 'S'
      else
        ParamByName('PRDC_IMPRIME_COMANDA').AsString := 'N';

      ExecSQL;

      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
    qryWGestor.Next;
  end;
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('Codigo produto').AsInteger, 'TB_PRODUTO_COMANDA');
  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Dados de Comandas Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE DADOS DE COMANDAS',  mtInformation, [mbOK], 0);
end;

procedure ImportarComposicaoMDB;
var
  qryComposicao, qryWGestor: TFDQuery;
  dtsComposicao : TdataSource;
begin
  qryComposicao := TFDQuery.Create(nil);
  qryComposicao.Connection := DMBase.fdconBase;
  qryComposicao.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsComposicao := TDataSource.Create(nil);
  dtsComposicao.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;            //sql da composicao
    SQL.Clear;
    SQL.Text := 'SELECT Composicao.[Codigo de barra], Composicao.[Produto], Composicao.[Quantidade comp] ' +
                'FROM Composicao                         '  +
                'ORDER BY Composicao.[Codigo de barra] ';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsComposicao;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryComposicao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into TB_PRODUTO_COMPOSICAO (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_MATERIA_PRIMA, PRDC_QUANTIDADE, ');
      SQL.Add('                                             PRDC_DT_INICIO, PRDC_UNIDADE, PRDC_TIPO_PRODUTO)                 ');
      SQL.Add('values (:PRDC_EMPRESA, :PRDC_PRODUTO, :PRDC_MATERIA_PRIMA, :PRDC_QUANTIDADE, :PRDC_DT_INICIO, :PRDC_UNIDADE,  ');
      SQL.Add('        :PRDC_TIPO_PRODUTO)                                                                                   ');
      SQL.Add('matching (PRDC_EMPRESA, PRDC_PRODUTO, PRDC_MATERIA_PRIMA)                                                     ');
      ParamByName('PRDC_EMPRESA').AsInteger       := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
      ParamByName('PRDC_PRODUTO').AsInteger       := qryWGestor.FieldByName('Codigo de barra').AsInteger;
      ParamByName('PRDC_MATERIA_PRIMA').AsInteger := qryWGestor.FieldByName('Produto').AsInteger;
      ParamByName('PRDC_QUANTIDADE').AsCurrency   := qryWGestor.FieldByName('Quantidade comp').AsCurrency;
      ParamByName('PRDC_DT_INICIO').AsDate        := Now;
      ParamByName('PRDC_UNIDADE').AsString        := 'UN';
      ParamByName('PRDC_TIPO_PRODUTO').AsString   := 'N';
      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
    qryWGestor.Next;
  end;
  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Composição Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE COMPOSIÇÃO DE PRODUTOS',  mtInformation, [mbOK], 0);
end;

procedure ImportarGrupoMDB;
var
  qryGrupo, qryWGestor: TFDQuery;
  dtsGrupo : TdataSource;
begin
  qryGrupo := TFDQuery.Create(nil);
  qryGrupo.Connection := DMBase.fdconBase;
  qryGrupo.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsGrupo := TDataSource.Create(nil);
  dtsGrupo.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;            //sql do grupo
    SQL.Clear;
    SQL.Text := 'SELECT Cadgrupo.[Codigo grupo], Cadgrupo.[Nome grupo] ' +
                'FROM Cadgrupo '                                         +
                'ORDER BY Cadgrupo.[Codigo grupo]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsGrupo;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryGrupo do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into tb_prod_grupo(pgru_empresa, pgru_id, pgru_descricao)');
      SQL.Add('values (:pgru_empresa, :pgru_id, :pgru_descricao)                         ');
      SQL.Add('matching (pgru_empresa, pgru_id)'                                          );
      ParamByName('pgru_empresa').AsInteger  := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;//recebe empresa que o cadastro abriu.
      ParamByName('pgru_id').AsInteger       := qryWGestor.FieldByName('Codigo grupo').AsInteger;
      ParamByName('pgru_descricao').AsString := Trim(Copy(qryWGestor.FieldByName('Nome grupo').AsString, 0, 100));
      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
    qryWGestor.Next;
  end;
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('Codigo grupo').AsInteger, 'TB_PROD_GRUPO');
  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Grupos Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE GRUPOS DE PRODUTOS',  mtInformation, [mbOK], 0);
end;

procedure ImportarMarcaMDB;
var
  qryMarca, qryWGestor: TFDQuery;
  dtsMarca : TdataSource;
begin
  qryMarca := TFDQuery.Create(nil);
  qryMarca.Connection := DMBase.fdconBase;
  qryMarca.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsMarca := TDataSource.Create(nil);
  dtsMarca.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;            //sql da marca
    SQL.Clear;
    SQL.Text := 'SELECT Cadmarca.[Codigo marca], Cadmarca.[Nome da marca] ' +
                'FROM Cadmarca '                                            +
                'ORDER BY Cadmarca.[Codigo marca]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsMarca;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryMarca do
    begin//Aqui faço a cópia do cliente do Wgestor para o Retaguarda. Caso exista no comunica o registro, ele apenas altera.
      Close; //Se não houver o registro ele insere.
      SQL.Clear;
      SQL.Add('update or insert into tb_prod_marca(pmar_empresa, pmar_id, pmar_descricao)');
      SQL.Add('values (:pmar_empresa, :pmar_id, :pmar_descricao)                         ');
      SQL.Add('matching (pmar_empresa, pmar_id)'                                          );
      ParamByName('pmar_empresa').AsInteger  := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;//recebe empresa que o cadastro abriu.
      ParamByName('pmar_id').AsInteger       := qryWGestor.FieldByName('Codigo marca').AsInteger;
      ParamByName('pmar_descricao').AsString := Trim(Copy(qryWGestor.FieldByName('Nome da marca').AsString, 0, 100));
      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
    qryWGestor.Next;
  end;
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('Codigo marca').AsInteger, 'TB_PROD_MARCA');
  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Marcas Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE MARCAS DE PRODUTOS',  mtInformation, [mbOK], 0);
end;

procedure ImportarLigacaoMDB;
var
  qryCotacao, qryWGestor: TFDQuery;
  dtsCotacao : TdataSource;
begin
  qryCotacao := TFDQuery.Create(nil);
  qryCotacao.Connection := DMBase.fdconBase;
  qryCotacao.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsCotacao := TDataSource.Create(nil);
  dtsCotacao.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;            //sql da Ligação
    SQL.Clear;
    SQL.Text := 'SELECT Cadligacao.[Codliga], Cadligacao.[Nome liga] ' +
                'FROM Cadligacao '                                            +
                'ORDER BY Cadligacao.[Codliga]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsCotacao;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    with qryCotacao do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into tb_prod_ligacao(plig_empresa, plig_id, plig_descricao)');
      SQL.Add('values (:plig_empresa, :plig_id, :plig_descricao)                           ');
      SQL.Add('matching (plig_empresa, plig_id)'                                            );
      ParamByName('plig_empresa').AsInteger  := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
      ParamByName('plig_id').AsInteger       := qryWGestor.FieldByName('Codliga').AsInteger;
      ParamByName('plig_descricao').AsString := Trim(Copy(qryWGestor.FieldByName('Nome liga').AsString, 0, 100));
      ExecSQL;
      if DMBase.fdtrnsBase.Active then
        dmbase.fdtrnsBase.CommitRetaining;
    end;
    qryWGestor.Next;
  end;
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWGestor.FieldByName('Codliga').AsInteger, 'TB_PROD_LIGACAO');
  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Ligação Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE LIGAÇÃO DE PRODUTOS',  mtInformation, [mbOK], 0);
end;


procedure ImportarFornecedorMDB;
var
  qryFornecedor, qryWgestor: TFDQuery;
  dtsFornecedor : TdataSource;
  iCodFornecedor : Integer;
  cCpf, cIdentidade, cCnpj, cInscricao : string;
begin
  qryFornecedor := TFDQuery.Create(nil);
  qryFornecedor.Connection := DMBase.fdconBase;
  qryFornecedor.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsFornecedor := TDataSource.Create(nil);
  dtsFornecedor.DataSet := qryWgestor;

  cCpf := EmptyStr;
  cIdentidade := EmptyStr;
  cCnpj := EmptyStr;
  cInscricao := EmptyStr;

  with qryWgestor do
  begin
    Close;
    SQL.Clear;
    SQL.Text := 'SELECT Cadforne.[Codigo fornecedor], Cadforne.[Nome fornecedor], Cadforne.[Tipo pessoa], '                  +
                'Cadforne.[C g c], Cadforne.[Inscricao estadual], Cadforne.Cpf, Cadforne.[Carteira identidade],  '           +
                'Cadforne.Endereco, Cadforne.Bairro, Cadforne.Cep, Cadforne.Cidade, Cadforne.Telefone, '                     +
                'Cadforne.Fax, Cadforne.[E-mail], Cadforne.[Data cadastro], Cadforne.[Observacao], Cadforne.[Nome fantazia]' +
                'FROM Cadforne '                                                                                             +
                'ORDER BY Cadforne.[Codigo fornecedor]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsFornecedor;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando' + IntToStr(qryWgestor.RecordCount);
  end;

  iCodFornecedor := 1;
  qryWgestor.First;

  while not qryWgestor.Eof do
  begin
    if (DuplicidadeFornecedor(qryWgestor.FieldByName('C g c').AsString, qryWgestor.FieldByName('Cpf').AsString, qryWgestor.FieldByName('Tipo pessoa').AsInteger) = 1) then
    begin
      with qryFornecedor do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update or insert into TB_FORNECEDOR (FOR_EMPRESA, FOR_ID, FOR_TIPO_PESSOA, FOR_RSOCIAL_NOME, FOR_FANTASIA_APELIDO,    ');
        SQL.Add('                                 FOR_CNPJ_CPF, FOR_IE_RG, FOR_ENDERECO, FOR_BAIRRO,                                   ');
        SQL.Add('                                 FOR_CIDADE, FOR_CEP, FOR_TELEFONE, FOR_FAX, FOR_CELULAR, FOR_EMAIL, FOR_CONTATO,     ');
        SQL.Add('                                 FOR_OBSERVACAO, FOR_DT_CADASTRO, FOR_STATUS)                                         ');
        SQL.Add('values (:FOR_EMPRESA, :FOR_ID, :FOR_TIPO_PESSOA, :FOR_RSOCIAL_NOME, :FOR_FANTASIA_APELIDO, :FOR_CNPJ_CPF, :FOR_IE_RG, ');
        SQL.Add('        :FOR_ENDERECO,  :FOR_BAIRRO, :FOR_CIDADE, :FOR_CEP, :FOR_TELEFONE, :FOR_FAX,                                  ');
        SQL.Add('        :FOR_CELULAR, :FOR_EMAIL, :FOR_CONTATO, :FOR_OBSERVACAO, :FOR_DT_CADASTRO, :FOR_STATUS)                       ');
        SQL.Add('matching (FOR_EMPRESA, FOR_ID)'                                                                                        );

        ParamByName('FOR_EMPRESA').AsInteger         := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
        ParamByName('FOR_ID').AsInteger              := qryWgestor.FieldByName('Codigo fornecedor').AsInteger;
        if (qryWgestor.FieldByName('Tipo pessoa').AsInteger = 0) then
        begin      //Pessoa física
          cCpf        := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWgestor.FieldByName('Cpf').AsString);
          cIdentidade := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWgestor.FieldByName('Carteira identidade').AsString);

          ParamByName('FOR_TIPO_PESSOA').AsString    := 'F';
          ParamByName('FOR_CNPJ_CPF').AsString       := Trim(Copy(cCpf, 0 ,14));
          ParamByName('FOR_IE_RG').AsString          := Trim(Copy(cIdentidade, 0, 18));
        end
        else       //Pessoa jurídica
        if (qryWgestor.FieldByName('Tipo pessoa').AsInteger = 1) then
        begin
          cCnpj      := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWgestor.FieldByName('C g c').AsString);
          cInscricao := UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWgestor.FieldByName('Inscricao estadual').AsString);

          ParamByName('FOR_TIPO_PESSOA').AsString    := 'J';
          ParamByName('FOR_CNPJ_CPF').AsString       := Copy(cCnpj, 0, 14);
          ParamByName('FOR_IE_RG').AsString          := Copy(cInscricao, 0, 18);
        end;
        ParamByName('FOR_RSOCIAL_NOME').AsString     := Trim(Copy(qryWgestor.FieldByName('Nome fornecedor').AsString, 0, 100));
        ParamByName('FOR_FANTASIA_APELIDO').AsString := Trim(Copy(qryWgestor.FieldByName('Nome fantazia').AsString, 0, 100));
        ParamByName('FOR_ENDERECO').AsString         := Copy(qryWgestor.FieldByName('Endereco').AsString, 0, 100);
        //ParamByName('FOR_NUMERO').AsString         := Copy(qryWgestor.FieldByName('Complemento_entrega').AsString, 0, 20);
        ParamByName('FOR_BAIRRO').AsString           := Trim(Copy(qryWgestor.FieldByName('Bairro').AsString, 0, 10));
        ParamByName('FOR_CEP').AsString              := Trim(Copy(UClassGlobal.TGlobal.GetInstance.RemoveMascara(qryWgestor.FieldByName('Cep').AsString), 0, 50));
        {Para obter o código correto da cidade}
        if (RetornaCodMunicipio(qryWGestor.FieldByName('Cidade').AsString) = 'CIDADE NAO ENCONTRADA') or
           (RetornaMeuCodigoCidade(RetornaCodMunicipio(qryWGestor.FieldByName('Cidade').AsString)) = 0) then
        begin
          ParamByName('FOR_OBSERVACAO').AsString     := Copy(qryWGestor.FieldByName('Cidade').AsString, 0, 100);
          ParamByName('FOR_CIDADE').IsNull           //:= RetornaMeuCodigoCidade('3169901'); //ou meter um null
        end
        else
        begin
          ParamByName('FOR_CIDADE').AsInteger        := RetornaMeuCodigoCidade(RetornaCodMunicipio(qryWGestor.FieldByName('Cidade').AsString));
          ParamByName('FOR_OBSERVACAO').AsString     := Copy(qryWGestor.FieldByName('Observacao').AsString, 0, 100);
        end;
        ParamByName('FOR_TELEFONE').AsString         := Trim(Copy(qryWgestor.FieldByName('Telefone').AsString, 0, 20));
        ParamByName('FOR_FAX').AsString              := Trim(Copy(qryWgestor.FieldByName('Fax').AsString, 0, 20));
        ParamByName('FOR_CELULAR').AsString          := EmptyStr;
        ParamByName('FOR_EMAIL').AsString            := Trim(Copy(qryWgestor.FieldByName('E-mail').AsString, 0, 50));
        ParamByName('FOR_CONTATO').AsString          := EmptyStr;
        ParamByName('FOR_DT_CADASTRO').AsDate        := getNow;
        ParamByName('FOR_STATUS').AsString           := 'A';
        ExecSQL;
        if DMBase.fdtrnsBase.Active then
          DMBase.fdtrnsBase.CommitRetaining;
      end;
    end;
    qryWgestor.Next;
    Inc(iCodFornecedor);
  end;                                                                               {iCodFornecedor -1}
  UClassImportacaoDados.AtualizaSequencial(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger, qryWgestor.FieldByName('Codigo fornecedor').AsInteger, 'TB_FORNECEDOR');
  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWgestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Fornecedores Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE FORNECEDORES',  mtInformation, [mbOK], 0);
end;

function DuplicidadeFornecedor(CNPJ, CPF : string; Tipo : integer) : Integer;
var
  qry : TFDQuery;
  cSql : string;
begin
  qry := TFDQuery.Create(nil);
  qry.Connection := DMImportacaoWGestor.conWgestor;

  if (Tipo = 0) then
    cSql := 'SELECT Cadforne.[Codigo fornecedor] FROM Cadforne where Cadforne.[Cpf] = ' + QuotedStr(CPF)
  else
    cSql := 'SELECT Cadforne.[Codigo fornecedor] FROM Cadforne where Cadforne.[C g c] = ' + QuotedStr(CNPJ);

  with qry do
  begin
    Close;
    SQL.Clear;
    SQL.Add(cSql);
    Open();
  end;

  Result := qry.RecordCount;
  FreeAndNil(qry);
end;

procedure ImportarFinanceiroMDB();
var
  qryWGestor: TFDQuery;
  dtsFinanceiro : TdataSource;
  objRecebimento : TRecebimento;
  objRecebimentoItem : TRecebimentoItem;
  vIdRecebimento : Integer;

begin
  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsFinanceiro := TDataSource.Create(nil);
  dtsFinanceiro.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;
    SQL.Clear;
    SQL.Text := 'SELECT Movduprc.[Número da Venda], Movduprc.[Data venda], Movduprc.[nome estacao], Movduprc.[Codigo cliente], ' +
                '       Movduprc.[Numero documento], Movduprc.[Data emissao], Movduprc.[Data vencimento],                      ' +
                '       Movduprc.[Valor do documento], Movduprc.[Numnota], Movduprc.[Total da nota], Movduprc.[Datapgto],      ' +
                '       Movduprc.[Extenso1], Movduprc.[Extenso2], Movduprc.[Flagemi], Movduprc.[Marca], Movduprc.[Serie],      ' +
                '       Movduprc.[Codigo vendedor], Movduprc.[Obs], Movduprc.[Tipo nota], Movduprc.[Placa],                    ' +
                '       Movduprc.[Hora da nota], Movduprc.[Data marcacao], Movduprc.[Nome cliente], Movduprc.[Codigo plano],   ' +
                '       Movduprc.[Historico], Movduprc.[Origem_notinha], Movduprc.[Cod~lan]                                    ' +
                'FROM Movduprc '                                                                                                 +
                'ORDER BY Movduprc.[Codigo cliente]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsFinanceiro;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Importando';
  end;

  qryWGestor.First;

  objRecebimento := TRecebimento.Create;
  TGlobal.GetInstance.EmpId := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;

  while not qryWGestor.Eof do
  begin
    if ClienteImportado(qryWGestor.FieldByName('Codigo cliente').AsInteger) > 0 then
    begin
      if (qryWGestor.FieldByName('Tipo nota').AsString = 'D') then
        ObjRecebimento.RecTipo            := 'DP'
      else
      if (qryWGestor.FieldByName('Tipo nota').AsString = 'C') then
        ObjRecebimento.RecTipo            := 'CR';

      if (qryWGestor.FieldByName('Datapgto').AsDateTime > 0) then
      begin
        ObjRecebimento.RecStatus          := 'BX';
        ObjRecebimento.RecAberto          := 'N';
      end
      else
      begin
        ObjRecebimento.RecStatus          := 'AB';
        ObjRecebimento.RecAberto          := 'S';
      end;

      ObjRecebimento.RecCliente         := qryWGestor.FieldByName('Codigo cliente').AsInteger;
      ObjRecebimento.RecDtEmissao       := qryWGestor.FieldByName('Data emissao').AsDateTime;
      ObjRecebimento.RecDtVencimento    := qryWGestor.FieldByName('Data vencimento').AsDateTime;
      ObjRecebimento.RecDtLancamento    := UClassGlobal.getDate;
      ObjRecebimento.RecDocumento       := qryWGestor.FieldByName('Numero documento').AsString;

//      if (qryWGestor.FieldByName('Nosso numero').AsInteger > 0) then
//        objRecebimento.RecNossoNumero     := qryWGestor.FieldByName('Nosso numero').AsInteger;

      ObjRecebimento.RecValor           := qryWGestor.FieldByName('Valor do documento').AsCurrency;
      ObjRecebimento.RecValorDesconto   := 0;
      ObjRecebimento.RecValorDescCartao := 0;
      ObjRecebimento.RecValorAcrescimo  := 0;
      ObjRecebimento.RecObservacao      := qryWGestor.FieldByName('Obs').AsString;
      ObjRecebimento.RecOrigem          := 'IMPORTACAO';
      ObjRecebimento.RecUsuario         := 1;

      if (qryWGestor.FieldByName('Origem_notinha').AsString = 'BALCAO') then
        ObjRecebimento.RecSistema       := 'N'  {Não Fiscal}
      else
      if (qryWGestor.FieldByName('Origem_notinha').AsString = 'CUPOM') then
        ObjRecebimento.RecSistema       := 'S'; {Fiscal}

      {Chamar o Incluir Recebimento}
      vIdRecebimento := UClassRecebimento.IncluirRecebimento(objRecebimento, DMBase.fdtrnsBase);

      if (qryWGestor.FieldByName('Datapgto').AsDateTime > 0) then
      begin
        {Carregar o Recebimento Item de Baixa}

        objRecebimentoItem := TRecebimentoItem.Create;
        try
          objRecebimentoItem.RitRecebimento     := vIdRecebimento;
          objRecebimentoItem.RitAcao            := 'RC';
          objRecebimentoItem.RitDtAcao          := ObjRecebimento.RecDtEmissao;
          objRecebimentoItem.RitValor           := ObjRecebimento.RecValor;
          objRecebimentoItem.RitHistorico       := ObjRecebimento.RecObservacao;
          objRecebimentoItem.RitDtLancamento    := ObjRecebimento.RecDtLancamento;
          objRecebimentoItem.RitOrigemMovimento := 'IMPORTACAO';
          objRecebimentoItem.RitOrigemNumero    := ObjRecebimento.RecIdOrigem;
          objRecebimentoItem.RitEspecieMoeda    := 'DN';
          objRecebimentoItem.RitUsuario         := ObjRecebimento.RecUsuario;
          UClassRecebimento.IncluirMovimentacaoRecebimento(objRecebimentoItem, DMBase.fdtrnsBase);
        finally
          FreeAndNil(objRecebimentoItem);
        end;
      end;
    end;

    qryWGestor.Next;
  end;
  FreeAndNil(objRecebimento);
  TGlobal.GetInstance.EmpId := 0;

  with frmImportacaoWgestor do
  begin
    lblImportando.Caption := IntToStr(qryWGestor.RecordCount);
    lblStatus.Caption := 'Status : Importação de Notinhas de Clientes Concluída.';
  end;
  MessageDlg('FIM DA IMPORTAÇÃO DE NOTINHAS DE CLIENTES',  mtInformation, [mbOK], 0);
end;

procedure FinalizarTransacoes;
begin
  DMImportacaoWGestor.qryEmpresa.Close;
end;

procedure AbrirConexaoMDB(Caminho : string);
begin
  try
    DMImportacaoWGestor.conWgestor.Params.Add('Database=' + Caminho);
    DMImportacaoWGestor.conWgestor.Connected := True;
  except
    ShowMessage('Falha ao concectao ao banco de dados Parmasoft.');
  end;
  ShowMessage('Base WGestor conectada com sucesso! - Pronto para iniciar importação.');
end;

procedure CarregarEmpresas;
begin
  DMImportacaoWGestor.qryEmpresa.Close;
  DMImportacaoWGestor.qryEmpresa.Open();

  DMImportacaoWGestor.qryEmpresaDestrino.Close;
  DMImportacaoWGestor.qryEmpresaDestrino.Open();
end;

function RetornaCodMunicipio(NomeCidade : String) : string;
var
  qryCidGestor : TFDQuery;
  cSql : string;
begin
  qryCidGestor := TFDQuery.Create(nil);
  qryCidGestor.Connection := DMImportacaoWGestor.conWgestor;
  try
    cSql := 'SELECT Cadcidade.[Cidade nfe], Cadcidade.[Cep nfe] FROM Cadcidade WHERE (((Cadcidade.[Cidade nfe])=' + Trim(QuotedStr(NomeCidade)) + '))';
    with qryCidGestor do
    begin
      Close;
      SQL.Clear;
      SQL.Add(cSql);
      Open;
      if qryCidGestor.RecordCount > 0 then
        Result := qryCidGestor.FieldByName('Cep nfe').AsString
      else
        Result := 'CIDADE NAO ENCONTRADA';
    end;
  finally
    qryCidGestor.Destroy;
  end;
end;

function RetornaMeuCodigoCidade(CodMunicipio : String) : integer;
var
  qryCidade : TFDQuery;
begin
  qryCidade := TFDQuery.Create(nil);
  qryCidade.Connection := DMBase.fdconBase;
  qryCidade.Transaction := DMBase.fdtrnsBase;
  try
    with qryCidade do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('    tb_cidade.cid_id,');
      SQL.Add('    tb_cidade.cid_codigo_municipio');
      SQL.Add('from tb_cidade');
      SQL.Add('where');
      SQL.Add('(');
      SQL.Add('      (tb_cidade.cid_codigo_municipio = :cod_municipio)');
      SQL.Add(')');
      ParamByName('cod_municipio').AsString := CodMunicipio;
      Open;
    end;
  finally
    Result := qryCidade.FieldByName('CID_ID').AsInteger; //se ele não encontrar vai retornar zero.
    qryCidade.Destroy;
  end;
end;

procedure IncluirTributacaoProduto(Empresa, IdProduto, Grupo_Tributacao: Integer; Classificacao_Tributaria, Cst_Ipi, Cst_Pis_Saida, Natureza_Pis,
                                   Cst_Pis_Entrada, Cst_Cofins_Saida, Natureza_Cofins, Cst_Cofins_Entrada, Origem_Icms, Csosn_Icms : string;
                                   Aliquota_ICMS, Aliquota_Ipi, Aliquota_Pis_Saida, Aliquota_Pis_Entrada, Aliquota_Cofins_Saida,
                                   Aliquota_Cofins_Entrada, Credito_Aliquota_Icms : Currency; pTransacao: TFDTransaction);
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
    Query.SQL.Add('                                  PRDT_GRUPO_TRIB,       ');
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
    Query.SQL.Add('                                  PRDT_TRIBUTACAO_ECF)   ');
    Query.SQL.Add('                         values (:PRDT_EMPRESA,          ');
    Query.SQL.Add('                                 :PRDT_PRODUTO,          ');
    Query.SQL.Add('                                 :PRDT_TIPO_PRODUTO,     ');
    Query.SQL.Add('                                 :PRDT_GRUPO_TRIB,       ');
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
    Query.SQL.Add('                                 :PRDT_TRIBUTACAO_ECF)   ');
    Query.ParamByName('PRDT_EMPRESA').AsInteger           := Empresa;
    Query.ParamByName('PRDT_PRODUTO').AsInteger           := IdProduto;
    Query.ParamByName('PRDT_TIPO_PRODUTO').AsString       := '00';

    if (Grupo_Tributacao > 0) then
    begin
      if (Grupo_Tributacao = 4) then
        Query.ParamByName('PRDT_GRUPO_TRIB').AsInteger := 2
      else
      if (Grupo_Tributacao = 370) then
        Query.ParamByName('PRDT_GRUPO_TRIB').AsInteger := 1
      else
        //Query.ParamByName('PRDT_GRUPO_TRIB').AsInteger := Grupo_Tributacao;
        Query.ParamByName('PRDT_GRUPO_TRIB').IsNull;
    end
    else
      Query.ParamByName('PRDT_GRUPO_TRIB').IsNull;

    //Comparando valores da Classificação Tributária
    if Classificacao_Tributaria = '0.0' then
    begin
      Query.ParamByName('PRDT_ICMS_CST').AsString         := '00';
      Query.ParamByName('PRDT_TRIBUTACAO_ECF').AsString   := 'T';
      Query.ParamByName('PRDT_ICMS_CSOSN').AsString       := '102';
    end
    else
    if Classificacao_Tributaria = '0.4' then
    begin
      Query.ParamByName('PRDT_ICMS_CST').AsString         := '40';
      Query.ParamByName('PRDT_TRIBUTACAO_ECF').AsString   := 'I';
      Query.ParamByName('PRDT_ICMS_CSOSN').AsString       := '103';
    end
    else
    if Classificacao_Tributaria = '0.6' then
    begin
      Query.ParamByName('PRDT_ICMS_CST').AsString         := '60';
      Query.ParamByName('PRDT_TRIBUTACAO_ECF').AsString   := 'F';
      Query.ParamByName('PRDT_ICMS_CSOSN').AsString       := '500';
    end;

    if (DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_CRT').AsInteger = 1) or (DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_CRT').AsInteger = 2) then
    begin
      {Tributação Padrão}
      Query.ParamByName('PRDT_ICMS_ALIQ').AsCurrency        := Aliquota_ICMS;
      Query.ParamByName('PRDT_IPI_CST').AsString            := '53';
      Query.ParamByName('PRDT_IPI_ALIQ').AsCurrency         := 0;
      Query.ParamByName('PRDT_PIS_CST_SAI').AsString        := '01';
      Query.ParamByName('PRDT_PIS_NAT').AsString            := EmptyStr;
      Query.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency     := 1.65;
      Query.ParamByName('PRDT_PIS_CST_ENT').AsString        := '01';
      Query.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency     := 1.65;
      Query.ParamByName('PRDT_CONFINS_CST_SAI').AsString    := '01';
      Query.ParamByName('PRDT_CONFINS_NAT').AsString        := EmptyStr;
      Query.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := 7.6;
      Query.ParamByName('PRDT_CONFINS_CST_ENT').AsString    := '01';
      Query.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := 7.6;
      Query.ParamByName('PRDT_ICMS_ORIGEM').AsString        := '0';
      {CSOSN: 060 - 0500 | 010 - 0201 | 000 - 0102 | 020 - 0101 | 040 - 0103 | 070 - 0201}
      Query.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency   := 0;
    end
    else
    if (DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_CRT').AsInteger = 3) then
    begin
      {Importação CadProdu}
      Query.ParamByName('PRDT_ICMS_ALIQ').AsCurrency        := Aliquota_ICMS;
      Query.ParamByName('PRDT_IPI_CST').AsString            := Cst_Ipi;
      Query.ParamByName('PRDT_IPI_ALIQ').AsCurrency         := Aliquota_Ipi;
      Query.ParamByName('PRDT_PIS_CST_SAI').AsString        := Cst_Pis_Saida;
      Query.ParamByName('PRDT_PIS_NAT').AsString            := Natureza_Pis;
      Query.ParamByName('PRDT_PIS_ALIQ_SAI').AsCurrency     := Aliquota_Pis_Saida;
      Query.ParamByName('PRDT_PIS_CST_ENT').AsString        := Cst_Pis_Entrada;
      Query.ParamByName('PRDT_PIS_ALIQ_ENT').AsCurrency     := Aliquota_Pis_Entrada;
      Query.ParamByName('PRDT_CONFINS_CST_SAI').AsString    := Cst_Cofins_Saida;
      Query.ParamByName('PRDT_CONFINS_NAT').AsString        := Natureza_Cofins;
      Query.ParamByName('PRDT_CONFINS_ALIQ_SAI').AsCurrency := Aliquota_Cofins_Saida;
      Query.ParamByName('PRDT_CONFINS_CST_ENT').AsString    := Cst_Cofins_Entrada;
      Query.ParamByName('PRDT_CONFINS_ALIQ_ENT').AsCurrency := Aliquota_Cofins_Entrada;
      Query.ParamByName('PRDT_ICMS_ORIGEM').AsString        := Origem_Icms;
      Query.ParamByName('PRDT_ICMS_CSOSN').AsString         := Csosn_Icms;
      Query.ParamByName('PRDT_ICMS_ALIQ_CRED').AsCurrency   := Credito_Aliquota_Icms;
    end;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

function ClienteImportado(IdCliente : Integer) : Integer;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  qry.Connection := DMBase.fdconBase;
  qry.Transaction := DMBase.fdtrnsBase;
  try
    with qry do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select CLI_ID from TB_CLIENTE where CLI_ID = :CLI_ID');
      ParamByName('CLI_ID').AsInteger := IdCliente;
      Open;
    end;
    result := qry.FieldByName('CLI_ID').AsInteger;
  finally
    qry.Destroy;
  end;
end;

procedure CorrigeMovimentacao(TipoEstoque : String; DataMovimentacao : TDate);
var
  qryWgestor : TFDquery;
  IDempresa : Integer;
  Estoque : Currency;
begin
  qryWgestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  IDempresa := DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger;
  Estoque := 0;

  with qryWGestor do
  begin
    Close;            //sql do produto
    SQL.Clear;
    SQL.Text := 'SELECT Cadprodu.[Codigo produto], '                      +
                'Cadprodu.[Estoque fiscal], Cadprodu.[Estoque fisico], '  +
                'Cadprodu.Controla, Cadprodu.[Estoque minimo] '           +
                'FROM Cadprodu '                                          +
                'ORDER BY Cadprodu.[Codigo produto]';
    Open();
  end;

  qryWgestor.First;

  while not qryWgestor.eof do
  begin
    if (TipoEstoque = 'R') then
      Estoque := qryWgestor.Fieldbyname('Estoque fisico').asCurrency
    else
      Estoque := qryWgestor.Fieldbyname('Estoque fiscal').asCurrency;

    AtualizarEstoque(Idempresa, qryWgestor.Fieldbyname('Codigo produto').asinteger, Estoque, TipoEstoque, DataMovimentacao);
    qryWgestor.Next;
  end;
  MessageDlg('ATUALIZAÇÃO DE ESTOQUE REALIZADA COM SUCESSO! - TOTAL DE REGISTROS ATUALIZADOS: ' + IntToStr(qryWgestor.RecordCount),
  mtInformation, [mbOK], 0);
  qryWgestor.Destroy;
end;

function AtualizarEstoque(Empresa, IdProduto : Integer; Estoque : Currency; TipoEstoque : String; DataMovimento : TDate) : Boolean;
  // Tipo Estoque: F - Estoque fiscal. R - Estoque Real.
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  qry.Connection := DMBase.fdconBase;
  qry.Transaction := DMBase.fdtrnsBase;
  try
    with qry do
    begin
      Close;
      SQL.Clear;
      if (TipoEstoque = 'R') then
      begin
        SQL.Add('update TB_PRODUTO_MOVIMENTO                        ');
        SQL.Add('set PRDM_QUANTIDADE = :NOVA_QTD                    ');
        SQL.Add('where (PRDM_EMPRESA = :PRDM_EMPRESA) and           ');
        SQL.Add('      (PRDM_PRODUTO = :PRDM_PRODUTO) and           ');
        SQL.Add('      (PRDM_DT_MOVIMENTO = :PRDM_DT_MOVIMENTO) and ');
        SQL.Add('      (PRDM_TIPO = :PRDM_TIPO) and                 ');
        SQL.Add('      (PRDM_SEQUENCIA = :PRDM_SEQUENCIA)           ');
        ParamByName('PRDM_EMPRESA').AsInteger := Empresa;
        ParamByName('PRDM_PRODUTO').AsInteger := idproduto;
        ParamByName('NOVA_QTD').AsCurrency := Estoque;
        ParamByName('PRDM_TIPO').AsString := 'ENT';
        ParamByName('PRDM_SEQUENCIA').AsInteger := 1;
        ParamByName('PRDM_DT_MOVIMENTO').AsDate := DataMovimento;
      end
      else
      if (TipoEstoque = 'F') then
      begin
        SQL.Add('update TB_PRODUTO_MOVIMENTO_NF               ');
        SQL.Add('set PMNF_QUANTIDADE = :NOVA_QTD              ');
        SQL.Add('where (PMNF_EMPRESA = :PMNF_EMPRESA) and     ');
        SQL.Add('(PMNF_PRODUTO = :PMNF_PRODUTO) and           ');
        SQL.Add('(PMNF_DT_MOVIMENTO = :PMNF_DT_MOVIMENTO) and ');
        SQL.Add('(PMNF_TIPO = :PMNF_TIPO) and                 ');
        SQL.Add('(PMNF_SEQUENCIA = :PMNF_SEQUENCIA)           ');
        ParamByName('PMNF_EMPRESA').AsInteger := Empresa;
        ParamByName('PMNF_PRODUTO').AsInteger := idproduto;
        ParamByName('NOVA_QTD').AsCurrency := Estoque;
        ParamByName('PMNF_TIPO').AsString := 'ENT';
        ParamByName('PMNF_SEQUENCIA').AsInteger := 1;
        ParamByName('PMNF_DT_MOVIMENTO').AsDate := DataMovimento;
      end;
      ExecSQL;
      DMBase.fdtrnsBase.CommitRetaining;
    end;
  finally
    qry.Destroy;
  end;
end;

Procedure AtualizaPrecoCotacao(Empresa, IdLigacao : Integer; LigPrecoVenda : Currency);
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  qry.Connection := DMBase.fdconBase;
  qry.Transaction := DMBase.fdtrnsBase;
  try
    with qry do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update TB_PROD_LIGACAO');
      SQL.Add('set PLIG_PRECO_VENDA = :PRECO_VENDA');
      SQL.Add('where (PLIG_EMPRESA = :PLIG_EMPRESA) and');
      SQL.Add('(PLIG_ID = :PLIG_ID)                       ');
      ParamByName('PLIG_EMPRESA').AsInteger := Empresa;
      ParamByName('PLIG_ID').AsInteger := IdLigacao;
      ParamByName('PRECO_VENDA').AsCurrency := LigPrecoVenda;
      ExecSQL;
      DMBase.fdtrnsBase.CommitRetaining;
    end;
  finally
    qry.Destroy;
  end;
end;

procedure AtualizaDataUltimaEntrada;
var
  qryWgestor, qryExec : TFDquery;
  IDempresa : Integer;
begin
  try
    qryWgestor := TFDQuery.Create(nil);
    qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

    qryExec := TFDQuery.Create(nil);
    qryExec.Connection := DMBase.fdconBase;
    qryExec.Transaction := DMBase.fdtrnsBase;

    IDempresa := DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger;

    with qryWGestor do
    begin
      Close;            //sql do produto
      SQL.Clear;
      SQL.Text := 'SELECT Cadprodu.[Codigo produto], Cadprodu.[Descricao produto], Cadprodu.[Codigo atacado], '                       +
                  'Cadprodu.[Descricao reduzida], Cadprodu.[Status do produto], Cadprodu.[Codigo marca], '                            +
                  'Cadprodu.[Unidade venda], Cadprodu.Clastribut, Cadprodu.[Icms venda], Cadprodu.[Preco de custo], '                 +
                  'Cadprodu.[Codigo grupo], Cadprodu.[Codigo de barra paf ecf], Cadprodu.[Codigo de barra caixa], '                   +
                  'Cadprodu.[Unidade compra], Cadprodu.Lucro, Cadprodu.Comissao, Cadprodu.[Estoque fiscal], Cadprodu.[Custo medio], ' +
                  'Cadprodu.[Preco de venda], Cadprodu.Controla, Cadprodu.[Estoque minimo], Cadprodu.[Ncm sh], '                      +
                  'Cadprodu.[Caixa_master], Cadprodu.[Fator Conversao], Cadprodu.Fator_divisao, Cadprodu.[Codigo fabricante], '       +
                  'Cadprodu.[Data ultima entrada], Cadprodu.[Tem_desconto]                                                   '        +
                  'FROM Cadprodu '                                                                                                    +
                  'ORDER BY Cadprodu.[Codigo produto]';
      Open();
    end;

    qryWgestor.First;

    while not qryWgestor.eof do
    begin
      with qryExec do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update TB_PRODUTO');
        SQL.Add('set PRD_DT_ULTIMO_LANCAMENTO = :PRD_DT_ULTIMO_LANCAMENTO');
        SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA) and');
        SQL.Add('(PRD_ID = :PRD_ID)');
        ParamByName('PRD_EMPRESA').AsInteger := IDempresa;
        ParamByName('PRD_ID').AsInteger := qryWgestor.FieldByName('Codigo produto').AsInteger;
        ParamByName('PRD_DT_ULTIMO_LANCAMENTO').AsDateTime := qryWgestor.FieldByName('Data ultima entrada').AsDateTime;
        ExecSQL;
        DMBase.fdtrnsBase.CommitRetaining;
      end;
      qryWgestor.Next;
    end;
    MessageDlg('ATUALIZAÇÃO DE UTIMA DATA DE ENTRADA REALIZADA COM SUCESSO! - TOTAL DE REGISTROS ATUALIZADOS: ' + IntToStr(qryWgestor.RecordCount),
    mtInformation, [mbOK], 0);
  finally
    DMBase.fdtrnsBase.CommitRetaining;
    qryWgestor.Destroy;
    qryExec.Destroy;
  end;
end;

procedure AtualizaQuantidadeCaixaMaster;
var
  qryWgestor, qryExec : TFDquery;
  IDempresa : Integer;
  dtsProduto : TDataSource;
begin
  try
    qryWgestor := TFDQuery.Create(nil);
    qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

    qryExec := TFDQuery.Create(nil);
    qryExec.Connection := DMBase.fdconBase;
    qryExec.Transaction := DMBase.fdtrnsBase;

    dtsProduto := TDataSource.Create(nil);
    dtsProduto.DataSet := qryWgestor;

    IDempresa := DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger;

    with qryWGestor do
    begin
      Close;
      SQL.Clear;
      SQL.Text := 'SELECT Cadprodu.[Codigo produto], Cadprodu.Fator_divisao  '        +
                  'FROM Cadprodu '                                                    +
                  'ORDER BY Cadprodu.[Codigo produto]';
      Open();
    end;

    with frmImportacaoWgestor do
    begin
      gridImportacao.DataSource := nil;
      gridImportacao.Columns.Clear;
      qryWGestor.DisableControls;
      gridImportacao.DataSource := dtsProduto;
      qryWGestor.EnableControls;
      lblImportando.Caption := 'Atualizando';
    end;

    qryWgestor.First;

    while not qryWgestor.eof do
    begin
      with qryExec do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update TB_PRODUTO');
        SQL.Add('set PRD_CAIXA_MASTER = :PRD_CAIXA_MASTER');
        SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA) and');
        SQL.Add('(PRD_ID = :PRD_ID)');
        ParamByName('PRD_EMPRESA').AsInteger := IDempresa;
        ParamByName('PRD_ID').AsInteger := qryWgestor.FieldByName('Codigo produto').AsInteger;
        ParamByName('PRD_CAIXA_MASTER').AsCurrency := qryWgestor.FieldByName('Fator_divisao').AsCurrency;
        ExecSQL;
        DMBase.fdtrnsBase.CommitRetaining;
      end;
      qryWgestor.Next;
    end;
    MessageDlg('ATUALIZAÇÃO DE QUANTIDADE DE CAIXA MASTER REALIZADA COM SUCESSO! - TOTAL DE REGISTROS ATUALIZADOS: ' + IntToStr(qryWgestor.RecordCount),
    mtInformation, [mbOK], 0);
  finally
    qryWgestor.Destroy;
    qryExec.Destroy;
  end;
end;

procedure AtualizaPrecoVenda;
var
  qryWgestor, qryExec : TFDquery;
  IDempresa : Integer;
  dtsProduto : TDataSource;
begin
  try
    qryWgestor := TFDQuery.Create(nil);
    qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

    qryExec := TFDQuery.Create(nil);
    qryExec.Connection := DMBase.fdconBase;
    qryExec.Transaction := DMBase.fdtrnsBase;

    dtsProduto := TDataSource.Create(nil);
    dtsProduto.DataSet := qryWgestor;

    IDempresa := DMImportacaoWGestor.qryEmpresaEMP_ID.AsInteger;

    with qryWGestor do
    begin
      Close;
      SQL.Clear;
      SQL.Text := 'SELECT Cadprodu.[Codigo produto], Cadprodu.[Preco de venda]  '     +
                  'FROM Cadprodu '                                                    +
                  'ORDER BY Cadprodu.[Codigo produto]';
      Open();
    end;

    with frmImportacaoWgestor do
    begin
      gridImportacao.DataSource := nil;
      gridImportacao.Columns.Clear;
      qryWGestor.DisableControls;
      gridImportacao.DataSource := dtsProduto;
      qryWGestor.EnableControls;
      lblImportando.Caption := 'Atualizando';
    end;

    qryWgestor.First;

    while not qryWgestor.eof do
    begin
      with qryExec do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update TB_PRODUTO');
        SQL.Add('set PRD_PRECO_VENDA = :PRD_PRECO_VENDA');
        SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA) and');
        SQL.Add('(PRD_ID = :PRD_ID)');
        ParamByName('PRD_EMPRESA').AsInteger := IDempresa;
        ParamByName('PRD_ID').AsInteger := qryWgestor.FieldByName('Codigo produto').AsInteger;
        ParamByName('PRD_PRECO_VENDA').AsCurrency := qryWgestor.FieldByName('Preco de venda').AsCurrency;
        ExecSQL;
        DMBase.fdtrnsBase.CommitRetaining;
      end;
      qryWgestor.Next;
    end;
    MessageDlg('ATUALIZAÇÃO DE PREÇO DE VENDA REALIZADA COM SUCESSO! - TOTAL DE REGISTROS ATUALIZADOS: ' + IntToStr(qryWgestor.RecordCount),
    mtInformation, [mbOK], 0);
  finally
    qryWgestor.Destroy;
    qryExec.Destroy;
  end;
end;

procedure AtualizaProdutoLigacao;
var
  qryWgestor, qryExec: TFDQuery;
  dtsWgestor : TdataSource;
begin
  qryExec := TFDQuery.Create(nil);
  qryExec.Connection := DMBase.fdconBase;
  qryExec.Transaction := DMBase.fdtrnsBase;

  qryWGestor := TFDQuery.Create(nil);
  qryWGestor.Connection := DMImportacaoWGestor.conWgestor;

  dtsWgestor := TDataSource.Create(nil);
  dtsWgestor.DataSet := qryWGestor;

  with qryWGestor do
  begin
    Close;
    SQL.Clear;
    SQL.Text := 'SELECT Cadprodu.[Codigo produto],            ' +
                '       Cadprodu.[Preco de venda],            ' +
                '       Cadprodu.[Codliga]                    ' +
                'FROM Cadprodu                                ' +
                'ORDER BY Cadprodu.[Codigo produto]';
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryWGestor.DisableControls;
    gridImportacao.DataSource := dtsWgestor;
    qryWGestor.EnableControls;
    lblImportando.Caption := 'Atualizando.';
  end;

  qryWGestor.First;

  while not qryWGestor.Eof do
  begin
    if (qryWGestor.FieldByName('Codliga').AsInteger > 0) then
    begin
      with qryExec do
      begin
        Close;
        SQL.Clear;
        SQL.Add('update TB_PRODUTO                          ');
        SQL.Add('set PRD_LIGACAO = :PRD_LIGACAO,            ');
        SQL.Add('    PRD_STATUS = :PRD_STATUS               ');
        SQL.Add('where (PRD_EMPRESA = :PRD_EMPRESA) and     ');
        SQL.Add('      (PRD_ID = :PRD_ID)                   ');
        ParamByName('PRD_EMPRESA').AsInteger  := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;
        ParamByName('PRD_ID').AsInteger       := qryWGestor.FieldByName('Codigo produto').AsInteger;
        ParamByName('PRD_LIGACAO').AsInteger  := qryWGestor.FieldByName('Codliga').AsInteger;
        ParamByName('PRD_STATUS').AsString    := 'L';
        ExecSQL;

        if DMBase.fdtrnsBase.Active then
          dmbase.fdtrnsBase.CommitRetaining;

        AtualizaPrecoCotacao(DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger,
                             qryWGestor.FieldByName('Codliga').AsInteger,
                             qryWGestor.FieldByName('Preco de venda').AsInteger);
      end;
    end;
    qryWGestor.Next;
  end;
  MessageDlg('ATUALIZAÇÃO DE PRODUTOS DE LIGAÇÃO REALIZADA COM SUCESSO! - TOTAL DE REGISTROS ATUALIZADOS: ' +
  IntToStr(qryWgestor.RecordCount), mtInformation, [mbOK], 0);
end;

// Atualição do movimento financeiro do sistema TekSystem desenvolvido para SRFarinha.
procedure AtualizaFinanceiroComercial(CaminhoDB : string);
var
  qryParma, qryTek: TFDQuery;
  dtsTek : TdataSource;
  conTek : TFDConnection;
  transTek : TFDTransaction;
  vIdRecebimento : Integer;
  objRecebimento : TRecebimento;
  objRecebimentoItem : TRecebimentoItem;

begin
  vIdRecebimento := 0;

  conTek := TFDConnection.Create(nil);
  with conTek.Params do
  begin
    Clear;
    Add('DriverID=FB');
    Add('Server=localhost');
    Add('Database=' + CaminhoDB);
    Add('User_Name=SYSDBA');
    Add('Password=masterkey');
  end;
  conTek.Connected := True;

  transTek := TFDTransaction.Create(nil);
  transTek.Connection := DMBase.fdconBase;
  transTek.StartTransaction;

  qryParma := TFDQuery.Create(nil);
  qryParma.Connection := DMBase.fdconBase;
  qryParma.Transaction := DMBase.fdtrnsBase;

  qryTek := TFDQuery.Create(nil);
  qryTek.Connection := conTek;

  dtsTek := TDataSource.Create(nil);
  dtsTek.DataSet := qryTek;

  with qryTek do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select                       ');
    SQL.Add('    receber.autoincreceber,');
    SQL.Add('    receber.empresareceber,');
    SQL.Add('    receber.clientereceber,');
    SQL.Add('    receber.duplicatareceber,');
    SQL.Add('    receber.dtemissaoreceber,');
    SQL.Add('    receber.dtvenctoreceber,');
    SQL.Add('    receber.dtpagtoreceber,');
    SQL.Add('    receber.dtdigitacaoreceber,');
    SQL.Add('    receber.valorreceber,');
    SQL.Add('    receber.valorpagoreceber,');
    SQL.Add('    receber.jurosreceber,');
    SQL.Add('    receber.descontoreceber,');
    SQL.Add('    receber.descontadoreceber,');
    SQL.Add('    receber.situacaoreceber,');
    SQL.Add('    receber.observacaoreceber,');
    SQL.Add('    receber.slipreceber,');
    SQL.Add('    receber.obs_boleto_receber');
    SQL.Add('from receber');
    Open();
  end;

  with frmImportacaoWgestor do
  begin
    gridImportacao.DataSource := nil;
    gridImportacao.Columns.Clear;
    qryTek.DisableControls;
    gridImportacao.DataSource := dtsTek;
    qryTek.EnableControls;
  end;
 qryTek.First;

  TGlobal.GetInstance.EmpId := DMImportacaoWGestor.qryEmpresa.FieldByName('EMP_ID').AsInteger;

  while not qryTek.Eof do
  begin
    objRecebimento := TRecebimento.Create;

    if ClienteImportado(qryTek.FieldByName('clientereceber').AsInteger) > 0 then
    begin
      if (qryTek.FieldByName('valorreceber').AsCurrency < 0) then
        ObjRecebimento.RecTipo            := 'CR'
      else
      if (qryTek.FieldByName('valorreceber').AsCurrency > 0) then
        ObjRecebimento.RecTipo            := 'DP';

      if (qryTek.FieldByName('dtpagtoreceber').AsDateTime > 0) then
      begin
        ObjRecebimento.RecStatus          := 'BX';
        ObjRecebimento.RecAberto          := 'N';
      end
      else
      begin
        ObjRecebimento.RecStatus          := 'AB';
        ObjRecebimento.RecAberto          := 'S';
      end;

      ObjRecebimento.RecCliente         := qryTek.FieldByName('clientereceber').AsInteger;
      ObjRecebimento.RecDtEmissao       := qryTek.FieldByName('dtemissaoreceber').AsDateTime;
      ObjRecebimento.RecDtVencimento    := qryTek.FieldByName('dtvenctoreceber').AsDateTime;
      ObjRecebimento.RecDtLancamento    := UClassGlobal.getDate;
      ObjRecebimento.RecDocumento       := qryTek.FieldByName('duplicatareceber').AsString;
      objRecebimento.RecNossoNumero     := qryTek.FieldByName('slipreceber').AsInteger;
      ObjRecebimento.RecValor           := qryTek.FieldByName('valorreceber').AsCurrency;
      ObjRecebimento.RecValorDesconto   := 0;
      ObjRecebimento.RecValorDescCartao := 0;
      ObjRecebimento.RecValorAcrescimo  := 0;
      ObjRecebimento.RecObservacao      := qryTek.FieldByName('observacaoreceber').AsString;
      ObjRecebimento.RecOrigem          := 'IMPORTACAO';
      ObjRecebimento.RecUsuario         := 1;

      {Chamar o Incluir Recebimento}
      vIdRecebimento := UClassRecebimento.IncluirRecebimento(objRecebimento, transTek);

      if (qryTek.FieldByName('dtpagtoreceber').AsDateTime > 0) then
      begin
        {Carregar o Recebimento Item de Baixa}

        objRecebimentoItem := TRecebimentoItem.Create;
        try
          objRecebimentoItem.RitRecebimento     := vIdRecebimento;
          objRecebimentoItem.RitAcao            := 'RC';
          objRecebimentoItem.RitDtAcao          := ObjRecebimento.RecDtEmissao;
          objRecebimentoItem.RitValor           := ObjRecebimento.RecValor;
          objRecebimentoItem.RitHistorico       := ObjRecebimento.RecObservacao;
          objRecebimentoItem.RitDtLancamento    := ObjRecebimento.RecDtLancamento;
          objRecebimentoItem.RitOrigemMovimento := 'IMPORTACAO';
          objRecebimentoItem.RitOrigemNumero    := ObjRecebimento.RecIdOrigem;
          objRecebimentoItem.RitEspecieMoeda    := 'DN';
          objRecebimentoItem.RitUsuario         := ObjRecebimento.RecUsuario;
          UClassRecebimento.IncluirMovimentacaoRecebimento(objRecebimentoItem, transTek);
        finally
          FreeAndNil(objRecebimento);
          FreeAndNil(objRecebimentoItem);

//          if (transTek.Active) then
            transTek.CommitRetaining;
        end;
      end;
    end;
    qryTek.Next;
  end;
  MessageDlg('RECEBIMENTOS ATUALIZADOS COM SUCESSO',  mtInformation, [mbOK], 0);
end;

end.
