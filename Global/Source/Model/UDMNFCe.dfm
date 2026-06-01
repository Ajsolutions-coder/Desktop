object DMNFCe: TDMNFCe
  Height = 507
  Width = 937
  object fdtrnsNFCe: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 19
  end
  object fdqryPESQUISA_PRODUTO: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    FetchOptions.AssignedValues = [evRowsetSize, evRecordCountMode]
    SQL.Strings = (
      'select first 1000 '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_utilizar_grade,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      
        '    (case :Tabela_preco when '#39'A'#39' then Cast(Round((tb_produto.prd' +
        '_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor' +
        ' as Numeric(15,2)) / 100))), 4) as Numeric(15,4))'
      
        '                        when '#39'D'#39' then Cast(Round((tb_produto.prd' +
        '_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_Valor' +
        ' as Numeric(15,2)) / 100))), 4) as Numeric(15,4))'
      
        '                        else Cast(tb_produto.prd_preco_venda as ' +
        'Numeric(15,4))'
      '    end) as prd_preco_venda,'
      '    case tb_produto.prd_controla_estoque when '#39'N'#39' then 0    '
      
        '                                         else coalesce(tb_produt' +
        'o.prd_estoque, 0)'
      '    end as estoque_produto,                          '
      '    case tb_produto.prd_controla_estoque when '#39'N'#39' then 0    '
      
        '                                         else coalesce(tb_produt' +
        'o.prd_estoque_nf, 0)'
      '    end as estoque_produto_nf,'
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
      'order by tb_produto.prd_descricao')
    Left = 230
    Top = 19
    ParamData = <
      item
        Name = 'TABELA_PRECO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'TABELA_VALOR'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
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
    object fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'Und.'
      DisplayWidth = 4
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      Visible = False
    end
    object fdqryPESQUISA_PRODUTOPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO_NF: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE_PRODUTO_NF'
      Origin = 'ESTOQUE_PRODUTO_NF'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dep'#243'sito'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
    end
  end
  object dsPESQUISA_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PRODUTO
    Left = 230
    Top = 67
  end
  object fdqryPESQUISA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      ' select                                               '
      '    tb_cliente.cli_empresa,                           '
      '    tb_cliente.cli_id,                                '
      '    tb_cliente.cli_tipo_pessoa,                       '
      '    tb_cliente.cli_rsocial_nome,                      '
      '    tb_cliente.cli_fantasia_apelido,                  '
      '    tb_cliente.cli_cnpj_cpf,                          '
      '    tb_cliente.cli_ie_rg,                             '
      '    tb_cliente.cli_endereco,                          '
      '    tb_cliente.cli_complemento,                       '
      '    tb_cliente.cli_numero,                            '
      '    tb_cliente.cli_bairro,                            '
      '    tb_cliente.cli_cidade,                            '
      '    tb_cidade.cid_nome,                               '
      '    tb_cliente.cli_cep,                               '
      '    tb_estado.est_sigla,                              '
      '    tb_cliente.cli_telefone,                          '
      '    tb_cliente.cli_celular,                           '
      '    tb_cliente.cli_observacao,                        '
      '    tb_cliente.cli_comprador_autorizado_1,            '
      '    tb_cliente.cli_comprador_autorizado_2,            '
      '    tb_cliente.cli_tel_comp_autorizado_1,             '
      '    tb_cliente.cli_tel_comp_autorizado_2,             '
      '    tb_cliente.cli_limite_credito,                    '
      '    tb_cliente.cli_status,                            '
      '    tb_cliente.cli_vendedor,                          '
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido, '
      '    (select                                           '
      
        '         sum ((select coalesce(valor_aberto, 0) from sp_recebime' +
        'nto_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, cu' +
        'rrent_date)))'
      '     from tb_recebimento                              '
      '     where                                            '
      '        (                                             '
      
        '           (tb_recebimento.rec_empresa = tb_cliente.cli_empresa)' +
        ' '
      
        '         and                                                    ' +
        ' '
      
        '           (tb_recebimento.rec_cliente = tb_cliente.cli_id)     ' +
        ' '
      
        '         and                                                    ' +
        ' '
      
        '           (tb_recebimento.rec_dt_vencimento < current_date)    ' +
        ' '
      
        '         and                                                    ' +
        ' '
      '           ((tb_recebimento.rec_status = '#39'AB'#39')                 '
      
        '         or                                                     ' +
        ' '
      '            (tb_recebimento.rec_status = '#39'PB'#39')                 '
      
        '         or                                                     ' +
        ' '
      '            (tb_recebimento.rec_status = '#39'BL'#39')                 '
      
        '           )                                                    ' +
        ' '
      
        '          and                                                   ' +
        ' '
      '            (tb_recebimento.rec_tipo <> '#39'CR'#39')                  '
      
        '        )                                                       ' +
        ' '
      '    ) as Valor_Vencido,'
      
        '    (select                                                     ' +
        ' '
      
        '         sum ((select coalesce(valor_aberto, 0) from sp_recebime' +
        'nto_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, cu' +
        'rrent_date)))'
      
        '     from tb_recebimento                                        ' +
        ' '
      
        '     where                                                      ' +
        ' '
      
        '        (                                                       ' +
        ' '
      
        '           (tb_recebimento.rec_empresa = tb_cliente.cli_empresa)' +
        ' '
      
        '         and                                                    ' +
        ' '
      
        '           (tb_recebimento.rec_cliente = tb_cliente.cli_id)     ' +
        ' '
      
        '         and                                                    ' +
        ' '
      '           ((tb_recebimento.rec_status = '#39'AB'#39')                 '
      
        '         or                                                     ' +
        ' '
      '            (tb_recebimento.rec_status = '#39'PB'#39')                 '
      
        '         or                                                     ' +
        ' '
      '            (tb_recebimento.rec_status = '#39'BL'#39')                 '
      
        '           )                                                    ' +
        ' '
      
        '         and                                                    ' +
        ' '
      '           (tb_recebimento.rec_tipo <> '#39'CR'#39')                   '
      
        '        )                                                       ' +
        ' '
      
        '    ) as Debito_Cliente                                         ' +
        ' '
      ' from tb_cliente'
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id) '
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)                                                      ' +
        '        '
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)                                                       ' +
        '        '
      ' where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)  '
      '   and'
      '      (tb_cliente.cli_status = '#39'A'#39' )'
      '      '
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 230
    Top = 116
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
    object fdqryPESQUISA_CLIENTEVALOR_VENCIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_VENCIDO'
      Origin = 'VALOR_VENCIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLIENTEDEBITO_CLIENTE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'DEBITO_CLIENTE'
      Origin = 'DEBITO_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_CLIENTE: TDataSource
    DataSet = fdqryPESQUISA_CLIENTE
    Left = 230
    Top = 163
  end
  object fdqryTB_PERMISSOES_ECF: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      
        'select                                                          ' +
        '                '
      
        '    tb_ecf_permissoes.per_empresa,                              ' +
        '                '
      
        '    tb_ecf_permissoes.per_id,                                   ' +
        '                '
      
        '    tb_ecf_permissoes.per_status,                               ' +
        '                '
      
        '    tb_ecf_permissoes.per_abrir_gaveta,                         ' +
        '                '
      
        '    tb_ecf_permissoes.per_cancelar_item,                        ' +
        '                '
      
        '    tb_ecf_permissoes.per_cancelar_cupom,                       ' +
        '                '
      
        '    tb_ecf_permissoes.per_desconto_item,                        ' +
        '                '
      
        '    tb_ecf_permissoes.per_desconto_cupom,                       ' +
        '                '
      
        '    tb_ecf_permissoes.per_fechamento_caixa,                     ' +
        '                '
      
        '    tb_ecf_permissoes.per_leitura_x,                            ' +
        '                '
      
        '    tb_ecf_permissoes.per_memoria_fiscal,                       ' +
        '                '
      
        '    tb_ecf_permissoes.per_reducao_z,                            ' +
        '                '
      
        '    tb_ecf_permissoes.per_sangria,                              ' +
        '                '
      
        '    tb_ecf_permissoes.per_suprimento,                           ' +
        '                '
      
        '    tb_ecf_permissoes.per_sair_sistema,                         ' +
        '                 '
      '    tb_ecf_permissoes.per_liberar_venda,'
      '    tb_usuario.usu_nome'
      'from tb_ecf_permissoes'
      
        '   left outer join tb_usuario on (tb_ecf_permissoes.per_id = tb_' +
        'usuario.usu_id)                                                 ' +
        '        '
      
        'where                                                           ' +
        '                '
      
        '   (                                                            ' +
        '                '
      
        '      (tb_ecf_permissoes.per_empresa = :per_empresa)            ' +
        '                '
      '   and                                       '
      '      (tb_ecf_permissoes.per_senha = :per_senha)   '
      '   )')
    Left = 64
    Top = 116
    ParamData = <
      item
        Name = 'PER_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PER_SENHA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryTB_PERMISSOES_ECFPER_EMPRESA: TIntegerField
      FieldName = 'PER_EMPRESA'
      Origin = 'PER_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_ID: TIntegerField
      FieldName = 'PER_ID'
      Origin = 'PER_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_STATUS: TStringField
      FieldName = 'PER_STATUS'
      Origin = 'PER_STATUS'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField
      FieldName = 'PER_ABRIR_GAVETA'
      Origin = 'PER_ABRIR_GAVETA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField
      FieldName = 'PER_CANCELAR_ITEM'
      Origin = 'PER_CANCELAR_ITEM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField
      FieldName = 'PER_CANCELAR_CUPOM'
      Origin = 'PER_CANCELAR_CUPOM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField
      FieldName = 'PER_DESCONTO_ITEM'
      Origin = 'PER_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField
      FieldName = 'PER_DESCONTO_CUPOM'
      Origin = 'PER_DESCONTO_CUPOM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField
      FieldName = 'PER_FECHAMENTO_CAIXA'
      Origin = 'PER_FECHAMENTO_CAIXA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_LEITURA_X: TStringField
      FieldName = 'PER_LEITURA_X'
      Origin = 'PER_LEITURA_X'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField
      FieldName = 'PER_MEMORIA_FISCAL'
      Origin = 'PER_MEMORIA_FISCAL'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_REDUCAO_Z: TStringField
      FieldName = 'PER_REDUCAO_Z'
      Origin = 'PER_REDUCAO_Z'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SANGRIA: TStringField
      FieldName = 'PER_SANGRIA'
      Origin = 'PER_SANGRIA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SUPRIMENTO: TStringField
      FieldName = 'PER_SUPRIMENTO'
      Origin = 'PER_SUPRIMENTO'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField
      FieldName = 'PER_SAIR_SISTEMA'
      Origin = 'PER_SAIR_SISTEMA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA: TStringField
      FieldName = 'PER_LIBERAR_VENDA'
      Origin = 'PER_LIBERAR_VENDA'
      Size = 1
    end
  end
  object fdqryTB_NFCe: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select *'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   and '
      '      (tb_ecf.ecf_id = :ecf_id)'
      '   )')
    Left = 64
    Top = 67
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NFCeECF_EMPRESA: TIntegerField
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCeECF_ID: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCeECF_DESCRICAO: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryTB_NFCeECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryTB_NFCeECF_MODELO: TIntegerField
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
    end
    object fdqryTB_NFCeECF_PORTA: TStringField
      FieldName = 'ECF_PORTA'
      Origin = 'ECF_PORTA'
    end
    object fdqryTB_NFCeECF_VELOCIDADE: TIntegerField
      FieldName = 'ECF_VELOCIDADE'
      Origin = 'ECF_VELOCIDADE'
    end
    object fdqryTB_NFCeECF_TIME_OUT: TIntegerField
      FieldName = 'ECF_TIME_OUT'
      Origin = 'ECF_TIME_OUT'
    end
    object fdqryTB_NFCeECF_MD5: TStringField
      FieldName = 'ECF_MD5'
      Origin = 'ECF_MD5'
      Size = 50
    end
    object fdqryTB_NFCeECF_MODELO_COMERCIAL: TStringField
      FieldName = 'ECF_MODELO_COMERCIAL'
      Origin = 'ECF_MODELO_COMERCIAL'
      Size = 30
    end
    object fdqryTB_NFCeECF_MARCA: TStringField
      FieldName = 'ECF_MARCA'
      Origin = 'ECF_MARCA'
      Size = 30
    end
    object fdqryTB_NFCeECF_NUMERO_CX: TStringField
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryTB_NFCeECF_STATUS: TStringField
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object fdqryTB_NFCeECF_DATA_CADASTRO: TDateField
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
    object fdqryTB_NFCeECF_INTERVALO: TIntegerField
      FieldName = 'ECF_INTERVALO'
      Origin = 'ECF_INTERVALO'
    end
    object fdqryTB_NFCeECF_SOFT_HOUSE: TIntegerField
      FieldName = 'ECF_SOFT_HOUSE'
      Origin = 'ECF_SOFT_HOUSE'
    end
    object fdqryTB_NFCeECF_CODIGO_CONSUMIDOR: TIntegerField
      FieldName = 'ECF_CODIGO_CONSUMIDOR'
      Origin = 'ECF_CODIGO_CONSUMIDOR'
    end
    object fdqryTB_NFCeECF_BAL_MODELO: TIntegerField
      FieldName = 'ECF_BAL_MODELO'
      Origin = 'ECF_BAL_MODELO'
    end
    object fdqryTB_NFCeECF_BAL_PORTA: TStringField
      FieldName = 'ECF_BAL_PORTA'
      Origin = 'ECF_BAL_PORTA'
    end
    object fdqryTB_NFCeECF_BAL_VELOCIDADE: TStringField
      FieldName = 'ECF_BAL_VELOCIDADE'
      Origin = 'ECF_BAL_VELOCIDADE'
      Size = 10
    end
    object fdqryTB_NFCeECF_BAL_DATA: TStringField
      FieldName = 'ECF_BAL_DATA'
      Origin = 'ECF_BAL_DATA'
      Size = 10
    end
    object fdqryTB_NFCeECF_BAL_PARITY: TIntegerField
      FieldName = 'ECF_BAL_PARITY'
      Origin = 'ECF_BAL_PARITY'
    end
    object fdqryTB_NFCeECF_BAL_STOP: TIntegerField
      FieldName = 'ECF_BAL_STOP'
      Origin = 'ECF_BAL_STOP'
    end
    object fdqryTB_NFCeECF_BAL_HANDSHAKE: TIntegerField
      FieldName = 'ECF_BAL_HANDSHAKE'
      Origin = 'ECF_BAL_HANDSHAKE'
    end
    object fdqryTB_NFCeECF_BAL_TIME_OUT: TIntegerField
      FieldName = 'ECF_BAL_TIME_OUT'
      Origin = 'ECF_BAL_TIME_OUT'
    end
    object fdqryTB_NFCeECF_BAL_MONITORAR: TStringField
      FieldName = 'ECF_BAL_MONITORAR'
      Origin = 'ECF_BAL_MONITORAR'
      Size = 1
    end
    object fdqryTB_NFCeECF_BAL_CODIGO: TIntegerField
      FieldName = 'ECF_BAL_CODIGO'
      Origin = 'ECF_BAL_CODIGO'
    end
    object fdqryTB_NFCeECF_BAL_INICIO: TIntegerField
      FieldName = 'ECF_BAL_INICIO'
      Origin = 'ECF_BAL_INICIO'
    end
    object fdqryTB_NFCeECF_BAL_TAMANHO: TIntegerField
      FieldName = 'ECF_BAL_TAMANHO'
      Origin = 'ECF_BAL_TAMANHO'
    end
    object fdqryTB_NFCeECF_MENSAGEM_CUPOM: TStringField
      FieldName = 'ECF_MENSAGEM_CUPOM'
      Origin = 'ECF_MENSAGEM_CUPOM'
      Size = 96
    end
    object fdqryTB_NFCeECF_QTDE_MAX_INTEIRO: TIntegerField
      FieldName = 'ECF_QTDE_MAX_INTEIRO'
      Origin = 'ECF_QTDE_MAX_INTEIRO'
    end
    object fdqryTB_NFCeECF_QTDE_MAX_FRACIONADO: TBCDField
      FieldName = 'ECF_QTDE_MAX_FRACIONADO'
      Origin = 'ECF_QTDE_MAX_FRACIONADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NFCeECF_IMPRIMIR_VENDEDOR: TStringField
      FieldName = 'ECF_IMPRIMIR_VENDEDOR'
      Origin = 'ECF_IMPRIMIR_VENDEDOR'
      Size = 1
    end
    object fdqryTB_NFCeECF_VENDER_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Origin = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryTB_NFCeECF_IMPRIMIR_DEBITO: TStringField
      FieldName = 'ECF_IMPRIMIR_DEBITO'
      Origin = 'ECF_IMPRIMIR_DEBITO'
      Size = 1
    end
    object fdqryTB_NFCeECF_PEDIR_LIBERACAO: TStringField
      FieldName = 'ECF_PEDIR_LIBERACAO'
      Origin = 'ECF_PEDIR_LIBERACAO'
      Size = 1
    end
    object fdqryTB_NFCeECF_LANCAR_CHEQUE: TStringField
      FieldName = 'ECF_LANCAR_CHEQUE'
      Origin = 'ECF_LANCAR_CHEQUE'
      Size = 1
    end
    object fdqryTB_NFCeECF_LIBERAR_PARCELA: TStringField
      FieldName = 'ECF_LIBERAR_PARCELA'
      Origin = 'ECF_LIBERAR_PARCELA'
      Size = 10
    end
    object fdqryTB_NFCeECF_MODELO_IMPRESSAO: TStringField
      FieldName = 'ECF_MODELO_IMPRESSAO'
      Origin = 'ECF_MODELO_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_NFCeECF_ORCAMENTO_MODELO: TStringField
      FieldName = 'ECF_ORCAMENTO_MODELO'
      Origin = 'ECF_ORCAMENTO_MODELO'
    end
    object fdqryTB_NFCeECF_ORCAMENTO_IMP_BOBINA: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_BOBINA'
      Origin = 'ECF_ORCAMENTO_IMP_BOBINA'
      Size = 1
    end
    object fdqryTB_NFCeECF_ORCAMENTO_PORTA: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA'
      Origin = 'ECF_ORCAMENTO_PORTA'
    end
    object fdqryTB_NFCeECF_ORCAMENTO_BAUD: TStringField
      FieldName = 'ECF_ORCAMENTO_BAUD'
      Origin = 'ECF_ORCAMENTO_BAUD'
    end
    object fdqryTB_NFCeECF_ORCAMENTO_PORTA_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA_REDE'
      Origin = 'ECF_ORCAMENTO_PORTA_REDE'
      Size = 50
    end
    object fdqryTB_NFCeECF_ORCAMENTO_IMP_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_REDE'
      Origin = 'ECF_ORCAMENTO_IMP_REDE'
      Size = 1
    end
    object fdqryTB_NFCeECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryTB_NFCeECF_SOLICITA_TIPO_MOVIMENTO: TStringField
      FieldName = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Origin = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryTB_NFCeECF_PERMITIR_ALTERAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PRECO'
      Origin = 'ECF_PERMITIR_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_NFCeECF_INFORMAR_COMISSIONADO: TStringField
      FieldName = 'ECF_INFORMAR_COMISSIONADO'
      Origin = 'ECF_INFORMAR_COMISSIONADO'
      Size = 1
    end
    object fdqryTB_NFCeECF_ORDEM_IMPRESSAO: TStringField
      FieldName = 'ECF_ORDEM_IMPRESSAO'
      Origin = 'ECF_ORDEM_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_NFCeECF_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO'
      Origin = 'ECF_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_NFCeECF_ORCAMENTO_MOSTRAR_IMP: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryTB_NFCeECF_ARQUIVO_PROMISSORIA: TStringField
      FieldName = 'ECF_ARQUIVO_PROMISSORIA'
      Origin = 'ECF_ARQUIVO_PROMISSORIA'
      Size = 255
    end
    object fdqryTB_NFCeECF_IMPRIMIR_AO_GRAVAR: TStringField
      FieldName = 'ECF_IMPRIMIR_AO_GRAVAR'
      Origin = 'ECF_IMPRIMIR_AO_GRAVAR'
      Size = 1
    end
    object fdqryTB_NFCeECF_ARQUIVO_SAN_SUP: TStringField
      FieldName = 'ECF_ARQUIVO_SAN_SUP'
      Origin = 'ECF_ARQUIVO_SAN_SUP'
      Size = 255
    end
    object fdqryTB_NFCeECF_IMPRIMIR_NOME_EMPRESA: TStringField
      FieldName = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Origin = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Size = 1
    end
    object fdqryTB_NFCeECF_ORCAMENTO_VENDA_CONTINUA: TStringField
      FieldName = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Origin = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Size = 1
    end
    object fdqryTB_NFCeECF_ORCAMENTO_TIPO_FOLHA: TIntegerField
      FieldName = 'ECF_ORCAMENTO_TIPO_FOLHA'
      Origin = 'ECF_ORCAMENTO_TIPO_FOLHA'
    end
    object fdqryTB_NFCeECF_TIPO_PROMISSORIA: TStringField
      FieldName = 'ECF_TIPO_PROMISSORIA'
      Origin = 'ECF_TIPO_PROMISSORIA'
      Size = 1
    end
    object fdqryTB_NFCeECF_TEM_TEF: TStringField
      FieldName = 'ECF_TEM_TEF'
      Origin = 'ECF_TEM_TEF'
      Size = 1
    end
    object fdqryTB_NFCeECF_QTDE_VIAS_PRAZO: TIntegerField
      FieldName = 'ECF_QTDE_VIAS_PRAZO'
      Origin = 'ECF_QTDE_VIAS_PRAZO'
    end
    object fdqryTB_NFCeECF_TIPO_CONSULTA: TStringField
      FieldName = 'ECF_TIPO_CONSULTA'
      Origin = 'ECF_TIPO_CONSULTA'
      Size = 1
    end
    object fdqryTB_NFCeECF_DESC_PADRAO_TIPO: TStringField
      FieldName = 'ECF_DESC_PADRAO_TIPO'
      Origin = 'ECF_DESC_PADRAO_TIPO'
      Size = 1
    end
    object fdqryTB_NFCeECF_DESC_PADRAO_VALOR: TBCDField
      FieldName = 'ECF_DESC_PADRAO_VALOR'
      Origin = 'ECF_DESC_PADRAO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCeECF_ALTERAR_DESCONTO: TStringField
      FieldName = 'ECF_ALTERAR_DESCONTO'
      Origin = 'ECF_ALTERAR_DESCONTO'
      Size = 1
    end
    object fdqryTB_NFCeECF_ORCAMENTO_QTDE_LINHAS: TIntegerField
      FieldName = 'ECF_ORCAMENTO_QTDE_LINHAS'
      Origin = 'ECF_ORCAMENTO_QTDE_LINHAS'
    end
    object fdqryTB_NFCeECF_QUAL_ESTOQUE_BAIXAR: TStringField
      FieldName = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Origin = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Size = 1
    end
    object fdqryTB_NFCeECF_RESTAURANTE: TStringField
      FieldName = 'ECF_RESTAURANTE'
      Origin = 'ECF_RESTAURANTE'
      Size = 1
    end
    object fdqryTB_NFCeECF_TEMPO_ATUALIZACAO: TIntegerField
      FieldName = 'ECF_TEMPO_ATUALIZACAO'
      Origin = 'ECF_TEMPO_ATUALIZACAO'
    end
    object fdqryTB_NFCeECF_DESCRICAO_GRANDE: TStringField
      FieldName = 'ECF_DESCRICAO_GRANDE'
      Origin = 'ECF_DESCRICAO_GRANDE'
      Size = 1
    end
    object fdqryTB_NFCeECF_TRUNCAR_BALANCA: TStringField
      FieldName = 'ECF_TRUNCAR_BALANCA'
      Origin = 'ECF_TRUNCAR_BALANCA'
      Size = 1
    end
    object fdqryTB_NFCeECF_INDICE_CONF_MESAS: TStringField
      FieldName = 'ECF_INDICE_CONF_MESAS'
      Origin = 'ECF_INDICE_CONF_MESAS'
      Size = 2
    end
    object fdqryTB_NFCeECF_INDICE_MESAS_ABERTAS: TStringField
      FieldName = 'ECF_INDICE_MESAS_ABERTAS'
      Origin = 'ECF_INDICE_MESAS_ABERTAS'
      Size = 2
    end
    object fdqryTB_NFCeECF_FECHAR_FORMA_CLIENTE: TStringField
      FieldName = 'ECF_FECHAR_FORMA_CLIENTE'
      Origin = 'ECF_FECHAR_FORMA_CLIENTE'
      Size = 1
    end
    object fdqryTB_NFCeECF_GERAR_MOVIMENTACAO_ITEM: TStringField
      FieldName = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Origin = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Size = 1
    end
    object fdqryTB_NFCeECF_BAL_BUSCA_PESO: TStringField
      FieldName = 'ECF_BAL_BUSCA_PESO'
      Origin = 'ECF_BAL_BUSCA_PESO'
      Size = 1
    end
    object fdqryTB_NFCeECF_CONTROLAR_CARTAO_CREDITO: TStringField
      FieldName = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Origin = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Size = 1
    end
    object fdqryTB_NFCeECF_TEMPO_CONSUMINDO: TIntegerField
      FieldName = 'ECF_TEMPO_CONSUMINDO'
      Origin = 'ECF_TEMPO_CONSUMINDO'
    end
    object fdqryTB_NFCeECF_TEMPO_OCIOSA: TIntegerField
      FieldName = 'ECF_TEMPO_OCIOSA'
      Origin = 'ECF_TEMPO_OCIOSA'
    end
    object fdqryTB_NFCeECF_TEMPO_PERDIDA: TIntegerField
      FieldName = 'ECF_TEMPO_PERDIDA'
      Origin = 'ECF_TEMPO_PERDIDA'
    end
    object fdqryTB_NFCeECF_CONTROLA_COMANDA: TStringField
      FieldName = 'ECF_CONTROLA_COMANDA'
      Origin = 'ECF_CONTROLA_COMANDA'
      Size = 1
    end
    object fdqryTB_NFCeECF_PRECO_PADRAO: TStringField
      FieldName = 'ECF_PRECO_PADRAO'
      Origin = 'ECF_PRECO_PADRAO'
      Size = 1
    end
    object fdqryTB_NFCeECF_CAMINHO_IMAGENS: TStringField
      FieldName = 'ECF_CAMINHO_IMAGENS'
      Origin = 'ECF_CAMINHO_IMAGENS'
      Size = 2000
    end
    object fdqryTB_NFCeECF_COMIDA_KG: TIntegerField
      FieldName = 'ECF_COMIDA_KG'
      Origin = 'ECF_COMIDA_KG'
    end
    object fdqryTB_NFCeECF_LIBERAR_PENDENCIA_FIN: TStringField
      FieldName = 'ECF_LIBERAR_PENDENCIA_FIN'
      Origin = 'ECF_LIBERAR_PENDENCIA_FIN'
      Size = 1
    end
    object fdqryTB_NFCeECF_DELIVERY: TStringField
      FieldName = 'ECF_DELIVERY'
      Origin = 'ECF_DELIVERY'
      Size = 1
    end
    object fdqryTB_NFCeECF_BINA: TStringField
      FieldName = 'ECF_BINA'
      Origin = 'ECF_BINA'
      Size = 1
    end
    object fdqryTB_NFCeECF_CAMINHO_BINA: TStringField
      FieldName = 'ECF_CAMINHO_BINA'
      Origin = 'ECF_CAMINHO_BINA'
      Size = 2000
    end
    object fdqryTB_NFCeECF_CODIGO_ENTREGADOR: TIntegerField
      FieldName = 'ECF_CODIGO_ENTREGADOR'
      Origin = 'ECF_CODIGO_ENTREGADOR'
    end
    object fdqryTB_NFCeECF_CODIGO_TX_ENTREGA: TIntegerField
      FieldName = 'ECF_CODIGO_TX_ENTREGA'
      Origin = 'ECF_CODIGO_TX_ENTREGA'
    end
    object fdqryTB_NFCeECF_TP_ENTREGA: TStringField
      FieldName = 'ECF_TP_ENTREGA'
      Origin = 'ECF_TP_ENTREGA'
      Size = 1
    end
    object fdqryTB_NFCeECF_CONTROLA_MESA: TStringField
      FieldName = 'ECF_CONTROLA_MESA'
      Origin = 'ECF_CONTROLA_MESA'
      Size = 1
    end
    object fdqryTB_NFCeECF_PRE_VENDA: TStringField
      FieldName = 'ECF_PRE_VENDA'
      Origin = 'ECF_PRE_VENDA'
      Size = 1
    end
    object fdqryTB_NFCeECF_NFCE_SERIE: TIntegerField
      FieldName = 'ECF_NFCE_SERIE'
      Origin = 'ECF_NFCE_SERIE'
    end
    object fdqryTB_NFCeECF_NFCE_EMITIR_CARTAO: TStringField
      FieldName = 'ECF_NFCE_EMITIR_CARTAO'
      Origin = 'ECF_NFCE_EMITIR_CARTAO'
      Size = 1
    end
    object fdqryTB_NFCeECF_HOTEL: TStringField
      FieldName = 'ECF_HOTEL'
      Origin = 'ECF_HOTEL'
      Size = 1
    end
    object fdqryTB_NFCeECF_HOTEL_GRUPO: TIntegerField
      FieldName = 'ECF_HOTEL_GRUPO'
      Origin = 'ECF_HOTEL_GRUPO'
    end
    object fdqryTB_NFCeECF_INFORMAR_PESSOAS: TStringField
      FieldName = 'ECF_INFORMAR_PESSOAS'
      Origin = 'ECF_INFORMAR_PESSOAS'
      Size = 1
    end
    object fdqryTB_NFCeECF_HORARIO_INICIAL: TTimeField
      FieldName = 'ECF_HORARIO_INICIAL'
      Origin = 'ECF_HORARIO_INICIAL'
    end
    object fdqryTB_NFCeECF_HORARIO_FINAL: TTimeField
      FieldName = 'ECF_HORARIO_FINAL'
      Origin = 'ECF_HORARIO_FINAL'
    end
    object fdqryTB_NFCeECF_PERMITIR_DESCONTO_PROMOCAO: TStringField
      FieldName = 'ECF_PERMITIR_DESCONTO_PROMOCAO'
      Origin = 'ECF_PERMITIR_DESCONTO_PROMOCAO'
      Size = 1
    end
    object fdqryTB_NFCeECF_MOSTRAR_QUAL_ESTOQUE: TStringField
      FieldName = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Origin = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Size = 1
    end
    object fdqryTB_NFCeECF_FC_CX_IMPORTADO: TStringField
      FieldName = 'ECF_FC_CX_IMPORTADO'
      Origin = 'ECF_FC_CX_IMPORTADO'
      Size = 1
    end
    object fdqryTB_NFCeECF_FC_CX_POR_DATA: TStringField
      FieldName = 'ECF_FC_CX_POR_DATA'
      Origin = 'ECF_FC_CX_POR_DATA'
      Size = 1
    end
    object fdqryTB_NFCeECF_NFCE: TStringField
      FieldName = 'ECF_NFCE'
      Origin = 'ECF_NFCE'
      Size = 1
    end
    object fdqryTB_NFCeECF_CAIXA: TIntegerField
      FieldName = 'ECF_CAIXA'
      Origin = 'ECF_CAIXA'
    end
    object fdqryTB_NFCeECF_MOSTRAR_VENDAS: TStringField
      FieldName = 'ECF_MOSTRAR_VENDAS'
      Origin = 'ECF_MOSTRAR_VENDAS'
      Size = 1
    end
    object fdqryTB_NFCeECF_DESCONTO_NFCE: TStringField
      FieldName = 'ECF_DESCONTO_NFCE'
      Origin = 'ECF_DESCONTO_NFCE'
      Size = 1
    end
    object fdqryTB_NFCeECF_CANCELAR_SEM_ITEM: TStringField
      FieldName = 'ECF_CANCELAR_SEM_ITEM'
      Origin = 'ECF_CANCELAR_SEM_ITEM'
      Size = 1
    end
    object fdqryTB_NFCeECF_TIPO_CALC_COMISSAO: TStringField
      FieldName = 'ECF_TIPO_CALC_COMISSAO'
      Origin = 'ECF_TIPO_CALC_COMISSAO'
      Size = 1
    end
    object fdqryTB_NFCeECF_INFORMAR_SUPERVISOR: TStringField
      FieldName = 'ECF_INFORMAR_SUPERVISOR'
      Origin = 'ECF_INFORMAR_SUPERVISOR'
      Size = 1
    end
    object fdqryTB_NFCeECF_TABELA_PRECO: TIntegerField
      FieldName = 'ECF_TABELA_PRECO'
      Origin = 'ECF_TABELA_PRECO'
    end
    object fdqryTB_NFCeECF_HABILITAR_DESCONTO_UNITARIO: TStringField
      FieldName = 'ECF_HABILITAR_DESCONTO_UNITARIO'
      Origin = 'ECF_HABILITAR_DESCONTO_UNITARIO'
      Size = 1
    end
    object fdqryTB_NFCeECF_HABILITAR_CANCELAR_FAT: TStringField
      FieldName = 'ECF_HABILITAR_CANCELAR_FAT'
      Origin = 'ECF_HABILITAR_CANCELAR_FAT'
      Size = 1
    end
    object fdqryTB_NFCeECF_HABILITAR_CAIXA_RECEBER: TStringField
      FieldName = 'ECF_HABILITAR_CAIXA_RECEBER'
      Origin = 'ECF_HABILITAR_CAIXA_RECEBER'
      Size = 1
    end
    object fdqryTB_NFCeECF_TROCA_EMISSAO_AUTOMATICA: TStringField
      FieldName = 'ECF_TROCA_EMISSAO_AUTOMATICA'
      Origin = 'ECF_TROCA_EMISSAO_AUTOMATICA'
      Size = 1
    end
    object fdqryTB_NFCeECF_IMPRIMIR_PRINT_MODE: TStringField
      FieldName = 'ECF_IMPRIMIR_PRINT_MODE'
      Origin = 'ECF_IMPRIMIR_PRINT_MODE'
      Size = 1
    end
    object fdqryTB_NFCeECF_IMPRIMIR_SEM_PAGAMENTO: TStringField
      FieldName = 'ECF_IMPRIMIR_SEM_PAGAMENTO'
      Origin = 'ECF_IMPRIMIR_SEM_PAGAMENTO'
      Size = 1
    end
    object fdqryTB_NFCeECF_IMPRIMIR_COZINHA_VALORES: TStringField
      FieldName = 'ECF_IMPRIMIR_COZINHA_VALORES'
      Origin = 'ECF_IMPRIMIR_COZINHA_VALORES'
      Size = 1
    end
    object fdqryTB_NFCeECF_VAREJO_SHOPPING: TIntegerField
      FieldName = 'ECF_VAREJO_SHOPPING'
      Origin = 'ECF_VAREJO_SHOPPING'
    end
    object fdqryTB_NFCeECF_MOSTRAR_DEB_VCTO: TStringField
      FieldName = 'ECF_MOSTRAR_DEB_VCTO'
      Origin = 'ECF_MOSTRAR_DEB_VCTO'
      Size = 1
    end
    object fdqryTB_NFCeECF_PERMITIR_DESCONTO_TABELA: TStringField
      FieldName = 'ECF_PERMITIR_DESCONTO_TABELA'
      Origin = 'ECF_PERMITIR_DESCONTO_TABELA'
      Size = 1
    end
    object fdqryTB_NFCeECF_DESCONTO_MAXIMO: TCurrencyField
      FieldName = 'ECF_DESCONTO_MAXIMO'
      Origin = 'ECF_DESCONTO_MAXIMO'
    end
    object fdqryTB_NFCeECF_IMPRIMIR_COZINHA: TStringField
      FieldName = 'ECF_IMPRIMIR_COZINHA'
      Origin = 'ECF_IMPRIMIR_COZINHA'
      Size = 1
    end
    object fdqryTB_NFCeECF_MOSTRAR_ESTOQUE_POSITIVO: TStringField
      FieldName = 'ECF_MOSTRAR_ESTOQUE_POSITIVO'
      Origin = 'ECF_MOSTRAR_ESTOQUE_POSITIVO'
      Size = 1
    end
    object fdqryTB_NFCeECF_PERMITIR_MUDAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_MUDAR_PRECO'
      Origin = 'ECF_PERMITIR_MUDAR_PRECO'
      Size = 1
    end
    object fdqryTB_NFCeECF_MOSTRAR_ERRO: TStringField
      FieldName = 'ECF_MOSTRAR_ERRO'
      Origin = 'ECF_MOSTRAR_ERRO'
      Size = 1
    end
    object fdqryTB_NFCeECF_PERMITIR_ALTERAR_PARCELAS: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PARCELAS'
      Origin = 'ECF_PERMITIR_ALTERAR_PARCELAS'
      Size = 1
    end
    object fdqryTB_NFCeECF_HABILITAR_VENDA_AGRUPADA: TStringField
      FieldName = 'ECF_HABILITAR_VENDA_AGRUPADA'
      Origin = 'ECF_HABILITAR_VENDA_AGRUPADA'
      Size = 1
    end
    object fdqryTB_NFCeECF_CODIGO_NFCE_VENDA_AGRUPADA: TIntegerField
      FieldName = 'ECF_CODIGO_NFCE_VENDA_AGRUPADA'
      Origin = 'ECF_CODIGO_NFCE_VENDA_AGRUPADA'
    end
    object fdqryTB_NFCeECF_ARQUIVO_IMPRESSAO_COZINHA: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO_COZINHA'
      Origin = 'ECF_ARQUIVO_IMPRESSAO_COZINHA'
      Size = 255
    end
    object fdqryTB_NFCeECF_BUSCAR_VEND_CADASTRO: TStringField
      FieldName = 'ECF_BUSCAR_VEND_CADASTRO'
      Origin = 'ECF_BUSCAR_VEND_CADASTRO'
      Size = 1
    end
    object fdqryTB_NFCeECF_BAIXAR_COMPOSICAO: TStringField
      FieldName = 'ECF_BAIXAR_COMPOSICAO'
      Origin = 'ECF_BAIXAR_COMPOSICAO'
      Size = 1
    end
    object fdqryTB_NFCeECF_PERGUNTAR_LOCAL_VENDA: TStringField
      FieldName = 'ECF_PERGUNTAR_LOCAL_VENDA'
      Origin = 'ECF_PERGUNTAR_LOCAL_VENDA'
      Size = 1
    end
    object fdqryTB_NFCeECF_ITEM_KG: TIntegerField
      FieldName = 'ECF_ITEM_KG'
      Origin = 'ECF_ITEM_KG'
    end
    object fdqryTB_NFCeECF_COPIAS_COZINHA: TIntegerField
      FieldName = 'ECF_COPIAS_COZINHA'
      Origin = 'ECF_COPIAS_COZINHA'
    end
    object fdqryTB_NFCeECF_ARQUIVO_PAINEL_SENHA: TStringField
      FieldName = 'ECF_ARQUIVO_PAINEL_SENHA'
      Origin = 'ECF_ARQUIVO_PAINEL_SENHA'
      Size = 255
    end
    object fdqryTB_NFCeECF_MOSTRAR_ABAIXO_MINIMO: TStringField
      FieldName = 'ECF_MOSTRAR_ABAIXO_MINIMO'
      Origin = 'ECF_MOSTRAR_ABAIXO_MINIMO'
      Size = 1
    end
    object fdqryTB_NFCeECF_PDV_NOVO: TStringField
      FieldName = 'ECF_PDV_NOVO'
      Origin = 'ECF_PDV_NOVO'
      Size = 1
    end
    object fdqryTB_NFCeECF_PGTO_TOUCH_LINHA: TIntegerField
      FieldName = 'ECF_PGTO_TOUCH_LINHA'
      Origin = 'ECF_PGTO_TOUCH_LINHA'
    end
    object fdqryTB_NFCeECF_PGTO_TOUCH_COLUNA: TIntegerField
      FieldName = 'ECF_PGTO_TOUCH_COLUNA'
      Origin = 'ECF_PGTO_TOUCH_COLUNA'
    end
  end
  object dsLISTA_NOTA_NFCE_PG: TDataSource
    DataSet = fdqryLISTA_NOTA_NFCE_PG
    Left = 392
    Top = 67
  end
  object fdqryLISTA_NOTA_NFCE_PG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_pgto.nfpg_empresa,'
      '    tb_nota_fiscal_pgto.nfpg_nota_fiscal,'
      '    tb_nota_fiscal_pgto.nfpg_seq_pgto,'
      '    tb_nota_fiscal_pgto.nfpg_forma_pgto,'
      '    tb_nota_fiscal_pgto.nfpg_valor_pgto,'
      '    tb_nota_fiscal_pgto.nfpg_valor_dcto,'
      '    tb_nota_fiscal_pgto.nfpg_especie_moeda,'
      '    tb_nota_fiscal_pgto.nfpg_especie_moeda_nfe,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_nota_fiscal.nf_valor_troco'
      'from tb_nota_fiscal_pgto'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_pgto.nfpg_e' +
        'mpresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_pgto.nfp' +
        'g_nota_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_forma_pagto on (tb_nota_fiscal_pgto.nfpg_e' +
        'mpresa = tb_forma_pagto.fpg_empresa) and (tb_nota_fiscal_pgto.nf' +
        'pg_forma_pgto = tb_forma_pagto.fpg_id)'
      'where'
      '   ('
      '      (tb_nota_fiscal_pgto.nfpg_empresa = :nfpg_empresa)'
      '   and '
      '      (tb_nota_fiscal_pgto.nfpg_nota_fiscal = :nfpg_nota_fiscal)'
      '   )'
      'order by tb_nota_fiscal_pgto.nfpg_seq_pgto')
    Left = 392
    Top = 19
    ParamData = <
      item
        Name = 'NFPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFPG_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_NFCE_PGNFPG_EMPRESA: TIntegerField
      FieldName = 'NFPG_EMPRESA'
      Origin = 'NFPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_NFCE_PGNFPG_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFPG_NOTA_FISCAL'
      Origin = 'NFPG_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_NFCE_PGNFPG_SEQ_PGTO: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFPG_SEQ_PGTO'
      Origin = 'NFPG_SEQ_PGTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_NFCE_PGNFPG_FORMA_PGTO: TIntegerField
      DisplayLabel = 'C'#243'd. Pgto'
      FieldName = 'NFPG_FORMA_PGTO'
      Origin = 'NFPG_FORMA_PGTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_PGTO: TBCDField
      DisplayLabel = 'Valor Pago'
      FieldName = 'NFPG_VALOR_PGTO'
      Origin = 'NFPG_VALOR_PGTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie'
      FieldName = 'NFPG_ESPECIE_MOEDA'
      Origin = 'NFPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCE_PGNFPG_ESPECIE_MOEDA_NFE: TStringField
      DisplayLabel = 'Esp'#233'cie NF'
      FieldName = 'NFPG_ESPECIE_MOEDA_NFE'
      Origin = 'NFPG_ESPECIE_MOEDA_NFE'
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCE_PGFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Recebimento'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_NFCE_PGNFPG_VALOR_DCTO: TBCDField
      FieldName = 'NFPG_VALOR_DCTO'
      Origin = 'NFPG_VALOR_DCTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCE_PGNF_VALOR_TROCO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NF_VALOR_TROCO'
      Origin = 'NF_VALOR_TROCO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryLISTA_NOTA_NFCE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select'
      '    nf.nf_selecionado,'
      '    nf.nf_empresa,'
      '    nf.nf_id,'
      '    nf.nf_finalidade,'
      '    nf.nf_entrada_saida,'
      '    nf.nf_modelo,'
      '    nf.nf_serie,'
      '    nf.nf_subserie,'
      '    nf.nf_numero,'
      '    nf.nf_dt_emissao,'
      '    nf.nf_dt_lancamento,'
      '    nf.nf_natureza_operacao,'
      '    nf.nf_pedido_venda,'
      '    nf.nf_data_saida,'
      '    nf.nf_hora_saida,'
      '    nf.nf_cliente,'
      '    nf.nf_fornecedor,'
      '    nf.nf_volume,'
      '    nf.nf_especie,'
      '    nf.nf_marca,'
      '    nf.nf_numeracao,'
      '    nf.nf_peso_liquido,'
      '    nf.nf_peso_bruto,'
      '    nf.nf_transportador,'
      '    nf.nf_placa,'
      '    nf.nf_tipo_frete,'
      '    nf.nf_forma_pagto,'
      '    nf.nf_dados_adicionais,'
      '    nf.nf_valor_bc_icms_frete,'
      '    nf.nf_valor_icms_frete,'
      '    nf.nf_valor_produtos,'
      '    nf.nf_valor_bc_icms,'
      '    nf.nf_valor_icms,'
      '    nf.nf_valor_bc_st,'
      '    nf.nf_valor_st,'
      '    nf.nf_valor_bc_ipi,'
      '    nf.nf_valor_ipi,'
      '    nf.nf_valor_despesas,'
      '    nf.nf_valor_desconto,'
      '    nf.nf_valor_frete,'
      '    nf.nf_valor_seguro,'
      '    nf.nf_valor_total,'
      '    nf.nf_valor_total_recebido,'
      '    nf.nf_aliq_cred_icms,'
      '    nf.nf_valor_cred_icms,'
      '    nf.nf_valor_troco,'
      '    nfe.nfe_cod_retorno,'
      '    nfe.nfe_caminho_pdf,'
      '    nfe.nfe_caminho_xml,'
      '    nfe.nfe_xml,'
      '    nfe.nfe_msg_retorno,'
      '    coalesce(cli.cli_id, forn.for_id) as nf_cod_dest,'
      '    case'
      '      when coalesce(nf.nf_cliente_avulso, '#39'N'#39') <> '#39'S'#39
      
        '        then coalesce('#39'CLI: '#39' || cli.cli_rsocial_nome, '#39'FOR: '#39' |' +
        '| forn.for_rsocial_nome)'
      '      else '#39'CLI: '#39' || nf.nf_avulso_razao'
      '    end as nf_destinatario,'
      '    case nop.nop_destinatario_remetente'
      '      when '#39'C'#39' then est_cli.est_sigla'
      '      when '#39'F'#39' then est_for.est_sigla'
      '    end as nf_uf_estado_destinatario,'
      '    forn.for_rsocial_nome,'
      '    cli.cli_rsocial_nome,'
      '    case nop.nop_destinatario_remetente'
      '      when '#39'C'#39' then cli.cli_email'
      '      when '#39'F'#39' then forn.for_email'
      '    end as nf_email_dest,'
      '    nf.nf_status,'
      '    nop.nop_descricao_nf,'
      '    nop.nop_cfop,'
      '    nf.nf_carga,'
      '    nop.nop_gera_financeiro,'
      '    nf.nf_vendedor,'
      '    vdr.vdr_fantasia_apelido,'
      '    nf.nf_fechamento_caixa'
      'from tb_nota_fiscal nf'
      
        'left join tb_cliente cli on (cli.cli_empresa = nf.nf_empresa and' +
        ' cli.cli_id = nf.nf_cliente)'
      
        'left join tb_fornecedor forn on (forn.for_empresa = nf.nf_empres' +
        'a and forn.for_id = nf.nf_fornecedor)'
      
        'left join tb_natureza_operacao nop on (nop.nop_empresa = nf.nf_e' +
        'mpresa and nop.nop_id = nf.nf_natureza_operacao)'
      
        'left join tb_nota_fiscal_nfe nfe on (nfe.nfe_empresa = nf.nf_emp' +
        'resa and nfe.nfe_notafiscal = nf.nf_id)'
      
        'left join tb_vendedor vdr on (vdr.vdr_empresa = nf.nf_empresa an' +
        'd vdr.vdr_id = nf.nf_vendedor)'
      
        'left join tb_cidade cid_for on (cid_for.cid_id = forn.for_cidade' +
        ')'
      
        'left join tb_estado est_for on (est_for.est_id = cid_for.cid_est' +
        'ado)'
      'left join tb_cidade cid_cli on (cid_cli.cid_id = cli.cli_cidade)'
      
        'left join tb_estado est_cli on (est_cli.est_id = cid_cli.cid_est' +
        'ado)'
      'where nf.nf_empresa = :nf_empresa'
      
        '  and (nop.nop_emitir_receber <> '#39'R'#39' or nop.nop_emitir_receber i' +
        's null)'
      '  and nf.nf_status in ('#39'D'#39', '#39'G'#39', '#39'A'#39', '#39'V'#39')'
      '  and nf.nf_modelo = '#39'65'#39
      '  and nf.nf_serie = :nf_serie'
      'order by nf.nf_id desc')
    Left = 64
    Top = 163
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_SERIE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_NFCENF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_NFCENF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo '
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_NFCENF_ENTRADA_SAIDA: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryLISTA_NOTA_NFCENF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_SUBSERIE: TStringField
      DisplayLabel = 'Sub S'#233'rie'
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NOTA_NFCENF_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_NFCENF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_NFCENF_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'C'#243'd.Nat.Op'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_NOTA_NFCENOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_NFCE_ITENSNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_NFCENF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryLISTA_NOTA_NFCENF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_NOTA_NFCENF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryLISTA_NOTA_NFCENF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_NOTA_NFCENF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryLISTA_NOTA_NFCENF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NOTA_NFCENF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_NOTA_NFCENF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryLISTA_NOTA_NFCENF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryLISTA_NOTA_NFCENF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_NFCENF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_NFCENF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryLISTA_NOTA_NFCENF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryLISTA_NOTA_NFCENF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryLISTA_NOTA_NFCENF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryLISTA_NOTA_NFCENF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_PRODUTOS: TBCDField
      DisplayLabel = 'Valor Mercadorias'
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_NFCENF_COD_DEST: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Destinat'#225'rio'
      FieldName = 'NF_COD_DEST'
      Origin = 'NF_COD_DEST'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_NFCEFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_NFCECLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_NFCENF_UF_ESTADO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'NF_UF_ESTADO_DESTINATARIO'
      Origin = 'NF_UF_ESTADO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NOTA_NFCENF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_NFCENFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_NFCENFE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho XML'
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_NFCENF_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_NFCENF_EMAIL_DEST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'e-Mail Destinat'#225'rio'
      FieldName = 'NF_EMAIL_DEST'
      Origin = 'NF_EMAIL_DEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_NOTA_NFCENOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_NFCENF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryLISTA_NOTA_NFCENF_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryLISTA_NOTA_NFCENF_ALIQ_CRED_ICMS: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'd. ICMS'
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCNF_VALOR_CRED_ICMS: TBCDField
      DisplayLabel = 'Valor Cr'#233'd. ICMS'
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENFE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_TROCO: TBCDField
      Alignment = taCenter
      DisplayLabel = 'Valor Troco'
      FieldName = 'NF_VALOR_TROCO'
      Origin = 'NF_VALOR_TROCO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENF_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_NFCENFE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno SEFAZ'
      DisplayWidth = 60
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_NFCENFE_XML: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_NFCENF_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vend.'
      FieldName = 'NF_VENDEDOR'
      Origin = 'NF_VENDEDOR'
    end
    object fdqryLISTA_NOTA_NFCEVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_NFCENF_FECHAMENTO_CAIXA: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'd. Caixa'
      FieldName = 'NF_FECHAMENTO_CAIXA'
      Origin = 'NF_FECHAMENTO_CAIXA'
    end
  end
  object dsLISTA_NOTA_NFCE: TDataSource
    DataSet = fdqryLISTA_NOTA_NFCE
    Left = 64
    Top = 212
  end
  object fdqryLISTA_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_forma_pagto.fpg_empresa,'
      '    tb_forma_pagto.fpg_id,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_descricao_resumida,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    case tb_forma_pagto.fpg_entrada when '#39'S'#39' then '#39'SIM'#39
      '                                    when '#39'N'#39' then '#39'N'#195'O'#39
      '                                    end as fpg_entrada,'
      '    tb_forma_pagto.fpg_status,'
      '    tb_forma_pagto.fpg_aplicar_despesa,'
      '    tb_forma_pagto.fpg_valor_despesa,'
      '    tb_forma_pagto.fpg_valor_pedido_despesa,'
      
        '    coalesce(tb_forma_pagto.fpg_especie_moeda, '#39'IN'#39') as fpg_espe' +
        'cie_moeda,'
      '    tb_forma_pagto.fpg_nota_fiscal,'
      '    tb_forma_pagto.fpg_forma_pagto_nfe,'
      '    tb_forma_pagto.fpg_permitir_troco,'
      '    tb_forma_pagto.fpg_emitir_finalizar'
      'from tb_forma_pagto'
      'where '
      '   ('
      '      (tb_forma_pagto.fpg_empresa = :fpg_empresa)'
      '     and'
      '      (tb_forma_pagto.fpg_status = '#39'A'#39')'
      '     and'
      '      (coalesce(tb_forma_pagto.fpg_usar_nfce, '#39'N'#39') = '#39'S'#39')'
      '   )'
      'order by tb_forma_pagto.fpg_ordem, tb_forma_pagto.fpg_descricao ')
    Left = 64
    Top = 261
    ParamData = <
      item
        Name = 'FPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FORMA_PGTOFPG_EMPRESA: TIntegerField
      FieldName = 'FPG_EMPRESA'
      Origin = 'FPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_ID: TIntegerField
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_DESCRICAO: TStringField
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_FORMA_PGTOFPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_ENTRADA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_FORMA_PGTOFPG_STATUS: TStringField
      FieldName = 'FPG_STATUS'
      Origin = 'FPG_STATUS'
      Visible = False
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_APLICAR_DESPESA: TStringField
      FieldName = 'FPG_APLICAR_DESPESA'
      Origin = 'FPG_APLICAR_DESPESA'
      Visible = False
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_VALOR_DESPESA: TBCDField
      FieldName = 'FPG_VALOR_DESPESA'
      Origin = 'FPG_VALOR_DESPESA'
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_VALOR_PEDIDO_DESPESA: TBCDField
      FieldName = 'FPG_VALOR_PEDIDO_DESPESA'
      Origin = 'FPG_VALOR_PEDIDO_DESPESA'
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_DESCRICAO_RESUMIDA: TStringField
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      Size = 100
    end
    object fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA: TStringField
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_NOTA_FISCAL: TStringField
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE: TStringField
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_PERMITIR_TROCO: TStringField
      FieldName = 'FPG_PERMITIR_TROCO'
      Origin = 'FPG_PERMITIR_TROCO'
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_EMITIR_FINALIZAR: TStringField
      FieldName = 'FPG_EMITIR_FINALIZAR'
      Origin = 'FPG_EMITIR_FINALIZAR'
      Size = 1
    end
  end
  object dsLISTA_FORMA_PGTO: TDataSource
    DataSet = fdqryLISTA_FORMA_PGTO
    Left = 64
    Top = 310
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 227
    Top = 261
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'NF.EMIT'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'S'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 227
    Top = 212
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      DisplayLabel = 'Boleto'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryPESQUISA_CONV_UNIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_produto_unidade.prdu_unidade,'
      '    tb_produto_unidade.prdu_preco_venda,'
      '    tb_produto_unidade.prdu_produto,'
      '    tb_produto_unidade.prdu_sequencia,'
      '    tb_produto_unidade.prdu_fator_conversao,'
      '    tb_produto_unidade.prdu_quantidade,'
      '    tb_produto_unidade.prdu_cod_barras,'
      '    tb_produto.prd_descricao'
      'from tb_produto_unidade'
      
        '   left outer join tb_produto on (tb_produto_unidade.prdu_empres' +
        'a = tb_produto.prd_empresa) and (tb_produto_unidade.prdu_produto' +
        ' = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_produto_unidade.prdu_empresa = :prdu_empresa)'
      '   and '
      '      (tb_produto_unidade.prdu_produto = :prdu_produto)'
      '   )')
    Left = 227
    Top = 310
    ParamData = <
      item
        Name = 'PRDU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDU_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CONV_UNIDADEPRDU_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDU_SEQUENCIA'
      Origin = 'PRDU_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONV_UNIDADEPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'PRDU_UNIDADE'
      Origin = 'PRDU_UNIDADE'
      Size = 4
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDU_PRECO_VENDA'
      Origin = 'PRDU_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRDU_PRODUTO'
      Origin = 'PRDU_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PRDU_FATOR_CONVERSAO'
      Origin = 'PRDU_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDU_QUANTIDADE'
      Origin = 'PRDU_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRDU_COD_BARRAS'
      Origin = 'PRDU_COD_BARRAS'
    end
  end
  object dsPESQUISA_CONV_UNIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CONV_UNIDADE
    Left = 227
    Top = 358
  end
  object fdqryPESQUISA_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select'
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_unidade,'
      '    (tb_orcamento_item.orci_quantidade - (select'
      
        '                                             coalesce(Sum(tb_dev' +
        'olucao_item.devi_quantidade), 0)'
      '                                          from tb_devolucao_item'
      
        '                                             left outer join tb_' +
        'devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_' +
        'empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.de' +
        'v_id)'
      '                                          where'
      
        '                                             ((tb_devolucao_item' +
        '.devi_empresa = :orci_empresa)'
      '                                             and'
      
        '                                             (tb_devolucao.dev_o' +
        'rcamento = :orci_id)'
      '                                             and'
      
        '                                             (tb_devolucao_item.' +
        'devi_produto = tb_orcamento_item.orci_produto))'
      '                                          )) as orci_quantidade,'
      '    tb_orcamento_item.orci_volumes,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_indicador_desconto,'
      '    tb_orcamento_item.orci_indicador_acrescimo,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_tributacao,'
      '    tb_orcamento_item.orci_aliquota,'
      '    tb_orcamento_item.orci_produto_digitado,'
      '    tb_orcamento_item.orci_grade,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_importar,'
      '    tb_orcamento_item.orci_comanda,'
      '    tb_orcamento_item.orci_vendedor,'
      '    tb_orcamento_item.orci_fator_conversao,'
      '    tb_orcamento_item.orci_qtde_conversao,'
      '    tb_orcamento_item.orci_qtde_estoque,'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_indicador_desconto,'
      '    tb_orcamento.orc_indicador_acrescimo,'
      '    tb_orcamento.orc_desconto_valor,'
      '    tb_orcamento.orc_acrescimo_valor,'
      '    tb_produto.prd_descricao'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_id)'
      '   and'
      
        '      (tb_orcamento_item.orci_importar <> '#39'N'#39' or (tb_orcamento_i' +
        'tem.orci_importar is null))'
      '   and'
      '      (tb_orcamento_item.orci_quantidade - (select'
      
        '                                             coalesce(Sum(tb_dev' +
        'olucao_item.devi_quantidade), 0)'
      '                                          from tb_devolucao_item'
      
        '                                             left outer join tb_' +
        'devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_' +
        'empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.de' +
        'v_id)'
      '                                          where'
      
        '                                             ((tb_devolucao_item' +
        '.devi_empresa = :orci_empresa)'
      '                                             and'
      
        '                                             (tb_devolucao.dev_o' +
        'rcamento = :orci_id)'
      '                                             and'
      
        '                                             (tb_devolucao_item.' +
        'devi_produto = tb_orcamento_item.orci_produto))'
      '                                          )) > 0'
      '   )'
      'order by tb_orcamento_item.orci_sequencial')
    Left = 561
    Top = 19
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_ORCAMENTOORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryPESQUISA_ORCAMENTOORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORCI_SUB_TOTAL: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_TRIBUTACAO: TStringField
      FieldName = 'ORCI_TRIBUTACAO'
      Origin = 'ORCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryPESQUISA_ORCAMENTOORCI_ALIQUOTA: TBCDField
      FieldName = 'ORCI_ALIQUOTA'
      Origin = 'ORCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_PRODUTO_DIGITADO: TStringField
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryPESQUISA_ORCAMENTOORCI_GRADE: TIntegerField
      FieldName = 'ORCI_GRADE'
      Origin = 'ORCI_GRADE'
    end
    object fdqryPESQUISA_ORCAMENTOORCI_STATUS: TStringField
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_IMPORTAR: TStringField
      FieldName = 'ORCI_IMPORTAR'
      Origin = 'ORCI_IMPORTAR'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_DESCONTO_RATEADO: TBCDField
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORCI_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VALOR_DESCONTO: TBCDField
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORCI_INDICADOR_ACRESCIMO'
      Origin = 'ORCI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORCI_INDICADOR_DESCONTO'
      Origin = 'ORCI_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VOLUMES: TIntegerField
      FieldName = 'ORCI_VOLUMES'
      Origin = 'ORCI_VOLUMES'
    end
    object fdqryPESQUISA_ORCAMENTOORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_ORCAMENTOORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_COMANDA: TIntegerField
      FieldName = 'ORCI_COMANDA'
      Origin = 'ORCI_COMANDA'
    end
    object fdqryPESQUISA_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORCI_VENDEDOR: TIntegerField
      FieldName = 'ORCI_VENDEDOR'
      Origin = 'ORCI_VENDEDOR'
    end
    object fdqryPESQUISA_ORCAMENTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryPESQUISA_ORCAMENTOORCI_FATOR_CONVERSAO: TStringField
      FieldName = 'ORCI_FATOR_CONVERSAO'
      Origin = 'ORCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORCI_QTDE_CONVERSAO: TBCDField
      FieldName = 'ORCI_QTDE_CONVERSAO'
      Origin = 'ORCI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORCI_QTDE_ESTOQUE: TBCDField
      FieldName = 'ORCI_QTDE_ESTOQUE'
      Origin = 'ORCI_QTDE_ESTOQUE'
      Precision = 18
    end
  end
  object fdqryPESQUISA_PRE_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_valor_total,'
      '    case tb_orcamento.orc_status when '#39'A'#39' then '#39'ABERTO'#39
      '                                 when '#39'F'#39' then '#39'FATURADO'#39
      '                                 when '#39'I'#39' then '#39'IMPORTADO'#39
      '    end as orc_status,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    (tb_cidade.cid_nome || '#39' - '#39' || tb_estado.est_sigla) orc_cid' +
        'ade,'
      '    tb_estado.est_sigla,'
      '    tb_vendedor.vdr_rsocial_nome'
      'from tb_orcamento'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_status <> '#39'C'#39')'
      '   and '
      '      (tb_orcamento.orc_status = '#39'F'#39')'
      ''
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 391
    Top = 212
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PRE_VENDAORC_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 9
    end
    object fdqryPESQUISA_PRE_VENDAORC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 10
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRE_VENDAORC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      DisplayWidth = 13
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PRE_VENDAORC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      DisplayWidth = 12
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryPESQUISA_PRE_VENDAORC_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd.'
      DisplayWidth = 8
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryPESQUISA_PRE_VENDACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      DisplayWidth = 50
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PRE_VENDAORC_CIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 20
      FieldName = 'ORC_CIDADE'
      Origin = 'ORC_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object fdqryPESQUISA_PRE_VENDAEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estado'
      DisplayWidth = 6
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_PRE_VENDAVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      DisplayWidth = 20
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsPESQUISA_ORCAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_ORCAMENTO
    Left = 391
    Top = 261
  end
  object frxSangriaSuprimento: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Daruma DR800'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 44046.446014155100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 64
    Top = 358
    Datasets = <>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vTitulo'
        Value = Null
      end
      item
        Name = 'vCaixa'
        Value = Null
      end
      item
        Name = 'vUsuario'
        Value = Null
      end
      item
        Name = 'vEspecie'
        Value = Null
      end
      item
        Name = 'vValor'
        Value = Null
      end
      item
        Name = 'vDestino'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketSangriaSuprimentoNFCe: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 4161.000000000000000000
      PaperSize = 186
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Bin = 257
      BinOtherPages = 257
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 249.343822250000000000
        Top = 18.897650000000000000
        Width = 279.685220000000000000
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 71.428571430000000000
          Width = 287.244280000000000000
          Height = 5.295838020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.052631580000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vTitulo]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 43.016122990000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CAIXA: [vCaixa]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 27.968503940000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA: [Date] [Time]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 59.197588100000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'USUARIO: [vUsuario]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 98.911873810000000000
          Width = 169.565700100000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEspecie]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 170.529394760000000000
          Top = 98.911873810000000000
          Width = 99.848555550000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vValor]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 110.816635710000000000
          Width = 287.244280000000000000
          Height = 5.295838020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = -0.078740160000000000
          Top = 116.864254760000000000
          Width = 270.236220470000000000
          Height = 52.913420000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDestino]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = -0.047619050000000000
          Top = 170.864254760000000000
          Width = 270.236220470000000000
          Height = 77.232838570000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ''
            ''
            'Ass.: ________________________________________'
            ''
            ''
            '.')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 79.197588100000000000
          Width = 169.565700100000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'TIPO MOEDA')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 170.529394760000000000
          Top = 79.197588100000000000
          Width = 99.848555550000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR (R$)')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 89.626159520000000000
          Width = 287.244280000000000000
          Height = 5.295838020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
      end
    end
  end
  object frxLeituraX: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 44047.599923611110000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure ReportTitle1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  //Se tiver vendedor imprime'
      '  if <vMostraDados> = '#39'N'#39' then'
      '  begin              '
      '    mmDadosEmpresa.Visible := False;  '
      
        '    ReportTitle1.Height := 30;                                  ' +
        '    '
      '  end;'
      ''
      '  //Se for consumidor final n'#227'o imprime a parte de clientes'
      '  if <frxDBDtsCupom."ORC_CLIENTE_AVULSO"> = '#39'S'#39' then'
      '  begin              '
      
        '    mmCliente.Text := '#39'NOME: '#39' + <frxDBDtsCupom."ORC_CLIENTE_NOM' +
        'E">;'
      
        '    mmDocumentacao.Text := '#39'CNPJ/CPF: '#39' + <frxDBDtsCupom."ORC_CL' +
        'IENTE_CNPJ_CPF"> + '#39'   '#39' + '#39'I.E/C.I: '#39' + <frxDBDtsCupom."ORC_CLI' +
        'ENTE_IE_CI">;        '
      '    mmEndereco.Text := <frxDBDtsCupom."ORC_CLIENTE_ENDERECO">;  '
      
        '    mmEndBaiCid.Text := <frxDBDtsCupom."ORC_CLIENTE_BAIRRO"> + '#39 +
        ' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_CIDADE">;'
      
        '    mmEstCepTel.Text := <frxDBDtsCupom."ORC_CLIENTE_ESTADO"> + '#39 +
        ' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_CEP"> + '#39' - '#39' +  <frxDBDtsCup' +
        'om."ORC_CLIENTE_TEL">;                                          ' +
        '             '
      '  end            '
      '  else //Se for consumidor final n'#227'o imprime a parte de clientes'
      '  begin              '
      '    if <frxDBDtsCupom."CLI_TIPO_PESSOA"> = '#39'C'#39' then'
      '      ColumnHeader1.Visible := False'
      '    else'
      '    begin'
      
        '      mmCliente.Text := '#39'CLIENTE: '#39' + IntToStr(<frxDBDtsCupom."O' +
        'RC_CLIENTE">) + '#39' - '#39' + <frxDBDtsCupom."CLI_RSOCIAL_NOME">;'
      
        '      mmDocumentacao.Text := '#39'CNPJ/CPF: '#39' + <frxDBDtsCupom."CLI_' +
        'CNPJ_CPF"> + '#39'   '#39' + '#39'I.E/C.I: '#39' + <frxDBDtsCupom."CLI_IE_RG">; ' +
        '         '
      
        '      mmEndereco.Text := <frxDBDtsCupom."CLI_ENDERECO"> + '#39' '#39' + ' +
        '<frxDBDtsCupom."CLI_NUMERO">;  '
      
        '      mmEndBaiCid.Text := <frxDBDtsCupom."CLI_BAIRRO"> + '#39' - '#39' +' +
        ' <frxDBDtsCupom."CID_NOME">;'
      
        '      mmEstCepTel.Text := <frxDBDtsCupom."EST_SIGLA"> + '#39' - '#39' + ' +
        '<frxDBDtsCupom."CLI_CEP"> + '#39' - '#39' + <frxDBDtsCupom."CLI_TELEFONE' +
        '">;'
      '    end;              '
      '  end;                '
      '      '
      '  //Se tiver vendedor imprime'
      '  if <vMostraVendedor> = '#39'N'#39' then'
      '  begin              '
      '    mmVendedor.Visible := False;  '
      
        '    PageHeader1.Height := 60;                                   ' +
        '   '
      '  end;'
      '    '
      '  //Restante na conta for maior que zero aparece'
      '  if <vMostraRestante> = '#39'N'#39' then'
      '  begin              '
      '    mmTituloRestante.Visible := False;'
      '    mmValorRestante.Visible := False;        '
      '    Footer2.Height := 14;        '
      '  end'
      '    '
      'end;'
      '    '
      ''
      'begin'
      ''
      'end.')
    Left = 561
    Top = 67
    Datasets = <
      item
        DataSet = DMOrcamento.frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
      end
      item
        DataSet = DMOrcamento.frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
      end
      item
        DataSet = DMOrcamento.frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vMostraRestante'
        Value = Null
      end
      item
        Name = 'vValorRestante'
        Value = Null
      end
      item
        Name = 'vMostraVendedor'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelLeituraX_NFCe: TfrxReportPage
      PaperWidth = 79.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 186
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 32.125954960000000000
        Top = 18.897650000000000000
        Width = 287.244280000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Resumo de Vendas')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 79.370078740000000000
        Top = 75.590600000000000000
        Width = 287.244280000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 287.244280000000000000
          Height = 79.370078740000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 2.517359650000003000
          Width = 113.385826771654000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'DATA:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 21.677179999999990000
          Width = 113.385826770000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'TOTAL VENDIDO:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 114.307159840000000000
          Top = 2.779529999999994000
          Width = 156.850320470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 114.307159840000000000
          Top = 21.677179999999990000
          Width = 156.850320470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 40.574829999999990000
          Width = 113.385826770000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'CANCELAMENTOS:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 114.307159840000000000
          Top = 40.574830000000010000
          Width = 156.850320470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 59.472479999999990000
          Width = 113.385826770000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCONTOS:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 114.441049840000000000
          Top = 59.472479999999990000
          Width = 156.850320470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.874015750000000000
        Top = 306.141930000000000000
        Width = 287.244280000000000000
        DataSet = DMOrcamento.frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
        RowCount = 0
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 167.279673750000000000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_VALOR"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_FORMA_PAGTO"]:')
          ParentFont = False
        end
      end
      object Aliqutoas: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 215.433210000000000000
        Width = 287.244280000000000000
        RowCount = 0
      end
      object Totalizadores_nao_fiscais: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 260.787570000000000000
        Width = 287.244280000000000000
        RowCount = 0
      end
    end
  end
  object fdqryIMP_PROMISSORIAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'NF.EMIT'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 561
    Top = 212
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_PROMISSORIASREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIASREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIASREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PROMISSORIASREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryIMP_PROMISSORIASREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PROMISSORIASVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIASVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryIMP_PROMISSORIASREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PROMISSORIASREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object frxPromissorias: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 44225.623389976850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '//  if (<vImpDebito> <> '#39'S'#39') then'
      
        '//    mmDebitoAtual.Visible := False;                           ' +
        '                                                    '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 561
    Top = 409
    Datasets = <
      item
        DataSet = frxdbdtstParcelas
        DataSetName = 'frxDBDatasetParcelasNFCe'
      end
      item
        DataSet = frxdbParcelaUnica
        DataSetName = 'frxDBDatasetParcelasNFCeUnica'
      end
      item
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsNFCe'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vImpDebito'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketNFCePromissorasUnica: TfrxReportPage
      PaperWidth = 72.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Bin = 257
      BinOtherPages = 257
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object Parcelas: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 275.905690000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbParcelaUnica
        DataSetName = 'frxDBDatasetParcelasNFCeUnica'
        RowCount = 0
        object frxDBDatasetParcelasREC_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 0.755905509999991000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbParcelaUnica
          DataSetName = 'frxDBDatasetParcelasNFCeUnica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetParcelasNFCeUnica."REC_DOCUMENTO"] ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetParcelasREC_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 79.929190000000000000
          Top = 0.755905509999991000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataField = 'REC_DT_VENCIMENTO'
          DataSet = frxdbParcelaUnica
          DataSetName = 'frxDBDatasetParcelasNFCeUnica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetParcelasNFCeUnica."REC_DT_VENCIMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object frxDBDatasetParcelasVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 168.968447800000000000
          Top = 0.755905509999991000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataField = 'VALOR_DOCUMENTO'
          DataSet = frxdbParcelaUnica
          DataSetName = 'frxDBDatasetParcelasNFCeUnica'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetParcelasNFCeUnica."VALOR_DOCUMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Cabecalho: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 192.756030000000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsNFCe'
        RowCount = 0
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 2.779530000000001000
          Width = 270.236220470000000000
          Height = 3.779420159999990000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 3.984230000000000000
          Width = 258.897637800000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 23.089493160000000000
          Width = 258.897637800000000000
          Height = 16.170751580000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDtsNFCe."NF_NUMERO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 39.878966840000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsNFCe."NF_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 54.615808950000000000
          Width = 258.897637800000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'PROMISS'#211'RIA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 81.036861579999990000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDtsNFCe."NF_CLIENTE"] - [frxDBDtsNFCe."CLI_RSOCIA' +
              'L_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 96.240862100000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsNFCe."CLI_ENDERECO"] [frxDBDtsNFCe."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 111.030335790000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsNFCe."CLI_BAIRRO"] - [frxDBDtsNFCe."CID_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 125.872441050000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDtsNFCe."EST_SIGLA"] - [frxDBDtsNFCe."CLI_CEP"] - TEL: [fr' +
              'xDBDtsNFCe."CLI_TELEFONE"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 141.089493160000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CNPJ/CPF: [frxDBDtsNFCe."CLI_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 156.615808950000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'I.E./C.I.: [frxDBDtsNFCe."CLI_IE_RG"]')
          ParentFont = False
        end
        object mmDebitoAtual: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779529999999999900
          Top = 173.923868420000000000
          Width = 258.897637800000000000
          Height = 15.118120000000000000
          DataSet = DMOrcamento.frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DEB. ATUAL: R$ [frxDBDtsNFCe."CLI_VALOR_ABERTO"]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 234.330860000000000000
        Width = 260.787570000000000000
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Width = 258.897637795276000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 1.779529999999994000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbParcelaUnica
          DataSetName = 'frxDBDatasetParcelasNFCeUnica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'DOCUMENTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 79.929190000000000000
          Top = 1.779529999999994000
          Width = 86.929190000000000000
          Height = 15.118110240000000000
          DataSet = frxdbParcelaUnica
          DataSetName = 'frxDBDatasetParcelasNFCeUnica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'VENCIMENTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 168.968447800000000000
          Top = 1.779529999999994000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = frxdbParcelaUnica
          DataSetName = 'frxDBDatasetParcelasNFCeUnica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR R$')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 139.842610000000000000
        Top = 317.480520000000000000
        Width = 260.787570000000000000
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Width = 258.897637795276000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 76.370130000000000000
          Top = 1.338590000000011000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = frxdbParcelaUnica
          DataSetName = 'frxDBDatasetParcelasNFCeUnica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR R$')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 168.968447800000000000
          Top = 1.338590000000011000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          DataSet = frxdbParcelaUnica
          DataSetName = 'frxDBDatasetParcelasNFCeUnica'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetParcelasNFCeUnica."VALOR_DOCUMENTO">,Parcelas)' +
              ']')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 66.677180000000030000
          Width = 258.897637800000000000
          Height = 64.401165260000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '.'
            ''
            ''
            '__________________________________________ '
            'Assinatura '
            ''
            ''
            '.')
          ParentFont = False
        end
      end
    end
  end
  object fdqryIMP_NFCe: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    lpad(tb_nota_fiscal.nf_numero, 6, '#39'0'#39') as nf_numero,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,    '
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    (select'
      
        '       sum ((select coalesce(valor_aberto, 0) from sp_recebiment' +
        'o_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curr' +
        'ent_date))) as VALOR_ABERTO'
      '     from tb_recebimento'
      '     where'
      '        ('
      '           (tb_recebimento.rec_empresa = :nf_empresa)'
      '        and'
      
        '           (tb_recebimento.rec_cliente = tb_nota_fiscal.nf_clien' +
        'te)'
      '        and'
      '           (tb_recebimento.rec_aberto = '#39'S'#39')'
      '        and'
      '           (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '        )'
      '    ) as cli_valor_aberto'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_nota_fiscal.nf_empresa = t' +
        'b_vendedor.vdr_empresa) and (tb_nota_fiscal.nf_vendedor = tb_ven' +
        'dedor.vdr_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 561
    Top = 116
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_NFCeNF_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryIMP_NFCeNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryIMP_NFCeNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryIMP_NFCeCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_NFCeCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMP_NFCeCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryIMP_NFCeCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryIMP_NFCeCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_NFCeCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_NFCeCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_NFCeCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMP_NFCeCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_NFCeCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_NFCeCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_NFCeCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_NFCeEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryIMP_NFCeVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_NFCeCLI_VALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_VALOR_ABERTO'
      Origin = 'CLI_VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxDBDtsCupom: TfrxDBDataset
    UserName = 'frxDBDtsNFCe'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NF_NUMERO=NF_NUMERO'
      'NF_DT_LANCAMENTO=NF_DT_LANCAMENTO'
      'NF_CLIENTE=NF_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_TIPO_PESSOA=CLI_TIPO_PESSOA'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_CELULAR=CLI_CELULAR'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'CLI_VALOR_ABERTO=CLI_VALOR_ABERTO')
    DataSet = fdqryIMP_NFCe
    BCDToCurrency = False
    DataSetOptions = []
    Left = 561
    Top = 163
  end
  object frxdbdtstParcelas: TfrxDBDataset
    UserName = 'frxDBDatasetParcelasNFCe'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_EMPRESA=REC_EMPRESA'
      'REC_STATUS=REC_STATUS'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'REC_VALOR=REC_VALOR'
      'REC_VALOR_DESCONTO=REC_VALOR_DESCONTO'
      'REC_BOLETO=REC_BOLETO'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM')
    DataSet = fdqryIMP_PROMISSORIA_NFCE
    BCDToCurrency = False
    DataSetOptions = []
    Left = 561
    Top = 310
  end
  object fdqryIMP_PROMISSORIA_NFCE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNFCe
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'NF.EMIT'#39')'
      '   and '
      '      (tb_recebimento.rec_documento = :rec_documento)'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 561
    Top = 261
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'REC_DOCUMENTO'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryIMP_PROMISSORIA_NFCEREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PROMISSORIA_NFCEVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIA_NFCEVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PROMISSORIA_NFCEREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object frxdbParcelaUnica: TfrxDBDataset
    UserName = 'frxDBDatasetParcelasNFCeUnica'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_EMPRESA=REC_EMPRESA'
      'REC_STATUS=REC_STATUS'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'REC_VALOR=REC_VALOR'
      'REC_VALOR_DESCONTO=REC_VALOR_DESCONTO'
      'REC_BOLETO=REC_BOLETO'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM')
    DataSet = fdqryIMP_PROMISSORIAS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 561
    Top = 358
  end
end
