object DMAtualizarDadosProdutos: TDMAtualizarDadosProdutos
  OldCreateOrder = False
  Height = 430
  Width = 834
  object conOrigem: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'DriverID=FB')
    LoginPrompt = False
    Left = 80
    Top = 96
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    Left = 80
    Top = 152
  end
  object fdtrnsImportacao: TFDTransaction
    Connection = conOrigem
    Left = 80
    Top = 40
  end
  object fdqryLISTA_PRODUTO_DESTINO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select'
      '    tb_prod_codigo_barras.prdc_produto,'
      
        '    replace(replace(replace(replace(tb_prod_codigo_barras.prdc_c' +
        'od_barras, '#39#39#39#39', '#39#39'), '#39'-'#39', '#39#39'), '#39'.'#39','#39#39'), '#39','#39','#39#39') as prdc_cod_bar' +
        'ras,'
      '    tb_prod_codigo_barras.prdc_principal'
      'from tb_prod_codigo_barras'
      
        '   left outer join tb_produto on (tb_prod_codigo_barras.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_p' +
        'roduto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '   and '
      
        '      ((tb_produto.prd_status <> '#39'I'#39') and (tb_produto.prd_status' +
        ' <> '#39'B'#39'))'
      '   and'
      
        '      (replace(replace(replace(replace(tb_prod_codigo_barras.prd' +
        'c_cod_barras, '#39#39#39#39', '#39#39'), '#39'-'#39', '#39#39'), '#39'.'#39','#39#39'), '#39','#39','#39#39') <> '#39#39')'
      ''
      '   )'
      'order by tb_prod_codigo_barras.prdc_cod_barras')
    Left = 285
    Top = 96
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PRODUTO_DESTINOPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_DESTINOPRDC_COD_BARRAS: TStringField
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_DESTINOPRDC_PRINCIPAL: TStringField
      FieldName = 'PRDC_PRINCIPAL'
      Origin = 'PRDC_PRINCIPAL'
      Size = 1
    end
  end
  object fdtrnsProduto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 285
    Top = 40
  end
  object fdqryLISTA_PRODUTO_ORIGEM: TFDQuery
    Connection = conOrigem
    Transaction = fdtrnsImportacao
    SQL.Strings = (
      'select'
      '    tb_produto.*,'
      '    tb_prod_codigo_barras.*,'
      
        '    replace(replace(replace(tb_prod_codigo_barras.prdc_cod_barra' +
        's,'#39'-'#39','#39#39'),'#39'.'#39','#39#39'),'#39','#39','#39#39') as prdc_cod_barras,'
      '    tb_produto_tributo.*,'
      '    tb_prod_grupo.*,'
      '    tb_prod_sub_grupo.*,'
      '    tb_prod_marca.*,'
      '    tb_prod_ligacao.*,'
      '    tb_produto_nutricional.*'
      'from tb_prod_codigo_barras'
      
        '   left outer join tb_produto on (tb_prod_codigo_barras.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_prod_codigo_barras.' +
        'prdc_empresa = tb_produto_tributo.prdt_empresa) and (tb_prod_cod' +
        'igo_barras.prdc_produto = tb_produto_tributo.prdt_produto)'
      
        '   left outer join tb_produto_nutricional on (tb_produto.prd_emp' +
        'resa = tb_produto_nutricional.prdn_empresa) and (tb_produto.prd_' +
        'id = tb_produto_nutricional.prdn_produto)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      
        '   left outer join tb_prod_sub_grupo on (tb_produto.prd_empresa ' +
        '= tb_prod_sub_grupo.psgr_empresa) and (tb_produto.prd_subgrupo =' +
        ' tb_prod_sub_grupo.psgr_id)'
      
        '   left outer join tb_prod_ligacao on (tb_produto.prd_empresa = ' +
        'tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_p' +
        'rod_ligacao.plig_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '   and '
      
        '      (replace(replace(replace(tb_prod_codigo_barras.prdc_cod_ba' +
        'rras,'#39'-'#39','#39#39'),'#39'.'#39','#39#39'),'#39','#39','#39#39') = :prdc_cod_barras)'
      '   )'
      '')
    Left = 85
    Top = 208
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_COD_BARRAS'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryLISTA_PRODUTO_ORIGEMPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SUBGRUPO: TIntegerField
      FieldName = 'PRD_SUBGRUPO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_FOTO: TStringField
      FieldName = 'PRD_FOTO'
      Size = 500
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_LIGACAO: TIntegerField
      FieldName = 'PRD_LIGACAO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PESO_LIQUIDO: TBCDField
      FieldName = 'PRD_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PESO_BRUTO: TBCDField
      FieldName = 'PRD_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CONTROLA_ESTOQUE: TStringField
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_COMISSAO_PERC: TBCDField
      FieldName = 'PRD_COMISSAO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CALCULA_COMISSAO: TStringField
      FieldName = 'PRD_CALCULA_COMISSAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_EDITADO: TStringField
      FieldName = 'PRD_EDITADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_APLICA_DESCONTO: TStringField
      FieldName = 'PRD_APLICA_DESCONTO'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_COD_BARRAS_CAIXA: TStringField
      FieldName = 'PRD_COD_BARRAS_CAIXA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_EXPORTAR: TStringField
      FieldName = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_ESTOQUE_MINIMO_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_MINIMO_NF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_DT_CADASTRO: TDateField
      FieldName = 'PRD_DT_CADASTRO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_DT_ULTIMO_LANCAMENTO: TDateField
      FieldName = 'PRD_DT_ULTIMO_LANCAMENTO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_OBSERVACAO: TBlobField
      FieldName = 'PRD_OBSERVACAO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CATALOGO: TIntegerField
      FieldName = 'PRD_CATALOGO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_METRAGEM_CUBICA: TBCDField
      FieldName = 'PRD_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_DT_INI_PROM: TDateField
      FieldName = 'PRD_DT_INI_PROM'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_DT_FIM_PROM: TDateField
      FieldName = 'PRD_DT_FIM_PROM'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_VALOR_PROM: TBCDField
      FieldName = 'PRD_VALOR_PROM'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_BALANCA_TECLA: TIntegerField
      FieldName = 'PRD_BALANCA_TECLA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_BALANCA_VALIDADE: TIntegerField
      FieldName = 'PRD_BALANCA_VALIDADE'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_BALANCA_TIPO: TIntegerField
      FieldName = 'PRD_BALANCA_TIPO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_BALANCA_CODIGO: TIntegerField
      FieldName = 'PRD_BALANCA_CODIGO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_TABLET: TBCDField
      FieldName = 'PRD_PRECO_TABLET'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_CUSTO_LIQ: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SELECIONADO: TStringField
      FieldName = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_FRACIONADO: TStringField
      FieldName = 'PRD_FRACIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_DESCRICAO: TStringField
      FieldName = 'PRD_SITE_DESCRICAO'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_ALTURA: TBCDField
      FieldName = 'PRD_SITE_ALTURA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_LARGURA: TBCDField
      FieldName = 'PRD_SITE_LARGURA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_COMPRIMENTO: TBCDField
      FieldName = 'PRD_SITE_COMPRIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_IMAGEM1: TStringField
      FieldName = 'PRD_SITE_IMAGEM1'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_IMAGEM2: TStringField
      FieldName = 'PRD_SITE_IMAGEM2'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_IMAGEM3: TStringField
      FieldName = 'PRD_SITE_IMAGEM3'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_APLICA_DESCONTO_TABLET: TStringField
      FieldName = 'PRD_APLICA_DESCONTO_TABLET'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_LOCAL_PREPARO: TIntegerField
      FieldName = 'PRD_LOCAL_PREPARO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_ESTOQUE: TBCDField
      FieldName = 'PRD_ESTOQUE'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_ESTOQUE_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_NF'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_UN_VENDA: TStringField
      FieldName = 'PRD_SITE_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_SITE_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_SITE_PRECO_VENDA: TBCDField
      FieldName = 'PRD_SITE_PRECO_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_FATOR_VOLUME: TStringField
      FieldName = 'PRD_FATOR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_VOLUME: TIntegerField
      FieldName = 'PRD_VOLUME'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CODIGO_CARDAPIO: TIntegerField
      FieldName = 'PRD_CODIGO_CARDAPIO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_LIMITE_DESCONTO: TBCDField
      FieldName = 'PRD_LIMITE_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CUSTO_PRATELEIRA: TBCDField
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CODIGO_ANP: TIntegerField
      FieldName = 'PRD_CODIGO_ANP'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PERCENTUAL_GLP: TBCDField
      FieldName = 'PRD_PERCENTUAL_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PERCENTUAL_GAS_NACIONAL: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PERCENTUAL_GAS_IMPORTADO: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_KG_ICMS: TBCDField
      FieldName = 'PRD_PRECO_KG_ICMS'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_KG_UNID_GLP: TBCDField
      FieldName = 'PRD_KG_UNID_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_DESC_PROD_ANP: TStringField
      FieldName = 'PRD_DESC_PROD_ANP'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CONGELADOR: TIntegerField
      FieldName = 'PRD_CONGELADOR'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_GELADEIRA: TIntegerField
      FieldName = 'PRD_GELADEIRA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_FORNECEDOR: TIntegerField
      FieldName = 'PRD_FORNECEDOR'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CUSTO1: TBCDField
      FieldName = 'PRD_CUSTO1'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CUSTO2: TBCDField
      FieldName = 'PRD_CUSTO2'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CUSTO3: TBCDField
      FieldName = 'PRD_CUSTO3'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PERC1: TBCDField
      FieldName = 'PRD_PERC1'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PERC2: TBCDField
      FieldName = 'PRD_PERC2'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_STATUS_CIRCULACAO: TStringField
      FieldName = 'PRD_STATUS_CIRCULACAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_ESPECIAL: TStringField
      FieldName = 'PRD_ESPECIAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_VENDA_ATACADO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_VENDA_VAREJO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_VENDA_SHOPPING: TBCDField
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_MEDICAMENTO: TStringField
      FieldName = 'PRD_MEDICAMENTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'PRD_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_CODIGO_ANVISA: TStringField
      FieldName = 'PRD_CODIGO_ANVISA'
      Size = 15
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_RET: TStringField
      FieldName = 'PRD_RET'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_RET_BASE_CFINAL_FORA: TBCDField
      FieldName = 'PRD_RET_BASE_CFINAL_FORA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_RET_BASE_REVENDA_FORA: TBCDField
      FieldName = 'PRD_RET_BASE_REVENDA_FORA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_RET_BASE_CFINAL_DENTRO: TBCDField
      FieldName = 'PRD_RET_BASE_CFINAL_DENTRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_RET_BASE_REVENDA_DENTRO: TBCDField
      FieldName = 'PRD_RET_BASE_REVENDA_DENTRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRD_REPRESENTADA: TIntegerField
      FieldName = 'PRD_REPRESENTADA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Required = True
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Required = True
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_COD_BARRAS: TStringField
      FieldName = 'PRDC_COD_BARRAS'
      Required = True
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_SEQUENCIA: TIntegerField
      FieldName = 'PRDC_SEQUENCIA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_PRINCIPAL: TStringField
      FieldName = 'PRDC_PRINCIPAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_CONVERSAO: TStringField
      FieldName = 'PRDC_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_VALIDO: TStringField
      FieldName = 'PRDC_VALIDO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDC_COD_BARRAS_1: TStringField
      FieldName = 'PRDC_COD_BARRAS_1'
      Required = True
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_EMPRESA: TIntegerField
      FieldName = 'PRDT_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PRODUTO: TIntegerField
      FieldName = 'PRDT_PRODUTO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_TIPO_PRODUTO: TStringField
      FieldName = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_CST: TStringField
      FieldName = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_ALIQ: TBCDField
      FieldName = 'PRDT_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_CST_SAI: TStringField
      FieldName = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_NAT: TStringField
      FieldName = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_CST_ENT: TStringField
      FieldName = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_CST_SAI: TStringField
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_NAT: TStringField
      FieldName = 'PRDT_CONFINS_NAT'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_CST_ENT: TStringField
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ORIGEM: TStringField
      FieldName = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_CSOSN: TStringField
      FieldName = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ALIQ_CRED: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_MVA: TBCDField
      FieldName = 'PRDT_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_TRIBUTACAO_ECF: TStringField
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_MOD_BC: TStringField
      FieldName = 'PRDT_ICMS_MOD_BC'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_ST_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_GRUPO_TRIB: TIntegerField
      FieldName = 'PRDT_GRUPO_TRIB'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CEST: TStringField
      FieldName = 'PRDT_CEST'
      Size = 7
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CEST_NCM: TStringField
      FieldName = 'PRDT_CEST_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CALCULA_FCI: TStringField
      FieldName = 'PRDT_CALCULA_FCI'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CODIGO_FCI: TStringField
      FieldName = 'PRDT_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'PRDT_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ULTIMO_FCI: TIntegerField
      FieldName = 'PRDT_ULTIMO_FCI'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_DT_FCI: TSQLTimeStampField
      FieldName = 'PRDT_DT_FCI'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_BC_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ST_BC_RET: TBCDField
      FieldName = 'PRDT_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_ICMS_VALOR_RET: TBCDField
      FieldName = 'PRDT_ICMS_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_FCP_ST_ALIQ_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_MOT_DESON: TIntegerField
      FieldName = 'PRDT_MOT_DESON'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_COD_BENEF: TStringField
      FieldName = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_DIF_ALIQ: TBCDField
      FieldName = 'PRDT_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_CST_ENT: TStringField
      FieldName = 'PRDT_IPI_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_IPI_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_IPI_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDT_IRRF_ALIQ: TBCDField
      FieldName = 'PRDT_IRRF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_ORIGEMPGRU_EMPRESA: TIntegerField
      FieldName = 'PGRU_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPGRU_ID: TIntegerField
      FieldName = 'PGRU_ID'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ORIGEMPGRU_FOTO: TStringField
      FieldName = 'PGRU_FOTO'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_ORIGEMPGRU_MOSTRAR: TStringField
      FieldName = 'PGRU_MOSTRAR'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPGRU_ORDEM: TIntegerField
      FieldName = 'PGRU_ORDEM'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPGRU_EXPORTAR: TStringField
      FieldName = 'PGRU_EXPORTAR'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPGRU_EXPORTAR_PEDIDO: TStringField
      FieldName = 'PGRU_EXPORTAR_PEDIDO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPSGR_EMPRESA: TIntegerField
      FieldName = 'PSGR_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPSGR_ID: TIntegerField
      FieldName = 'PSGR_ID'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPSGR_DESCRICAO: TStringField
      FieldName = 'PSGR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ORIGEMPSGR_GRUPO: TIntegerField
      FieldName = 'PSGR_GRUPO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPMAR_EMPRESA: TIntegerField
      FieldName = 'PMAR_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPMAR_ID: TIntegerField
      FieldName = 'PMAR_ID'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ORIGEMPMAR_APLICA_AJUSTE: TStringField
      FieldName = 'PMAR_APLICA_AJUSTE'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_ORIGEMPLIG_EMPRESA: TIntegerField
      FieldName = 'PLIG_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPLIG_ID: TIntegerField
      FieldName = 'PLIG_ID'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPLIG_DESCRICAO: TStringField
      FieldName = 'PLIG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ORIGEMPLIG_PRECO_VENDA: TBCDField
      FieldName = 'PLIG_PRECO_VENDA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPLIG_DT_INI_PROM: TDateField
      FieldName = 'PLIG_DT_INI_PROM'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPLIG_DT_FIM_PROM: TDateField
      FieldName = 'PLIG_DT_FIM_PROM'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPLIG_VALOR_PROM: TBCDField
      FieldName = 'PLIG_VALOR_PROM'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPLIG_PRECO_CUSTO: TBCDField
      FieldName = 'PLIG_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_EMPRESA: TIntegerField
      FieldName = 'PRDN_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_PRODUTO: TIntegerField
      FieldName = 'PRDN_PRODUTO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_PORCAO_QTDE: TIntegerField
      FieldName = 'PRDN_PORCAO_QTDE'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_PORCAO_UN: TIntegerField
      FieldName = 'PRDN_PORCAO_UN'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_PART_INT: TIntegerField
      FieldName = 'PRDN_PART_INT'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_PART_DECIMAL: TIntegerField
      FieldName = 'PRDN_PART_DECIMAL'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_MED_CASERIA: TIntegerField
      FieldName = 'PRDN_MED_CASERIA'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_VALOR_ENERGETICO: TIntegerField
      FieldName = 'PRDN_VALOR_ENERGETICO'
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_CARBOIDRATO: TBCDField
      FieldName = 'PRDN_CARBOIDRATO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_PROTEINA: TBCDField
      FieldName = 'PRDN_PROTEINA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_GORDURA_TOTAL: TBCDField
      FieldName = 'PRDN_GORDURA_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_GORDURA_SATURADA: TBCDField
      FieldName = 'PRDN_GORDURA_SATURADA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_GORDURA_TRANS: TBCDField
      FieldName = 'PRDN_GORDURA_TRANS'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_FIBRA: TBCDField
      FieldName = 'PRDN_FIBRA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_SODIO: TBCDField
      FieldName = 'PRDN_SODIO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_DESCRICAO: TStringField
      FieldName = 'PRDN_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_ORIGEMPRDN_INFORMACAO_EXTRA: TStringField
      FieldName = 'PRDN_INFORMACAO_EXTRA'
      Size = 2500
    end
  end
  object fdqryLISTA_PRODUTO_INCLUIR: TFDQuery
    Connection = conOrigem
    Transaction = fdtrnsImportacao
    SQL.Strings = (
      'select'
      '    tb_produto.*,'
      '    tb_prod_codigo_barras.*,'
      
        '    replace(replace(replace(tb_prod_codigo_barras.prdc_cod_barra' +
        's,'#39'-'#39','#39#39'),'#39'.'#39','#39#39'),'#39','#39','#39#39') as prdc_cod_barras,'
      '    tb_produto_tributo.*,'
      '    tb_prod_grupo.*,'
      '    tb_prod_sub_grupo.*,'
      '    tb_prod_marca.*,'
      '    tb_prod_ligacao.*,'
      '    tb_produto_nutricional.*'
      'from tb_prod_codigo_barras'
      
        '   left outer join tb_produto on (tb_prod_codigo_barras.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_prod_codigo_barras.' +
        'prdc_empresa = tb_produto_tributo.prdt_empresa) and (tb_prod_cod' +
        'igo_barras.prdc_produto = tb_produto_tributo.prdt_produto)'
      
        '   left outer join tb_produto_nutricional on (tb_produto.prd_emp' +
        'resa = tb_produto_nutricional.prdn_empresa) and (tb_produto.prd_' +
        'id = tb_produto_nutricional.prdn_produto)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      
        '   left outer join tb_prod_sub_grupo on (tb_produto.prd_empresa ' +
        '= tb_prod_sub_grupo.psgr_empresa) and (tb_produto.prd_subgrupo =' +
        ' tb_prod_sub_grupo.psgr_id)'
      
        '   left outer join tb_prod_ligacao on (tb_produto.prd_empresa = ' +
        'tb_prod_ligacao.plig_empresa) and (tb_produto.prd_ligacao = tb_p' +
        'rod_ligacao.plig_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '    and'
      '      (tb_prod_codigo_barras.prdc_principal = '#39'S'#39')'
      '   )'
      '')
    Left = 86
    Top = 257
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PRODUTO_INCLUIRPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_STATUS: TStringField
      FieldName = 'PRD_STATUS'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_COD_BARRAS: TStringField
      FieldName = 'PRD_COD_BARRAS'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SUBGRUPO: TIntegerField
      FieldName = 'PRD_SUBGRUPO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_MARCA: TIntegerField
      FieldName = 'PRD_MARCA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_UN_COMPRA: TStringField
      FieldName = 'PRD_UN_COMPRA'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_CUSTO: TBCDField
      FieldName = 'PRD_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_LUCRO: TBCDField
      FieldName = 'PRD_LUCRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_FOTO: TStringField
      FieldName = 'PRD_FOTO'
      Size = 500
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_LIGACAO: TIntegerField
      FieldName = 'PRD_LIGACAO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PESO_LIQUIDO: TBCDField
      FieldName = 'PRD_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PESO_BRUTO: TBCDField
      FieldName = 'PRD_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CONTROLA_ESTOQUE: TStringField
      FieldName = 'PRD_CONTROLA_ESTOQUE'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_ESTOQUE_MINIMO: TIntegerField
      FieldName = 'PRD_ESTOQUE_MINIMO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_COMISSAO_PERC: TBCDField
      FieldName = 'PRD_COMISSAO_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CALCULA_COMISSAO: TStringField
      FieldName = 'PRD_CALCULA_COMISSAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_EDITADO: TStringField
      FieldName = 'PRD_EDITADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_APLICA_DESCONTO: TStringField
      FieldName = 'PRD_APLICA_DESCONTO'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_COD_FILIAL: TStringField
      FieldName = 'PRD_COD_FILIAL'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_COD_BARRAS_CAIXA: TStringField
      FieldName = 'PRD_COD_BARRAS_CAIXA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_COD_ATACADO: TStringField
      FieldName = 'PRD_COD_ATACADO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_CUSTO_ARMOL: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_ARMOL'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CAIXA_MASTER: TBCDField
      FieldName = 'PRD_CAIXA_MASTER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_EXPORTAR: TStringField
      FieldName = 'PRD_EXPORTAR'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_QTDE_ARMOL: TBCDField
      FieldName = 'PRD_QTDE_ARMOL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_ESTOQUE_MINIMO_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_MINIMO_NF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_DT_CADASTRO: TDateField
      FieldName = 'PRD_DT_CADASTRO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_REFERENCIA: TStringField
      FieldName = 'PRD_REFERENCIA'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_DT_ULTIMO_LANCAMENTO: TDateField
      FieldName = 'PRD_DT_ULTIMO_LANCAMENTO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_OBSERVACAO: TBlobField
      FieldName = 'PRD_OBSERVACAO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CATALOGO: TIntegerField
      FieldName = 'PRD_CATALOGO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_METRAGEM_CUBICA: TBCDField
      FieldName = 'PRD_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_DT_INI_PROM: TDateField
      FieldName = 'PRD_DT_INI_PROM'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_DT_FIM_PROM: TDateField
      FieldName = 'PRD_DT_FIM_PROM'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_VALOR_PROM: TBCDField
      FieldName = 'PRD_VALOR_PROM'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_BALANCA_TECLA: TIntegerField
      FieldName = 'PRD_BALANCA_TECLA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_BALANCA_VALIDADE: TIntegerField
      FieldName = 'PRD_BALANCA_VALIDADE'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_BALANCA_TIPO: TIntegerField
      FieldName = 'PRD_BALANCA_TIPO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_BALANCA_CODIGO: TIntegerField
      FieldName = 'PRD_BALANCA_CODIGO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_TABLET: TBCDField
      FieldName = 'PRD_PRECO_TABLET'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_CUSTO_LIQ: TBCDField
      FieldName = 'PRD_PRECO_CUSTO_LIQ'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SELECIONADO: TStringField
      FieldName = 'PRD_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_FRACIONADO: TStringField
      FieldName = 'PRD_FRACIONADO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_DESCRICAO: TStringField
      FieldName = 'PRD_SITE_DESCRICAO'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_ALTURA: TBCDField
      FieldName = 'PRD_SITE_ALTURA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_LARGURA: TBCDField
      FieldName = 'PRD_SITE_LARGURA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_COMPRIMENTO: TBCDField
      FieldName = 'PRD_SITE_COMPRIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_IMAGEM1: TStringField
      FieldName = 'PRD_SITE_IMAGEM1'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_IMAGEM2: TStringField
      FieldName = 'PRD_SITE_IMAGEM2'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_IMAGEM3: TStringField
      FieldName = 'PRD_SITE_IMAGEM3'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_APLICA_DESCONTO_TABLET: TStringField
      FieldName = 'PRD_APLICA_DESCONTO_TABLET'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_LOCAL_PREPARO: TIntegerField
      FieldName = 'PRD_LOCAL_PREPARO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_ESTOQUE: TBCDField
      FieldName = 'PRD_ESTOQUE'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_ESTOQUE_NF: TBCDField
      FieldName = 'PRD_ESTOQUE_NF'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_UN_VENDA: TStringField
      FieldName = 'PRD_SITE_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_QTDE_CAIXA: TBCDField
      FieldName = 'PRD_SITE_QTDE_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_SITE_PRECO_VENDA: TBCDField
      FieldName = 'PRD_SITE_PRECO_VENDA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_FATOR_VOLUME: TStringField
      FieldName = 'PRD_FATOR_VOLUME'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_VOLUME: TIntegerField
      FieldName = 'PRD_VOLUME'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CODIGO_CARDAPIO: TIntegerField
      FieldName = 'PRD_CODIGO_CARDAPIO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_LIMITE_DESCONTO: TBCDField
      FieldName = 'PRD_LIMITE_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CUSTO_PRATELEIRA: TBCDField
      FieldName = 'PRD_CUSTO_PRATELEIRA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CODIGO_ANP: TIntegerField
      FieldName = 'PRD_CODIGO_ANP'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PERCENTUAL_GLP: TBCDField
      FieldName = 'PRD_PERCENTUAL_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PERCENTUAL_GAS_NACIONAL: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_NACIONAL'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PERCENTUAL_GAS_IMPORTADO: TBCDField
      FieldName = 'PRD_PERCENTUAL_GAS_IMPORTADO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_KG_ICMS: TBCDField
      FieldName = 'PRD_PRECO_KG_ICMS'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_KG_UNID_GLP: TBCDField
      FieldName = 'PRD_KG_UNID_GLP'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_DESC_PROD_ANP: TStringField
      FieldName = 'PRD_DESC_PROD_ANP'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CONGELADOR: TIntegerField
      FieldName = 'PRD_CONGELADOR'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_GELADEIRA: TIntegerField
      FieldName = 'PRD_GELADEIRA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_FORNECEDOR: TIntegerField
      FieldName = 'PRD_FORNECEDOR'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CUSTO1: TBCDField
      FieldName = 'PRD_CUSTO1'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CUSTO2: TBCDField
      FieldName = 'PRD_CUSTO2'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CUSTO3: TBCDField
      FieldName = 'PRD_CUSTO3'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PERC1: TBCDField
      FieldName = 'PRD_PERC1'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PERC2: TBCDField
      FieldName = 'PRD_PERC2'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_STATUS_CIRCULACAO: TStringField
      FieldName = 'PRD_STATUS_CIRCULACAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_ESPECIAL: TStringField
      FieldName = 'PRD_ESPECIAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_VENDA_ATACADO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_ATACADO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_VENDA_VAREJO: TBCDField
      FieldName = 'PRD_PRECO_VENDA_VAREJO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_VENDA_SHOPPING: TBCDField
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_MEDICAMENTO: TStringField
      FieldName = 'PRD_MEDICAMENTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'PRD_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_CODIGO_ANVISA: TStringField
      FieldName = 'PRD_CODIGO_ANVISA'
      Size = 15
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_RET: TStringField
      FieldName = 'PRD_RET'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_RET_BASE_CFINAL_FORA: TBCDField
      FieldName = 'PRD_RET_BASE_CFINAL_FORA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_RET_BASE_REVENDA_FORA: TBCDField
      FieldName = 'PRD_RET_BASE_REVENDA_FORA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_RET_BASE_CFINAL_DENTRO: TBCDField
      FieldName = 'PRD_RET_BASE_CFINAL_DENTRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_RET_BASE_REVENDA_DENTRO: TBCDField
      FieldName = 'PRD_RET_BASE_REVENDA_DENTRO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRD_REPRESENTADA: TIntegerField
      FieldName = 'PRD_REPRESENTADA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_EMPRESA: TIntegerField
      FieldName = 'PRDC_EMPRESA'
      Required = True
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Required = True
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS: TStringField
      FieldName = 'PRDC_COD_BARRAS'
      Required = True
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_SEQUENCIA: TIntegerField
      FieldName = 'PRDC_SEQUENCIA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_PRINCIPAL: TStringField
      FieldName = 'PRDC_PRINCIPAL'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_CONVERSAO: TStringField
      FieldName = 'PRDC_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_VALIDO: TStringField
      FieldName = 'PRDC_VALIDO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDC_COD_BARRAS_1: TStringField
      FieldName = 'PRDC_COD_BARRAS_1'
      Required = True
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_EMPRESA: TIntegerField
      FieldName = 'PRDT_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PRODUTO: TIntegerField
      FieldName = 'PRDT_PRODUTO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_TIPO_PRODUTO: TStringField
      FieldName = 'PRDT_TIPO_PRODUTO'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CST: TStringField
      FieldName = 'PRDT_ICMS_CST'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_CST: TStringField
      FieldName = 'PRDT_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_ALIQ: TBCDField
      FieldName = 'PRDT_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_SAI: TStringField
      FieldName = 'PRDT_PIS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_NAT: TStringField
      FieldName = 'PRDT_PIS_NAT'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_CST_ENT: TStringField
      FieldName = 'PRDT_PIS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_PIS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_PIS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_SAI: TStringField
      FieldName = 'PRDT_CONFINS_CST_SAI'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_NAT: TStringField
      FieldName = 'PRDT_CONFINS_NAT'
      Size = 3
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_SAI: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_SAI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_CST_ENT: TStringField
      FieldName = 'PRDT_CONFINS_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONFINS_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_CONFINS_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ORIGEM: TStringField
      FieldName = 'PRDT_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_CSOSN: TStringField
      FieldName = 'PRDT_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ALIQ_CRED: TBCDField
      FieldName = 'PRDT_ICMS_ALIQ_CRED'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MVA: TBCDField
      FieldName = 'PRDT_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_TRIBUTACAO_ECF: TStringField
      FieldName = 'PRDT_TRIBUTACAO_ECF'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_MOD_BC: TStringField
      FieldName = 'PRDT_ICMS_MOD_BC'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'PRDT_ICMS_ST_MOD_BC'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_ALIQ: TBCDField
      FieldName = 'PRDT_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_ST_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_ST_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_RED_BC: TBCDField
      FieldName = 'PRDT_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_GRUPO_TRIB: TIntegerField
      FieldName = 'PRDT_GRUPO_TRIB'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST: TStringField
      FieldName = 'PRDT_CEST'
      Size = 7
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CEST_NCM: TStringField
      FieldName = 'PRDT_CEST_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CALCULA_FCI: TStringField
      FieldName = 'PRDT_CALCULA_FCI'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CODIGO_FCI: TStringField
      FieldName = 'PRDT_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'PRDT_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ULTIMO_FCI: TIntegerField
      FieldName = 'PRDT_ULTIMO_FCI'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_DT_FCI: TSQLTimeStampField
      FieldName = 'PRDT_DT_FCI'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_BC_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_BC_RET: TBCDField
      FieldName = 'PRDT_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ST_VALOR_RET: TBCDField
      FieldName = 'PRDT_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_ICMS_VALOR_RET: TBCDField
      FieldName = 'PRDT_ICMS_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_FCP_ST_ALIQ_RET: TBCDField
      FieldName = 'PRDT_FCP_ST_ALIQ_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_MOT_DESON: TIntegerField
      FieldName = 'PRDT_MOT_DESON'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_COD_BENEF: TStringField
      FieldName = 'PRDT_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_DIF_ALIQ: TBCDField
      FieldName = 'PRDT_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_CST_ENT: TStringField
      FieldName = 'PRDT_IPI_CST_ENT'
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_IPI_ALIQ_ENT: TBCDField
      FieldName = 'PRDT_IPI_ALIQ_ENT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDT_IRRF_ALIQ: TBCDField
      FieldName = 'PRDT_IRRF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRODUTO_INCLUIRPGRU_EMPRESA: TIntegerField
      FieldName = 'PGRU_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPGRU_ID: TIntegerField
      FieldName = 'PGRU_ID'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_INCLUIRPGRU_FOTO: TStringField
      FieldName = 'PGRU_FOTO'
      Size = 255
    end
    object fdqryLISTA_PRODUTO_INCLUIRPGRU_MOSTRAR: TStringField
      FieldName = 'PGRU_MOSTRAR'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPGRU_ORDEM: TIntegerField
      FieldName = 'PGRU_ORDEM'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPGRU_EXPORTAR: TStringField
      FieldName = 'PGRU_EXPORTAR'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPGRU_EXPORTAR_PEDIDO: TStringField
      FieldName = 'PGRU_EXPORTAR_PEDIDO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPSGR_EMPRESA: TIntegerField
      FieldName = 'PSGR_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPSGR_ID: TIntegerField
      FieldName = 'PSGR_ID'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPSGR_DESCRICAO: TStringField
      FieldName = 'PSGR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_INCLUIRPSGR_GRUPO: TIntegerField
      FieldName = 'PSGR_GRUPO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPMAR_EMPRESA: TIntegerField
      FieldName = 'PMAR_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPMAR_ID: TIntegerField
      FieldName = 'PMAR_ID'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPMAR_DESCRICAO: TStringField
      FieldName = 'PMAR_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_INCLUIRPMAR_APLICA_AJUSTE: TStringField
      FieldName = 'PMAR_APLICA_AJUSTE'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_INCLUIRPLIG_EMPRESA: TIntegerField
      FieldName = 'PLIG_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPLIG_ID: TIntegerField
      FieldName = 'PLIG_ID'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPLIG_DESCRICAO: TStringField
      FieldName = 'PLIG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_INCLUIRPLIG_PRECO_VENDA: TBCDField
      FieldName = 'PLIG_PRECO_VENDA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPLIG_DT_INI_PROM: TDateField
      FieldName = 'PLIG_DT_INI_PROM'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPLIG_DT_FIM_PROM: TDateField
      FieldName = 'PLIG_DT_FIM_PROM'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPLIG_VALOR_PROM: TBCDField
      FieldName = 'PLIG_VALOR_PROM'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPLIG_PRECO_CUSTO: TBCDField
      FieldName = 'PLIG_PRECO_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_EMPRESA: TIntegerField
      FieldName = 'PRDN_EMPRESA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_PRODUTO: TIntegerField
      FieldName = 'PRDN_PRODUTO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_PORCAO_QTDE: TIntegerField
      FieldName = 'PRDN_PORCAO_QTDE'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_PORCAO_UN: TIntegerField
      FieldName = 'PRDN_PORCAO_UN'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_PART_INT: TIntegerField
      FieldName = 'PRDN_PART_INT'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_PART_DECIMAL: TIntegerField
      FieldName = 'PRDN_PART_DECIMAL'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_MED_CASERIA: TIntegerField
      FieldName = 'PRDN_MED_CASERIA'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_VALOR_ENERGETICO: TIntegerField
      FieldName = 'PRDN_VALOR_ENERGETICO'
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_CARBOIDRATO: TBCDField
      FieldName = 'PRDN_CARBOIDRATO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_PROTEINA: TBCDField
      FieldName = 'PRDN_PROTEINA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_GORDURA_TOTAL: TBCDField
      FieldName = 'PRDN_GORDURA_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_GORDURA_SATURADA: TBCDField
      FieldName = 'PRDN_GORDURA_SATURADA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_GORDURA_TRANS: TBCDField
      FieldName = 'PRDN_GORDURA_TRANS'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_FIBRA: TBCDField
      FieldName = 'PRDN_FIBRA'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_SODIO: TBCDField
      FieldName = 'PRDN_SODIO'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_DESCRICAO: TStringField
      FieldName = 'PRDN_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_INCLUIRPRDN_INFORMACAO_EXTRA: TStringField
      FieldName = 'PRDN_INFORMACAO_EXTRA'
      Size = 2500
    end
  end
  object fdqryLISTA_DESTINO_INCLUIR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsProduto
    SQL.Strings = (
      'select'
      '    tb_prod_codigo_barras.prdc_produto,'
      
        '    replace(replace(replace(replace(tb_prod_codigo_barras.prdc_c' +
        'od_barras, '#39#39#39#39', '#39#39'), '#39'-'#39', '#39#39'), '#39'.'#39','#39#39'), '#39','#39','#39#39') as prdc_cod_bar' +
        'ras,'
      '    tb_prod_codigo_barras.prdc_principal'
      'from tb_prod_codigo_barras'
      
        '   left outer join tb_produto on (tb_prod_codigo_barras.prdc_emp' +
        'resa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_p' +
        'roduto = tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_prod_codigo_barras.' +
        'prdc_empresa = tb_produto_tributo.prdt_empresa) and (tb_prod_cod' +
        'igo_barras.prdc_produto = tb_produto_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_prod_codigo_barras.prdc_empresa = :prdc_empresa)'
      '   and '
      
        '      (replace(replace(replace(tb_prod_codigo_barras.prdc_cod_ba' +
        'rras,'#39'-'#39','#39#39'),'#39'.'#39','#39#39'),'#39','#39','#39#39') = :prdc_cod_barras)'
      '   )'
      '')
    Left = 285
    Top = 160
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDC_COD_BARRAS'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryLISTA_DESTINO_INCLUIRPRDC_PRODUTO: TIntegerField
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DESTINO_INCLUIRPRDC_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_COD_BARRAS'
      Origin = 'PRDC_COD_BARRAS'
      ProviderFlags = [pfInKey]
      ReadOnly = True
    end
    object fdqryLISTA_DESTINO_INCLUIRPRDC_PRINCIPAL: TStringField
      FieldName = 'PRDC_PRINCIPAL'
      Origin = 'PRDC_PRINCIPAL'
      Size = 1
    end
  end
end
