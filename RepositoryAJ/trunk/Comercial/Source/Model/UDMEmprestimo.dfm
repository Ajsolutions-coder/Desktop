object DMEmprestimo: TDMEmprestimo
  OldCreateOrder = False
  Height = 428
  Width = 728
  object fdtrnsEmprestimo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 24
  end
  object fdqryLISTA_EMPRESTIMO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmprestimo
    SQL.Strings = (
      'select '
      '    tb_emprestimo.emp_empresa,'
      '    tb_emprestimo.emp_id,'
      '    tb_emprestimo.emp_data,'
      '    tb_emprestimo.emp_cliente,'
      '    tb_emprestimo.emp_dt_retorno,'
      '    tb_emprestimo.emp_observacao,'
      '    tb_emprestimo.emp_status,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone'
      'from tb_emprestimo'
      
        '   left outer join tb_cliente on (tb_emprestimo.emp_id = tb_clie' +
        'nte.cli_empresa) and (tb_emprestimo.emp_cliente = tb_cliente.cli' +
        '_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_emprestimo.emp_empresa = emp_empresa)'
      '   )'
      'order by tb_emprestimo.emp_id desc')
    Left = 80
    Top = 112
    object fdqryLISTA_EMPRESTIMOEMP_EMPRESA: TIntegerField
      FieldName = 'EMP_EMPRESA'
      Origin = 'EMP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EMPRESTIMOEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EMPRESTIMOEMP_DATA: TSQLTimeStampField
      FieldName = 'EMP_DATA'
      Origin = 'EMP_DATA'
    end
    object fdqryLISTA_EMPRESTIMOEMP_CLIENTE: TIntegerField
      FieldName = 'EMP_CLIENTE'
      Origin = 'EMP_CLIENTE'
    end
    object fdqryLISTA_EMPRESTIMOEMP_DT_RETORNO: TSQLTimeStampField
      FieldName = 'EMP_DT_RETORNO'
      Origin = 'EMP_DT_RETORNO'
    end
    object fdqryLISTA_EMPRESTIMOEMP_OBSERVACAO: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 1000
    end
    object fdqryLISTA_EMPRESTIMOEMP_STATUS: TStringField
      FieldName = 'EMP_STATUS'
      Origin = 'EMP_STATUS'
      Size = 1
    end
    object fdqryLISTA_EMPRESTIMOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_EMPRESTIMOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_EMPRESTIMOCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryLISTA_EMPRESTIMOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_EMPRESTIMOCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_EMPRESTIMOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_EMPRESTIMOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_EMPRESTIMOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_EMPRESTIMOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_EMPRESTIMOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_EMPRESTIMOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryTB_EMPRESTIMO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmprestimo
    SQL.Strings = (
      'select '
      '    tb_emprestimo.emp_empresa,'
      '    tb_emprestimo.emp_id,'
      '    tb_emprestimo.emp_data,'
      '    tb_emprestimo.emp_cliente,'
      '    tb_emprestimo.emp_dt_retorno,'
      '    tb_emprestimo.emp_observacao,'
      '    tb_emprestimo.emp_status,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone'
      'from tb_emprestimo'
      
        '   left outer join tb_cliente on (tb_emprestimo.emp_id = tb_clie' +
        'nte.cli_empresa) and (tb_emprestimo.emp_cliente = tb_cliente.cli' +
        '_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_emprestimo.emp_empresa = emp_empresa)'
      '   and '
      '      (tb_emprestimo.emp_id = emp_id)'
      '   )'
      'order by tb_emprestimo.emp_id desc')
    Left = 224
    Top = 112
    object fdqryTB_EMPRESTIMOEMP_EMPRESA: TIntegerField
      FieldName = 'EMP_EMPRESA'
      Origin = 'EMP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EMPRESTIMOEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EMPRESTIMOEMP_DATA: TSQLTimeStampField
      FieldName = 'EMP_DATA'
      Origin = 'EMP_DATA'
    end
    object fdqryTB_EMPRESTIMOEMP_CLIENTE: TIntegerField
      FieldName = 'EMP_CLIENTE'
      Origin = 'EMP_CLIENTE'
    end
    object fdqryTB_EMPRESTIMOEMP_DT_RETORNO: TSQLTimeStampField
      FieldName = 'EMP_DT_RETORNO'
      Origin = 'EMP_DT_RETORNO'
    end
    object fdqryTB_EMPRESTIMOEMP_OBSERVACAO: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 1000
    end
    object fdqryTB_EMPRESTIMOEMP_STATUS: TStringField
      FieldName = 'EMP_STATUS'
      Origin = 'EMP_STATUS'
      Size = 1
    end
    object fdqryTB_EMPRESTIMOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_EMPRESTIMOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryTB_EMPRESTIMOCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryTB_EMPRESTIMOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_EMPRESTIMOCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_EMPRESTIMOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_EMPRESTIMOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_EMPRESTIMOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_EMPRESTIMOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryTB_EMPRESTIMOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_EMPRESTIMOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_EMPRESTIMO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_EMPRESTIMO
    Left = 80
    Top = 172
  end
  object dsTB_EMPRESTIMO: TDataSource
    DataSet = fdqryTB_EMPRESTIMO
    Left = 224
    Top = 176
  end
  object fdqryPESQUISA_EMPRESTIMO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmprestimo
    SQL.Strings = (
      'select '
      '    tb_emprestimo.emp_empresa,'
      '    tb_emprestimo.emp_id,'
      '    tb_emprestimo.emp_data,'
      '    tb_emprestimo.emp_cliente,'
      '    tb_emprestimo.emp_dt_retorno,'
      '    tb_emprestimo.emp_observacao,'
      '    tb_emprestimo.emp_status,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone'
      'from tb_emprestimo'
      
        '   left outer join tb_cliente on (tb_emprestimo.emp_id = tb_clie' +
        'nte.cli_empresa) and (tb_emprestimo.emp_cliente = tb_cliente.cli' +
        '_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_emprestimo.emp_empresa = emp_empresa)'
      '   )'
      'order by tb_emprestimo.emp_id desc')
    Left = 381
    Top = 112
    object fdqryPESQUISA_EMPRESTIMOEMP_EMPRESA: TIntegerField
      FieldName = 'EMP_EMPRESA'
      Origin = 'EMP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_EMPRESTIMOEMP_ID: TIntegerField
      FieldName = 'EMP_ID'
      Origin = 'EMP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_EMPRESTIMOEMP_DATA: TSQLTimeStampField
      FieldName = 'EMP_DATA'
      Origin = 'EMP_DATA'
    end
    object fdqryPESQUISA_EMPRESTIMOEMP_CLIENTE: TIntegerField
      FieldName = 'EMP_CLIENTE'
      Origin = 'EMP_CLIENTE'
    end
    object fdqryPESQUISA_EMPRESTIMOEMP_DT_RETORNO: TSQLTimeStampField
      FieldName = 'EMP_DT_RETORNO'
      Origin = 'EMP_DT_RETORNO'
    end
    object fdqryPESQUISA_EMPRESTIMOEMP_OBSERVACAO: TStringField
      FieldName = 'EMP_OBSERVACAO'
      Origin = 'EMP_OBSERVACAO'
      Size = 1000
    end
    object fdqryPESQUISA_EMPRESTIMOEMP_STATUS: TStringField
      FieldName = 'EMP_STATUS'
      Origin = 'EMP_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryPESQUISA_EMPRESTIMOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_EMPRESTIMOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryPESQUISA_EMPRESTIMOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsPESQUISA_EMPRESTIMO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_EMPRESTIMO
    Left = 381
    Top = 176
  end
  object fdqryPESQUISA_EMPRESTIMO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_emprestimo_item.empi_empresa,'
      '    tb_emprestimo_item.empi_emprestimo,'
      '    tb_emprestimo_item.empi_sequencia,'
      '    tb_emprestimo_item.empi_produto,'
      '    tb_emprestimo_item.empi_prod_descricao,'
      '    tb_emprestimo_item.empi_quantidade,'
      '    tb_emprestimo_item.empi_valor_unitario,'
      '    tb_emprestimo_item.empi_sub_total,'
      '    tb_emprestimo_item.empi_valor_desconto,'
      '    tb_emprestimo_item.empi_valor_total,'
      '    tb_emprestimo_item.empi_satus,'
      '    tb_emprestimo_item.empi_saida,'
      '    tb_emprestimo_item.empi_retorno'
      'from tb_emprestimo_item'
      'where '
      '   ('
      '      (tb_emprestimo_item.empi_empresa = empi_empresa)'
      '   and '
      '      (tb_emprestimo_item.empi_emprestimo = empi_emprestimo)'
      '   )'
      'order by tb_emprestimo_item.empi_sequencia')
    Left = 272
    Top = 250
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_EMPRESA: TIntegerField
      FieldName = 'EMPI_EMPRESA'
      Origin = 'EMPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_EMPRESTIMO: TIntegerField
      FieldName = 'EMPI_EMPRESTIMO'
      Origin = 'EMPI_EMPRESTIMO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_SEQUENCIA: TIntegerField
      FieldName = 'EMPI_SEQUENCIA'
      Origin = 'EMPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_PRODUTO: TIntegerField
      FieldName = 'EMPI_PRODUTO'
      Origin = 'EMPI_PRODUTO'
      Required = True
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_PROD_DESCRICAO: TStringField
      FieldName = 'EMPI_PROD_DESCRICAO'
      Origin = 'EMPI_PROD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_QUANTIDADE: TBCDField
      FieldName = 'EMPI_QUANTIDADE'
      Origin = 'EMPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_VALOR_UNITARIO: TBCDField
      FieldName = 'EMPI_VALOR_UNITARIO'
      Origin = 'EMPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_SUB_TOTAL: TBCDField
      FieldName = 'EMPI_SUB_TOTAL'
      Origin = 'EMPI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_VALOR_DESCONTO: TBCDField
      FieldName = 'EMPI_VALOR_DESCONTO'
      Origin = 'EMPI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_VALOR_TOTAL: TBCDField
      FieldName = 'EMPI_VALOR_TOTAL'
      Origin = 'EMPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_SATUS: TStringField
      FieldName = 'EMPI_SATUS'
      Origin = 'EMPI_SATUS'
      Size = 1
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_SAIDA: TSQLTimeStampField
      FieldName = 'EMPI_SAIDA'
      Origin = 'EMPI_SAIDA'
    end
    object fdqryPESQUISA_EMPRESTIMO_ITEMEMPI_RETORNO: TSQLTimeStampField
      FieldName = 'EMPI_RETORNO'
      Origin = 'EMPI_RETORNO'
    end
  end
  object fdqryPESQUISA_PRODUTO: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select first 1000 '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,    '
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_un_venda,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_produto.prd_empresa, tb_produto.prd_id, current_date) ) as' +
        ' estoque_produto,'
      '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras '
      '     from tb_prod_codigo_barras   '
      '     where '
      
        '     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)        ' +
        '          '
      '     and '
      '     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)'
      '     and '
      
        '    (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')) as prd_cod_ba' +
        'rras'
      'from tb_produto'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
    Left = 600
    Top = 40
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PRODUTOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRODUTOPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPESQUISA_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'Und.'
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsPESQUISA_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO
    Left = 600
    Top = 97
  end
  object dsPESQUISA_EMPRESTIMO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_EMPRESTIMO_ITEM
    Left = 272
    Top = 306
  end
  object fdqryPESQUISA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_cep,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cliente.cli_observacao,'
      '    tb_cliente.cli_comprador_autorizado_1,'
      '    tb_cliente.cli_comprador_autorizado_2,'
      '    tb_cliente.cli_tel_comp_autorizado_1,'
      '    tb_cliente.cli_tel_comp_autorizado_2,'
      '    tb_cliente.cli_limite_credito,'
      '    tb_cliente.cli_status,'
      '    tb_cliente.cli_vendedor,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido'
      'from tb_cliente'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)  '
      '   and'
      '      (tb_cliente.cli_status = '#39'A'#39' )'
      '      '
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 600
    Top = 168
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_CLIENTECLI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLIENTECLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLIENTECLI_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_CLIENTECLI_IE_RG: TStringField
      DisplayLabel = 'I.E./RG'
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryPESQUISA_CLIENTECLI_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_COMPLEMENTO: TStringField
      DisplayLabel = 'Complento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryPESQUISA_CLIENTECLI_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_CLIENTECLI_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_CLIENTECLI_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryPESQUISA_CLIENTECLI_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryPESQUISA_CLIENTEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_CLIENTECLI_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryPESQUISA_CLIENTECLI_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryPESQUISA_CLIENTECLI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryPESQUISA_CLIENTECLI_COMPRADOR_AUTORIZADO_1: TStringField
      DisplayLabel = 'Pessoa Autorizada 1'
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      Size = 200
    end
    object fdqryPESQUISA_CLIENTECLI_COMPRADOR_AUTORIZADO_2: TStringField
      DisplayLabel = 'Pessoa Autorizada 2'
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      Size = 200
    end
    object fdqryPESQUISA_CLIENTECLI_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite de Cr'#233'dito'
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLIENTECLI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_CLIENTECLI_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryPESQUISA_CLIENTEVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsPESQUISA_CLIENTE: TDataSource
    DataSet = fdqryPESQUISA_CLIENTE
    Left = 600
    Top = 224
  end
  object fdqryLISTA_EMPRESTIMO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEmprestimo
    SQL.Strings = (
      'select '
      '    tb_emprestimo_item.empi_empresa,'
      '    tb_emprestimo_item.empi_emprestimo,'
      '    tb_emprestimo_item.empi_sequencia,'
      '    tb_emprestimo_item.empi_produto,'
      '    tb_emprestimo_item.empi_prod_descricao,'
      '    tb_emprestimo_item.empi_quantidade,'
      '    tb_emprestimo_item.empi_valor_unitario,'
      '    tb_emprestimo_item.empi_sub_total,'
      '    tb_emprestimo_item.empi_valor_desconto,'
      '    tb_emprestimo_item.empi_valor_total,'
      '    tb_emprestimo_item.empi_satus,'
      '    tb_emprestimo_item.empi_saida,'
      '    tb_emprestimo_item.empi_retorno'
      'from tb_emprestimo_item'
      'where '
      '   ('
      '      (tb_emprestimo_item.empi_empresa = empi_empresa)'
      '   and '
      '      (tb_emprestimo_item.empi_emprestimo = empi_emprestimo)'
      '   )'
      'order by tb_emprestimo_item.empi_sequencia')
    Left = 80
    Top = 249
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_EMPRESA: TIntegerField
      FieldName = 'EMPI_EMPRESA'
      Origin = 'EMPI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_EMPRESTIMO: TIntegerField
      FieldName = 'EMPI_EMPRESTIMO'
      Origin = 'EMPI_EMPRESTIMO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_SEQUENCIA: TIntegerField
      FieldName = 'EMPI_SEQUENCIA'
      Origin = 'EMPI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_PRODUTO: TIntegerField
      FieldName = 'EMPI_PRODUTO'
      Origin = 'EMPI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_PROD_DESCRICAO: TStringField
      FieldName = 'EMPI_PROD_DESCRICAO'
      Origin = 'EMPI_PROD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_QUANTIDADE: TBCDField
      FieldName = 'EMPI_QUANTIDADE'
      Origin = 'EMPI_QUANTIDADE'
      Precision = 18
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_VALOR_UNITARIO: TBCDField
      FieldName = 'EMPI_VALOR_UNITARIO'
      Origin = 'EMPI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_SUB_TOTAL: TBCDField
      FieldName = 'EMPI_SUB_TOTAL'
      Origin = 'EMPI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_VALOR_DESCONTO: TBCDField
      FieldName = 'EMPI_VALOR_DESCONTO'
      Origin = 'EMPI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_VALOR_TOTAL: TBCDField
      FieldName = 'EMPI_VALOR_TOTAL'
      Origin = 'EMPI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_SATUS: TStringField
      FieldName = 'EMPI_SATUS'
      Origin = 'EMPI_SATUS'
      Size = 1
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_SAIDA: TSQLTimeStampField
      FieldName = 'EMPI_SAIDA'
      Origin = 'EMPI_SAIDA'
    end
    object fdqryLISTA_EMPRESTIMO_ITEMEMPI_RETORNO: TSQLTimeStampField
      FieldName = 'EMPI_RETORNO'
      Origin = 'EMPI_RETORNO'
    end
  end
  object dsLISTA_EMPRESTIMO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_EMPRESTIMO_ITEM
    Left = 80
    Top = 309
  end
end
