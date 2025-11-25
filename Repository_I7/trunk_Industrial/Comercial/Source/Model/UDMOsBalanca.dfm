object DMOSBalanca: TDMOSBalanca
  OldCreateOrder = False
  Height = 436
  Width = 856
  object fdtrnsOSBalanca: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 19
  end
  object fdqryTB_OS_BALANCA: TFDQuery
    OnCalcFields = fdqryTB_OS_BALANCACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOSBalanca
    SQL.Strings = (
      'select '
      '    tb_os_balanca.osb_empresa,'
      '    tb_os_balanca.osb_id,'
      '    tb_os_balanca.osb_status,'
      '    tb_os_balanca.osb_dt_emissao,'
      '    tb_os_balanca.osb_dt_fechamento,'
      '    tb_os_balanca.osb_dt_faturamento,'
      '    tb_os_balanca.osb_dt_lancamento,'
      '    tb_os_balanca.osb_forma_pagto,'
      '    tb_os_balanca.osb_tecnico,'
      '    tb_os_balanca.osb_grupo_produto,'
      '    tb_os_balanca.osb_marca_produto,'
      '    tb_os_balanca.osb_carga,'
      '    tb_os_balanca.osb_nr_inmetro,'
      '    tb_os_balanca.osb_nr_serie,'
      '    tb_os_balanca.osb_nosso_lacre,'
      '    tb_os_balanca.osb_lacre_azul,'
      '    tb_os_balanca.osb_cliente,'
      '    tb_os_balanca.osb_valor_servico,'
      '    tb_os_balanca.osb_valor_pecas,'
      '    tb_os_balanca.osb_valor_desconto,'
      '    tb_os_balanca.osb_desconto,'
      '    tb_os_balanca.osb_valor_total,'
      '    tb_os_balanca.osb_descricao_servicos,'
      '    tb_os_balanca.osb_observacao,'
      '    tb_os_balanca.osb_acessorios,'
      '    tb_os_balanca.osb_desfeitos,'
      '    tb_os_balanca.osb_caixa,'
      '    tb_os_balanca.osb_valor_recebido_dinheiro,'
      '    tb_os_balanca.osb_valor_recebido_cartao,'
      '    tb_os_balanca.osb_valor_recebido_credito,'
      '    tb_os_balanca.osb_valor_recebido_cheque,'
      '    tb_os_balanca.osb_valor_total_recebido,'
      '    tb_os_balanca.osb_garantia'
      'from tb_os_balanca'
      'where '
      '   ('
      '      (tb_os_balanca.osb_empresa = :osb_empresa)'
      '   and '
      '      (tb_os_balanca.osb_id = :osb_id)'
      '   )')
    Left = 80
    Top = 91
    ParamData = <
      item
        Name = 'OSB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OSB_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_OS_BALANCAOSB_EMPRESA: TIntegerField
      FieldName = 'OSB_EMPRESA'
      Origin = 'OSB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_OS_BALANCAOSB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OSB_ID'
      Origin = 'OSB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_OS_BALANCAOSB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OSB_STATUS'
      Origin = 'OSB_STATUS'
      Size = 1
    end
    object fdqryTB_OS_BALANCAOSB_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OSB_DT_EMISSAO'
      Origin = 'OSB_DT_EMISSAO'
    end
    object fdqryTB_OS_BALANCAOSB_DT_FATURAMENTO: TDateField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'OSB_DT_FATURAMENTO'
      Origin = 'OSB_DT_FATURAMENTO'
    end
    object fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO: TDateField
      DisplayLabel = 'Dt. Fechamento'
      FieldName = 'OSB_DT_FECHAMENTO'
      Origin = 'OSB_DT_FECHAMENTO'
    end
    object fdqryTB_OS_BALANCAOSB_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'OSB_FORMA_PAGTO'
      Origin = 'OSB_FORMA_PAGTO'
    end
    object fdqryTB_OS_BALANCAOSB_TECNICO: TIntegerField
      DisplayLabel = 'T'#233'cnico'
      FieldName = 'OSB_TECNICO'
      Origin = 'OSB_TECNICO'
    end
    object fdqryTB_OS_BALANCAOSB_GRUPO_PRODUTO: TIntegerField
      DisplayLabel = 'Grupo Produto'
      FieldName = 'OSB_GRUPO_PRODUTO'
      Origin = 'OSB_GRUPO_PRODUTO'
    end
    object fdqryTB_OS_BALANCAOSB_MARCA_PRODUTO: TIntegerField
      DisplayLabel = 'Marca Produto'
      FieldName = 'OSB_MARCA_PRODUTO'
      Origin = 'OSB_MARCA_PRODUTO'
    end
    object fdqryTB_OS_BALANCAOSB_CARGA: TBCDField
      DisplayLabel = 'Carga'
      FieldName = 'OSB_CARGA'
      Origin = 'OSB_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_NR_INMETRO: TStringField
      DisplayLabel = 'Nr Inmetro'
      FieldName = 'OSB_NR_INMETRO'
      Origin = 'OSB_NR_INMETRO'
    end
    object fdqryTB_OS_BALANCAOSB_NR_SERIE: TStringField
      DisplayLabel = 'Nr S'#233'rie'
      FieldName = 'OSB_NR_SERIE'
      Origin = 'OSB_NR_SERIE'
    end
    object fdqryTB_OS_BALANCAOSB_NOSSO_LACRE: TStringField
      DisplayLabel = 'Nosso Lacre'
      FieldName = 'OSB_NOSSO_LACRE'
      Origin = 'OSB_NOSSO_LACRE'
    end
    object fdqryTB_OS_BALANCAOSB_LACRE_AZUL: TStringField
      DisplayLabel = 'Lacre Azul'
      FieldName = 'OSB_LACRE_AZUL'
      Origin = 'OSB_LACRE_AZUL'
    end
    object fdqryTB_OS_BALANCAOSB_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'OSB_CLIENTE'
      Origin = 'OSB_CLIENTE'
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_SERVICO: TBCDField
      DisplayLabel = 'Valor Servi'#231'o'
      FieldName = 'OSB_VALOR_SERVICO'
      Origin = 'OSB_VALOR_SERVICO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_PECAS: TBCDField
      DisplayLabel = 'Valor Pe'#231'as'
      FieldName = 'OSB_VALOR_PECAS'
      Origin = 'OSB_VALOR_PECAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'OSB_VALOR_DESCONTO'
      Origin = 'OSB_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'OSB_DESCONTO'
      Origin = 'OSB_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OSB_VALOR_TOTAL'
      Origin = 'OSB_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_DESCRICAO_SERVICOS: TStringField
      DisplayLabel = 'Descri'#231#227'o Servi'#231'os'
      FieldName = 'OSB_DESCRICAO_SERVICOS'
      Origin = 'OSB_DESCRICAO_SERVICOS'
      Size = 1000
    end
    object fdqryTB_OS_BALANCAOSB_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OSB_OBSERVACAO'
      Origin = 'OSB_OBSERVACAO'
      Size = 1000
    end
    object fdqryTB_OS_BALANCAOSB_ACESSORIOS: TStringField
      DisplayLabel = 'Acessorios que vieram'
      FieldName = 'OSB_ACESSORIOS'
      Origin = 'OSB_ACESSORIOS'
      Size = 1000
    end
    object fdqryTB_OS_BALANCAOSB_DESFEITOS: TStringField
      DisplayLabel = 'Defeitos Apresentados'
      FieldName = 'OSB_DESFEITOS'
      Origin = 'OSB_DESFEITOS'
      Size = 1000
    end
    object fdqryTB_OS_BALANCAOSB_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'OSB_DT_LANCAMENTO'
      Origin = 'OSB_DT_LANCAMENTO'
    end
    object fdqryTB_OS_BALANCAFC_VALOR_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_OS_BALANCAFC_VALOR_RECEBER_APRAZO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_OS_BALANCAFC_VALOR_RECEBIDO_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_OS_BALANCAFC_TOTAL_FINANCEIRO: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_FINANCEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_OS_BALANCAFC_TOTAL_PECAS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PECAS'
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Recebido Dinheiro'
      FieldName = 'OSB_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'OSB_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Recebido Cart'#227'o'
      FieldName = 'OSB_VALOR_RECEBIDO_CARTAO'
      Origin = 'OSB_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CREDITO: TBCDField
      DisplayLabel = 'Valor Recebido Cr'#233'sito'
      FieldName = 'OSB_VALOR_RECEBIDO_CREDITO'
      Origin = 'OSB_VALOR_RECEBIDO_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Valor Recebido Cheque'
      FieldName = 'OSB_VALOR_RECEBIDO_CHEQUE'
      Origin = 'OSB_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'OSB_CAIXA'
      Origin = 'OSB_CAIXA'
    end
    object fdqryTB_OS_BALANCAOSB_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'OSB_VALOR_TOTAL_RECEBIDO'
      Origin = 'OSB_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_OS_BALANCAOSB_GARANTIA: TStringField
      FieldName = 'OSB_GARANTIA'
      Origin = 'OSB_GARANTIA'
      Size = 1
    end
  end
  object dsTB_OS_BALANCA: TDataSource
    DataSet = fdqryTB_OS_BALANCA
    Left = 80
    Top = 139
  end
  object fdqryLISTA_OS_BALANCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOSBalanca
    SQL.Strings = (
      'select '
      '    tb_os_balanca.osb_empresa,'
      
        '    (current_date - tb_os_balanca.osb_dt_emissao) as osb_dias_se' +
        'rv,'
      '    tb_os_balanca.osb_id,'
      '    tb_os_balanca.osb_status,'
      '    tb_os_balanca.osb_dt_emissao,'
      '    tb_os_balanca.osb_dt_fechamento,'
      '    tb_os_balanca.osb_dt_faturamento,'
      '    tb_os_balanca.osb_forma_pagto,'
      '    tb_os_balanca.osb_tecnico,'
      '    tb_os_balanca.osb_grupo_produto,'
      '    tb_os_balanca.osb_marca_produto,'
      '    tb_os_balanca.osb_carga,'
      '    tb_os_balanca.osb_nr_inmetro,'
      '    tb_os_balanca.osb_nr_serie,'
      '    tb_os_balanca.osb_nosso_lacre,'
      '    tb_os_balanca.osb_lacre_azul,'
      '    tb_os_balanca.osb_cliente,'
      '    tb_os_balanca.osb_valor_servico,'
      '    tb_os_balanca.osb_valor_pecas,'
      '    tb_os_balanca.osb_valor_desconto,'
      '    tb_os_balanca.osb_desconto,'
      '    tb_os_balanca.osb_valor_total,'
      '    tb_os_balanca.osb_descricao_servicos,'
      '    tb_os_balanca.osb_observacao,'
      '    tb_os_balanca.osb_acessorios,'
      '    tb_os_balanca.osb_desfeitos,'
      '    tb_tecnico.tec_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_forma_pagto.fpg_descricao,'
      '    coalesce(tb_os_balanca.osb_garantia, '#39'N'#39') osb_garantia,'
      '    tb_forma_pagto.fpg_especie_moeda'
      'from tb_os_balanca'
      
        '   left outer join tb_tecnico on (tb_os_balanca.osb_empresa = tb' +
        '_tecnico.tec_empresa) and (tb_os_balanca.osb_tecnico = tb_tecnic' +
        'o.tec_id)'
      
        '   left outer join tb_cliente on (tb_os_balanca.osb_empresa = tb' +
        '_cliente.cli_empresa) and (tb_os_balanca.osb_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_forma_pagto on (tb_os_balanca.osb_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_os_balanca.osb_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_os_balanca.osb_empresa = :osb_empresa)'
      '     and'
      '      (tb_os_balanca.osb_status in ('#39'A'#39', '#39'E'#39'))'
      '   )'
      'order by tb_os_balanca.osb_id desc')
    Left = 239
    Top = 91
    ParamData = <
      item
        Name = 'OSB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_OS_BALANCAOSB_EMPRESA: TIntegerField
      FieldName = 'OSB_EMPRESA'
      Origin = 'OSB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OS_BALANCAOSB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'OSB_ID'
      Origin = 'OSB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OS_BALANCAOSB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'OSB_STATUS'
      Origin = 'OSB_STATUS'
      Size = 1
    end
    object fdqryLISTA_OS_BALANCAOSB_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'OSB_DT_EMISSAO'
      Origin = 'OSB_DT_EMISSAO'
    end
    object fdqryLISTA_OS_BALANCAOSB_DT_FECHAMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Fechamento'
      FieldName = 'OSB_DT_FECHAMENTO'
      Origin = 'OSB_DT_FECHAMENTO'
    end
    object fdqryLISTA_OS_BALANCAOSB_DT_FATURAMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'OSB_DT_FATURAMENTO'
      Origin = 'OSB_DT_FATURAMENTO'
    end
    object fdqryLISTA_OS_BALANCAOSB_FORMA_PAGTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'OSB_FORMA_PAGTO'
      Origin = 'OSB_FORMA_PAGTO'
    end
    object fdqryLISTA_OS_BALANCAOSB_TECNICO: TIntegerField
      DisplayLabel = 'T'#233'cnico'
      FieldName = 'OSB_TECNICO'
      Origin = 'OSB_TECNICO'
    end
    object fdqryLISTA_OS_BALANCAOSB_GRUPO_PRODUTO: TIntegerField
      DisplayLabel = 'Grupo Produto'
      FieldName = 'OSB_GRUPO_PRODUTO'
      Origin = 'OSB_GRUPO_PRODUTO'
    end
    object fdqryLISTA_OS_BALANCAOSB_MARCA_PRODUTO: TIntegerField
      DisplayLabel = 'Marca Produto'
      FieldName = 'OSB_MARCA_PRODUTO'
      Origin = 'OSB_MARCA_PRODUTO'
    end
    object fdqryLISTA_OS_BALANCAOSB_CARGA: TBCDField
      DisplayLabel = 'Carga'
      FieldName = 'OSB_CARGA'
      Origin = 'OSB_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OS_BALANCAOSB_NR_INMETRO: TStringField
      DisplayLabel = 'Nr Inmetro'
      FieldName = 'OSB_NR_INMETRO'
      Origin = 'OSB_NR_INMETRO'
    end
    object fdqryLISTA_OS_BALANCAOSB_NR_SERIE: TStringField
      DisplayLabel = 'Nr S'#233'rie'
      FieldName = 'OSB_NR_SERIE'
      Origin = 'OSB_NR_SERIE'
    end
    object fdqryLISTA_OS_BALANCAOSB_NOSSO_LACRE: TStringField
      DisplayLabel = 'Nosso Lacre'
      FieldName = 'OSB_NOSSO_LACRE'
      Origin = 'OSB_NOSSO_LACRE'
    end
    object fdqryLISTA_OS_BALANCAOSB_LACRE_AZUL: TStringField
      DisplayLabel = 'Lacre Azul'
      FieldName = 'OSB_LACRE_AZUL'
      Origin = 'OSB_LACRE_AZUL'
    end
    object fdqryLISTA_OS_BALANCAOSB_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'OSB_CLIENTE'
      Origin = 'OSB_CLIENTE'
    end
    object fdqryLISTA_OS_BALANCAOSB_VALOR_SERVICO: TBCDField
      DisplayLabel = 'Valor Servi'#231'o'
      FieldName = 'OSB_VALOR_SERVICO'
      Origin = 'OSB_VALOR_SERVICO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OS_BALANCAOSB_VALOR_PECAS: TBCDField
      DisplayLabel = 'Valor Pe'#231'as'
      FieldName = 'OSB_VALOR_PECAS'
      Origin = 'OSB_VALOR_PECAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OS_BALANCAOSB_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'OSB_VALOR_DESCONTO'
      Origin = 'OSB_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OS_BALANCAOSB_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'OSB_DESCONTO'
      Origin = 'OSB_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OS_BALANCAOSB_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OSB_VALOR_TOTAL'
      Origin = 'OSB_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OS_BALANCAOSB_DESCRICAO_SERVICOS: TStringField
      DisplayLabel = 'Descri'#231#227'o Servi'#231'os'
      FieldName = 'OSB_DESCRICAO_SERVICOS'
      Origin = 'OSB_DESCRICAO_SERVICOS'
      Size = 1000
    end
    object fdqryLISTA_OS_BALANCAOSB_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OSB_OBSERVACAO'
      Origin = 'OSB_OBSERVACAO'
      Size = 1000
    end
    object fdqryLISTA_OS_BALANCAOSB_ACESSORIOS: TStringField
      DisplayLabel = 'Acessorios que vieram'
      FieldName = 'OSB_ACESSORIOS'
      Origin = 'OSB_ACESSORIOS'
      Size = 1000
    end
    object fdqryLISTA_OS_BALANCAOSB_DESFEITOS: TStringField
      DisplayLabel = 'Defeitos Apresentados'
      FieldName = 'OSB_DESFEITOS'
      Origin = 'OSB_DESFEITOS'
      Size = 1000
    end
    object fdqryLISTA_OS_BALANCATEC_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Tecnico'
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_OS_BALANCACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_OS_BALANCAFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_OS_BALANCAOSB_GARANTIA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Garantia'
      FieldName = 'OSB_GARANTIA'
      Origin = 'OSB_GARANTIA'
      Size = 1
    end
    object fdqryLISTA_OS_BALANCAOSB_DIAS_SERV: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'OSB_DIAS_SERV'
      Origin = 'OSB_DIAS_SERV'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_OS_BALANCAFPG_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_OS_BALANCA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_OS_BALANCA
    Left = 239
    Top = 139
  end
  object fdqryTB_OS_BALANCA_PECA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOSBalanca
    SQL.Strings = (
      'select '
      '    tb_os_balanca_peca.osp_empresa,'
      '    tb_os_balanca_peca.osp_os_balanca,'
      '    tb_os_balanca_peca.osp_sequencia,'
      '    tb_os_balanca_peca.osp_produto,'
      '    tb_os_balanca_peca.osp_valor_unitario,'
      '    tb_os_balanca_peca.osp_quantidade,'
      '    tb_os_balanca_peca.osp_valor_total'
      'from tb_os_balanca_peca'
      'where '
      '   ('
      '      (tb_os_balanca_peca.osp_empresa = :osp_empresa)'
      '   and '
      '      (tb_os_balanca_peca.osp_os_balanca = :osp_os_balanca)'
      '   and '
      '      (tb_os_balanca_peca.osp_sequencia = :osp_sequencia)'
      '   )')
    Left = 80
    Top = 186
    ParamData = <
      item
        Name = 'OSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OSP_OS_BALANCA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OSP_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_OS_BALANCA_PECAOSP_EMPRESA: TIntegerField
      FieldName = 'OSP_EMPRESA'
      Origin = 'OSP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_OS_BALANCA_PECAOSP_OS_BALANCA: TIntegerField
      DisplayLabel = 'O.S Balan'#231'a'
      FieldName = 'OSP_OS_BALANCA'
      Origin = 'OSP_OS_BALANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_OS_BALANCA_PECAOSP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequencia'
      FieldName = 'OSP_SEQUENCIA'
      Origin = 'OSP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_OS_BALANCA_PECAOSP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OSP_PRODUTO'
      Origin = 'OSP_PRODUTO'
    end
    object fdqryTB_OS_BALANCA_PECAOSP_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'OSP_VALOR_UNITARIO'
      Origin = 'OSP_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_OS_BALANCA_PECAOSP_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OSP_QUANTIDADE'
      Origin = 'OSP_QUANTIDADE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryTB_OS_BALANCA_PECAOSP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OSP_VALOR_TOTAL'
      Origin = 'OSP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_OS_BALANCA_PECA: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_OS_BALANCA_PECA
    Left = 80
    Top = 234
  end
  object fdqryLISTA_OS_BALANCA_PECA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOSBalanca
    SQL.Strings = (
      'select '
      '    tb_os_balanca_peca.osp_empresa,'
      '    tb_os_balanca_peca.osp_os_balanca,'
      '    tb_os_balanca_peca.osp_sequencia,'
      '    tb_os_balanca_peca.osp_produto,'
      '    tb_os_balanca_peca.osp_valor_unitario,'
      '    tb_os_balanca_peca.osp_quantidade,'
      '    tb_os_balanca_peca.osp_valor_total,'
      '    tb_produto.prd_descricao'
      'from tb_os_balanca_peca'
      
        '   left outer join tb_produto on (tb_os_balanca_peca.osp_empresa' +
        ' = tb_produto.prd_empresa) and (tb_os_balanca_peca.osp_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_os_balanca_peca.osp_empresa = :osp_empresa)'
      '   and '
      '      (tb_os_balanca_peca.osp_os_balanca = :osp_os_balanca)'
      '   )'
      'order by tb_os_balanca_peca.osp_sequencia')
    Left = 239
    Top = 186
    ParamData = <
      item
        Name = 'OSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OSP_OS_BALANCA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_OS_BALANCA_PECAOSP_EMPRESA: TIntegerField
      FieldName = 'OSP_EMPRESA'
      Origin = 'OSP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OS_BALANCA_PECAOSP_OS_BALANCA: TIntegerField
      DisplayLabel = 'O.S Balan'#231'a'
      FieldName = 'OSP_OS_BALANCA'
      Origin = 'OSP_OS_BALANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OS_BALANCA_PECAOSP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequencia'
      FieldName = 'OSP_SEQUENCIA'
      Origin = 'OSP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_OS_BALANCA_PECAOSP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'OSP_PRODUTO'
      Origin = 'OSP_PRODUTO'
    end
    object fdqryLISTA_OS_BALANCA_PECAOSP_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'OSP_VALOR_UNITARIO'
      Origin = 'OSP_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_OS_BALANCA_PECAOSP_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'OSP_QUANTIDADE'
      Origin = 'OSP_QUANTIDADE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_OS_BALANCA_PECAOSP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'OSP_VALOR_TOTAL'
      Origin = 'OSP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_OS_BALANCA_PECAPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Pe'#231'a'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_OS_BALANCA_PECA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_OS_BALANCA_PECA
    Left = 239
    Top = 234
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOSBalanca
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and (tb_cheque_rec' +
        'ebido.chr_numero_agencia = tb_cheque_emitente.emt_agencia) and (' +
        'tb_cheque_recebido.chr_numero_conta = tb_cheque_emitente.emt_con' +
        'ta)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_origem = '#39'O.S BALANCA'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :ordem_servico)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 410
    Top = 186
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORDEM_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOSBalanca
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor,    '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'O.S BALANCA'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :ordem_servico)'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 410
    Top = 91
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORDEM_SERVICO'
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
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 410
    Top = 234
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 410
    Top = 139
  end
  object fdqryIMP_OS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOSBalanca
    SQL.Strings = (
      'select '
      '    tb_os_balanca.osb_empresa,'
      '    Lpad(tb_os_balanca.osb_id, 6, '#39'0'#39') as osb_id,'
      '    tb_os_balanca.osb_status,'
      '    tb_os_balanca.osb_dt_emissao,'
      '    tb_os_balanca.osb_dt_fechamento,'
      '    tb_os_balanca.osb_dt_faturamento,'
      '    tb_os_balanca.osb_forma_pagto,'
      '    tb_os_balanca.osb_tecnico,'
      '    tb_os_balanca.osb_grupo_produto,'
      '    tb_os_balanca.osb_marca_produto,'
      '    tb_os_balanca.osb_carga,'
      '    tb_os_balanca.osb_nr_inmetro,'
      '    tb_os_balanca.osb_nr_serie,'
      '    tb_os_balanca.osb_nosso_lacre,'
      '    tb_os_balanca.osb_lacre_azul,'
      '    tb_os_balanca.osb_cliente,'
      '    tb_os_balanca.osb_valor_servico,'
      '    tb_os_balanca.osb_valor_pecas,'
      '    tb_os_balanca.osb_valor_desconto,'
      '    tb_os_balanca.osb_desconto,'
      '    tb_os_balanca.osb_valor_total,'
      '    tb_os_balanca.osb_descricao_servicos,'
      '    tb_os_balanca.osb_observacao,'
      '    tb_os_balanca.osb_acessorios,'
      '    tb_os_balanca.osb_desfeitos,'
      '    tb_tecnico.tec_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_email,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao'
      'from tb_os_balanca'
      
        '   left outer join tb_tecnico on (tb_os_balanca.osb_empresa = tb' +
        '_tecnico.tec_empresa) and (tb_os_balanca.osb_tecnico = tb_tecnic' +
        'o.tec_id)'
      
        '   left outer join tb_cliente on (tb_os_balanca.osb_empresa = tb' +
        '_cliente.cli_empresa) and (tb_os_balanca.osb_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_forma_pagto on (tb_os_balanca.osb_empresa ' +
        '= tb_forma_pagto.fpg_empresa) and (tb_os_balanca.osb_forma_pagto' +
        ' = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_prod_grupo on (tb_os_balanca.osb_empresa =' +
        ' tb_prod_grupo.pgru_empresa) and (tb_os_balanca.osb_grupo_produt' +
        'o = tb_prod_grupo.pgru_id)'
      
        '   left outer join tb_prod_marca on (tb_os_balanca.osb_empresa =' +
        ' tb_prod_marca.pmar_empresa) and (tb_os_balanca.osb_marca_produt' +
        'o = tb_prod_marca.pmar_id)'
      'where '
      '   ('
      '      (tb_os_balanca.osb_empresa = :osb_empresa)'
      '     and'
      '      (tb_os_balanca.osb_id = :osb_id)'
      '   )')
    Left = 555
    Top = 91
    ParamData = <
      item
        Name = 'OSB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OSB_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_OSOSB_EMPRESA: TIntegerField
      FieldName = 'OSB_EMPRESA'
      Origin = 'OSB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_OSOSB_STATUS: TStringField
      FieldName = 'OSB_STATUS'
      Origin = 'OSB_STATUS'
      Size = 1
    end
    object fdqryIMP_OSOSB_DT_EMISSAO: TDateField
      FieldName = 'OSB_DT_EMISSAO'
      Origin = 'OSB_DT_EMISSAO'
    end
    object fdqryIMP_OSOSB_DT_FECHAMENTO: TDateField
      FieldName = 'OSB_DT_FECHAMENTO'
      Origin = 'OSB_DT_FECHAMENTO'
    end
    object fdqryIMP_OSOSB_DT_FATURAMENTO: TDateField
      FieldName = 'OSB_DT_FATURAMENTO'
      Origin = 'OSB_DT_FATURAMENTO'
    end
    object fdqryIMP_OSOSB_FORMA_PAGTO: TIntegerField
      FieldName = 'OSB_FORMA_PAGTO'
      Origin = 'OSB_FORMA_PAGTO'
    end
    object fdqryIMP_OSOSB_TECNICO: TIntegerField
      FieldName = 'OSB_TECNICO'
      Origin = 'OSB_TECNICO'
    end
    object fdqryIMP_OSOSB_GRUPO_PRODUTO: TIntegerField
      FieldName = 'OSB_GRUPO_PRODUTO'
      Origin = 'OSB_GRUPO_PRODUTO'
    end
    object fdqryIMP_OSOSB_MARCA_PRODUTO: TIntegerField
      FieldName = 'OSB_MARCA_PRODUTO'
      Origin = 'OSB_MARCA_PRODUTO'
    end
    object fdqryIMP_OSOSB_CARGA: TBCDField
      FieldName = 'OSB_CARGA'
      Origin = 'OSB_CARGA'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_OSOSB_NR_INMETRO: TStringField
      FieldName = 'OSB_NR_INMETRO'
      Origin = 'OSB_NR_INMETRO'
    end
    object fdqryIMP_OSOSB_NR_SERIE: TStringField
      FieldName = 'OSB_NR_SERIE'
      Origin = 'OSB_NR_SERIE'
    end
    object fdqryIMP_OSOSB_NOSSO_LACRE: TStringField
      FieldName = 'OSB_NOSSO_LACRE'
      Origin = 'OSB_NOSSO_LACRE'
    end
    object fdqryIMP_OSOSB_LACRE_AZUL: TStringField
      FieldName = 'OSB_LACRE_AZUL'
      Origin = 'OSB_LACRE_AZUL'
    end
    object fdqryIMP_OSOSB_CLIENTE: TIntegerField
      FieldName = 'OSB_CLIENTE'
      Origin = 'OSB_CLIENTE'
    end
    object fdqryIMP_OSOSB_VALOR_SERVICO: TBCDField
      FieldName = 'OSB_VALOR_SERVICO'
      Origin = 'OSB_VALOR_SERVICO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_OSOSB_VALOR_PECAS: TBCDField
      FieldName = 'OSB_VALOR_PECAS'
      Origin = 'OSB_VALOR_PECAS'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_OSOSB_VALOR_DESCONTO: TBCDField
      FieldName = 'OSB_VALOR_DESCONTO'
      Origin = 'OSB_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_OSOSB_DESCONTO: TBCDField
      FieldName = 'OSB_DESCONTO'
      Origin = 'OSB_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_OSOSB_VALOR_TOTAL: TBCDField
      FieldName = 'OSB_VALOR_TOTAL'
      Origin = 'OSB_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_OSOSB_DESCRICAO_SERVICOS: TStringField
      FieldName = 'OSB_DESCRICAO_SERVICOS'
      Origin = 'OSB_DESCRICAO_SERVICOS'
      Size = 1000
    end
    object fdqryIMP_OSOSB_OBSERVACAO: TStringField
      FieldName = 'OSB_OBSERVACAO'
      Origin = 'OSB_OBSERVACAO'
      Size = 1000
    end
    object fdqryIMP_OSOSB_ACESSORIOS: TStringField
      FieldName = 'OSB_ACESSORIOS'
      Origin = 'OSB_ACESSORIOS'
      Size = 1000
    end
    object fdqryIMP_OSOSB_DESFEITOS: TStringField
      FieldName = 'OSB_DESFEITOS'
      Origin = 'OSB_DESFEITOS'
      Size = 1000
    end
    object fdqryIMP_OSTEC_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_OSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_OSFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_OSOSB_ID: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OSB_ID'
      Origin = 'OSB_ID'
      ProviderFlags = [pfInKey]
      ReadOnly = True
      Size = 6
    end
    object fdqryIMP_OSCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_OSCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_OSCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMP_OSCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_OSCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_OSCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_OSCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMP_OSCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryIMP_OSCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryIMP_OSCLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMP_OSPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_OSPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxIMP_OS: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45294.438694560190000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '//  if Frac(<Line> / 2) = 0.5 then'
      '//   mmoLinha.Color := $00EBEBEB'
      '//  else'
      '//   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 555
    Top = 282
    Datasets = <
      item
        DataSet = frxdbdtstIMP_OS
        DataSetName = 'frxDBDatasetIMP_OS'
      end
      item
        DataSet = frxdbdtstIMP_OS_PECAS
        DataSetName = 'frxDBDatasetIMP_OS_PECAS'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vEndEmpresa'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelOSBalanca: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 180.677180000000000000
        Top = 540.472790000000000000
        Width = 755.905999999999900000
        object Memo4: TfrxMemoView
          Top = 160.000000000000000000
          Width = 638.740570000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 160.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 1.000000000000000000
          Top = 1.865800000000036000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '*** Resumo Totalizador ***')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 1.000000000000000000
          Top = 24.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Pe'#231'as')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 190.000000000000000000
          Top = 24.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Desconto')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 379.000000000000000000
          Top = 24.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Servi'#231'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 568.000000000000000000
          Top = 24.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 1.000000000000000000
          Top = 50.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_VALOR_PECAS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 190.000000000000000000
          Top = 50.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_VALOR_DESCONTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 379.000000000000000000
          Top = 50.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_VALOR_SERVICO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 568.000000000000000000
          Top = 50.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Align = baWidth
          Top = 91.282807950000010000
          Width = 755.905999999999900000
          Height = 64.252010000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            
              'Servi'#231'os realizados nas depend'#234'ncias de nossa empresa (Autoriza'#231 +
              #227'o N'#186' 20000378), conforme portaria N'#186' 65/2015'
            
              'T'#233'cnico respons'#225'vel: Jorge Parma Monteze     CPF: 746.529.316-20' +
              '     C.I.: M-5.279.398 ')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.897650000000000000
        Top = 457.323130000000000000
        Width = 755.905999999999900000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstIMP_OS_PECAS
        DataSetName = 'frxDBDatasetIMP_OS_PECAS'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.905999999999900000
          Height = 22.897650000000000000
          AllowExpressions = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object frxDBDatasetIMP_OS_PECASPRD_DESCRICAO: TfrxMemoView
          Left = 93.000000000000000000
          Top = 2.015460000000019000
          Width = 417.259781500000000000
          Height = 18.897650000000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."PRD_DESCRICAO"]')
        end
        object frxDBDatasetIMP_OS_PECASOSP_QUANTIDADE: TfrxMemoView
          Left = 512.000000000000000000
          Top = 2.015459999999905000
          Width = 75.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."OSP_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object frxDBDatasetIMP_OS_PECASOSP_QUANTIDADE1: TfrxMemoView
          Left = 587.000000000000000000
          Top = 2.015459999999905000
          Width = 67.275590550000000000
          Height = 18.897650000000000000
          DataField = 'OSP_QUANTIDADE'
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."OSP_QUANTIDADE"]')
          ParentFont = False
        end
        object frxDBDatasetIMP_OS_PECASOSP_VALOR_TOTAL: TfrxMemoView
          Left = 653.858690000000000000
          Top = 2.015459999999905000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'OSP_VALOR_TOTAL'
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."OSP_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 5.897650000000000000
          Top = 2.015460000000019000
          Width = 80.881611500000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."OSP_PRODUTO"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 310.047310000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo1: TfrxMemoView
          Top = 5.102350000000001000
          Width = 145.488250000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'OS N'#186' [frxDBDatasetIMP_OS."OSB_ID"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Align = baWidth
          Top = 69.102350000000000000
          Width = 502.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object frxDBDatasetIMP_OSOSB_DT_EMISSAO: TfrxMemoView
          Top = 38.102350000000000000
          Width = 145.370130000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: [frxDBDatasetIMP_OS."OSB_DT_EMISSAO"]')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Left = 502.000000000000000000
          Top = 1.102350000000001000
          Width = 253.000000000000000000
          Height = 165.661410000000000000
          Frame.Typ = [ftLeft]
          KeepAspectRatio = False
          Picture.Data = {
            0A544A504547496D61676524CD0100FFD8FFE000104A46494600010101000000
            000000FFDB004300030202020202030202020303030304060404040404080606
            050609080A0A090809090A0C0F0C0A0B0E0B09090D110D0E0F101011100A0C12
            131210130F101010FFDB00430103030304030408040408100B090B1010101010
            1010101010101010101010101010101010101010101010101010101010101010
            10101010101010101010101010FFC000110802D0040003012200021101031101
            FFC4001F0000010501010101010100000000000000000102030405060708090A
            0BFFC400B5100002010303020403050504040000017D01020300041105122131
            410613516107227114328191A1082342B1C11552D1F02433627282090A161718
            191A25262728292A3435363738393A434445464748494A535455565758595A63
            6465666768696A737475767778797A838485868788898A92939495969798999A
            A2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6
            D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301
            01010101010101010000000000000102030405060708090A0BFFC400B5110002
            0102040403040705040400010277000102031104052131061241510761711322
            328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728
            292A35363738393A434445464748494A535455565758595A636465666768696A
            737475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7
            A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3
            E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00FD3D
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            240E4D4325DDBC5F7E402B3B5AD516D108DD8C57CC5F18FF006C6F86DF0D75F3
            E119EF351D6BC418CB693A2DA9BAB94C8C8DC32154E307696DD820E30734A525
            15CD2764095F63EA67D6B4F4E1A6A6FF006EE9BFF3DABE0D9FF6E7D28126E7E1
            4FC50B7CF4F374151FCA5A8C7EDCBA337FABF863F131FF00DDD081FF00DAB5CF
            F5DC3357F691FBD17C92EC7DEADAFE9ABFF2DAA23E25D341C6FF00D6BE134FDA
            E7C7DADFFC89DFB367C52D501FBAF3692D047F8BA8751F9D4ABF183F6C0D4C79
            FA4FECA5790C5E979E2282373FF0160847E55E7E2388F27C1BB623174A1FE2A9
            05F9B2E387AD3F862DFC99F76C3AE58CDF764ABB1CF14A328E0D7C0CBFB5A7C4
            9F878EB3FC6CF801E2EF0A69C182C9AADA91A85A45CF5774550A3E858FA035F4
            D7C31F8BFE18F881A25AF887C2BAEDB6A7A7DC8FDDCF03E467BAB0EAAC3BA900
            8EE2BBF098DC363E9FB6C2548D48F78B525F7ABA339C254DDA4ACCF62A2AAD85
            E2DD4608393525DCE2088B935D4484F750C032EC2B3A7F13584070DFFA1579A7
            C59F8B7E1BF873E1DBEF13F8A7578AC34EB14DD2CCE7BF655039662780A3926B
            E65B3F1F7ED77F1D106BBF0A3C13A1782FC2F3FCF65A978B2493ED3791F5122C
            318628A4608CA107821CD7999AE7597E4743EB199568D286D7934AEFB2EEFC91
            A52A352B3E5A6AECFB9ADFC4765707E4FF00D0AB4A19E398650D7C16BF187F68
            7FD9FF0053B23FB46F87F44D47C257B3A5B1F15786DA468AC647385FB4C6E030
            42481BB6A8F4DC78AFB0BC21E25B7D4EDE2B8B79D258E550E8EAC0AB29190411
            D41ABCB335C16738758BCBEAC6A537D62EEAFDBC9F93D42A529D1972D456676D
            4522B0650C3BD0EC114B1ED5E81988F224632EC05539B58B283EF495CB78B7C5
            76DA3DACF7979751C10408D24B2C8E15111464B313C0000C926BE46D5BF6C2F1
            178DB54BAB0F80FF00083C4FF106DED2530CBA9C0A6D34FDE3B2CECAC0FE2173
            D464735CF89C5E1F054DD6C4CD420B772692FBDE8546129BB455D9F6DFFC249A
            6E71E67EB520F1069A467CDAF84DFE377ED6161FBDD4FF0064BD5DE3EB9B4D7A
            299C0FF7563627F4A60FDA83E368FDD1FD93FE25F9BE82CA4D9FF7D7978AF369
            71264B595E9E32935E5520FF00534787AD1DE0FEE67DD6FE25D353F8F3F8D317
            C53A6B1C6EFD6BE181F1D3F6A6D63E4D0FF64CD7D0B747D43578ED80FA878D7F
            9D48BE33FDBB47FA40FD9D74411F5F24F896D7CC23EBE762B9EAF17F0F507CB5
            71F453F3AB0FFE48A584AF2DA0FEE67DDB0EB3653FDC92AE248920CA3035F07E
            99FB61789FC03A95B699F1FF00E117893C0297120863D51C1BDD399CF6332280
            3E8BBF1DF8E6BEB2F05F8E74EF10D85AEA5A66A105DDA5DC6B2C13C12078E546
            190CAC38208EE2BDAC2E2F0F8EA4ABE166A707B38B4D3F9ABA31942507692B33
            D02A196EE0847CEE2A8DFEA891C1BC301C57827C72FDA4FC0DF076C22BAF156A
            AEB7178C63B2B0B54F3AEEEDFD238C75EA392428240CE48CF4376D5927BE4BE2
            0D3E1FBD27EB51A789F4E76DA1BF5AF86C7C7BFDA77C75997E1C7ECBDAEA5AC9
            F34577E21BF8F4EDCBD9BCA936F1DF873ED9A9535FFDBE6DCFDA5BE0F7826751
            CF911EB2AB27D3719B6E6BE6F11C63C3B84A9ECABE3A8C65D9D485D7AEBA7CCE
            88E13112578C1FDCCFBAE1D52D67FB8F56C10C320F15F23FC18FDA47C47AE78D
            1FE167C58F879A8F81BC6296A6F60B5B89967B6BF814E19E0994056C1EA067A1
            C13838FAA346BC1750039CF15EF61F1147174A35F0F35384B54D34D35DD35A33
            0945C1F2C9599A14C9678A2197602A3BCB94B688B31C5797FC47F8A1A1782B44
            BDF10F88757834FD3AC2332DC5C4CF85451FCC938000E49200049AD847A34DAF
            58C3F79FF5A853C4DA739C06FD6BE1B1FB4B7C74F8AA5AF3E047ECFF00ABEB1A
            3393E46B3AD5DA69D6F70A0FDE8D642A1D7DC3E7D81E2A55F12FEDEB69FE9327
            C13F085DA8E7C8835D8D243EDB9A6DB9AF9EC5F1764181ACF0F89C6D284D6E9D
            4826BD55F4F99D11C2D79AE68C1B5E8CFBB21D4ED67C6D7EB56810C320E457C7
            5F09FF006A5D52FF00C6B6BF0BFE2EFC3DD5FC01E2CBD467B082F984B69A8051
            96F227002B1E09C608EC189E2BEB0D0EF4DD4439CF15EDE1F1147174956C3CD4
            A12D534D34FD1AD1984A2E0ED25666AD472CF1C232ED8A27984319735E7DE36F
            1B586816175A8EA37D0DADB5AC6D34D34CE1122451966663C0000CE4D6C23B09
            FC47656E70E7F5A483C496339C27FE855F0D9F8E7F1F7E3BDFDC27ECDDE07B14
            F0E412B407C59E256786D2760707C8897E760083F300DE8554D17FE32FDB1FE0
            4C07C57F13BC3FE17F1CF852DBF79A9CDE186956F6C611F7A5D922A075519240
            53C0C9651923E72B717E4387C72CB6AE2E9AACDDB97995EFD9F44FC9EA742C25
            7943DA28BB1F7B43711CEB943525798FC2EF893A178F7C3BA778A3C39A9477BA
            6EA502CF6F321E194FA83C820E4107904107915E991B891038EE2BE8CE71D451
            4500145145001451450014514500145145001451450014514500148EEA832C71
            4D9A65850B31AE435EF1294610401A495CED444192C4F40077A00E966D62CE1F
            BEFF00AD403C49A6E71E67EB5E13F197E3C7C20F80B6F14BF19BC6F2C1AADD27
            9D6FE1DD2105C6A0E9D99D73B63538382E554E0E189045796F87FF006F9FD8F7
            C52DB6EBC53E35F07BE701B57D27CE43EFFE8A663FA8A00FB306BDA6919F3A8F
            EDDD37FE7B57CC517ED3BFB294A81E3FDA6F490A7901F4BB953F9100D3FF00E1
            A67F656FFA39DD1BFF0005B71FE1401F4D7F6EE9BFF3DA8FEDDD37FE7B57CCBF
            F0D33FB2B7FD1CEE8DFF0082DB8FF0A3FE1A67F656FF00A39DD1BFF05B71FE14
            01F4AC9E24D363FF009699FC69B1F89AC253853FAD7CA3AE7ED8FF00B1EF87A3
            692EBE386A1AECA8322DB48D12E77BFB0778FCBFCD85735E15FF00828C7ECAFA
            F78A2DFC3771A2F8E3C3B677728823D7350580C5131380F3224AE513D480D8EE
            00C9001F70C5A8DB4A321C0FC689351B38FEF4C2BC9B58D7753F0EEB4BA1C92F
            DA5E708F69243F30B98DFEE3263AE7A71DEA978DFE20780BE1EB456DF157E317
            85BC237B346255B0BBBC46BBD87A318836EC7B8047BD007B01D734E07066A4FE
            DDD37FE7B57CCF27ED31FB2C2B10FF00B4F6884FFB3A75C11FA537FE1A67F656
            FF00A39DD1BFF05B71FE1401F4D7F6EE9BFF003DA8FEDDD37FE7B57CCBFF000D
            33FB2B7FD1CEE8DFF82DB8FF000A3FE1A67F656FFA39DD1BFF0005B71FE1401F
            4D7F6EE9BFF3DAA293C49A6C7FF2D33F8D7CCEFF00B4FF00ECA518CBFED37A51
            1FECE95747F903593A9FED8BFB1CE971B3CFF1EEF75275E7C9B0D02F7737D19A
            2D9F99A00FAA17C59A7336D5EBFEF55EB7D5ADEE48DBC67DEBE03D77FE0A69FB
            3BE837696DE12F859E31F1244182CB77A8DE4565F2F728A8CFBBFE0413F0AFAB
            3C07F107C2BF103C19E1DF89DE02BC9E6F0EF89A0692DD6E00135B4A8C564824
            0090195D594F2795382460900F5D0411914554D367F3ED83669F757D0DB2E598
            66802C54525D4110CBC805727ACF8CE0B556024031EF58B24BE26D4ECE5D5241
            1699A6C4A6496FB50945BC289FDE2CDCE3DF18A00EE67D7EC20CEE9338F7AAA7
            C5FA6838FF00D9ABE68F1AFED5DFB2AF80A592DBC49F1D135DBD8C9DD6BE19B5
            7BD191D409D43427F1615E6777FF000524FD94AD643159F823E275F2A9C79AF1
            59C60FB81F68CFE6050163EE887C4DA74C701B1F8D68437D6D37DC9057C4DE15
            FDBF7F641F13DCA5B5D6B7E38F0748E4289756D3566801F7FB334AD8F738F7C5
            7D07A26B8BE20D053C59F0EFC53A678CB4293817BA3DC2CFB481C875524AB0EE
            BC91DF1401EBB4579E691E22F10DCC7E6AE93A8B463AB8B772BF9E2B522F18C7
            B0867C11C107B50075CD2220CB3015566D52CE0FBF28AE2EEBC497FA94E2CB48
            B796EAE1FA2463247B9F41EE6B8DF1CF8D7C15F0F72DF15BE307853C25295DE2
            CEE6FD1EF08C76801DEDFF0001CD007ADBF89B4E438DF9FC6A31E2BD349C6EFD
            6BE47D67F6DFFD8E344768FF00E168F89B5F74E09D2F449A3527D8CE8A0FE06B
            03FE1E27FB21ABF962C7E2811FF3D3EC3698FF00D1D9FD2803EE0875FB09B859
            3AFBD5C4BBB79064482BE3EF09FEDB9FB20F8A2EE3B3B6F8A7AEF86AE252163F
            EDED2DC4593FDE92252883DD980F7AF6AD53C4B71A2DAD96A316A767A8E97A9C
            427B0D46CA6596DEEA3232191D720F041E38E78CD007AA4B7F6B10CBCA2A9C9E
            23D3A3E0C99FC6BCCF5AF115AE89E1C1E2DF1F78C347F07E84D8097BAC5D2C02
            52464045620B123A0EA7B66BC635EFDB43F63CD024682E7E33EAFAE4C870CBA4
            68B71B73ECF247B0FE0C6803EAD3E2BD341C67F5A923F12E9D21C07C7E35F144
            BFF050BFD8FE162AA3E264E3A6E4D3ED803EFCC83F955DD33F6FBFD8EEFE4549
            3C4BE3DD233FC779A52C88BF5116F3F95007DAF0EA36B3FDC905590430C83915
            E27F0C3E28FC31F8AF04B73F07BE2AE91E2B6B78FCD9AC14B5BDF471FF0078C1
            2012639C64A819E3AD7A6E87AA9B840189C81C83DA8037E8A28A0028A28A0028
            A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
            A28A0028A28A0028A28A0028A28A0028A28A00F2AF8DBAFDE7867C1BAFF882CA
            1F3A6D334DBABC8E3C677B4713381F8915E35FB1EF807C3DE1BF835A178CE058
            6FBC45E34B45D735BD61C07B8BAB8B83E61477EB842DB76F40558E32493F4578
            E74C8EEAC6649A3574914AB2B0C8607A823B8AF887C27A1F8A7F676F8F1E0DF0
            1F807C637B73E09F1BEA77913F85AF57CE8EC02C2D33C96D213B9154F3B463FD
            ADD9C8FCB7C5DE1FC767FC3B3583AAA0A95EA4E2EE94E318B6D5D755BA4F46F7
            B5933D2CAABC28575CEAF7D1791F63514515FC427D88515F1F7C59F8BDFB4178
            ABE2FF008A7C21F067C71A5F86744F0635AD94D2CDA64574D7D7724424901691
            1F6842761DB8E9DF35EB9FB327C62F137C52F0EEB5A3FC40B0B4B4F17F843501
            A6EAC2D01105C0640F0DC203F743AE78F55270010A3EEF36F0EB3AC9F23A5C41
            8851746A28BB26F9A2A7F0B9269257BAD9BB36AF638A963E8D5ACE84775FA1EC
            72C51CD1BC3346B2472295746190C0F5047715F277C56F01C3FB2BF8CED7E3B7
            C3380D8782754BD86CFC69A0C0316D6EB2B848EFE041C47B5D80651C7CC00003
            1C7D675C27C79D16D3C43F04FC79A3DEA2B4571E1DD43191F75D607646FAAB05
            23DC573F01F13E3385F3AA388C3CDA84A518CE3D2516ECEEBBABDE2FA32B1B87
            86268B8C96BD0F49F03EB8B7D046CB2065600820E411EB5AFE2DD485A5AB61BF
            86BC2FF656D72EB53F843E09D4AEDCB4D3E8360D2313CB3F90809FC48CD773F1
            53C5367A3E9379A9EA172B05AD95BBDC4F231E123452CCC7D8004D7F7E9F0E7C
            E2DA0DB7ED15FB4C5EE97E24417BE0BF85105BCF2583F305F6B5700B47E60E8E
            B1463EE9E8DC1E1883F520000C01802BC17F631D1AF07C28BBF887ABDBB45A8F
            C43D6EFBC4D2ABFDE48657D90267FBBE5C6AC3D9EBDEABF863C57E21A99F7136
            2173DE9517ECE0BA2E5D24D7AC9377EAADD91F6796505430F1D357AB333C4FE1
            BD17C63E1ED47C2BE22B18EF34CD56DA4B4BA81C70F1B8C1FA1EE0F504023915
            E15FB1FEBFAB687A2EB1F09FC4378F71A97C3AD6AE3C3C6590FCD35A21DD6D2E
            3B2989801EC95F4457CD613FE10BFDB3FC43671FC96FE3BF0A58EB44F40D7367
            29B6651EFE595635F67E016753C36715F2A93F72AC3992FEF41AFCE2DDFD11C9
            9DD152A4AAF54FF067DA5A6CC27B547CE78A92F3FE3D9F1E9593E14B9F3EC141
            3D056CCE9BE265F515FD687CB9F1A7ED8D25C78893C15F0BA5D425B0D33C75E2
            DB2D1B559D1F613667748F0AB766728AA3D791CE715EEFA0681A2F85B46B3F0E
            F8734BB6D3B4CD3E2582DAD6DE3091C483A0007F927935C17ED1FF000C7C3DF1
            3BC3177E17F1124AB133ADC5BDC40DB26B5B84CEC9A36ECCB93F50483C13593F
            B2378C7C49E39F807E1DD73C59A9C9A9EA08F7962D7F27DFBB8EDEEA5852563D
            D8AA0049C924127935FCE3F482CB3153C361732557F731972387F7A49C94BB3D
            22D3EAB4B6EEDEFE45522A52A76D77BF91EC54515C57C6AF8916FF0008BE15F8
            93E22CF0A4CDA3593496F0B92165B9621218CE39C348E80E39C135FCCB84C2D5
            C76229E1682BCE72518AEEDBB25F36CFA2949422E52D91DAD15F13FC27F8D1FB
            46E81F153C1961F15BC6763AFE8DE38BB6D3E7D3D74D86DDF4DB86899E3F2DE3
            50582B2ED3B8918CF19C357DB15F47C5FC1D98705632182CC1C5CA51524E0DB5
            6BB5D52774D7639F0B8BA78B839D3E9A6A54D6347D27C41A65CE8BAEE9B6BA86
            9F79198AE2D6E625922950F556560411F5AF99BC03A3DD7ECCBF1E60F843A7DD
            DC49E01F1D5BDCEA7E1786790B9D36F61F9EE6CD589C98F6379833EDD49663F5
            257CF9FB4FEDFF008587F040DBFF00C7EFFC25B2F9647DEF23ECAFE77E18DB9A
            FAFF000673DC665BC4D47034A4FD957BC651E8ED16D4ADDD35BF6BAEA72E6D46
            1530EE6F75B1F416A9A9BBE9CCEA7F86BE68FD99FC29A6FC44F1D78E7F681F16
            431EA1ADC7E21BCF0F684B380E34AB0B42107960FDC91C962C473D707E76CFD1
            71DB3CDA43330FE1AF95F4D5F107C0AFDA4B49B6F0C6AA26F08FC57D6275D534
            49933F66D44C2CE6EE06FE1DC546F1DF9EBF2ECFE94F14B2FC7E65C2F89A597D
            4E5945734B5B734237728DFCD2F476B3D19F3F96D4853C4C5D45FF000E7D6B45
            1457F089F687CF5FB54C7FD81E2FF837F11E21B64D2FC60BA24920E36C1A8C0F
            1B64FF007731AFE62BE9BF03EA3E65AAEF3FC35F3C7EDA7A55C5FF00ECEBE24D
            4EC5737BA04B65ADDA9FEEBDBDCC6EC7FEFDEFAF4AF02F8BAD6E747B4D4ADA5C
            C177024F19CF5565047E86BFB2BC0AC7FD6F85BD837AD2A938FC9DA7F9C99F27
            9D439713CDDD2FF23B7F18F8852D617F9C0C0AF8E34BD21FF6BAF8B97573AC6E
            9FE147C3EBDF2BC83FEAB5FD617EF06ECF0C408C8E8723A873B7A3FDA6FE2378
            975ABDD2BE0B7C369F3E30F1CC8D69048A4FFC4BAC803F68BC7C72A153760F5C
            82464AE2BDB7E19FC3CF0F7C29F02E8FE00F0BC1E5E9FA45B88558801E67EB24
            AF8EAEEE598FBB7A51E3171D4B86B2E596E0676C4D75BADE10D9CBC9CBE18FCD
            AD520CA705F58A9ED26BDD5F8B3A586186DE24B7B789228A2508888A155540C0
            000E800ED4EA2B8DF8C5F13749F83DF0DF5BF885ABC4674D2E0CC16CA70D7370
            EC121857FDE76519C1C0C9C715FC7B85C2D6C7E22186C3C79AA4DA8A5D5B6EC9
            7CD9F55292845CA5B23CAFF6BC96C2F27F851E1CB311BF89AF3C7BA6DD699B71
            E7430C059EE661DF62A6D0DDB95F4AFAA3C182416C3CCEBB6BE52FD9DFE0BF8A
            757F151F8E7F1A3519356F1DEA906D8612316DA1DB3F22D6DD3A2900E19BDD87
            39667FB0B48B45B3B7C918C0AFEF2F0FB85AAF07E454F2DAF3E79DDCA56D9397
            48F92FC5DDD95CF8AC762562AB3A9156456F135F2DA5A124E38AF8BBE38C775F
            1C3E30784FF67B5BC9E2D0EEE397C47E2AF25CABC9A740E162832390B24D8527
            823008E95F52FC42D616389D037406BE6AFD97A1FF0084D7E287C54F8CAE3CCB
            496FE1F0A69121E9E459AE6E194F74795D48238F94D2F11B3F9F0DF0D6271B46
            5CB52DCB07D79A4F9535E714DCBE4197D0588C4460F6DDFC8FA274AD2B4CD0B4
            DB5D1B46B082C6C2CA2582DADA08C247146A30AAAA380001D2ACB2ABA94750CA
            C304119047A52D15FC11294A727293BB67DB5ADA1F357C0B887C1CF8E7E3DF81
            96DFB9D10B45E2CF0DC19C086CEE8ED9E241D9239C6D51EE4F535F6768B722E6
            CD581CF15F1E7C798BFE115FDA23E1078FE2F922D5BFB47C297EFF00DE124626
            B65CFF00D755738AFAB3C1377E7D905CFF000D7F7C78759D4F3FE18C2632ABBC
            F97964FAB941B8B6FCDDAFF33E271F4550C4CA0B6FF33A6A28A2BED8E30A28A2
            800A28A2800A28A2800A28A2800A28A2800A090A093D05154B56B9FB35AB37B5
            0073BE29D7D6DA3650DCF40057CD1FB597ED4963FB2DF85E3B0D23ECF7FF0014
            BC456C64D3EDE501E3D16D5B23ED32A9EAE482114F520E7E5521BD63C75F10F4
            1F86BE11F137C63F172F9BA4F842D7CF8ADF760DDDEB10B042A7D5A46419EC58
            13C035F8A7F127E21F8A7E2C78EB59F887E33BF379AC6B974D7370FCED5CF0B1
            A0FE14450A8ABD9540A069195E22F11EBDE2ED72FBC4DE28D5EEF54D575299AE
            2EEF2EA5324B3487AB331E4FF41C56753911E4758E342CEC42AAA8C924F40057
            BCF8CFF623F8F9F0F7E0ACBF1D3C69A1D8E93A35B9B769F4FB8BA23528629E55
            8A391E1DB8505DD0152C1C6EE5460E028F04A28A2800A28AFA13C37FB09FED0D
            E27F8432FC67B2D02C20D2069F26AD6D637379B350BDB245DCD3C306D395DBF3
            00C559860A83B97201F3DD1451401FB01FB22F8E357F197EC77A47C4FB6B07D6
            FC59F0D341D7348B0B6DA646BBB9B68F7D9C7B7AB110F968075CB135F927E29F
            117887C5DE22D47C4DE2DD4EEB51D6752B97B8BDBABA62D2CB2B1F98B67A7A63
            A0C60600AFD1DFD8D2FBC45E03FD8B2C35FD1EFA5B2BED53C7D777D632A80731
            25B2C2FC1E197744CA41041CD79CFF00C14CACF48D47C3DF07FE214FA1E9965E
            29F12DAEAE757B9B3B6585AF1227B610B498E588DEF827FBCDD8000256E7C294
            5145050515F4F7EC3BFB34F85FE37F883C43E34F89C2E8F817C116D1CD7D6F6F
            218A4D42EA524436C1C10554ED62C5483F70646EDC3EE2B0D03F67FD1EDBEC9A
            37ECB1F0D96D631B57FB434886F6623FDA92542C4FD49A0573F1FE8AFD76D5FC
            35FB3CDFC006BBFB26F8105BCA31BAC2C52C188F5568A307F235F2D7ED81FB25
            FC37F0CFC3A4F8F9F016DF50D3F41B6BD4D3FC41A05E4CD39D36490811CD148C
            4B188B15421998E5D707AAA8173E2EAFD4FF00F82765E5EC9FB225C0BD66F2ED
            3C797515967B466D2DD881EDBDE43F5CD7E58AAB3305504927000EA4D7EC77C1
            1F005CFC15FD9D7E1EFC33D560306B5241278835985861E2B9B962EB1B8ECC88
            DE59FF00728067D05A56B896FA665980207AD624BA86ABE23BA96D3495511C40
            BCF732B6D8605EECEDDB8CFBF15CE5ADEDA1D1EFF5BD7F598346F0E68D0B5CEA
            9AA5C3848ADE25193C9E0B63B7B8EBC03F9C1FB5C7EDCDAE7C62FB4FC33F8506
            EBC39F0DADD9A3645263BAD6C8EB2DC91C88CE3222FA17C9C04093E90F8EFF00
            F0504F855F082E2E7C39F072CAD7E2178B612D1CBAD5D13FD916720FF9E414E6
            E083DD485EE243CAD7C03F177F686F8CBF1D3516BFF89BE3CD4B568839786C7C
            CF2ACA03DBCBB74C46A71C6EC6E38E49AF39A96DADAE6F6E62B3B3B79279E775
            8A28A242CF23B1C0550392492000282AC45457D77F0EFF00E099BF1CBC53A35B
            F887C7DAE786FE1E5A5D20786DF5CB96FB6B03C826140427FBAEEAE3BAD5EF19
            FF00C12FFE32E97A5CFAAFC39F1A7843C7BF6642F258E9D7861BC207F75241B0
            FD3CC04F400D0173E36AEB7E1BFC59F893F0835CFF00848FE19F8CF53F0F5F90
            1647B39B09328E8B2C67292AE79DAEA47B573BAB691AAE81A9DD689AE69B75A7
            EA1632B41736B751345343229C323A3005581E0822AA5033DF6FBF6F4FDAEB50
            D4E1D5AE3E376B0B340C19520B7B6821247F7A18E258DC7B32915FA2DE0DF8CA
            DF18FE05F833E368821B7D47555934CD7618176A2EA3012ACC07380E14B819E1
            5947AD7E3657E957EC5105CFFC3125F0BACED97E215C35A67FB82CA0071FF021
            27EB409907EDF1FB54F8DFE0D5EDAFECF7F0A7549B43D45B4E86F7C4DAE5B36C
            BB792604A5BC320E6250B862EBF37CCA01186DDF9C37575737B732DE5EDC4B71
            3CCE6496595CBBBB1392CC4F2493DCD7EA77ED25F08FC07FB47FC24F14F8F3C4
            5A69D23E20FC3FF0DCFA9C5AF5B9C26A36D6B1B3F91729D18B00406EA09C83B7
            287F2B2804145145030AFD7AFD88BC19A97837F656F0BDA7C528AEB6B5FEA5E3
            4B3D32652658B4A8E2F95021E81E461285E8C25F735C47ECCBFB19FC38F835E1
            BD03C75F15FC2E9E2BF88DAA5B47A9C1A55F0CD8E888E331878CF124C3A9DC08
            0C30A176876F6FD53C47E30B0F1845E399AEC4D7D0831F96CBFBAF24F58B6F64
            C13EF9E739E6825B3F24FE3C7C76F1E7ED09E3FBEF1DF8E35296432C8EBA7D80
            909B7D3ADB3F2410AF4000C64E32C72C724D79CD7D53FF000511F851E01F867F
            17342D4BE1F68B1E876BE33F0EC1E20BBD2626CC5697324B22BF963F810ED1F2
            8E010D8006147CAD40D051457B57EC99FB3A5D7ED29F1493C2773A8CBA5F87B4
            BB57D535FD4A3505ADED1081B5370DBE63B10AB9CE06E6C305208324FD8AF42F
            1B6BFF00B50FC3C8BC08D751DE59EB56F7B793419022D3E370D745C8FE030EF4
            20F0DBC2F5615FB47A74C971AE6A135BE0C2D7121423A1193CFE3D6BCBBE0FFC
            38F85FF09F469FC39F047C0B1E856D76A23BDD56E18CDA8DF81FF3D256CB01D4
            850768C9C2AD7B0681A4FD962036E3028259D05145140828A28A0028A28A0028
            A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
            A28A0028A28A0028A28A0028A28A00E7BC6332476043633835F216850AF8DBF6
            CD5982EFB3F877E15966DDD7CBBFBF90201ED9B75635F51FC42BE0903A06E831
            5F35FEC856E7C4127C4BF8B728DC7C5DE2C9EDACE5FF009E96162A2080E7EBE6
            FE55F9AF8B99AFF65709625C5DA556D4D7FDBCFDEFFC9148F472BA5ED7151F2D
            7EEFF827D0F50DF5EDAE9B6571A8DECCB15BDAC4F34D237444504B13F400D4D5
            E39FB5EF8BA5F077ECEFE31BAB3722F754B35D16D541C334976EB01C7B8491DB
            FE035FC539465F3CDB30A180A7BD59C60BFEDE697EA7D7559AA50737D15CF12F
            D9E6DE4D6BC0F7BF103548CA5F78E35BD43C453AB755134CC107D3622903D0D7
            7DFB22DBFF006978BBE31F8D6DC7FA1DF789ADF4785BB33585B2C6E47A8CC9D7
            DABC7F5CF89567F0D3C1DA3FC3DF0715D5FC54D69068FA26956989269A7D8234
            7641D141F98938CE315F587C00F85FFF000A7BE13E85E07B8996E351B789AE75
            4B8073E7DECCC649DB77561BD8A827F8556BFAB7C70CDF0D9570DC326A6D2955
            714A3DA10B3BFA5D452FF80CF9AC9E94AAE21D67B2FCD9E855E5DFB51789E2F0
            87ECF5E3FD6257DACFA25C58C27BF9D72BF678F1EFBE55AF51AF9A7F69AD557E
            227C4BF01FECFDA63F9D12DE278B3C4C14E445636C7F7113FB4B29E9D46D43D0
            D7F39700E4B533FE23C260E0AEB9D4A5E518BE697E0ACBCDA3DFC6D654284A6F
            B7E2CF4BF82BA437837E1D786BC3D30DB2695A3D9D9B8E9F3470AAB7EA0D794F
            ED3DADEA7F11B5CF0F7ECEFE16BA74D4FC737206A5347D6CB4788EEB998F61B8
            29450786F9875AF51F12F8AB4AF057866FB5FD6AED2DAC74EB67B9B8958F0A8A
            327EA78E0773C570BFB26F83B56D75B5BFDA3FC6D66F0EB9E3CC2E936D2FDED3
            F444398231E864C091B1C1C21E0935FD91E21F164383F23AB8C4FF007B2F769A
            EF37B3F48ABC9FA5BAA3E4F018578AACA1D16AFD0F7FD2349D3F41D26CB43D26
            D52DAC74EB78ED2DA14FBB1C51A85451EC1401F855BAF9EBF69CFDABBFE1456A
            3A7786BC2FE165F12EB8F6E756D4EDCCC634B1D311B0D2B91D198E42F61824E7
            807DEF49D52CF5BD2ACF59D3A5F36D2FEDE3BA81FF00BD1BA8653F8822BF8831
            F91E6582C150CD31706A9E239B924DFC5CAD5DF75BE8DEFBABA3EC215A9CE6E9
            C5EB1DCB55F3A7ED191FF61FC72F829E345F92396FB54D02E587F1FDA6D8342A
            4FB3C6C7F135F45D7CFF00FB6945F64F879E15F170E3FE116F1BE8BAAB37A279
            A61607D8F9D5F49E17E35E038BB0352FBCF97FF034E1FA986630E7C2CD797E5A
            9F4BF806E0BDB0527F86BAF958246CC7B0AF3CF8737394419EA2BB8D5E710593
            B67A8AFEF33E24F9E7F697F192783FE1E78A7C4DE684934ED32E2688F4CCBB08
            8C7E2E547E34FF00D9BBC20DE04F80DE05F0C4B17973DBE8B6F35C27F7679879
            D28FC1E46AF2DFDAE5DFC5E9E12F84F092C7C75E2AB0D36E514F22C924F3A77F
            A2AC633F5AFA6555514222855518000C002BF9AFE90B9ADA9E0B2B8BDDCAA3F9
            7BB1FCE47D0E454B59D4F90B5F327EDA7AB8D5E6F873F08E37C8F116BDFDAB7E
            8390D63609E63A37A06778F1EEB5F4DD7C41FB489F8BB27ED373EAFE1BF839E2
            9F13DAD8F876DF49D1A7B4B490596F91CCB348F3ED28A7736C392385E71C57E5
            BE12E130B88E29A15F1938C29D152A8DC9A4AF1568EAFB49A7F23D2CCE528E19
            A82BB7A17BC2762BE30FDA8FC01A0DA8DF07852CB50F12EA207F0831FD9EDF9E
            C7CC7CE3D2BED1AF0BFD973E07F88BE1A69FACF8DBE244F6F3F8E7C5F2472EA0
            903078AC2DE30443691B720ED049620E09C0CB6D0C7DD2ABC59E27C3F147114E
            B60E5CD4A945538B5B4ACDB6D79733693EA9262CB30F2C361D29EEF50AF9BBC5
            1743E267ED83A2E8D627CED3FE1568735D5DBAF2A9A9EA2022C47DC40BB87A73
            5E83F1F3E3A68BF053C3093243FDABE29D61BEC9E1ED0A1CB4F7F74DC2FCA391
            1A920B37E03E6201ABFB2D7C1BD53C09E179B53F175D8D43C5DE26BC9359F10D
            E920F99792F25148FE041850071F7880338AFB9F02B842BD7C7BE22C446D4E9A
            71A77FB526ACDAF28C6EAFDDE9B338F3AC54630F6117ABDFD0F649A25B4D176B
            0FE1AF9675A8878AFF006C2F879A1C437C7E14D1B55F125D2F6C4AA2D6127E8E
            C48AFA8BC6570B696262071C57CD3FB37407C5DF1A7E2EFC5071E65BDA5EDAF8
            434E7FEE8B54DF74A0FBCB221FC2BF6DF13F34594F09E36ADF5947917ACDF2FE
            4DBF91E3E5B4FDAE2A0BB3BFDC7D21451457F069F6A737F12FC37FF0997C3AF1
            4F84B66F3AD68D7B60A3FDA961741F8E5857CA9F097E33E9BA17ECF7E1FF0016
            EBB7C62B5D2B458E2B87EAC4C03C9200EECCC9803B92057D9F5F0D7C3AFD933E
            236ADF13AEBC23F10B478EC7E16785BC4379AB59A1991CEB8AF3B496D1145248
            89436E70C0752BC9E57F7AF06B8C701C3184CC7FB46A28C528CE2AFAC9AE64E3
            15D5BBC7F37A6A7899B6127899D3F66BBA3D7BF653F877ADDCAEA7FB42FC46B3
            31F8AFC728A6C6DA4E4E95A3820C16EB9E85C0576F5F97201DD5F43D00000003
            00741457E41C479F62B89B33AB9A631FBD37B748AE915E4969F8BD59EAD0A31C
            3D354E1B20AF9C3F68990FC41F8D7F0C3E0B447CCB2B29A5F1AEB718FF009E56
            DFBBB40C3BAB4CCE083C703AD7D1F5F36FC1653F107F684F8AFF0013A4FDE5B5
            A6A90F83F4C27909158A0F3F69EEAD336ECF4C8AFD17C11C95669C4F1C4CD5E3
            422E7FF6F3F763F9B92FF09C19C56F6786E55BCB43EABF04E8F1DBDA2B141D2B
            A0D5AF12CED9B9C7149A544B69A7A93C715C3F8F7C4696D6F20F340001C927A0
            AFED03E44F01FDAAFE29EA3E18F0A3E9DE1856B9F13F892E5344D06DA33F3C97
            939DAAC07FB2096CF4C800F5AF4AF833F0D6C3E10FC30F0FFC3DB07593FB26D0
            2DCCCA3FD7DCB12F34BCF3F348CE467A02076AF0BF813A64BF1DFE32EA7F1F75
            4532F85BC22F3689E0E471F25CDC1E2EAF803D47F029E87D992BD3BF68DF8EF1
            FC0FF0B594DA568C35DF14EBF73F61D0F490FB7CF900CBC8E472234041623BB2
            8C8CEE1FCB3E2FE7789E2CCF28709650B9DC25AA5D6A35B76B4237BBE8DCAFB1
            F4B95518E168BC4D5D2FF97FC13D6A8AE27E0A7C4AB7F8C1F0B3C3BF11E0B45B
            53ACDA7993DBAB6E10CE8ED1CC809E481223819E700576D5FCFB8BC2D6C0E22A
            61710AD3849C64BB38BB35F268F7212538A94766780FEDAD17D8BE12E97E3803
            07C15E2BD1B5DDDFDD55B8109FC313F35F447C3ABA0F1A2E7A8C5791FED4BA10
            F117ECEBF10F4D29B8A6817578A3D5ADD7CF1F8E6315D47ECEFE203E20F01F85
            F5D67DC752D22CAEC9CF532428DFD6BFAD3C01C6FB6E1EAF866F5A755FDD28C5
            FE699F319E42D5E32EE8F72A28A2BF743C50A28A2800A28A2800A28A2800A28A
            2800A28A2800AC3F15EEFB090BD4835B954357B6FB4DBEDC678A00F823FE0A5F
            7BACD8FECDBE0ED3AC1245D3752F164B26A6E99C19A3864F2518FB8DCD83DD01
            ED5F99965637BA9DE41A769D693DD5DDCC8B0C10411992495D8E1555472C4920
            003935FBCDE27F0B685E20D0350F06F8D3C2561E25F0E6A4C1EE74EBD4CA171D
            1D1BAA30C021872303045723E00F84DF08BE135DBDFF00C22F82BA1787352605
            7FB4E5DF79751A9182239662CE80F701B07B8A069D8F993F658FD90EC3F67DD3
            ACFE35FC71D221BDF1D4A827F0DF85E5C3AE98DFC375743FE7A8EAABFC1FEFFF
            00ABD0FDB8BC75AA68BFB263DBF883517B9D73E28F8A232C1CE0FD86CFF78768
            ECAB2C71000700482BE85F12E957BA95FE6E2492EAFAEE454DD21CB3BB1C01FC
            857C0DFF000536F1EDBEB1F1BB4BF859A4DC07D33E1C68B069B8539537932ACB
            3B8F72A6053FED46680DD9F1FD14514147A47ECE3F0BDBE337C72F067C3668DD
            EDB58D5235BE0990459C7996E483D88863931EF8AFD76B3D7FCDF8F16FAA8444
            D0ED8B6856F6EAA0411D9ED31280BD026EC3E3A57C57FF0004B5F0318FC47E3D
            F8D7770FC9E18D21749D35D871F6DBB6FBCBEEA91ED3ED357DD1A1F8445C4024
            F2F9C75C504B3F1B7E3EFC2DD4FE0C7C62F15FC37D4AD6484691A94C9665C11E
            759B36EB7947A868990FE2476AC5F871F0E3C65F167C65A6F80BC07A2CDA9EB1
            AA4A238628D4ED45CFCD248DD12351CB31E0015FB4DF10FE1A7C35F89F1DA27C
            5EF84DA3F8BE7D3E3F22DAFA62D05DA479CEC33261CAE4938CE3249C649353F8
            37C23E13F871A45C695F09BE1B687E0AB6BA502E65D3E106EA703A079C8DEDED
            9248EC450173CE35AF06691F0E3C0DE0DF823E1E9C5D5978234EFB34F3A0C0B9
            BE90EFB8900F790B363B1761DABE3FFF0082A0EBD1AFC58F06FC34B69018FC19
            E12B5827507EEDD4ECCF27E68B09FC6BEF7D03C32BAAF8DF4AB064DCA6E56697
            3DD13E76CFD42E3F1AFC8DFDA83E228F8AFF00B41F8F7C790CFE75AEA1ACCF1D
            9499CEEB48710DB9FF00BF51474023CBA8A28A0A3F54FF0066AF0943F0A7F642
            F07695731F95A9F8FEEE6F155F0C72606DA96C09FEE9896171EFBBF1EB3E23FC
            56F0AFECE9F06A7F8CBAEE8B6FAC6AD7D75FD99E18D2AE1B115C5D60969A4039
            31A056271DD71905948E5754FDAABF623F1958E8B7571F18B5BF0F43A46936DA
            6DBE8E7C3B76EF04512E1630C913C7BBB67711C75C57C63FB677ED2BA57ED05E
            34D234FF0004595DD8F81BC1B6474FD0E0BA016599988335CC8A09DACE550633
            9DA8A4E092004D8FA23F64BFDB8FE337C74F8F5A7FC26F8C373A56B7E19F18A5
            DDBADAC5A6C36E74E952DE49A378591439198F6FCECC406C8391CFD35A57863C
            3BA8E91E29F869E33D3E5D47C33E26B6934DD46288ED906D2424B19ECEA7907B
            100F6C57C05FF04CAF0DB6B5FB5768FAE32136FE16D2752D62E0E3854FB3B5B8
            27FE0572B5FA77E0AD0D35098DD4CA3323176FA93934033C0FE187EC4DFB337C
            14F14C3E3BB11E26F1A6AFA7C827D320D71A216969329CA4AC891A6F753C8272
            01008504023D512DB5CF1D78AC5B99B75E5F485E6948F9618C756F6551C01F41
            DEBBCF1769D67630B95DA0815F2F7EDA3F189FE057ECFEFA4E8575E478BBE291
            96C2DE443892D349403ED1229FE12E1D501F4972394A05B9F30FEDDDFB56C3F1
            3759FF00852BF0BEFDA3F877E179CA4B344FFF0021BBE4386B8761F7A256CEC1
            D09F9FBA05F90E8A28282BF4A3F605FD9D74BF86FE03B1FDA2FC65A3C57BE2EF
            12071E11B4B98F72D85A7437A54FF1BFF09EC85707F7871F007C2CF045CFC4BF
            895E16F87D68CC92788F58B4D337AF58D6595519FE8AA4B7E15FB86FA7E9EFE2
            74D1349B54B7D2F40822D26C6DD07C90C30A850807A0208FA0140329DA783752
            D7A56D53589A5BABA9B979253927D87A0F61C0ACFD7FC177BA33C7A969B2CB6D
            7101DF1CB1315653EA08AF67B0B54B6815428071547C4564B7568C3683C5049F
            9D3FF0520F86361E2EF86DA07ED1767A6C50788B4ED417C39E269208C2FDAE36
            426DEE1C0E372ED099EA7CD55E8831F9D95FB6DF14FE164BF163E10FC42F8396
            C625BEF1169EB71A4F9AC154DFDB389A25DC7EEEE74404F619AFC82BCF815F1A
            F4FD75FC3175F093C60BAAC72188DA2E8972D216071F28543B87A11907A8A0A4
            70D5FAFF00F0D7E1FCFF0009FF0066CF86BF0BF5180C1AA8B2935DD5A261878E
            E6E9DA411B8ECC81CC67FDC15E13FB23FEC01ABF8575AD3BE307ED25A6A69F6F
            A6C8B77A3F8524657B9BCB853BA392E54121235383E59E491870A0157FABBC5F
            7579ABEA573ABDF1CCF70D9C0E8A3A051EC0605026CF19FDABBC589F0C7F63DF
            13CB0C822D47E20EA76DE1DB523EF7D9D732CEC3FD9291CA87FDE1ED5F95D5F7
            0FFC1517C63E578B7C05F05AD26CC5E10D08DFDF229E05F5E302CAC3D42448C3
            DA53EA6BE1EA0682BDABF635F85B1FC60FDA4BC13E11BDB71369B15F8D535256
            19436B6A0CCE8DECFB047FF6D0578AD7AE7ECC3FB425FF00ECD3F12DBE215978
            5AD3C431DC69B3E957563713B41BE194A3129200DB1B31AF3B4F048C739001FA
            E03C6167AEF89F51D69CABA4F3B0889FF9E4BF2A7FE3A0550D5EEE1F106B167A
            1D928F36FEE23B75C0E9B980CFE19CD7C876FF00F0541F87B6E008FF0064DB68
            CFFB1E2F6FFE44AA7AAFFC15320B6825BAF00FECDFA1E87AC88DD6D750BDD6DE
            FC5BB9523788C411E719E9B8502B1E3DFF00050FF1F41E3AFDAA3C4F6D61207D
            3FC291DBF86AD707EEFD993F7CBF84EF38FC2BE6BAB5AAEA9A86B9AA5E6B5AB5
            DC9757DA85C4975733C872D2CAEC59DCFB96249FAD55A0A0AFD4AFF827B7C35F
            F841FF00668BBF195D5BF97AA7C4DD58F96C461BFB36D0B4683D7997CF3EEB22
            D7E647863C3BAA78BFC4BA4F84F4383CFD475ABE834FB48FFBF34D20441F8B30
            AFDD3D1FC29A678523F0F7C37D04674BF06E936BA3DB9C63798E350CE7FDA381
            9F7068133B2F09E8705B59A1280715D3AAAA0C28C0A86CA110DBA201DAA7A090
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A476D88CDE8334B5
            5753984166EC4F6A00F9FBF69DF1DFFC213F0DBC53E2959B64BA7699712C073F
            F2DCA9110FC5CA8FC6A3FD9C7C147E1EFC0BF04F84E48BCB9ED748866BA423EE
            DCCC3CE987FDFC91EBCCBF6B890F8CAE3C15F09633BFFE137F1658D9DDC63BD8
            42FE7DC37BE046BF9D7D28000300600AFE6AFA42E6B6860B2A8BDF9AA497A7BB
            1FCE67D0E454BE3ABF2FEBF00AE5FE247C33F057C5BF0ACFE0CF1F68E352D2A7
            91253179CF132C8872AEAE843023EBEA0E41C57515E55AFF00ED4FFB3EF85BC4
            F7DE0DF107C50D2AC757D365F22EE09565DB1498E54C8136647420370720E08A
            FE77CAB0D9957C42A9954272A90F7AF4D49CA367F17BBAAB3EBDCF7AA4A9C636
            A8D59F725F853FB337C14F82F7AFAAF807C1505AEA722943A85CCD25CDC2A9EA
            A8F231F2C11C1098CF7CD7A857915FFED73FB35E9B6C6EAE3E31787DD00C916F
            2B4EFF00F7C46ACC7F2AF39D57F6CBD57E20CB2787FF00661F861AC78BEF9C98
            FF00B7352B76B3D26D8FF7D99B0CF8E7E43E593DB3D2BEA28709F18716E339EA
            50AD526F473A8A492F59CECB4ED7F44733C56170B0B2924BB2FF00247AEFC71F
            8DFE17F81FE14FED9D5C35F6AF7EDF66D1745B73BAE752BA380B1A28C9DB92BB
            9B07008EA4AA9F2FF81BF0E7C49E1FB7D63E257C4D992E7C75E349D6FF005671
            CADA460621B38FAE1235C0C03D78C90A0D5DF853FB37EADA7F891FE2E7C67F12
            378C3C7F72985BB917169A621CFEEAD23C0080648DD81D4E02E5B3A5F1FBE26D
            B7C2BF045E6B515B9BBD46665B2D2AC5012F797B27CB144AA39393C9C73B54E2
            BFAA7C3AF0EF0DC0B85955AD253C4CD7BF3E896FCB1BFD9EADBB393D5DAC92F9
            AC7E3E58D9596915B23CEBC716971FB437C62D3FE04D848EDE16F0F9875BF1B4
            F193B5E30435BD864779180623AEDE472A457D3BE32F16787BE1A782B54F17EB
            8E969A468164F71288D40C222FCB1A2F0324E1557B920570FF00B367C20B8F84
            7F0F561F104A2EFC5BE219DB58F125E9219A5BD97929BBBAC60EC18E3219801B
            8D6EFC69F841E1FF008E5E04B8F87DE27D5756B0D3EE6786E24934D9923958C6
            DB954EF4752B9C1208EA01E315FCE7E207186178CB89A0ABCDAC0D292826B57C
            B75CF34BBCADA7928F99EFE070B2C261DF2AF7DEBFE48F8B3C3BA46B1F1074AF
            167C44F1C4606BFF0011E39A4962639FB1D93C652DAD973D02C657DFA67915F5
            7FEC8DE2197C4FFB367803529989787495D3C93D7FD15DEDBFF68D7998FF0082
            79FC3F002FFC2E0F8A581C606B3074FF00BF15F407C2EF86DE1DF845E03D2BE1
            DF851AEDB4BD2124585EEE5124CED248D2BB3B000125DD8F000E700015F41E28
            F1C70DF1264B86CBB25E6E6A33564E3CA94141C6CAFF00F6ED9791865B83C461
            EB4AA56EABF1B9D5578C7ED93A4B6B3FB3378F2DA3077DBD8477CA475536F3C7
            3647FDFBAF67AE43E3168FFF00090FC24F1B6821771D43C3DA8DB28FF69ED9D4
            7EA457E3DC3F8AFA8E6D85C57F25484BEE9267AB5E3CF4A51EE99A1F06B5B1AC
            68BA5EAC846DBEB586E463A61D037F5AF45F185E086C5867F86BE7BFD9135CFE
            D5F839E06BD2FB9BFB0ECE276CF568E25463F9A9AF61F1F6A416D480DD56BFD1
            93E04F992CE33E3BFDB2F49888F32CFE1DF866EB5366EA16F6F5C40AA7DFC90C
            C2BE98AF9D7F646B73E23D53E28FC5E946EFF849FC50DA75949DA4B1D3D3C989
            D7D8B349F88AFA2ABF883C62CDBFB578B6BC62EF1A2A34D7FDBAAF2FFC99C8FB
            1CAA97B2C2C7CF5FEBE4145721F177E21D97C27F867E23F8897F12CC9A1D8BDC
            470B36D134C70B1464F6DD2322E7FDAAF9FBE04FED27F1A353F89BA1FC3FF8D9
            A1F87A387C636D713E9175A4A491B5B4F145E735BCCAEC41F90103BEE1D5B3C7
            CBE53C1D9B67595E2738C1C13A343E277B3D1733B2EBCB1D5F96D73A6AE2E951
            A91A537ACB63EB0ACDF128D78F873551E1536C35AFB0CFFD9A6E7FD4FDABCB3E
            56FC7F0EFDB9F6CD69515F334E7ECE6A764ECEF67B7CFC8E86AEAC7C19FB35E9
            E9FF000B77574F8DF6FAD37C65855A499F5F75909B52480D6247C9E5E0E3E4E8
            090A76E40FD0CF084712592B71C2D7CBBFB66E8D6DA3785BC37F1BEC6258759F
            87FAFD8CE2E5061E4B1B89D609EDD8F746F357F238EA6BE85F0B6AA469C37376
            AFEF3F0EB8A69716E454F194E92A6E0DC2518FC29C52F87B269A6974BDB5B5CF
            8AC7E19E16B38B77BEA727F1C3C656BE15F0CEB5E24BD6FF0047D26CA7BC9013
            8CAC685B1F538C5715FB20F852EFC2DF003C332EA809D53C431CBE21BF7230D2
            4B78E66048F511B46BFF0001AE2FF6C3BDBAF12E85A37C2DD36765BDF1FF0088
            2C7410C9F7A381A50F349FEE84420FB357D2767676DA7D9C161650AC36F6D1AC
            3146A3844518551EC0002BF2DFA41E71ECF0984CA60F59C9D497A4572C7EF729
            7DC7A59152BCA555FA04B7B6705CC16735DC31DC5CEEF262690079768CB6D53C
            B601C9C74A9ABE08F8B3E3BD4F5BFDB97C2FAFDA5FCA34AF06F89B47F074015B
            E4696ED243747D8869046DEA00F4AFBDEBF05E24E17ADC3943055AB4AEF11495
            4B5ADCB76ECBCFDDE56F6D5B56D0F6F0F8958894D2FB2EC14515E47FB4C7C6E3
            F05BC06B71A24097BE2DF104DFD99E1DB13CF9B74C399587FCF38C10CDDB3B54
            91BB35E26579662739C6D2C060E3CD52A3492F37DFB25BB7D15D9AD4A91A5073
            9EC8F5CA2BE77FD85354F1D7887E0B5DF8A3C7DE2AD43C4179AC788AFEE2DAEE
            EE7697F708521DB1EEFBB1F9914A428C01B8E00AFA22B6CF32A96479956CB673
            53952938B6B66D68ED7ECF4151A9EDA9AA895AE61F8EBC516DE09F056BFE32BC
            DA61D0F4CB9D45C13F7843133E3F1DB8FC6BCB7F628F095CE8BF06FC312EA3B9
            EFF5785B5ABC95C7CD24B76E66DCDEFB5D47E155BF6D4D4EE63F81973E13D3E5
            31DF78D756D3BC356A4752D7170A5C7BE638E41F8D7B67C39D32D744D26DAD2D
            6211C16B0A43120E8A8A0003F202BFA6FE8FD95FB0CA71598C96B526A2BD20AF
            F9CDFDC7CEE7952F5234FB2BFDFF00F0C769AE6A696163B01030B5F1AFED2BE2
            FF001078E35BD23E017806EDA3F10F8E1DA2BAB94E7FB374A5CFDA6E5B1D3E50
            CABD33F300738AF72F8CFF0012348F06F87352F116B57A20B0D3607B89DFBED5
            1D00EEC4E001DC903BD793FEC99E01D62EADB56FDA0BC7D6863F13F8FC2C9676
            F27274DD1C736F02FA1701646F5F9320106BF47F10B8BE9F06E4B53189AF6D2F
            769AEF27D6DDA2BDE7E96EA8E0C0615E2EB28F45B9ED5E0FF0A7873E1B78374D
            F08E810C765A3E8566B6F0876002C683E6776E3249CB331EA4927AD7C4CBE299
            7E38FC58D67E355D6F3A1D96FD0FC23138202D9C6C44B758FEF4AFBB9EA0654F
            0057DBBE34F0AD978E7C23ACF83352BCBCB5B4D72C66D3EE26B390473A472A14
            628C4100E09EA08F6AF9AADBFE09D5F0DECA04B5B3F8B3F13608621B5238B568
            15547A0020C0AFE6AF0B38A720E1BC6E2336CF67278896917CAE5A4B59C9BFE6
            6ECBD2FDCFA1CCB0D5F1108D2A2BDDFEAC6FFEC357A61F00F8C3C1EC70BE1BF1
            9EA56B6C9FDDB69047327EB23D7D1F5E73F043E05784BE03787EFF0041F0B6A3
            ACEA2DAA5E9BFBCBCD5AE566B89A5D8AA325554600518E33C9C935E8D5F07C65
            9960F38CFF00158FC05FD9549B92BAB3D7776F3776766129CA9508C27BA465F8
            AF475F10F85B58D01C02BA9E9F716641EE248D93FAD791FEC39AE36A9F023C13
            70CC4986C0DA1CF6F2257871F87978AF70AF9D7F62D3FD95E19D7FC279C7FC23
            3E31D6F49DBFDDD974CF8FFC895FB7FD1E31569E61857D55392F973A7F9A3C7C
            FA3A425EBFA1F68A1CA83EA296A2B56DD6D1B7AA8A96BFA6CF9D0A28A2800A28
            A2800A28A2800A28A2800A28A2800A080C30451450056974FB697964154750B0
            B2B5B6690200715AF5CC78CB5116D68CA1BB50070A757D2346D4F53F1A6BCFE5
            68FE12D3AE75BBD93FBB1C1196FCF8C8FF0076BF0FBC79E30D57E2178DB5EF1D
            EB8FBAFF00C41A95C6A571CE42BCD233951EC37607B015FA6BFB787C463F0EBF
            65D9B40B79FCAD63E286A8B62801C38D36D8892661EC58221F559ABF2B282905
            14574FF0C3C0D7FF00137E237867E1EE99B85C788B55B6D395D467CB12C8159C
            FB2A92C7D81A067EA87EC81F0FCFC38FD94FC11A4490F95A8F8DAE66F15DF8C6
            098E4C2DB67D8C0B0B7D41AFAABC33A6C7158AEF4ED5C54965627C52BA369102
            C3A6E836F0E936512FDD8E28542851F4391F857A6D8C221B64403B504113E936
            721CB47595AF5B59D8D93954C1C5743D2B85F1F6A821B7740D8E2803C87E2DF8
            F17E167C14F899F15525F26EB4ED19F4BD2DF3C8BEBA2228997D4AB3A31F6CD7
            E2BD7E8B7FC14DBE207FC23BF0DBC03F04ED67DB77AD4D278B3578C1C308C068
            AD55BD8969723D611F87E74D0520A28AFBB7F60CF815E0BB6F871AE7ED1BF11F
            C1DA7F8965FB78D17C2BA66A70896D5A6501A6BA78DB2AF8CED5CF431C9DCAB0
            00F84A8AFD2BFDB13C07F0E3C65FB2EF887E2A4BF0CBC31E17F14785F55B086C
            EF743B15B3FB64734A91BC322AFDF015CB0DC49054631CE7F3E3E1C7C3EF137C
            55F1CE8BF0F3C1D626EF57D76ED2D2DD39DAB9E5A473D911433B1ECAA4F6A02E
            7DFBFF0004CCF87B27867E1378EBE305FC2639FC53751786B4966182608BE7B9
            75F556670BF580D7DDDE0CB78AD6C848CE061735E436DA37873E197877C35F07
            7C25206D1BC1362B63E68001B9BA3F34F3301C6E672CC7FDA66C57A468FA478C
            6E74C59ADF4FF263957F75E7C8B1B3FA60139FCE824A7E2C95B59D5EDB47824F
            9AEE748011DB73019FC335F955FF000510F8947E207ED3BE21D2ED25CE95E0B8
            E2F0CD8460FCB1FD9C1F3F8E99F3DA51F455F4AFD38F0849A8B7C5ED3745D66D
            A4B79EDDE691E293AE5617653EE338208AFC4DF1FEB53F893C77E24F10DD3979
            B54D5EF2F6463D4B4933B93F9B503460D14514147D1BFF0004F0D3ADF54FDB1B
            E1DDBDD28648E6D42E403FDF8B4FB9913F26507F0AFD62F059FB4EAB717121CB
            CB70EEDF52C49AFC70FD90BC7769F0DBF698F877E2ED467582CE0D663B4B9998
            E16286E55ADE4763E8AB3313EC0D7EC4DA4EBE19F186A3A55CFC9E5DD33479EF
            1B1DC87F2228259EAE060002993C4268CA1EF5420D7B4F9220C661D2A0BBF135
            840848947E7408C5D67C3E5E412C4C52443B95D4E0A9EC41AA46F3C7217ECF1F
            8826F2FA72885BFEFADB9FD6A2BEF19FDA6E96D2CA279E690ED48E352CCC7D00
            1D6B41CEBF6112DD6A9A54904271F312AC067D704E3F1A00A4BE1E9C87BED427
            96E2661F3492B1663F89AE734ED2A3D5FC6DA6E9C554C4B3F9F367A7971FCC73
            EC718FC6BB2D4B5A4FECF6C30FBBDABC1BE3BFC43FF8559FB3DFC4AF894B3F95
            7F73627C37A3B0386FB55DE11993FDA456F33E886803F2DBF694F895FF000B7B
            E3CF8E3E21C7399ADB55D5E6FB13E739B38888ADFF00F20C71D79A5145058515
            DF7C07F84DA9FC71F8BBE18F85BA54AD0B6BB7A23B8B855DC6DED90179E5C742
            56247600F5200EF5FA7BA47ECC9FB21F84649748D17E0043E20364C616D4757D
            56795AE59782FB49283247F0AA8F6140AE7E42515FAFF73F0FBF677B7BA8B4EB
            5FD943C0F34B3C8B0C68621B9998E0007667A9AF81BF6F4F087C33F00FED29AF
            F83BE15E836FA3E99A65AD9A5D5ADB48CD0A5E3C2B249B3713B461D0151C060D
            C0A0133E79A28A2819F597FC134BE1BC3E30FDA263F1AEA96FBF4AF87DA6DC6B
            B3161F29B8C7956EBFEF6E76907BC35FA9DE0AB59AFAE65D4EE8665B995A673F
            ED31C9FE75F247FC13BBC01FF0867ECCB7FE339E0D9A87C47D70AC4F8C13A7D9
            931AFF00E46FB47E0C2BED8F09590B6B156DB8E28259BE0606076A28A2810514
            5140051451400514514005145140051451400514514005145140051451400514
            5140051451400514514005145140051451400514514005739E2FD4A3B7B265DF
            DAB5356BC16916738C8CD7CDDFB437C7DF067C2DD2C5D78A75811CD7194B4B28
            47997576FF00DD8E31C9E48193851919233401C0E903FE160FED956F27FACB1F
            86DE189AEB77511EA17EFE585FC6DD58E6BE96AF04FD927C19E28B0D0FC51F14
            7C75A2CFA4EBDF10B56FED1FB15C0227B5D3E2411DA45203C860BBCE0E386190
            0E457BDD7F0C78B39ED3CFB8A6BD4A1252A74D2A716B5568AD6DE5CEE563ECF2
            CA2E861A29EEF5FEBE4437D7B6DA6D95C6A179288EDED6279A573D151412C7F0
            00D7C7DFB327C28F0D7C4BF027FC275E36F07E93AA5FF8C755D435D9FEDF6315
            C30F3EE5CA8CBA9E36853F8D7D25F1B74ED7F58F839E38D27C2D6F25C6AF7BE1
            ED42DECA28FEFC92BDBBAAAAFF00B47381EE45798FEC81E31F0C7887E1A68169
            E1C9C83A25A41A55EDAC8BB26B5B88A35574914F20E4673DF39AFD53E8F385A4
            A963B1575CEDC236EA925277F46DFF00E4A7999EC9DE11E9A9E93A47ECA3F07E
            C5E3BBB4F84DE11866EA244D12D830FA1D9C7E15E93A6781B4FD22048A2B78A1
            8E250A888A15540EC00E95D5DB5D05D3D6527A015C3F8D7C6D63A158DCEA1A8D
            FC3696B6D1B4934D3481238D0725998F000F535FD267CF95FC55A9596976CE03
            AA900D7CB1F0A2C1FF0068CF8E371F176FD4CDE06F8777125878691B98F50D57
            8F3AF076658C6021E99DAC0821856078DFE2C788BF69ED7A6F841F01A7B99EC6
            E9FC9F10F8B1626167A6DA1E2458D8E3CC95972171D7F84F564FABFC09E09F0F
            7C38F08695E07F0AD98B5D2B47B65B6B74EAC40E59D8F77662598F76627BD7E1
            9E3371DD3C9B2F791E067FED1595A567AC20F7BF673D92FE5BBD34BFB394E09D
            59FB69AF756DE6FF00E01BB457CA5FB5D7C52D7A4F887E12F801E1CF1E4FE0B5
            D72D5B55D5756B7B8F22E6488BB4705AC12646D67747CE0E4E147232ADCA5AFE
            C89617B1FDA2F7E2F7C509A6619673AF8C93F8C66BF2AE12F05F1FC4F95D3CD2
            7888D28D4BB8A7172764ED77AAB5EDA6FA599E9E2B36861AA3A6A37B1F6C515F
            9D1F13FC1169F03ACFFB463FDA67E2468970559ADA0935E69649C8ECB12042E3
            3807B73C915F69FECF3AB78E75DF827E0FD63E24F9A7C4779A6A4D78D2C62391
            F24F96CEA00C398F616181C93C0AF178F3C32C4F02E1A962AB62235233972A49
            38CAF66EF677BAD3577D1B5DCDB0598C71B271516AC7A25326863B8864B79903
            472A94753DC118229F457E629DB547A27CCDFB13EAA34AF835A5689772E6E343
            BCD434C973D418AF2503FF001DDB5DB7ED27F14A1F057C2FF10F8A927027B3B0
            905B73D6E1FE4847E3232D7CEBA07C45D1FE067C52F1E7C2FF001BCF368B25FF
            008AF50D5F469AEA268EDA7B3B92B2C7B653F2F192327033C673C56BF84DF58F
            DAD7E2168D1E97A6DCA7C2EF08EA49A96A7AA5C46523D66F21398AD6107EFC61
            B97F6EB83B377FA1788E27C0E5F90ACF71335ECFD9A9DEFBB6AEA2BBB6F44BB9
            F0B1C34E75FD8C56B7B1F49FECF5E017F863F053C1FE0A9E231DDD86991BDEA9
            EA2EA5CCB38FFBFB23D7A1D1457F9FD8EC655CC315531959DE7524E4FD64DB7F
            8B3EE21054E2A2B647CE1FB6ADE1D5742F01FC308DB3FF0009778AED8DDC7FF3
            D2C6D14CF30C7D4446B829AC553F68BF82F6D17DF7D4F55978EBB63B0726B7BF
            6A8D521D1FE3F7C27D47C425ED7478ECB55B6B2BB743E4FF00684E234F28B745
            6280633D73F5ACBB4612FED4FF000601E891F891C7D7EC007F2635FD5BC1986A
            781F0B311561BCE96224FD6D38AFC228F99C5C9CF328A7D1C7F43EC2A28A2BF9
            20FA83C1BF6E170FFB386BDA583FBCD5350D26CE21DCB1D42DDB03F0435E97A5
            EA896F64AA1FB7AD792FEDC6D7B6BF0AB40D6534EBBBBD2F46F18695A96B5F66
            84C8D1584464692420760DE58CFB8AE5FF00E17FF80E0F05A78E4F8AAD468B22
            168E72C54BB0CE5021C317C82366339ED5FD8BE02D38D3E179B4EEE55A6DF97B
            B05AFDD73E533B6DE217A7F99A9A3A7FC2C9FDB12D0FFADD3BE186812DEC87A8
            5D4AFF00F768A47AF901981EC4715F48EB1AAD9E85A4DEEB7A8CBE5DA69F6D25
            D4EFFDD8E352CC7F000D7867EC6FE17D560F01EAFF0014FC4D6725B6B3F12355
            935C68E518921B103659C47D8460B8F69056E7ED83AEDDF877F668F1FEA165BB
            CC974C16276F509732A5BB9FA6D95B3ED5F8A78858F5C63C73F54A52BC39E142
            2FFEDEB3FF00C9E526BC8F5F030FAA60F99EF66FFAF91F1446B7F1FC2DD2FE2E
            6AC9B351D53C6D6BE31BB6F479B5052A73FEE14FCEBF4E6BE07F8BDA2E9E7F66
            ED534BD1278AE2CEC745B66B59A070C8F1C063756523823118208AFB9FC37AAA
            6BDE1DD2F5C8C829A8D94176A4742248C30FE75F71F483C14682CBAA53568A55
            23E8972597E671E45372F689F93FCCB977776B616B35F5EDC4705BDB46D2CD2C
            8C1523451966627800004935F9CBF13FE215DFC4EBCF197ED1DA879B1E8FA659
            CFA2F822DE4046C84B18BED5B7B3CB2B7D40CAF20035F407ED87E3FBED766D2F
            F66FF085EBC5A878AA3FB5F88EE613F358E8CAD87527B34CC360F604118706BC
            9F43D0F4CF8B1F15BC23F04BC1F6C93787BC237906ADE25785736F6D6F6BFEA6
            CD9BA1677014AF518CF66C6DE1170F50E1BCA2BF19E6AADEECB92FD20B792F39
            B5CB1EB6DAFCC2CD2BCB1156384A7DF5F5FF00807D7DF033C0FF00F0ADBE0F78
            3FC10F17973E95A4DBC774B8C7FA4B2EF9CFE32B39FC6BB9A28AFE70C662AA63
            B11531559DE539393F56EEFF00167BF08A845456C8F9D3F68FB81AEFC6DF82BE
            062DBA08751D47C4B76BFDC36B00581B1EEF230AF72B5D760B1D318870085AF9
            8BE36EBB1E83FB6168373AEBB5ADADCF819AD34892404473DD1BD779955BA6F1
            1AA647A11EA3381E2CFDA22FBC517A7E17FC0DB67F15F8CF50CC119B51BED34F
            07869E797EE054CE7A91918623A1FEDCF0B6187CAB82B0B56A4D463CB29CA4DA
            495E526EEF6565A3F43E3F32E6AB8C924B5D17E06EF8A6197F69CF8E36DF0A60
            2D37823C172C5AB78BE51CC777700E6DB4FC8EB920B38F40DD19057D6EAAA8A1
            1142AA8C0006001E95E77F01BE0EE99F04BE1FDB7856DEE8DFEA971235FEB5A9
            BE77DFDFC9832CA49E71D1541E76A8CE4E49E0BF6CCF8C1AC7C32F0368DE1FF0
            CEBF1E81AB78D3535D2D35994ED5D36D80CCF3863C0600AA83C63712082A0D7F
            3A7176778AF14F8AA9E072E7FBBBF252BE8ADBCA6FD6DCCF4BF2A4AD747BD85A
            31CB70CE73DF77FE47D05457C47A5FECA717882DA3D4757F8D9F13F529675127
            DA078832B26467702518E0F5EA6B9CF1E7C14D37E14E9B26BB27ED17F123C3F0
            C470B3CFE232A0BF50AA115599B8E83278AFB17F479C672DD63A37FF0003FCF9
            BF4393FB761FC8FEF3EFFA2BE7FF00D893C55E3DF187C20BAD5BC6FAEEA5ADDB
            AEB9750685AA6A5194B9BDD35163092B93CB664F3406624F18EC2BE80AFC273C
            CA6A64598D6CB6ACD4A54A4E2DC766D76FD7B3D0F6A8D555A9AA896E15F387C0
            091742F8CFF1A7C2CC76F95E301ABEDFFAFDB68E4CFE3B6BE8FAF90BE20F8E74
            7F801FB54F88FC47E38375A7787FE21699A54B6DAA7D99DED96EAD51E068DD94
            1DA428527D0152700E6BF5BF0131B1C3F11D5C3CDDBDA526979B528BB7DDCCCF
            2F3B83961D497467DF3A4CC92D8C443678AB95C578275B8B50D3609EDE749629
            503A3A30657523208238208EF5DAD7F601F2A145145001451450014514500145
            1450014514500141207268AA1ABDE7D961CE71C668025BAD42DED909671915E6
            5E29D524D7B55B7D0F4F6DD3DE4AB0A63B64F53EC0727D855CD46EEF351B5BDB
            E6D42CF4DD36C50BDDEA37D3886DA051D4B39E0607E5DF15F2EFC62FDB4BE07F
            C16D1358B8F86BE3D83C7DF10EE2DA4B4D31B4F84B69DA6C8E0AFDA1A6394976
            F2404662D8C10A18B000F94FFE0A35F162D7E20FED0571E11D0AE7CCD07E1E5A
            27872D02B655AE10E6E9FF00DEF30F964F7F241AF962A5BABAB9BDB99AF6F279
            27B8B891A5965918B33BB1CB31279249249351505057D87FF04C1F055BEABF1D
            755F895A9401ECFE1FE8175A94791906EE61E4C4BFF7C34E47BA8AF8F2BEB1FD
            807E3FFC38F841AEF8CBC19F146FE6D2347F1E59DA5BA6B31C4655B19EDDE429
            E62A827CB6F39B2C01C155CE012CA033F4FBE1F05B997ED3339792562EEC7BB1
            3927F5AF515C6063A5793F862D4E886CAE2D754B3D534CD4605B9D3F51B39449
            05DC24021D1812082083C12391824735E8E35111DA0909E714125ABDB85B7819
            9881C5798DD463C53E2BB5D25DC0B6DE65B962701614E5C93DB20633EE2AF789
            FC4F70C0DA5A24934F27CA91C6A5998FA003935F35FED8FF00185BE00FC0BD5B
            4692F960F1FF00C4885B4CB2B4571E7D8698722E2E180E5372E501EBB9948E51
            B001F9F7FB5B7C621F1CFE3FF8B3C79693993496BAFB068F8FBA2C2DC7971301
            DB7853211EB21AF1EA28A0B0AFD97F047836D3E1F7C0EF859F0BA68C452E99E1
            D8751BE880E97977FBE981F712349F9D7E3B684DA626B7A7BEB61CE9CB7511BB
            0832C61DE37E0773B735FB2DABFC42F82BF1475D93C63E15FDA33E1CAD9DE450
            F936979ACC56B710A2C6A36B45210EBC8270546338C504B22F897F0B7C17F197
            E0C6A9F073C43E2CB8F0C457DA85BEA706A50DAFDA02CB1E3E578F2370207A8F
            5CF183C4FC18F82DF06BF651B2D42F3E1EEAF79E2CF1B6A701B49BC477B6E204
            B38091B92DA2FE0CE01272C4903E6C0DB5DC6A5ACFC22D3EDF76B9FB48FC31B4
            8D4738F10DBBB1FA2EF04FE15E49E3AFDAF3F64AF84F0CB75A26B97DF157C430
            826DECAC6DDADB4E127632CD20C32FFB9E67BAFA023D0FC4FE3FF0BFC01F8717
            5F1C3E254427E4C5E1BD19DF6CBABDF11943CF2231F78B60E002DCFCA1BF2C3E
            2CFC6DF893F1ABC6D71E3DF1F789AEEF351926325B22C8CB058AE72B1DBA6711
            22F18C7248C9258926FF00C79FDA03E22FED13E347F197C40D4518C4A61D3F4F
            B7052D34F8339F2A1424E3B65892CC40C93818E9FF0063CF80173FB42FC68D2F
            C37790B2F86B492355F11DC9E123B1898168F776690E231DC6E66E8A682B63F5
            07E17EBBADBCBF0135AF18CD24BE20D4BC1D67FDA92CC732CAF2DA911BC84F3B
            CB312D9E739AFC78F8ABE1BB8F077C4FF17784EEA3292E8DAEDFD83023BC53BA
            7E5C57EC778A8DEEB7E30FF84B2C22F252CA58869E817688A2848F2C01DBA671
            EE6BE0CFF82987C2393C33F186D7E3268B66C3C3BF11AD52EFCC51F2C1A8C48A
            9711363A310124E7AB3498FBA68123E3AA28A28282BF4AFF0066CFDB77E1BFC4
            CF09691E04F8F5E295F0A78D344812C6CBC4D7409B3D5205184172FF00F2CE50
            3EF3390A4E5B7658AD7E6A51408FDD4D3ADAE751B45BBD0BC7DE10D56CD8652E
            6D3598DE365EC7238FCAB98F17FC46F83FE0181EE3E267ED01E0ED2C46373DA5
            8DE8BEBB61E8218F327E210D7E295140AC7E807C6BFF008293E91A469D77E15F
            D98340BBB2B8B9530DC78BB598D4DD95EFF6680E4267B33FFDFB070C28FF00C1
            337E257C54F167C6EF17D9F89BC63AE6B7A15D7862F350D646A57D2DC2099658
            847365C9C4996600F52A5BD38F84AD6D6E6F6E62B3B3B7967B89DD628A2890BB
            C8EC70AAAA3924920003AD7EAE7ECE5F042E7F666F83A9E12BBB3337C4AF8886
            1BAD6E1846F92C2D403E4D90C756F99B763F89DF92029A01E87B05D78977DA94
            DF9246001D49AF8D3FE0A81F11469E3C0FFB3E69F7209D1ADCF88B5D45391F6E
            B8056146FF006923329FF7665AFA5BC71E3FF85BFB35431F8A3E35F8CACCEB36
            B1FDAF4FF0969EE2E350BA900CC7BD41C46B9FE26C271F78FDD3F93DF15BE246
            BFF17BE237883E25F89DC1D47C417AF772229256153C471293CED44088B9ECA2
            80472945145051F79FFC12CFC171DB5FFC46F8CD75180FA16970E87A6BB0E971
            76F9775F46558A31F494FBD7DDFA1E9DA541A6977C642D7C55FF0004D5F1B785
            B59F869E2EF81316B56DA7F8CAFF005A1AF69B6F72760D4A05823578A36E85D3
            CA662BD70D91C062BF547864788BC4AF73A5E9F1087EC4A4DEDC5CBF970DAA8C
            E4C8C7A63078EBC1F43412CBD6F7BE1AF0FDFEADF11BC42DE5E87E09D3E7D6AF
            64E3FE59233228F5624654772B8AFC5BF1F78CB56F889E38D7FC79AEBEED43C4
            3A95C6A5718390AF2C85CA8FF646700760057DB1FB74FED41E08FF00840BFE19
            DFE0F78AA1F108BFBC5BCF16EB966736D398D818AD21719122860AECCA4AFC8A
            01259C0F82281A0A920826BA9E3B6B789A496570888A325989C0007A9351D759
            F09358F0FF00877E2B782FC41E2C2C343D33C43A75E6A6550B91691DCC6F3614
            72C7606E075A067ED57857C196FF000FFC39E0AF8536A13CBF07E8369612EDE8
            F73E5A999FEACDF31F726BD874E8443691A0F4AF2E8EEED75BD522F1F683AD59
            6B5E1FF111173A76A36330961913180BB87718C63D8F7040F51D3A4325AA1F61
            41059A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28039CF
            189716DF2673B2BE41FD9EFC27A0F8FBE2FF00C50F8BDE2FB48751F11681E299
            BC31A425C80FFD97696B1A6D7894F08D21918EE033C3608DCD9FB4359B3FB5C3
            8DB9E315F26FC55FD9BBE20E9FE3DBEF8B7FB3F7C40FF8447C4BAA2226AF6375
            079FA6EABB0611A58F076381C6F0AC7B8DA4B31F8FE3BC871DC4B9156CB72EAD
            ECEA4EDABBA4D277716D6A93EBA3ECD59B3AF055E187ACAA545748F7BA2BE5B1
            F10FF6F3D0BFD1752F847F0FFC4063E3ED161A83DB6FF7225947FE823E947FC2
            D9FDB9EF879767F007C19A7B9E3CCBCD644C83EAB1CC0D7F2CCBC13E2F8CF955
            1835DFDA46DF9DFF0003E9166F85B6FF0081F5257CD5F088E8DE24FDAC3E29F8
            8BC02B11D021B5D3AC354B8B6C7D9EEF584DE646423866453B5C8FE2249CE727
            31FE10FED77F1901B0F8B3F17F4EF0AE8171C5CE95E0EB66496643F7A36B8900
            75046411B9D48EA0D7D2DF07FE0D7853E14785ECFC23E0DD1E3B0D3ED06428F9
            9E473F7A4918F2EE7B93EC380001FB2F85BE1763B83B173CCF32AC9CE5171508
            36D59B4DB93695DE9A24ADD6E793996650C54153A6B4EECEF5C347A2F19C815F
            1DFC6CF0FA7C69FDA0BC1FF03FC4534E3C2B6FA6DD78AB5BB38E568FFB416291
            6282166520EC1236580EA0F62011F6A5CDA66CFC91DABE67FDA03E0578DBC4FE
            22D13E26FC25F16C5E1AF1BF86D26B7B79EE61F36D6F6D65C6FB79D707E5C8C8
            201C1278CE197F5ACFF0B8DC6E5788C365D5392B4E125096AAD26B4775AAF55A
            ADCF2E84A10AB19545749EA7A5F877C33E1DF08E930E83E15D0EC348D3AD8622
            B5B2B758624F70AA00C9EE7A9AD2AF96DBE22FEDE9A11FB26A3F07BC01AFB47F
            2FDA2C3517B7127BE25947F21F4A4FF859FF00B76EAFFE8DA7FC10F0368CEFC7
            9F7FAA9B845F7DB14D9FE75FC8757C16E32AB55B9D38B6DEB27522EFE6EEEFF8
            5CFAA59BE112D1FE0761FB69E99F0FEE3F67EF146A9E36D2ECAE2EAD2CD93449
            A48D4DC45A8B90B0790DF78317DB90BD543678CD75DE08D3B57B3F046871EBA8
            5B535D32D96F4B72C67112F984FBEECD79CF827F667F897E3AF18E97F10BF695
            F1FC7E28BCD166173A5683A7C1E4E936330E92ED214CAE3B165078192DC01F4F
            B78640B7C797DBD2BFA3FC34E0EC5F05E50F078DABCF3949C9A4DB8C744AD1BD
            BB5DBB2BB7B6977F3F98E2E38BABCD0564BF13E4CFD9ABE1EF85FE23F8B7C71F
            1D3C6FA4DAEB1AF278A6F746D1C5E209534AB3B36091AC68D954909CB16033DC
            637367EA1AF9BFC63F023E3B7C36F1BEBBE36FD9BBC6DA3D959789AE8EA3ABF8
            6F5DB767B37BC23E79E27452C8CF8CB01B727AB11B42E4FF00C2CFFDBC34DFDD
            DF7C12F016A8CBD5EC75368037D04B3935F917881E16715E7F9DD6CC284A3569
            C9FB89CECE31E91B4AC95BC9EBBEED9EAE0732C350A2A9CB46B7D0FA9A8AF96B
            FE174FEDB4DF22FECC9E1E56FEF3788E02BF90973487C47FB7F78BFF00D0ED3C
            33F0E3C171BF5B995E5BB9E31FEC80D2213F55C7BD7C5D0F04B8BEACB9674A11
            5DDD48DBFF0025BBFC0EB79C6152D1B7F23A4FDB3AFBE1DDF7813C3DF0EBC733
            5A2CDE31F14E91A75A1918096DE2FB6426E6E14F540B0EF42E318F3403D6BDD7
            45D1748F0E69369A0E81A6DBE9FA75844B05B5ADBC61238A35180AAA3802BE63
            B2FD8AE2F13C5AAEB3F1BBC59AA78F3C4FACDAFD964D4AE7F7496299DC05A463
            2B161B907A7A2805816597853F6DDF8430AE93E0EF19785FE216856C0476B178
            961922BE8E31D10C88577E071B9A43F40381F719C78259C4724C360B01898D49
            C25394E2DB8C5CA5CAAF0D3A28A5EF5AFABD2F638E967149D694E71B276B3F4E
            E7D59457CB6DF183F6E188796FFB39F85657E9E647AF46AA7F0336693FE137FD
            BEBC447EC961F0E3E1BF86449C7DA2F6EE6B968FDC797230FF00C74D7C353F04
            B8BE72E59528457775236FC1B7F81D8F37C2AEAFEE3A9FDB8AE7405FD9D75ED3
            756823B8BFD527B4B3D120C03349A8B4E9E5795DF7801D8E3F8430EF8AF33F13
            C175E01F8B7F053C75ADB81059EB736877939E115F50B4681598F65DE3393C0E
            2BD13E1D7ECB9E34D67C6565F147F681F887378DFC47A665B4AB34805BE9BA5B
            9EAF144000CFC0C3ED5E809058061E9FF15FE04E87F13BC0DA9F82B5E8DD2DB5
            088059A2E24B7954868E543FDE5600FBE307826BFA1F82FC3E9F0F70C57C8B1B
            579A55F9F99C6FCB1E78285A37B5EC95EF65767858BC72AF888D682B72DBF077
            3B5A2BE55B1F8A1FB58FC0F813C2FF00103E1149F1434DB2021B4F1168375B2E
            E7897EE99E02ACCD26319385C9FE27396368FED7FF00146FC793A07EC85F1066
            BA6E156FC9B38B3EEED1118AFE6DC6783BC5F86C43A14F0BED15F494670E57E7
            AC935F3499F410CD70B28DDCADF267D357D75676365717BA8DC4305A5BC4F2CF
            2CCC1638E3504B3313C05001249E315F1BFECBDFB3F7C20F8A9AC78A3E3DEA9A
            2C5AAE977DE2BD4DFC33A4CEBFE83696C26E2536FF0074BB9FE06055405E3382
            36754F017ED43FB482AE9DF1864B0F00F819DD5EE3C39A2CFE75EEA0A0E44771
            7009013D76900F74C80C1F6BF073F685F805A9EA373FB38DF787EFFC2FAA5C1B
            C9BC29AF23AC76D3B0019ADA45208070382CA06070D8AFD1B25F09B89B27C831
            3F55AEA9E2EB72AE55269722BB71735F6A4DADB4B26AFEF3B7055CD30F56BC79
            A378AFCCFAC9555405500003000EC2AA6AFA5697AE69777A36B7616F7BA7DEC2
            F05CDB5C461E296361865653C1047635F337FC2DCFDB95BF70BFB3B784924E9E
            736B8863CFAED136EC5473FC34FDB0BE39C6746F8A9E3CD07C0DE17BB1B2F74C
            F09C4ED777511E1A369A424A0238387607272A4715F2197781FC555B11155F92
            8C6FF139A6D79A51BB6FB6DEA8EAA99C61A31D2EFE479CFC2DF0458F897E1E7C
            51F0B783CC9378524D7B5CD2BC35990C8BF6329B57CA6392D1EF67DA7249E49E
            6BDBBE14FC6EF0BF837F63CF0A7C52F155F05B4D23C3D0D93A061E6DCDD5B836
            E21407AC8EF1631DB249C004D7B17823E0E681E06F0D69DE13F0C696967A6699
            0886DE15C9C0EA4927966249249E49249EB5E6DA7FEC17F0934EF1D7FC26E4EB
            B750C57CFAADAE81737C1F49B4BC73969A3836E41CF20162A3D30001FD13C63C
            03478C30584C1622B34A8CA2E52DE538A8DA4AF7D252D1F36B6ECCF07098E785
            9CE715BAFB8F967C49A4FC41D1BE1AF88FE2F789DCD9F8F7E24DFDAC724AF951
            A543712A45040A4F282289BEA0E01E5735F6C7C22F843E0CF82BE0EB6F077833
            4F58A28C07BBBA700CF7D3E3E69A66EACC7F2030060002A7F89DF03742F893E0
            BD57C13E2181CD8EA90F96ED11C491382192442470CACAAC3A8C8E7238AF0587
            4CFDBAFE12C2BA2E8DAB7837E256916A3CAB69F58492DB51F2D7850ECACAA4E3
            1F333393DCD7CEF8A5C0F9C712E030D82C8A518D2A574E9B7CA9D9250B747CA9
            3493B5AFA1BE5B8DA5879CA75B77D7F33EA8A2BE5AFF0085CFFB6E47FBB7FD99
            7C3B2B7F7D3C4702AFE465CD0DE39FDBD7C523EC3A77C33F0078404BC1BCBDBD
            7BB68C7AA88E4719FAA915F85D3F04F8BEA4D46546315DDD48DBF06DFE07B2F3
            7C2A5BFE074FFB60F84FC19F117C35E0FF0086DE209A28756F1278A6C6D74A99
            48FB4C081F75DCB1E79C0B70E0F6DCD1E79C57ABFC3FF865E02F859A247E1EF0
            0785AC346B34550E2DE2024988180D2C87E791BFDA624D7CC7A8FEC79F10FC4F
            21F1EF8D3E326B3A9FC4BB6961BAD275A588476BA5C91BEF58E2B71F2EC27AF0
            0770A390DBABE30FDBE7C28A2C6FBC0BF0F3C62B1702F2DAE24B49651EAC1DD1
            41FA2015F679D783FC514727C365980C42AB08F34A70E6718F3C9AF853B26924
            AD7B3BF33497333968E6B867565526ACFA3F23EA6AE67E25699E01D4FC0FABAF
            C4ED3B4EBCF0DDB5ACB737EB7F1ABC51C68A4B3F3F7580C90C30C0F439AF011F
            167F6E8BDFDCDA7ECFBE0EB190F026BAD69658C7B958E60D8A7DBFECF7FB407C
            75BEB63FB4AFC42D3E3F0CC3325C3784FC311BC36B72CA41559E66C3B28207CA
            4BFAAB29E6BC2C8FC10E26A98CA73C64A34209A6E4A7792B7F2F2DF5ED768DAB
            67187506A3EF3F4357F642B0D561FD9D7C1F26AB0CDBE4B69E4B713F2E2D1AE2
            536E09EE3C931E3DB1587E1FF017877E34FED4DE3393E2169D06ABA67C32B0D2
            EDB4AD26E943DB35CDEC4D3BDCBC67E572028401811D38CA8AFAD6C7C1F6961A
            6C16165691C16F6F12C51451A0558D14615540E000000057CF9F18FE017C498B
            C7C3E2FF00C07F1ADB786FC55259AE9FA95B5FC1E6D86A9021CA0940562AEBD0
            3052718036E327FA6F8C32BCC338C8F1180CAEAFB3AD349464DB5D536AEB55CC
            938DFCCF9DC255852AD19D45748F7386186DE14B7B789228A2508888A155540C
            0000E0003B53EBE591F10BF6F7D1736F7FF0AFE1CEBBE5F1E7595ECB6E5FDCF9
            930FFD047D297FE174FEDB43E53FB32787989FE25F11C000FC0CB9AFE4EABE0A
            718465654632F35523FAB4CFA659BE15F5FC0FA96BCBFF0069BF13F853C29F02
            7C657DE2F8EDA7B4B9D2E7B2B7B59D437DAAEE5429044AA7AB172A78E4005BF8
            735E55FF0009DFEDF1E22FF45D3BE187C3BF0C8938F3EFAF64B968FDC7952B0F
            FC74FD2BA0F007ECAFE35F13F8C34EF88FFB477C449BC6FAC693209F4BD2E280
            41A569F2F6748400247181862ABD012188047D2F0BF81D9E2CC29623359C6953
            84949A52E69BB3BD95B457EF7D37499CF89CE68F238D3576FEE3D6FF00665F0D
            6B5E16F843E0ED035E120BFB0D0ACEDEE51FEF4722C2A190FF00BA7E5FC2BDCA
            B2746D2D6D2200AE38AD6AFEB23E6028A28A0028A28A0028A28A0028A28A0028
            A28A002B9DF186F36BF275DB5D1550D5ECFED516319E31401F9DFF00F054AD5F
            C6BA7FC36F867A0697F6A8BC23A8C97B71A9C90E7CA9F50429E547311C6554CA
            541EBF31E7671F9BD5FBEDADE8F05CE9379E1BD7BC3BA6788741BFFF008FAD2F
            53B659E093DF6B0201E3D0F3CF5E6BE78F15FEC3BFB1F78A6792E24F877E26F0
            9CF2925CE85AAB3460FA859F7AAFD1540F6A0699F921457E9ADE7FC1353F6649
            989B0F8A3F10ECD7B2DCC36D311F8A40B55A3FF8266FECEAAD997E32F8D645F4
            4D3A253F998CD03B9F9A756F49D2355D7B53B5D1743D36E750D42FA5582DAD6D
            A269659A46385444504B127A015FA85A2FFC13B7F647D26459AFF53F891E2161
            D6296EEDE189BFEFDC48E3FEFAAF78F861F0ABE157C23057E0D7C22D23C3572E
            8636D5260D777E54F502694B3807BAEE2BED405CCFFD9F7E1AEBFF00083E02FC
            3CF855E2798BEBDA5DBDC5F6A3109038B47B99DE616E08C8F9049B4E0E32A48E
            08AF5BD62592DF4D057A85A5D1B4397CD6BABA6796690EE77739663EA4D69EB7
            A779B06C55E36D049F197EDC9FB52F8D7F670F0FF85FC21F0B8DB58F89BC6163
            2EA77DAD4B6EB34B696BB82C71C01C150CC7764B03B76F032C0AFE5F78A7C59E
            27F1BEB973E25F18F88350D6F56BC6DD3DEDFDC3CF349E996624E00E00E80702
            BF6CBE2B7C21F84DF17F49B0D1BE31FC3A4F11268DBC69D7905D4B6D756CAD8D
            C81E365254E07CA4EDE071919AF256FD89FF006325383F087C47FF0083FB9FFE
            3B40D33F2468AFD6CFF862AFD8CBFE890F88FF00F07F73FF00C768FF00862AFD
            8CBFE890F88FFF0007F73FFC7681DCFC93A2BF5B3FE18ABF632FFA243E23FF00
            C1FDCFFF001DA3FE18ABF632FF00A243E23FFC1FDCFF00F1DA02E7E49D15FAD6
            DFB13FEC64EA57FE152F89A3CFF12EBD7048FCE5C560EAFF00F04F2FD91F5D52
            BA65E7C45F0DCDFC252EE09E3CFB878DD88FA11405CFCC7F0B785FC41E36F116
            9DE12F0A69371A9EAFAB5C25AD9DA40BB9E5918E001E9EA49E0004920026BF63
            FF0067CF807A57ECE1F0C20F85FA5C90DDF8975768EFBC5BA9C3D259F1F2DB23
            75F2E30768E99CB36017602AFECFFF00B2F7C1EFD9BA4BBD57E1C45A9EBFE2AB
            F4307F6FEB31A6FB484F0C96E81404CF73824F7623E5AF77F0EF87FC93E6CDB9
            DDCEE766E4B13D493DE8136578FC2F1FD8BFD50FBBE95C07C45F86DE0EF89BE0
            6D57E117C4CB577F0FEAADE75B5DC6079DA5DE0CECB8889E8413CF620B020AB3
            03EE6B1208FCBC718C5626B3E1E8AF11B080E7DA811F88BFB45FEC9FF157F66E
            D6DE1F14696DA8F872E24C69BE23B28CBD95DA1FB99619F2A423AC6C73C1DA59
            70C7C5EBF7D6E6C754D32CAE34892D6DB54D22E94C771A6DFC227B6950F5528D
            C60FA743DC1AF9E7C7DFB117EC97F10AE24BD97C13AF780F509496793C3774BF
            662DFF005C6557441FECA228A0773F2428AFD20B9FF825EFC189A62F61FB426B
            96F0E7FD5CFE1FF31C0FF78328FD2B73C3DFF04D9FD99346956E3C47F103C75E
            272873E45A4515944FECDBA32D8FA38FAD03B9F98D1452CF2A41046D24923044
            44196662700003A9AFA13E1BFEC09FB537C4CB58B52B0F86D3687A74C032DE6B
            F3A582ED3D1BCA7FDF15C73911918AFD36F86DF097E11FC25DA7E0DFC1BD1743
            BC55DA356BB43797FCF5C4D29675CF701B6FB5777FF08E6BBAECBE7EB77F7374
            49CED763B47D17A0FC0502B9F327ECD7FB15782FF668B95F1F78C355D3BC6FF1
            0E107FB392D519B4DD21F18F314B00D2CA39C3B0523B2A9F9EBD4351D43C5BE1
            BF08FC4DF899A3C2FA978BF4AF0CDF5F6964C6247FB4796DFBC54C7CDB3030A0
            723E51D6BDA6DFC1F0C306CF2D463DAB2E5D26FB42BF5D4F496F2E78F23A6430
            EEA47706811F813AC6B1AB788354BAD735DD4AEB50D46FA569EE6EAEA569659A
            46396777624B127B9AA75FB15F11FF0064AFD963E256A13EABE28F84977E1ED5
            6E98BCF7DE19BB36C2473C96309FDC824E493B0924F24D795DE7FC1357F6629A
            42D61F13BE2259213C25CC56D311F8AC0B41573F3268AFD36B3FF8269FECC713
            86BEF89FF112F13BA5BC36D093F8B40C2BD13C17FB167EC8BE0B9E3BBB1F857A
            C78B2EE220A49E23D419E3CFA98A3C44E3D9A33405CF8DBFE09DDF04FC55E30F
            8D7A47C5BB9B49F4FF0006780E67D4F50D5E452913CC91B7976F1B7F1B962A58
            0E899CF2CA1BDCBFE0A31F113C51E1AF829E0BF0CF85DAE34FD2BE23EA7AB6AF
            AFCF092BF6868E54315ABB0FE1C4B92A7AF94BD706BEC5BED1B50D4F47B6D02D
            34EB3D2745B35096DA5E9D6EB05B42A3A008B8181E9D07602B2758F03F877C43
            E109FE1FFC46F04D878ABC31349E70B1BC521A0939FDE4320F9A36E4F2A41E4E
            08C9C82B9F85B457EA87887FE09E3FB236B73BDC69D77F113C2ECC7220B6BC86
            E204F61E6C72391F57CD73DFF0ECFF00D9C0B647C5FF001D6DFEEFD861CFE7E5
            6281DCFCD0A7471C9348B0C31B3C8EC1555464B13D001DCD7EA1E95FF04E1FD9
            3EC2459B50F157C4BD60A9FF0056B35AC31B7D71006FFC7857B6FC2DF801F013
            E115E45A97C2BF833636DAB45CC7AC6AF23DF5DC6DFDE8CCA5BCA6F742BF4A02
            E72DFB147C26F177C1BFD9B34AF0CF8E62B8B5D6BC49AD4DE221A64F91269D6E
            F1471A46EA7EE3308C395E0832104060457D57A4A95B3406B9ED3349BBBABA6B
            FD46579EE2439676FE9E83D857550C6228C201D28247D1451400514514005145
            1400514514005145140051451400514514005145140051451400514514005145
            1400514514005145140057CBDF183FE0A15F04FE186AB73E1CD123BFF186AD68
            ED14E34C28B69148A7051AE1CE18FF00D73571D41208C57B57C71B7F135DFC1A
            F1BDB7837CEFEDB9740BE4B110E7CD32981B0131CEF3D17DC8AFCADFD9A2D7C1
            37505FC1A969F653F8863B82F1FDA002EB6FB570630C0E086DF9239E467B5789
            C439CAC832F9E3E54DCD46DA2F3EADF45DDEA7660309F5EAEA8F3257EE7D0571
            FF000543F196A0E5FC3BF0162F273F299354967247D52151512FFC14C7E2B271
            37C05B527DAE2E57FF00699AB0A9B00D8211B78019CE31F8629EAF8F98DC5A46
            738C1B8707F9D7E4CFC62ACDFBB8356FF1BFFE44FA7FF5560B7ABF87FC12B1FF
            00829A7C4CC61BE01DBFFE05DC7FF1AAAF37FC14A3E204DFEB3E005BFF00E06C
            FF00FC6AAF1BB50C3FD2430EBF24A587F3A78BF8C8C6253CF40C3FC293F18ABA
            FF009835FF0081BFFE443FD5587FCFDFC3FE09852FFC145BC66E7327C00807FD
            BF4FFF00C669A9FF000515F16A75F80309FF00B884DFFC66BA05BC3282DF66B8
            76F4651FA7152AF9D2611AD550F3CB657F90149F8C75D6F835FF0081BFFE447F
            EAA43FE7EFE1FF0004C587FE0A51E30831B7F67F833FF6119BFF008CD5C4FF00
            829DF8E106D5F80308FA6A537FF19ABA212DC9489187A3B0FCA93608C8CCC57E
            921271F9D3FF0088C957FE80D7FE06FF00F9117FAA91FF009FBF87FC12AFFC3D
            03C6FDFE00C7FF008349BFF8C54137FC14D3C5937FACFD9FA3FF00C1ACBFFC62
            B484884E16E6E40F760295DE65394BA0D81D1987F4142F196A7FD01AFF00C0DF
            FF00201FEAA47FE7EFE1FF0004C093FE0A41AFC872FF00B3F27FE0DA5FFE47A6
            C7FF000521D662E4FECFE9FF00838907FEDBD6E3FDA9DF6095483D48948FD00C
            534DBDC1C0220719FBA646356BC62A9FF406BFF067FF00682FF5523FF3F7F0FF
            00825187FE0A73AE41F77E0047C7FD46A4FF00E47AB3FF000F49F1015DA7E00C
            78FF00B0DC9FFC8D538B57EF690F5EBE5E47F2A0DBF5FDC228F5F28014BFE232
            4FFE80D7FE0CFF00ED03FD545FF3F7F0FF00825097FE0A73AA4DCC9FB3F2E3FE
            C3AFFF00C8D551FF00E0A5176E496FD9F87FE0F9FF00F91AB51A2707203007FE
            99803F9534948C01218CE3FBEC003F90156BC629BFF9835FF833FF00B417FAAB
            1FF9FBF87FC13287FC149A55393FB3FF00FE57DBFF00916AC43FF0532961E9FB
            3E64FF00D8C2DFFC8B5684B6D26556C54F19C8C907F1CD4C63002958FCB04024
            F3C50FC6392DF07FF953FF00B40FF5513FF97BFF0092FF00C1211FF05419D463
            FE19E87FE144DFFC89514BFF00053BF37EFF00ECF67FF0A43FFC89568CAC9909
            2B1E71929C7E79A5F32E49C79084039DDE5900FBE475A3FE231CBFE80BFF002A
            7FF681FEAA2FF9FBFF0092FF00C132DBFE0A5D6E4E4FECFADFF8529FFE44A963
            FF00829B5AC473FF000CF8FF00F8537FF71D6980CEA03471F3C02015E3F5A56B
            288E0B4B6A077DCFC6297FC4647FF405FF00953FFB40FF005517FCFDFF00C97F
            E09043FF00054B8A1E17F67C71FF00733FFF0071D3E5FF0082A8452AED7FD9FD
            C7FDCCDFFDC94E65862393796C9CFAE0FE1CD067B6E5575052319FF583FC6ABF
            E231CBFE80BFF2A7FF00730FF5517FCFDFFC97FE099771FF000535D3AE7EFF00
            C04907FDCC80FF00EDAD411FFC14AB478DB77FC28897FF000A31FF00C8B5B6B3
            C6A72B386CFF00BBFE14A2EA12FB77107D5A4C2FE98A3FE2324BFE807FF2A7FF
            00730FF5517FCFDFFC97FF00B62943FF000540D222183F01A523FEC641FF00C8
            B4E7FF0082A168AE307E03CC3FEE631FFC8D57A3F39F3B6E634C8C9DD2BE3F9F
            3448B20C892F22C8CE3E76C75EDCD1FF001193FEA0BFF2A7FF007317FAA9FF00
            4F7FF25FFED8CC1FF0536F0FE771F815719FFB1897FF0091AAD43FF0544D061C
            6DF81571FF00850AFF00F2354D8660DCC0F8F5958E7F534AB1E5406B64CE7AE7
            B7E543F196DFF305FF00953FFB987FAA9FF4F7FF0025FF00ED8993FE0AAFA3A0
            C2FC0DB91FF7302FFF0023D3C7FC156B47EFF046EFFF0007EBFF00C8F5181104
            2A23B5C1EEEE07F25A6388940531589CFF0075CD1FF1197FEA0BFF002A7FF730
            7C296FF97BFF0092FF00C1247FF82A9E8320C3FC10BCFF00C1F27FF18AA937FC
            14FBC2F3E77FC10BDFFC1EA7FF0018A7F9702850F043F31E0091A830C21B6980
            161EB183FE4537E32A5FF305FF00953FFB41FF00AA77FF0097BFF92FFC129FFC
            3CC3C244E4FC12BEFF00C1E27FF18AB117FC14DFC211FF00CD12BFFF00C1DC7F
            FC66A465801E2C79C7FCF2C7E5513346784B1CB7A18FA50BC644FF00E60BFF00
            2A7FF6827C28D7FCBDFF00C97FE0967FE1E81E0E2307E096A3FF0083A8FF00F8
            CD4127FC14D7C1729F9BE0B6A43FEE311FFF001AA8D0248006D2202C4F78F18F
            D2A48EDEC6524BE936A8579C796BFD453FF88C896F82FF00CA9FFDA0BFD546FF
            00E5EFFE4BFF000448FF00E0A65E08439FF8531A9FFE0DE3FF00E3557A0FF82A
            2F8321FBBF06354E3FEA2F1FFF001BAAA34ED3D8856D3EDC127FE7DE33FD29C3
            4DD3801BAD6D57231F35AA6697FC46687FD013FF00C19FFDA0FF00D537FF003F
            7FF25FF82690FF0082AA784718FF008539AAE3FEC2B17FF1BA826FF82A278227
            FBFF0006F57E7FEA2B17FF001BACD7B0B1258258DB3903240B5439FE74D5D374
            FDC3769AAA09FE2B48C0FE555FF11921BFD4DFFE0CFF00ED03FD547FF3F7F0FF
            00825893FE0A61F0FE4249F83BAC0CFF00D44E2FFE22983FE0A55F0F33CFC20D
            67FF0006517FF114D3A66903045ADB649C106DD294E95A79F9574EB5EBD7ECAA
            7FAD0BC65A6FFE60DFFE0CFF00ED03FD5397FCFDFC3FE09661FF0082997C3B8B
            9FF853FAD7FE0C61FF00E22AFC3FF0547F87F08F97E10EB60FFD8421FF00E26B
            19B46D3D8E1EC2C867D6055FE8698741D309E741B1907AF92A7FF65A6BC64A4F
            FE60DFFE06BFF9013E1492FF0097BF87FC13A41FF0553F028E3FE1536BA3FEDF
            E1FF000A5FF87A9F80FBFC28D7FF00F03A1FF0AE797C35A48001D174E4CF5222
            507FF41A6BF873468D726DF4E0D9E9B57F96292F19693FF9837FF81AFF00E443
            FD5497FCFDFC3FE09D8E9BFF00054DF85134A1757F871E2CB58C9E5ADDADA720
            7D1A44FE75EC9F0D7F6D4FD9DBE285DC3A5693E394D2B529D82C765ACC46CDDD
            8F45576FDD3313C050E493DABE5EBBF0AF86AF14C57BA3E8B72ADC627B48DC7E
            B5E6FF00117E047812FF0046BED4F4AB78345BDB585E7596DDCAC0DB549C3C64
            90071D5718F7C62BD5CB7C59CBF175634B134654F99DAE9A9257EFB3FB9339EB
            F0C57A7072A7352B7C8FD5BA2BE48FF826EFC53F1578FBE126ABE1CF14DE4F7D
            FF000895F476963773316736B247B9612C796D85580CF45651D00AFADEBF573E
            602B03C77E3CF097C34F0B5EF8CFC6FAD41A5E91A7A069AE25C9E49C2AAA8C97
            62780A0124F4ADFAF8CBFE0A85A2789B50F847E1CD5B4C49A4D1F4AD68BEA8B1
            E4AA349114865703A2825D327BC8A3BD00739E2FFF0082A25A4BA84BA77C2CF8
            477BAAA0244775A95D796CFEFE444AC707FDF07DAB957FF82857ED4B724C9A77
            C0ED1C44791BB47D464E3EA2502B03E126A3E0CD4FC1D647C216B6B6E218912E
            614204B1CA17E6F338C924E4EE3D7AD76DF327CA0DBE0F7691811F91AFC5335F
            15F1582C54F0D4F09CAE2DAF7E4EFA774969F7BF53EBF0DC354AAD2551D5BDFB
            2D0C95FF008282FED5807CFF0002F4927BE344D487FED5A5FF0087847ED4C3AF
            C0AD2BFF0004FA8FFF001DAD7332C6083796DEA025CB67F9D316F51465A476CF
            A39FEA4D79FF00F117F1CBFE6161F7C8DFFD56A3FF003F1FDC8CCFF87857ED44
            383F02B4AFFC146A3FFC7293FE1E1DFB4E746F819A4FFE0AB50FFE395AE75050
            4954B86CF19520FF004A789DDC8F2ACE46F52CA3F5C0A5FF0011871DFF0040B1
            FF00C09FF90FFD55A3FF003F1FDC73F2FF00C1413F691987EF3E04693FF82CD4
            3FF8E55297F6EEFDA0EE396F80FA59FA69B7FF00FC5D760CB232EFF2231CE082
            CDC7E149F67FEE955CF6595873EF42F18B19D70B1FFC09FF0090BFD55A5FF3F1
            FDC7127F6DEF8FAFC9F80DA7FE1A75F7FF00154D5FDB6FE3CA9C9F80D63FF82F
            BEFF00E2ABB70C8839B897DBCB627F99A7ABE7EEDDCC0FBB0FF0A3FE231E2FFE
            8163FF00813FF20FF55297FCFC7F71C645FB747C7787FE68269FFF008037DFE3
            5762FF008280FC7DB6C63E0269A3EB657C3FF66AE90C93F4172847272587EA71
            C54212EA41B99D0E38F9A66AA5E30E2DFF00CC2C7FF027FE42FF0055697FCFC7
            F7195FF0F1BF8FD0FCA7E05E96BF5B5BD1FD691BFE0A41F1E1C61FE06E9647FD
            7BDEFF008D6B0B698925E28243C7CD966FE74FFB3119CDA463DBCA04FF002A6F
            C62C4ADF0B1FFC09FF00907FAAB4DFFCBC7F71CECDFF00050CF8D937FACF813A
            6F3FF4C2F3FC6AAB7EDF5F1898E5BE0469FF00F7E6F2BA9780803F7414F4C088
            67F2A87CB71D73C750CA01FE54D78C3897FF0030B1FF00C09FF907FAAB4FFE7E
            3FB8E6CFEDF5F1757EF7C08B01FF006CEEE81FB7EFC59E9FF0A274FCFF00BB77
            FE15D1BCD029C491C5273D379DDFA51179333295B20BB81EC4557FC460C4A57F
            AA47FF00027FE425C2D4FF00E7E3FBBFE09CF0FDBEFE2C9E9F01AC8FFC06EFFC
            297FE1BF3E2B0E4FC05B3C7D2EBFF89AE8F1B3712C63C0E001FF00D7A3CE9B24
            27CD8C7CAD1F27F0CF342F18710FFE6123FF00813FF20FF5569AFF00978FEEFF
            0082739FF0DFFF0014875F80B67F9DD7FF00134DFF0086FF00F89A0E5BE0359F
            FDF575FF00C4D750B24E5B2D046BCF1943FCB35208449F784498F56C0CD2FF00
            88C5885BE123FF0081BFFE443FD5587FCFC7F77FC139C83FE0A23F142DC80BF0
            22CB23FE9A5CFF00F135A317FC14A7E2D46B84F80B6781E92DCFFF00115A26D2
            14C933DA827A7CD938FD29A1ED9090DA84007608E063F5A6BC62C43DB08BFF00
            037FFC887FAAB4FF00E7EBFBBFE0953FE1E5FF001687DEF80D69FF007FAE7FF8
            8A07FC14C7E2BF7F80D6A47FD77B9FFE22AD99A16C1FB6AB673FC40FF3A51731
            AA9CC8580F4600FE828FF88C588FFA035FF81BFF00E443FD55A7FF003F5FDDFF
            0004CE97FE0A4DF13A61FBCF8036A7E97173FF00C6EA84FF00F050CF8813FF00
            ACF8010027FE9E6E3FF8DD740B3AC8BFBA93073C83210D8F5E0D4A12E0A86179
            101E865727AFD685E3157FFA045FF81BFF00E445FEAAC3FE7EBFBBFE09C81FDB
            FF00C704E4FC04873FF5F53FFF001AA962FF00828578D223FF00240E027FEBF2
            7FFE355D33171CFDAE263839065604FE468225CA9558DB8E36B927F5CD1FF118
            EBDAFF00545FF81BFF00E443FD5587FCFDFC3FE099107FC1493C6F6FC2FC00B7
            E3FE9FA7FF00E355717FE0A73E3F8C607C02B71F4BF9C7FED1ABEA3E6CB46A83
            DDB03F514F2E588FF8F31C7F14A7FA0A3FE231D7FF00A035FF0081BFFE443FD5
            487FCFDFC3FE09407FC14F7C7C3EF7C0387FF06337FF0019A8E5FF00829B78D6
            51893E0043FF008329BFF8CD5E6919DB0AB6F9CFF0CAD407DC5B6E72BD76C8CD
            FA1A7FF118EB2DF06BFF00037FFC887FAA907FF2F7F0FF0082615C7FC1487C4D
            71F7FE0045FF0083497FF8C5546FF82877881CE7FE14127FE0D25FFE315D4AC8
            47211D87B267F2E69A6E9D40222940E9900F1F5E692F192B3FF9835FF833FF00
            B41FFAA71FF9FBF87FC139A4FF0082896B919CB7C0143FF715907FED0AB907FC
            149B5BB6E9FB3F21FF00B8C483FF006DEB51AFAE46192DDD949C7CCA4FE34EFB
            4CA4331D3D08E849CFE78C62AFFE23156FFA025FF833FF00B427FD558FFCFDFC
            3FE09553FE0A7DAFC6BB47ECFD1FFE0EA4FF00E47A8E6FF829BEB330C3FECFE9
            93E9ADBFFF00235698D8CA0AC083773C007FA53D634272A98E71C42A6A7FE233
            4FFE80D7FE0CFF00ED07FEAA47FE7EFE1FF04E666FF828FDFCC72DF0000FFB8D
            BFFF00235443FE0A31720E4FC021FF0083C6FF00E46AEADF6AAF12C7C751E52E
            7F9D40C5CE1846CC08E0A40A4D52F1966FFE60D7FE0CFF00ED05FEAA47FE7EFE
            1FF04C28BFE0A47344467F67FCE3FEA3CC3FF6D6AFC1FF00053BB9831B7F67CE
            9FF530B7FF0022D68C7B79DE644C1C7CD1A834E05412A92EEDBFEC83FD68FF00
            88CB3FFA02FF00CA9FFDA0FF00D535FF003F7FF25FF82409FF00054FD463185F
            D9FB1FF73137FF0022D3BFE1EABA80EBFB3F9FFC291BFF00912A71E7924AB63D
            BCB38FE74D68DDF9664723F873D7F4A7FF0011965FF407FF00953FFB417FAA6B
            FE7EFF00E4BFF048BFE1EB175DFE0037FE14C7FF0091297FE1EB171D4FECFEF8
            FF00B19CFF00F21D2AD9798DF358439EA58F4FFD06A6FB17CBF2B450E3D1F031
            F950FC666BFE60BFF2A7FF006825C289FF00CBDFFC97FE090FFC3D6A5EFF00B3
            FB8FFB99FF00FB8EB7341FF82A9780EE6555F137C28D7B4F8C9F99AC6FA1BB23
            F071167F3AC678CC6C553514231DA5DD8ACED4B44D1F598DA3D574FD2EFD08C1
            5B8B75973FF7D66B5A5E31C652FDE60ECBCAA5FF000E45F98A5C28D2D2AFE1FF
            0004FADBE107ED47F053E38482C7C0DE2F8CEABB0BB6957D19B6BC000C9DA8DC
            4981D4C6580EE6BD5EBF1DBE36781341F87034BF1DF81AF64D0F558AFE3F263B
            59C82AE0175962FE24652A3A71C8E87AFEAB7C17F156AFE39F847E0DF18EBF08
            8F52D6743B2BDBB0176869648559980EC189DC07A115FAA6439DE1F887051C76
            1535177566ACD35BF75F34CF9AC6E0E781ACE8D4B5FC8ECE8A28AF64E40A28A2
            800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
            800AF8E3F692FF00827FE9DE3CD6EE7E23FC15D5A0F0C789E690DCDC58B968EC
            EEA6EA648DD06E8242724E0156273853927EC7A294A2A4ACF61A6D3BA3F1A346
            F8CDF19748D42F7C2171E1C8B5CD5349964B7B94364F24F1346FB1C379240386
            E3763AF739AD9FF85CFF001B55816F8512647AE9779FE35E8FFB60F8075AFD9E
            3F68C4F8C9A2594AFE19F194CF71318C7CAB72E3FD2A063D0331FDF2E7A927AE
            C35D9693AC43E20D2EDB5AD1678EEACEF2312C5282A4B0FCF820F041E41041AF
            C438E6965FC358A8D4596539D3A9F6AF28FBDD55968BBAEFAF667D864F2AF985
            36BEB12528F4D1E9DF53C11BE36FC651D7E15953EBFD97759FD690FC73F8CC0E
            7FE15AC8A3D069D72315F424B24EBCEC546EE4AA8FE54D59E6240FB442B9EB80
            C4FF002AF865C4F94BFF0099553FFC0A67B3FD9D8AFF00A0897DC8F9FBFE17AF
            C632149F866E71DFEC173CD28F8EFF0016D461BE17BE3DACEE457D0E7795F96E
            14FB18B83FF8ED26EC38DB2C783D406C527C4F93FF00D0AA9FFE0731ACBB17FF
            004112FB91F3C9F8F3F153001F85EEBCF18B5B9FEA0D1FF0BE7E29A1FF009263
            22FB0B2947FEC95F4423A10770538E33BB23F9D2B0B70406108E303E43CFE62A
            7FD68C956F9543FF0003987F6762FF00E825FDC8F9DBFE17F7C5253CFC34957D
            716932FF00ECB4A3E3FF00C4E032FF000CEE1BFED9DC8FE42BE8706C36E0042D
            EC1719FE74C648C9C208C13CF209FE555FEB3649FF0042987FE0C98BFB3F17FF
            00412FFF000147CF87F682F88A4E5FE195C74C702E07F3534D3FB42F8F39F37E
            19CC73C73E7FFF00135F42BC65064F9591DBCBE0FE629BBAD54658445BD971CF
            D697FAC9913FF99547FF00064C7FD9F8CFFA097FF80A3E79FF008689F1A03B8F
            C32C11DF649C7E694BFF000D1DE35030FF000DB8CFA483FF0064AFA204F6B8C9
            7DAC0F18031434C982C24767C750D4FF00D64C8B6794C7FF0006CC3EA18DFF00
            A097FF0080A3E76FF868EF159E64F865BCFA97973FFA053D7F692F132633F0C9
            C107A8B8987FEC95F413DE48BC2A4AE73D4B363F434915D34AD830B13EC1B3ED
            D4D57FAC390B57794C7FF075417D471BFF00412FFF000189F3E9FDA5BC4DB839
            F87127E33C87F9C74A3F69DF10283BBE1C37D7ED2E3FF6957D0C12239DB0CA1B
            D4A0CD0136B1DA1C023B27FF005AA3FD62E1E7FF003295FF0083AA0D6071CB6C
            4BFF00C0227CF0DFB50EB84E4FC3B71F4BE947FEC94D1FB516A8397F8744FD6F
            E4FF00E375F439322E0626DA783B907F853774214EF98EDC03F77FFAD55FEB0F
            0EBDF295FF0083AA7F90BEA58EFF00A09FFC9227CFBFF0D4D784624F872E7D7F
            D3FF00FB4D03F6A6DA0EEF866C49F5D4CFFF0019AFA115A2202ACB72C3B90D8F
            F0A914CA06C5FB5EDDC3192C463DB1DE93CFB86FFE851FF95EA7F907D4F1FF00
            F413FF009244F9DC7ED52883E5F86817DFFB447FF19A07ED5F8E1BE1FB0FA6A4
            47FED2AFA2D84DC8092900775FF1E6AA4D22800346AA7F88B48BE9E9BB342CFB
            86A5FF00329FFCAF53FC84F058F5FF00313FF9244F9F8FED62A4FF00C88EEA3F
            EC200FF38A9CBFB59E073E0E9B3ED7EBFF00C6ABDF3CCB77C8FB6DBC679E0EFF
            00F0A992DE26F99EEA26EFF2AA13FF008F2D57F6EF0CADF29FFCAF3FFE447F53
            CC3FE827FF00248FF99F3EB7ED5B6AE086F04CC49EE7505FE918A6AFED5361CE
            7C1570A4FF007750C0FF00D02BE87684ED262546E723E55E9F80A84C374482D1
            C001183BBA8A4B3DE19FFA153FFC1F3FFE443EA7987FD04FFE48BFCCF00FF86A
            BB30415F085CF1D8DEA9FF00D929C3F6ADB2CE5BC1B2B7D6E13FF88AF7E92DE0
            C7CEB6D9E87744A7FF0065AAE6D6D7A15B323AFDD51FD050B3BE187FF32B7FF8
            3E7FE41F54CC3FE827FF00245FE678637ED5BA6310DFF0854D9F5FB50FE8B40F
            DAAF49C63FE10B9BFF000241FE95EEABA7DAB75B4B665279C479FE94ADA5D864
            EEB4B2507D6DD47F35A5FDB7C2FF00F42C97FE0F97F907D4F317FF00310BFF00
            005FE67860FDAAF441D3C1F78B9EBB6E107F4A69FDAA7481C47E17BF00F3FEBD
            3FC2BDD574FD0E3C799A769E41E32162049A71D2BC3ACBF2E976001EED0A1E7F
            0CD1FDB3C2EBFE6592FF00C1D2FF0021FD5331FF00A085FF00802FF33C297F6A
            BD254E4F85EF0FFC0E3FF0A51FB55E8D83BBC2D7DED89C7F8D7B81D13490DC69
            9A495EA3FD1E3CFE195A3FB0F473912787AC9860608B38F93F80A7FDB3C2DFF4
            2D97FE0E97F90BEA998FFCFF005FF802FF0033C447ED51E1DFE2F0ADFF00BFEF
            55BF99A7AFED53E1918DDE17D486071B4C5C57B5BE85A0E7FE409A5C608C7CF6
            49C7FE3B4E5F0EF871B1BB45D308C1CE2D21E7FF001DA979CF0ABDF2E9FF00E0
            E7FE41F54CC7FE7FAFFC057F99E2E9FB55F8501C1F0C6A9B4FFD71CD387ED59E
            11DC48F0C6AAA3D8C59FFD0ABD95FC39E13C91FF0008DD80C0CF36B175FC0547
            FF0008D786CE3FE298D2F19EBF654C52FED6E147FF0032F9FF00E0D7FE43585C
            CBFE7FAFFC07FE09E3BFF0D53E12CE4F87B59C7619888FD5A9CBFB55783D791E
            1DD5C74FE087F9EECD7B0B7857C2458893C2DA5607FD39C67F90A61F0B781F7F
            3E17D2793CE6C933FCA859B70A3FF980A9FF00835FF90FEAD992FF0097D1FF00
            C04F233FB55F840E71A2EBABCF4090E3FF0043A61FDAA3C22C72DA16AEDFEF41
            6EDFFB357AE9F06F83DC623F09E8B9CF05AC908FC80CFE94D3E0BF0A8049F09E
            84C0775D3A323F55A6B35E13FF00A01A9FF837FE00BEAD997FCFE8FF00E03FF0
            4F284FDAA3C179FDE685AD01DB64508FD3CCC53FFE1A9FC08783A378871EA628
            09FD64AF4E3E10F0516DB278474307DAC23FFE269C3C1DE017CAFF00C223A093
            EFA7C5D7FEF9A3FB4784DFFCC0D5FF00C19FF005F57CCD7FCBE8FF00E02797AF
            ED4DE01DC77E8DAF63D7EC96D9FF00D1952AFED4DF0E3AB68FE24CFB5ADB7FF1
            DAF466F03780771DDE0ED00903FE7CA303F2C5463C0BE031D7C09A09C93FF30E
            561FC8D57D7F84A5FF0030757FF062FF0020F6399AFF0097B1FF00C04F37BAFD
            A97C00B0BB59E85E2096603E5595214527DD84848FC8D47E15F077ED13FB59CE
            BA77837C36FA2784669365C6A33B3A59ED0D86DF330CCE41EA9183CE32075181
            F1A6C744D6FC49A37C28F86FE0FD29B5ED42F224716364B1CA6490ED8A0CE063
            3BB7376036F3D6BF55FE107C3CB3F851F0C7C35F0EECA4591743D3E3B6925518
            12CDF7A5900EDBA4676FF8157EC1C17C2F92BC3D3CDA8E15C252D63ED25CCD2E
            8D2D95F74ED7B59A67CB66D9962D4E5869544D2DECADF2383F03F857E157EC53
            F03248F55D6C43A6E9C4DDEA7A94A989B50BD7007C918EACDB55110670AA324E
            19ABC0EE3F6DEFDA43E21DCBEA9F033E0269E3C3A19960BAD7DD9A4B9504E1C1
            13428BC75553260E46E355BF6AFD4DFE37FED4BE1BF810F34B27867C1766358D
            6ED9495592E6441261B070C3CB7B740782BE74B8EB5EAF6F6F05A411DADAC11C
            30C28238E38D42AA28180A00E00038C57E9491F3CDD8C4F843FB73DC5FF8C2CF
            E197ED07E037F027882FD962B2BF466FECFBA919880A77E4C409DAA183C8A4E7
            2CBDFEA8D6B45D27C47A4DDE83AF69D6F7FA75FC2D6F756B711878E68D861959
            4F04115F17FC7DF86765F13FE1BEA7A5B59AC9AA5942F79A5CA17E74B845C840
            7D1C0D847B83D40AF68FD8AFE2CDD7C5EFD9FB42D6357BC92EB58D159F43D4E6
            9325A49A00BB1D9892599A1785998F5666A1AB06E7CABFB4CFEC457BF03F4CD5
            BE34FC11F16DC5AE91A585B8BBD2677633DB44D22A9F2A4E44B182C09490642A
            9CB39AF0EF0E7C52F8FF00AFE9697FA1F8660D52D8318CDCC7604EE75EB9DAC0
            6791C6075AFD7BF15786F4AF19786755F096BB079DA76B3653585D27768A5428
            D83D8E09C1EC6BF283C3D6FAEFECCBF1735AF837F1098C1632DC86B6BD7CA432
            03C4572A7A797228009FE12B838DAD5F1DC6396D3AD819E369E1215EAC35B4A3
            76E3D526ACEE96A9796D73D6CAB1128D6546555C22FB3EA541E3FF00DA45011F
            F080478EF9D35FFF008BA41F113F68F1929F0FA3E07F0E95271F9357D098B818
            64BB8CA8CE36C84718F5C5472B4E5B26461D7A0DFF00CEBF055C5D827BE5943E
            E97F99F69FD975BFE8227F87F91E023E24FED289863F0FC91D3FE41537FF0017
            487E267ED1A3EF7C3A5393FF0040A9FF00F8BAFA011886264B89B8E388C2FF00
            5A94BA647FA4CB8E9B58EEFC86E343E2CC07FD0B28FDD2FF003059656FFA089F
            E1FE47CF63E27FED17F78FC3356FFB855D7F4929ADF14BF6870C4B7C338FE874
            7B923F57AFA101552DF383E9B90FF854E8F951F2E3BE5573FA1C54BE2DCBD6BF
            D9747FF26FF31FF6657FFA089FE07CE43E2D7ED0AA307E1B4240E39D167E3FF1
            EA07C5FF00DA13FE89B838FEEE91743F93D7D1BE6750C2538E4E23E0FE543CAA
            DF2889D33DCEEE9F4229FF00ADB973FF00995D2FBE5FE61FD995FF00E8225F81
            F3A0F8C5F1F97AFC3063FF0070BBEFFE394DFF0085C7F1E57AFC30947FDC2AF7
            FF008AAFA202EE6E1DA3C1C6020FF11FE4D38C7383F2B4E41382029391F81A7F
            EB5658F7CAE97DF2FF0030FECDC47FD044BF03E741F18FE389E4FC2B66238C9D
            26F0FF0036A727C62F8E43E58FE14B0F61A35D57D1445C0FF975B8FA98CD0E4B
            005AD6753DD8A9A1715659FF0042BA5FF814C3FB3713FF004132FB91F3B7FC2E
            5F8E0C727E14C9C9E71A4DD8FEB47FC2E3F8CCBD7E113A9F6D32F07F5AFA119D
            4E3642075CFAFF002A88BDD1388AD5718E8A8A49FCC535C4F953FF00995D3FFC
            0A7FE62FECEC4AFF0098897DC8F013F1BFE312023FE1554A99EB8B1BC1FD698B
            F1D3E2E28FF9260D8273FF001E1735F4346B724624B43F4C043FA54DE5B9018D
            B3281FED527C5193AD1E574FFF0003982CBB15FF004112FB91F3B8F8F3F16860
            9F85CF8C638B3BA1FCA9ADF1E7E2A8E1FE184C3EB05DFF008D7D08DB51486E32
            73FEB02FF5A61950120BFCB8CE165048E7EB4D71364FFF0042A87FE0730797E2
            FF00E8265F723E7E1F1F3E2729E7E17BE4F5FF0047B9C9FCC507E3DFC486FBFF
            000B243FF6C271FF00B2D7D0264B7650AD1CAFCE38E78FCF8A5536D275B68C83
            C0DD251FEB264AFF00E6550FFC1930FA862FFE825FFE028F9F9BE3DFC40180DF
            099B8E9BA09CFF0035A3FE1A13C7A9C0F85857E91CE3F92D7D04925BA9018C0A
            00FF009EA879F5E4D299D194849E06E7A79E1BF419A5FEB1E49B7F64C7FF0006
            4C3EA18BFF00A097FF0080A3E7CFF868CF1D0FF9A66E0FFDB7FF00E269A3F68E
            F1DA9C8F872E3E824FFE375EFEF37CDB885C63809196C71EEA050A6DDC8CCB72
            A4FADBE3F5CD57FAC39175CA63FF0083662581C67FD04BFF00C051E027F693F1
            A91B5FE1E4A47A6E7FFE374D6FDA37C56E727E1A49FF007F65E3E9F257D101ED
            501FF4B909031F348EB8FC338A648EAC07957B1FE3203FCE97FAC5907FD0A63F
            F836A0FEA38DFF00A097FF0080C4F9E7FE1A43C4EB8FF8B7138FFB7897FAC740
            FDA63C4C8083F0F1FF00199BFF008D57D09186DFCDFA953C80BC7EA29EEC5B81
            713FBE013FD68FF58787FAE531FF00C1D53FC83EA38EFF00A097FF0080C4F9ED
            7F69DD7D7EFF00C36073DC4EC3FF0069534FED3BAB8183F0D063D3ED727FF1BA
            FA0846EC73BE46FAC4D52C71B2F1B9BA760063F0C8A1F1070EADF295FF0083AA
            7F90FEA38EFF00A09FFC9227CF1FF0D45A87F1FC361F517AD9FD623437ED4B7A
            46D3F0EDD40F4D40E3F586BE891148464C93B63FD9623F4CD49E63A122481987
            5CF9720FFD9697F6FF000E3FF9942FFC1F53FC83EA38FF00FA09FF00C9227CE0
            7F6A8BF1D7C04FF8EA19FE70D2FF00C356DD05C1F01631E97F8FE510AFA39E45
            7C29DE9E98427FC2980CCBC7DADDB38C060571F8D0B88386BFE853FF0095EA7F
            90BEA3987FD04FFE4913E743FB56B71BFC06D8FF00B0A37FF1BA51FB57420E4F
            80FA7FD4401FE71D7D1AA6EB019D3772707783C5384574DD7ED38EA004247B72
            0D0F88386BFE853FF97153FC83EA38FF00FA09FF00C923FE67CE63F6B0B6C73E
            06933ED7E9CFFE42A947ED67645486F02484F6FF004E4FFE355F45796AA4BBC2
            CFCE407DC054122C2DD6CE35624E329BBF98A9FEDEE187FF003297FF0083E7FE
            43FA9660BFE627FF00245FE67CF9FF000D6562571FF0844E0F6C5F81FF00B252
            0FDABF4FFE2F05DC37724DEA9FFD92BE834B78D98BB5B418E9C4631F9E2945B5
            B632FA746E7DA253FCE97F6EF0C2FF009953FF00C1F3FF0021FD4F315FF313FF
            00922FF33E7F5FDACB4F55DBFF00086DC8E3B5DA0FE4941FDAC6C0F4F0A5EFE3
            7519FF00D92BDF4DA58E4AB6911A923806D9463F4A6369DA7C847FA25B4640FE
            1B643FCF14FF00B7385FFE856FFF0007CFFC85F54CC7FE8217FE00BFCCF045FD
            ABB4C0727C1F3FD7CD8B3F9EDA917F6AFD171F3784AFC1FF0066E97FC335EE6D
            A55901C595BB13FF004C13F90A8C69BA68399347B7273FF3EABCFE94FF00B678
            5E5FF32C97FE0F97F902C2662BFE6217FE00BFCCF113FB56E8479FF844EFF3FF
            005DA223F55A727ED5BE1DC7CFE13D433DF6BC23FF0065AF6C6D374465DAFA4D
            AA1FF6AD173FCAA0934BD00291FD8FA6827FBD669FD569ACDF859FFCCB65FF00
            83A5FE41F55CC97FCBF5FF008023C77FE1AAFC2F8DBFF08A6AA07B4D17F4159B
            ABFED462E625B5F0A784266BC98848CDD4E58063C00123E5C93DB22BDBEEAC7C
            3D656F35CDE693A6436F0A192491AD2DC2A281924E7A0C579F7ECCFE033FB467
            ED456BE26B5D2921F08F83258B519996DD6346113136D1B0031BA5946E20FF00
            02B8ED5F63C1D95F0F712E2E4A965F28C20AEE4EACA4AFD15B4BB7BEFB2D4F2B
            35C4E3B2FA69CABA6DF45149FA9DBFC18FD877E2C7C5DF12D9F8F3F6919EE349
            D120612C7A33B817772B9CF945178B68CFF167F787046013BC7E8ADA5ADB58DA
            C363656F1C16F6F1AC50C51A8548D14615540E000000054B457EE942852C2D35
            46845462B4492B25E891F193A92AB2739BBB61451456A4051451400514514005
            145140051451400514514005145140051451400514514005145140051451401C
            C7C4BF86DE11F8B7E0CD43C09E37D345E697A8261803B648641CA4B1B7F0BA9E
            41FC0E4120FE63FC43F85DF17BF62EF144A2E6DE4F10F807509F16F7E88442F9
            E81FAF913E0743F2B638DD8F97F57EAA6AFA3E93E20D32E745D774CB5D474FBC
            8CC5716B750ACB14C87AAB230208F635C79865F85CD30F2C2E320A7096E9FF00
            5A35D1AD51B50C454C35455293B347E767827C7DE1BF88365F6AF0DEA6B248A0
            19AD5D156780FF00B4BE9EE320FAD74263BB42773BB9F68578FD6B5FE35FFC13
            8A21A849E35FD9CBC44FA0EA51B199746BAB8758437716F7032D1FB2BEE1CFDE
            51C57CF377F15BE2FF00C1ED60784FE3AF82752B6994E16E1A058A4914705918
            0F2A75FF0069180F735F84710F8518CC24A55B2797B487F2BD24BD1ED2FC1F93
            3ECF03C4B4EAA50C52E57DFA7FC03DB03E7E568DCE7D6051FCA9C72CC36A4A40
            EC00C7F3AE77C2FF00143C19E31841D0FC4114B2900B5B3AEC997D728704FD46
            47BD7426FEDA52434BBB6F18F2C83FCEBF29C4E0F1183AAE8E229B8496E9A69F
            DCD1F494EA42B479A9C935E44C0CC830B04ABEE4535BED40E544B83D0803AFE7
            4C8A6865C2C70B124F5071FCC9A510B3B7CB0C81C1CFDF5EBFCAB992B3D4D1DC
            903CB83E647373D3233FD69A668060B97F7073CD016753BBCC7EB9E76FF414EF
            3E5CED17A09F4F2FA516B0EEC42F111FB891D4FB4A78FD69BE75EA1CADE4A547
            50655C7FE8552B497830432C8073F736FF005A864B8BD1B76A30DDFDDDBFD735
            514EFA09B685FB53EEC4974FF4F387F439A9049664E4DABC83D44AE7F5AAAE97
            654AB412329FBDF3A0CD47F64839DD6783EEE7FA1AAE54B715D969DED8E422BC
            79E87CC3C7E6685240F96F26703D5FFC5AAB8B5B756DAB6E80F4C6E6FF001A8D
            A358CE0796BEA30C7FAD0927B30D51A02EB60DAF3E091C032A0FFD9A9A248241
            F36C90FA79C87FF66AA4A840C3479E790BC67F126A261A796D8F1C818E782DFE
            02854D740E67B1A4C96E17296D129CE724E73FA5579248C36D8DED90FA09573F
            99A852385515A156191C64F4A7B4CF164349193804039FE829A5E61AB1C2DDDF
            94910EEF4704E31FAD2158E303CF80310369C856C9FC69AD72012AF6EA5F8E8C
            4548BB5860C1839ECF9E4FE028D50B7248E3B09B063D31C36383B39FD295ADEE
            15731C12260F43193F8722A33A6C922F103303FED019CD2FD8668B848572BD01
            93A7E94B7EA357058AE790F2B9F51E4014EDA4637C3248471FEAFF00CFE54FC5
            C0C0F3BEF7B0E3F4A88165219993FEF93FE34B57B86E3825BB9F9ADD3A7395C7
            F934BE4DB290CA10639C7CC49FC81A3ED0BBC2F98C1C91F2ED039EDCF34F492F
            8B958BCCCF4C6E4E9F952B31A761A5F1F2A267D311B7F8534BDC1E112704F420
            019FC335237F68FF00AB75C1FEEEF53938CFA5465AE9891247231DBFDF4FF0A1
            45A15EE3D0B2E04B0CEE7AE4EE1FCB35279A40F96CA753EA24715554A952AD13
            8C1E3A7F8D598970BC5BBBE476C0FF00D9A95BB0D03497EDCC52491803A312DF
            CE93CCBA07F79B1C6718242FEB8A195E35CB594AB9EFE6AD3048E14E566404FF
            00790FF4A2CFA85C943EE397B62D8EAA2561FCA949214ECB7704F6F348C540D2
            9CFCEFCAF2370E47E547DA615C00C33E833FD452D56C3D45DF74A485B99531D9
            5DBFFAD5279D779D8B2CCFC672707F99E6A06D4D7000949C718C7FF5AA21A8C3
            283BEDD89CE3E53D4D572C9F415EC5AF3A571B5E397A8FEE8FEB4E48C9E50CCA
            4F1BB39FE44D5646B4B87DA2D9D58762D9FEB4EF26DC924C4A39E33BBFA1A4D2
            5B8D36599FED1B47933141D09D84FE8455668F5190E7FB5DC20E40D8BFE352C7
            0A63E5584E091D5C547280A76B471138E996A23A6DFA099208E40407BCDE7BE4
            283F966958A93869C2E3A9CAF3FAD5447809015E21EDB5FF00C6ACECDABB83C7
            81C630D435663D4094E18DF6D03FBCF9CFEB4C79D32435E230CF1C034F2EC830
            BE5E7D771C7F2AE6FC65F127C2DE07B732788B56B78A52B94B689BCC9E4F4C27
            07F1381EF5D184C257C6D55430F0739BD92577F7222AD58D28B9D4764BAB3A25
            5865C7CC1FD8600FD0D7927C54F8D3A7F879DBC27E078BFB4FC4370FF674F241
            952D9D8E0000677C99E020CE0F5FEE9C8D164F8E3FB506B12785FE107856E2CF
            490E23BBD4198C7144A7BCF71F7538E7CB4CB9E71BABEE2FD99FF628F007C035
            87C49AABC7E24F196DE7539A2C456648E56DA339DBE9E61F9CF38DA095AFDAB8
            4FC2D94271C6679D3554F7FF00C0DAD3FEDD5F37BA3E4733E234D3A584FF00C0
            BFCBFCCE2FF626FD90AFBE1A37FC2E2F8B10197C6BA923359DA4C77B6991C83E
            77909FF97870483FDD524756603EB8D5353B0D174CBBD6755BA4B6B2B0824BAB
            99E43858A2452CEE7D82827F0AB35F3A7EDF3F119FC01FB38EB5656533C7A878
            B668BC3F6DB304EC9B2D3E475DA608E54FABAD7EDC928AB2D8F8F6DB7767CE9F
            B2F35F78F3C41F103E3CEB56E63BBF17EB530B64625BC9803990A293D5417441
            FF005C457D035C87C23F072F807E1B787FC2863093595921B903FE7E1FE797FF
            001F66AEBEAD10F70AF2BFD8E3555F855FB4DFC45F82572EB0E9DE26886BBA3A
            B31037A65FCB8C74E629A4C9FF00A76AF54AF9FBF684BFB8F855F147E1AFED09
            A724A0683A9A586A7E4FDF92D189668C7A6E89AE933FED8A18E27E8B578CFED3
            5FB31F847F68FF000A2D86A0E9A6F88B4E566D275758F73424F262907F1C4C7A
            8EA0F239C83EC704F05D411DCDB4C92C3320923911832BA9190411C10477A7D4
            8CFC8F3AFF00C52FD99BC463E1A7C6AD06F0D8C591657919DE1A10701E093A4D
            174E3865CE0E08DB5ECDE1FD6B47F16E9CBAAF8775A4BDB6931FBC8A6F994FA3
            0EAA7D8806BEE6F881F0DFC0FF0014BC3B37857C7FE1BB3D674D9B9F2AE13E68
            DB18DF1B8C346E3B32907DEBE13F8A7FF04F7F895F0DF519FC61FB3678B2E6FE
            01966D26E6E161BC55EBB15CE229D7D9F69E9F78F35F98F15786983CEA72C5E0
            1AA559EAF4F724FCD2D9F9AF9A6F53E8B2DE21AD844A9D6F7A3F8AFF003F9FDE
            6A791751818F388FFAEF827F4A14DC1E1E197E8CE0D78769DF1F7C49E0FD5DBC
            2DF193C1FA9E8FA95B7CB2930490CABE85E19082077DCB907B0AF55F0FF8F3C3
            1E29B7175E1ED5D2F805DCCB1C83CC4FF7908DCBF8815F87675C2B9BE4526B1B
            45A8FF0032D63F7AD3E4ECFC8FB0C266586C6AFDD4F5EDD7EE36823863FBB504
            FF007A41FD45487CC38CEC000ED203512DD3483296B3BB1FEF28CFE82A402594
            106D910819C312B9FC857CEB8B3BD6C344726FE1918F5FF5D9E3F2A900940C18
            01EE76B834CF27237111A1EF89181FC2930233869D863A85724FEA686AFA82B9
            26406C1B273918E63C814D7851FEEC02303FD823FA50B2293C5CDC01FED301FE
            3433CEA7E5BA0D9E3E6209FE5492EC3D48FECEF102C0FCA7A8258E3FF1DA4596
            DE2C19A34619FE34247EA05230BA95CAF9AA47AF9CD8FD06293ECF70C46E4824
            1CF1BD8E2B5E5D3526EC9BEDF6A0106DAC88C75DAB9FE750BCD63328591630A3
            9F971F974A72DB3705AD211EFE58C7F2A4683E53FB9551D79880FCA97BBB06AC
            546B54E636551EEE7FA2D3CDDC1B76B489C776DE7F5DB555A17C91F3AE7D5001
            FCA91A48D07EF04478E8CD8FCB18A7C9161CCD1716F6D0F496DFF1DD9FD40A73
            5C23636C91600C615491F90359C24B7933B6C47047383FCEA768C2B0017CB19E
            BCFF00F5A93824176C733F9AF9331233FC51483FA537ECC84656643803AF14D1
            2C8080929E49F99938FCF26944970700DBA281DCC647F5E6AADD84482E9A2707
            C957CE091BBE5C76EA2A533A4CB830DBA1ED99139FCCD4610C980F1C6B9039E5
            4628367164334D6A31EAF9C1ED8A9B261A8E78647E126382390932F4FC0D02DE
            45192D31C7F7A5151FEE222337B6E83B80D83FCE833DBE085BF5603A7EF01FEB
            472CBA0EE4CAD2A9F923C8EA7F7809A728DE3E78F23B065CF1EB502CF1A9C2CD
            BB3EEA3FA50975139211B69EDBE4207D01153CAEE059F2C8CB2C527270D88863
            F3CD3185D1C0F2A4F6C9033FA9A6C4B3B8C2DDC69D33BE57EBF4CD35BCD03E6B
            C8C370706461D7D39A3942E2343231FDE46AB83CFEF40FE62A559197816F0EE1
            C7254F1F9D43FBC65FF964FCF3FBC627F5CD3C07206F84023A9CE3FA50D02252
            D2360FD96D57DC01FE34DF2A5CEF1705793F2AB71FCE9C5C6DDA3ECA0678DF2F
            F80A6492907662D09C7F0CAD4B9643BD87AFDA53A4AAE48CFCE093F876A7062A
            0E21B7C9EBB93047EB506FC158D80DD8E312B7F5340721B187620E0E5327F1A1
            A686AEC99E3693E558A1031D427CC6A116B860591F23AF18A1AE1864AC32F1CF
            DD20FE1CD46F7B7072628A562067904FE1D6851931376250D2A8DC1C0C76F371
            C7BF1CD279AAC479A22381DE6C9EBFEED4497733ED26C518E33CE40C7A74A962
            75941736A8ADD3181FD453B35BA0BB64A86D95B7868D48E9B5D4E7F9532640EF
            9FB54801EC8E00FD334044231E5E0E33C44A7FA548555460CA8A719C18941FE7
            53B3D06EE554B3B746DCDA85C1C9EF3E3FF65A9D7C853F2DC311DB2C47FECB51
            316392ABBC29E408549FEB447F780759973FDE854553D55D895C958C0465CB13
            E8338FFD069365BA9CA99813FDD438FE5466304059B3BBD541FEB43CAD1A995E
            558D10166664C000772777029455DD87A8CF3047804DCFD4823FA555D4B5AD0B
            44B29B52D5EFAD6D6DA152D24970E001F4C8E4FB0C93C579A78EFF00688F0AF8
            777D868120D7F50FBA05B9C5BA37BC9CEEFA267EA2B6BE16FEC7FF001D3F692D
            46D7C5BF176EEE3C21E14DC248A1921F2EE6543DA0B73F7011FF002D25E70410
            1C57E8DC35E1BE659D355B169D1A3DDFC4FF00C31FD5D975573C1CC33FA1844E
            14DF34BCB65EAFFC8E1C4FF10BF6AAF18C7F0B7E1168F247A4070F7D7B2A948D
            6207FD75C381F24631F2A7DE620704E147E977C07F81FE13F803E00B5F03F85D
            0CCE0F9FA85FC8804B7D74400D2B7A0E0055CFCAA00E4E49D5F85FF09FC05F06
            FC2F0F847E1F6810E9B631E1A571F34D732630649A43CBB9F53D070000001D7D
            7F4465193E0F23C2C70782872C17DEDF56DF56FF00E02D0F84C562AAE32A3AB5
            5DD8514515E99CC1451450014514500145145001451450014514500145145001
            451450014514500145145001451450014514500145145001593E28F09785FC6D
            A44BA078BFC3DA7EB3A74FF7ED6FADD268C9EC70C0E08EC4723B56B51401F1A7
            C55FF8267FC34F11CB2EAFF0A7C457DE0FBFC974B49775DD96EEA02EE2258F9E
            FBD80ECB5F3EF897E117ED99F010335FF8764F17E876F93F6AB10DA8C7B47527
            68170800EEEA1457EA6D15C38FCAF059A53F658DA519C7FBC93B7A76F91BD0C4
            D6C34B9A949A7E47E4CE87FB51F87EE736DE28D1EFF4AB84386287CF4047518E
            181F6DBF8D6C9FDA3FE18B654EA77C33DCDA39FE95FA29E38F81BF07FE255C2D
            EF8E7E1C683AC5DA9C8BA9ECD44E7D8CAB8723D89C572BFF000C79FB327FD11B
            D07FEF993FF8AAF84C47855C3F5AA39C54E0BB2969FF009326FF0013D98712E3
            61149D9FAAFF002B1F099FDA33E18EEFF908DC301DDACA63F5E37714DFF868FF
            0086C0FCB7937FE014A7F99AFBBBFE18F3F664FF00A237A0FF00DF327FF1547F
            C31E7ECC9FF446F41FFBE64FFE2AB2FF00884F917F354FFC0A3FFC895FEB3633
            B47EE7FE67C203F68FF86F9C35F5D6074DB6447F353522FED1BF0C588DDA9DEC
            78EFF62273FF008E8AFBAFFE18F3F664FF00A237A0FF00DF327FF1547FC31E7E
            CC9FF446F41FFBE64FFE2A9BF09F227F6AA7FE051FFE443FD66C6768FDCFFCCF
            857FE1A33E1896E758BDFA8B171FD29BFF000D1DF0D3240D52FF0003A136F373
            F5C1AFBB3FE18F3F664FFA237A0FFDF327FF001547FC31E7ECC9FF00446F41FF
            00BE64FF00E2A92F09B225F6AA7FE051FF00E443FD66C6768FDCFF00CCF84BFE
            1A4FE1CF286F6EF6939C8B7979FC0E69A7F68EF86ADF2BDFDFE3FD982451FCAB
            EEFF00F863CFD993FE88DE83FF007CC9FF00C551FF000C79FB327FD11BD07FEF
            993FF8AA7FF109F22FE6A9FF00812FFE443FD66C6768FDCFFCCF843FE1A1FE15
            B2E1EFAF8FD6D58FF35A43FB447C2E5398EF6E979FF9F261FC80AFBC3FE18F3F
            664FFA237A0FFDF327FF001547FC31E7ECC9FF00446F41FF00BE64FF00E2A8FF
            00884F917F354FFC097FF221FEB3633B47EE7FE67C283F68FF00863820DF5DE3
            B0FB2494D6FDA3BE188184BCBC19EB8B43FD56BEEDFF00863CFD993FE88DE83F
            F7CC9FFC551FF0C79FB327FD11BD07FEF993FF008AA5FF00109F225F6AA7FE05
            1FFE447FEB3E33B47EE7FE67C22BFB47FC351F29D42FC2FA0B661FC96A45FDA3
            3E1732E1B53BC5FF00B7393F3E2BEEAFF863CFD993FE88DE83FF007CC9FF00C5
            51FF000C79FB327FD11BD07FEF993FF8AA1F84D913FB553FF025FF00C88BFD66
            C6768FDCFF00CCF8547ED0BF09CE4BEAF7E7D07D8E4E6987F680F8404737B78D
            ECD6929C57DDBFF0C79FB327FD11BD07FEF993FF008AA3FE18F3F664FF00A237
            A0FF00DF327FF1542F09B225F6EAFF00E051FF00E443FD66C63E91FB9FF99F08
            2FED09F0941389EE47A1FB131FFD9694FED11F0AC6025DDC63DEC5FF00A62BED
            CF12FEC57FB3A6AFE1CD5749D27E17E8BA6DF5ED94F6F6D7B12BEFB695E32A92
            AFCDD558861F4AFCFAF809E0EF02EBFE1DD46C7C5FE16B69757D1EFDEDE7F362
            2640A40C06F98721838FF80D789C43C09C3DC398278FACAB4E29A4D4651BABE9
            7D62BAD97CCEDC06738EC7D6F630E54DF74FA7CCEA47ED19F0C3BDDC9E9FF20F
            739A71FDA2BE17FF00D04AE41C71B2C5C007E953F8C3E0EFC3BD47C31AADAF87
            FC356D6BA99B676B49228C8612A8CA8CEEE012003EC4D7B0FEC37F08FF0067CF
            8CFF0003E0BEF157C2FD1750F11E857F3E99A95C4AAC249F912452101871E5C8
            899C72D1B7BD7170C70970BF1552A9530DEDA0E0D26A528DF55A3D13D1EBF71B
            66599E63964A2AA72BBF64FF00CCF131FB437C306186D52F801D8D9B30FD451F
            F0D13F0CD31B352B93F5B171FCABEF0FF863CFD993FE88DE83FF007CC9FF00C5
            51FF000C79FB327FD11BD07FEF993FF8AAFA9FF884F917F354FF00C0A3FF00C8
            9E67FACD8CED1FB9FF0099F097FC348FC36E01BDBA23DADA51FD687FDA33E16B
            007ED97B9F416CFF00AE41CD7DDBFF000C79FB327FD11BD07FEF993FF8AA3FE1
            8F3F664FFA237A0FFDF327FF00154BFE213643FCD53FF025FF00C887FACF8CED
            1FB9FF0099F07FFC344FC2CFF9F9BDFA7D9DFF00F89A907ED13F0B303FD3EF3E
            86D24207E75F767FC31E7ECC9FF446F41FFBE64FFE2A8FF863CFD993FE88DE83
            FF007CC9FF00C551FF00109B22FE6A9FF812FF00E443FD66C6768FDCFF00CCF8
            45BF68EF86CA729A9DDB7A66CDF8A07ED25F0E7237DEDCB01FF4EB2D7DDDFF00
            0C79FB327FD11BD07FEF993FF8AA3FE18F3F664FFA237A0FFDF327FF00154FFE
            213E43FCD53FF028FF00F221FEB3633B47EE7FE67C23FF000D21F0D89C9BDBD0
            71D45AB7F55A07ED1DF0CC9DCDA85F927AE6D9BFA28AFBBBFE18F3F664FF00A2
            37A0FF00DF327FF1547FC31E7ECC9FF446F41FFBE64FFE2A8FF884F917F354FF
            00C097FF00221FEB3633B47EE7FE67C283F68DF86048CEA379F536B293522FED
            1DF0B81E753BA3FF006E728C7EB5F73FFC31E7ECC9FF00446F41FF00BE64FF00
            E2A8FF00863CFD993FE88DE83FF7CC9FFC554BF097217F6AA7FE051FFE441713
            631748FDCFFCCF865FF68FF8565B1FDA77AC3D4DA49FC8D30FED1DF0BC3E5354
            BC0077FB13E7F41C57DD3FF0C79FB327FD11BD07FEF993FF008AA3FE18F3F664
            FF00A237A0FF00DF327FF1547FC425C87F9AA7FE051FFE447FEB3E33B47EE7FE
            67C2FF00F0D23F0C71FF00212BC61C9C35A4BD7F9557D4BF696F86F6F6B24D64
            6F2EE5030B0AD99058FF00BCC4003FCE0D7DE1FF000C79FB327FD11BD07FEF99
            3FF8AAB3A77EC99FB36E957D0EA367F06FC37E7C0DBE3F36D8CCA0F6251C953F
            88AA8F84F90C64A4DD476E9CCBF48DC4F89F1AD5AD1FBBFE09F9EDE1B9FF0069
            BFDA2A6FB1FC25F03DCE99A4BB6C7D49330C2A3BEEBA930B91E918DFEC6BE8DF
            83DFF04D5F0968F731F88FE3878965F16EA8CC25934FB591E2B20FFF004D2538
            966FFC863B106BED382082D608EDAD618E18625091C71A855451C0000E001E94
            FAFB9CAF25CBF25A7ECB014941792D5FABDDFCD9E3627195F172E6AD26CA1A0F
            87F42F0B6936FA0F86B47B2D2F4DB44D905A59C0B0C51AFA2AA80055FA28AF50
            E60AF84FF6B3D557E2BFED67E01F8450324DA6F826D8EB5AA2807E59E4DB2F96
            E3A10638AD80FF00AEE6BEE7BABAB6B1B59AF6F6E2382DEDE3696596460A91A2
            8CB3313C0000249AFCEEFD9C2EEEBE26FC40F891FB40EA71CA1FC4BAB4969A78
            99B73C36A18388F3DC2A7D9D07FD72A101F40D145156405709F1C7C17FF09FFC
            2BF10F872287CCBA7B46B8B40073F688BF79181F52BB7E8C6BBBA2819B3FB0DF
            C49FF8593FB37F8666B89FCCBFF0E2B787AF3E5C61AD828879EE4DBB4049EE49
            AF7CAF85FF00635D587C2BFDA5FE237C0FB975874EF11C635DD1959885DE877F
            971AF424C53364FA5AFB57DD1505051451401CBF8FBE177C3CF8A5A5FF00637C
            41F07E99AEDA804462EA10648B3D4C720C3C67DD4835F217C4BFF8263E88F72F
            AE7C10F1F5E787EF50978AC7546696156EC12E23FDEC607BAC87DEBEE5A294A2
            A4B964AE869B4EE8FCA6F147863F6C0F8105CF8E3C1375E20D1E00737F0C7F6D
            8420FE233C3F327FDB500FB56669DFB5478564B653ABF87B56867C7CC96E2395
            3FEFA2E84FE55FAD95C4EB7F03FE0C7897519757F117C25F076A77D3732DCDDE
            876D2CAE7D59D9093F89AF8ECCB80720CCE5ED2A505197787BBF82D3F0B9EB61
            F3CC6E1D72A9DD79EBFF0004FCD21FB527801BFD6691E2018E9B6DA03FCE5348
            3F6A3F022A9C695AF827B0B3B6C7FE8CAFD1FF00F8671FD9F7FE887F80FF00F0
            9DB4FF00E3747FC338FECFBFF443FC07FF0084EDA7FF001BAF31785BC3CBECCB
            FF000237FF0058F1DDD7DC7E6F7FC352F82F9034DD780F45B5B71FCA4A17F6A6
            F05E3E7D2B5F63FF005CA3FF00E3D5FA43FF000CE3FB3EFF00D10FF01FFE13B6
            9FFC6E8FF8671FD9F7FE887F80FF00F09DB4FF00E374FF00E21770F7F2CBFF00
            0261FEB1E37BAFB8FCE25FDA93C00416974AF1207FF662888FD66A43FB50FC3D
            6077E91E2363EF04247FE8EAFD1EFF008671FD9F7FE887F80FFF0009DB4FFE37
            47FC338FECFBFF00443FC07FF84EDA7FF1BA9FF885BC3DFCB3FF00C098FF00D6
            4C7775F71F9BC3F6A1F0101B868BAD873D48B3B7FEB25357F6A3F0511F3E8FAD
            647422D60FFE3B5FA47FF0CE3FB3EFFD10FF0001FF00E13B69FF00C6E8FF0086
            71FD9F7FE887F80FFF0009DB4FFE3755FF0010BB87BF965FF81317FAC78EEEBE
            E3F36C7ED41E03272FA16B44FAFD9E2CFF00E8EA957F6A3F002E0AE89AF02075
            10C43FF6B57E8FFF00C338FECFBFF443FC07FF0084EDA7FF001BA3FE19C7F67D
            FF00A21FE03FFC276D3FF8DD27E1770F3FB33FFC0987FAC78EEEBEE3F37BFE1A
            8BC081B70D235FE9DEDE03FCE5A78FDA9BC08A005D1F5EE0FF00CFB423F94B5F
            A3DFF0CE3FB3EFFD10FF0001FF00E13B69FF00C6E8FF008671FD9F7FE887F80F
            FF0009DB4FFE3747FC42DE1EFE59FF00E04C6B8931CBAAFB8FCDE6FDA9BC1249
            C691AF01FF005CD07FED6A17F6A3F028FBDA2EBB9EC7C888E3F39ABF487FE19C
            7F67DFFA21FE03FF00C276D3FF008DD1FF000CE3FB3EFF00D10FF01FFE13B69F
            FC6E9FFC42EE1EDB967FF81317FAC78EEEBEE3F393FE1A8FE1D30F9F46F109FF
            00B76B7EBFF7F68FF869FF00866136FF0060F88589EBBADA023FF4757E8DFF00
            C338FECFBFF443FC07FF0084EDA7FF001BA3FE19C7F67DFF00A21FE03FFC276D
            3FF8DD4FFC42CE1EFE59FF00E06C7FEB263BBAFB8FCE33FB517C3851FB9D075E
            1FF6EB6E3F94B48BFB5378071F368BAF83FECC10FF00F1EAF46FDB73C09F0D6C
            3E397C32F85FE05F87BE1FD0F740FAAEA834BD361B6FB5C124DB5564F2D46EDA
            B693633D3CC3585F103C15F0EB45F03EBDAADB781F43867B6D3A7689C58460A4
            9B084208EFB88AF8DE22C8385B87B1D43013A35273AB6B5A7B5DF2ABDFBBBFDC
            7AD80C66638EA33AEA714A3E5E573946FDA97C0A492BA56BE3D3FD16DCFF0039
            69C3F6A8F03FF169FE23E7AE2DADFF00F8E57D4BFB0FFC04F849AFFECDBE1AF1
            378C7E1978635BD53579AFAE25BAD4F4982E66DAB752C48BBE45276ED894819C
            726BDE3FE19C7F67DFFA21FE03FF00C276D3FF008DD7DA7FC42EE1EFE497FE04
            793FEB263BBAFB8FCE093F6A1F0032E068FE202739F9ADE0C1FAE25A6AFED3DF
            0F82FF00C827C460FB430E3FF4757E90FF00C338FECFBFF443FC07FF0084EDA7
            FF001BA3FE19C7F67DFF00A21FE03FFC276D3FF8DD2FF885BC3DFCB3FF00C098
            7FAC98EEEBEE3F37BFE1A8BC0C1B29A6788318FE2B680FFED5A55FDA97C0E1B2
            DA36B4C3DED2DF3FFA36BF483FE19C7F67DFFA21FE03FF00C276D3FF008DD1FF
            000CE3FB3EFF00D10FF01FFE13B69FFC6E8FF885DC3DFCB2FF00C0987FAC98EE
            EBEE3F37DFF6A3F01EECA685AD9CF5CDBC5CFE53520FDA8FC07C03A16B58FF00
            AF788FF39ABF487FE19C7F67DFFA21FE03FF00C276D3FF008DD1FF000CE3FB3E
            FF00D10FF01FFE13B69FFC6E8FF885BC3DFCB3FF00C0987FAC78EEEBEE3F387F
            E1A8FE1F0042E8DE20507D2DE01FFB56A33FB517820711E99AFEDF7B783FF8ED
            7E917FC338FECFBFF443FC07FF0084EDA7FF001BA3FE19C7F67DFF00A21FE03F
            FC276D3FF8DD0BC2DE1E5F667FF8130FF5931DDD7DC7E6EAFED4BE0B00FF00C4
            A75B24FF00D3AC03F512D1FF000D49E09230747D77AFFCF28FFF008F57E917FC
            338FECFBFF00443FC07FF84EDA7FF1BA3FE19C7F67DFFA21FE03FF00C276D3FF
            008DD3FF00885DC3DFCB2FFC098BFD63C6F75F71F9BC3F6A2F01743A26B98F7B
            785B9FC663522FED49F0FF00396D1FC403E96B6FC7E72D7E8EFF00C338FECFBF
            F443FC07FF0084EDA7FF001BA3FE19C7F67DFF00A21FE03FFC276D3FF8DD27E1
            6F0F3FB33FFC0987FAC78DEEBEE3F3993F6A7F878387D1BC4057FEBD2DBFF8ED
            20FDA9FE1E8CFF00C497C4007B5B403FF6B57E8D7FC338FECFBFF443FC07FF00
            84EDA7FF001BA3FE19C7F67DFF00A21FE03FFC276D3FF8DD4FFC42BE1DFE59FF
            00E04C7FEB263BBAFB8FCE3FF86A5F00739D27C427B006DE0207FE45A72FED4F
            E0043F2E8DAFE33FF3EB6E38FC25AFD1AFF8671FD9F7FE887F80FF00F09DB4FF
            00E3747FC338FECFBFF443FC07FF0084EDA7FF001BA7FF0010B387BF967FF813
            0FF5931DDD7DC7E6B6A7FB4F26A2D0E9BE01F0AEAB7FA95CB6C8A2B98D7973D0
            2C7117690FB022BB6F07FEC7BFB527C7E961D4BE276A23C15A04843F937B1ED9
            CAFF00B366841C8FFA6CC87EB5FA23E14F85BF0D3C09712DE7827E1EF86F409E
            75DB2CBA669705B3BAFA168D4123DABA7AF7F27E0EC9B227CF84A2B9FF009A5E
            F4BE4DEDF2B1C38BCDB178C56A93D3B2D17F5EA786FC12FD8DFE09FC10306A5A
            4683FDB5E20870DFDB3AB059A747F58971B21EF82A3760E0B1AF72A28AFA73CE
            0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
            0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
            0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
            0A28A2800AFCCEF126907E17FED99F113C23968EC7C4EC75AB52CB8123CC05C9
            0A3D15A5B841FEE57E98D7C19FF0511D0CF84BE2B7C2EF8CD0248227F3345D42
            51C22471C9E620CFAB25C5CFE095E171365DFDAD93E270695DCA0EDFE25AC7F1
            48EDCBABFD5B154EAF67F86CFF0001C6400EDD8DDF05471FA0AC3FD8C7C47FF0
            AB3F6ABF14FC2D9DCC5A5F8EED1AF2C136F06E610F3A01E8A236BB5F72AB5AFB
            8019E09CF3FBEC71F9D790FC6DBDD4BC0DE27F057C69D0A006F7C2DAAC2D2289
            0FEF115C4888C47F012AE87D4498AFC03C2DCD7FB3B3C5879BB46B271F9AD63F
            934BD4FB7E22C37D6306E6B783BFCB67FE7F23F5528AA3A16B5A6F89344D3FC4
            5A35CADC69FAADAC57B6932F49219503A30FAAB03F8D5EAFE9C3F3B0A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803
            C07F6E8F88FF00F0AE7F66EF12BDBCFE5DF789027876D3E5C863721BCE1EDFE8
            EB3907B102BCC3E097833FE101F859E1DF0D49179773159ACF7608E45C4BFBC9
            01F5C3315FA0158BFB65EAABF14BF696F86DF046D9966D3FC3D1B6BDAC2AB92B
            B9CEF11C8BD011140B83E973EF5EA54D09851451544851451401F3FF00ED037F
            71F0A3E2AFC34FDA12C12509A1EA69A7EA8611F3C968C58B463FDE89AE9327FB
            C2BF44A19A1B8852E2DE549629543A3A30656523208238208EF5F18FC74F05FF
            00C27DF0A7C43E1D8A2F32E9AD4DCDA0039F3E2FDE201FEF15DBF4635EAFFB0F
            FC4A5F893FB387862E2E2E15EFFC3C8DE1EBDE31B5AD801173DC9B768189F563
            52CB5B1EF54526F4FEF0FCE8DE9FDE1F9D20168A4DE9FDE1F9D1BD3FBC3F3A00
            5A2937A7F787E746F4FEF0FCE80168A4DE9FDE1F9D1BD3FBC3F3A005A2937A7F
            787E746F4FEF0FCE80168A4DE9FDE1F9D1BD3FBC3F3A005A2937A7F787E74174
            1D5D7F3A005A29BE6C5FF3D17F3A3CD8BFE7A2FE7400EA29BE6C5FF3D17F3A3C
            D8BFE7A2FE7400EA29BE6C5FF3D17F3A3CD8BFE7A2FE7400EA29BE6C5FF3D17F
            3AABAA6AFA768BA65E6B1A95DC70DA584125CDC484F091A296663F4009A00FCE
            2F1F6B3FF0B07F6DFF001CEBD0CAF359F852DC6956C49FF552C51A41220F41E6
            FDA4FE3543F689D5A6B3F84FAB46E1D1AEDA0B75CB7ACAA48FFBE55AB9FF00D9
            DAE6EBC42BE2EF889AD4A9FDA1E27D665B89CB1C6F724CAED9F4DF337E550FED
            3B24977E19D0FC3B60C1EE752D5915155B76E211940FFBE9D6BF9F738A8F38F1
            0A952DE34E704BFEDC5CEFF1B9F73848FD532394BAC937F7E8BF0B1FA2BFB35E
            8717877F67DF875A5470F9457C35A7CF2A63A4D2C0B2C9FF008FBB57A4D41A7D
            8DB697616DA6594623B7B485208907454550AA3F202A7AFE823E1828A28A0028
            A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
            A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
            A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
            A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
            A28A0028A28A002BE73FF82807814F8DBF667D7AE6181E6BBF0CDC5BEBB6EABD
            846C63998FB2C134CDF857D19599E29F0EE9FE2FF0C6AFE13D594B58EB56171A
            75CA8EA629A368DC0FF80B1A00FCF0F869ACC5E23F01687AD09DCCB359A24C4B
            2E0CA80A3F5FF694D58F18F8534EF17F87AFBC3BA8CA8915EA05F3038DE8C086
            5603A64102B80FD9DE6BCD1B4DF117C3ED7D443A8F8675696DE78580263392AC
            9F8491C9F9D7AFECB09173E7C59CF1B82F15FC85C4386A99067F5A9517CAE9CF
            9A2D7457E68FDC9A3F52C0D58E3707094D5F9959FE4CF041FB2578558E5FC4D7
            249E4E22849A53FB24F8501FF918AF08F5F222C7E99AF7730A13FBABB889EFFB
            B434F5825E57CE438F4502BB5F881C47FF00416FEE8FFF002263FD8B80FF009F
            4BEF7FE6782AFEC95E146C63C417BF5F223FF0A79FD91BC223AF89AEC7FDBBC7
            FE15EECB138E37CC0FFB310A4611A92AEF21CF5F9467F2353FF1103893FE82DF
            DD1FFE447FD8B80B5FD92FBDFF0099E0E3F648F0991C7896E4E0F3FB84FF00E2
            69DFF0C8DE1519CF88AF3DB16F19FE95EE6860E7FD28A738E42826A656DDCA5D
            C47B7CD81FCA9FFAFF00C4ABFE629FDD1FFE44164B97FF00CFB5F8FF0099E0C3
            F646F09E32DE22D43EA2CD08CFA74A43FB24F84075F14DD2FF00BD68A3FF0065
            AF7C4FB4648135B91D701CD2340581662A7D4E471EFCA9A3FE2207127FD053FB
            A3FF00C887F62E5FFF003ED7E3FE67827FC323F847191E2B988F5102FF00F134
            7FC3237854FDDF10DEBFFB968BFF00C4D7B9C8218F88E54391D04ABC7FE3B4D1
            7B2C67646AEDEF112DFCB155FEBF71274C53FBA3FE41FD8D97FF00CFB5F8FF00
            99E1C7F645F0C0196D6B5251EA6CD3FC2A36FD92FC24ADB5BC4D7687D1ACD7FA
            0AF7737F78C36F9578C3DE33FE2693ED5293F35A4849EE50123F4A7FEBEF12AF
            F98A7F747FF9113C9B01FF003ED7E3FE6787A7EC8DE0E71C78A6EFFF000163C7
            F2A737EC85E0F5FF00999AF49F6B58FF00C2BDBCDC8EA2193D800B8F5FEED35E
            FD939686438E389171FF00A054FF00AF9C4CDE98A7F747FF00911AC9B2FF00F9
            F6BF1FF33C3CFEC8BE14CE06BBA937D2CE2E7F5A6B7EC8FE1704E35DBFE091CD
            BC3FE35EE4BA9E4E0C572A7AF51C7E40538DC2BE708727B34A57F1EF4D71EF12
            FF00D04BFBA3FE42793603FE7DAFC7FCCF066FD937C28879F10DE11ED6F19FE9
            4E5FD93FC1AC768F10EA04E33C5AC47FC2BDD963E3734048E3A4B9EFFEED0634
            04044951F38C7A66ABFD7EE245BE29FDD1FF0020FEC5C07FCFB5F8FF0099E18B
            FB24F849B95D6F556FF76D203FFB3523FEC99E1045DCDAE6A4800C9F32DA1500
            7AE79AF7159EE636E256453C00107AD713F1AFC5C9E1FF00871AB4A27905D5EC
            5F6080347B41697E56C10DD426F61EE2BAF2FE31E28CC7174B094B14F9A72515
            A47ABB7F2F4DCC6B6579750A72AB2A6AD157DDF4F999FF00B0E781EC62BDF14F
            8F2D23736692FF006469AF2280C5370924271C671E474F535F5AD79EFC01F067
            FC209F093C3BA24B17977525A8BDBB0461BCE9BF78C0FBAEE09FF01AF42AFEA3
            84796295EE7E71277770A28A2A890A28A2800AF8075EF817A05D7C7FF12FC3FD
            56E66B085B7EA1A5986257DF139122C6011CED576191FF003CDABEFEAF993F6B
            4D3E5F08F8BBC11F196C564416373FD99A83C63E6311DCEA07D50DC2FE22BCCC
            E69E26AE5F5A382972D5E57CAD7F35AEB7EEF43AB072A70AF07595E37D7D0F3F
            FF008644F0903CF886F401D775BAAFFEC948BFB2378418FF00C8CB3633D963E0
            7E282BDD87EF155CDCCB2248A1811C820FE34863B452013B72467271FD6BF97B
            FE220711EDF5A97DD1FF0023F46FEC5CBFFE7DAFC7FCCF0B1FB22784F05BFB7E
            F48EC5608CFF00ECB4A3F644F089E5B5DD4947622D633FFB28AF745F281C25C7
            239C79BC1F6E31522B31C7EF66C0EC49C0FD697FAFFC49FF004152FBA3FF00C8
            87F62E5FFF003ED7E3FE6783B7EC8BE0C4386F135FAFFBD6683FA522FEC8FE0A
            638FF84AAE4FFDBBA8FE695EF063493969F24F3FBC7FE54DF2783B0A1278F940
            27F951FF00110388FF00E82A5F747FF910FEC5CBFF00E7DAFC7FCCF0B3FB2278
            331F2F89EEC9FF00AE317F8530FEC8FE0E5620F88AFF008F4B68CFF4AF737561
            C279DB875C46A4FF002A54924C93E5DC9E79FDD2FF008535C7DC49FF00416FEE
            8FFF00221FD8D97FFCFB5F8FF99E1A9FB227835C1C7892FB8F5B68C63F4A63FE
            C93E094EBE2E9971D7743171FA57BD2CB9E0DB4D93D498883FA1A89A08CE7759
            E54F3CC633FAE692E3FE24BEB8A97DD1FF0021BC972FFF009F6BF1FF0033C1D3
            F64EF043F4F15CEDFEEC511FE9528FD91FC18DD3C497DD7FE7DE23FD2BDCC2C3
            1709A691C768947EBB69C1FE5F96DD97BE7031F9EDA6F8FB893A62A5F747FF00
            9117F62E03FE7DAFC7FCCF086FD923C1A33B7C4B7A7EB6D1FF00406983F649F0
            89191E25B9C7A98231FF00B2D7BDEF638C40A07AF1FF00C4D0CAEE0816F00FF8
            17FF005A85C7FC49FF004152FBA3FE43FEC5CBFF00E7DAFC7FCCF05FF864AF08
            8073AFDE1C7A470FF85347EC99E13279D6B510BFDE16F191FCABDDD9A58CFCD0
            C6475F979FE94C3A815CAFD92E8F3CED8F8FC2A971EF12FF00D04BFBA3FE4279
            365FFF003ED7E3FE67860FD927C26719F105FAE7A6EB48C5483F644F0A1FF998
            6F08EDFB88C67F4AF778EE637C332C8BC7491071FAFD2A51244CA364B11E3B9E
            9FAD43F103897FE829FDD1FF00E443FB172FFF009F6BF1FF0033C09BF648F092
            025B5EBD3819F96288E7F4A8C7EC9BE1427E5D4F5461EA21871FCABDED83E702
            388AFA890F4FA629CA586D0A428E99CF18A6B8FF008916F8A97DD1FF0020FEC5
            C07FCFB5F8FF0099E0F17EC8DE149065B55D553DCDBC069CFF00B23783A3E7FE
            122D4811D3FD1233FC857BB994600FB5A0F505C8FF00D9AA16B841925B763FBA
            EC7FAD1FEBFF0011BFF98A97DD1FF20FEC5CBD7FCBB5F8FF00998BE05F0B5AF8
            13C316DE15D2E596786DCBB34B2C4C1A42CE589385C77C7D00AE57C456927897
            F691F833E1611095535EB5BD9A2C643422E6267CFF00C0217FD6BD0BED8C5494
            59013D82127FF42AE73E065B5C78A3F6EFF0D49E5978FC33A3DCCF302B8D8A6D
            660A48FF007EE53F4AF6FC378D5CCB8A1632BBE69A539B7DDB566FEF91C99FB8
            61F2EF650D16897CB5FD0FD23A28A2BFA58FCF428A28A0028A28A0028A28A002
            8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
            8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
            8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
            8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
            8A28A00FCD2F8B7A11F861FB6CF8A74A8D25B5D3BC6F6ABAC5B04603CC7957CC
            91F9E399E2BA03EB5D619B82635BF6E99DCCB8FE75EB9FB62FECA9E3AF8E7E22
            F09F8E7E15EBBA2691E20D0629AD2E65D4E79A11240583C5B1A38A4E518CDC15
            C11275E307C3BFE188FF006DAFFA2B3E091FF715BBFF00E42AFCA78CFC3FC571
            1662B1D83A908DE293E6BDDB57D744FA597C8FA6CA73CA781A1EC6AC5BD74B5B
            63495EEF1F2DBBF3CFCE3AFE669C7EDCDF761B7E4F4651592DFB0FFEDACC496F
            8AFE0824F04FF6ADDF3FF9254D1FB0D7EDA60E47C56F0483EA355BCFFE42AF92
            FF0088439A7FCFFA7FF937FF00227A9FEB4E1BF925F87F99B605C9237490C607
            609FCB8A90B7CB86BB7DD9E80F1FCAB047EC3BFB6A8E9F163C15CF3FF216BCFF
            00E42A78FD88FF006DA1D3E2D782C7FDC5AF3FF90AA5F8419AFF00CFFA7FF937
            FF00223FF5A70D6F825F87F99B84A31C079D8F4385CE3E98149893195B477CFF
            00CF4426B09BF61FFDB59B96F8ADE0827D4EA9779FFD21A6FF00C30DFEDA5FF4
            54FC0C33E9A9DDFF00F20D1FF107F35B6B5E9FFE4DFF00C887FAD386FE497E1F
            E66FEC8F1896DA35CFFB2A3F9D45B6DC9E24C0E4E03A707F95628FD86FF6D31D
            3E2AF8207D355BBFFE42A907EC45FB6D0E07C5BF067FE0DEF3FF0090A85E0FE6
            ABFE5FD3FF00C9BFF9117FAD386FE497E1FE66A2471907377267B61D6942479C
            25DCED9E402777F215927F622FDB608C1F8B1E08FF00C1A5DFFF0020D07F621F
            DB608DA7E2C78271FF00615BBFFE42A7FF00108B367FF2FE9FFE4DFF00C887FA
            D186FE497E1FE66CAC7B81652EDD064C6C07F2A6C912630D82578390768AC66F
            D877F6D46E5BE2B78209F5FED5BBFF00E42A5FF861EFDB58E33F167C15F5FED6
            BCFF00E42A5FF108334FF9FF004FFF0026FF00E443FD69C37F24BF0FF32FED84
            1E8B91D309C7EA29DE74EB910338C1E46F503F2CE6A8FF00C310FEDB3FF457FC
            167EBABDEFFF002150DFB10FEDB2C30DF17BC1447A1D5AF7FF00906AFF00E211
            66BFF3FE9FFE4DFF00C88BFD68C37F24BF0FF33421378FB4CAD9038600134E68
            9806DCBB891C65881FCC565FFC30E7EDA9FF00456BC11FF835BCFF00E41A51FB
            107EDB03A7C5DF050FA6AD7BFF00C8352FC21CD5BBFB7A7FF937FF002235C538
            5FE497E1FE65E299627CC895B8C159738FAF39A9234973FF001F2CDFEEBB6056
            6FFC3107EDB07AFC5FF05FFE0DEF7FF90A8FF8620FDB63001F8BBE092074CEAD
            7A7FF6C69BF08735FF009FF4FF00F26FFE443FD68C37F24BF0FF00335F746B9F
            3DA6F6C2FF00522BC9BC7F6517C46F8C7E07F85B6DE7496627FED3D4D1981531
            AE49040E84471C839FF9EA3F1F43FF008620FDB5FF00E8ADF81FFF0006979FFC
            835C77EC71E1FD575EF1878B7E26788B534D56E6DB6E8F05F264C73B705DD0B2
            A9C0448402541C3F20735F49C23E1BE2B22CD218FC654849413B28DFE26AD7D5
            2D937F3B1E7E699FD3C6619D1A5169BB5EF6D8FAC7A514515FB11F2414514500
            1451450015C0FC76F05FFC27DF0A3C43E1F8A1F32EBECA6EAD001CF9F0FEF100
            F762BB7E8C6BBEA2819F2D7C0EF162788FE1B69524F75726E34E53A74DE58500
            18B013DC9F2CC649F526BBBF3DD9B1E7DDE01EA707F9578868BF06FE2B6A1FB4
            3789FE0C7C28F1A699E1B7B8336B3671EA5772DBC17109DAEB1C7E5C52967549
            0FF081885B9E00AF583FB107EDB27AFC5DF049FAEAD7A7FF006C6BF09CDFC29C
            662F1F5B1184AB08D39C9B49F35D5DDEDA26B4E9E47DA6178968D2A308558B72
            4ADD3FCCD832BB821D988EC1F9CFE5CD0BE6F54099C7AB1FE558CDFB0F7EDACE
            30DF16BC0E47BEAB787FF6C69A7F619FDB4C9C9F8B1E073FF715BCFF00E41AF3
            3FE20FE68F7AF4FF00F26FFE44E9FF005A70DFC92FC3FCCD9737614125541E30
            DB80FC2ABC86E0E1FED7129CF40FDAB3C7EC39FB6AAFDDF8B7E091F4D5AF47FE
            D8D3C7EC43FB6D0E9F17FC17FF00837BDFFE41AA5E10E68BFE5F53FF00C9BFF9
            113E29C33FB12FC3FCCD156BD2BF2DD31CF0005E31F95581BDD46F562475CC79
            FE958A7F61FF00DB5CF27E2E7824FD756BDFFE41A4FF00861DFDB57FE8ACF81B
            8FFA8A5E7FF20D27E1066AFF00E5FD3FFC9BFF00910FF5A70DFC92FC3FCCDDD8
            3397840E7FBAC0E3F0A47F276F11153D06588CFE66B147EC43FB6CA8C0F8B7E0
            71FF00715BCFFE41A3FE188BF6DAC63FE16EF8239FFA8ADE7FF20D4AF07F355F
            F2FE9FFE4DFF00C88FFD69C2FF0024BF0FF334CC2C705562C9E0860CDFCB352C
            70B20CB5B47D78DAA47F3C5630FD87BF6D50303E2DF8200F41AADE7FF20D03F6
            1EFDB540207C5CF04807A8FED5BCFF00E41AA7E1066AD5BDBD3FFC9BFF009105
            C5385FE497E1FE66E7967736D836F70437F81A410B124B472FFBD893F9F4AC23
            FB0D7EDA47FE6AC781FF00F06979FF00C8340FD86FF6D31C8F8B5E091FF715BC
            FF00E42A3FE20FE6BFF3FE9FFE4DFF00C88BFD6AC37F24BF0FF3370470904872
            0FF78918FCCD3921627E6B87651CFCA993FA2D627FC30FFEDAFDFE2E7824E3B9
            D56F0FFED8D35BF61CFDB4DB96F8B3E0727D4EA9799FFD21A5FF00107F35FF00
            9FF4FF00F26FFE441F14615FD897E1FE674262808FDEADC36391FBBC7E59150C
            AB68497582E029FEF600AC51FB0EFEDA8BD3E2CF81FF00F06979FF00C834BFF0
            C41FB6B7FD15BF03FF00E0CEEFFF0090685E0FE6ABFE5FD3FF00C9BFF911FF00
            AD385FE497E1FE66996B7E4EE954E30374BC7F3A58D6066DCE63C7AB94FCAB2F
            FE1887F6D8FF00A2BBE09FFC1ADE7FF20D21FD877F6D43C9F8B3E073F5D52F0F
            FED8D57FC421CD5FFCBFA7FF00937FF222FF005A70DFC92FC3FCCDD516C09633
            C60F608EA38FC291A4B70C0BDD3E31C6D9B9CFE78AC31FB0EFEDA80E47C5AF03
            8FA6A979FF00C834A3F620FDB60723E2F78287FDC5AF7FF90A92F07F355FF2FE
            9FFE4DFF00C88DF14E1BF925F87F99AFE75BEFC35DDC0FF7646C9FCF8A4FD853
            4F9B5CFDA9BE28F8C013243A5E96749673CE1DEE220BFA59BD650FD887F6D804
            91F17BC1433D71AB5E0FFDB2AFA07F631FD99BC6DFB3DDA78C350F885AFE91A9
            EB5E2BBBB69643A64B2CB1AA43E690CCF2C7192CCD3BE46DC0C0E4E78FB7E06E
            05C570BE32A62B155232E68F2AE5BF74DEE976478D9CE734F31A51A74D35677D
            4FA4E8A28AFD38F9D0A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
            00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
            00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
            00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
            00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
            00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
            03C77F6BCF8903E177ECF5E30F10417022BFBCB23A4E9F89363FDA2EBF74190F
            F79159E5FF00B666BC03F670F067FC20FF0007BC3FA74B16CBBBE87FB4AEB230
            7CC9FE700FBAA145FF0080D49FB7B6AF27C42F8A7F0BBF678B39246B7B9B93E2
            0D5E30060C20B471907A82B1C779C7FB6B5E8EAAA8A11142AA8C0006001E94D0
            98B451455121451450014514500145145007CFFF001EB519BE12FC5FF865FB42
            592C8B1691A92E9BAB344A0B3DAB6E2C83DDA17BA5C9F515FA271C91CD1ACB14
            8AE8EA19594E4303D083DC57C5BF1E7C17FF0009EFC27F10E81145E65D0B5377
            6800C9F3E1FDE281EEDB4AFD18D7AFFEC4BF1257E25FECE3E16BC9A7592FF418
            8F87EF8007E57B60163C93D59A030393EAE6A596B63DD68A28A4014514500145
            1450014514500145145001451450014514500145145001451450014514500145
            1450014514500145145001451450014514500145145001451450014514500145
            1450014514500145145001451450014514500145145001451450014514500145
            1450014514500145145001451450014514500145145001451450014514500145
            145001451450014514500145145001451450014514500145437B7967A759CFA8
            6A1750DB5ADAC4D34F3CCE1238A3504B3B31E154004927800578BCBFB6CFECA7
            0BB23FC6FF000E92A483B5E461F810983F85007B7515E16DFB71FEC9CBD7E36E
            87F824E7FF0069D46DFB75FEC96BD7E35E8FF85BDC9FFDA7401EF145781B7EDE
            5FB23AF5F8D3A5FE167767FF0069546DFB7D7EC88BD7E34587E1A7DE9FFDA340
            1F40515F3D37FC1407F6405EBF19AD3F0D2AFCFF00282A36FF008284FEC7ABD7
            E3241F868DA89FE56F401F44D15F3937FC1443F63A5EBF1893F0D07533FCADAA
            36FF00828BFEC72BD3E2F337D3C3FAA7FF00235007D23457CD2DFF00051CFD8F
            17A7C5599BE9A06A5FD60A8DBFE0A43FB200E9F132E9BE9A0EA1FF00C66803E9
            AA2BE616FF0082937EC863A7C43BE6FA6857DFFC6AA36FF8295FEC8E3A78EB53
            6FA68577FF00C6E803EA2A2BE586FF0082987EC943A78C7576FA68773FFC4D46
            DFF0535FD93874F146B6DF4D127FF0A00FAAE8AF941BFE0A75FB288E9E20F103
            7D34596A26FF00829FFECAA3A6AFE246FA68CFFE3401F5A515F2437FC1513F65
            81D2FF00C50DF4D1CFFF00175137FC1527F65B5E92F8B1BE9A40FEB25007D794
            57C7EDFF00054EFD97C744F1837D3484FF00E3B51B7FC154FF006625E967E356
            FA69317F59A803EC4A2BE376FF0082AC7ECCA3A695E396FA69507FF24544DFF0
            55DFD9A57A683E3D6FA6976DFD6E681D8FB368AF8B9BFE0AC5FB360E9E18F882
            DF4D32D3FF0092AA36FF0082B3FECE0BD3C21F115BE9A6D97F5BBA047DAB457C
            4CDFF056AFD9D7F87C11F118FD74FB11FF00B775137FC15B3F67D1F73C07F108
            FD6CEC87FEDD503B1F6F515F0EB7FC15BBE037F0FC3EF1F1FADB590FFDB8A8DB
            FE0AE1F0387DDF873E3A3F58ACC7FED7A02C7DCD457C2ADFF0571F82E3EEFC34
            F1A9FA8B41FF00B56A26FF0082B9FC1F1F77E17F8C4FD5ED47FED4A02C7DDF45
            7C18DFF0575F84E3EEFC2AF169FACF6C3FF67A8DBFE0AEFF000C07DDF84BE283
            F5BAB71FD680B1F7BD15F01B7FC15E7E1C0FBBF083C487EB7D00AC8F15FF00C1
            57FC3FE25F0C6B1E1EF09FC30D774DD5F51D3EE2D6C6FA4D462C5A4CF1B2A4D8
            55C9D8486C0EA46323AD0161FF000DF554F8C9FB4F7C4EF8DBB927D36CAE3FB1
            346957263785311AC899E84C50AB11EB39AF7BAF29FD983C19FF00085FC1AD12
            09A1F2EEF5653AB5CF1825A6C14CFB888463EA2BD5AA910F70A28A298828A28A
            0028A28A0028A28A002BCBFF0062BD5BFE1577ED11F127E03DD3F95A7EB006BF
            A2A3498405704C71AF76314CB923B5A9F4AF50AF9CBF693D635AF837F127C03F
            B45F85AC92E2F3459DF4FBA858ED5B842AE444CC01C6F8DEE10B609191E94994
            8FD22A2BF321BFE0AFDE2DFE1F823A40FAEB529FFDA551B7FC15F3C6C7EE7C16
            D0C7D75698FF00EC952558FD3BA2BF301BFE0AF5E3E3F77E0DF87C7D75298FFE
            CB5137FC15E7E231FBBF083C363EB7D39FE94058FD44A2BF2E1BFE0AEFF13BF8
            7E12785C7D6EEE0FF5A89BFE0AEBF15CFDCF855E131F59EE4FFECD4058FD4CA2
            BF2BDBFE0AE9F17FF87E17783C7D5EE8FF00ED4A8DBFE0AE5F19CFDCF869E0A1
            F5FB59FF00DAB4058FD54A2BF299BFE0AE1F1BFF0087E1CF8187D63BC3FF00B5
            EA36FF0082B77C783F73E1EF8087D6DEF0FF00EDC50163F5768AFC9E6FF82B67
            ED01FC3E03F87C3EB677A7FF006EAA36FF0082B5FED107EE781FE1D0FAD85F1F
            FDBBA02C7EB2D15F92ADFF000567FDA3CF4F077C395FA69B7DFF00C9751B7FC1
            58FF006926E9E17F87ABF4D32F3FADD50163F5BA8AFC8D6FF82AEFED2C7A681E
            015FA69775FF00C9351B7FC1567F6993D348F02AFD34AB8FFE48A02C7EBB515F
            908DFF000553FDA75BA5978297E9A4CBFD66A8DBFE0A9FFB501E9178397E9A4B
            FF00F1DA02C7EBFD15F8F8DFF0549FDA8DBA4BE125FA6907FAC951B7FC1517F6
            A73D2F7C2EBF4D1C7FF174058FD87A2BF1CDBFE0A7FF00B551E9AB786D7E9A32
            7F8D31BFE0A77FB569E9AF787D7E9A2C54058FD8FA2BF1ADBFE0A6DFB58B74F1
            3E86BF4D120FEA2A36FF008298FED687A78C3471F4D0EDBFF89A02C7ECC515F8
            C6DFF052CFDAE1BA78E74C5FA68769FD52A26FF8293FED767A7C42B01F4D0ACB
            FF008D50163F6868AFC5A6FF0082917ED7EDD3E255A2FD341B0FFE3349FF000F
            17FDB21FEE7C4F8FFE03E1ED38FF00ED0A02C7ED3515F8B1FF000F0CFDB464FB
            9F149C7FBBE1CD34FF00EDB534FEDFFF00B6BC9FF354AECFFBBE1BD347F2B6A0
            2C7ED4D15F8AA7F6F3FDB664FF009AA1A8FE1E1EB01FCADA9A7F6E4FDB6E4E9F
            133593FEEE83643F95BD0163F6B28AFC523FB6C7EDBB274F893AF9FA6896A3F9
            5BD30FED99FB6EC9C7FC2C8F131FF7747807F28280B1FB61457E517ECC7FB7DF
            C69F0D7C68D33C37FB4178C2F350F0D6AF22585E8D4ACE2824D364931E55CE55
            1595412BB81E36316C640AFD5D04119140828A28A0028A28A0028A28A0028A28
            A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28
            A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28
            A0028A28A0028A2A0D4350B2D26C2E754D4AEA3B6B3B385EE2E2795B6A451A29
            66763D8000927DA803E31FF82A07C7AFF857FF0009ADFE126857BB35BF1D6E5B
            BD8DF343A5C6479B9F4F35F6C63B15128ED5F18FC28FD85BC5BF133C09A5F8E2
            EBC6369A1AEAF199EDED25B17964F27242392180F9C0DC3D88F5A8BC41ABEAFF
            00B717ED7971A8B7DA1742BABAC46A720D9E876C70A3FD9671FF0091673EB5FA
            3D1C2BA7594163631C505B5B46B0C31C6A02C68A0055001E00000C7B503D8F85
            87FC13735A070FF166C971FF0050793FF8ED24BFF04E1D522E5BE2E599FA68B2
            1FFDAB5F714F22B02247626B3EE1D0E0F9723F6E59A815D9F131FF008276DE28
            CBFC5CB61F4D118FFED6A41FF04F78973E7FC65863FA6879FF00DB915F664D38
            0495D3DBF36AA8E55C9DD67E59C7AFF88A02ECF8E5FF00602B04C81F19C311DB
            FB000FFDBAA85FF60AB65E13E2B3C87DB4403FF6BD7D853C2A47F0F1EA17FC2B
            1EE1191894B8E09E7040FF00D9681DCF949BF60E55527FE1644CD8F4D207FF00
            1EAAD2FEC3D0423E7F88570C7D06963FF8ED7D4370CE8EC5AEA6C7B4BFFD6AC7
            BD962906D335D9F6DC4FF5A05767CD137EC6FA74070FE3DB9FC74E03FF0067AA
            52FEC99A446D81E3A9CE3D6C80FF00D9ABE8CB9F2B6909BF3DF70C9FE759931F
            2864EDC7B81C7EB405D9F3FCBFB2BE8B10FF0091D6E5CFFB368A7FF66AACFF00
            B33E871121FC577DC7FD3B27F8D7BDDC5E2019F357FEFDFF00F5EA94B751CD80
            D72A3FED9D0176784FFC338E884903C4B7D8EC4C283FAD35FF00672D21064788
            AF9FD840B5EC77505BBB9CDC1F5E0B0ACD9D4464F95E636381F393405CF2597E
            0168716376B7A89FF8046298BF02FC36DC1D77515FA88ABD53CDBFC6024A3DB8
            3FD29B9BCC12F2B83E9B07F8501767987FC287F0D76D775373E8B12FF8528F81
            3E19032DA96B8DFEEC2BFF00C4D7A6F9EC38333FFDF03FC291A66C01E74DF8D0
            17679C47F01FC2ADF7AFF5D03D7118FE6B53AFC03F0671BB56D6B3E9BE1FFE22
            BD04CC54002E793DB6E6A684CD2F49403EA1707F95017679E47F007C14DC1D47
            5DCFFD75847FED3AB11FECE9E0F9318D4F59F7CCD18FFDA55E8F0D9DDC983E64
            DB7D7728FE95716D35088E619E738EBF3C647F2A02ECF3A87F666F064832DAA6
            B1EF8B88BFF8DD598FF663F0231C1D435B23D7ED317FF1BAF48B63ABA9C86933
            EB98EB52D9B512B9B8040EFCA8FE5405CF2E4FD97BE1FF00FCFCEBCC7D3ED117
            FF00115662FD963E1F91961AF11FF5F71FFF00115EB904D22AF0411E9E691576
            DF5021807B757FADCB50173C8ADFF651F87121CB9D682FAB5DA8FF00D92B4E1F
            D923E143100CFAA13E86F80FFD96BD7A0BFB72C165B58403DBCC2D8AD9B56B17
            0364B121C74080D0173C5E2FD8FF00E13103726A6C7D3FB433FC96AF5AFEC71F
            086419934ED608F55BF3FE15ED5108411896162BCF312FF8D5D8E4DE3F77F673
            EFE48FF1A02E78C43FB19FC1238DFA4EBADF5D40E3F4ABD1FEC55F049C851A1E
            AD93D09D49EBDAAD2DFCD41B8DB1FAC55A96B671A48AAD15B963D32BC7F3A00F
            067FD8ABE08404ABF87F5273EA35297FA1AF2AF887FB3FFC38D17E297827E1CF
            81748BBB6BFD6E6F3351696EA494A5A170372E4E3EEA4E4F7F9057DA77F69179
            BB0C56FBFF00D95FFEBD7CFF00F03AD97E217ED11E36F894CA9269FE1E5FEC9D
            3994E632C731EF43E852391BFEDB50173E988618ADE14B782358E289422228C0
            55030001E98A7D1455901451450014514500145145001451450015E7DF1F3C17
            FF0009EFC26F10E85145E65DA5B1BCB40073E7C3FBC503DDB694FF00811AF41A
            2819F9A5E0DF09F8275AD0A2BBB9F0E24B7319314ECB03329607D4772A549FAD
            6E8F87DE050727C396A83FDAB635A7AEE82DF0E3E30F8AFC0CA6486CE4B837B6
            0AA70BE53E1D140EF84700FF00D73357BCF61FF2DA41F54A828E7FFE104F0121
            04F86EC5FE91A8FE66A48BC05E069586DF0A5901FF005C94D6F66E4825267F6F
            901FE94E12EA007494FE007F4A046743F0EBC18DFF00329E98A3D5ED14D5B4F8
            7DE044C6EF07E90FFF006EAB57212EF81309171FED115A305BDBA9044CC33EAE
            C68028DBF807E1C6011E08D219BD0DA211FA8AD4B5F87FF0E4B61BC0BE1E1FEF
            E9E9FE15A10CD1438C5CA9E3BA1AB905EA39F9A553FF006CFF00FAF401521F87
            DF0D8101FC05E1723D469D19FF00D96B5ADBE1B7C3372367C3DF0D1CFF00D426
            03FCD2A58641374287DF007E99AD1B411A8C3E48F61FFD7A002D7E147C3F73F2
            7C3DF0D2E7A03A2DBFFF00135A96FF0007FC0253F79E01F0EFD5749B71FF00B2
            D3AC5E18D81596E973CE013FE35B30C8D201E5DCDC63FDA97FFAD40CA967F09B
            E19438171E05D0F3EA34DB7C7FE815AF6DF0D7E12C4C18F833401CF46D32D9BF
            4D956A1577F95AE5B6F7CB03FD2B5ED6150030656E3AE17FC28029A7C3DF857B
            730782FC325FD3FB2ADBFA2D5D83C03E000B88FC03E15381D4E95173F8EDAB88
            1100FF0047121CFA8FE82ADC53F63A730C7A16A044369E04F029C2AF807C2ABE
            FF00D931FF003D95757C07E0C53F2F83FC3A39E89A543C7FE395340E9B8116F2
            478E782C2B421911790EFB8FAF340CCEFF00842BC2A8DFF22A684A3B7FC4B621
            FF00B25598BC21E15C00BE1AD147B9B18C1FD12B5EDE6B82DC499FA81FE35316
            7FE39063BFCA3FC6803197C25E1919DBA369CA7D16CD07FEC94FFEC1D0A1E174
            9B251FF5EC87FF006515AD8B574E4A0FAA67F91A8960B2030BB4B7B03FE34019
            EFA6E9EAA3C8D2EC48E808817FC2A01A544EF8FECEB507D5601FD40AD8601400
            22240F45A6EFB9770238DC81FC3B706802943650459DD6F0607A44B9A9563B1C
            F28807B803FC2AEA473E726065CFD2831478C35BC99F68C1A008162B4500A161
            9E7E5C63FF0042A79470B8591C8F64EBF8E6AC850B1FCB0CDC0CF298FE94CF9D
            B250C83FCFD2802A793745B89651F507FA9A63F9AAC435CCABCF1D0FF5AB1709
            70081B9DBFCFD2A94E0E0ABC2E48F5068023BBBAB88F23ED591EF1AFF8D66CD7
            528525AE011ED1AF152CC240C192D149F75FFEBD5299EF14922CA204F7283FC6
            81111BEB2407CE7766F5507FA0ACEBABAD2A663BE090B7FB4CFF00D31571DA56
            C89634527FBB9FE86AA5C0520E643C751B8FF8D033E6EFDB6FE16C3E38F075AF
            C5AD02D33ACF85208EC7585404B5D699BB6C337A9681D8231E4F96E878111AFA
            8BFE09D1FB47FF00C2E6F846BE08F125FF009BE2BF03C71D94E646CBDDD86316
            F3F3CB100796E7939456272E2B94996D409239A38EE6DA78DE0B8B7983347344
            EA5248DD73CAB2B3291DC135F16685AFEB9FB12FED3F65E27D10DCDCE8024F31
            632DCEA1A2CED892163C03226D2B9200F3610D8C6320D6A7ED95159DE1CF10E8
            DE2DD034EF147876FE3BDD2F56B58AF6CEE633959619143230FA822B46810514
            5140051451400514514005145140051451400514514005145140051451400514
            5140051451400514514005145140051451400514514005145140051451400514
            5140051451400514514005145140057C5DFF00053DF8F5FF000AF3E11C1F0A34
            2BDF2F5BF1DEE8EE7637CD0E97191E713E9E6B6D8C6782BE6FA57D957D7D67A6
            595C6A5A8DCC76D6B6913CF3CD230548E350599989E8000493ED5F8C1E27D675
            6FDB8FF6BE9AF775C2E837577E5C2307367A1DB1E38FE167193FF5D67A068FA2
            3F605F8447C0BF0D66F88FAB5A04D5BC5FB5EDCBAA968B4F427CB033D3CC6DCE
            7D57CBF4AFA7A6BB91DBFD6055FF00AE6B4C823D3F4EB2834DB1B58EDED6D635
            8618920DA91C6A30AA307800002A09EE201C19517D8A114088A7B8767CFDA430
            FF0072B36EEEB6B7CAEA4FA9C8ABD35C423052E63FC377F85519DEE9FE68DD0F
            E07FAD0050BAD4422904A67EA6B3E4BA6642DFB93FF023FE35A131D479C88891
            EA545675C4F751A932C3111ECE28032EE2E2E324AC517D4BBFF8D645D6A12213
            BD621EE0126AFDFDD2E7734239FEE9AC1BC78CB108719E996C50223B8BC88AE7
            70E7A8C019ACABBB885F236C9D3B49C52DD10415F2A3241EA65ACD96551C3C11
            9FC7340CAB752E490A1C8FF7C66B3277908C451127FDA2BFE357A7689D8816CA
            3D302B2AEE0720F976E54FAE71408AB731CAC398B07E83FC6B327B67562C4AE3
            D302ADCD05C22EF2EE3DB79AAC4A0C997CD3EDBB340199712CB1B645B1C7A851
            5524D4272306D641EFE556ABCF6DBB6959FDF2054334CA462291D7EAA28032D6
            E1DF80AE01F5DC2A3686466256423FEFAABD2481461643BB1D715089675E7CC2
            DFF03C50044B05CA0CBCCDC7FD3226A459D7690E878F55C520B9D4643B565C01
            EAE6A50B7B230560ADECDCD00352EE11F2FD9771F6502ADC574AA06D86E47D3F
            FD74B15AB27335B40DF8D4EAB0A83B2DA353EC5A80245324D87125CA8EB82D8F
            EB56E28FCCC17127E27355E382E1C831C079FAD5EB7D2AF6421A48B03DB8C500
            5882384B6D685BFEFB02B4ADA050798C9FACF5561D39A3E1971FF01CD685BC4A
            84001BFEF8A00BB6C628BAA1F6EF5A119DC41890FF00DF23FC2A1B44B76603CC
            7C8E836D6A409B4FCB29C7FBB40125B5AB3A64C601CF5C8E3F4AD8B4B455037D
            CA2FB8193FCAA95BAC98DCD381FA66B4AD61925C2ADC024F4C8068197EDEDD14
            864BD8FF0014AD4B58D00C854627FE99915422B7B84C0D85B1D76C62AFC13188
            03259CA4F4F9411401A50213C1B70DEC01157E2493209B6518E997FF00EB565C
            37D19E04570B9EDB8FF855E590C836C6ECB9EECE06280399F8C7E2E7F027C38F
            1078B12358A7B4B364B67420EDB89088E23823901DD49F606B8CFD95ED7C33E0
            8F83FA60BED7B4B82FF5991F54B957BB8D586FC08C1C9CFF00AB5438EC49AED7
            C7DE01D07E22787FFE11AF159B89EC8CC971FE8F7211B7A8201C8EBD4F15E5B2
            FEC9FF000622240B0D70FF00DBF9FF00E269AD00F7AFF84BFC243AF8A348FF00
            C0D8BFF8AA3FE131F088EBE29D23FF0003A2FF00E2ABE7D6FD957E1030222D27
            5BC8E85AF4FF004155DBF654F85DDB4ED557EB76C68B8AC8FA27FE132F080EBE
            2BD1FF00F03A2FFE2A93FE134F070EBE2CD1BFF03E2FFE2ABE6DB8FD973E1840
            70D05F8F4FF4B6AA327ECD7F0C541296D7A48EDF6C6A2E1647D3E7C6BE0D1D7C
            5BA2FF00E07C5FFC551FF09BF82C75F17E8BFF008308BFF8AAF959FF00676F86
            8A322D6F78EBFE92F55AE3E00FC338541FB2DF67FEBE1E8B8591F58FFC271E0A
            1D7C61A27FE0C21FFE2A93FE13AF048EBE31D0FF00F0610FFF00155F1F4DF03B
            E1F2B7C9617B8EDFBF7FF1AAAFF047C13CF9767747EB338FEB45C2C8FB2FFE13
            BF038EBE32D0FF00F0630FFF0015487C7BE051D7C69A17FE0C61FF00E2ABE2CB
            8F827E184198B4E9CE3D6E1FFC6A8BFC24F0CC470FA4CFFF007FDFFC68B8591F
            707FC27FE041D7C6BA0FFE0CA1FF00E2A93FE160780C75F1B681FF0083287FF8
            AAF8707C33F06AE43696E707BDC483FAD31FE19785187EEB4BC7D6E64FF1A2E1
            647A1FED7971E1AFF849FC29F123C39AFE997D2C5BB4EBF4B4BA8E671182590E
            D527AAB4C327FD9AE3CC734C37C72900F4022FEB5852FC35F0F46D83A6FE53C9
            FE35BB1FDB6C618E085F6C71A88D577938006052191982607E790F5E7EF0A91A
            592218F9987A8DC6A4F3AE241CB904F53E61A9239380B24A4FE14088A2D42651
            85B691863FE7966AD45713CA726D5BF150054904A1490F2B15EDF20FF1AB027B
            60400B31FA014012C5034A415DAA7AE302B4EDA1910FFABCFD00E6A82B44CA36
            0994FB9C5588229E5C9577E39FBE680362032AE4491607A8DBFE35A36D2918F9
            5C0F76158B6B04B9FDE40CDF8E6B5A009105CDB0CFB8C8A00DFB39E2400E25FF
            00BF95AF6F770F237607A704D7350CD18C6CB78C7E95A16AD8F98C31E4F3FEB7
            06819D35B6A0DD1162207AA915B16F7370707CA888FF007DFF00C6B97B564180
            C473D83E6B7AC6E23DC1522CE3BB1E2803A0B7B8709922207DDDBFC6AFDA6A20
            0DA4A67D89ACEB5B99E4188A08C7BEF15A3036A38076C23D832934017E0BA2D2
            00CCB8ED824D69C73B820ADC051FEE566C26F410D2B47C7A8FF0ABD0DC231025
            B94CF7CEEFF0A046A477522B0659C30FFAE4B9AB915CB49F36C56F62A82B262B
            8B7DD813C6727B231ABB0DC423A007E9093FD68197F73BA805447E80381FC8D3
            0451F224908CF7F37FFAF4D1344CB8000FFB678FEB4312EA36C831D33D3FAD00
            47322A9FDDDD91EDBC9AAEE58B80F78593D0126A56801E5E4047FD74C54462B6
            570598107B17DD4012C51DB13F333119FEE9C559315B11B63441FF00003FE155
            96180F2BB107B29A9900453B5C91EC3FFAD40122B7963F76C99F7247F4A8A6BB
            9546E32F3FECBFFF005A9C2E0AAF0AE7F2AAD35E1E8C24FC769A008A5B995B2C
            F3CD8F40F9FE95464672E487B823DEA49EF21070C651F54535567B884F2864E4
            75F2F1FD68029DD4B3799F22BFE29CD67DDDDCE06D08FF0051155D9DA463F2DE
            853D81207F5AA13BCE323FB4E1047666273401466926F2CEE619F786B26E269C
            64F9910FFB64335A973717112E7ED103FAE326B0EFAE98B1628AC0F04814019D
            73A84EB9DD26E1FECA015E3BFB47F80A1F891E047FB1445B59D14BDE58719690
            103CD847FBEAA081FDE44E40CD7AADDBC6CC461464FA1AC9B99090403003FEE1
            FF000A007FFC12C7F68FFB7585DFECE7E2ABFCCF6625D47C34F2372F0E4B5C5A
            8F7524CAA3AE1A5ECA2BF44ABF0C7E2969BE21F815F1834BF8A1E079CD93FDB5
            755B09501D90DD230692223BAB67257A1572BD01AFD92F81BF177C3FF1D3E16E
            83F133C3ACA90EAB6E0DC5B6EDCD6974BF2CD037BAB8201EE36B7422819DE514
            5140828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
            28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
            28A0028A28A0028A28A0028A2A1BDBCB4D3ACE7D42FEE63B7B6B589A69A69182
            A471A8259989E0000124D007C71FF053AF8F5FF0AE7E1045F0B342BDF2F5CF1E
            6F82E3637CD0E968479E4FA7984AC433D54CBE95E4DFB03FC1F3E0DF8753FC48
            D5E068B54F16E0DB164398F4F43F263D3CC6CBFBA88CD7CFBE34D7B57FDB83F6
            BB9EEE169C6857375E45B6720D9E896C4FCDCFDD67196C7FCF49B15FA336B671
            69B616FA7DA2436D696B12410451801638D54055503A0000140C9A5C73B9C31F
            5391FD6AACCCAAB92D6EDED9FF00134D9C5BB1C34CDF867FC6A8CB1DAAB1F2E4
            627D08EB40859EECAFCAAF6E07A6D359571712B3F0B11FC1AA6B88811B887033
            D8D67CD294C8CB91E99FF1A0082E7CE724958D7FE05D3F3ACCB99DD43069481D
            C86539FD2ACCF3AB1283938FE219AC9BE8A2619DEB1E075F2CD004535D42063C
            C241EBF30AA339B665CA3EE3E991514F6D07DEFED0F7C0422B3D8EC0DFBF6971
            C63711FD2801B72C849E99E7EEB2D63DD927E5DACA3FDF5E6AECF398C9CDB7FE
            443FE1546E6EA36E422AFB96CFF4A04645E47B73B1DCE79E5C0C5664C003BE47
            3CFAB8FF001AD0BCB985B230CDEAC3FF00D558775731A82A23B8639ECA3FC280
            16530B9C2B8F7C8CFF00ECD54A7B612642CA001CF0B8FF00D9AA29AE4FF14572
            17D0AAD559A4F33B5CA2FA74FE5400E92C370F9DB70F51260D573A6C6B9DB238
            EDF7F3FD2A16440D802F49F6908A04B147C9B5BA2DEA646228014E9E80E3CD93
            3EC3AFE947D8E3047EEA573F80A905E6F1816FC63BAB9FEB46F91F8F2A3C7FD7
            37FF001A006842178B69863B641FE94A9BB760C6CBF8E3FA54BBA442088901FF
            00AE6F8FE756A29B7F01954FB230A0089212C4056DBEB96AB516992B10CB7A57
            1FED8AB56F199971F6A51EC78ABD0DBDD2E3FD2632BEEC3FC6802BDBDA18CEE9
            35176FF81E6B56DA558BA5D06F6393FD69B0DB4EADB8B82075F981ABD0A363E5
            891B9E49140135A5C4AC00222EBFDD23FAD5D8A77276B5A06CF70B8FE66A1499
            23DA1ADD07618047F5ABB0BC4C4168B1E9B4D00588608DCFC96E5491DF69FF00
            D9AB5AD34A9DD0379CABEA0803F93554B48E16386DA77776E7F956BDBC312F08
            623EB90C7FAD03248F4899543192361E809FF1ABD05B3230020518F427FC69D6
            B6D95DCAB6E31DFA7F335A36F6F19C19A4B61FF0153FD2802C59CCEADB17C91F
            55AD8B79A45E9359FBEE8C9ACD8FEC48C009EDB1E823AD1B79E15C2A35B6DFFA
            E7CD005C492473F31B5CFB2115662B56B960B2888E7A614547116638F3610A4F
            FCF2538AB89042583191588F4857F95004571A71B46C208F77BA8AAB23C8BC93
            6DBBDD335A5343033EF0C17D3F70A3F99AA538284849A223DE2514014279A561
            CCB643D7111CD64DECEE3E52D0303E8B5AD733C63E566B7C1EB98EB3666B363B
            7CFB61EC63EB40181770B3B92214607DC81FCEB3DF499A466286341EE4FF008D
            745716F0364C32DB64F4F957FC2B3E6B5254BB8B761D3FCE28039E9F4999509F
            B42103D3FF00DAAC89ED427FAE8B71CFA2FF00F155D1DC431E087F240F450DFE
            359379140808529CF3919CFE668030E797CA2552CFE85867FAD53B89E5084EC8
            8123BA9FF1AD39DA2539D85881D49E2A8C93C7BCAADBA123D727FAD0231E79F7
            AED79D14FB02BFD6B2AE6DFCECECBF75C7FB55D0CC84863E42007A6074AA13C1
            33F2AC001E842D0073B36993125FFB40B0FF007C55492DDA36C19370FF007F35
            D14D6F73F756E2303BE5867F9D529A068949376B9F4CE4D00604BB81C2A330F4
            DDFF00D6A66C2739B7971EC40FE95A72C81324C81B3EA8C6A9BCAF231FDDA11D
            BF76FF00E340157ECB1B905ADE542475E0D28B04279924C93C0C7FF5AA566950
            9C451FFDFB7FF1A05D98C736E3DF08E3FAD0020D3531B4C8E71DB763FA54F169
            C1788DBF1692AA35C4529C1B5B8CF628EC05376A9FBCB7AB9E9FBC245006CC16
            A631BBCD1CF5C8CFF5ABB1885082CEB8F65C7FECD58709F2F1B7ED47D467356E
            2B9CB7C90DC8F51B56803722D8E7E47E7AE7763FAD68DAA33B7CCEF83DC482B0
            6DAE97243C372BEEC83FC2B6ACA781400564F4C91FFD6A00DCB4F91805DEC3D0
            BA8FE95B16C54609E0FA165AC6B5B98F21B0AE3B7CD83FCAB422BADE7E5B7E3B
            7EF0FF0085007436BF67C0691C29EB9041ABF05CC00ED590E3FDE15CF236E4C6
            E684FF00BE4FF4ABB6D6F0B609D4486F7526819D2DB5C12311CAC41EDB96B52D
            C4A70C3637BEF1FD0573B6314390DE72C98EC2235B104C9100B80013C6170680
            36E29E656059221F8356ADBDE3000178391D0A9AC08262C005671EE48AD08230
            DF30DE4E33D68037E0756E8D6C3DF3FF00D7AB516D27975CFAAE7FC6B1234B73
            8F35D87B0157A14B54202CCC3F038FE7401B11EEE3F7AEDEA029156816C61890
            A38E9595117C7EE6753F954C2E6FB38F349C76017FC2802EF9D6E80825C7D23D
            C7F955612DBB3662B699DC9E0797B4FE752ACB7846E6F3B91C60003F414E0972
            EBF3679F563FFD6A00904ACCA01B5B819EA18F1FA1A3E6C650381E84FF00F5EA
            2FB3DF151B227047421D87F5AAEF0EA0086769C7FC098D003E654C92DB97D082
            3FAD5399E141FEB00F72AA69F2C4E8332C921F5E0D52985B31CB43211EA4003F
            9500135D4407CB768DEBFBBFFEB567CF7A4E40BA6FA796314E94DB7FCB38981F
            7C551B88D31B8C6093D39A0082692E4B13E6FE2635ACDB9C8059EE235FCC54F3
            B15C8D99FF00811E2B3E699D89508EA3F03FCE8028DD5CC4010D2820760ED59F
            35EDB9EC08F4CB7F8559BF48C8DF279CBFEEAA9AC5B98B4E049F3262D8EF8FF1
            A0096E25B7299418F762DFE159170E1B3C863FEF30A52D1202232AC7A7CE3FFA
            F54A6B9963CFCB07BFC87FC6811C67C52F04DBF8FF00C2B79A05C2C4B70C3CDB
            3932C7CA9D73B5B9EC7907D98D657FC1373F682BAF83FF00166EBE09F8D2E1AD
            743F17DD0B689666C2D96B0BF221F612E0447D5845D81AEE6EEF413F36C5FF00
            7548FEB5F327ED1BE0D365AAC1F1074346844CE91DE18CE0A4C3FD5CA31C8C80
            013EA077340D763F72E8AF9FBF624FDA2A2FDA23E0BD96A9AA5DABF8ABC3FB34
            CD7E3C8DCF32AFEEEE71E92A0DD9E9BC4807DDAFA06800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
            8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AF
            8DBFE0A6DF1EBFE15B7C1D8FE18E877BE5EBBE3DDF6D36C6F9E1D3131E7B1F4F
            30958867AAB4B8FBB5F625DDDDAD85ACD7D7B711C16F6D1B4B34B230548D1465
            9989E0000124D7E23FC68F14F8E7F6D5FDA535ABFF0003D8497EB2092DF43B69
            2458961D32D836C2CCE42A6F3973938DF363B8A068F65FD85DFE157C32F07DFF
            008D3C5DF10FC2BA6F887C46FE4C76F79ABC10CD6D651B70ACACE194BB82C41E
            A16335F4EBFC71F83120C37C63F05FFE1456BFFC5D7E73CDFB17FED2501C49F0
            E5F3FECEA368DFA8948A88FEC75FB458383F0EE51F5BFB6FFE39401FA2137C67
            F82B8F93E30F83C9FF00B182D48FFD0EA8CDF1ABE0D03B57E2A7840E3BAEBB69
            FF00C5D7E7C9FD903F6870707E1E4DFF0081B6FF00FC72A26FD927F6814CEEF8
            7D30C7FD3E5BFF00F174058FD0097E33FC213C1F8A7E112BDB1AE59E7FF43ACE
            BBF8BBF085CEF5F8A5E16FC35EB6FE8F5F04B7ECAFF1D93EF781A41F5BDB7FFE
            2E98DFB2F7C705386F0511FF006FD6FF00FC7280B1F71DCFC5AF8547223F89FE
            1ACFAFF6E5B91FFA32B366F8B7F0E882ABF12FC2CCA7B36AF6E73FF8FD7C587F
            662F8DCB9CF829B8FF00A7EB7FFE3950BFECDBF19A31B9FC1E40F7BEB7FF00E3
            940591F61DD7C50F87CEC48F881E1523D46AB6DFFC55645D7C47F01166DBE3FF
            000EE4FF007357B7FF00E2ABE4D6FD9E7E2EA0CB7853FF00276DCFFECF50BFC0
            3F8B08707C2721FA5C427F9350163EA5B8F881E0B2A4C7F10B44248E9FDAD6DF
            FC55664BE3DF093FCAFE38D1A4F7FED6B71FC9EBE686F81BF1493EF785651FF6
            DA3FFE2AA26F82DF12D7EF78664FFBFD1FFF001540591F484DE3AF039E24F156
            92C7B91AAC07FF0067A865F1AF81D87EEFC67A421ED9BF85BFF67AF9C8FC1CF8
            8EBD7C352FFDFD8FFF008AA6B7C20F888BCB786E51FF006D13FC680B23E867F1
            AF8610FEEFC77A3103FE9F62FF00E2EA07F1C7863703278B74673EBFDA11FF00
            47AF9F1BE13F8FD7AF87DFFEFEC7FF00C5537FE155F8F3383E1F947D644FF1A0
            2C8FA10F8E3C20EBCF8A74607DEF50FF00ECD517FC267E1252C13C61A30CF6FB
            4A63FF0042AF001F0AFC784E3FB05C7D658C7FECD4E1F0A3C7A4E0682D9FFAEF
            1FFF001540591EF9FF0009AF848367FE12AD1BD7FE3E63FF00E2AA48FC6FE162
            73FF00095E89C74CDE443FAD7CFF00FF000A9FC7FCFF00C53EE71E93467FF66A
            07C27F1FB74F0F487FEDAC7FFC5502B23E85FF0084EBC3E391E30F0F91D302F6
            3FFE2A9CBE38F0C37DFF001778782FFD7EC7FF00C557CF4BF08FE21374F0F3FE
            33463FF66A957E0D7C476E9E1C7FC67887FECD40EC7D11078CBC23C67C63E1E0
            3DF5041FFB356845E3AF06AA73E37D081F6D4A3FFE2ABE6B5F829F12DBA78709
            FF00B7987FF8AA5FF8523F13738FF8469BFF000262FF00E2A80B23EA2B7F88BE
            0A4C6EF1C689D3FE82910FFD9AADAFC48F00960ADE34D0B07A93ABC78FFD0ABE
            53FF00851FF13FFE85873F49E2FF00E2A9CBF02BE2A3FDDF0A4A7FEDBC5FFC55
            01647D6ABF113E1A37DFF1A78789F7D5A2C7FE855A16DF11BE1920E7C6DE1718
            E99D5A1FFE2ABE3F1F007E2D1E9E1197FEFF00C5FF00C554B1FECEFF00186519
            8FC1B31FFB7887FF008AA02C7D9B6BF14BE16A8F9FC75E1707BFFC4D20FF00E2
            EB4EDBE29FC286209F887E144FAEA96E3FF67AF8953F66CF8D2E70BE0A98FF00
            DBCC3FFC5D49FF000CCBF1BF38FF00841A7FFC0987FF008BA02C7DD30FC52F85
            381B3E28783C01D01D5AD87FECF5793E2B7C228C00FF0015BC298EE1758B53FF
            00B52BE091FB31FC706195F03CC7FEDEA0FF00E2EA68FF00658F8EF2FDCF024A
            7FEDF2DFFF008BA02C7DF317C5EF835136E5F8ADE1607D7FB5ED4FFECF56E1F8
            D3F09948F2FE2CF8447BB6B36ABFFB3D7C069FB24FED04E70BF0FA63FF006F96
            FF00FC72A41FB20FED0C7FE69F38FADFDB7FF1CA02C7E8545F1D3E1680037C5A
            F05903FEA3D6A3FF0067AD0B7F8EDF06DD825C7C56F0532B70436BF6BFCFCCAF
            CE7FF863DFDA23FE89F3FF00E0C2D7FF008E5387EC73FB4630CAFC3A94FF00DB
            F5B7FF001CA02C7E8D5D7C73F82909F2ECFE2A781D17AFCBE20B63FF00B52B3A
            6F8EDF0B18931FC5AF058FAEBF6A7FF67AFCF73FB1C7ED1A064FC39971FF005F
            D6DFFC7299FF000C79FB44FF00D13D7FFC185AFF00F1CA02C8FBEA7F8D9F0A5C
            E65F8B5E0F3FEEEB56ADFF00B3D529BE307C1C987CFF0015FC2C7FEE2D6A31FF
            008FD7C207F641FDA1875F87EFFF0081F6DFFC7298FF00B237ED071FDFF87D30
            FF00B7DB7FFE394058FBA5BE2CFC1F62447F15BC2C3EBAC5A8CFFE3F54A6F8A5
            F0A41247C52F0791FF00617B527FF43AF8724FD953E3D45C49E03957EB796FFF
            00C5D407F661F8E23AF81A5E3FE9EA0FFE2E80B1F6BDCFC52F84E0E57E23784D
            FE9AA5BFFF001759B71F153E15B290BE3AF0B1CFFD44E01FC9EBE38FF8665F8D
            DDBC0F31FA5CC27FF67A63FECD5F1AE3FBFE09987FDBCC3FFC5D0163EB79FE25
            7C329149FF0084DFC2E4F3FF0031583FF8AACE93E217C330491E35F0EE7FD9D5
            A1FF00E2ABE547FD9D3E324632FE0C980F7B887FF8BA80FC00F8B63AF8426FFB
            FF0017FF00154058FA9E6F891E0057F93C69A0E1BD3578FF00F8AAAB3FC46F04
            3602F8DF43FF00C1AC447FE855F2FBFC08F8AA9F7FC2928FFB6F17FF001551FF
            00C28FF89FD3FE118907FDB78BFF008AA02C7D29278F3C18FBBFE2B8D0F3DB3A
            947FD1AA84DE33F081E478CBC3C73FF511427FF42AF9E4FC11F89A0E0F869BFF
            000262FF00E2A90FC12F898BD7C367FF000261FF00E2A80B23DF4F8DBC2EA3F7
            7E2FF0F7FE06A7F56A67FC275E1F24EDF17F87D40FFA7D8F9FFC7ABC08FC19F8
            903AF871BF0B888FFECD5137C21F8869F7BC3AFF00F7FA3FFE2A80B1EFF278DF
            C2FD4F8B3432471F2DEC5FE350B78DBC244F3E2AD1BFF0263FFE2ABC13FE1537
            C400327C3D201EF2C7FF00C5520F84FE3F233FF08FC98FFAEB1FFF001540591E
            FA7C6BE13230DE30D18293D3ED31FF0043522F8DBC20838F1568A7E97A83FF00
            66AF9F8FC28F1F2F5D0587FDB78FFF008AA43F0ABC783FE602DF84D19FFD9A80
            B23E831E39F0B31057C55A3AE39C9D4138FF00C7EA65F1BF86DB1BFC75A30F6F
            B6C47FF67AF9D7FE15678F3FE80127E1227F8D387C28F1F3703C3F27E32A0FFD
            9A80B23E918BC67E095FF59E36D1DCFB5F423F5DD53C7E3AF02AB1DBE2AD2BEB
            FDAB08FF00D9EBE6A5F845F10DFEEF87253FF6D53FF8AA70F83BF11C9C0F0D4B
            9FFAEB1FFF001540591F4F45E3CF0821CA78D3464C8EBFDAD6E71F86FAD0B4F1
            FF0083B6FEF7E2168839FF00A0ADB0FF00D9ABE545F831F129BA78664FFBFD1F
            FF001552AFC0FF008A0DF77C2D29CFFD368FFF008AA02C8FAE6DFE22F80C6037
            C40D009F57D5EDFF00F8AAD7B7F89DF0FD187FC57FE16E3B9D5ADBFF008AAF8D
            17E02FC577E9E13979F59E21FF00B354C9FB3D7C5C7385F0A7E77B00FF00D9E8
            0B23EDD83E2D7C3C518FF8593E1551DC0D5ADC7FECF5A36DF16BE168C197E277
            86B3FF0061BB71FF00B52BE178FF0066FF008C92FF00ABF086EFA5F5BFFF001C
            A997F663F8DAE32BE0B247FD7F5BFF00F1CA02C8FBDED7E2DFC230417F8A5E17
            18E7FE43F6DFD5EB522F8CDF0854657E29784BFE05AEDA7F57AFCF61FB2FFC70
            3C0F059FFC0EB6FF00E39522FECB3F1D58E17C0CE7E97B6FFF00C5D0163F4422
            F8D5F06D480DF153C23E993AEDA7F47ABD07C67F82DFC7F17FC1EA3D06BF6A3F
            F67AFCE74FD933E3FC8329E00988FF00AFCB7FFE2EA51FB217ED0C4023E1E4DC
            F4FF004DB7FF00E394058FD208BE377C178C7CBF18BC19D3BF88AD7FF8BA957E
            3E7C1A4C01F187C1BD7B7882DFFF008E57E6F0FD8EFF0068A3D3E1E49FF81F6D
            FF00C729EBFB1AFED1EFF77E1C4A7FEDFEDBFF008E50163F48C7C7CF832463FE
            170F837F1F10DBF3FF0091290FC75F82EDCFFC2DCF049F66F115A91F9192BF37
            8FEC69FB480EBF0DE6FF00C0EB6FFE394DFF008637FDA3738FF8575213E82FED
            49FC84940591FA42DF1D3E0B81C7C5AF039F61AED9607FE44A85BE3C7C1804A9
            F8B3E0CC1F4D72CCFF00292BF39BFE18D3F691FF00A26D3FFE06DB7FF1CA46FD
            8DBF68F5EBF0E27FFC0DB6FF00E394058FD1593E39FC106FBFF16FC1A7FEE376
            DFD24AA93FC6DF81EDCC7F15BC1E0FAFF6E5B7FF00175F9E27F63DFDA281C1F8
            75367FEBF6DFFF008E534FEC85FB430049F8793003FE9F6DFF00F8E501647E81
            4BF1BFE0E3B6D5F8A3E10E3BFF006EDB0FFD9EAACBF1A7E111E0FC52F08B8CF4
            FEDEB73FFB3D7C02DFB26FC7E4196F00CA07FD7EDBFF00F1CAAEFF00B2DFC748
            F87F02CA3FEDEE0FFE2E80B23EF3BCF8BBF079B257E24F840E7AE35AB727FF00
            43AC7B9F8B7F095B213E22F8581F51ABDBFF00F155F0FB7ECCBF1B50E1BC1328
            3FF5F507FF00174C7FD9B3E33C7F7FC1CC3EB7707FF1740591F69C9F15BE1B7F
            CB3F89BE1903D06AF6F8FF00D0AB36E7E25F801DB3FF000B33C2EC09FF00A0C5
            BFFF00175F1BBFECF3F17A3FBFE1361FF6F707FF0017517FC282F8B1FF0042A3
            9FA5CC27FF0066A02C7D6D75E3EF0036E03E20F86981F4D6611FC9EB2AEFC6BE
            01D87CBF1F78781F6D662FE8F5F2E9F807F16475F094BFF81117FF001551B7C0
            BF8A699DDE15978FFA6F17FF001540591F49C9E36F049383E37F0F381FDED563
            27F9D64EB9E23F879AEE9973A36A3E23F0ECB6F751B44FB7538B383DC1CF041C
            11EE2BE7D3F057E260383E19938FFA6F17FF00154C6F835F1213EF786A41FF00
            6DE2FF00E2A80B1E9FFB267C759BF65EF8FB0DFDD6AB1DDF85B5093FB275D6B6
            904914B68CC365CAED24168CED7E39C6F5E371AFDB8B6B9B7BCB78AEED278E68
            274592296360C8E8C321948E0820E41AFE7BF51F857E3CD2AC27D4EFB4168EDE
            D90C92B09E362AA3A9DA1B271EC2BF4DBFE0985FB452F8F7E1CCBF04FC4B7ED2
            6BFE0B8B7E9CD34859EE74A66C2804927F70CC23C7408D081D0D00CFB7A8A28A
            0414514500145145001451450014514500145145001451450014514500145145
            0014514500145145001451450014514500145145001451450014514500145145
            00145145007C8DFF000532F8C5AA7C34F803FF0008AE87E6C77BE3BBA6D224B9
            4E04366137DC0CFABAED8F1DD5DFD2BF373F678FDA1D3F67E9F58D46CBC0B6BA
            D6A3AB24707DAA6BD685A0814926350AA7866C13CF3B17D2BF49BFE0A79E22F0
            FE87FB30DD586ABA658DE6A1ACEAF6965A5B5C42B23DACD969249A3C8CAB0863
            95370E9E67BD7C33F0BFFE09C7FB43FC59F00E8BF11BC392785EDB4BD7ADFED5
            691DFEA12453F95B88566558980DC06E1C9E08340D1D337FC148BC44C723E175
            90FF00B8BC87FF0069D5793FE0A31E22739FF8565640FF00D855FF00F8DD5BFF
            0087507ED43FF3FF00E07FFC1B4DFF00C6293FE1D43FB517FCFF007823FF0006
            D37FF18A03433DBFE0A21E236CFF00C5B5B2E7FEA2927FF1BAA927FC1403C412
            13BBE1C5960F61A9BFFF00115B7FF0EA1FDA8BFE7F7C11FF0083697FF8C51FF0
            EA1FDA8BFE7F7C11FF0083697FF8C503D0E6E5FDBC35997EF7C38B2FFC193FFF
            00115137EDD3AB95DA3E1BE9F9F53A839FFD92BA9FF8750FED45FF003FBE08FF
            00C1B4BFFC6290FF00C128BF6A3FF9FBF04FFE0DA5FF00E3340687192FEDB1AA
            CB9DFF000EEC79FF00A7F7FF00E22A94BFB62EA131CB7C3FB31F4BF7FF00E26B
            BFFF0087517ED47FF3F7E0AFFC1B4BFF00C668FF0087517ED47FF3F7E0AFFC1B
            4BFF00C66816879BBFED73A91CF97E06B34CFA5EB7FF001155E4FDACB5A90F1E
            13817E97ADFF00C4D7A87FC3A8BF6A3FF9FBF057FE0DA5FF00E3349FF0EA4FDA
            93FE7E3C17FF0083793FF8CD01A1E4EDFB526B0DD7C2D0FD7ED8DFFC4D577FDA
            5F557E7FE119841F5FB5B7FF00135EC1FF000EA4FDA93FE7E3C17FF83793FF00
            8CD1FF000EA4FDA93FE7E3C17FF83793FF008CD01A1E332FED23ABCBF7BC376D
            FF00812DFF00C4D33FE1A33523C1F0AD991EF70FFE15ED3FF0EA4FDA93FE7E3C
            17FF0083793FF8CD27FC3A97F6A5FF009EDE0CFF00C1BC9FFC6680D0F14FF868
            6BDE7FE292B2E7FE9E1FFC2A293E3F5E49FF0032BDAA93E970DFE15EE1FF000E
            A5FDA97FE7B7833FF06F27FF0019A3FE1D4BFB52FF00CF6F067FE0DE4FFE3340
            6878537C77BB639FF8466DFF00F025BFC285F8F17CBD3C356DFF007FDB3FCABD
            D7FE1D4BFB52FF00CF6F067FE0DE4FFE3349FF000EA7FDA9BFBFE0DFFC1BBFFF
            001AA0343C3D7E3F6A6BD3C3D07FE041FF00E26A64FDA23544E9E1D83F0B961F
            FB2D7B57FC3A9FF6A6FEFF00837FF06EFF00FC6A8FF8753FED4DFDFF0006FF00
            E0DDFF00F8D501A1E389FB486A4BC1F0C4040FFA7A6FFE26A51FB4BEA43A7856
            0FFC0B6FFE26BD77FE1D4FFB537F7FC1BFF8377FFE3547FC3AA3F6A7F5F077FE
            0DDFFF008D501A1E463F69AD5C1F97C316E3FEDE9BFF0089A78FDA7B57072DE1
            6B63FF006F6C3FF65AF59FF87547ED4FEBE0EFFC1BBFFF001AA3FE1D51FB53FA
            F83BFF0006EFFF00C6A80D0F2B8FF6A5D553FE65380FFDBF3FFF00135622FDAB
            F5587EE783EDFF001BE73FFB2D7A59FF0082547ED4E3FE84F3FF007186FF00E3
            549FF0EA9FDAA3FBBE10FF00C1C37FF1BA0343CFD3F6BFD61063FE108B13EE6E
            DBFF0089A9E3FDB2B5C8F18F0459607A5E30FF00D92BB9FF008754FED51FDDF0
            87FE0E1BFF008DD1FF000EA9FDAA3FBBE10FFC1C37FF001BA0343918BF6D9D76
            220FFC20964D8F5BE7FF00E22AEC5FB766BF18C1F877A6B7D6F5FF00F88AE84F
            FC12ABF6A8FEE7840FFDC61BFF008DD27FC3AAFF006A8FF9E7E11FFC1C1FFE37
            40F432D3F6FDF1022EDFF8569A57FE06B8FF00D92A68FF00E0A0DAFA75F85FA4
            B7FDBF3FFF001157BFE1D57FB547FCF3F08FFE0E0FFF001BA3FE1D57FB547FCF
            3F08FF00E0E0FF00F1BA034204FF008287EBAA7E6F857A530FFB0849FF00C454
            DFF0F14D6776FF00F854DA603EDA9BFF00F1BA53FF0004ABFDAA4748BC227FEE
            307FF8DD27FC3AB3F6AAFF009E1E12FF00C1C1FF00E3740B4274FF00828F6B68
            303E1369BFF8336FFE3553A7FC14AB5F452ABF0934BFC7537FFE37547FE1D59F
            B557FCF0F097FE0E0FFF001BA3FE1D59FB557FCF0F097FE0E0FF00F1BA0342FF
            00FC3CB3C4054A9F849A573E9A938FFDA7503FFC14835C7CE7E1369BCFFD44DB
            FF008D5563FF0004ADFDAA87FCBBF84CFF00DC63FF00B5D1FF000EADFDAABFE7
            DBC27FF838FF00EC280D057FF828A6B2E727E13E9BC74FF899BFFF001BA8E4FF
            0082886B8FF77E14E94BFF0071193FF88A7FFC3AB7F6AAFF009F6F09FF00E0E3
            FF00B0A3FE1D5BFB557FCFB784FF00F071FF00D8503D0AB27FC14235F7E9F0BB
            491FF6FF0021FF00D92A03FB7FF880FF00CD33D2BFF035FF00F88AD03FF04AEF
            DAAC74B5F0A1FF00B8CFFF006147FC3ABFF6ABFF009F3F0A7FE0E7FF00B0A034
            3125FDBC35F973FF0016E74C5CFA5EB7FF001154A6FDB775E9BAF80AC57E97CF
            FF00C45751FF000EAFFDAAFF00E7CFC29FF839FF00EC28FF008757FED57FF3E7
            E14FFC1CFF00F6140B438C93F6CDD75CFF00C891663FEDF18FFEC9503FED83AC
            38C1F03D8FFE05B7FF00135DC9FF0082587ED59FF3E5E153FF007191FF00C451
            FF000EB0FDAB3FE7C7C2BFF8391FFC4501A1E792FED67ABCC30DE0EB603DAF58
            7FECB559FF006A6D51860784A11FF6FCFF00FC4D7A67FC3AC3F6ACFF009F1F0A
            FF00E0E47FF1147FC3AC3F6ACFF9F1F0AFFE0E47FF0011406879737ED3FAB1E9
            E15B71FF006F6C7FF65A61FDA6F586EBE18B7FFC0A6FFE26BD4CFF00C12C7F6A
            DFFA07F85BFF000723FF0089A4FF0087597ED5BFF40FF0BFFE0E57FF0089A034
            3CB3FE1A63533D7C2B07FE05B7FF0013513FED25A9374F0BC00F7FF4B6FF00E2
            6BD63FE1D65FB56FFD03FC2FFF008395FF00E268FF0087597ED5BFF40FF0BFFE
            0E57FF0089A0343C85FF00689D51B8FF008472003D3ED2DFFC4D40DFB406A6DF
            F32F5B8FFB783FFC4D7B27FC3ACFF6AEFF00A06F85FF00F072BFFC4D1FF0EB3F
            DABBFE819E18FF00C1CAFF00F1340591E2EDF1E6FD87CDE1BB63EE676FF0A41F
            1DAEC727C356E4FF00D7CB7F857B4FFC3ACFF6AEFF00A067863FF072BFFC4D1F
            F0EB3FDABBFE819E18FF00C1CAFF00F13406878D27C7CBC53CF862D88F4372DF
            E1530FDA16F40C7FC22567FF00810FFE15EBDFF0EB4FDABFFE815E19FF00C1D2
            7FF1347FC3AD3F6AFF00FA057867FF000749FF00C4D01A1E48BFB45EA2A30BE1
            4B318F4B87FF000A727ED1FAB46D95F0D5B0FF00B796FF000AF59FF875A7ED5F
            FF0040AF0CFF00E0E93FF89A3FE1D69FB57FFD02BC33FF0083A4FF00E2680D0F
            2B5FDA5B56072DE1980FFDBD301FFA0D594FDA8B574007FC22D01C7FD3E37FF1
            35E95FF0EB6FDAC3FE811E1AFF00C1D27F851FF0EB6FDAC3FE811E1AFF00C1D2
            7F8503D0F3D8FF006AFD6A3007FC22B01C7ADEB7FF00135653F6B8D541F9FC13
            68E3DEF5BFF88AEE7FE1D6DFB587FD023C35FF0083A4FF000A3FE1D6DFB587FD
            01FC35FF0083A4FF000A056471B1FED837F19CAFC3FB3FFC0F7FFE22AEC5FB6A
            6A908C2FC3CB1FAFDBDFFF0088AE93FE1D6FFB58FF00D017C37FF83A8FFC28FF
            00875BFED63FF405F0DFFE0EA3FF000A0343222FDB9F588C61BE1C69EDEE2FDC
            1FFD02A48FF6EED623391F0E2CB3FF006127FF00E22B4FFE1D6FFB58FF00D017
            C37FF83A8FFC28FF00875BFED63FF405F0DFFE0EA3FF000A0342B27EDFBAFC7F
            73E1CD90FF00B89BFF00F1156D3FE0A1BE22450BFF000ADAC881FF0051393FF8
            8A67FC3AE3F6B2FF00A01F873FF0751FF851FF000EB8FDACBFE807E1CFFC1D47
            FE140F42CA7FC1457C44A413F0CEC8E3FEA28FFF00C6EA75FF0082907889719F
            85F6471FF51693FF008DD67FFC3AE3F6B2FF00A01F873FF0751FF8507FE0971F
            B597FD00FC39FF0083A8FF00C280B23597FE0A51E235185F857A7FD4EAD21FFD
            A74BFF000F2AF11E73FF000AA74D27DF5493FF008DD63FFC3AEBF6B3FF00A00F
            877FF077151FF0EBAFDACFFE803E1DFF00C1DC540686BFFC3CA7C4446D7F84DA
            530F7D4E4FFE22A36FF82906B6DCFF00C2A4D307D35593FF0088ACCFF875D7ED
            67FF00401F0EFF00E0EE2A43FF0004BAFDACFF00E801E1E3FF0071B8A81685C9
            3FE0A2BAE39C8F853A729F6D564FFE22ABBFFC142F5F7C8FF8561A68CFFD44A4
            FF00E22A3FF875DFED69FF0042FF0087BFF077151FF0EBBFDAD3FE85FF000F7F
            E0EE2A076442DFB7E6B6E72FF0CB4E3CE46752938FFC72A197F6F2D5A4E4FC32
            D3BFF06327FF0011573FE1D77FB5A7FD0BFE1EFF00C1DC5487FE0977FB5A0E9E
            1DF0F9FF00B8DC34068674BFB766B6EBB53E1C69D1FD2FDFFF0088AA727EDB7A
            C4830DF0EF4ECFAFDB5FFF0088ADCFF875E7ED6BFF0042E681FF0083B868FF00
            875E7ED6BFF42E681FF83B868168730FFB646A321CB7C3CD3C9FFAFD7FFE26AA
            CBFB5E6A72F4F02D9A0F417AFF00FC4D763FF0EBCFDAD7FE85CD03FF000770D0
            7FE097BFB5A8FF00996F403FF71B8680D0E0E5FDAB3529739F065B007B7DB9FF
            00F89AAEFF00B506A2FC7FC21F6C3FEDF1FF00F89AF43FF875EFED6BFF0042D6
            83FF0083B87FC68FF875EFED6BFF0042D683FF0083B87FC681E879A3FED297CF
            FF00329400FA8BC6FF00E26A17FDA33517393E1987F1BA27FF0065AF51FF0087
            5EFED6BFF42D683FF83B87FC683FF04BEFDAD874F0C6827FEE3707F8D01A1E55
            27ED11A9488D1B7862D191C6D657977023B8FBB5CDFC23F8B5AE7C19F8ADA3FC
            52F0845E44DA4DEF9DF64F30EC9AD9B225B763DD5A32CB9EA320F502BDE3FE1D
            7FFB5BFF00D0AFA17FE0F20FF1AE03C4DF03BC77FB297C5EF02B7C70F0BE932D
            9DCDF5B6A325ABCB15EDADD59C770AB346E0654FCB9041F50680D0FDBDF0EEB7
            6BE25F0FE99E23B18E54B6D56CE1BD85655DAEA92A0750C3B1C30C8AD0A44545
            4558C28400050BD00ED8A5A090A28A2800A28A2800A28A2800A28A2800A28A28
            00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
            00A28A2800A28A2800A28A2800A28A2803F32FFE0A91E25D47E207C67F873F01
            BC38DE75D45124BE529E1AF6FE75861461EA162523DA5F7AFD2FF07785F4EF04
            784744F0668EBB6C741D3ADB4DB618C7EEA18D635FD1457E5EFC085FF8696FF8
            298EB5E3F7FF004AD1FC357F79AB44DD54DBD92ADAD930EC3E7FB3BE3D8FD6BF
            56A81B0A28A28105145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            1451400514514005145140051451400514514005145140051451400514514005
            14514005145140051451400514D69113EFBAAFD4E2A36BDB34FBF770AFD64028
            026A2AA36ADA527DED4ED07D665FF1A8DBC41A0A7DED6EC07D6E53FC6802FD15
            987C4FE1A5FBDE21D307D6EE3FF1A61F17784D7EF789F491F5BD8BFF008AA00D
            6A2B15BC6DE0C4FBDE2ED147D6FE2FFE2AA33E3EF02AFDEF1A6823EBA8C3FF00
            C55006F515CEB7C46F87ABF7BC79E1D1F5D520FF00E2A98DF13BE1B272DF10BC
            343EBAB5BFFF0017401D2D15CB37C56F85CBF7BE24F8587D758B7FFE2E98DF17
            7E142FDEF89DE131F5D6ADBFF8BA00EB28AE3CFC64F840BF7BE2AF83C7D75CB5
            FF00E2EA7D37E2AFC2FD66ED2C348F891E16BEB9908090DB6B16F2C8C7D02AB9
            26803A9A28A2800A28A2800A28A2800AFCF9FF0082C1F837EDBF0F3C01E3F8E2
            CB693AC5CE932301CEDBA8448B9F606D0FFDF5EF5FA0D5F36FFC1447C1BFF098
            FEC93E3558A2DF73A2ADAEB30719DBE44E8653FF007E4CB4023BEFD9EFC61FF0
            9FFC0CF0178C1A5F326D4FC3D632DC3673FE902155947E122B8FC2BD06BE4DFF
            008262F8C3FE126FD9634FD21E5DF2785F57BED2882790ACE2E57F0C5CE07D31
            DABEB2A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A002BCD7F694F88BFF000A9FE0378E3C7B1CFE4DCE9BA3CCB64F9C62EE
            51E55BFF00E45923AF4AAF84FF00E0ACFF00117FB13E13F85FE1ADACFB67F13E
            ACD7B70A0F26D6D107CA47A1966888FF00AE66802A7FC120BE1C7F67F823C6DF
            15AEE0FDE6B3A843A2D9BB0E4456E9E64A57D99E7407DE2F6AFD0AAF1CFD8FBE
            1C7FC2AAFD9AFC03E11960F26F06931EA17AA46185CDD137122B7A95694A7D14
            57B1D00C2B95F893F14FE1D7C1FF000C4DE32F89DE31D33C39A3C0769B9BE982
            077C121235FBD23900E1101638E051F14FE24F867E0FFC3AF10FC4EF18DC9834
            7F0DD8C97D72571BDC28F963407ABBB15451DD980AFC6CF11F88FC69FB52F8D1
            BE38FC7191AE52E4B3786FC36CE5AC748B12728021E1998052588F9BEF37380A
            01F6CEB5FF000574F8011DE496FE09F873F13BC5F6D1B102FF004ED1234B6907
            AAF9B2AC9FF7D22D67FF00C3DD3E1D7FD1BAFC5EFF00C1541FFC76BE5C8E3489
            16389151100555518000EC053A803EA1FF0087BA7C3AFF00A375F8BDFF0082A8
            3FF8ED1FF0F74F875FF46EBF17BFF05507FF001DAF97A8A00FA87FE1EE9F0EBF
            E8DD7E2F7FE0AA0FFE3B47FC3DD3E1D7FD1BAFC5EFFC1541FF00C76BE5EA2803
            EA1FF87BA7C3AFFA375F8BDFF82A83FF008ED1FF000F74F875FF0046EBF17BFF
            0005507FF1DAF97A8A00FA87FE1EE9F0EBFE8DD7E2F7FE0AA0FF00E3B47FC3DD
            3E1D7FD1BAFC5EFF00C1541FFC76BE5EA2803EA1FF0087BA7C3AFF00A375F8BD
            FF0082A83FF8ED1FF0F74F875FF46EBF17BFF05507FF001DAF97A8A00FA87FE1
            EE9F0EBFE8DD7E2F7FE0AA0FFE3B47FC3DD3E1D7FD1BAFC5EFFC1541FF00C76B
            E5EA2803EA1FF87BA7C3AFFA375F8BDFF82A83FF008ED1FF000F74F875FF0046
            EBF17BFF0005507FF1DAF97A8A00FA87FE1EE9F0EBFE8DD7E2F7FE0AA0FF00E3
            B47FC3DD3E1D7FD1BAFC5EFF00C1541FFC76BE5EA2803EA1FF0087BA7C3AFF00
            A375F8BDFF0082A83FF8ED1FF0F74F875FF46EBF17BFF05507FF001DAF97A8A0
            0FA87FE1EE9F0EBFE8DD7E2F7FE0AA0FFE3B47FC3DD3E1D7FD1BAFC5EFFC1541
            FF00C76BE5EA2803EA1FF87BA7C3AFFA375F8BDFF82A83FF008ED1FF000F74F8
            75FF0046EBF17BFF0005507FF1DAF97A8A00FA87FE1EE9F0EBFE8DD7E2F7FE0A
            A0FF00E3B47FC3DD3E1D7FD1BAFC5EFF00C1541FFC76BE5EA2803EA1FF0087BA
            7C3AFF00A375F8BDFF0082A83FF8ED1FF0F74F875FF46EBF17BFF05507FF001D
            AF97A8A00FA87FE1EE9F0EBFE8DD7E2F7FE0AA0FFE3B47FC3DD3E1D7FD1BAFC5
            EFFC1541FF00C76BE5EA2803EA1FF87BA7C3AFFA375F8BDFF82A83FF008ED1FF
            000F74F875FF0046EBF17BFF0005507FF1DAF97A8A00FA87FE1EE9F0EBFE8DD7
            E2F7FE0AA0FF00E3B47FC3DD3E1D7FD1BAFC5EFF00C1541FFC76BE5EA2803EA1
            FF0087BA7C3AFF00A375F8BDFF0082A83FF8ED1FF0F74F875FF46EBF17BFF055
            07FF001DAF97A8A00FA87FE1EE9F0EBFE8DD7E2F7FE0AA0FFE3B47FC3DD3E1D7
            FD1BAFC5EFFC1541FF00C76BE5EA2803EA1FF87BA7C3AFFA375F8BDFF82A83FF
            008ED1FF000F74F875FF0046EBF17BFF0005507FF1DAF97A8A00FA87FE1EE9F0
            EBFE8DD7E2F7FE0AA0FF00E3B47FC3DD3E1D7FD1BAFC5EFF00C1541FFC76BE5E
            A2803EA1FF0087BA7C3AFF00A375F8BDFF0082A83FF8ED1FF0F74F875FF46EBF
            17BFF05507FF001DAF97A8A00FA87FE1EE9F0EBFE8DD7E2F7FE0AA0FFE3B47FC
            3DD3E1D7FD1BAFC5EFFC1541FF00C76BE5EA2803EA1FF87BA7C3AFFA375F8BDF
            F82A83FF008ED1FF000F74F875FF0046EBF17BFF0005507FF1DAF97A8A00FA87
            FE1EE9F0EBFE8DD7E2F7FE0AA0FF00E3B47FC3DD3E1D7FD1BAFC5EFF00C1541F
            FC76BE5EA2803EA1FF0087BA7C3AFF00A375F8BDFF0082A83FF8ED1FF0F74F87
            5FF46EBF17BFF05507FF001DAF97A8A00FA87FE1EE9F0EBFE8DD7E2F7FE0AA0F
            FE3B4F87FE0AEFF0A5240DAAFC03F8BF696C3EFCC347B76D83D70675FE75F2DD
            1401FA65F00FF6B9F807FB4AC12AFC2CF1CC175A9DB279975A35E46D6BA840BD
            0B185F05D4120174DC80903766BD8EBF0EBC57E0DBDFED2B5F881F0F7519BC3B
            E3AD0E4179A5EAF62DE54BE72F447238656FBA7767838395254FEAB7EC69FB43
            AFED37F01B45F88D796D1DA6BD0492693E20B58C6160D4A0C09703F855D59250
            BCED59002491401EDF451450065F8A3C51E1FF0005787352F1778AF57B7D2F46
            D1ED64BCBEBCB86DB1C10A2966663EC0741C9E839AFCB3F8C3FB74FC7DFDA475
            4BBD3FE086B577F0C3E1AC723C306AD1C78D6B5750706457EB6E871C08CAB0EE
            EDCAAFA97FC1567E22EA3AE6A1F0F3F65FD26F6482CFC532C9E21F12F96C54C9
            616CDFB884E3F85E4595BFDE8A335F39DB5B5BD9DB4567690A430408B1C71A0C
            2A2818000EC00A00E16F3E105A6AF335EF893C7DE37D6AF643BA5BABED724924
            76EE493CD573F023C207EF6ADE233F5D564AF456701A38C2BBC9348B0C314685
            E496463848D1141677624055504924000935E8BA57ECD7FB4A6BB611EABA5FC0
            BF101B49E259A16BCBDD3AC65756E40305CDCC7346DEAB2A2119E4673800F9CC
            FC02F041FBD7BAF1FAEA72530FECF9E003F7A5D69BEBA8C95EBDE27F0A78BFC0
            DAC2F87BC75E12D5BC3BA93A3C9141A85BEC13A215123432A9314EA8648C3344
            EE14BA0246E19CDA00F323FB3BFC386FBD16AADF5D424A69FD9C7E18370F63A8
            37D6FA4FF1AF4F559A59A1B5B5B4BABBB9B990436F6D6B6EF3CF3C87A2471460
            BC8C7B2A824FA57A2D8FECCFFB4BEAB60BAA69DF02B5E7B69635961FB46A3A65
            A4D229191FB99EE9258CFAACAA8C3B8A00F9A87ECDFF000A87FCC26F0FFDBEC9
            FE34E1FB38FC291FF306BA3FF6FB2FF8D7AEEBFE1EF127847589BC39E30F0E6A
            5A16AD02877B3BF80C6E509203A1E5658C904092366425480C483542803CCC7E
            CE7F09C7FCC0AE0FFDBF4DFF00C5528FD9D7E130FF00997A63FF006FD3FF00F1
            75E961669248E0B6B5B9BA9E6758A1B7B5B779E79E463858E38A305E47624054
            5058920004D7A3DAFECC7FB4CDF598D42CFE05EB8D03A878C4DA9E976F2BA9FF
            00A652DD2BA1F50E14F078A00F9BC7ECEFF0947FCCB729FF00B7E9FF00F8BA5F
            F8678F847FF42C3FFE07DC7FF175EADAFF0087FC47E11D666F0E78C3C39A9685
            AB40BBDECB5080C72142480E87959632410248D99090406241AA3401E723F67A
            F8443FE65563FF006FF73FFC72947ECF9F087FE85227FEDFEEBFF8E57BCFC2AF
            82FF00123E376A9A8E93F0E6C74B63A44714B7F7BAB5E3DADA41E61611C7BA38
            A577918248C15508017E764DC9BBD43FE1817F68DFFA0A7C37FF00C1D5FF00FF
            0020D007C703F67EF8443FE6511FF81D73FF00C72947C01F8463FE6505FF00C0
            DB9FFE395F637FC302FED1BFF414F86FFF0083ABFF00FE41AF33F8AFF03BE28F
            C0FBBB083E22E95A68B5D5498ECB54D26F1AE6CA69807636E4C891CA930442F8
            68C295FB8EE55C2007830F807F0907FCCA11FF00E05DC7FF001CA70F80DF0947
            FCC9F17FE054FF00FC5D7792B98D72904F3C8CCA91C36F0B4B2CCEC4058E38D0
            167766215514166620004902BE80B2FD83BF692BCB58AEA57F87F60D2A87FB35
            CEB976D345919DAFE5D9B26E1D0ED665C8E188E6803E441F023E130FF993A0FF
            00C089BFF8BA65CFC03F84D731188F84D23CF468EEA6561FF8FD7D8BFF000C0B
            FB46FF00D053E1BFFE0EAFFF00F906AA6A9FB09FED29A6584FA85BC3E04D59AD
            E3697EC563AEDCADCDC6D527643E7DA471191880009248D3279751CD00781FC2
            BF8EBFB41FEC91770EA5E08F156A7E3BF005B10750F086B772D33C36E3EF359C
            C72D110324051B7BB23F6FD61F82FF0018FC0DF1EBE1C68FF147E1E6A46EF47D
            622DC15C059ADA55E24826504ED911B208C91DC120827F2760996E2259516450
            DD5258DA3742382AC8C032B0390548041041008AF56FF826E78E2E7E187ED35E
            2BF812B314F0D78F74A6F12E976D9F92DF5180859550741BE212138ED1443B50
            07EA1D145140051451400573DF117C290F8EFE1FF89BC117014C7E20D1EF34B6
            DDD313C2F1FF00ECD5D0D1401F99BFF048AF14CD6979F12BE1BDF968E58CD96A
            B0C2DC156532433E47D4C03F0AFD1FAFCC3FD9E17FE14CFF00C14EFC63E033FE
            8F6BE20BDD66C6243C2AC330FB7DBAFF00DF31C607D47AD7E9E5036145145020
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AFCB6FDA
            AC1FDA43FE0A1BE16F83901371A5E8D71A7E89728BCA98866EEF980FEF08DDD4
            FF00D72AFD3CD6F58B0F0F68D7FAFEAB3886CB4CB596F2E643D1228D0BBB7E0A
            09AFCD4FF8266E8B7FF17BF69FF885FB406BF0177B18AE6EC31E7CBBED4A7723
            07D044970B81D9850347EA5050A02A8000180076A5A28A047C35FF000572F10C
            D1FC05F08FC3AB69D90F8DFC6DA7D85D46A71E65AC6B248C3F0945B9FC2BE4D8
            E348A358A24088802AAA8C0007402BDD3FE0A9FACFF6BFC6BF811E038DBE5B25
            D635DB85FF0080C4B131FA18641F8D786D00151CD3C36F199AE2648917AB3B05
            03F135CF78F7C5B3F8534885B4CD364D4F59D52E63D3B49D3E252CF757729DB1
            A051C9E7B0E4F0072457D79F04BFE0955E09D4B45B4F167ED67AC6A9E34F155E
            C6B34DA2DB6A325A697A66E19F210C0CAF232F42CAEAA4F453F79803E59FEDFD
            0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC33FF00
            44260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCFCFEDFD
            0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC33FF00
            44260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCFCFEDFD
            0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC33FF00
            44260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCFCFEDFD
            0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC33FF00
            44260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCFCFEDFD
            0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC33FF00
            44260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCFD4D734
            4918247AC58B31E00170849FD6AF57DE171FF04BEFD866E207847C0F588B8C07
            8FC43AA8653EA3FD271F9D7C87FB55FEC5DAFF00EC77A5FF00C2DDF83DAF6AFE
            23F8636F3471EBDA06A5209EEB478E460AB7104800DF10660A4100AE5771704B
            200717454165796DA8D9C1A8594CB2DBDCC4B34522F474619523EA08AA1E2BF1
            2E9FE10F0F5F789354622DEC622E547576CE1507BB31007D68035199514BBB05
            5519249C002A91D7F4207075AB007FEBE53FC6BDCBF666FF008272CDF1C3C31A
            77C5EFDABB57D5D6D35B892F747F04E9D72D690DB5A38DD1BDDBAFCE646521B6
            29565046E6C928BF482FFC130BF618550A3E0542703193E20D549FFD2AA00FCF
            DFEDFD0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC
            33FF0044260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCF
            CFEDFD0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC
            33FF0044260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCF
            CFEDFD0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC
            33FF0044260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCF
            CFEDFD0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC
            33FF0044260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCF
            CFEDFD0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC
            33FF0044260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCF
            CFEDFD0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC
            33FF0044260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCF
            CFEDFD0BFE83561FF8129FE347F6FE85FF0041AB0FFC094FF1AFD03FF87627EC
            33FF0044260FFC1FEABFFC9547FC3B13F619FF00A21307FE0FF55FFE4AA00FCF
            CFEDFD0BFE83561FF8129FE3562D6FAC6F413677904E17A98A40D8FCABEFBFF8
            7627EC33FF0044260FFC1FEABFFC955CAF8FBFE093FF00B2AEBBA5C87E1AE99A
            E7C3AD7E3526D355D2758BAB8F2E4FE12F15CC8E1973D429427FBC3AD007C6B4
            561CBA4FC42F855F12F5CF80BF185216F13E808B7369A8403106AF60DFEAEE63
            E075E33C020E410195AB72800AAB73AA69B66FE5DE6A36D03919DB24CAA7F226
            9FF0BBE14FC45FDAC3E2CDEFC23F875ADB7873C3BE1C8E39FC5DE2648F7BDB09
            09D96D00C8CCAF86C723EEB9240421BEE5F0D7FC12ABF62CD134D8ED359F875A
            9F89EF401E76A5AB7882F85C4CDDD985BCB14609F641401F097F6FE85FF41AB0
            FF00C094FF001A3FB7F42FFA0D587FE04A7F8D7E81FF00C3B13F619FFA21307F
            E0FF0055FF00E4AA3FE1D89FB0CFFD10983FF07FAAFF00F255007E7E7F6FE85F
            F41AB0FF00C094FF001A3FB7F42FFA0D587FE04A7F8D7E81FF00C3B13F619FFA
            21307FE0FF0055FF00E4AA3FE1D89FB0CFFD10983FF07FAAFF00F255007E7E7F
            6FE85FF41AB0FF00C094FF001A3FB7F42FFA0D587FE04A7F8D7E81FF00C3B13F
            619FFA21307FE0FF0055FF00E4AA3FE1D89FB0CFFD10983FF07FAAFF00F25500
            7E7E7F6FE85FF41AB0FF00C094FF001A3FB7F42FFA0D587FE04A7F8D7E81FF00
            C3B13F619FFA21307FE0FF0055FF00E4AA3FE1D89FB0CFFD10983FF07FAAFF00
            F255007E7E7F6FE85FF41AB0FF00C094FF001A3FB7F42FFA0D587FE04A7F8D7E
            81FF00C3B13F619FFA21307FE0FF0055FF00E4AA3FE1D89FB0CFFD10983FF07F
            AAFF00F255007E7E7F6FE85FF41AB0FF00C094FF001A3FB7F42FFA0D587FE04A
            7F8D7E81FF00C3B13F619FFA21307FE0FF0055FF00E4AA3FE1D89FB0CFFD1098
            3FF07FAAFF00F255007E7E7F6FE85FF41AB0FF00C094FF001A3FB7F42FFA0D58
            7FE04A7F8D7E81FF00C3B13F619FFA21307FE0FF0055FF00E4AA3FE1D89FB0C9
            E3FE14543FF8506ABFFC95401F04452C53C6258254911B90CAC083F88A7D7D15
            F1E7FE096BA0F85F42BCF1CFEC83ABEABE1CF1169D1B5C7FC231797D25DE9DAB
            2A8C9855A62648E523214BBB29381F26778F94BC03E3087C6FE1D8B5816AF677
            51C8F6D7D692021EDAE53878C83C8C7079E7046706803A3AFA4BFE09253C91DA
            7C71D25188B5B7F19A4F1C7D95E48DC3903DC22FE42BE6DAFA3BFE092DFEBFE3
            BFFD8DB6FF00FA2E5A00FD07A28A2803F2A7F6F7B837DFB7CD844C770D3BE1B5
            B228FEEE6FAE1BFF006A7EB5C0575FFB66CFF6AFF8281788F9CFD8BC0FA7DBFD
            373A3FFECD5C85007D8DFF0004FF00F849A4DEDAEADF1B35EB0F3EFA3BD9B46F
            0F994EE8E082354171708BD3CD794C90EF2372A42C10A8964DF27ED2FF00B4C7
            ED8BFB3EDAF88BC6D71F09FE194DE08B2D53EC5A35C4FAD5C1D43515925D96C8
            B6E9CB4EE304A2F4C31E002474FF00F04F7F19D86A3F0A754F8785E34D47C2DA
            BDCCDE56EF9A5B5BD91AE526C761E6BCF1F7E62F7C557F8DBE0CF18FC57FDB87
            E0D787354F09EB33FC38F00E9579E33B9D43EC129D366D68B3C36B13CFB7CBF3
            A231A4AA99DC039E306803D49BC03A87ED0BF0134BD1FE3FF83AC343F12EABA7
            FDAE7B7B3DB349A06A0F1BA24D6D2481B64F1A4A46EE47CCE87723303F98D736
            97BA66A1A8E89A9984DFE8FA85DE9579E49263FB4DB4EF04C173CE3CC8DB19E7
            D79AFD89D6B59D2BC39A35FF008875DBF86C74DD2EDA5BDBCBA99B6C70411A17
            92463D95554927D057E3D6A7AAFF00C243E20D7FC542D66B65F11EBBAA6BAB6F
            363CC816F6F26B9589B191B904C14E09195EA6803ED7FD803E146990F83EEBE3
            6EA8AB71A9EB9777561A402B8165636D2BDBC840233E64B3C73166CE0C6B0001
            4872FC17C75FDB6FE3E7867E25FC60D1FE1FAFC2CF0F685F05ED6CEEAE6C7C63
            2DCAEA9E23F3A2F30FD8D639117040DA80024978B93BF0BECBFB02F8D34DD77E
            0547E0C4B81FDABE0DD4AF2C6F613856F2A79E4B9B69557393198A609BFA1921
            99472871F20FED09F0DF597F8B5F1FDBE39FECE7F11FE257893C5902C3F0975F
            D074DB8BEB2D32111CA2DA2492260B6AD148F13B82A492921230DFBC00FB9F5E
            F06E89FB5B7ECEDA06A7E23D00F87F55F1268565AE69AF710F9973A1DF4B1473
            2E1BE57C06C248A0A19222E8701C8AFCC9B09EE2E6CE19AF2CDED2E4A813DBB9
            CB4128E1E33EEAC0A9F715FA7FF09B5AF16FC22FD967C3DE20FDA1F579E4D7BC
            2FE164BBF125C3B7DA2E37C5116642572669C28543B4B1793A162C09FCC3827B
            FBC57D43568E38EFAFA592F2E9236DC8934AE649154E064066201C0C8EC2803E
            E8FD81FE11E8B6FE06FF0085D3AC584173ADEB779790E912C91FCF61610C86DC
            AAE4901A59229642E304C6F129FBA73E49A97EDF5FB487FC209AEFED55A2F817
            C072FC12F0F78B0F8766D22592E478866B513243F6B12EEF2158BCA8026D38C9
            0410379FA17F60FF001A69FE21F80D65E1459D7FB53C1D7973A5DEC3D088DE57
            9ADA403A94686541BB182F1CAA33B0D7C2FF001E7E096B3E3CBDF881F057E1D7
            ECD9F1AFC29E2AF12F8C56E2CF4E8B579AE3C0054CC8D26B864F2E38D19D1645
            F2CEE540EB8F99422807E91FC60F85FE16FDA37E13B69D1CF0453EA1671EA1E1
            FD61A0DEF653B0596194746D8D855911594BC6CE991BB23F2B74BBC9350D36D6
            FA6B492D259E25792DE4FBF0B91F346DFED29C83EE2BF5BE7D47C3BF03FE1147
            79E21D40AE8FE0AD0A28E79F6E5E48EDA154015472CEFB4054192CCC00C922BF
            24AC1AF9ED239F5458D6F6E333DD08CE504CE4BC817DB731C7B5007DC9FF0004
            E503FE10DF1E9C75F11C5FFA436F5F5E57C89FF04E5FF9133C7BFF00631C5FFA
            436F5F5DD0015F22FF00C149FF00E49B7C39FF00B1FE3FFD32EAD5F5D57C8BFF
            000527FF00926DF0E3FEC7F8FF00F4C9AB5007C69E0D247C49F879EFE3DF0B0F
            C3FB66D2BF616BF1EBC1BFF2527E1DFF00D8FBE15FFD3D59D7EC2D0014514500
            7E3CF8B001E38F1700300789F59007A0FB7CF4DFD9F2F3FB23F6F4F8217E5B6A
            DE2EB762FF00ED6ED3E6007FDF5229A7F8B7FE479F17FF00D8D1AD7FE9C27AC2
            F04DDFF65FED65F00354CE3FE2ACFB167FEBE02478FC73401FB3F45145001451
            4500145145007E5A7EDBCBFF000A7FFE0A0FE00F8ACBFBAB5D4CE8BAADD4A380
            C219CDB4EA4FFD70893F0615FA715F9FFF00F0586F06FDA3C29F0EBE20C5163E
            C1A85E68D3B81F7BCF8D658C1FA7D9E5C7FBC6BECCF829E30FF8581F07FC15E3
            6697CC935AD06C6F2639C9133C2A6407DC3EE07DC5033B4A28A2810514514005
            1451400514514005145140051451400514514005145140051451400514514005
            14514005145140051451400514514005145140051451401F377FC142FE22FF00
            C2BCFD967C52B04FE55EF89CC5E1EB6E71BBED04F9C3FF0001D27AC2FF00825B
            FC38FF008433F66687C537306CBCF1A6A973A9966186FB3C67ECF129F6FDD48E
            3DA4AF04FF0082AFF8CAFBC49E37F877F04342DD3DD6C7D525B7439F36E2E641
            6F6CBECC3CB9BF09057E8C7C36F05D8FC38F87BE1AF0069BB4DB78774AB5D311
            80C6FF00262542E7DD8824FB9340FA1D251451408FCA2FDB9F59FF00849FF6F8
            7B10F98BC1DE04B4B32BD9669A679BF329703F002B87A6FC51D67FE130FDB2BE
            3CF8A99F78B7D72DB428CFA7D8A116EE3F38569D40163E09E9D69AFF00EDCBF0
            2346D4E259AD61BCD575158D86479F05949344FF005578908F4C57EC857E3C7E
            CF3FF27F3F037FDDD77FF4D9715FB0F40057E6578D7E34FED73F1C3F6B6F881F
            B3DFC00F8D49E07D6BC2775732416FA8DB41269377A7C26352DE61B69A786E01
            9532B878E40490622B893F4D6BF303F6698D93FE0B03F1901047FC4BF556FC0B
            D91FEB4018FF0013FE2DFEDDFF00B22F8CBC15A6FC7AFDA12C7C5B77E31BF587
            4AD2B42B2B6FB1B224B124D25E4F259C32803CE40B14432F924C91EDC3FEABD7
            E607FC15DA3327C6EFD9CE30A4EFD42ED47BFF00A5D8D7E9FD007E70FED13F1D
            7F698F1A7EDB1AAFECA7F023E2CB78175B482DA5D164B8B6826D32F13FB312F2
            75B92F04B2C3200262B246195B0886353994F9FF00C79F887FF0509FD8DF45D3
            3C69F1DFF694D3BC456DAB5CBDA695A5786ECED985D5CA26F3F6A9A6B188C308
            1827CB0CEFF7018F3E62EFDF4657FE0B8DA7360FCFA7B37FE5B320FE95ABFF00
            05BDFF009259F0D0FF00D4C177FF00A4C2803E8CFDB5BE3BF8B7E0B7ECA917C5
            2D0279A0D4AE27D2E1B896CDD239E34B8C798D0348B222B8CE577A3AF62A6BE6
            FF00027817FE0A97F147C13A47C50F017ED7DE146F0AF886C9353D39F56D3E3B
            7BF16AE372F9D047A7CB1A480755595D72386239AF4DFF0082A242CBFB03CAA5
            4FEE6EB42CF1D3F7883FAD7B2FEC580FFC317FC2E18E7FE10FB5FF00D146803C
            A3FE09A3FB4AF8DFF687F0FF008F078BBC51A9788E1F0CDED8DBD9EA9A9DADBD
            B5D5D79A92991DA1B7558E2425176C7F3B2F3991F231E51F17FE377ED53F14FF
            006CBF187ECCBF013E317FC20DADE86C9269E97B6D04BA55E5AAD9C3349E631B
            79A6827532360A878E4181B62652D253FF00821EA11E04F8A9260E1B57D3573F
            4866FF001AADF0EE329FF05AEF1B02A47FC4BE56FCF47B63FD68039CF8EBF15F
            F6FEFD8C8787F58F8EDFB45E9DE2897C4934F1689A4E81656C6DE6920F2FCD6B
            C9A5B28648E25F3A3F92205E4CB0DF16031FD2BF8E1A2E9FE23F82FE3DD0756B
            759ECF50F0CEA76F3C6C320A35AC80FE3CF1EF5F9EFF00F05B38CC87E0720527
            76A1AD2F1EFF0060AFD16F8A9FF24C3C5FFF00601D43FF0049DE803F153E05DC
            4B75F09FC3D2CCC5996196304FF75267551F90152FC4BD3EDB5BD47C01E1BD42
            312586B5E37D22C2F223D24824918329F63557E01FFC924F0FFF00B971FF00A5
            12569F8D7FE46FF857FF00651344FF00D1AD401FB8AAAAAA1554000600038029
            68A2800A28A2800A28A2800A28A2800A28A2803F21B4EF86B3FED91FB747C64F
            82BE2AF19EB7E199BC2D7DAC6A761AE68B318E692D61BF8605B39E2C849428B8
            0525E24509B18BAEC11E6FC6EF83771FB107C7AF847E12F08FC43F1278AB51F1
            A6AF68F26A9AD5C96FB040B7B0C4D1C1003E5891C3B6657DCCA31B0230DE7D8F
            F63EF07F89F48FF82A9FED11A9EA3A0DF5B59A69BA9BB4F24256302F351B39ED
            BE6E9FBD8A391D7D4231EC68FF008297783FC4FE20FDAE3F6659746D06FAF62B
            9D5E2B68DE0859D4C91DFDBCB22E4700AC79739E8A18F407001FA515F93BF1A3
            C2D73FB4AFFC149FC63FB367893C4BAAE8969E5C173A56B5A4CE61BBB158F48B
            7B8781D47C9711392FC38DE8CC0AB85DC8FF00AC55F9AFA0783FC4F0FF00C16B
            7C41AD3E837C34F93415D516E4C27CB36874582D7CEDDD367DA03459FEF823AD
            00784FEDA3FB3D3FEC17A3785FC45E14F89FE29F17EB5E29B8BAB6B4B8D6AE4F
            91A5790B1B34A90292B34A7CD014C9944C31D8CC5593ED6FF82A4F8E35EF007E
            CAD6DAE68C6195A4F1169D6B796F72A5A2BBB778A6DF14982180240219195D58
            2B232B2861E41FF05A6F0878A3C55E19F83F0F86F41BED49E6D7EF74B8C5B42D
            26EBBB94805BC3C7F1C86370A3BED35EA7FF000574D0F54D5BF639BF9B4CD3E7
            BA8F4AD7F4DBDBB31216F26005E332363A28691013DB70A00F0FF87FFF0004D6
            F0D78FFE0C681F1BD3E3D7C47D2E0D7FC376FE253A3457CB27D9D65B7139B759
            D864E33B4394CF4241AF48FF0082427C43D63E20FC34F1FCD7B1ADAE9FA76BD6
            F6DA7592C8F2FD9E336FB8EE9642649646272D23B1278036AAAA2FD21F00FC3F
            ADD8FEC6BE03F0C5EE97736FAB45F0EB4FB392CE54292A4FFD9E8BE5B29E436E
            E083D0D7CB7FF045AF0D6BFA17C15F1F5DEB3A35E58C775E2AF2223730B465DE
            1B7449400D83F2B9DA7D1811D4100030FF00E0A93A75A587ED0FF023C456D0AA
            5F6A361AE69D73201CC90442268D0FA80D71291EED5E275EEBFF000556FF0092
            D7FB3D7D3C47FF00A2ED2BC2A803EB0FF824369D683E0178D7C49E529D4358F1
            FEA4D75391F338486DC2293E80B391EEEDEB5F7457C41FF0487FF9365F107FD8
            FBAB7FE8AB6AFB7E800A28A2800A28A2800A28A2800AFC7AF82BF0CFC61FB707
            C6EF8ABE1AD47E3278ABC09AAF82B55B92DA868D7529875181AEE68D04B6A244
            44950200648CA87182C85F748DFB0B5F9A5FF04C2F0D6BFA2FED55FB4CB6A9A2
            DEDA25B6AEF6B2B4D0320595AFEE5D50923A94F987A8C1E8450079FCBE14F17F
            EC87FB707C21F81965F15FC53E359FC517BA56A37FAC6B57D3154B39AF2584DA
            436A6478D09F218BCCC5DC86554F2B0E64FD6DAFCD2FDAE7C33AFEA5FF00055E
            FD9F6F2CB45BD9EDE4D374B91258E066465B6BFBD96E082063F771B2B37F7430
            27A8AFD2DA00FC916F0978AFF6BDFDB93E2DFC0DBEF8A3E24F055CF85EF354D4
            2C35AD16EE55F32CE1BA8A15B49ED55D23908F3D4A4C0AB80ACAFE6029E5E47C
            70F86BE34FD87FE327C2CF0CE9BF1ABC5FE39D4FC6BAA4056FB58BD9960D3A05
            BB863758ED7CD74925712102490B04192A81F6C8BEB1FB2678675FD3BFE0AC5F
            1FAF2F745BD82DE3D335395E59216540B737B652C049231FBC40CCBFDE0A48E8
            68FF0082A1F8675FD6BF6A1FD99CE95A2DEDDA5D6AE2D626860670D28BEB5764
            C81D427CC47A027A03401E89FF00056BF89BAF7C33F83FE0CBCD299E4B2D53C4
            86CB52B649DEDDE687ECB2B0F2E78C89219159432BA1EA30C1D1991BC9FC43FF
            0004F6D7BC29F06754F8E72FED67F13EEF4FD27C2F3F8B1B454BB921966862B4
            6B9FB2FDABCD60AC42ECF37CA2013BB61FBB5DC7FC169F46D5752FD9EFC1B79A
            7E9D7373159F8C2213BC3117117996B3A26EC74CB10A3D4903A915F4DFC4ED0B
            5A9BF628F1678661D2AE9F567F85B7F62B62B1319DAE4E92E82209D4BEFF0097
            6F5CF1401E4BFF0004ABF88BE22F89DFB366A7AFF88A624DBF8B6F6CACE1F364
            97ECF6C96D6A563F32566964C33B92F233312C727A01F11F8CF4EB4D0BF6AFF8
            FBA1E9B12C3671F8AC5EA44A30AB2DC079242076CB1AFB03FE08EBA56A3A77EC
            8725CDF594F045A978AF51BAB47910A89E1115BC5BD09FBCBBE291723BA30ED5
            F24FC4BFF93C5FDA03FEC60B4FFD12D400EAFA3BFE092DFEBFE3BFFD8DB6FF00
            FA2E5AF9C6BE8EFF00824B7FAFF8EFFF00636DBFFE8B96803F41E8A28A00FC89
            FDAAA7FB57FC140FE27F39FB1E85A2DBFD375A40FF00FB35605687ED0937DB7F
            6F7F8E3740E444BA15B8F6DBA6DBAFF34ACFA00D5F09F8B3C4FE03F1259F8C3C
            19AD4FA56B161B9629E23F2BC6D8DD14A9D25898AA9646C82554F0CAAC3E8FD2
            FF00E0A2DF136C6C61B6D67E0DF86759BC54C4B796DE23B8D36391BD45BB5ADC
            141EDE6B74F7E3C1FE16FC2CF18FC64F1845E0BF055B4427F28DD5EDF5C8616B
            A7DB060A65908FBCC4B009103BDCE7185491D3EADD37FE09BDE0B6D3E21E22F8
            C9E39975231813CBA545A75A5B193BB4714D6D3BA0F40D2BE3D4F5A00F9DFE34
            7ED2DF143E3BDB7F61F8A174BD1FC309711DD2685A6ABBACB24655A36BAB8939
            B831C8BBD02A4481B6B14678D1D7CBABDE7E3FFEC81E2CF825A15DF8EF42F103
            F8ABC23600C9A83CB6A23D434B838FDFCC231E5CD0AFCC6495562F2970CC8635
            9258FC1A80373C0DE39F177C32F1541E37F01EA9169BAD41135B19A4B58E749A
            D99D1E4B6915864C4ED1C6582B2B65148652A08FA2ECFF00E0A35F11EDAD22B7
            D43E09786F51BA54512DDC3E299ECA391BBB2C06CE6283D17CD6F4DDDEBC3FE0
            FF00C1BF187C71F144BE17F07CD6B68B6491CDA96A5771BC90D84321708CC8B8
            2EEDE5C9B1372EED8D965009AFA92C3FE09BDE076B18BFB73E31F8F64D40C6A2
            7934D4D36DADBCC1D4C514B6B33A29FEEBCB211EBDE803E6BF8BFF00B42FC4FF
            008E1711C7E2FBBB3D3F46B593CCB4D174B1225BAB750F3BB316B89076621506
            D52B1AB6E66F38AF70F8F1FB25F8CFE0958C9E28B0D5FF00E127F0AA3E25BC16
            E21BAD3D49C29B940C55D4E5479B180327E6441835E1F401B9E05F1D78B7E18F
            8AA1F1BF80F53874ED6A184DA99A4B58E759AD99D5DEDA40C3262768E32C1191
            B28A4302AA47D1767FF0519F88F6F6B15B6A1F04BC37A85CAA2896F21F14CF67
            1BBFF130B73673141DC2F9CDE9BBBD7877C22F835E36F8E1E2593C35E0D16F6D
            1DA08A4D4B55BA52F6FA745216DAEC81834AEDE5C9B23523715C168D72E3EA7B
            4FF826FF00804DA27F6AFC60F1FBDEEC0257B11A64106FEE52392D256507D1A4
            63EFDE803E65F8C9F1F7E22FC76BAB4FF84D5B4EB4D2F4CB8375A7693A7C4DE5
            5BCC5593CD691C97965F2DDD37FCA36BB80A37367CF2BDA7E3F7ECABE2EF8116
            6BE268B5D5F12F85A6B85B71771D84B1DDD8BB6E2BF6A540D108F0B8FB4168D4
            BB2A6C0CC81BC5A803D3FE04FED11E2DFD9F2EF589740F0DD8F88F4FD70C525D
            69977A8358859E31B5678E758A52A767CACA6321B6A60AED3BBD87FE1E45E36F
            FA37CD17FF000B997FF95B5F3D7C2DF879A47C47BED69FC4B25E3699A4B416D1
            5B5A5ECB68D2DC32F98EEF244CAFB42B44142B004993706F971E89FF000CE5F0
            9BFE811AD7FE14DAA7FF002457C566BC7796E538B9E0EAC6729477E54ADB5FAC
            97E47D765BC1998667868E2A9CA2A32DAEDDFF0008B3D07FE1E45E36FF00A37C
            D17FF0B997FF0095B5E43F1E7F68FF00197ED0CDA25B6BFE19D3FC35A46833C9
            7B0697697E6FFCEBC68DA217124EF0C4D958A4951515001E74A58C87618F77FE
            19CBE137FD0235AFFC29B54FFE48AF3CF8B5F0F343F8672787EF3C312DEA586B
            57EFA5CD67757735D949BECF35C24C92CCECEA36DBC8AC849077215D9B583ACB
            38F32DCD3150C2538CE329689B4AD7F949BFC0798F05E6196E1A58AA92838C75
            766EFF008A5F99C9A49776F716D7FA75ECB677D617505F595D44A8CF6D730C8B
            2C332870C85924446019594951904641FAA6CBFE0A37F10EDAD22B7D4BE07F87
            B51BA8D144B77078AE7B38E66C72CB03594C6219CE14CAFC7F11AF936FA4B802
            D6D2CE58E2B9D46FECF4C825910BA452DCDC470248CA082CAAD2862A08C80464
            6723DDA2FD9C7E1708D7ED769AEDD4D81E64EFE22D42332363962914CB1AE7D1
            1557D00AF473EE29C170F4A10C4A9372BB4A293D177BB47064BC378BCF6339E1
            DC528D97BCDF5ED64CF43FF879178DBFE8DF345FFC2E65FF00E56D57D43FE0A3
            5F116EACA6B6D2FE08F8774CBB911961BCB8F154F7B1C0F8E1DADD6CA1328071
            F28963CFF78570DFF0CE5F09BFE811AD7FE14DAA7FF245473FECE5F0C7CA63A7
            DBEB9657201F2AE17C417F3794F8E1BCB96668DF1FDD75653DC5780BC4CCA5BB
            3A753EE8FF00F247B6FC3ECCD2BA9C3EF97FF22788C4B32A1373773DDCEECD24
            D713B0696795896791C80016662589C0E49AE7B54BBFEC8F8BDF04BC404E069F
            F12743763FECFDA5588FC90D6EDA3CED1C915D98CCF6D713DA4C63042349148D
            1B328249009424024E01EA7AD70FF18AF3FB2B4FF0C6BD9C7F6478A74DBEDDE9
            B243CFEB5FA14271A91538ECF53E1A7074E4E12DD1FBA9451455121451450014
            5145007CC1FF000525F06FFC25DFB24F8AAE238BCCB8F0F5C596B308C74F2E75
            8E43F8452CA7F0AC6FF826AF8C3FE12AFD94741B0797CC9BC37A85F68F29279E
            25F3D01FA477083E8057D19F16FC1EBF107E1678BFC0AC81CEBFA1DF69A80F67
            96074523DC31047B8AF813FE090DE2E63A6FC46F87B72E55ADAE2CB578233D72
            EAF14C71EDE5C03F1A07D0FD14A28A2810514514005145140051451400514514
            0051451400514514005145140051451400514514005145140051451400514514
            005145140051451400514570DF1CFE20C7F0ABE0EF8C7E21B48A92687A3DCDCD
            B6EE8D73B0AC0BFF000295917F1A00FCF0F032FF00C34C7FC150EEF5C3FE95A3
            7853569AF548F9916DF4A51140EBFECBDCA44DFF006D0D7EADD7E71FFC120BE1
            E4874EF1FF00C61D4236796F2E21D02CE67E58EC1E7DCF27AE4BDB7E2A6BF472
            81B0A424282CC4003924F6A5AE0FE3DF8A7FE107F81BF10BC6424D8FA2785B54
            BF8CE7077C56B23281EE58003DCD023F1AFE15EAE7C5B2F8CFE20C84BBF8B7C5
            DAA6B1BCF565965DDFCCB7E75DDD70BF0434EFECCF857E1F80AE0CB6ED707DFC
            C919C7E8C2BBAA00D1FD9E7FE4FE7E06FF00BBAEFF00E9B2E2BF61EBF1DFF67C
            658FF6F7F818EE42A91AEA827D4E9B3803F323F3AFD88A002BE4DF857F1BFE0B
            7897F6FCF8A9F0DBC3DF0E52C7C6D63E1DB282FBC4E07CDA97D91C79F095FE00
            9F68B750C3993C9F98E238ABEB2AFCBEFD97DB7FFC15F3E341FF00A70D5C7E53
            598A00FA3FF6D1F8DFF05BE167C54F809A47C51F8729E25D42FF00C56D77A65E
            B0E745DA820FB528FF00968C26B8B76F2F91FBA2FF007D23AFACABF2FBFE0AEA
            DB3E39FECE8FFDDBFB93FF00939655FA5F3F897C396BA8AE8F73AFE9B0DFB32A
            2DAC9751ACC59B1B40427764E460639C8A00F97EEFE37FC16FF878ED87C237F8
            728FF1017C1B2D8AF8A71F3A12BF6E167B7A6CFB3ABBF9BF7817F2C704D49FF0
            50CF8CDF073E0FF80BC0F75F18BE1BA78D2CEF7C65A7DC5A5A38E2D0DB38966B
            A1D99963DCA233C49E66D6F94B57CD93B6EFF82E45B8FEED811FF96C31FEB5A9
            FF0005BEFF009263F0CBFEC3D7BFFA4EB401F567EDC5F127E1D780BF652F1978
            9BE20F84D3C59A16A5631D8C5A43B346B7B35C32AC019C7CD10562B26F1865D9
            95F980AF48F831E33F08F8D7E0CF83FC71E0BD2BFB23C39A96836979A7D87961
            3EC56DE4AED876AF03601B78E3E5E38AF94FFE0A932E7F60ADD9FF00597BA1FF
            00E840D7B4FEC69FF2659F0C3FEC4CB5FF00D13401C67FC13CFE34FC19F8C5E0
            6F1D5CFC1DF8709E0CB7B3F18DFDD5EDA20E2ECDD39961BA3D959E3014C6388F
            CBDABF2EDA67863E37FC16D4BFE0A29E2BF85761F0E561F1E5AF842DACA7F156
            30F7063C5CC96857A6D114D09F37AB18B61E152BE7BFF821EB67C07F1513D357
            D34FE70CDFE1553E18B6FF00F82D4F8E8FFD385C0FCB4AB61401F47FEDE9F1BF
            E0B7C1EBDF83ABF17FE1CA78AFEDDE328AFB4F761FF20B16A144B78B8FF58C86
            E212223F2BF39E5457D13F153FE49878BFFEC03A87FE93BD7E73FF00C16D1B64
            BF031FFBB7FAD9FD74FAFD17F8AEE91FC2DF18C9230555D03506627A002DDF9A
            00FC50F807FF002493C3FF00EE5C7FE94495A7E35FF91BFE15FF00D944D13FF4
            6B566FC04047C24F0F8231F24E7FF2624AD1F1BB2C7E2BF85B2BB0544F885A23
            331E8079ADC9A00FDC7A28A2800A28A2800A28A2800A28A2800A28A2803E37FD
            9EFF006B0F137C50FDBBFE357C0AD43C3BA65AE8DE19D3CFF675CC3128B9CE9F
            751DB49E6C806E9448F78CEA09C4613033B9894FDB2FF6B0F137C0CFDA2BE01F
            C3DD17C3BA65F69DE25D6BCDD525BA895E6F2E67162A20620985945CC8E59705
            B0A84852E1BE79FD9275FD13C1DFF0536FDA2FC67E31D66C342D013FB774C6D5
            753B94B5B417726AD6AF1C1E74842798C904CCA99DC563720614E22FF828D78A
            7C35E39FDA93F676F14F81FC45A6788B48B2D62CECAE350D26F23BBB686E4EA3
            0BAC2F24459564280B0524120138C0A00FD54AF8DB47FDAC3C4D7FFF00052ED6
            FF006676F0EE98BE1FB3F0DC76A976225FB61BA5B55D43CD32E3718F6CED1795
            9C02A1C104907DAF57FDADBF677D0BE2F47F01756F8936D6FE3C96F2DB4F4D1C
            D8DD339B8B8447853CC1118BE65910E77E06EE48E6BE13D2B53D3FC3FF00F059
            AF1C78BFC41A85B699A1691629FDA1A9DECCB05A5A799A1DB451F9B339089BDC
            AA2EE232C40193401F40FF00C147BF6B0F137ECB7A57C31BCF0D78774CD53FB6
            7C49F6ABE17D12C80DAD9F96EF147B81F2E47F397128E5369C039E3B3FF8287F
            C74D7FF67FFD98F5BF17785F4DB0BCD5353BBB7D0EDFEDF024F6F0F9FBB7C8F0
            B82B2E111C0561B72C09C8041F8F7FE0B29E32F087C45F067C35D4FE1EF8B346
            F13DA68BA8EA4BA94FA35FC57B1D919A383C913344CC23DE63936EEC6ED8D8CE
            0D7B97FC161D9A5FD90ED96352CD378B34D0AA0649262B8381401F52FC36F8A3
            378DBE02786BE335EE9296F2EB5E14B5F124D631484AC6D2DA2CED12B119C024
            8048AF06FF00826C7ED39E28FDA6BE13F8A35BF18687A5E9DA868DE28BC8C7F6
            742B0C324572DF6A5051401B95A6752FCB3E03312E598EB7C19F8A7F0C3C3DFB
            227833E1FEBFF127C2BA6F8A2C7E1ED8E9575A2DE6B36D0DF5BDEAE9EB1B5B49
            03B891250FF29420306E319AF07FF8229D9DEE9BF0AFE26E97A95A4F697769E2
            98A29E09E331C91482D9432329C156041041E41140107FC155BFE4B5FECF5F4F
            11FF00E8BB4AF0AAF74FF82AAB2B7C6EFD9EE3520BAA78898A8EA07976BCFE87
            F2AF0BA00FAE7FE090FF00F26CBE20FF00B1F756FF00D156D5F6FD7C3FFF0004
            86653FB33F88D011BA3F1F6ACAC3BA9F26D4E0FE0457DC140051451400514514
            005145140057C79FB177ED5DAA7C7AF8E9F1EBC157FE10D2F49B5F0E6BC93585
            C5A44A934F1266C8FDA580065908B4470E4920394CED4403EC3AFCB1FF008261
            EB7A3F867F68BFDA275FF13EAD67A469B73AB3DAC5797F3A5BC124E2FAE5CC4B
            2390A5C29DDB41CE39A00FA2FE39FED5DAA7C3AFDBDBE0F7C0787C21A5DE69BE
            20D25D6EF509A2537913EA13BC51F9121198D51AC94BA838903E08CA291F61D7
            E5AFED59AA69DAF7FC153FF67FF12E817F6FA96933C3A2D9C77F672ACD6CF3C7
            A8DD99225910952EAB2C65941C812293F7867EF7D37F6A2F803ABFC537F827A6
            FC4ED2E7F1C47773D8B68AAB2F9E278519E54C94DB95547279ED401E1FF027F6
            AED53E247EDE9F18BE04CFE10D2ECB4EF0F6948B67A843128BC95B4FB84864F3
            E403322BBDEB3229388C2600CBB127ED9FFB576A9F01FE3C7C05F03D8F8434BD
            56D3C47AEB4DA85C5DC4AF3411498B21F6662098A402EE472E30485099DAEE0F
            CF1FB276A7A7E83FF054BFDA0FC4BAFDFDBE9BA4410EB76725FDE4AB0DB24F26
            A5686388CAE4287658A42AA4E488DC81F29C47FF000537D7347F137ED25FB3AE
            BFE18D5ACF57D3ADB568ADA5BCB09D2E208E737F6CE236910950FB7E6DA4E71C
            D007D3BFF0520FDA5357FD9ABE0CE85AF681E17D275BBED67C4F616CB16AB02C
            D6D1A40DF6B662841CB136EAAADC142DBD48655AF74F197C524F0B7C09D77E35
            C3A434E9A4784AEBC52B60D2ED3208ACDAE4425F1C676EDCE3DF15F12FFC16BE
            29AE7E09FC3DB3B685E59A7F17158E3452CCEC6D2600003924938C57D07F147C
            67E0FBFF00D8D7C5FE08B1F15E8F73E23B8F863A8697169115F44F7B25E9D29E
            316CB006F30CA64F904606EDDC633C50045FF04EFF008EFA9FED05FB34697E2B
            D6BC3FA5E91A8693A85D6897116976EB6F69218B6BAC91C2A3118292A02A38DC
            188C0381F9FDF12FFE4F17F680FF00B182D3FF0044B57D5BFF00046A27FE192F
            52460414F19EA0A41EDFE8D69FE35F28FC48657FDB0FF6807460CBFF00090DAA
            E47A889811F81A007D7D1DFF000496FF005FF1DFFEC6DB7FFD172D7CE35F477F
            C125BFD7FC77FF00B1B6DFFF0045CB401FA0F45145007E35FC549FEDBFB67FC7
            EBC273B759D3EDC1FF00AE76E54FFE82292A8F8AA7FB67ED4DF1FEF339FF008A
            D27B7CFF00D726917FA55EA00FBE7FE09EFE1BB0D3FE0A5FF8AE3848BEF12788
            2FA4B891C29711DB3FD9228C11C88C081A40A7A34D2301F373F37FFC14D3E3D7
            8AFC7FE10F1F7C39F849E274D37C35F0B069F71E34D4A1B9D926A3A9CF7B0C30
            69301520B7922569E62320346A8769186EDBF622F8FDE1EF87377A8FC28F1DEA
            434FD335ED41B52D1753B8602DADEEDE38D25B395FA442431892366F94C8D321
            60CD0A3FA6FED0DFF04E1FD9F3E36F877C56FA0F8674DF08F8E3C537A3507F16
            25B4D7934370D7493DC49E419D118CA0488790079848E98A00FA4BC21716BA9F
            83F479A29A2BB827D3E005D58488E3CB00F3C83DC1AFC88D5B47B1F0D7897C4B
            E12D2D5974FF000DF88F58D0AC83C864616D677F3DB43B98F2CDE5C499279273
            9AFD1DF1BF8DBE1A7EC67F04B4DF0B78674DB51358DA359F86FC3D04BB5EEE72
            773390EC59205790C92C993B54E143C8D1C6FF009B41EF27926BCD4AF1EF2FAF
            2796EEF2E5C00D71732B99259580006E791998E001963401FA27FB06E81A7691
            FB39695ABDAC310BCF11EA9A9EA7A84B1F59A617725BC65BFDA4B7B6B788FF00
            D72AF8EFF69CF13F8BF57FDA93E2BEB7E3BB8FDA774AF869E0BB4D2EDED6F3E1
            A4ED69676C8B6E1AEEEAE0CDFBB281CBE0A0C90AC5880B5EDDFB0B7C78D03C31
            A51F81DE2FBDB7D3C4BAA4D71E1AB972238E66BB91A596D1D8F025370F2321C8
            DFE7AA01B932FD17C6CF83DFB71F88757F88DE10F87BF13BC07ACFC3DF89564F
            A7C69E288E78AFBC3304D1B45711DB0B78B64CA5247DA6424E42671B4B3007BC
            FC2DB5F0278D3E04786B4CD13C417BE33F08EADE19B7B28B51D5E6335D6AB64F
            6E232F74E429695D73E66429DC5B201E2BF2921B27D33CED224BD378DA6DC4D6
            26E5B199FC991A3F30ED0065B66EE001CF15FA03AF78C3C1FF00B117ECF1E1CF
            83BE1ED6E3D5BC53A56842C7458268F734D71B5B37B711A9FDDDBF9BBDB05867
            1E5A92791F9F5A7D9C7A758DBD845248EB6F12C61E46DCCD818CB1EE4F527D68
            03F487F617F0EE9FA27ECE3A16A56B1C5F6BF115DDFEAFA84C8399666B878937
            7FB49043045F488679AF88FE33FC78D67E287C79F8E369E2CF8A5F1CBC2FA37C
            2FB81A5787D3E1B5A4D2D9E8BE499167D575511B46248C4B1E705C3156700A85
            047D09FB0C7C7AF0CF86B413F047C6BABD8694CBA94D3786AE6EA65852EFED93
            B4AF67B9DB0D3FDA2590A28C17495555498D8983E237EC8DFB47786BE24FC62D
            6BF671F117C3FF00F8467E3D590B7F11DBF89C5D25CE957062963927B630A32C
            991713B80DFC52005485C900FA7FE1F43A2FC49F819A1D96B7E2CB6F881A4F89
            3C3515B5E6B2B69F658F5BB79ADF649334218F94655662C99F94B11C6303F27A
            C229ADED56D2E2EBED52DAB35B3CE001E718D8A1938E3E6DB9E3D6BEF8F11F8C
            740FD887F66FF0B7C18F0D6B4BADF8BAC346FECBD2D9950F97398DD9B50B884B
            EE5B7131E106E24BA27DD0F227C0DA7585BE97A7DB6996BBFC9B485208F7B166
            DAA00192792703927AD007B07ECE1FEA3C5BFF0061587FF4922AF63AF17FD9C6
            E601378BF4E32AFDA56F6D6E8C59F984325B8447C7A1686500FAA1F4AF68AFE6
            EE304E39E6253FE6FD11FBF70B34F27A16EDFAB0AF18FDA77FE419E05FFB1ACF
            FE9AB50AF67AF16FDA66586483C0FA7A4D19BA5F104B7DE4EE1BFECF1E9D7713
            CA17AED592E20527A032A0FE2153C249BCEF0D6FE6FD18F89DA594622FFCBFAA
            3C96E7FE427E1BFF00B1A740FF00D3A5B57D875F1DDE324579A1DD4AEA90DA78
            8745BA9E463858E28B51B7924727B0545624FA035F6257D6F89E9FD6F0EFFBAF
            F33E63C3A6BEAB5D7F797E4145141200C9AFCC0FD14F8FE1FF008FAD57FEC33A
            9FFE964D5E77FB44C065F84FAACA3ADBCB6D2023B7EFD17FF66AF40D3EE21BD5
            BBD42D64596DEF750BDBBB7914E564865B991E371EA195948F635C8FC6DB7FB4
            FC2BF11478CE2D964FFBE6456FE95FD59824E386A69EFCABF23F9AB16D4B1151
            AFE67F99FB79E1CD4C6B5E1ED2F5904117F6505C823BEF40DFD6B46B81FD9FB5
            3FEDBF80BF0DB59DDBBEDFE10D1EEB3EBBECA26CFEB5DF5749CE145145001451
            450015F95FFB282FFC29CFF829078EBE1A1FDCDAEB33EB7A65B46781E5093EDB
            6E71EBE54231FEF1F5AFD50AFCB3FDAE07FC29CFF82937827E240FDCDAEB9368
            9A9DCC8381E56FFB0CFF008F970927FDE1EB40D1FA7345145020A28A2800A28A
            2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
            2800A28A2800A28A2800A28A2800A28A2800AF89FF00E0AB7F117FE11BF817A3
            FC3FB69F65CF8C758532A67EFDA5A012BFFE456B6AFB62BF2FBF6ED8AF3E397E
            DC5E04F819148C2CED574CD2E550DFEACDDCBE75C4BED885A3FF00BF740D1F6E
            FEC39F0E3FE1587ECB9E04D12783CABDD474F1ADDEE4618CB764CE037BAA3C69
            FF0000AF77A8EDEDE0B5823B5B68922861411C68830AAA060003B002A4A0415F
            31FF00C14AFC53FF00089FEC53F126E524DB36A36B69A544338DDF68BC86371F
            F7EDA43F857D395F0B7FC15D759CFC0DF03781227FDEF8ABC79A7DBC89FDE823
            8A666FC9DA1A00F903C31A77F64786F49D276E3EC56305BE3D364617FA569D14
            50072DE2DB8F15F84F5FF0A7C5FF0000C027F11FC3FD563D5ED6D8E71751023C
            E80E3921D57040E48DC072457EB37ECEDFB507C23FDA6BC1F6DE27F875E24B67
            BDF255B51D127955750D365C7CD1CD1677601C80E0146C6549AFCC2AE2FC43F0
            83C0DE22D4BFB6E5D3A5B0D4F76FFB6E9F3B5BCA5BFBC76F04FB919F7A00FDCC
            AF89BE2F7FC138358F1EFC47F12FC42F87BFB446A7F0EA6F14DF3EA1A8B693A2
            B1BEB991C82524BC5BA8DCC4081B624091FCAA5959C6F3F01FFC2A1B4FFA1FBC
            73FF0083D93FC28FF854369FF43FF8E7FF0007B27F85007DB3E1DFF825BF89E3
            D6AC2E7E24FED51AC7C40D26CAEE2BB5B1D73429269A0911C3092D6E5EF59EDA
            4F9464A828D802449000B5D8FC50FF00827443F127F6C2D2FF006B16F8BEFA73
            E9BADE87AC7F608D044A24FECE16E3CBFB47DA171E67D9FEF79676EEE8D8E7F3
            D7FE150DA7FD0FFE39FF00C1EC9FE147FC2A1B4FFA1FFC73FF0083D93FC2803F
            453F683FF827EDFF00C62F8ABADFC58F047C71BCF877AC78852D9750BCD3F463
            3DFB2C16F1C0B147742E636861DB1025230A5D99B7B3808A9E6D0FFC12A7C6BA
            86ED3FC7DFB5E6B9E38D0A7C0B9D27C43A0CD79137A49133DF96B7997276CB19
            0C3254EE46746F8D3FE150DA7FD0FF00E39FFC1EC9FE147FC2A1B4FF00A1FF00
            C73FF83D93FC2803F5EBE3F7ECF1A17C77F83F1FC24D4B524B5B7B596D27B69E
            EAD4DD45E65BF1199615922F3077DBBD41206415CA9F9425FF00825C7C62697C
            CB5FDBE3C77648A4795059E9735B5BC0A3EEA450C57CB1C48A000A88AAAA0000
            0000AF8D3FE150DA7FD0FF00E39FFC1EC9FE147FC2A1B4FF00A1FF00C73FF83D
            93FC2803F573F651FD95ECBF663D2BC4311F145AEBFAB789EE2DE7D46FAD3471
            A6453B42AEAB235BACB222CA44877B26C56C29D81B7B3F957C70FF0082776A9F
            13FE28788FE27780BE3EEA1F0EAFBC5334571A94DA5E8AD25FCC52248C466F05
            D46EB08F2D4F9518452705FCC2A857F3E3FE150DA7FD0FFE39FF00C1EC9FE147
            FC2A1B4FFA1FFC73FF0083D93FC2803ECEB3FF008254F8AEFE65B3F88FFB59EB
            7E3BD0DD81974ED7B4196E4C647496DA67BE67B6987691383F75D6442C8DBFFF
            000508FDB23C2DA3781B57FD9C7E0FEB76BE21F889E33B79347BC5B0984B1689
            6528D97125C48B909218CB284CEE5DDBCE30A1BE0F9BE0D695751B4179E34F19
            DCC2E30F14BADC8C8E3D08C722BA1F09F813C27E08B76B7F0CE8D0D9F9800925
            E5E593FDE762588F6CE3DA802D785740B7F0B78734EF0EDAB6E8F4FB74837E31
            BC81F337E2727F1AC9F89DE14BBF187846E74ED2E7306A76EE97BA7CA1B694B9
            88EE4C1ED9E467B6735D5D1401FA01FB1CFEDA9E03FDA47C1F63A2EB7AB5A689
            F1374C856D75EF0EDDB88277B941879EDD1B0648988DD85C94CED6EC5BE98AFC
            3DF16FC31F0578DA55BBD774756BC8F1B2EE07314EB8E9F32E338ED9CE2B2D7E
            1058A00A9E3CF1C2A8E001AE48001F95007EEB515F855FF0A86D3FE87FF1CFFE
            0F64FF000A3FE150DA7FD0FF00E39FFC1EC9FE1401FBAB457E157FC2A1B4FF00
            A1FF00C73FF83D93FC28FF00854369FF0043FF008E7FF07B27F85007EEAD15F8
            55FF000A86D3FE87FF001CFF00E0F64FF0A3FE150DA7FD0FFE39FF00C1EC9FE1
            401FBAB457E157FC2A1B4FFA1FFC73FF0083D93FC28FF854369FF43FF8E7FF00
            07B27F85007E9EFC55FF008278FECD5F19BC4B77E29F1CE8DAECD7377753DEB4
            16BABCB6D6C93CCDBA695618F081DDB059F1B9B0324E0628FC3BFF00826C7ECC
            1F0B7C430F893C1FA4788609A3922925B7B8D624B8B5B9F2DC48825864051F6B
            AAB29232ACAACA558061F9A1FF000A86D3FE87FF001CFF00E0F64FF0A3FE150D
            A7FD0FFE39FF00C1EC9FE1401FAADAF7EC3BF00FC49F1FE2FDA5F54D2B576F1B
            C3A8D9EA8B3A6A4EB6FE7DB471C711F2BA602C4991DF9F5A83E34FEC23FB3E7C
            7DF125CF89FE22693AD4D73792A5C4D0D96AB25A4124EB12C42678E3C0797CB4
            54DED96DAA1410A001F961FF000A86D3FE87FF001CFF00E0F64FF0A3FE150DA7
            FD0FFE39FF00C1EC9FE1401FA3BE17FF00825CFEC9FE0DD53FB5FC3FA2F89209
            5A3682789F5A92582E616C6F86689C149636C0CA382A703238AFA1FE28FC28F0
            8FC5FF000B2F847C5D15D0B48AE12EE09ACE7305CDB4C8ACAB24328F9A2701D8
            07521867820D7E2DFF00C2A1B4FF00A1FF00C73FF83D93FC28FF00854369FF00
            43FF008E7FF07B27F85007E84C9FF0491FD8CA462EDE17F126E63927FE1209C9
            27F135ED7E11F067C0FF00D8F7E1EEA17971E278F41D063D925DEA9E20D455E6
            758A3D9146D33E1E62A8362292CFB42A2F0AAA3F22FF00E150DA7FD0FF00E39F
            FC1EC9FE14C8FE07F8265BE8F50D764D5B5F9A1FF57FDADA8497017F0E011EC7
            22803D07E317C6997F6B4FDA226F8C9A6D95D5A781BC2962FA1F8496E6331C97
            60B379D7854F2BBCB30C7F77603F32B525321861B6852DEDE248A28D42222285
            5551D00038029F401D87EC5BFB49687FB24FC55F11FC3EF8A17474FF00873F11
            AFC6ABA76B2C09B7D2B55236C89363EE47228505FA2F97193F2EF65FD5DD2757
            D275ED36DF58D0B54B4D46C2ED04B6F75693ACD0CC87A323A92AC3DC1AFC67D5
            34AD335BB1974CD5EC20BCB59862486640EADF81EFEFDAB8783E07F8534E793F
            E11FD5FC49A2452B6E6834ED5A48A327D70727F5A00FDDBA2BF0ABFE150DA7FD
            0FFE39FF00C1EC9FE147FC2A1B4FFA1FFC73FF0083D93FC2803F7568AFC2AFF8
            54369FF43FF8E7FF0007B27F851FF0A86D3FE87FF1CFFE0F64FF000A00FDD5A2
            BF0ABFE150DA7FD0FF00E39FFC1EC9FE147FC2A1B4FF00A1FF00C73FF83D93FC
            2803F756BE49F887FF0004C4FD9A3E276B726B7E2697C5E332CD2C16769AB241
            696A6572F208A258B6AEE62599B9676CB3B33124FE707FC2A1B4FF00A1FF00C7
            3FF83D93FC28FF00854369FF0043FF008E7FF07B27F85007E997C1FF00F82737
            ECF9F047C4D67E26F06DC78AE56B2BC87514B1D47528EE6D0DD42730CFE5B45F
            2CA849DB2215600B2E76B32B6CE83FB087C0CF0EFED152FED3FA7B788FFE1339
            752BCD55849A82B59F9F731491C9FBAF2F3B76CAD81BB838AFCB4FF854369FF4
            3FF8E7FF0007B27F851FF0A86D3FE87FF1CFFE0F64FF000A00FD33F8BBFF0004
            E6FD9E7E367892F7C4BE3297C551BDF5ECFA8BD9E9FAA25B5A0BA98E669BCB58
            FE691CE3748C59C80AB9DAAAA32BE1D7FC1313F66BF85FAF45AEF862E3C6042C
            B0CB3D8DE6A91DC59DD989C3C62589A2C31560195861D1B0C8CAC01AFCE1FF00
            854369FF0043FF008E7FF07B27F851FF000A86D3FE87FF001CFF00E0F64FF0A0
            0FD91F8D5F02FC17F1DF41B4D07C6336A76A2C276B8B5BCD2EE160BBB766428E
            6294AB3445958A964DAD8257761981F9957FE08FBFB21C722CD09F1C47223065
            74D71415239041F2BAD7C11FF0A86D3FE87FF1CFFE0F64FF000A4FF854366783
            E3EF1CFF00E0F64FF0A00FD34F1E7C55FD9F7FE09EBF09AFB4E9BC4336A7AD5E
            CD2DFD9E8F3DD4536B3AE6A122220797CB55272238C3DC3AE4E3731776F9BF37
            7C0569E27BC6D77C7DE3B607C51E37D5AE35FD5401811C933971181D82EE3C76
            CE3B545E19F84BE07F0ADF9D62CB4C7BAD4CB6E37B7D334F36EF505B807DC006
            BB1A002BE8EFF824B7FAFF008EFF00F636DBFF00E8B96BE71AFA3BFE092DFEBF
            E3BFFD8DB6FF00FA2E5A00FD07A28A2803F135A6FB67C7BF8F57F9C897E25EB8
            8A7FD95BB940FD08ADDAE4FC253FDBBC75F16B54CE7ED7F1175C933EB99B3FFB
            35759400D6557528EA195860823208F4A8AC7E25DFF866DDBC3DA0FC65F13683
            69611888E9BA578CAFAC60B44E700410CEA90F438C2AF4F6AFA27F63FF00D9DF
            46F8D5ACEA9E30F1D42B75E13F0DDD2D82E9B961FDA5A86C8E622520806DE38E
            44DD1E0895A4C31548DD25FA2FE3DFED6BF01BF63FB0F0EF819AD2CA4D4EF6E6
            DB4ED3BC27A02C10C9676CD8512B44B8582151803206ECE141C12003F3AA19ED
            F54B99BC43FDA0FAA5DEA3B5EE3539EE9AEEE2EF0005692E1D99E5C0C00598F0
            00E9562BF467F68BFD933C17F16748BDF11F84749B1D07C7904734F6B7F6A896
            D1EAB2EC3B2DF502A84CB197084498F363C1D8DB5E58E4FCE48D9D81135BCB6F
            2C6CD1CB0CCBB648A45255D1C766560548EC41A0065CDB5BDE5BC969770473C1
            3294923914323A9182083C107D2887E2B6ABA15BBE97A7FC73F1669165A72085
            ECACBC717F6B6D68A00C2F971DC2A4200C70028C1AFA7FF63AFD9B3C3BF15EDA
            EFE24FC48D1E1D4FC37677B25869BA5DD47BEDF52963C09669573B648924DD17
            96C0AB3C726E042AE7B9D63FE0A1DF07FE1E5C6B5A6F85FE0D78E6F3E1BF8035
            55F0D6B1E2CD0B4685744D2EE55D6331A2875263467404AA8FBCBB43064DC01F
            12DB1B5B979F55827FB54BA8C9F68B8BC694CD25D48401E6492925A46C003731
            27000CF153D7DF7FB437ECB7E09F8ADE0FBBF897F08B49B4B4F174F6D1EA96AF
            A78486DB5E43872932708D2C911611CD946DE62DEED1A94AFCFDB2BCB6D46CE0
            D42CE4F320B9896689F18DC8C320F3EC6801F3C10DCC325BDCC292C52A9478DD
            432B29182083C10476A587E2D6B1A3DB3E9B63F1D7C5BA6D9598588DADAF8E2F
            EDEDED94018411A5C0488631F280073D39AFA77F63CFD99FC39F16AC6E7E25FC
            48D35751F0DDADFCB61A6E93708AF6BAAB438134D30E7CC89250F0F94DF2B345
            2870CB807D57C73FB7BFC11F83FE2DD63C04BE01F19DC7867C117B6DA3788BC4
            BA26848FA0E8171310A904AE1C11B4B056088704E0063C5007C156F25BDDB49A
            AC5726F25BE6F3A6BC798CF25CB1FE379589690FFB44935357DFDFB4C7ECA9E1
            3F1FF85B55F883F0B3C3B6B69E368E117F1A69FB21875C008678E54E11E778F7
            88E5254EFF00283B98C103F3EACAF2D751B38350B29966B7BA89668645E8E8C0
            1561EC41068022BA566BCB736035DFED3D8E203A17DAC5EF95B93CC00DAFEF7C
            ACF97BFF0083213776A9FCBF1DFA7C62FF00BEF5DFF1AF57FD9C6DE132F8BB50
            31A9B837B6B6BE6639F252DD5D53E81A690FD5CD7B457E4DC45C66B059954C2A
            C2C27C9A5E4AEDE87E9D90F093C5E029E21E2271E6D6D1D12D4F903CBF1DFA7C
            62FF00BEF5DFF1A82DE4737F341A9CBAEFF6AAC6AF247AF3DD9BD584B304602E
            8F9822243ED23E4243E3906BEC6AF18FDA642C765E08B845512BF88DED8BE3E6
            F29B4DBD764CFA168A3247AA2FA54F0FF1A7D7731A5867858479DDAF1D1A1E79
            C25F54C054C42C4CE5CAAF696A99E54FB0A30936ECC1DDBBA63BE6AA69F6FE23
            86CE28BC3F6FF1461D395156D63D346B51D9A44000A2058F11AC7803688C04C7
            4E29750861BA9F47D3EEA18E6B5D435ED1EC6EA1914324D6F3EA10452C6CA786
            568DD9483C10C457D8D5EEF19F12FF00624E9515463539937EF6CBA6878DC27C
            3FFDAF0A95BDB4A1CAD2F7777D753E40F2FC77E9F18BFEFBD77FC6AAEA635E4B
            199FC4DFF0B34696A8C6ECEACDAC9B1116D3BCDC79A7CAF282E4B193E403AD7D
            93457C5438FB964A5F53A5A76563EBA5C13CD16BEB753EF3E45AE67E2741F69F
            875E268B193FD9374C07BAC4C47F2ADCD3EDE0B25BBD3ED6258ADECB50BDB4B7
            8D46163862B99123403B05555007A0AA9E2AB7FB5F85F58B5C67CEB0B88F1F58
            D857EDF46A2AD4E3516CD27F79F8FD5A6E9549537D1B5F71FA81FB14EA7FDADF
            B247C21BADDBB678434DB6CFFD718162FF00D92BDAABE69FF826DEA7FDADFB12
            7C2EBADDBBCBB1BCB6FF00BF37F71163FF001CAFA5AB4330A28A2800A28A2800
            AFCE0FF82C2F841858FC36F8896A851ADE7BED22E251D72E239A019ED8F2E73F
            8D7E8FD7CA5FF0537F06FF00C257FB26EB9A8A45E64DE19D4AC3588C01CFFADF
            B3B91F48EE1C9F6068047B97C2BF172F8FBE19784FC70AE1BFB7F44B2D4988EC
            D2C08EC3EA0B11F857515F347FC13A3C5CDE2CFD93BC2914D217B8D0A6BCD225
            3ED1CECD18FC229231F857D2F400514514005145140051451400514514005145
            1400514514005145140051451400514514005145140051451400514514005145
            14005145140057E667C391FF000B1BFE0AD7AC6ACFFBD8742D4B50F33BE3EC7A
            7B5A27E522A7E55FA675F99DFF0004D11FF09DFED71F157E28C9FBD492CB50B8
            57EBFBCBDD41240D9F5DB1C9F99A067EA2514514082BF373FE0A9FACFF006BFC
            6BF811E038DFE5B25D635DB84FF80C4B0B1FA18641F8D7E91D7E52FEDD9AA3F8
            87F6F78ECA4C88BC2DE00B58231DBCC96E2490B7E2B3E3FE02280384A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
            A28A2800A28A2800A28A2800AFA3BFE092DFEBFE3BFF00D8DB6FFF00A2E5AF9C
            6BE90FF824A23B0F8EB7414989FC61146ADD8B2C726E1F8647E7401FA0B45141
            200C93C5007E177C269BED91F8C351CE7EDBE2ED52E33EBBA41FE15DE579A7EC
            FB31BBF003EA07FE5F353BC9FEBBA4AF4BA00FD05FD80353D36EFE017F65DABA
            9BED275FD520D40630C2492733C44FAFEE268307DB1D4103C7BFE0A89F0D7C03
            A27C32D3FE24E97E12D36DFC53E22F881E1E8B53D60420DD5CC71452471C6643
            92102C69F22E172A0919E6BC7BE06FC71F15FC07F154BAE683047A8693A9848F
            59D2253B56E9133B2489F3FBA9D7240620AB2B15607E468FEACD5FF6CAFD8FFE
            22E816961F15346BD951274BD5D1F5EF045D6AAB6F7299D9266082E2DF7AEE3B
            595C91938239A00FAA6BF1D3C457F67ABF8CFC5FAE697731DC69FAB78AB5DD4A
            C2689F72496971A95C4B0329E854C6E84638C118E315F4E7ED05FB6FAF8F7C3D
            7FE01F83961ACE9563A8036F7FE23BC896DA69AD5946F8ECE124CB199016469A
            558E4401BCB5DCC9347F2A4689122C51A8544015540C000741401FA37FB0A6A1
            A7DDFECD1E1DB3B368D67D36FB56B5BD8958168E7FED0B8909603A175912500F
            F0CAA7BD7C9BFB467ED0DF0BFF00695F899ABFECA3A27C4DF077C33F849A2EA4
            93F8FBC477B7B6F653EBF7314C09B3B04623781244374D82331839DA1566C6FD
            9FBE3EF887F67EF125E5F59595C6B1E1DD61836ADA2477090ABCD84417B11643
            FE90B1C6B181B91245C2C87E489A3F6CB7F8A5FF0004C8BD852EF59F819E11D3
            EFEE479B2DADCFC236B8991C9E43CB6F672C2CD93C9591877CF7A00FB234093C
            35A7F8534E9740B9B38FC3F6DA742D653472836EB66B10F2D95C9C6CF2C021B3
            8C735F8EF6D7769A82C9A969F6CD6D677D3CD776B034650C5049233C49B48057
            6A328DA40C6315F4AFC7EFDAEED3E22F84AE3E13FC29F0C4FA17832E2C9B4BBE
            9AF2DA3824BDB32BB0DB5BC084882DCC7853BF0ECACC9B2300337CE1401FA43F
            B0FEA3A75F7ECD1E15B7B0D8B269F26A167791823725C2DECC5CB0EC5F70907A
            AC8A7A115F347FC1417E2E7C1EF897F0CFC6FA3E95F17E3D1F59F853ACC49ADF
            8135387ECD0F8BAE96E2DDA28668B747717300F2D8A3C2DB79DC4E02B0E1BF67
            EFDA07C45F003C4177756B6773AC786F5670FA9E891CF1C21A6C46BF6C88B213
            F6858E3540BBD11D7873958DA3FA1B53FDA47F608F1978974FF889E38F04C0FE
            31B5489E1BAD4FE1DDDDE5FDB3AFDC53750DB4B11643D0ACAC17A82073401F4F
            F833C432EA9F0F742F15EBDA5AE8125DE8D6BA85ED94A760D3D9E059248989C6
            04792A738C6DAFC7DD266B7B9D3E1BAB3B436B6D700CF6F6E5769861725A38F1
            DB6A955C76C57D3BFB48FED852FC5DD0A7F87FF0EF4FD5348F0D5E0921D5AEEF
            5238E6D5EDD9191ADBCAF99A281836E624A48D85521537A49F375007ABFECE1F
            EA3C5BFF0061587FF4922AF63AF9C3E16FC43D27E1C5EEB49E248AF0699AABC3
            751DCDA5A4B74F1CEA9E5BA3C512B3ED2AB1952AA4643EEC7CB9F42FF8691F84
            9FF414D7BFF095D57FF91ABF02E2CC8F32AB9C57A94A84E5193BA718B69E8BAA
            4CFDB786738CBE9E55469D4AD18C92B34E493DDF46CF4DAF18FDA77FE419E05F
            FB1ACFFE9AB50ADAFF008691F849FF00414D7BFF00095D57FF0091ABCF7E2C7C
            44D0BE26C9E1FB4F0CC37CD61A35FBEA92DE5DD9CD66CF37D9E6B7485229915C
            8DB7123339000DB185DFB98A4F0B64799D2CE2854A9879C63195DB7169256EED
            243E24CE32FA99556A74EBC2526AC92926DFC93671773FF213F0DFFD8D3A07FE
            9D2DABEC3AF8F2F9270B6B79690ACD71A6DF59EA7044CFB16596DAE239D232D8
            3B43344149C1C039AF7387F690F8622241A94BAFD95D6D065B73E1DBF9FCA6C6
            4AF990C2F13E3D51D87BD7D4788B95E371B88A1570D4A534934F9537677EB6B9
            F3BC07996130942B53C4558C1B69FBCD2BE9E67A8515E65FF0D23F093FE829AF
            7FE12BAAFF00F235325FDA43E18989FF00B3E5F105F5C85263B74F0EDFC0656F
            EE89278A38973EAEEA3DEBF385C3F9B376585A9FF804BFC8FBD79E65895FEB10
            FF00C0E3FE6787C3FF001F5AAFFD86753FFD2C9A9D7112DC41240DD244287E84
            62A2B04BB5B732DF8885DDCCB2DD5C88493189A591A490212012A19C81919C63
            3566BFA5F0B4E54A8429CB7492FB91FCF9899AA95A738ECDB7F89F69FF00C127
            B516BCFD8AFC3164C79D2F54D5AD08F426F24971FF00916BEC2AF87FFE090F77
            E67ECDBE27D249E748F1FEAD678F41E45AC9FF00B50D7DC15B98851451400514
            51400578D7ED956BF6BFD95FE28458CEDF0DDD4BFF007C2EFF00FD96BD96BCC3
            F6A3B6FB5FECD5F1561C64FF00C219ACB81EEB672B0FE54023E6BFF824F5CF9F
            FB366B3167FE3DFC617B1FE76966DFFB357DA15F0CFF00C123EE77FC0EF1759E
            7FD578ADE5C7FBD676C3FF0064AFB9A81B0A28A2810514514005145140051451
            4005145140051451400514514005145140051451400514514005145140051451
            4005145140051451401CAFC58F10FF00C223F0B3C63E2BF3361D1B40D42FC367
            A18ADDDC7FE835F12FFC11D7C3BE4F86FE2678B1E3CFDB2FB4ED3A3623A7931C
            D2301FF7FD33F415F46FEDD3E21FF8467F64DF88D7E24DAD71A6C7A70E793F69
            9E2808FCA53F866B82FF008253F877FB1BF65B6D55A3C1D7BC477F7C1B1D5516
            2B71F86606FD681F43EC7A28A281057E61FF00C14C3C117DF0D7F686F07FED0E
            F6EE3C2DE29D20785359BA0A4A59DE44ED242F21EC1D0A81ED049ED9FD3CAE7B
            C7FF000FFC1BF14BC1FA9F80BE20787ED75AD075884C1796572A4ABAE7208230
            559480CACA432B00410403401F9128E9222C91B865600AB039041EE29D5EE9E2
            EFF8255FC48F0ADF4A3F67AF8FF15BE84EC4C1A2F8B2C8CFF645CFDD4B98C312
            BE83CB5F72C79AE73FE1DC9FB6CFFD15EF857FF7EAF3FF0091E803CBA8AF51FF
            0087727EDB3FF457BE15FF00DFABCFFE47A3FE1DC9FB6CFF00D15EF857FF007E
            AF3FF91E803CBA8AF51FF87727EDB3FF00457BE15FFDFABCFF00E47A3FE1DC9F
            B6CFFD15EF857FF7EAF3FF0091E803CBA8AF51FF0087727EDB3FF457BE15FF00
            DFABCFFE47A3FE1DC9FB6CFF00D15EF857FF007EAF3FF91E803CBA8AF51FF877
            27EDB3FF00457BE15FFDFABCFF00E47A3FE1DC9FB6CFFD15EF857FF7EAF3FF00
            91E803CBA8AF51FF0087727EDB3FF457BE15FF00DFABCFFE47A3FE1DC9FB6CFF
            00D15EF857FF007EAF3FF91E803CBA8AF51FF87727EDB3FF00457BE15FFDFABC
            FF00E47A3FE1DC9FB6CFFD15EF857FF7EAF3FF0091E803CBA8AF51FF0087727E
            DB3FF457BE15FF00DFABCFFE47A3FE1DC9FB6CFF00D15EF857FF007EAF3FF91E
            803CBA8AF51FF87727EDB3FF00457BE15FFDFABCFF00E47A3FE1DC9FB6CFFD15
            EF857FF7EAF3FF0091E803CBA8AF51FF0087727EDB3FF457BE15FF00DFABCFFE
            47A3FE1DC9FB6CFF00D15EF857FF007EAF3FF91E803CBA8AF51FF87727EDB3FF
            00457BE15FFDFABCFF00E47A3FE1DC9FB6CFFD15EF857FF7EAF3FF0091E803CB
            A8AF51FF0087727EDB3FF457BE15FF00DFABCFFE47A3FE1DC9FB6CFF00D15EF8
            57FF007EAF3FF91E803CBA8AF51FF87727EDB3FF00457BE15FFDFABCFF00E47A
            3FE1DC9FB6CFFD15EF857FF7EAF3FF0091E803CBA8AF51FF0087727EDB3FF457
            BE15FF00DFABCFFE47A3FE1DC9FB6CFF00D15EF857FF007EAF3FF91E803CBA8A
            F51FF87727EDB3FF00457BE15FFDFABCFF00E47A3FE1DC9FB6CFFD15EF857FF7
            EAF3FF0091E803CBA8AF51FF0087727EDB3FF457BE15FF00DFABCFFE47A3FE1D
            C9FB6CFF00D15EF857FF007EAF3FF91E803CBA8AF51FF87727EDB3FF00457BE1
            5FFDFABCFF00E47A3FE1DC9FB6CFFD15EF857FF7EAF3FF0091E803CBA8AF51FF
            0087727EDB3FF457BE15FF00DFABCFFE47A3FE1DC9FB6CFF00D15EF857FF007E
            AF3FF91E803CBA8AF51FF87727EDB3FF00457BE15FFDFABCFF00E47A3FE1DC9F
            B6CFFD15EF857FF7EAF3FF0091E803CBA8AF51FF0087727EDB3FF457BE15FF00
            DFABCFFE47A3FE1DC9FB6CFF00D15EF857FF007EAF3FF91E803CBA8AF51FF877
            27EDB3FF00457BE15FFDFABCFF00E47A3FE1DC9FB6CFFD15EF857FF7EAF3FF00
            91E803CBA8AF51FF0087727EDB3FF457BE15FF00DFABCFFE47A3FE1DC9FB6CFF
            00D15EF857FF007EAF3FF91E803CBA8AF51FF87727EDB3FF00457BE15FFDFABC
            FF00E47A3FE1DC9FB6CFFD15EF857FF7EAF3FF0091E803CBA8AF51FF0087727E
            DB3FF457BE15FF00DFABCFFE47A3FE1DC9FB6CFF00D15EF857FF007EAF3FF91E
            803CBA8AF51FF87727EDB3FF00457BE15FFDFABCFF00E47A3FE1DC9FB6CFFD15
            EF857FF7EAF3FF0091E803CBA8AF51FF0087727EDB3FF457BE15FF00DFABCFFE
            47A3FE1DC9FB6CFF00D15EF857FF007EAF3FF91E803CBA8AF51FF87727EDB3FF
            00457BE15FFDFABCFF00E47A3FE1DC9FB6CFFD15EF857FF7EAF3FF0091E803CB
            A8AF51FF0087727EDB3FF457BE15FF00DFABCFFE47A92DFF00E09B7FB65DD4A2
            0D47E38FC37B0818E1E7B3B1B89A551EAA8F0AA93F522803C13C7DE37B1F0468
            C6EDD4DCEA3747C8D36C2305A5BBB86E15154724648CE3F9900FE957EC01FB3F
            EB3FB3DFECF1A7E8BE3184C7E2EF13DE4DE25F10A360B437770140849F548923
            56038DE1F1C1AE7BF66BFF008275FC2FF819E2483E2578CFC41A87C47F1F5BE0
            DBEB1ABC412DEC1BFBD6B6D9611B0ECCCCE57F876739FACA800ACEF125DFF67F
            87B54BFCE3ECD653CD9F4DA84FF4AD1AE53E2CDDFD83E15F8CEFB38FB3787F51
            973E9B6DA43FD2803F12FF006768BCBF84BA4363FD64972DFF0091DC7F4AF4AA
            F3FF0080B1795F097C3EBEB1CEDF9CF21FEB5E81401ED7F00BF64EF177C7AD06
            F3C67FF0995A785BC3F0DD3D8D948DA69BEB8D4258C9599C0F36358A2471E582
            4BB3BACA0AC6235697D57FE1DC1A8FFD1751FF0084C0FF00E4AAF54FD833FE4D
            9F42FF00B0B6BBFF00A75BAAFA12803E239FFE09C1AC985C5A7C788526C7C8D3
            78537A03EEAB78A48F60C3EB5F2D78CFC2BAB7807C6BAEF803C40613AA7876E9
            6D2E9A1398DCBC31CD1BAF701A29A36C1E46EC76CD7EC0D7E58FED49FF00274B
            F153FEC29A5FFE98F4EA00E13C3FE1BF1478C35883C37E0BF0D5FEBFACDD2B34
            1616413CC70B8DCC5A4658E341900BC8EA80B282C0919F70B0FD837F68CBEB0F
            B6CD3F8134E99D03C76775AC5D34AA48CEC95A2B564460783B0C83D09AF79FD8
            0FE1FE97A4FC223F12A6B657D63C5B7F787CD91017B7B3B79DEDE2851BFB8DE4
            B4C7D4CD8390AB8F01F8B9FB4B7ED41AA6A7F1EFE32FC31F89D63A0784BE00F8
            8ADB41B7F0A49A25BDCC5AE98E758AF5AE2E1C79A9CE4AEC238C01B482E403CC
            3E23FC26F897F087548B4BF88DE129F4E5BA768ECB51B77173A7DEB05DC4453A
            FDD6C0622395639488DD821552D5CA57EAE5FE93E14FDA13E0CDBDBEB7605B46
            F1A6896D7C8A7064B7F3A249A195091C491B14756ECC80F6AFC9CB38F5186016
            BAC2226A16ACD6D78A872AB711B14940F6DEAD8A00F64FD9FBF667F117ED0D06
            B1AAE9DE31B6F0DE91A15EAE9D35CC9A67DB64B9BA30A4AD122F9D17961639A1
            62E7703BF6819048F63FF87706A3FF0045D47FE1303FF92ABA5FF82707FC92DF
            1D7FD8F337FE9AB4DAFACE803E2593FE09C1AAEC6F27E3B4624C1DA5FC2C1941
            ED902EC123DB23EA2BE65F897F0F3C49F097C7BAA7C3CF151825BCD3C473C177
            6F9115F5A480F9570AA4929B8ABA9424ED6461B9800C7F5D2BF38BF6ECFF0093
            9397FEC52D2BFF004A6FA80396F805FB3AF8A3F684D47574D2BC496BE1DD2341
            F2A3BBD467B06BC696E241B96DE28C4918C841BDDD9BE5DF100AFB98A7B77FC3
            B8351FFA2EA3FF000981FF00C955BBFF0004E5FF009133C7BFF631C5FF00A436
            F5F5DD007C4FFF000EE0D47FE8BA8FFC2607FF0025578C7ED01FB35F897F6795
            D1F50D57C6167E23D235EBC6D3EDAEA2D38D8C905D08649842E86697CCDD1C32
            B875DBF7082BC64FE9FD7C8BFF000527FF00926DF0E3FEC7F8FF00F4C9AB5007
            C4023BCB89ADAC74DB27BDBFBFB982C6C6D237457BABA9A458A08559C850CF23
            A202C42E586481935F5CE9FF00F04E3F11BDA4726ADF1C2CE2BB65DD24769E19
            2D1464FF000AB3DD6E7C74DC42E719DAB9C0F96BC1BFF2527E1DFF00D8FBE15F
            FD3D59D7EC2D007C4FFF000EE0D47FE8BA8FFC2607FF0025552D63FE09CFE2AB
            6D3A7B9D03E3358DF5F448CF0DA5E7878C115C3007119952E58C59381BF63EDE
            4EC6AFB968A00FC648FED4BBE1BEB392CEEE091E0B9B6948DF6F3A3149226C71
            B95D594E38C834FAD3F16FFC8F3E2FFF00B1A35AFF00D384F599401F4D7FC123
            AF3CAF0A7C66F0F678B2F1FCF7217D04B0AA83F943FA57DF75F9D3FF00049EBC
            F27E207ED0BA0B1C797A9E897C8BEBE6C779B8FF00E3ABF9D7E8B50014514500
            1451450015C37C77B6FB6FC0FF00887678CF9FE14D5E2C7AEEB3947F5AEE6B9C
            F8936BF6DF875E29B3C67CFD16FA2C7AEE81C7F5A00F853FE090F73BFE1C78FE
            CF3FEAB5BB6971FEF418FF00D92BEFBAFCEFFF00823F5CEFD07E2859E7FD55DE
            932E3FDE4B91FF00B257E885036145145020A28A2800A28A2800A28A2800A28A
            2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
            2800A28A2803E3AFF82A97887FB23F666B7D2564C36B9E24B2B42B9EA891CD39
            3F40615FCC57B0FEC2DE1DFF00845FF64AF86BA718F699F493A89E3AFDAA692E
            33F94A2BE51FF82BFF00887CAD17E1A78511F3F69BAD4B519573D3CB482343F8
            F9B27E46BEFEF85DE1DFF8443E19F847C27E5ECFEC4D0AC34EDB8FBBE4DBA478
            FF00C76819D3D145140828A28A0028A28A0028A28A0028A28A0028A28A0028A2
            8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
            8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
            8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
            8A002B82F8FEB3BFC08F89096AA5A66F08EB02303A96FB1CB81F9D77B50DED95
            AEA56571A75F40B35B5D44F0CD1B7474604329F62091401F86FF00044A1F855E
            1D319047D9987E3E6367F5CD7735C9E8FE0FD4FE06FC47F18FECE3E27F312F7C
            27A9CD2E9524A31F6DD2E56F321993D72AC18E3A17C75535D65007E8A7EC19FF
            0026CFA18EE356D773FF00835BAAFA12BF29FE167ED05F17FE0958DF697F0E75
            AD21B4ED42E0DDBE9DAE69CF7B6B15C32AABCB108E686542CA899512797905B6
            6F7766EE3FE1BCFF006A3F5F859FF84B6A3FFCB3A00FD20AFCB0FDA8C83FB537
            C55C1071AA6960FB1FEC3D3ABB0FF86F1FDA85BE576F86014F04C7E18BF0C3E8
            4EA4467EA0D786EA5A9EAFAE6A779AEF88756B9D5756D4A76BABEBEB9DA24B99
            9BEF3B040A8B9ECA8AA8A005555500000FBAFF00E09F9F1174DD63E155D7C2B9
            E72BAD7832FAE64F2E43CDC69F79712DC413260636AB492DB95C9606DC330024
            42DE0DF173F668FDA874AD4BE3DFC1AF865F0C6C3C41E12F8FDE23B6D7EDFC57
            26B705B47A1192712DEADCDBBFEF64E410BB01E3046E2760F0BD3EF750D1F57B
            0F10E89A95D69BAB69537DA2C6FED25314F6D26D2A591C7237233230E8C8EE8C
            0AB329F6CD37F6E0FDA6B4BB1834F3AEF83B55F2D42497BAA787646BB978C6E2
            6DAE608437738880CF6038A00FB7BC47E26F0B7ECD9F046DEE7539DAE2CBC23A
            2DB69B63002166BF962896182041D9E4608B93F2AEE2CC42A923F2A2C62BA8AD
            53EDD2A4B7721696E6444DAAF3392D2301CE0176638C9EB5D578F3E247C41F8A
            7AC47AEFC46F165D6B7756C192D2368E386DAC91892560863015739C173BA460
            1433B055039DA00FB97FE09C041F85BE3B008C8F1D4D9F6FF89569B5F59D7E4E
            FC2DF8DFF153E095C6A13FC36D6B4D8A0D570F79A76AF62D776334C02AADC6C8
            E48A55942204CA4AAACA70EAFB6329E85FF0DE7FB51FAFC2CFFC25B51FFE59D0
            07E9057E70FEDD641FDA4E6C1E9E13D281FF00C09BEA4FF86F2FDA8BB9F85B8F
            6F0BEA1FFCB3AF1AF1578AFC49E3AF125FF8C7C61AA1D4759D4E4DF713EC08A1
            47DC8A351F72341F2AAF380392CC598807D91FF04E523FE10EF1E8C8C8F11C5C
            7FDB8C15F5E57E4BFC2FF8C3F11FE0B6A97FAC7C37D574FB797548E28EF6D753
            B36BAB3B9F2B7F94CE8AF1C8197CD7C149133901B705503D23FE1BCFF6A3F5F8
            59FF0084B6A3FF00CB3A00FD20AF917FE0A4FCFC36F873EDE3F8FF00F4CBAB57
            8CFF00C379FED47EBF0B3FF096D47FF9675E77F14FE35FC50F8DB79A6DEFC4AD
            634E953480E6CB4FD22D24B3B08A571879FCA79657794AFCA1DE46D8A5C20412
            49BC039EF06FFC949F879EDE3DF0B1FF00CACDA57EC2D7E32B296DA565962746
            592392291A3923752195D1D4865652010C082080410457BA58FEDCDFB50E9D65
            6F60354F87FA97D9E2588DE6A7E19B96BAB82060C929B7BE861DEDD4F97122E4
            9C2A8C0001FA4D457E6FFF00C379FED47EBF0B3FF096D47FF96750DF7EDC9FB4
            FEA767358CBAAF80B4D13215177A5786EE63BA84FF007A33717B3C59FF007E26
            1ED401E3FE2C21BC71E2E604107C4FAC904771F6F9EB36A2B5B686CEDA2B4803
            08E1408BB9CBB607AB31258FA92493D4D47A8EA165A4D85C6A7A8DC2416B6B1B
            4D348E701114649A00F71FF826049245FB4BFC72B5881304BA4E892C98E8240A
            703FF1E6AFD2DAF84BFE0941F0DF55B3F87BE36F8FBAFD8C9693FC50D611B4C8
            A55C37F65D9F9890BFB6E79261EE2356E4115F76D001451450014514500154B5
            BB5FB6E8B7F678CF9F6B2C58FF007908FEB5768A00FCC6FF00823D5CEDBCF8AD
            664FFAC8B45940FF0074DE8FFD9857E9357E66FF00C1257FD03E23FC51D1CF1B
            6C6D38FF00AE73CABFFB357E995036145145020A28A2800A28A2800A28A2800A
            28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
            28A2800A28A2803F323FE0A263FE13EFDB1FE157C308FF007B1CB6DA5DA3A75C
            4B79A8BA30C7FB8B1FE75FA955F971E261FF000B1FFE0ADDA4E9ABFBD8344D4E
            CCC7DF6FD8B4D172DF4C4A8F5FA8F40D85145140828A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A00F9A3F6CAFD8BB42FDA7F4CD3FC4DE1E
            D657C2DF127C3484689AFAA128F1E49FB2DD01CBC249241C12859880C19D1BF3
            AFC5FE1AFDA3BE0B5D3E91F19FE0178A185B9D835CF0E5A1D474EB81D9C3C795
            8F239DACC1BD5474AFDABA2803F0AFFE17169C3AF81FC6A3FEE0727F8D27FC2E
            3D3075F04F8D07D74493FC6BF7568A00FC2AFF0085CBA57FD099E33FFC1249FE
            349FF0B9F47FFA13BC65FF0082593FC6BF75A8A00FC29FF85CFA30EBE0FF0018
            8FFB82C9FE349FF0BA744FFA14BC5FFF0082693FC6BF75E8A00FC283F1AB431C
            9F09F8BC7FDC1A4FF1A4FF0085D9A0FF00D0ADE2EFFC1349FE35FBB145007E13
            7FC2EEF0F7FD0B1E2CFF00C13C9FE34BFF000BBBC3A3AF86BC563FEE0F257EEC
            51401F84DFF0BBFC37FF0042EF8ABFF0512527FC2F2F0C8383E1FF0014FF00E0
            A24AFDDAA2803F097FE1797863FE801E28FF00C144949FF0BD3C2BFF00403F13
            8FFB84C95FBB745007E127FC2F4F0A7FD013C4DFF8299293FE17B784BFE80DE2
            5FFC15495FBB945007E11FFC2F7F088EBA3F8907FDC2A4A3FE17C783FF00E815
            E22FFC15495FBB945007E117FC2FAF060383A6F8847FDC2E4A3FE17D782FFE81
            DE20FF00C15C95FBBB45007E14D8FC64D375B9D6C7C2DE0AF196BB7F21DB1DA6
            9FA2C92CAEDD80039AF7DF825FB087C6EFDA2F5AB1D73F682D0AEBE1DFC36B69
            92E5BC3D24BB757D6769C88E5030D6F1E47CDB82B8FE15CE245FD59A28029E8F
            A3E95E1ED22CB41D0B4FB7B0D374DB78ED2D2D6DE3091410C6A1523451C2AAA8
            0001D00AB9451400514514005145140051451401F975FF0004CCFF00897FED39
            F16747E9B2C6EB8FFAE7A82AFF00ECD5FA655F99DFB027FC4BBF6EFF008C5A49
            E00B5D7D00F74D62DC7F2CD7E98D001451450014514500145145001451450014
            5145001451450014514500145145001451450014514500145145001451450014
            51450014515475ED5A0D0343D475DBAC793A75A4D77264E3E58D0B1FD05007E6
            DFEC643FE1627FC147FE24F8DBFD643A6BF882FE07EA0235DADB4433EBE5CBFA
            1AFD45AFCCBFF8240E913EABE2CF8A7E3BBDF9A65B7D3ECFCC23EFB4F2CF2C9F
            AC284FD457E9A5036145145020AFCF5FF8297FED1DF1B3E097C41F07E93F0B7C
            7D79A059EA3A34B73751410432092513950C7CC463D38E2BF42ABF30BFE0AB03
            1F1E3E1431FF009F0FFDBC140D1F358FDBF3F6BE1FF35B353FFC02B3FF00E334
            A3F6FEFDAFC74F8D9A97FE0059FF00F19AFDB836B6A7ADB45FF7C0A4365667AD
            A427FED98A02E7E248FF0082807ED803FE6B5EA3FF0082FB2FFE334E1FF0503F
            DB087FCD6BBFFF00C16D8FFF0019AFDA9BD7D16C90BDCDBDB0C7AC6B5E7DE2DF
            8D7F0A7C1647FC249ADF8774B04641BFBA860047A8DE450173F263FE1E0BFB61
            FF00D16ABEFF00C1658FFF0018A5FF0087847ED89FF45AAF7FF05561FF00C62B
            F4D23FDAEBF6729A4F293E20F8137671CEA56C01FC4B62BB6F0DFC55F86BE2B4
            12E892E87A8C471FBCB378A65FCD72280B9F92E3FE0A15FB628E9F1A6EFF00F0
            53A7FF00F18A51FF00050DFDB187FCD68BAFFC1469DFFC8F5FB3F6569E1ED423
            DF0E9364475E6DD3FC2AC1D0B433D746B13FF6EE9FE1405CFC5A1FF050FF00DB
            1C7FCD68B8FF00C1369DFF00C8F4BFF0F11FDB23FE8B3CFF00F825D37FF91EBF
            68CF87F413D744B03FF6EC9FE1487C39E1E3C9D074EFFC054FF0A02E7E2F0FF8
            28A7ED943FE6B3CDFF00823D33FF0091E9C3FE0A2DFB658FF9ACD27FE08B4CFF
            00E46AFD9DFF008467C39FF42FE9BFF8091FF85713F14BC4FF000E3E14F85B50
            F1878A749D32D74BD321F3AE65FECF590AAE4018555249C9030077A02E7E4C8F
            F828CFED983FE6B33FFE0834BFFE46A51FF051BFDB3474F8CADFF84FE95FFC8D
            5F6B47FF000506FD93DE7D8F35B7964F07FE11A94E7FF2157D5FA268FE12D62D
            56E3FE117D270403836318233FF01A02E7E3E7FC3C7BF6CEFF00A2C9FF0096F6
            95FF00C8D4BFF0F1FF00DB37FE8B10FF00C27B4AFF00E46AFD93FF00843BC227
            AF85B48FFC018BFF0089A43E0BF071E4F84F46FF00C008BFF89A02E7E377FC3C
            87F6CCFF00A2BE9FF84F697FFC8D4E1FF0522FDB2C75F8B919FF00B97B4CFF00
            E47AFD8DFF008427C187FE651D17FF000022FF00E2693FE106F04FFD09DA1FFE
            0BE1FF00E2680B9F8E83FE0A49FB650FF9AB511FFB97F4CFFE47A70FF82937ED
            923FE6ABC07FEE5FD37FF91EBF620F80FC0E783E0CD08FFDC3A1FF00E269A7C0
            1E043D7C15A09FFB86C3FF00C4D0173F1E87FC149FF6C8FF00A2A96E7FEE5FD3
            BFF8C52FFC3CA7F6C6FF00A2A36BFF0084FE9DFF00C62BF60CFC3DF009E4F81F
            C3E7FEE190FF00F1349FF0AEFE1FFF00D08DE1EFFC1641FF00C4D0173F1FC7FC
            14ABF6C51FF353AD0FFDC034FF00FE334A3FE0A59FB620FF009A97667FEE0161
            FF00C66BF5EE4F879F0EA34677F0278770064FFC4AE0FF00E26BE7DFDA2BE387
            ECF5F00AC237F1278434296FAEC37D934EB3D22DE4B99C0EAC01002A8FEF3103
            B0C9E280B9F038FF0082977ED863AFC48B23FF00700B0FFE334EFF008797FED8
            5FF451AC3FF04363FF00C6ABDF7C05FB7DFECEDE20D6574CF14FC2AB1F0FC52B
            6D8AEEE74AB69A01E9BCA2EE4FAED207722B5BE347ED9FF013E1D5DE9969E1BF
            873E13F17497B1BCB31D323B4D96C831B37308D812D96E3A80B93D45007CDBFF
            000F31FDB07FE8A1E9FF00F821B2FF00E354E1FF000533FDB03FE8A069BFF821
            B2FF00E375FA4BF00E2F01FC5BF877A278F351F83FE1FD21B5AB5FB5A59CFA75
            BCAF1C6CC7CB25BCB19DC9B5FA74615E99FF000AAFE187FD138F0BFF00E09EDF
            FF0088A02E7E478FF829A7ED7E3FE67DD30FFDC06CFF00F8DD28FF00829B7ED7
            A3AF8EB4B3FF00702B4FFE22BF5BBFE1547C2DFF00A26DE15FFC135BFF00F114
            D3F09BE159E0FC33F0A7FE09ADBFF88A02E7E4A8FF00829BFED79FF43BE927FE
            E0569FFC4528FF00829CFED77FF43A6907FEE056BFFC457EB41F847F0A0F5F86
            3E133FF705B6FF00E2290FC20F84A7AFC2EF089FFB825B7FF11405CFC9A1FF00
            053BFDAEBFE871D1BFF0476DFF00C4D28FF829E7ED73FF0043768A7FEE076DFF
            00C4D7EB11F83BF08CF5F859E10FFC11DAFF00F11487E0D7C203C9F855E0FF00
            FC115AFF00F11405CFC9F1FF00053EFDAE075F166887FEE076FF00E14E1FF053
            FF00DADC7FCCD3A11FFB81C1FE15FABBFF000A63E0F7FD128F077FE08AD7FF00
            88A69F82BF06CF5F84BE0CFF00C10DAFFF001BA02E7E528FF82A0FED6DFF0043
            3683FF0082483FC297FE1E87FB5AFF00D0C7A07FE0921AFD583F04BE0C9EBF08
            FC167FEE0169FF00C6E90FC10F82C7AFC21F049FFB97ED3FF8DD0173F2ABFE1E
            8BFB59FF00D0C1E1EFFC12454A3FE0A8DFB590EBAEF874FF00DC162FF1AFD523
            F037E099E4FC1EF041FF00B97ED3FF008DD27FC28AF8227AFC1CF03FFE13D69F
            FC6E80B9F9603FE0A91FB588FF0098D786CFFDC163FF001A51FF000549FDAC3F
            E831E1A3FF007054FF001AFD4DFF00850FF038F5F833E05FFC276CFF00F8DD21
            F80BF030F07E0BF810FF00DCB967FF00C6E80B9F9683FE0A95FB57FF00D05BC3
            27FEE0A9FF00C552FF00C3D33F6AEFFA09785FFF0004CBFF00C557EA41F805F0
            24F5F82BE033FF0072E59FFF001BA43FB3FF00C073D7E09F808FFDCB767FFC6E
            80B9F9743FE0A9DFB568FF009887858FFDC187FF00174A3FE0A9FF00B560FF00
            97DF0A9FFB830FFE2EBF50CFECFBF010F5F821E00FFC26ACBFF8DD34FECF5F00
            4F5F81DF0FFF00F099B2FF00E37405CFCBF1FF000551FDAAC75BAF0A1FFB837F
            F674EFF87A9FED55FF003DFC25FF008273FF00C72BF4F4FECEFF00B3F1E0FC0B
            F87BFF0084C597FF001AA6FF00C33A7ECF87AFC09F879FF84C58FF00F1AA02E7
            E62FFC3D53F6A8FF009E9E11FF00C139FF00E394E1FF000556FDA9FD7C1FFF00
            8276FF00E3B5FA6E7F672FD9E8F5F80FF0ECFF00DCAF63FF00C6A90FECDFFB3B
            9EBF017E1D1FFB95AC7FF8D50173F3287FC1563F6A61FC3E0E3FF7087FFE3B4A
            3FE0AB3FB528EB17834FFDC21FFF008ED7E999FD9B3F6753C9F805F0E0FF00DC
            AB63FF00C6A98DFB35FECE2AA58FC00F86F81CFF00C8AB61FF00C6A80B9F9A23
            FE0AB7FB527FCF0F059FFB8449FF00C7A947FC1573F6A31FF2EBE0A3FF007089
            7FF8F57DEDE2EF87FF00B23783029D7BE0CFC28B01292B19BBF0FE9D16F23A81
            B9067B74AE54FF00C3121FF9A63F067FF053A67FF13405D1F1AFFC3D7BF6A2FF
            009F1F047FE0A66FFE3F4A3FE0AC1FB508FF00987F81CFFDC266FF00E3F5F654
            717EC472B841F0C7E0D9CFA695A6FF00F135D6787FE18FEC8BE254F334CF829F
            0CEE53A6E8340B175CFD42501747C143FE0AC3FB4F8FF9867818FF00DC267FFE
            3F4E1FF0563FDA7875D27C087FEE153FFF002457E8F41FB32FECD1729E645F01
            7E1E907FEA5BB3FF00E374EFF865BFD9AFFE881FC3FF00FC276D3FF88A02E8FC
            E0FF0087B2FED3BFF406F01FFE0AAE3FF9229DFF000F66FDA73FE807E01FFC15
            5CFF00F24D7E8E1FD967F66A3FF3413C01FF0084F5AFFF0011487F656FD9A4FF
            00CD04F017FE082DBFF88A02E8FCE51FF0568FDA6FFE801E00FF00C155CFFF00
            24D28FF82B57ED343FE65DF87E7FEE1775FF00C935FA2E7F654FD9A0F5F80BE0
            3FFC10DB7FF1154755FD98BF664D3ADCCEFF0001FC083FEE056FFF00C4D01747
            E7C0FF0082B5FED323AF86FE1E9FFB85DDFF00F25528FF0082B6FED31FF42C7C
            3C3FF70BBCFF00E4AAF6AF1CFC55FF00827B780FC5BA8783F5DF859E0D8B50D2
            E6F22E923F08F98A8F80480CB1107AF635EAFF00037C1FFB147C7FD16EF5FF00
            87FF00067C1B7D6565746CA6924F0D2DBE2608AE54092304FCAEA723D6803E3F
            1FF056FF00DA587FCCABF0E8FF00DC32F3FF0092E9C3FE0AE1FB4AFF00D0A5F0
            E7FF000597BFFC975FA19FF0C97FB321FF009A0FE08FFC1343FF00C4D21FD927
            F6633FF3423C13FF0082887FC280BA3F3D47FC15CBF694FF00A13FE1C1FF00B8
            65F7FF00265387FC15CFF6931D7C19F0D8FF00DC32FBFF00932BF418FEC8DFB3
            11EBF023C17FF8298BFC290FEC89FB309FF9A13E0CFF00C15C7FE1405D1F9F63
            FE0AEBFB497FD093F0D4FF00DC36FF00FF0093297FE1EEDFB4877F047C35FF00
            C175FF00FF002657E811FD907F65F3FF003427C1DFF82C4FF0A4FF00863FFD97
            FF00E885783FFF0005A9405D1F007FC3DDBF68DFFA11BE1BFF00E0BEFF00FF00
            932947FC15DFF68BEFE04F871FF8017DFF00C975F7E7FC31EFECBBFF00442BC2
            1FF82F5A43FB1D7ECB87AFC0BF097FE002D01747C0A3FE0AF1FB4477F01FC3AF
            FC01BEFF00E4BA70FF0082BC7ED0BDFC03F0EFFF0000EFBFF92ABEF63FB1C7EC
            B67FE686784FFF000087F8D21FD8DBF65A3FF3433C29FF00807FFD7A02E8F82C
            7FC15E7F683EFE00F879FF008097DFFC954A3FE0AF3FB4077F87DF0FBFF016F7
            FF00926BEF2FF8633FD967FE886F857FF013FF00AF4DFF008631FD963FE886F8
            5FFF00018FF8D01A1F088FF82BD7C7DEFF000F3E1FFF00E035EFFF0024D28FF8
            2BD7C7AEFF000EFC03FF0080F7BFFC915F761FD8BFF6573FF343BC31FF0080ED
            FF00C5521FD8B3F6563FF343BC33FF007E1BFF008AA02E8F8587FC15EFE3C77F
            873E02FF00BF379FFC914A3FE0AF7F1D7BFC37F01FFDFABCFF00E3F5F739FD8A
            BF6553D7E07F86FF00EFD3FF00F154D3FB147ECA87FE687F873FEFDC9FFC5501
            A1F0D8FF0082BE7C72EFF0DBC0BFF7EEF3FF008FD3BFE1EFBF1C3FE89A781BFE
            F8BCFF00E3D5F70FFC3137ECA67FE6887877FEF893FF008BA4FF008623FD948F
            FCD10F0FFE52FF00F1740687C41FF0F7DF8DBFF44CBC0FFF007CDDFF00F1EA70
            FF0082BF7C6AEFF0C7C13FF937FF00C76BEDC3FB10FECA27FE688E81FF00917F
            F8BA69FD87FF006503FF00344741FCE6FF00E2E80D0F8987FC15FBE33F7F85FE
            0AFCEEFF00F8ED28FF0082BFFC65EFF0BBC19FF7D5D7FF001CAFB5CFEC3BFB27
            9EBF04B42FFBEE7FFE39487F61AFD938FF00CD12D13FEFE4FF00FC7280D0F8AC
            7FC15FFE3177F859E0DFFBEEEBFF008E57D95FB107ED45E25FDA9BC0FE21F13F
            8A3C3BA5E8F73A36AAB609169ED21478CC2AE18EF24E72C47E1583F143F627FD
            97F4BF869E2DD5346F83BA45AEA167A15FDC5A4E92CFBA2992DDD91C664C6430
            07F0AF25FF00823C5CEEF007C45B3CFF00AAD62CA4C7FBD038FF00D92803F426
            8A28A04145145007E5E7EC8FFF0012CFF8296FC5CB21C09AF3C531A8F6FED257
            1FA28AFD30AFCCFF00811FF12DFF0082A978EED7A7DAAFF5FE3D77032FF4AFD3
            0A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
            8A0028A28A0028A28A0028A28A0028A28A0028A28A002BCE7F6929B50B7FD9EB
            E264DA546CF76BE11D5FCA0BF7B3F649391EE0648FA57A3532E2082EA092D6EA
            149A1990C7246EA195D48C1520F0411C62803F24BF617FDB57E16FECB5E08F11
            683E31F09F89753D4B5CD556F04DA5C56ED1AC090AA229324A8776EF30F4C608
            E7AD7D36BFF0579FD9FCFDFF0087DF1047D2D6C8FF00EDCD4BE22FF82527ECEF
            ACEB377AA69BE23F1A68D05D4AD2A58DA5E5B3C16F939D91F99033ED1D83331F
            7AC96FF8247FC0E3F73E22F8E87D65B33FFB4281E86B2FFC15DFF6753F7FC09F
            11C7D2C2C4FF00EDDD4ABFF0574FD9B1BAF82FE24AFD74DB1FFE4CAE7DBFE091
            BF060FDCF897E351F53687FF0069544DFF00048BF8447EE7C52F178FAC76A7FF
            0064A0343AB5FF0082B77ECD0DD7C2DF1117EBA659FF004BAAF907F6C9FDA57C
            05FB547C5FF875AB7C33D375D8534B58F4F963D4ED638A47964BA565082391F2
            39C751CD7D1ADFF0489F85A7EE7C58F150FADB5B9FFD96BB5F831FF04CEF845F
            097E20697F10AF3C55ADF896E744996EEC2D2F238A2B74B9539495C20CB94386
            519037004E718A0343EC1AA3ACEA49A659B4EEC0601ABD5E57FB4AFF006C8F83
            DE2C7F0F890EA2BA15FB5A88F3B8CC207D98C77DD8A047E747ED69FB7C78C3C5
            9E22D47C0FF08759934AD0ACE57B79F57B76C5C5EBA9C3189FFE59C79E8CBF33
            633900E2BE67F037C23F8B1F19EFA7BCF0AE817DACC8D262E2FAE265542FDF74
            B2B00CDD320127915C157D2BFB3BFED776DF07741B4F0A6BDE1092FAC6CE491A
            3B9B295565C3B972191B018E58F3B871818EF415B187A9FEC3FF00B48E9B6A6E
            D7C0F15D8519296DA840CE07D0B8CFD066BC9EEF47F1EFC3BF1247657963AD78
            735C858794A564B5B8049C02A783827A11C1AFD30F03FF00C1403E047889E3B3
            D4355B8D164930026A76AD18FC644DD1AFE2C2BDB97C2DF06BE38E9FA7DE6ADA
            5E8FE20B28E64BCB29C159556456043C7229E391CE0F238391C502B9DEFC1987
            54B0F09E9F63ACDCCB3DC5A59C30CB3CCE5DE5754019D98F24920924F5CD757A
            9F8AB4AD301F3A65C8F7AF2FF8CBF173C2DF033C09A8F8AF5CBCF2ACECE3C2A4
            78324D21E12341DD98E00EDDCE00247E4AFC68FDADFE2FFC66D5AE3CDD7AEF44
            D16572B0695A74ED1AECCF02575C34A7A673F2E7A28A02D73F61B52F8EFE0ED3
            2E3ECD77ACE9D6F203F726B9446FC89ADCD17E26E83ACAABDBDC44EAFF007591
            C329FA115F8A3A67EC91FB43EB5A18F125AFC3ABBFB3489E6AACF750453329E7
            3E5BB8707D8807DAB87F0CF8D7E227C27F10BCFE1BD7355F0FEA963398E7851D
            A3C48A70C92C47E56C1182AC0F4A02C7F4236D7705DA0785C106BE26FF00829C
            F8B1B4BF82979A424E57FB6B52B4B1C03D42B99CFF00E88AEB7F630FDA5A4F8D
            9E048F50D55238359D3A4FB1EA50C64ECF342822440790AEA4103B1DC39C64FC
            DFFF00054EF1509E7F07F86A2932269EEEFE55CF4D8A8887FF002249F91A00F8
            B3E146827C51F13BC29E1ED9B9750D66CE090633FBB32AEF3F82E4D7EF17832E
            934AD0525BA727701D4D7E347EC4BE1DFF008483F68BF0E3347BE3D312E6FDC6
            3FBB13229FC1DD0D7E92FED83E30B8F027ECE3E2ABBB1BA7B79A4D29ACD1D18A
            B2B5C15841523904193834033DF3FE16168FF69FB3061BBFDEADEB2D4A1BD88C
            B1F4033D6BF9E6B5F1478D2F2EE1B6B6F136B0D3CF22C6805F4B92CC7007DEF5
            35FBB9F0B209748F025B594933482C2CA2B6576249608814124F7E2806AC755A
            9F8C74DD2F3E79E9EF4CD37C69A66A64080F5F7AFC98FF0082877C48D7EF3E39
            43A2699AE5EDAC1A56910A491DBDCBA299649247248523F84C7F95749FF04D2B
            8F11EABF127C4BAEDF6B17F776FA7E9915A6C9EE5E44569E5DD9009233880F3E
            84FAD0163F584CD1AC625660148CF358BA978C748D341F366048ED9AF0AFDA83
            F6A0F0F7C05F058D535026EB51BA060D3B4F8DC2C97528193CFF000A2E4166C7
            191D4900FE557C4BFDA5FE367C62D55C6AFE2ABF82DAEA4D90E95A5BBC307270
            136A1DD21E7F8CB1FE54058FD9FBDF8DFE15B1B8FB3DC6A56513E7EEC93AAB7E
            44D6FE91F10B46D582F932A9DC01055B20D7E23E9DFB257ED1BACE9C358B5F85
            FA8F9322F99FE9171043291FF5CE4903E7DB19A93E0D9F8C7F0EBE367863C0F6
            D7FE23F0ADFDEEB3676F75645E4803C2F32872D11F95D76EE3920838C8A02C7E
            E6EA1750C9A7BC81C6D22BF347E3FF00EC8BE33F8A1F1BB50F1F7893C7BA59D2
            2EEF6248ED1165F3A0D3E320089491B436D0C7D37B13DEBE83FDA2FF006A8D2F
            E06F8056F6E905E6B17E5A1D374F0FB4CF201F3331FE145C82C7DC01C915F98B
            E37F8C5F19BE3BF8896CF57D6F52D4A6D426F2ED747D3C324193D11214FBC7DD
            B737A9A011F50FC49FD943E06EBD6C96FE10D66D7C2DAA4236298AEFED11CBED
            24523E73EEAC0FAE68F82FFF0004F5D0EF3C476DA97C40F19FF6AE9F048AFF00
            D9F676C615B8C1C80F2162769EE140247F10AF9C35FF00D937F680F0C787E4F1
            36AFF0F6E12CA188CD288AEA096544032498D1CB1E3B0048EF58BF097E3D7C4C
            F833AD5BEA9E0FF115CADAC4E1A6D367919ED2E173CAB464E013FDE5C30EC681
            9FBC3E13D06C743D320B4B18638A18A358E38E350AA8A06000070001DAB4EEF5
            0B5B242F3CA171EF5E43F03BE38691F13BE1AE91E39D38948354B5F37CA76CB4
            32025648C9EE55D5973DF15F247ED93FB766A1E11D62EFE1CFC2F961975A87E5
            BFD45D4491D9311FEAD14F0F2E304E72ABD082721424FBAB58F8A3A0692ACF35
            CC4889F79DDC2A8FA9358FA67C76F076A7702D6D359D3A7909C6C86E51DBF206
            BF1A7C31F0EFE3B7ED257B36B72EA579AA44B2156D4358BE6102BF754CE4F19E
            88B81ED595F14BE027C43F83B15BDFF8962B396D269444977613991164C1214E
            E55653804838C71D681D8FDE2D33C49A76A8A0C128E7DEB4A59E28537C8E00AF
            C82FD877F6A8F1BF86BE23693F0CFC59AF5D6ABA0EB727D96D0DDCA6492CAE08
            3E58476E4A3101361E012A463907EDBFDA97F6A1D3FE08FC3D1AEB43F6DD4EF9
            FECBA6D9EFDBE74D8272C4721140CB1FA0EA4502B1F426A5E37D1B4EC8926524
            76CD72D71F1CFC256D71F669755B047071B1EE1437E59AFC59F177C64F8E1F1E
            3C469A76A5E24D53509B5194ADBE936523436C3A9DA2252148033F33E4E0124F
            535BD6FF00B1B7C7BBAB117B0F866C9988CF91FDA70093E9F7B6FEB40EC7ED46
            93F10B47D571E4C8A73D086C835D3C13A5C46248CE41AFC28F87FE1AF8EBF0C7
            E2CF853C25BFC51E12BAD6759B4B24F2A69228A7124CAAD8643E5CAB86E7923D
            6BF713C31E77F65466707777A00D6A28AC5F13EBB168D64F2BB8040CD022E5FE
            B363A7296B8980C7BD723AC7C5DF0DE8EAD25D5E5BC31838DF34A117F335F9B9
            FB55FEDE9E24D4B5EBEF04FC21D456D6D2D24682EB5A501DE57070CB0672028E
            47998249FBB80031F06F07FC00F8E7F1CE0FF84BA7B96920B9CB47A86BB7F216
            9C772B90F211EF8C1EC681D8FD94D0FE35784B5D97CAB1D5AC6E5875105C2BE3
            F226BB7B0D5ECF5040D0480E6BF013E22FC2DF1E7C18D6AD6DFC42A96F34DBA4
            B4BCB2B82C8E571BB6B0C3023238201E457DABFF0004F3FDAABC65E20F12C9F0
            8BC7DACCFAAB2DAB5D6937D72E5E7C4646F81DCF2FF29DCAC791B581246D000B
            1FA41A9EBF65A582676E9EF58F0FC46D0E572BE6018FF6ABE43FF828AFC44D47
            43F8337D67A75F4B6B2EAF7D6B6692C32147187F34E08E4656223E84D7E61D8F
            8DBC59697B05D0F10EA92F932AC9E5BDECBB5F041DA70DD0F4A0123F7D2FFE25
            687671194CC981C925B00557D13E2BF86F5C9192CAFEDA6D870DE54AAD8FAE0D
            7E29FC4AD5FF00692F89364FE27F1CE8FE2E93450A66451A75C45A7C51F5DCAA
            176600FE3393EA4D79A787BC49AFF84B56835DF0CEB379A5EA16CC1A2B8B594C
            6EA7EA3A8F50783DE80B1FD0B5CF8AB49B787CE6B85231EB5CD5CFC61F0BD9DD
            2DADD6A16B0BB9C28926552DF404F35F93DADFED61FB497C60D12DFC2FF0FB45
            D562960B544D4EEB44B4927B99E4DBF3386453E4293C80BC8FEF638AF9CFC51A
            6F8AB4CD66683C6763AADAEAAFFBC997538E44B86CFF0013799F31CFAD0163FA
            18D2F5DB2D55034120E47AD6957E4C7FC136BE3A78C74CF899FF000A9B54D62E
            AF741D4ACE59ECA09E42FF00639E2C37EEF3F751937E547190A4639CFEB240FE
            6428FF00DE506810FAABAA4DE4584D2FA21AB5585E33BA16DA24CDBB0483401F
            94BFF052DF16CDAAF8FF00C31E1A7972BA7D8DC5EED07BCD20404FFDF83FAD7C
            A9E0BF02F8B3E21EB5FF0008F7833469353D43CA69FC847443B14805B2E40EA4
            77EF5EABFB69F884EBFF00B41EBC824DF1E9915B58A1EDC441D87E0D230A97F6
            43F89FE02F84BE36D57C53E38D49ED049602CEDB65BC9296DD22BBFDC538FF00
            56BD7D682BA1C678ABF678F8D3E09D366D5FC4BF0FF50B5B3B74324D2ABC7308
            D07259BCB662001C927815C7F86BC55E25F06EAD0EBBE14D7AFB48D42021A3B8
            B39DA271ED953C8F50783DEBED5F8EFF00B6AFC32F11784754D17C1297DA95FE
            A16925A46EF6CD14316F52A5D8BE09C0248001C9E38EB5F247C2FF00849E38F8
            BBE208340F07E92F37992049EF24056DAD94F5691FA0C0E7032C7B03401FB1BF
            B16FC5CD6BE30FC0ED0BC67E2555FED392396DEF1D136ACB2C32B46640070370
            40C40E01240E057AF6ABE36D334A07CF2323DEB85F80FF000C74BF841F08348F
            0368729961D2ACC446665DA669589792423B6E7666C76CE2BE14FF008280DF7C
            59D77E23F87FC09E035F12DCC6BA6C97D750693E7F96E6594A2997CBF94E3C96
            C6EE9B8F4CD049F7F6A1F1B3C39A711F6ABDB4801E9E6CA173F99AB5A47C62F0
            C6AEDB6D6FED66F5314CAD8FC8D7E30AFEC9DFB40DE40750B9F076C671BB171A
            95B091BEA0C9907EB835E7DE27F06F8D7E1C6A915B788F4BBBD22F0E5E170E30
            D8EA5244241C64743C64503B1FD0869FACD96A4A1A0901CFBD71FF00163527B3
            D28AC6F83B49AFCE3FF827C7ED3DF10E5F89D69F08FC5FAFDE6B7A5EAD04CD61
            25E4A659ED26890C85448D963194471B493821718E41FB57F6A5F167FC23BF0F
            3C41AEACFB5AC349B9B94E71F32C4C547D7205023F19BE22EBCDE29F1FF893C4
            8D26FF00ED3D5AEEE95B39F95E562BFA115FAA9FF04CDF0FB787BF678B0D5655
            D8358BEBCD418631FF002D0C20FE2B0A9FA62BF226BF713F671F0B4BE0FF00D9
            DFC23A3A2F97341A25A0947FD356895A4FFC7D9A81B3D5355F1FE95A59DB2919
            CE3935CD5E7C72F0C58CC22BAD46CA027B4B3AA9FD4D7E64FED7D17C6BF887F1
            F75AF0AF836D7C53A8699A5436B6BE559B4C2C848D12C8CC4E4441B32609273F
            2E3B5791CFFB267C7B86D8DE5C78363071928753B52FFF00A331FAD0163F6A74
            6F8ADE1CD6706DAF20954F1BA29030FCC575B67A8DADF2868240735FCF26A1A7
            F8BFE1E6BC6D2F1350D0F55B6C30292345228ECCAEA791EE0E38AFD16FF826F7
            ED2FE3AF8817BABFC35F1EEAD3EAF71A4DB25F585FCEDBA768378478E57EAE41
            64218E5BE66C93814058FBF353D7ACF4B04CEC38EBCD63C3F1174395D97CC036
            FF00B55F2EFEDEDF10AF7C37F073C4E74FBC92DE7BB8E2B289E372AC0CB2A2B6
            08E876963F857E510F17F8B01CFF00C24FABFF00E06CBFFC550091FBF57DF127
            45B44DE2553F5355B46F8B7E17D66E8D9DAEA36B2CABF7923995987D4035F8BD
            E36D7FF69AF8B9A70D4F54D07C5F3787F60F22DECB4EB95B01181C6368C4981F
            C4C58FBD78FDADDDF697791DDD8DCCF69756EFBA3962731C91B8EE08C1045016
            3FA33B5BB82EE31242D914B717505B2979A40A07BD7C7DFF0004F1F8F5E25F8A
            3F086EE3F1B6A125F6ADE1CBD6D39AF253992E61F2D5E3790F771B9949EA7602
            7249347ED65FB5BE97F06B47F2E002FB5ABEDC96162AFB7763AC8E7F851723DC
            9C01DC8047D3BAA7C41D1B4EC832AB11EF5CE9F8E5E158AE7ECB71A9D8C72671
            B1A750DF9135F8ABE35F8E3F1A7E31EB02DB55F136AB76D7B208EDF4AD34BA42
            CCC7E544863E5CF61BB737BD6B2FEC8BFB4749A6FF006BFF00C2AED41602BBF0
            F736EB2E3FEB91937E7DB6E681D8FDC0D27C67A56ACAA60901CFA1CD49A8F8B3
            4DD390BCAE30067AD7E30FEC9DA87C5EF0A7ED17E13F87B69ACF88B41F3B525F
            ED2D22492489258234696459216F948288DCE3383907BD7D8FFB7CEBBE3CD2BE
            16D9E9FE0E9B585D4F5AD560B355D2BCDFB418C2492363CBF9B076007D776280
            B1F585FF00C62D06C50CB34F04483F8A49001F99A6699F1B3C25A94A218354B2
            95CFF0C570AC7F206BF192D7F666FDA1FC528353BCF085F7CE33E66A77D14529
            FAAC8FBC7E22B91F1AFC20F88FF0EE2177E2BF0DCD676FBC28B88E58E68C31E9
            968D885CF6CE280B1FBF5A7788F4DD480304A0E7DEB49E448D77BB003D6BF0EF
            F665FDA8BE25FC20F1FE896E7C4DA86A1E19BABD86DAFF004BBA9DA68842EE15
            9E20C4F96EA0EE1B7192003915FADBF13FE28E9FE0CF095D6BFAA5E082D2C6D5
            EE6790FF000A22924FBF02806AC779A978C748D34959665247BD7317FF001A7C
            31A7385BBBFB4833D3CD99533F99AFC81F8DBFB63FC53F8A7AB5D43A2EB579E1
            DD04BB2C36B67298E7953B196553B8923AAA90BCE39EA70FC37FB2CFC75F1D58
            47E21B7F0F058AF104D1C97F7D1C72CAA464315662C33FED014058FDACD17E28
            78775A50D69770CA0FF1452061F98AEAED6F20BB40F0B672335F82BE23F82BF1
            E7E0F16F105EF86B5BD263B6F98EA7A64FBD221D99A5818F963FDE22BF5E3F62
            8BAF165FFECEFE0AD4FC69ACDF6ADAA5FE9AF7925E5ECCD2CD2A4B2B3C5B99B9
            388D900279C014058F5FF1C69F36ADE0BD7F4AB78CC92DEE97776E88064B33C4
            CA07E24D7E49FEC2DFB65782FF00653D2FC65A778C7C2DAEEAEFE21B8B296D86
            9C21C45E4ACC1C3F98EB8CF98B8C03D0D7EC357C8DF107FE0989FB3BF8FF00C6
            5A978C7FB4BC5BA03EAB3BDD4F63A45E5B25AACAE72ED1ACB039404927683B46
            78007140238B9FFE0B07F0B57FE3DBE1178AA4FF00AE9776E9FC89ACF9FF00E0
            B15E0E5CFD97E076B327A799ACC49FCA235D741FF049FF00D9AE1C799E23F881
            3FFD74D4ED47FE836A2B420FF82597ECBD17FAC3E2F9BFDFD5D07FE8310A0343
            CC2E3FE0B23A7AFF00C7AFECF57127FD74F142A7F2B4359D3FFC1647516CFD97
            F67CB68FD3CCF1433FF2B515EE107FC1317F651871E6787F5F9F1FF3D35A9467
            FEF9C56841FF0004D8FD9121C799F0F6FE6FFAE9AEDE8FFD065140687C7DFB19
            F8D758F8E7FF000504B8F8B70787C69A97F06A7AB5FDAC529992D637B5308F9C
            819064923192072D5FAC15E75F083F67AF839F01ADEF6DFE157822DB443A9153
            773F9F35C4F305CED56966777DA32485076E4938CD7A2D026145145001451450
            0145145001451450014514500145145001451450014514500145145001451450
            0145145001451450014514500145145001451450014514500145145001585AED
            FE9D244F6B72C076E6B76BF38BFE0A27F1DFE20FC32F19F82ACBC0DE23B9D2EE
            17ED97F731C6F98AE1331A46B2A1F95D7FD6F04707918233400CF8F5FF0004DD
            D1BC5DABDEF8B7E0C7882D7449AF2469A5D22ED18D9F98C724C4E80B44A4F3B7
            6B019E3680057CA7E2DFD89FF692F0879925C7C3D9752823CFEFB4DB98AE037D
            103093FF001DAF7CF867FF000520B582DE2B4F883E1EBCB4B80006B9D3F1342C
            7D4A310C83D817AF51BDFF0082847C109EC199B5EBC9642A7F74BA6CE1BA7A94
            0BFAD03D4FCCAD5B47D5B41BF974AD734BBBD3AF603B65B6BA85A2950FA32B00
            457BBFEC57F173C53F0FFE31E8FE1DB1D4277D17C4539B4BCB22E4C7BCA9D92A
            8E8AE182E48EAB907B6399FDA57E34695F1AFC696FAD689A34B6565616E6DA39
            2E0289E7CB162CC149000CF0327B9EF81EB7FF0004FCFD9FBC41E3AF8890FC51
            D474E962F0FF0087C4A2D6691085BBBC6528153D420666247460A3D700FA1A9F
            F051DF893A86B5E24F0C78085C38B5B4B46D5E78F770F2C8ED1464FBAAC7263F
            EBA1AF2DFD89FC0161E3CF8EBA77F6ADBACF69A15BC9AAB46E32AD2232A479FA
            3C8AE3FDCAF46FF82947C3CD5BC31F14B41F14BDB3FF0066EABA40B38E5C7CA2
            786572E99EDF2CB191EBF37A5793FECA3F17347F83FF0012DB57F104AD069FA8
            D9B59C970A85BC96DE8EACC064EDF948381DC1ED40743F689743D26C7C25B9ED
            D3263E0E2BF163F6BF6D39BF68FF001AFF0065222C02E6DD484E9E60B68849F8
            EFDD9F7CD7DCBF10FF006F5F869A2F83A4FECBF1443ACDEF9445BD95912ED23E
            380CD8C20CF527A0E809E2BF33F58D4F5CF1DF8AEEF57B88A5BDD5F5EBE799A3
            850B34B3CCF9DA8A324E59B000F614091F6B7FC1316DEF5078EEFBE616C64D3D
            233DBCC559CB7E8C9FA5799FFC1447C4A75AF8EF0E94B265346D1ADE065CF491
            DDE427FEF968FF002AFB83F649F80F77F03FE08DBD8EB9004D6F5276D4B53039
            F2E675004791D7622A29C646E0C475AFCCEFDA83C407C4DF1FFC71A9EFDC23D5
            5EC81F6B7020FF00DA740753DE7FE0999E196D47E257897C47E5E45869D05906
            3EB3CBBFFF006857B9FF00C14E7C4FFD9DF08EC7C3F1BE1F55D5EDE065CF58E3
            47949FC1913F3AC8FF00825C7857CBF056B3E219232AFA96B262538FBD1C3126
            0FFDF4F20FC2B97FF82AD7DBEDB51F025A9561692BEA5213D8BA8B70BFA337E6
            680EA7C7DF013411E26F8D1E0AD1D937A49AD5ACB22FAC71B891C7FDF286BF71
            6CA4874EF04331600BAE383ED5F863F06BC776DF0CFE26685E37BCB592E2DF4C
            99CCB1C58DFB1E278C95C900901F206474AFB63C43FF00050FF0043E1DFB1E93
            6FAD6A373B4ED8440225CE3F8998F03DC06FA500CF91FF006A5F108F13FED03E
            37D495F72C5A9B592F3C016EAB0FF38CD7D7DFF04D6F0E9B1F873E23F14B2112
            6A1AC7D9D4E3AC70C4983FF7D4AE3F0AFCFAD6F549F5CD66FF005BBAFF005DA8
            5D4B752739F9A472C79FA9AFD6CFD827C1474EFD9D3C391C90E24BE866D41CE3
            EF79B33B29FF00BE0A7E540DEC7C09FB6FF8FEFF00C6FF001F759B29AE1DECBC
            3AA9A65AA13C290A1A538F532330CFA2AFA57A77FC1377E13689E2DF196AFE3D
            D76D63B86D15A2B4D3D5C0212690132483FDA0A1403FEDB57917ED9DE02D63C0
            5FB43F8AA0D4ED9D20D5EE7FB5ACA523E59A29864953FECBEF43EEB5D0FEC7DF
            B4868FF04B50D4B47F13BCD6FA66A72C7711DDC5197104AA369DEAB962A46DE4
            0382BD39C803A1FB2B6DE17D12DAD56336C980B8CD70FE38F861F0EF519ECBC5
            3A9681A75DEA9A248D369B772421A5B5765C128DD464751D3A7A0AF9A75BFF00
            8281FC23B1D30CC9E36176E172B0DB5BCCEEC7D3EE803F12293F670FDA87C4BF
            B48F897C57A759F8792C3C37A2416BF67794B35DCB34AD260B907628DB1B7CA0
            123FBC6824F873F6CFF1ADD78BBE3CEB966D3B359E81B34BB54CF0BB5434871E
            A6467E7D00F4AF6BFF008265FC34D375DF146BFE3DD4AD12696C3CAD3AC99867
            CB6705E661E87688C67D19877AF04FDAEFC19AAF827F683F16D9EA96EE8BA8DD
            FF006A5ABB0C09619C6EDCBEA036F4FAA1AF4CFD88BF68AF0B7C215D5FC37E2A
            D4D74C8EFAE92F6DAEA452632FB023A3103E53855209E3AF238C85743F52BE24
            E97A5596822316F1860873C7B57E0B7889ECE4F106A6FA72AADA35E4C600BD04
            7BCEDC7E18AFD04FDA57F6E9F0ADDF83AFB42F026BE9AB6B3A840F6D1496DB8C
            56A1C60CA5F182402700679C6702BE0BF00F813C4BF12FC5DA6F827C23A73DE6
            A7AA4C2289141DA83F8A473FC28A32CC7B0068123EE4FD997C5DAA7C3BFD916E
            FC5AF931D8C5AADFDAAB746D8CE157E864523F1AF80EFEFAF354BEB8D4F51B97
            B8BABB95E79E690E5A4918966627B924935FAFBE33FD9ADB4BFD97AFFE15F85D
            0CD756DE1C7B2B538DA6E2E563DD93E85E4193E9B8D7E3ECF04D6D3496D730BC
            52C4C5248DD4AB230382083C820F6A068F62F047ED29F16BC03A0D97877C35A7
            6991D958C7E5C41F4E6627924927772492493EA6A97C46F8F7F153E29688DE1F
            F1459599B5795263F67B168DB729C8E726BEA8F829FB63FC2C97C376567E33D4
            DF45D5E08121B849A173148EA305D1D41001EB86C119C738C9EEBC49FB64FC05
            D32CDE55F170BD931F2C3670492BB1F4042ED1F891408F85FF0066BF0DEA9ACF
            C7CF015A436B3A14D72D6E598C6400B0BF9AD9FF0080A1AFAFFF00E0A3FF000B
            7C57AC783BC2DE34D12CE6BEB1F0F4B76BA8A42A5DA149844566207F02988827
            B6F1DB26BABFD9C7F698FF0085DBE37D7348F0FF008464D3F42D1AC12E3ED573
            2EEB99677942A02ABF2A2ED12719639039ED58BE3FFDBAB47F077C5FF107C37F
            15E8330D1B499A2B78351B43E6387F290CA258CF501D9802A7381F74F5A00FCE
            DD075ED63C31ABDB6BDA05FC9657F66C5E19E3C6E424107AF04104820F04122B
            DD7C31FB717C64D012387508342D6225C063716663908F63132A83FF000135EF
            DAE5F7EC4BF12627D56F5FC1B14F3FCCEFE61D326627BB0063627DCF35F257C7
            4D0FE0FE87ADDAC1F09B5B96FA37121BC41319A08B91B364846493F36796E83A
            503DCFBD7F657FDACBC07F1BF5F83C1FE21F0E2693E2384FDB2D609996786768
            F92F0B900891465B0402064827071F7A69C13EC7198C70466BF167F602F87BAF
            F8CFF689D1759D32DA5FECFF000CA4D7D7F7001DB18789E28D33D37333F4EA55
            5CF635FB4FA7C461B38A26EAAB409962BE4BFDBDFE255FF817E0E788AEF4CB87
            86F2E635D3EDDD4E0AB4CC11981EC4217607D40AFAD2BE3DFF0082897C37D67C
            63F0435BB8D12D64B8B8D2A487543120259E389BF7981DF085DBFE03408FC820
            A5885504927000EF5EF3A3FED6DF1B342B1874ED2F4ED221B6B789618A31A5B6
            11146001F37400015E29A06B171E1ED774ED7ED155A7D32EE1BC883742F1B870
            0FB640AFD15F879FB65FC12D4B4785F54D79F46BC2A0CB6B7B13828D8E4070A5
            1867A1073EC3A50533E21F89DF173E227C5A8ACE2F16D95BEDB177922FB359B4
            672C0039E4E7A0AF4FFD80FC37A9DFFED17A75EADBCD1C7A5E997B772B321036
            98FCA1FF008F4AB5F4BF8C3F6D2F813A45AB35BEBF71AB4C3916FA7DB3BB37FC
            0982A0FC5ABD07F64DF8E371F1D347F13F8807855748D274BBD8EC6C0198CB34
            A7CBDF2190E0283F326001C67A9EB40BA1F3F7FC14B7C48C6DBC1FE18136EF3A
            E2E6F645CF4F2D55149FFBFAFF0091AF08FD897C25178BFF0068FF000C5ADD40
            B2DB580B8BF9948C8F9216087F091A335D47FC141BC41FDABF1BE0D26363E5E9
            3A4C48CA7B49248EE7FF001D31D76FFF0004B9F0BFF697C55F12F899A2DCBA6E
            970D9038E8D3CDBBF95B9A07D0FBBBE3569BA0F86FC1B77A85C5B218AD2C249E
            50C382AA858E7F006BF0F6BF62FF006EEF133F87FE0AF8BE757DA1F4E6B107DE
            7610FF00ED4AFC7AB3B59EFAEE0B1B542F35C48B146A3F8998E00FCCD0247EC4
            FEC63F0EF4CF0FFECD5E1792EACD565BAD2D750738C163704CC09F7C381F80AF
            873FE0A217561FF0B5745D32D114496FA5196420738799C283FF007C37E75FA7
            FE1AD221F08FC2CB0D12DC622B1B38AD23C0C7CB1A051FA0AFC80FDB235F3AF7
            ED05E23DAE5A3D3C5BD9267B6D895987FDF6EF4023D1BFE09A9E196D6BE3FDC6
            ACC87CBD23469A40DE92492468A3FEF9327E55FB17027970A27F7540AFCD3FF8
            24EF85778F19F8B2488913DD5A69F1BE3A7948F238FC7CD4FC857E97D00C2B88
            F8A77C2DB462873C826BB7AF12FDA5FC4CDE19F04EB9AE670BA5E9B737793DBC
            B899BFA5023F15FE2BEBBFF0937C4EF15EBC1F725EEB1772C673FF002CFCD608
            3FEF902BD9FF00671FD8AF5FFDA1BC21378BACFC650E8B1477B2D9C7149A799C
            C8115097C89171CB118C7F0D7CDCCC598B312493924F7AFB2BF66EFDB07E1EFC
            15F869A5F842F62D65AF2D8CF25C35BDAAB234924AEFC12E3380547E141473DF
            16BFE09FFE36F867A0DEEB965E34D3B5916103DC49035AB5B3B222966DBF3382
            700F048FAD7CDDE14F1978ABC0DABC3AF78475EBCD2AFA060CB2DB4A5738ECC3
            A32FAAB020F715F55FC78FDBAED3C7BE1AD43C37E0CD1B504935281ED65BCBE0
            9188A37043145566258A9201246339E715F287857C2DE20F1B7886C3C29E15D2
            A7D4B55D4E6582D6DA15CB3B9FE400C924F00024900500BCCFD92FD9D7E3C4FF
            00123E04E83E36D6228EDEF2F6D5D2E95384F3A191E291947652D19603B02057
            CAFF001D7F6F4F0CE97ADDD68BE02D187882E2D9CC6F7B24DE5DA2B8E0ECC02D
            2E0F71B47A135DE7C60F016B7FB3D7EC6D79E18D26666BBD2B468ED2E2783201
            96E2655B8917B81BA69181EA062BF31463233D281247D0777FB627C7CF154CF6
            DA1DAE9B031E9169DA5B4CC07FC0CB9AF31F897E33F8A3E289ED21F896F7AB24
            21A6B58EEB4F4B5215B82C00452C0EDC679E95F7BF813F681FD9ABC19F0EADF4
            AF0DF89F46D36CA18176DB2AEC9F3B792F185DECE7B9C124E7AD7C43FB45FC4A
            D27E29FC499FC43A0999B4E82D63B3B66953617552CC5B69E402CED8CE0FA814
            0D1EB1FF0004DFF0CB6BBFB46C5A994CA687A45D5E06EC1DCA4207D4895BF235
            F59FFC142BC4E349F831AF5B23ED96F9ADEC63F7DD2AEE1FF7C07AF25FF8253F
            8637DE78EBC5F2C67E5167610BE3A6048F20FD62A5FF00829A7891D744F0F787
            4B106FB5492EC8F558632BFCE65FD281753E16F06E83278A7C5FA1F862204BEA
            FA95B58281D49965541FFA157EE66BBE2FD1BC17E0A335FDCC16767670192592
            46089146ABC924F00002BF20BF639F0D1F157ED25E08B0F2F725B5EBEA0E71C2
            FD9E27954FFDF48A3EA457D97FF0520D5B5DD0BE0F5AD85ABC896FAAEAD6F677
            45720795E5C92ED3F568968067947C58FF00828058BEAD716DF0DFC2EBA8246C
            55750D45D9227C7758970C54FA9653ED5E4571FB577ED0FE302F16890DBA8279
            4D3747F3B6FF00DF5BCD78D7835FC3D1F8BB4593C5AACDA225FC0DA88504936E
            241E60C0E7EEE7A73E9CD7E8FDEFED33FB3E7873C17059693E2DD161B5B68B6C
            36960992A31C2AC51AE57F2140F63F3B3C7FE24F1C78975EF3FE20C972755B68
            561297368B6D24719CBA828AAB8FBE48C8E86BECEFF82557868CDE22F1CF8B9D
            702D6DAD2C226F5DED23B8FC3CB8FF003AF8D7E28F8B61F1DFC41D73C596A92A
            DBEA3745E059400E22002A64027076A8EF5FA41FF04CDF0DFF00637C00D5BC49
            2C443EB3ACDCCC8F8EB1C691C407E0C927E66807B1E7FF00F052CF1315F0B68F
            A0ABE1EFF56F39867AC7146F91FF007D3A7E55F277ECA5E138FC6BFB43F81B41
            9A01345FDA6B792230CA95B7469CE7DBF775EBBFF0516F1035F7C48D0340DE48
            B1D3E5BB23D0CD26DFFDA14EFF008265F85BFB73F6859F58923263D17459E656
            C6712C92471A8FFBE1A4FCA81743F4A7E23787B49D3BC3F0AADB80C22E6BF12B
            E2CCF6B73F147C5D3D92A881F5CBE31EDE857CF7C1FC7AD7ED57ED05AEAE87E1
            EBED425FF53616924EFF00EEA2163FA0AFC2FBAB99AF2E66BBB86DD2CF2348ED
            EACC724FE668047E93FF00C13C74A97C3DFB3FEA5AF1421B5AD66EA746E998E3
            8E3880FF00BE924FCEBE25FDA6BC6D7BE3AF8D7E26BFB99D9E1D3EF1F4CB5527
            2123818A1C7B170EDF5635FA7DFB2BF8064D1BF654F05588876BCFA4ADF918E7
            372CD71CFF00DFDAFCB3FDA0FC17AB780FE32F8B341D5AD9E266D4E7BCB72C38
            92DE673246C0F7F95803EE08ED402DCFB13FE096DF06742D6BFB6FE2B6B36715
            C5E4376749D38C8B9F215635799D7D0B798AB9EB8561D09AFD1EBAF0DE87F67F
            2DEDE3518C64D7E47FEC57FB58681F04F4DBFF000578C2E26B2B1B9BC6BEB5BD
            48DA444774557470A0B01F2290403D5B38E2BE9BF13FFC1417E1269F6FF688FC
            5EFA830E441656D2BC8FEC32028FF8130A019F4CEBFF000F7E1E586BFA7F8E2E
            343D365D77488A586CB506857CF823914ABAABF5C105863DCFA9AF957F697FDB
            2BC15F0DB5197C356B6B2EBBAE2282F670481120046479B260ED247214027182
            40041373E097ED25E2EFDA2ACFC5FAE0F0DC7A7689A3CF0DB6991ABB3DCCA4C6
            ED279AD9DA4FFAB202A8C6E2096EB5F985AF6B1A878835BBFD775699A5BDD42E
            64B9B876EA64762CDFA9A0123DF758FDB77E316B971F66D0749D134F57388E38
            6D1E794FB6598827E8A2B83F881F13FE39789B439ADBC72D7F168F7CE91B0974
            84B789DC1DEAA1FCB07394CE037635F4B7EC8FF163E02FC3DF85F1C1A86B5A4E
            97E249BCD3A9C9760473CADE636C01C8F99026DC0538EBC649AF25FDAD7E36F8
            47E2649A6E87E0EBD92F2DEC6E24B8B89C46C9133EDDA817760B632F938C7230
            4D033CABE07F87BFE12BF8C7E09F0F326E8EF75EB24987FD32132990FF00DF01
            8D7EAEFED5FF000FB58F1D7C1DF107877C3AFBF50BBB03F678B763CD7521C479
            E8376DDBCF1CD7E787EC1DE1D7D77F690D0EEC43E6A6896979A8BAE3D223129F
            C1E653F502BECBFDAB3F6A4B8F825AA7866C9F401A95BEAB25C0BB8C4A5258E1
            8820DD19E99CC8383C1C1191D40267E5BDFD85F6977B3E9DA959CD69776CE629
            A09E329246E0E0AB29E411E86BD83C17FB5DFC6AF0559C1A741AC58EA96B6C8B
            1C516A366AE4201800BA1573F52C4D7D4977F18FF649F8D56AB75E2DFEC217A5
            00235AB416F7317FB3E711FF00A0B915F3E7C73F09FECCFA5E8B777BF0FB5DB7
            5D5063ECB6DA76A0D771C8C586436E2FB46327EF0E9C67A1067B57C13FF82856
            8979AF5A689F173C23069B6B7922C2FAA58C85E08B77199617CB04E79219B03B
            57E9BF85ED74EB5D1AD22D2A1861B48E258E08E050B1A46000A140E02800600E
            315FCF4F85FC33ADF8CBC45A77853C376125EEA9AB5CA5A5AC118C9791CE07D0
            7727A00093C0AFE82FE1EE852F863C13A2787669FCE7D36C20B4697FBE638D57
            77E38CD02674345145020A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AF9C7F691FD
            8A3E1D7ED1B7D6FAF788AEB55B0D66CAD7EC96F7B637206220CCE15A370C846E
            76390031CE377031F4751401F973E22FF824BF8D6DE773E18F8A36375093F22D
            EE98F1301E8591DC1FAE07D2B22D3FE0941F171E60B7DE3EF0FC3167968ADA79
            180FA10BFCEBF5768A0773E0AF855FF04B0F879E1DBD8752F889E20D43C55244
            437D9BCBFB1DA31FF691599DBE9BC03DC1AFB5FC2FE0BD03C25A6DBE93A26996
            D6569691AC505BDBC4B1C7120E8AAAA00007A0ADEA2811E79F19BE08F81BE377
            846EBC1FE36D212F2CAE087420ED96094676CB138E51C64F3E848390483F9F9E
            39FF00824EF8CAD2FA493E1FFC45B2BAB2662638B56B578A58C760648B7073EF
            B17E95FA8D45007E4EE87FF04A6F8BF7576916BDE3BF0ED9404FCD25A433DCB0
            1ECACB183F9D7D75FB3B7EC13F0C3E075E45E2268E6D7BC4518C2EA7A82AE60C
            8C1F2231F2C791DF96C123760E2BEA8A281DCCAD47478E5D3BEC7020C57E74F8
            93FE094DE21D73C41A86B73FC68DD2EA57735DCA7FE11A3C348E58FF00CBD7A9
            AFD2BA2811E29FB31FC008BE00FC39D2BC06754FED596C1E7926BEFB37D9FCF7
            9267933E5EE6DB80C17EF1FBB9A5FDA63F666F0A7ED1DE0D3E19D7A596CEE6DE
            5FB4E9FA85BA832DA4F823383C329070CA7A8EE08047B551401F9437DFF04A0F
            8BD0EA0D0D8F8FFC3B3D986C2CD2413C7215F53185600FB6FF00C6BD5BC13FF0
            4B3F0D689E1FBFFF008497C4B36B5AFDDD9CD05ADCC96BB2CEC66742AB28B70F
            994A139C338071D14F35FA114503B9F98CBFF048FD68CBB0FC69017FBDFF0008
            D1FF00E4AAFD03F84FF0F2DBE1BF82B44F07DBC9E6C5A369B6DA7249B3679822
            8D537632719DB9C64F5EB5DB51408F06FDA53E017C2FF8D3A10D27C73A58796D
            B73D9DF5BB88EEAD19872637C1E0E0655815381907031F9D7F113F60F6F0BFDA
            F50D07E265B4BA7DB2BCADF6FB231B451A8C92CE8C43600EBB47D2BF41BF6CFF
            000AFC55F14FC20D5F4BF8396B7B2F892EA6B510359DEA5A4D1C6B323C8C9233
            A0076A1180D9218E2BF3C6F7E037EDF7E3F80F8535CD0BC47359CB84985DEA36
            D144CBFF004D1FCC05C7B7CD9F4340D1E1FF00043E155EFC6AF89BA47C3AB1BF
            360752F39A4BB1079BE4A4713485B6EE5CE7685EA39615FAFF00FB2CFEC9BE15
            FD9DBC3B7967A46A37FA95DEB12473DF5CDE1405991485545551B546E6E09639
            279AF3EFD8B3F61EFF008505F68F18F8D2FADB52F16EA300B7636E09B7B18090
            CD1C65802ECC42967207DD000C64B7D8C88114228C00314036783FED1DFB257C
            3EFDA1B478AD3C476D2DB6A367B8D86A76842DC5B13D579043A1C0CAB023D307
            9AF86FC47FF04A3F8AD677AF1F867C7DA0DFDB67E47BDB79AD9F1EE10483F5AF
            D5DA280B9F95FE12FF00824F7C43BDBB43E32F88BA558DB03971A75A4B70EC3D
            0193CB0BF5C1FA1AFB73F67FFD923E187ECFFA7B45E14D29A4D42E142DDEA978
            C25BBB8039C16C00AB9FE150178CE33CD7BA5140AE41358C13406DD906DC62BE
            47FDA17FE09E1F0D7E32EAD73E2BD1E7B8F0C7886E8979EEEC635786E5FF00BF
            2C07019BD595949EE4D7D7F45007E51EA7FF0004A0F8B304EC9A4FC41D02EA20
            7E57B8B59E0623FDD50E3F5ABDE1FF00F824DFC41B9B851E25F897A659C20FCD
            F62D3E49D88F41BD900FAF3F4AFD4EA281DCF9C7F671FD8D3C15FB3C697AA43A
            0EA3A96A37DADF906FAEAF9D0EEF2B7EC08A8A022FEF1B8E49EE7815E1FF001C
            BFE09856DE3FF186B3E39F097C44BED3AFB5ABC96FEE2DAFED16E61F36462C55
            190A3220278043902BEFEA2811F9332FFC129BE362CA561F1A785DE3CFDE6172
            AD8FA7967F9D771E02FF00824C5E35DC571F11BE253BDB023CCB5D26CBCB661F
            F5DA5271FF007EEBF4BA8A0773CEFE10FC0BF87DF057C3917867C09A05BE9D66
            87CC936E5A49E4C60C9248D967638EA4F030060002BD10000605145020AA5AA6
            956FAA40D0CE80E463915768A00F85FE367FC130FE1FF8EB56BAF10F80357B8F
            08DEDD31925B786DD6E2C99CF24AC39531E4F6560A3B2D7835DFFC128FE31473
            15B2F1D78726881E1A586E23623E815BF9D7EB0D140EE7E5F785BFE092FE2B9E
            747F17FC50B682107E78B4FD399D987A0791D42FD769AFB6BE05FECD7E12F801
            E037F0478424BEB8827BA7BE9E7BE955E696774452C4AAAA8188D400076AF67A
            2815CF803E3B7FC137B5DF8C1F14B5BF88C3E29FF672EAEF114B31A09985BA47
            0A46177FDA1777099CED1C935ECBFB207EC8BFF0CCBA6EB56B71E29FEDFB9D6A
            EA29DEE3FB3FEC9E5A46842A6DF324CF2CE7391D7A57D35450173C0FF6A7FD9D
            AFFF00683F014FE08B0F137F60FDA2EE1B996EBEC3F6ADC9192DE5ECF313196D
            A739FE1E9CD7CC1F0FBFE095979E19F1AE83E28D53E2CFDB6DB46D4EDAFE5B3F
            F847BCBFB4AC52AB98F7FDA4EDDDB719DA719E86BF46E8A02E615EE87E6E90B6
            2899C0E95F017C45FF00825EF883C77E3ED7FC6727C5EFB3FF006E6A5717FE4F
            FC23A5FC859242CB1EEFB48DDB410B9C0CE3A0AFD1AA2803C1FF0064CFD9B13F
            66BF0149E0D3AFFF006DCD3EA136A135EFD8FECBBD9D5140D9BDF1858D467773
            ED5EF145140057957ED01F08EF3E307C3ED7BC1161ACFF0064CBADDA1B4FB6FD
            9BED1E4AB11BBF77B93765723EF0EB9F6AF55A2803F309BFE0927AE8240F8C99
            1EBFF08D1FFE4AA4FF008749EBDFF4593FF2DB3FFC955FA7D4503B9F9C1E1DFF
            008248E9E2E51BC4DF16352B9B7C8DC967A5C76CE47B33C9201F91AFADBE06FE
            C9BF083E025B93E0AF0E22EA12A6CB8D4EE9BCEBC987A190FDD5E07CA81578CE
            335ED34502B9C9F8FBE1FE87E3CF0F5F786B5CD3A2BCD3F51B77B5B9B771F2C9
            1B821871C8E0F51C8ED5F9D5E3CFF825078AD75A9A5F873E3DB33A648E5A2B7D
            5ADDC4B0AE7EEF9918224C7AED5FEB5FA8345007E6A7C3DFF824FCF6F7715FFC
            4BF1E35F408C09B0D2ADCC41F1D9A6725B07B8080FA1152F8AFF00E09493EB3E
            25BFD4B43F8951E8DA75CCECF6B611F87CCAB6B17F0C7BCDC82E40C6588049C9
            EF5FA4D4503B9F3F7EC9DFB3047FB36780AFFC1EFE22FEDDB8D4351975196F7E
            C5F653968E3409B3CC7E008FAEEEE7815E75FB57FEC43ABFED19AFE8DABDAF8F
            7FB060D1EDE5856DFF00B27ED5E63C8C0B3EEF3931C2A8C60F4EB5F6351408F8
            A7F659FF00827D3FECFF00F120FC43D4BE20FF00C240C34F9ACA1B5FEC6FB2F9
            4F2321F377F9F2670AACBB768FBF9CF183F43FC69F819E14F8CFE0DBFF000678
            A2CDA6B2BE403746DB6585D4E5248DB9C329008EA3B104120FA7D1401F959E21
            FF00824F7C498355913C31F10F48B9D3CB1F2DEFAD6586655EC084DEA48F5C8C
            FA0AF40F865FF04ABD1F43BA8B55F897E2A97C44E9865D3ED2036D6D9F476DC5
            E41EC367BE457E89D140EE7E64BFFC12535AB8BB91DBE32A44AEE5B09E18C2AE
            4E7007DABA57DB5F02BE0845F053E0FE8DF0BE1D47FB4FFB262951EEFECFE4F9
            EF24AF2B36CDCDB7E690F1B8FD6BD728A0573E0FFDA23FE09E3ADFC70F89775E
            3C8BE25FF644335BC36D1597F619B8F29635E7F79E7A672C59BEE8C671CF5AF4
            8FD8F3F62FFF008662BFF10EA779E31FF848EE75D5B58D5CE99F63FB32426424
            0FDEC9BB71907A6360EB9AFAA28A02E798FC70F85B79F147C0FE20F0858EA7FD
            9B36B7A7CF602F3C8F3BC812A142DB372EEE09E370AF85ADFF00E091BAC4AE56
            5F8D9E5AE7AFFC2324FF00EDDD7E9BD1405CE7BC25E13B1F0B784B4EF0B5BAFF
            00A3E9D6915A47C63E48D020E3E82BE7AFDA67F674F855F192C553C5762D0EA1
            68AC2D352B4711DCC00F3B4120865CFF000B02392460F35F52B72A47B57C8DFB
            6DF813E34F89BE1F456BF056CF509F593AAC12CC6C6F92D658ED95642C4333A6
            7E7118DA0E48278C66803E10F899FB185CF81AC352D734FF008836B75A7E9F6F
            2DD3FDAACDA27088A5B1956604E063B64F6AF3FF00D99BE035E7ED17F13E2F87
            D6BAC3E9712D9CB7F7376B6DE798E28CAAFDDDCBD59D4649E33D0F4AF55B8FD9
            BFF6F3F8A4B1F867C43A06B6D60CCA243A86A36D0DBF0786936BE64C1C1E8C7B
            E2BEF7FD8BBF63AB0FD9A343BCD535BD421D57C5DAD222DF5DC2A443044A7220
            87700C57272CC402C42F0368140EE755F013F657F08FC02F00CDE0BF0EDEDF5F
            8BCBB7BFBAB9BE643249332221C6C5015408D70BCE39E4E6BE61F8EFFF0004C3
            5F17F8A6F7C57F0B7C490E88FA8CAD3DC69B776ECF6C25639668DD3E68C1393B
            76B0C938206057E88D1408FCB8F09FFC126BC6D71769278D7E24D85B5AAB02F1
            E9966F2C8E3B80F2150BF5DADF4AED3C7DFF0004ADD2759BAD397C0FE337F0ED
            8D9D9ADBCD1CDA59BE9AE66DECCD3C92F9D1F24151B428036F1D703F44E8A077
            3E3CFD943F60D3FB3978B756F17DEF8F47886E352D3BFB3A38FF00B27EC9E421
            952463BBCE93764C69C6074AD0FDA83F61ED2FF686BEB1D624F13EA3A36A3A64
            2F05BB431A4D01566DC4B467049C81C871C0AFACE8A047E506A5FF0004A2F8BB
            14ECBA478F7C3F75103F2BDCDBCF0311FEEA8703F3AD3F0CFF00C125FE21DE5C
            A7FC255F13748B0B7CFCFF0061B196E1C8F41BCC607D79FA1AFD4CA281DCF9F7
            F678FD8AFE117ECF27FB5340B09B53F1049198E5D63516592E029FBCB18002C4
            A7D14648E18B57D04AA1405038145140828A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
            028A28A0028A28A006BC3149FEB2247FF7941A8D6CAC94E56D2107D4462A6A28
            0102AA8C2A803D852D1450014514500145145001451450014514500145145001
            4514500145145001451450014514500145145001451450014514500145145001
            4514500145145001451450014514500145145001451450014514500145145001
            4514500145145001451450014514500151BDADB49FEB2DE26FF7901A928A0089
            2D2D63E63B6897E88054A001C014514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            0514514005145140051451400514514005145140051451400514514005145140
            051451400514514005145140051451401FFFD9}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo2: TfrxMemoView
          Left = 197.000000000000000000
          Top = 5.102350000000001000
          Width = 292.047310000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          Left = 197.000000000000000000
          Top = 28.102350000000000000
          Width = 292.047310000000000000
          Height = 39.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa]')
          ParentFont = False
        end
        object frxDBDatasetIMP_OSCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 55.000000000000000000
          Top = 71.102350000000000000
          Width = 444.968770000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            
              '[frxDBDatasetIMP_OS."OSB_CLIENTE"] - [frxDBDatasetIMP_OS."CLI_RS' +
              'OCIAL_NOME"]')
          Formats = <
            item
            end
            item
            end>
        end
        object Memo6: TfrxMemoView
          Left = 71.000000000000000000
          Top = 90.102350000000000000
          Width = 428.850650000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            
              '[frxDBDatasetIMP_OS."CLI_ENDERECO"] [frxDBDatasetIMP_OS."CLI_NUM' +
              'ERO"]')
          Formats = <
            item
            end
            item
            end>
        end
        object Memo7: TfrxMemoView
          Left = 49.000000000000000000
          Top = 109.102350000000000000
          Width = 234.094620000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CLI_BAIRRO"]')
        end
        object Memo8: TfrxMemoView
          Left = 38.000000000000000000
          Top = 128.102350000000000000
          Width = 65.732530000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CLI_CEP"]')
        end
        object Line2: TfrxLineView
          Align = baWidth
          Top = 169.102350000000000000
          Width = 755.905999999999900000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo10: TfrxMemoView
          Top = 172.102350000000000000
          Width = 71.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'INMETRO:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Top = 71.102350000000000000
          Width = 55.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Top = 90.102350000000000000
          Width = 70.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Top = 109.102350000000000000
          Width = 49.133858270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 343.000000000000000000
          Top = 109.102350000000000000
          Width = 157.094620000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CID_NOME"]')
        end
        object Memo15: TfrxMemoView
          Left = 291.000000000000000000
          Top = 109.102350000000000000
          Width = 52.133858270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Top = 128.102350000000000000
          Width = 37.795268270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 146.000000000000000000
          Top = 128.102350000000000000
          Width = 102.732530000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CLI_TELEFONE"]')
        end
        object Memo18: TfrxMemoView
          Left = 108.000000000000000000
          Top = 128.102350000000000000
          Width = 37.795268270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tel.:')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 303.000000000000000000
          Top = 128.102350000000000000
          Width = 189.732283460000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CLI_EMAIL"]')
        end
        object Memo20: TfrxMemoView
          Left = 254.000000000000000000
          Top = 128.102350000000000000
          Width = 48.795268270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'E-Mail:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 45.000000000000000000
          Top = 147.102350000000000000
          Width = 182.732530000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CLI_CNPJ_CPF"]')
        end
        object Memo22: TfrxMemoView
          Top = 147.102350000000000000
          Width = 45.354330708661400000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CNPJ:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 341.000000000000000000
          Top = 147.102350000000000000
          Width = 158.732530000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CLI_IE_RG"]')
        end
        object Memo23: TfrxMemoView
          Left = 243.000000000000000000
          Top = 147.102350000000000000
          Width = 97.795268270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Insc. Estadual:')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 71.000000000000000000
          Top = 172.102350000000000000
          Width = 103.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_NR_INMETRO"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 203.000000000000000000
          Top = 172.102350000000000000
          Width = 60.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'N'#186' S'#233'rie:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 263.000000000000000000
          Top = 172.102350000000000000
          Width = 142.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_NR_SERIE"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 429.000000000000000000
          Top = 172.102350000000000000
          Width = 45.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Lacre:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 474.000000000000000000
          Top = 172.102350000000000000
          Width = 138.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_NOSSO_LACRE"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 636.000000000000000000
          Top = 172.102350000000000000
          Width = 46.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Carga:')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 683.000000000000000000
          Top = 172.102350000000000000
          Width = 72.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_CARGA"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Top = 191.102350000000000000
          Width = 56.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Modelo:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 56.000000000000000000
          Top = 191.102350000000000000
          Width = 133.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."PGRU_DESCRICAO"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 203.000000000000000000
          Top = 191.102350000000000000
          Width = 48.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Marca:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 252.000000000000000000
          Top = 191.102350000000000000
          Width = 114.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."PMAR_DESCRICAO"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 429.000000000000000000
          Top = 191.102350000000000000
          Width = 136.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Lacre Externo(Azul):')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 565.000000000000000000
          Top = 191.102350000000000000
          Width = 138.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_LACRE_AZUL"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Top = 210.102350000000000000
          Width = 54.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Defeito:')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 55.000000000000000000
          Top = 210.102350000000000000
          Width = 366.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_DESFEITOS"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 429.000000000000000000
          Top = 210.102350000000000000
          Width = 81.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Acess'#243'rios:')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 509.984230000000000000
          Top = 210.102350000000000000
          Width = 244.535433070866000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_ACESSORIOS"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Align = baWidth
          Top = 229.102350000000000000
          Width = 755.905999999999900000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '*** Servi'#231'os Efetuados ***')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetIMP_OSOSB_DESCRICAO_SERVICOS: TfrxMemoView
          Align = baWidth
          Top = 253.102350000000000000
          Width = 755.905999999999900000
          Height = 56.692950000000000000
          DataField = 'OSB_DESCRICAO_SERVICOS'
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_DESCRICAO_SERVICOS"]')
          ParentFont = False
          WordBreak = True
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 43.606060000000000000
        Top = 389.291590000000000000
        Width = 755.905999999999900000
        object Memo42: TfrxMemoView
          Align = baWidth
          Top = 0.299010000000009800
          Width = 755.905999999999900000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '*** Rela'#231#227'o das Mercadorias ***')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Top = 24.708410000000010000
          Width = 511.748031500000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Descri'#231#227'o das Pe'#231'as')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 512.000000000000000000
          Top = 24.708410000000010000
          Width = 75.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Unit'#225'rio')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 587.000000000000000000
          Top = 24.708410000000010000
          Width = 67.275590550000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 653.858690000000000000
          Top = 24.708410000000010000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstIMP_OS: TfrxDBDataset
    UserName = 'frxDBDatasetIMP_OS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OSB_EMPRESA=OSB_EMPRESA'
      'OSB_STATUS=OSB_STATUS'
      'OSB_DT_EMISSAO=OSB_DT_EMISSAO'
      'OSB_DT_FECHAMENTO=OSB_DT_FECHAMENTO'
      'OSB_DT_FATURAMENTO=OSB_DT_FATURAMENTO'
      'OSB_FORMA_PAGTO=OSB_FORMA_PAGTO'
      'OSB_TECNICO=OSB_TECNICO'
      'OSB_GRUPO_PRODUTO=OSB_GRUPO_PRODUTO'
      'OSB_MARCA_PRODUTO=OSB_MARCA_PRODUTO'
      'OSB_CARGA=OSB_CARGA'
      'OSB_NR_INMETRO=OSB_NR_INMETRO'
      'OSB_NR_SERIE=OSB_NR_SERIE'
      'OSB_NOSSO_LACRE=OSB_NOSSO_LACRE'
      'OSB_LACRE_AZUL=OSB_LACRE_AZUL'
      'OSB_CLIENTE=OSB_CLIENTE'
      'OSB_VALOR_SERVICO=OSB_VALOR_SERVICO'
      'OSB_VALOR_PECAS=OSB_VALOR_PECAS'
      'OSB_VALOR_DESCONTO=OSB_VALOR_DESCONTO'
      'OSB_DESCONTO=OSB_DESCONTO'
      'OSB_VALOR_TOTAL=OSB_VALOR_TOTAL'
      'OSB_DESCRICAO_SERVICOS=OSB_DESCRICAO_SERVICOS'
      'OSB_OBSERVACAO=OSB_OBSERVACAO'
      'OSB_ACESSORIOS=OSB_ACESSORIOS'
      'OSB_DESFEITOS=OSB_DESFEITOS'
      'TEC_NOME=TEC_NOME'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'OSB_ID=OSB_ID'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CID_NOME=CID_NOME'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_TIPO_PESSOA=CLI_TIPO_PESSOA'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_EMAIL=CLI_EMAIL'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO')
    DataSet = fdqryIMP_OS
    BCDToCurrency = False
    Left = 555
    Top = 186
  end
  object fdqryIMP_OS_PECAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOSBalanca
    SQL.Strings = (
      'select '
      '    tb_os_balanca_peca.osp_empresa,'
      '    tb_os_balanca_peca.osp_os_balanca,'
      '    tb_os_balanca_peca.osp_sequencia,'
      '    tb_os_balanca_peca.osp_produto,'
      '    tb_os_balanca_peca.osp_valor_unitario,'
      '    tb_os_balanca_peca.osp_quantidade,'
      '    tb_os_balanca_peca.osp_valor_total,'
      '    tb_produto.prd_descricao'
      'from tb_os_balanca_peca'
      
        '   left outer join tb_produto on (tb_os_balanca_peca.osp_empresa' +
        ' = tb_produto.prd_empresa) and (tb_os_balanca_peca.osp_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_os_balanca_peca.osp_empresa = :osp_empresa)'
      '   and '
      '      (tb_os_balanca_peca.osp_os_balanca = :osp_os_balanca)'
      '   )'
      'order by tb_os_balanca_peca.osp_sequencia')
    Left = 555
    Top = 139
    ParamData = <
      item
        Name = 'OSP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OSP_OS_BALANCA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_OS_PECASOSP_EMPRESA: TIntegerField
      FieldName = 'OSP_EMPRESA'
      Origin = 'OSP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_OS_PECASOSP_OS_BALANCA: TIntegerField
      FieldName = 'OSP_OS_BALANCA'
      Origin = 'OSP_OS_BALANCA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_OS_PECASOSP_SEQUENCIA: TIntegerField
      FieldName = 'OSP_SEQUENCIA'
      Origin = 'OSP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_OS_PECASOSP_PRODUTO: TIntegerField
      FieldName = 'OSP_PRODUTO'
      Origin = 'OSP_PRODUTO'
    end
    object fdqryIMP_OS_PECASOSP_VALOR_UNITARIO: TBCDField
      FieldName = 'OSP_VALOR_UNITARIO'
      Origin = 'OSP_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMP_OS_PECASOSP_QUANTIDADE: TFMTBCDField
      FieldName = 'OSP_QUANTIDADE'
      Origin = 'OSP_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMP_OS_PECASOSP_VALOR_TOTAL: TBCDField
      FieldName = 'OSP_VALOR_TOTAL'
      Origin = 'OSP_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_OS_PECASPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxdbdtstIMP_OS_PECAS: TfrxDBDataset
    UserName = 'frxDBDatasetIMP_OS_PECAS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OSP_EMPRESA=OSP_EMPRESA'
      'OSP_OS_BALANCA=OSP_OS_BALANCA'
      'OSP_SEQUENCIA=OSP_SEQUENCIA'
      'OSP_PRODUTO=OSP_PRODUTO'
      'OSP_VALOR_UNITARIO=OSP_VALOR_UNITARIO'
      'OSP_QUANTIDADE=OSP_QUANTIDADE'
      'OSP_VALOR_TOTAL=OSP_VALOR_TOTAL'
      'PRD_DESCRICAO=PRD_DESCRICAO')
    DataSet = fdqryIMP_OS_PECAS
    BCDToCurrency = False
    Left = 555
    Top = 234
  end
  object frxHelpFogoes: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45294.439237604170000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '//  if Frac(<Line> / 2) = 0.5 then'
      '//   mmoLinha.Color := $00EBEBEB'
      '//  else'
      '//   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 555
    Top = 346
    Datasets = <
      item
        DataSet = frxdbdtstIMP_OS
        DataSetName = 'frxDBDatasetIMP_OS'
      end
      item
        DataSet = frxdbdtstIMP_OS_PECAS
        DataSetName = 'frxDBDatasetIMP_OS_PECAS'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vEndEmpresa'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelOSBalancaHelp: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 146.661410000000000000
        Top = 393.071120000000000000
        Width = 755.905999999999900000
        object Memo44: TfrxMemoView
          Left = 1.000000000000000000
          Top = 9.282807950000006000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'PE'#199'AS:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 190.000000000000000000
          Top = 9.282807950000006000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'DESCONTO:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          Left = 379.000000000000000000
          Top = 9.282807950000006000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'SERVI'#199'O:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 568.000000000000000000
          Top = 9.282807950000006000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 1.000000000000000000
          Top = 35.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_VALOR_PECAS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 190.000000000000000000
          Top = 35.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_VALOR_DESCONTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 379.000000000000000000
          Top = 35.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_VALOR_SERVICO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 568.000000000000000000
          Top = 35.282807950000010000
          Width = 188.976377950000000000
          Height = 26.456710000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 491.882190000000000000
          Top = 100.841867950000000000
          Width = 279.685220000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '_____________________________________'
            '                   Assinatura do cliente')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Align = baLeft
          Top = 68.282807950000010000
          Width = 461.102660000000000000
          Height = 56.692950000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            
              '3 meses de garantia. Ap'#243's 90 dias, aparelho n'#227'o procurado ser'#225' v' +
              'endido para pagamento de eventuais '
            'despesas. O aparelho n'#227'o ser'#225' entregue sem a Ordem de Servi'#231'o.')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.897650000000000000
        Top = 309.921460000000000000
        Width = 755.905999999999900000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstIMP_OS_PECAS
        DataSetName = 'frxDBDatasetIMP_OS_PECAS'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.905999999999900000
          Height = 22.897650000000000000
          AllowExpressions = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object frxDBDatasetIMP_OS_PECASPRD_DESCRICAO: TfrxMemoView
          Top = 2.015460000000019000
          Width = 496.629911500000000000
          Height = 18.897650000000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."PRD_DESCRICAO"]')
        end
        object frxDBDatasetIMP_OS_PECASOSP_QUANTIDADE: TfrxMemoView
          Left = 512.000000000000000000
          Top = 2.015460000000019000
          Width = 75.181200000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."OSP_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object frxDBDatasetIMP_OS_PECASOSP_QUANTIDADE1: TfrxMemoView
          Left = 614.708720000000000000
          Top = 2.015460000000019000
          Width = 48.377940550000000000
          Height = 18.897650000000000000
          DataField = 'OSP_QUANTIDADE'
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."OSP_QUANTIDADE"]')
          ParentFont = False
        end
        object frxDBDatasetIMP_OS_PECASOSP_VALOR_TOTAL: TfrxMemoView
          Left = 665.858690000000000000
          Top = 2.015460000000019000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataField = 'OSP_VALOR_TOTAL'
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS_PECAS."OSP_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 230.559060000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo1: TfrxMemoView
          Top = 24.102350000000000000
          Width = 145.488250000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'N'#186': [frxDBDatasetIMP_OS."OSB_ID"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Align = baWidth
          Top = 59.102350000000000000
          Width = 502.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object frxDBDatasetIMP_OSOSB_DT_EMISSAO: TfrxMemoView
          Left = 226.787570000000000000
          Top = 24.102350000000000000
          Width = 266.315090000000000000
          Height = 22.677180000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'EMISS'#195'O: [frxDBDatasetIMP_OS."OSB_DT_EMISSAO"]')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Left = 502.000000000000000000
          Top = 1.102350000000001000
          Width = 253.000000000000000000
          Height = 131.645640000000000000
          Frame.Typ = [ftLeft]
          KeepAspectRatio = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000465
            000002870802000000A7D462BA0000000467414D410000B18F0BFC6105000000
            097048597300000EC300000EC301C76FA8640000FFB249444154785EECDD055C
            1BE7FF07F050ACB83B8516B702851A75A542A1EEEE6EABACB276DDAA7869B7CE
            DDDD3A77FF4DFEB3765BDD707797FE9F4BBEB02404CA5D1248C2E7FDBA5F7F2C
            77F79C24B9DCE7EEB9E711DD0600000000000045909700000000000014435E02
            0000000000500C790900000000004031E425000000000000C590970000000000
            0014435E020000000000500C790900000000004031E425000000000000C59097
            00000000000014435E020000000000500C790900000000004031E42500000000
            0000C5909700000000000014435E020000000000500C790900000000004031E4
            25000000000000C5909700000000000014435E020000000000500C7909000000
            00004031E425000000000000C5909700000000000014435E020000000000500C
            790900000000004031E425000000000000C5909700000000000014435E020000
            000000500C790900000000004031E425000000000000C5909700000000000014
            435E020000000000500C790900000000004031E425000000000000C590970000
            0000000014435E020000000000500C790900000000004031E425000000000000
            C5909700000000000014435E020000000000500C790900000000004031E42500
            0000000000C5909700000000000014435E020000000000500C79090000000000
            4031E425000000000000C5909700000000000014435E020000000000500C7909
            00000000004031E425000000000000C5909700000000000014435E0200000000
            00500C790900000000004031E425000000000000C5909700000000000014435E
            020000000000500C790900000000004031E425000000000000C5909700000000
            000014435E020000000000500C790900000000004031E425000000000000C590
            9700000000000014435E020000000000500C790900000000004031E425000000
            000000C5909700000000000014435E020000000000500C790900000000004031
            E425000000000000C5909700000000000014435E020000000000500C79090000
            0000004031E425000000000000C5909700000000000014435E02000000000050
            0C790900000000004031E425000000000000C5909700000000000014435E0200
            00000000500C790900000000004031E425000000000000C59097000000000000
            14435E020000000000500C790900000000004031E425000000000000C5909700
            000000000014435E020000000000500C790900000000004031E4250000000000
            00C5909700000000000014435E020000000000500C790900000000004031E425
            000000000000C5909700000000000014435E020000000000500C790900000000
            004031E425000000000000C5909700000000000014435E020000000000500C79
            0900000000004031E425000000000000C5909700000000000014435E02000000
            0000500C790900000000004031E425000000000000C590970000000000001443
            5E020000000000500C790900000000004031E425000000000000C59097000000
            00000014435E020000000000500C790900000000004031E425000000000000C5
            909700000000B4D88E5DBB9F78F1D5B59BB78F8F89F50F0C3135B3F0F4F21E36
            6ACC82E5ABE34F3E9099576063634393AACEA2D5EB76DD77ECE0BDF7D17F03E8
            2EE42500000000ADF4D8B32F9A59588ADAA66F60606068C8FE18347CD4B7FFF7
            27CDA6B4BF2F5D31323666C54E9A3E6BFAF4E9F42A808E425E02000000D032CB
            D66C707177EF6962228E451D22094E3E7E7E976FDCA452840A0AEB272993E9D5
            C7DBC8C8884600E822E42500000000AD51525ADE7FF0500A2B82D8D8D806F50D
            4F4E7B904AE469E9DA0D5490942309C9341A40E7202F010000006887FFFDFABB
            978F2F6514E5383ABB440C1C3C7BFEC2C6A6262ABD03C64C9844F3CB3232323E
            9A98421301E816E425000000002D70FAB1275415965A985B5A0D1D3D2662C0A0
            8AAA6A5A4CDBE62E5966287E6CA92DCB56ACCE2F2CA6A9017405F21200000080
            466B6ABA9D78EA4167B75E944B54CDC0C060E2D4E9ECDF871F7F9216298BA529
            2B6B1B16AE6886B64D9F3DF756762ECD06A01390970000000034DAAB6FBDEBD1
            C78B12893A0D1E3E92FDEBE8E8585852DAD0D05057575F545ABE79DB5D0B96AF
            964CD0112EBD3C3C3C3D69D501B41FF21200000080E6BA762B232C2292B248A7
            D0EBD163FCE4295B77EDD9B0EDAE09B1537BF4E841233A6C44F4645A7B00ED87
            BC04000000A0A1F28B4BC64E9C4C29447B2C5FB791360040FB212F0100000068
            A2F2CAAAD51BB75004D11E7DFC026803007402F21200000080C6696C6C5CB46C
            054510ED616661F1C8934FD33600E804E425000000008D73E566A68F7F00A510
            ED111ADE8F36004057202F01000000689C052BD65104D11EFD060E6A6C6CA40D
            00D015C84B000000009AE57C7AA161CF9E9442B484938BCBFB9F7D491B00A043
            909700000000344B4979E5E499F32888748CA78FDFC69D773FF6EC0BF79D489A
            B774A58BBBBA3AB75548DFC060F9BA0DF50D0DB401003A04790900000040E36C
            DEB2D5D8D8584F4F8F1249DBDC3D7B7B78F6090D0DABAAA96589A5A6B6AEB2BA
            86FD271BB5FFFEA3DEFE8192C9D46AD8A8D175F5084BA09B9097000000003451
            7DD3ED61A3C7999A5B502851A46F78C48E3DFB1A9B9A681E59172E5D8A9E3081
            4D16DA7F4047A2973081C121084BA0C390970000000034547D43E392556B5C7B
            29AE5C67646CBCF7C0219AB45D6BD6AE333131E9E5D1DBDEC985665605330B8B
            BEFD22060E1C488B01D045C84B000000009AABA9A9E948425250DF50CA28521E
            79E6795EEDD1D5D6D5470E18E81B103868F8482A42096C9516AF58C5568F4A07
            D051C84B000000009AEED36FBE1D3A6A342515B1755B77D4D6D5D1689E1E7DF2
            69FFC09049336659DBD851717C985958CC5FBEF2BD8F3EA5E200741AF2120000
            008016C8CE2FA0BC221239BBF5AAACAEA111421597958F8D9EA8A7A7173160A0
            99852515DD2E7B0727F6EFCC790BA808806E007909000000406B78FAF8397978
            3EFAEC8B0DAA6BBCBBA8B47CE5DA8D2C38F905F7F5F10F32313595A4A31E3D7A
            181A19995958F4F1F10DE81BEAE0E8947CEA419A07A0DB405E02000000D026E7
            6EE5D15F6A909557F0EF959B8B57AC9E10133B63D6DC7397AE5EB876B3A8B48C
            4603743FC84B0000000000008A212F0100000000002886BC040000000000A018
            F21200000000008062C84B0000000000008A212F0100000000002886BC040000
            000000A018F21200000000008062C84B0000000000008A212F01008086AA6F68
            C82D2CBE9E9577352BFF6A76E1F5BC12CFDE5E0ECECE26262622B19E3D7BDA3B
            38F6F2E81D12DAEF6A4ED1D5AC82EB59F93985250D8D8D540474A2A2D2F25B39
            05D732F342C3FA393A3A595B5BB33748F24EB5D0D3D3636F9F8B9B9B8F7F007B
            B3AE65E664E517D5D4D55111A0065535B56C27DFC8CABD9A957B3D3B8FED7927
            67673333737A4B4422030303730B0B4727E7C0E0E0EB59055733F36E64E5E517
            953435355111004A98376F1EFBE05DCBCEBB9A9D676363D3D3C4445F5F9F3E7C
            62EC1368626A6A6D6DC38EE1F925A5349B26415E0200008DC04ECEB2F38B468F
            1D6F6A6ACA7E41878C1C35727C7470783F271757734B4B0303C31E3D7A487E5C
            5B63A3D80456B6F66E9EBDFD43C2C6C7C485F48B60AFB3A2A6CD9C5950AC893F
            C0DAAEAABA262327BF978707DBCF1103068D993C257C40542F2F6F330B8B76DE
            29693DF4F5AD6C6C7C0202078F1CC3DE6BF68AA5A5E5E0A1C3D8C7809601FCD5
            3734B0743464F848C9BB3071DAF4C1C347F90587BA7A789A5A58C89DA7CA6169
            567CE66AEEE4EC1218123676528CBD83037BDDCDBDD7ADBCC2E2B2725A06C09D
            149594FAF9FB4B3E84468CB131FBBEEBE9DDE1C8C0A6313533EFE3E3CB3E876C
            DE19336651715D4DA9BCF4DCAB6FB03DE0ECEC1C1018CC86BCF29AD643485818
            FB9AB1814DC6BE750B97AD2C2EAFA2F9354F4575EDCC39F37AF7F1629B935FC6
            D6BF5A32E497D190D7FCAFF88F1A3699B78FDFEAF59B1A557D0DA6A1B1313EE5
            24FBE560F24B2BF2D93AB0FDD9BC1A9A36703BA4BC26971B6AD9C0FE16AF7055
            4145555671797145356D95724A2BAB66CC99EFEAE6E6E5E52D7977E456A36590
            BC41DCEEAAACCB282C2BA9A8A422344F454DEDD65D77DBD8DAB26F877BAF5E05
            6C9DB9BD57D3BC2D55B439E2779F36AA8C8DE52610FF5D9D575A2519728A2BC4
            43794E51797661697641496E61497E5169516979554D2D2E13F2C2F656616945
            5669755E657D6E59759F3E5EEEBD3CBC7D7CD90E2F60C704EE1D9119C46F56E7
            0D79E555E2E572C758F177AD920DECC5CC22760CABA76DD01E3985A56EEEEEE6
            E6E673162D0B8F1868616149BF9C2A6263631B31286AE6FC05ECEFE0BEA1A7CF
            3C420B06FECA2A2A070D8EB2B2B25AB06CC5F0D163593A65E7D892FDAC2A3D4D
            CCFC82FBCE5BB28CFDFC050404149594D1B2A16D2B57AECCC82BB2B5B5F3E8D3
            67D6C225017D434DC4171D54464FCFC9D56DC8C83193E2A6B1FF629F81E49369
            B46C2DD7D0D0985550525051DB7C74A543ABF894A60B0EEFFC06F6135051C37E
            950AD8F19F9D6E55AAE6744B19A7CF3C34714A9C7F50909595350B3F928F8F60
            A6A66692CB67D3A7CFA0057411A5F2D2B6FBE225DBC36199518CFDD13218181A
            F6E821B3B302C3237EB97083E6D73CE905A5211103B91595DA8AD683CC968A44
            03868D2AAF52F167949DE0AEDCB243B226FA06067A7A7A8646C6923F64F568F7
            5F86FDA1DAA1A5CC963FD89BACCF06B67A92417C0981C356DFC9ADD788B1E369
            AB9473F15676E4D091AC4C6E115224CB92FC2179A5654DD8C46C967F6E655111
            9AE76A76FEE8D819DC1BDD8C6D03FBE248368AE1F6ABA1211BD81F0C6D21B7CB
            39EC754363767661CE0616B92483B37BAFDEDE7EA191EC83392E7A4ADCCC058B
            D76CBB6BFFD1F8C349299245787878169494159795D7D56BDFB975E7686C6A7A
            EDC3CFDD3CBDD887C9D4C2927DB2B8B7464CB20FBB906435245FBA96EF1AC346
            7978FBF58BE84FDBA0F1962C593663F6BC355BB78744441AF754E9B95DDBD837
            65F818EE3E86BDBD3DFB16D0AAC09D5455D78487F7B3B3B38B9D35C7CAC656B2
            333B819985053B88F5EED387FD5D548A9B1BF2D24E9D5AB97A2DDB393EFE01FD
            060F610704F16E533B6B3BBBC12346737F585B17966AF7F7889D6E0D1F3B51B2
            5D5A8D9D17FC9D59405BD515064745191B1B5BDBAAE5F860696D13DEAFBFB3B3
            0B2DACD3299597E6AC5C47DBC1C799279FA3F9354F4E69952402F1A5F2DFDDAA
            9ABA190B164B0AD7765E3E7EB455CAB99C9EE3E8E242857698B39BFBA58C1C2A
            42F35C4ECF76F3F0A475ED2C2C68858485CF98BFE8E0D1E3DFFFF6C7B184C443
            F71F3E70E000AD1388F3D2FD09142FB58BADAD2D6D83A6DABB6F3F5BCF31E327
            0C8A1A2659E72E6160683879C66CFFA020F67759A5E6D67AE85A7575F50F3DF6
            78FCC95333162C1470F855AD91E3272C59B1D2C5C58585375ABF6E2C664A2CDB
            2713A7C48546F497EC9F2ED1A3478F09D3669A5B70B4F47DA9AEA90D0AEB47DB
            A3E54C4C4C68AB3A514363A3A5A5254B4A56D66ABF926260683465FA0C77F75E
            B4EC4EA45C5E5AC15DD5E0EBD1A79FA7F935CFF051A30D0C0C69453B8C1D2F4A
            555DE3ABAAA676EEE2E5B4002DE7E5E34B5BA59C2BE939CEAEAE546887B1DFF8
            8BE9D95484E6B99699E3D19BBB74DAB5E6AC5815133795FDB161E3465AB3EE8D
            E5A5C3F189929DA35D1C1C1C681B344C6363635454D4A9871F1D3D993BCFD328
            D3E62E487DE0C1993367D2BAC2EDDB9959D9673FFC78EDE6ADEC078E769366B0
            B4B659B074F90B2FBFB660C1025AD7EEA4A6AEAE6F68E8899434FFE010DA239A
            819DC84E9F3DEFADF7DECFC8D2DC1F5C85D8E996977F006D8696333535A5ADEA
            2C2C29B1B46C20AECED3690C0D0DD76CD8F4D0C30FD34A740AA5F2D2CC252B68
            DDF9487EB053B79097DE42CF5C55FE3031FB024F9FC3D5B6D7014E2ABA7F7AF1
            66969DBD2315DA619636361734B83EDE958C6C4DC84B2DC64E8EF9EDFC3F05C5
            25ECEC9656B15B627929F9F419DA29DA86B64163D4D6D7F7EEDD3BF5A1477D02
            82691535D2C809935F79F3AD112346A8FC7954EDB26AF5EACFBFFA7AEE8285B4
            5F34D58061C3D9BFBB77EFA6F5D675B575F543870DDB7BFF11236363C91ED04C
            51C347DC77F848545414ADB7C613DF5F0AA7B5D7722C48D056A9DF800103F6EC
            DD6764D4659FC6E0BEE1A3C78CA1B5513FA57E59A7CF5F446BCDC733AFBE49F3
            6B9E2143870BBB96A6FAFA78D535D1311A77155618FFC060DA2AE55C49CF1670
            7F89CD725993EF2F65E5F6F6F5A575D5187DC323BEFBE5D761C386D15A763F4D
            4D4DF7C727D1EED02A1A551F8FA5EE214387DE73F87817FEA6F2153A60D0B3AF
            BD397FFE7CDA86EE242585AB833A710AF740BFB6889D3DD7DCDC3C313191B641
            17B1EFD1C2458B36DDBD8FB6591B840F1AFCF8D3CF0607ABE6D75FADAA6A6A7C
            030269BDB59C8181016D959A9999990587777DC8343236669B3C7BF66C5A2D75
            522A2FC5CD9E4FABCCC74BEF7D44F36B1EFF2021973FF5F4F4CA2A545CFD9DE5
            A5B8597368015AAEB7B70F6D95722EDDCA16707FC9C6C1F15F8D6EEF21CF57C3
            AA55B4F00F0E292DAFA015ED661A9B9A921E7884768456D1D7D7A76DD000CFBF
            FA4627D7D35095812346B17F6933BA075F5FDFF5DB7749365FEBACDFBE7BDCB8
            71B4253AE7584A9AA4C919ADE3E5E74FDBA0C1AA6A6A0343C3688DB59C919111
            6D959A69D425B0F193A7D06AA99352BF0731D366D1CAF2F1C6475FD0FC9AA7FF
            C0C102EE2FB1BC545CA6E2D34A5DCA4BFE8121B455CAE1DA7B70E6FDC0319B45
            939F5FBA9A9D1FD057A36B023CF3EA9BA74E9DA2D5ED36585E8A4FD3CAFA784E
            CECEB40D5D6AE0C081A3264DA175D25AF397AD0A0A0AA24DD2690F3FF1B4A441
            51AD763CF5346D8FAE88898DD381A60876ECD3E8C684585E0A08EA4BEBAAE53A
            212F9D79E4515A9826891A3E9AD64F6D94CB4BD385E4A557CE7E4CF36B9E9CD2
            4A017989CDA2FABC54533B4D379E5FD2D3BB9A53425BA59CCB5C7D3C772AB6C3
            D82C1A9D97B272BD35BE26C0C419333BE77EB7E610E7A50768FBB58A26B4F730
            7BD1525A1B9D703C2985364C17050606468D1C439BAAFDA6CC9E7FFAB42EA4A6
            AFBFFD56F280966EE8A1AFFFC32FFF47DBA661D8E9967700D74EA60E50F7F34B
            9A199624C22207D05AAA07F2928CDC120DCA4BD3E76AFAE3B61DE41B10485BA5
            1C969704DC5FD2F4BC9499D3DBD79FD655838544446A6CC36BEAC0F2D2D1A454
            DA78ADD2B5CF2F4D9B3E33385C475AE69516377BCEA14387682375C8DDF71CA2
            2DD4217EC1A17EFE5A500DAC1D4B56ACD29916DB5AE8E9E9CD5BBE92B65093B0
            D32D1F7F1D797EC9D8D898B64A0D4E9E7E9016A3A90242C2685DD5A00BF2D2CB
            1AFCFC52784424FB52D38A76983AEAE355D7D4CE9CAF23FD2FF5F6F2A6AD528E
            B0FB4B9A5E1F2F23DBB5D3FB5F12ECD36FBEA3F5D675DA9B972C2DAD681B3ADD
            E4A9D3F53BABBBCCCE17D037CCD757355DC96982949494293367D3B6E9A2A123
            D55E3F474DC2070C1270DD565B787AFB74DA33361D545553E3E9E54DEBA7E58C
            7BF6A4AD52B54F3FFF5CD22BBA86B357DB855DA5F2D2D439F36805F978E95DCD
            CD4B21A1A1B4967CA8E5F9A59ADA598B96D102B45C2FCFDEB455CA11767F89CB
            4BB734372F5D49CFD2A2BC3474CCB8279ED5DCFEA65588AB8F77F2346DB65631
            3333A36DE844AFBEFEC684B8693D74372CB5889D3987B6599B0D1A1CD5B75F24
            6D92EE1A3C626442722A6DB33678E7FD0F078D184D6BAFD356AE5947DBAC01AA
            AA6B7A6952AF1ECAB89AAB9AC71FE47878781818F2EE9BB4AB989B5BD07AAB94
            527929768E90F6F15E7EEF139A5FF368545ED299FB4B1A909734B87DBC0CEDA8
            8FD7C2D1D975FB8E5DB4F6BA8BE5A5A4071EA66DD62A3DD5767DB12DCB57AEEE
            3770302D5ED719F7EC3967C9B277DE7987365E0B8D9F14A3E11DF8A8907FDFD0
            AD77EDA42DD76CAB366E0AD0955E80EEC8C8C868FED215B4E55D8DCB4B9EBD69
            CDB49C3AEEDD393AF26E97B86BB173F2818306D1DAAB8E52796986A0FE975E39
            ABE1794923EAE3E9D2F34BC84BEDB89699AB5D798999386DE64F9AFAE4AEAAB0
            BC94F2A056E6A54EBEBF3474F84817770F5A76B7313E26F6CC439ADBF17A3BF6
            DC7FD4CAC69636A37BE8EDEB37256E3A6DBFA61A3371928D8303AD71B7316ADC
            8403070FD22EE83A553535EEBA929754DEDE436D5D9DBD8396E525C6D0C8E8C0
            0115B7CAD80579E9C5B7DEA7F9354F6E4925F292CA79F9F8D2562947279F5FD2
            C6BCC46CDBABD1EDC32A4F7BEF2F75E6F34B7DC3C2CC2D2D69C1DDCCB0D1E3B6
            6DDF413B424BECD87780D6BE9BB1B3778C888CA4BDA0619A9A6E0F181C65D86D
            EEF8C9098F18B078F162DA175D84E5259DA98FA7F2BCB469EB5D54B4B6717171
            A36D50912EC84B4FBFFA16CDAF7934AA7DBCB8597369015A4E75FD2FE9627B0F
            DA999798079F789AB64117B1BC74423B9F5FEAB4F6F1ECECED8D7BF6A4A5AA9F
            818181A99999BD83939B476FDFC0A0E0F07EFD060E62835F70B0BBA7A78BBB3B
            1B65626ADE990FCA470C1E326DFA4CDA1D9AEDDF7FFFDDB47B2FAD77A7606F04
            FB78985B59B1ACE2E2DECBCBCF2F28AC5F4878847F48885F40A08797377BD1C9
            D9A5D33E42C6C63D77EDEBFA5B19729E7DEE797D7DFD4E0B4B7A3D7A70DF2353
            731B3B3B7B2727B75E1EDE7E7EDC3B1214C40283B3AB1B7BDDD4D4944DA3D789
            4FF6FB04040E193294F6485760A75B3AD3DE836AF3D26F7FFC69A1862B62ECD3
            C53EF6EC6366646C6C6464C4D6594D1FB9751BB7D096A8825279699AA0BCF4C2
            5B67697ECD935B2AE4FE12FB612829475E6A536F6F1FDA2AE55CBEA58BCF2F65
            E668EF95AD2B37336833748EF6DE5FEA84FA78CECECE2626A6B43CB561C7D53E
            3EBE2626266E6EEEA3C78DBF9E9577333B3F3BBFA8B4BCB2A1A1815645ACA2AA
            BAB0A43433AFE06656CE8C3973860C1FC17EE3B9197B79A83B3EF907878E1E3B
            96D643537DF2E9672B366EA635569B1EFAFABD7DFDACEDEC2DADACC3FB0F1A37
            71F23FD76E5DBE99792B3BB7A0B8B4A9A989D646ACBAB6B6A4AC3C3D276FF9EA
            B57DFB45B0132656827B1F2F4323B52787B36735E50C242B272F6EB6DA7BA567
            91D53F28987D1DBCFDFC4771DFA3DC5BD979390545C5A565B57575B42A621555
            5505C525EC4DB99E95133D3926AC5F043B985859595BD9D8AA3B3E39BBF6EAC2
            8EA1D9E9163B4BA155D172AACD4B3E7EAA6FD4DED1C9F966664E7965A5F431A1
            A2B2EA4656F6C51BB77AF7F162076D157EDE962D5B2677F011AC0BEE2FBDA0C1
            F5F1F24A2B04E4250343C3D2CA2A2A4245AAAA595E12D2FC20C3D6C7D6D1D1D6
            D1C9C6D6DECCC2C2D8C444DD8389A9A9E45FC9C0166A696D6D6D67C7FEF5090A
            9E183795B64A39BA9A973C04E5A59E2626EC5F4323A39EE20BB40A8F2FD6B6B6
            ECED505FB3367DC323EAEAEB694B748B9279C99E450A5777F6F93735336383F8
            0F0B36B47C655AFE96BCCE7FE08A657FB092D9D7DCC1D9593244440D9F12378D
            B6413D1A1A9BECECEC683BD5C0C0C0C0C9D939B86FD891E309B448A1588E5AB7
            698BB38B2B2B967D1124E5AB9C471FAF790B16D02235CF2FBFFEBA64F53A5A57
            35901C5EEC1C1D97ADDBA0E4D1809D336DDD75B79B877A9F24D9B4734F56760E
            2DB2EB5CBA727542EC345A2755633F07925F84F19362F28B4B6991429594574C
            9F33C7587C134C926CD5811DC6060C1C488BEC5C5C5EF2129E975AF676576959
            0176F0747573A7AD52DAC9B453EC0443B20825191A1ACD98338FCAED00167042
            FB45A864AFFA06048E1B378ECA558E52794958FB78C84B1D21382F79F9F8BCF2
            1657E3B1BAA6B6AEAEBEA1B1B1AAA6A67306F66B27F9835B747D7D7D43035BBA
            6473540279A985A3B3F3A1C347A88876E51616C5A7A62D5CBAC22F502DFD977F
            FAF5B7B424DD22382FF9FBFBFD73E98AA410F137B0817D1D6A6AD95027F98EB4
            7C4DAAAAFFFBEE283348BEE8ECBBC6D659B25CF561CBF0F2F1D3D353CB4D1B0B
            0B8BE5ABD7FEFCAB5A9A1279FCD9E76708FAC1EA88F0FE8357AF5DA7AAAB982A
            F4D7B97377EDBD87D6520D868D1EFBF40B2FD1C2546AF3B6BBFC02D472C86236
            EFDC73E5EA555A5257707575555F4F65B676F6F71F8BBFEFBEFB69612AF5D4F3
            2F0606F5A525A99A6BAF5E13274DA2257522717D3C217989A5C753A71F6025B0
            43303B9E4B0EEF92A1B2AA5AEE40AD8EA1E5348F0D72770B95A7928F28CB3CFB
            EF11FEB4F3C6ADDBA920E55071CA415E92A1037969F090A19939B9548A6E415E
            6AD1CBCB3B23BF888AE0A3A8B4ECD0B1139656D65490D2BC7CFD2E5EBC48A5EB
            10C179A9FFE02199B979548A6E6179202C3C421D35A696AC5AF7D4534FD162D4
            ECE5575E0D0A577DABCD03478C3A70EF7D1A9598D2D3D3EFDAAB96061EC2070D
            7EE3ADB76931EAF4D8E38FCF5DBA5C259799E5D8D8DA7655BE8D8A8AEAE3E347
            EBA1528713536819EAF7D26BAFABA3526E40DFD065CB97D3323A8BE0BC646A66
            565C5A46A5E816F60BA8FCBD442B6B6B2A4E09EEE26753A944FEFA0F1E3A63C6
            0C2A4B39C84B3274202F450C1C945728E44C5AF3212FB5E8ED1F9051A054B774
            F985457B0F1DA6E294F3DE275F6ADE85756509CE4B43478F2B282DA75274CBD0
            E123551E9696AEDBBC634717B432B77BCFDE0151C3692554247ACAD4871E7994
            16A0010E1C394E6BA63A03868D4C484AA6057496B4B4B47B8E1C3752E967AF47
            8F1E5E5EDEB4804E347FFEFC88FE83682554E7D0B1842953A6D0323AD1CE3D7B
            2DAD6D68255464C8A831F7A8BA25E8F6B1BCE4D147487B0FD636B655D535548A
            6EB96BE76E25EF2FF9FA0750594A5BB66C99471F2F2AB7C3ACAC6D687E15415E
            92A1037969F8C8B11595D5548A6E415E6AE1E4D62B5DB9BCC4ECDAB5EBAFF37F
            6FDBA3EC15686B5B3B2A518708CE4B93A6CD2A28D1C12B8E73172E36163F32A7
            2AD3E62CE8DF7FC0F6EDDB69019D8B05FC0103068C1E376ED0D011B442AA103B
            73F61F7FFE49CBE8527DC3C37BA8B4C65758FF01936363870C19D225D7461A1B
            1BD7AFDFB060C56A5A1B55D0D3D3EB17D99F16D059A6CE5671334E1BEFDAEDE2
            E2F2E8A35D13D49B9A9AACADAD878F1A6D666E4E2BA40A713367FFFEC71FB40C
            F5139C97EC1D9C2A75342F29F9C0A7ABBB7B58581895A50AAB57AF76F3F0A4D2
            EFA4A789C9BE7B0EDADBDBD3CC2A82BC244383F2524D6D9CA003EBB889319555
            BAF905465E6AE115189451584C4528E7F0E1C34B96AD881C1C45450BF2D44BAF
            3534A8F259B52E27382F8D9D3C45F907AC35CDA34F3DA3C2A7F0274C996A6969
            B97EC3062ABDEB3435DD8E8E9EC07E5655F874DFC6BB7652E95D67F5BA0DB64A
            D460916367EF78EAD1C77FFCE9E72EBF8DFCFB1F7F3EF7F2ABFE41C1B4664A33
            B3B0BC9AD379D5314E3DF4A8BE81012D5B698B56ADD6D7D73F75EA1495DE75D8
            D1F28B2FBFDAB67337AD992AC49F4CA3D2D54F9C9778DFBE602C2CAD2AAA74F3
            F2B43237978C8D8DBDBCBCA820D5193F7EBCC19DBE3E7A7A7A3EBEBEE6E6E634
            8F4A212FC9D081BC3472DC04E425693A9997D8194C467E2115A134761AF4D1E7
            5F468D1849A5F33765E6BC7AE425B1D11326E5172B7BEB4FD30C1E3986364F39
            EC37F8C9E75F7CF4B1C7A95C8D919A96B676F3565A4BA5C5A776E529ECA79F7D
            3E78E4285A15A5ADD9BCEDE0BD871A55DA728F92B66CDD76D7DEFDB47ECA6179
            E9C2CDCEFB75707275A3052BC7D1D5EDC34F3F3F99D67989A2234E9F3EBD79CB
            968881AAA96DD8435FDFCFCF8F8A5633C179C9D6DEA15217F352567EA1E08706
            7BF4E8F1EDF73F50412AD5D4D4C482102D469188418393524EB2DF6E9A41D590
            9764E8405E1A357E6205F292149DCC4BD6B6B6E9B9F954848AFCF0D3CFD153A6
            D002786287C80F3FFC880AD20982F3D2B051A3F38B5473EB4F43CC5FB196B64D
            39AE1E9E9DD697AE00D9B9B97B0EDE4BEBAA1C4F2FEF94535CAB595D62FEB215
            B41ECAE96962C6FE7DE7DD77A95C4DF2F3CF3F1B181838BAF0FE3990666864B4
            70E98A9ABA4EEA1121383C8216AC1C4727E7F0F0702A54F3AC5CB992565469EC
            0D1A39722495AB4E82F392A595B54EE6A5614A5C3C1D36723495A206870F1F1E
            3F39869624C5D9D5AD6F68E89A356B683AF5E882BCF4F2BB1FD2FC9A07794993
            09CB4B360E0E3A9A970AA808D5F9E0D34F9D5D045E01BD78F58606B6A72C98E0
            BC3474F4185DBABFB462FD269574F91A39386AD8B06154A8A6BA70E182B9B9B9
            85A50A5A8F0C09EFF7FD8F3F52B99D2866DA0C95BC5F6E9EBDFB0F1C44856AAA
            4183A3FA09AD486C6563B362ED867AD98E8FD5A7B7AF6A1AC41B347458707030
            15AAA9D87A5A5A5AAAE4F139EF80C02FBEFC92CA551B76BA25ACD7780B4B4B9D
            CC4B2E426F841A1A1A96ABFA6458CEC71F7F6C62CA5DCA91303135D5D7D79F37
            8F47E74E82212FC9D0A8BC347DAE90DD3B6A3CEAE3C9D0DDBCA4B2FA782D1A1A
            1A62A60AEC42F148E2495DEABB56B9FA783AF2FCD296EDDB55D294F3C4B8B88D
            9B3653A11A2F62C000F7DE2A78586BD596CE6ECA62D5BAF5B46CE5440C8A9AB7
            601115AAD9B66EBB6BC214DE872C3B7BC7AD3B7753116AD6D4D4B47DCF5E9584
            87F94B972F5BB68CCAD56C4E4E4E5E5EDEC6E2BED495B472FD462A546D04E725
            2B2B6B9D7C7EC9CCECBF40C28B976F6754A18C8A1AC2962579C26AF49831F4AA
            FA212FC9D081BC3472EC789DBCE0C1A03E5E0BF67B9F9EA796C794DF7CEBED69
            B38534CCD8C7C7FF93CFBEA052B41FF212C3CE9B69AB94B076D3E6279E78924A
            D4124B97AF881838983640286B3B87071EEFA44EA524468C9F48CB56C2C8B1D1
            A969A7A9446DF0CAABAF4E9FB790D6BE036C6C6C77EDBD876656BF7F2E5EEAE5
            23A46F1F6946C6C67B0FDDF7F2CB2F53A15A62D4E8D1B67676B40D42F534313D
            70DF612A513D04E7256B1B5B9D3CDD12DCD8436467DD94CEAAAC0BEEDB97FEA3
            B3202FC9405ED264C84B2DD49797981F7EFE3F5A0C4FE9392A7EA4AA0B212FDD
            73FF11DA24A1F4F4F40E1C3E46C5699B949327C74D9A4C5B2294878FEF279F7E
            4A25AAD9EE0387D82F112D58A8697317FCF4D34F54A25699327D166D43BB6CED
            EDF71DBC8FE651BFCF3EFF7CF1BA8DB46CA12C2DAD1E7DE6792A51DB6CDEB2B5
            E3CD40B7C5C1C959AD95BDD9E996BBA7905BCA56B6763AF9F8036D1E4F2C65E9
            D239406BC84B3290973419F2520B35D5C79378F2A9A74DCD8474A671E1463A15
            A1FDBA735E62A72627D34ED1F628E1F089442A516B0D1B399A3646A8656BD55E
            9B8861DF59236365BB739D3C7D1615A7857EFCF1C749D366D296B4C1CCCCE281
            4EEC50987D8FF61E50B605113D3DBDB7CE7E40256AA7B7DF79D7C2D292B64790
            1E3D7A440D55E3D38F82F3928D9D3DF2520B4323A33C157573A299909764E84A
            5EC2F34BFFD1C9BC64666EA98EF61E24EAEAEB0F1C3D414BE2E395B31F376852
            BBC3CA109C97468E8FD6F6F61EAAAAAB274D9B4EDB23D4B2D56BA9386DF6C24B
            AFF4F152B632D596ADDBA838B599BF4CD946C9068FE88C86C8D4EABBEFBE8B6B
            FB9CC4C9D5FDC9E75EA0493BC57DF71F1E3E2E9A162FD4FD478F5371DA6CE396
            ADCADFFC8C8E8EA6E2540D79490E6D1E4FA66666EA6EECA16B212FC9D0A8BC14
            374B50FF4B63A39197A4212FF1D5D4D474FED2155A121F09671EADA9ABA352B4
            5CB7CD4B8D8D4D6F9DFD803646A8B113267EF3CDB754A2965BB46CB992B76EC6
            C7C45159EAF1DB5FE7684942790706BD735673FBF9E8B84F3FFD6C6C4C2C6D95
            146B5BBB4F3E577B336BD2EAEAEB038294ED0479D1F2155F7EF51595A8E54295
            6E4E3D20485DCFAB08CE4B56D6363A599D87368F276363E3C2121D79765721E4
            2519C84B9A4C585ED2D9F6F1F2D4551F8FF9E0A38F69497C6CDD776F654D2D15
            A1E584D7C79BA8DDF5F1FE3AFF8F5F70086D8C20A1FD22EF3FAAAD8F2D293446
            E9BB04DFFFFC0B95A506E103946A9A826589956BD75359DA2F3125D53F248CB6
            4DCCCED1E9C68D9B34BAB3BCFFC9672EEE1EB406828C9D3CE5E8319DFA1E7908
            CA242DF4F5F57FFBFD0F2A4BA504E7250B0BDD6C4F9C368F273D3D3D3FFF002A
            4217212FC9D0A0BC54CDF2929066CA74BAFFA52CE42509717B0F6ACC4BB4189E
            966ED85251AD239FBDEE99979A9A9A5E7DEB1DDA12412CAD6C264C9C48C5E990
            8DDB76D0160A121AD13F3D5D2D4FF7FDFDCFBFB40C41D8294E78442495A52BA6
            CD98696E459D68F5EAE3A5A63DDF8E86C64661559A5BF804042D58B0808AD321
            BD3C78FFD849737671A582540A79490E6D1E7F86868654842E522A2FCD98BF88
            76121FCFBCFA16CDAF79724B2B35E7FED2F4390B68017C8C9D1C57A92BE7AC72
            84E525CDAF8FE7CABFF920969732D499977C7C7C1C9D9C69611D1633630EF2D2
            D05163F38BB4B53EDE868D1B472A712F859D7C7B797953593A276E8E900B582D
            FEEFF73F55DEC6D79A356B26CF984D0B10C4DADA9ACAD22D7DBCBC7AE81B7805
            744DD7AE5BB7DDD5374278F5334323A388485D0BB1126565E596CD5156007684
            514717C382F312DB169DCC4B82FBBC363030A0227411F2928C9CD24A011F148D
            CA4BE362629197A4E96C5E525BFB784C7D436358BFFEB4B00EEBDB7F40457577
            AF8F3764D808EDCD4B53A6C4D166089298F600DB6F5496CEF9F48B2F070F1F49
            9BCADFF091A3ABD47064A6D205991C3BFDE6CDCEAEA8D639D8C7B0B1E9764317
            7D1A2395EBBCEBA3CFBF5079B4D61C878F9D303616DE8F6D40501015A43A82F3
            92B58D6E3EBF646E61415BC8530F7DFD071F7A844AD139C84B32585E62E18756
            B4C334ECFED214E42569C84B02D437348CE27F9FC1BD8F4F454D776FEF61C8B0
            E15A9A97B66DDF3E6EB28267E53B68F0B0913FFCF43395A58BD829ECCCB94ADD
            62BA7CF53A95A50A0D8D8D0B96AFA2A2F97370703AF9C0835416A8CEAE3D7B42
            FAF5A3BDCCDF980913AF5D57E5E744D334363639BBF0FE1D974605A98EE0BC64
            6169A593796950D410DA42FEEC9D9CA9149D83BC244307F2D2E809932B74F10B
            CC202FB5E884BC3464E4285A588705F40D475E1A366AB496E6A5ED3BEFA66D10
            24366E9A0EDF5C92F8E9E79FA7CEEC50BFA80A2D5EB5B6B6AE9ECA525ADAA953
            FA060654347F2BD66DACAB57D9CA408B390B16D32E1624233B47876F2E49BCFA
            DAEB1616C27B641A13ADE227249197E4945508A969D52224349C0AD22DC84B32
            74A03EDEA8F1D13AF9056690975AA83B2F05040438B9BAD3C23A6CC4F889E5BA
            D2D6083BF54F7EE021DA303E866A675E6A6C6C5CBB653B6D037FEC0CE6FEC387
            A92C9D76E8C851DA66FED82F454A4A2A15A41CF67EA59C3E43E5F2E7EDE7FFD1
            A79F5359A03AF50D0D93A64EA7BDCCDF82A52BA8205DD77FC040DA66FE7AE8EB
            53292A22382FE96A7BE28C32D762D859F4DCB9F3A8201DD22579E96D9A5FF3E4
            945668505E12D45F2DF2921CE4250168313C4D9BBB5097DA7BE8567969F98A55
            0387097F38E7EEBD7B75FEA2B8C4CFBFFC3A639E902B59128F3EFDAC4A76544D
            5D7DCC4CE12D3D4C8C8D53C773F370D7AEBBFBF8F8D25EE6EFD1C71EA38274DD
            7B67CFDA3B3AD166F3F7E6DBEF5041AAA0445ED2CDF61E18253B9D6327D2FE01
            BAD6B67897E425557ED0552B5793FA5F9A3E57D0F34B1326E3F92569C84B02EC
            D9B38796C4C7DAEDBB75E6B327382F899F5F2AA652B4C7E8B1E36903F88B9936
            F389279EA082BA81479E7892B69CBF69F31656D7AAA04D94C58B8557FA0A080B
            DF7FE02015042A151C164E7B99BF951B365329DDC394B869B4E5FC85450E50E1
            051AC1794957DB7B60962C5FA1A7C7FB64581A9BDDC4C4848AD309B8BF24C39F
            EB905BCBF3D2E418E42569C84B0264E4E4D392F8B83F29ADBA56779E5F129E97
            0AB52C2FD5D4D64D9E21FCB19CE75E78A99BDC5C92F8EBFCF925ABD7D0C6F3D4
            435F7FC9D2A55490500D8D8D3BF6ECA312F95BBD7E232B81CA02D5A9A8AAF609
            08A0BDCC93A595F577DFFF4005750F1F7DF2A9801FF416548A2AE0FE9242825B
            C993F3D0430F51895A0ECF2FC910E725DE342A2F8D8B41FB783274372F155011
            AA5657DF70F2E1C769497C3CFCEC8B3AF304B9E0BC346682F6F557BBF3EEBDFD
            A286D206F01437732E95D29D7CF5DDF7B4FDFC1D3C7CAC51B9B8C28EF0A327C6
            50713CF90586DC7FF80815042AB565C72E47412DBFE9E9E9ADDED4BD6E2E49AC
            D9B08976017F3B77ED56D5651A25F292CEDE5F62A2868DA0ED548E8585C5A429
            537FF9F5FFA85CADA5545E8A9D23E4019B97DE3C4BF36B9EF088484D7A7E4948
            5E1A1F13C7E6A552740BF2520B9697D2D5969712139382C284B487FBD157DF29
            7922A839585E12D63EDEF8B8A9052565548A9618377112AD3D7F5F7EFD6DB7BA
            B924F1E79F7FCD9C27E4E78F99BD64B99297B4A6C4C609F89D92B87BDF019DF9
            926A9A20A195F11C9D9DBBE71DBF975E7ED9817FC7E812C3468F53D533784AE5
            251DBD3CCDD4D4D6999898D0A62A8DBDD196965609098954BA16EA82BCF4E29B
            EFD1FC9A27203098851F5AD10ED3A8BC3466524C99AA574643202FB5506B5EFA
            EBEF7F69313C5DCBCCA122B49F1279695A7E8996DD5F9A26F4D4DFDED1898AE8
            7EDEFFE813DA0B3C7978FB6CDEBA9D4A112439ED3495C5DF868D1BA91450A9A6
            A6A690F008DACB3C8546445229DDCF82C54B692FF064626A3A7EFC782A4539EC
            74CB8DFFAF3063666E5E5A5E41A5E8225F3F7FDA5415F1F10FE8D5AB57747434
            2D40AB74415E3AF3C43334BFE659B86419AD251F1A9597468C1957AC6DA76B1D
            84BCD4427D79292333EBE091E3B4189E7EF9FD0F2A45FB09CE4B93A6CD2C2A2B
            A752B4415575CDD8C9022B77ADD9B4954AE97E1E3C23A4BAA6C473AFBE41A5F0
            D7D0D0B8E9AE9D54104F13A7CDACD195270C354D7159B97F4828ED683E4C4CCD
            37EFD849A5743FE3A327D08EE0EF467A0695A21CC1F7974C4C4C0A8BB5AF751F
            5E3C3C84EC99F6B979F4B6B3B7D7D7D7D7AE0AFC5D91971ED7DCBCF4F54FBFD1
            5AF2A1AEBC24A8FFA5907EFDBEFCFE7FE59555D575F5D5B5759D3BC82EB1AEBE
            AAB68E9D77D226290D79A9859AF2127BB3366DD94ACBE02966E6DC3973E65041
            DA4F705E1A326CF8D2E52B6B24DFBE9ABA1AF120F3BDE0BE26DC50C30D72A33A
            3EC87DBBEBD9D78D9526A06A5C465E81774020AD3D1F7A7A7A6FBCA3B99505D4
            6DD6AC591362E3685FF0742CF9A4E04A8CA5E515C3468DA582783A7C22112D3D
            A8C9B65D77DB09AA5AE6E8EC5C54AA4D575854CBDFDFDFCAC696F6054FCFBFFC
            AA4A2A030BCE4B3D7BF67CE3BDF7CBABD8915EFA804C4778A957D43F484EB7D4
            F0ED8E9B3A4D70EDDFF6B15F90E1A3C71DB8F790B7B7B75654EAEE82BC743CE9
            647D43635D4343DB031BAB70909B4C7A909BB265909B4CE1C04DC956A9B2BAFA
            E3AF7FA4B5E443A3F212636262D6DBDB27383C2220AC9F97AF7F6F2F1F5E43AF
            3E5E72AFB40C6C94C2C1C3DBC73F24D43B20C83730C43B20C0BD37F78AA78FEF
            E2B59B8ACB5476B71A79A9859AF252716959DCF499B40C9EDE38FB617DBDEEF4
            E822382F312E2EAE03878DEC37202A2030C4D72F30B86F987F50707068786864
            FFE0D0083684F61BC8FEF50F0AF1612342C3F90EE103070F18362272F0D0A811
            A3D9DFA19103D8BF1151C3DEF8E44B76DCA00DE8B0C8818304FF1C5211DD123B
            3579F8A9676847F03447894798FA454408EEB8E6C489782A05542D3C6200ED65
            9EDC3D3CA9886EA9AEBE7EF47881B798C6C7C4A9E406053B6C0AAB8FC7B0937E
            03B11EFA1CF6AFE43FD9FF895FE80C9245FB058716A827789B9B9BD3D6AA8783
            93F3BA4D9BD9CF506C6C2C2D522375415E623B65CAF43953E72D9CBE7049F3B0
            547A983A6F91C2416E32E9416ECA96216EEE82B8B9F325CB9AB37415FB77EABC
            0531336649860953672C5AB361C6226EF619F317474F8E3516F4709BA6E525CD
            C14254667E116D92D290975AA8232FB184F0C2AB6FD002F82BD6AA4A6877A44C
            5EEA2AABB7ED2AE7DF58D3F4F9028F33DDF9A10B89E79E7F9EF6054FA191830A
            CB2AA9149EA808FE9C5CDDBCBDBDA9145035FF9030DAD17C181A1A8E1835868A
            E8AEC68E1B47BB83272B1BDB2A55D42F55262F690E4323A3AC0275550E1C3878
            082D469DC2FB0F64FFB278A699B79BBA202FE91EE4A5B604F58BC82E405E6A8F
            E6E4A5879E7E8E4AE7CFCDD3B342D55F81AEA58D7969EBDDFB05E4A598E93368
            7E9EB6EDBA9B8AE8AE7AF7EE6D656343BB830F1373F35E1E1E540A4F2BD7ACA5
            52789ABB70892EDD01D6343EFE429E8CB77372CA52DD25452DC54223ED0E9E24
            F776A81425B0D32D61F5F1348AA1A15176BEBA7A657CFAE9677CFC8554DB16C0
            C8D838F1E4295AB026415E52018D6AEF41A3F8050467E6E6D326290D79A985CA
            F3D28B6FBD47450BB26DCF7E1D3B15D3C6BCB46AE3E6B20A7E772D2AAB6B060E
            11D2F392A19151B58EF65BD0710D8D8D8B5709ECB8F6C0E163540A1F4D4D4D8B
            570A5CE293CFBEC03ED55410A85479659593AB1BED683EFA45F65755A3D8DA8B
            9DED08AE62CA50294AD091BC64649495AFFA5AFA2DB66CDDEAE9E54D0BEB1493
            62A7D1B23503F2920AF4E8D1431D79296EF65C5A80D6F2F10F50695ECAD6C9BC
            E4D1BB0FAD6B8799995BDECA51CD9171F6EC3973170B6916525A466EBE563CAF
            D971DA989796AC5E5B56C1EF40949957E0EDE747F3F3E1E5E747457463EC33FF
            CA5BEFD01EE1E9F089042A850F765E3E316E1A15C1D3FF7EFA994A0155BB9A9E
            65622AE4198FD819B3A8886EACB1B171CAD4E9B447789A3A5505A7D4EC744B07
            EAE3191818A8F0744BA1B56BD77A7AF9D0F23A8B5B2F8FC8488DA8FB8DBCA402
            C84B6D6179290B79A95DC2F2929DBD7D469EB279E9EAD5AB9362A752894A1839
            71B2EE35BAA5957969D51ABEF797AEA567D93B3AD2FC7CF806045311DD5B4666
            26ED119E366CDF4145F0515852161925E441027B27E79898182A05546DD3B61D
            7A7A7AB4AFF908EB174145746F8F3FFD2CED119E76EEDB4F45280179A9E3366E
            DAE41F12428BEC446CEB468C1C492BD1459097540079A92D3EFEFE594A9FD6B7
            405E6A61686474F596F0AE279E78E6396B1B1B774FD5FC426CD8B485CAD521DA
            989796AF5DCF372F0D1B35CAC040C8C30323C6A8A6A7481D407B84A7A9B3E654
            F16F222FAFB8B497A02A3183868FD4B13BC01A857D1D6847F361646C3C6CE428
            2AA27BBB70F92AED149E46474F54BE893C76BAA503F5F13A272F3149494963A2
            27D2523B979E9EDEFEFDF7D07A743AE4251550535E9A3E77212D406BF9050466
            222FB54B585E621FB9EBB7D2A9880EA8AEA9CD292C5EBF798BBDBDFDE8F1D1EE
            BD54762D6DC682C5B40CDDD24D9E5F7214D4630CFBD15AB06C2515D1EDD14EE1
            89059882E2322AA2C30ACA2A8D7AF6A422F89836673EF292FA38F1FF6162AC6C
            6C33BA7D630F129E422FDE7978FB54086D9ABF85EEDC5F52DDE9D61DB1C509BB
            A7AA244943ED5D7234435E5201E4A5B6202FDD91B0BCC46CDABAFDC79F7FCD2F
            2ECD6B1E728B4A720B8BD9BFECEFFC92725FFF007B070736253BAE4D9F33DFC7
            3F40D813C9ED7BE3ED77684B748B36E6A5951B3797F33C10B16317CDCC8781A1
            E1958C5C2AA2DBB3B4B6A6FDC2475058BFDCA2522AA2C36C6D05F6ECB97CDD46
            F691A65240D584B5F0E6E2DE2B5B6D0D406B1776E62DECE4DBC6CE4140A3A072
            74242F191A66E6A9AB7D3C85CCCDCD6DECEC68F19DCBDCD2B28F9717AD476741
            5E5201E4A5B6202FDD91E0BCC45858587AF6F1F20E08F00FE9CBFEF5F4F27276
            75B5B1B135343212761ECCD7C6BB76D166E81C2DCD4B653C0F4434274FC62626
            37733AA3E28756F0F10FA0FDC2471F3F7F0179A9A7A09B4BCC5D77EF475E521F
            DACB3CF905F7CD2FE6FD19D049B5F5F5EC749FF60B1F169656C84B12E2FB4B9D
            9A97248C8C8C680DBAC2BAF5EB693DD40F7949059097DA82E797EE4899BCD4B5
            060E1B21E0010C6DD14DEE2FD19C3C59DAD8E415955011DDDEA021C368BFF0E1
            E6D93B877F5EA299F93B919C86FA78EA437B99A7908848BE5F585D555B57DFD3
            C484F60B1F6CAEF22AD4C7E3889F5FEABCFA78D24C4C4C1C5D5CBAA47A9EB985
            E5B0119DD40E04F2920A202FB505EDE3DD9196E6255B07A7DDFB0FD036E8226D
            CC4B029E5FA2397972707641E74B2DE2A6CFA2FDC287ADA3536E713915D16134
            337FAFBFFD9EA6E5A5BAFA86C2B2CAE2AABAE28A6A3694545475C2205996E2A1
            920D35459535027614ED659E068F18D9D0A06B2D8B0AC3F29283A067290D0C0C
            CB55F1FC926EB4F790D1A5B7FD27C5C4D2AA742E96D36C6C6D1BD47F7C435E52
            01E4A5B670F5F19097DAA58D79899DEAC54C9D4E1BA0A3B4312F2D5FBBBEBC53
            F2928BBB3BCD0FB76FAF5ABF91F60B1FE696567925FCDE2C8666E6EFCF73E735
            2D2FE514968C9E3CD5D0C8D8CAC6D6DCCACACCC242DD03DBE76C41963676EC5F
            C91F7283BD938B935BAF3FFF3A47ABD861B497791A1F134BF3777B75F5F501C1
            425AA9D6D7D72FAF56F6DA8DCEDC5FCAC8C9A34DEA3AE326744DD3798CAFAF2F
            AD847A202FA900F2525BFC83FA76F9FD251B0707E4251562BF4F11FD07D1DAEB
            2E2DCD4B9D737FA98F8F7A7F96B4CB9E03F7D27EE183E584BC32DEBF1A34337F
            3939395484C6C8C82BF4F4F1A5F5D3245F7DFF03AD6287D19C3C4D4167B5CD58
            5E1A28A863313D3DBDF29A3A2A45289DC94B59B95D9F9724EEBDFF48E757CFB3
            B0B4FAF0E34F680DD400794905D49697B47EF7FA87F4EDF2FB4BC84B2A646266
            3EB47B7418A28D7969ED96BB3AA7BD87DEC84B52524E3D40FB858F4ECE4B34BF
            26C9C8CDF7F0F2A2F5D3245F77565E8A9D359BE6EFF6EAEA1BC60ABD2F51518B
            BCC4E19E5FD280FB4BD23EFFF22B1353535ABF4E61646C7CEDC64D5ABCAA212F
            A900F2525B0282FB66E5ABACC116D4C7EB728F3DFF1AADB7AED3CEF61EB6744E
            5EF2F4F6A6F9E1F6EDFB8E1CA3FDC287714FD3BCD26E9D97D2B373DD7B6BE243
            23DFFCF023AD6287D19C3C4D889B4AF3777B75F5F551C347D27EE1A902F797C4
            C4ED3D74E5F34BEDE8E32DA4976D618C7BF654BE0B63859097540079A92D7D23
            FAE714AAAC7F09E4A52EC43EE41F7CFE7563637769624B1BF3D25DF71EAEE0D9
            B42ECDC99383B3737D7D0315D1ED2D5CB29CF60B1FDCF34BA59DF7FC12CDAF49
            D2B3F3DC35F2D077E1D2255AC50EA339791A3C7C041A2D94A8ADABEFEDED43FB
            850FBD1E3DF0FC9284A1A1515657B427DE11EC73CED670C080814ECEAE92B555
            2B3D3D3D5AB04A212FA98046E5251B1BDBB51B3727A4A6DD7BF4F8BD474F1C4E
            4C39917AFA788ABA8753F71D4FB8E7BEA3F71E4B3891F64042DA03C793D3EE3B
            91F0CA5BEFB2E3206D92D29097BACAD4D9F3870D1FD1D0D88D9A72129C977AF4
            D0DFB9EF9EFFFDDF1F9F7DFFBFAF7EFEFDBBDFCE7DF7FB79F6C767DFFDF4D157
            DF7FFCD5776CF8E8ABEF3EFBEE7F5FFDF41B7BBDD5F0471BFFFE377CFEC3CFAC
            90F73FFBEAECE7DFFEF0FBF91F7E3BF7D137DFBFFCEE0737B272F9BE47B4D23C
            D9DAD91596945111DDDED8099368BFF061656B9F5B5C41457418CDCCDF75B5D5
            51112C3D274F33EBE3A56764D22A7618CDC953684464A5EE76C9C04B4D5D9D8D
            AD909E4F55D5DE83B0F6F1D87979BFFE03A7CF9E336BEE8259F316CE59B86426
            FB63EE82D8E933A7CF9ACBFE56F7C096B870E90AF62F5BE2C1C347EA1B34FA32
            56D3EDDB4E4E4EC3860D9B34753AED41B5611F0C5AAAEA74415E1A3739F6BD8F
            3FFBE89B1F3EFBF197CF7EFC55EA5FB9417A94F8DFFFB1E1E7D6C3E7DCF08BA2
            7FB94132FBE7AD868FBEF9F1CB1F7FF9FA97DFBF60271F5F7F7FF6D3AF7EFCED
            CF156B36D05AF2A151792962C0A0F4AC9CC6C6C6FAFA066E686860A750EA1ED8
            52D8B2EAEA195A1CF70AF7A72ACFB09197BAC463CFBFFCE1279FD2EA761B82F3
            524050F0B98B57245F01C977413248BE117283F4041D1FFE2B81FD8FBDD2C0BD
            5257DFC0D699D6BEC368A57932B7B4CCCA2FA222BABDE1A346D37EE1C3C5DD23
            A78877E6A499F9A3F93549466E818757E7D5D2E9B88222DE9F6D9A9327BFE090
            E232DE6DCAEBA4DABA7A135333DA2F7C181A197561FF4B86864637D233D9819C
            1D815B1F9F5B5EE984812D4EC0F1BFABB0B79B9D36B3B429AC11F90EEA173980
            96A7225D909736EF3F545D535B5B57A7BAA1BEDD416E62E9E1BF696AD8FFEAEA
            5F7DFB3D5A4B3E342A2F0D1F33AEB04437BB0C477B0F9D6CE4C4C93D7BF6645F
            105AD7EE44705E8A1C32E44686E67EDEE4B0F797D69B0F2323E31B599AF56071
            170AEA1B4AFB858F3E7EFEB99DD85FED5FE7FFD1B4AA5F1979855EFE01B47E9A
            44405E323236A699F970F7EC837E9F25F4190303DA2F7CB094D58579C9C2C222
            BF48654F1C74439191FDD93B1F141A4E3B54D57EF88177DB2DEDE882BCF4F46B
            6FD1FC9A67FCC4C9B4967CA8292FC5CD9E4B0BE0635CCC545DED321C79A9D30C
            1D3DEEF493CF1CBCEF30AD65F723382F8D8B89CD55DD337BEA66616949EBCD07
            3BE22D5CB6828AE8F6ACACAC69BFF0E11FDC37B790775E323131A1F9797AE6C5
            57342D2FA5E76A625E629FEDAA6A7E0F0132165656343F1F36F6F699B84F2B76
            EFA143B45378B2B4B2EEC2BC64656DC3B70B0768ADB2AADAC0C020302444E54D
            909B5B58D23254A10BF2D217FFFB95E6D73CBDFB78B1C325AD688769D4FDA5B1
            936275B54AB4AED6C773D598274D6DEC1DC2FAF5677F1C3E7E82D6AFBB129C97
            C64E8A29D09E677BFC028368BD791A332E9A8AE8DE580811F61B3F78D4A87CFE
            9F933E5E5EC22EC3EFD87F50F3F2528106E6252323E37AFE0F81040BBA406E62
            628ABC249191934B3B85278F3E5E154A9FF0289397F0049AAAB0EF9DB5B5B597
            B7AF6A53535070B0AA9ACBEB82BCF4CE675FD3FC9A27B7B442C4FFAD32303454
            4B5E9AB38016C0C7A8F113F8B691A52D9097D4A75FD4D07E0307058786DD7FF8
            08AD59F726382F8D1A179D5FAC351562AF66E498989AD3AAF3317EC2242AA27B
            93B4FB2440ECDCF99535BCCFB4F24A2A5CDC851C2E6266CED1B4C71B32F20ABC
            0304C675F571707416B0A3662D58A4A7C7FB4A2B3B2FF4F5F3A722BAB7AFBEFD
            9E760A4F512347D7D475597BE256D6D6953A7ABAD5852C2C2C8C8C8C6817ABC2
            A5CB57A868E574415E7AE1ADB334BFE6C9637949A4DD7969E4D8F1BAFA05465E
            522DB66722870C5DBA6EC3D0D1630E9F48A4150231C17969E4789697B4E69984
            9BD9B99E829EB91F326C2415D1BD5DB97A8DF6084F1B76EE16705E5E505AD16F
            F0502A820FAF80204DCB4B9979057D7C7C69FD34865F705F01BD26FC733DBDA7
            A0AA9221A1615444F776F8783CED119ED66DBD4BF90F36F292A6E9D7AFDF8041
            51AABAD1B466E32601378D5BEB82BCF4F2BB1FD2FC9A07794993212F09C63EA2
            6CB07170088EE83F2E2696BDE2EADE6BEF817BB30B501B44B16E92978A4ACA22
            0645D1AAF361EFE8A869F5BB3A1FDB03690F9CA13DC2D3D19493540A1FE555D5
            D1B1D3A8083E7AF4E8316DDA342A453364E4E66B605EEA3F78A880BC949E9B2F
            ACA5AF1163C65311DD183B971D3E7A2CED119E5E7DEB1D2A4509C84B9A69E8D0
            61B4A39563DCB3E7B8712AF8A2212FC9405ED264C84BD24C4C4DC32322FB86F7
            634360DF503684470E60C3F0E88906524F38E8E9E939BBBA8D181B7D3E23FFEF
            5BD9D7B3F334ED32B366E2F2D2838FD04EE443BBF2524363E3A871D1B4EA7CB0
            83DED90F3FA252BA2BB6F7C68E9F407B84A705CB9653297CD4D5372C5CB1968A
            E0E9871FFF47A56886F41C4DCC4B43468D1590972AAB6B8475B71A14165EC5BF
            5AA68EF1F4F434B7B0A03DC2D3840913A81425202F692C7B7B7B8F3E2AE8A56D
            CEBC0554A212909764202F6932E425692FBCF1269BBDA9A949F2EB8E8BFDAAC5
            F252EA438FD3BEE643BBF21213337D06AD3A4F4B57AEA122BAAB010306E8EBEB
            D3EEE0C3C0D8D8CCCC8C4AE169C73DF752293C25A43DC0021E95A2016E65E7B9
            6B5ED3A093A6CD12D66DA07F889066E58D4D4C97AD5C45457457E6E6421EA16C
            41A528017949C3058729DBE07870584475ADB2FD1A232FC9D0ACBC3417794906
            F2520B4B1B9B3F2FA9E6114650A8FBE4A509B171B4EA3C39B9B85211DDD5EB6F
            BE45FB8227BF90BE856515540A4F6B376EA652781A37694A5DBD0675FF9F9957
            E81DA071EDE32D5CB15AC0FD25264050375C8C9B5B2F2AA25B6A6A6A9A385948
            3F2E8C91B17175ADB28D3D30EC74CBDDB33715CA07F252E7D8BD7B7758E420DA
            E982E8E9E9B9B8B8507142212FC9405ED264C84B2D9CDDDC2FDECAA422400DBA
            4F5E0A0AEE6B2CA8D75AE6EC59CD6DBC47DD1A1A1AEF3D7A9C76044F7173E697
            0B3D4ABBBABA9A5908E935CBCCDCD2DF5F835A63CBCA2F0E1F3C84564E63DC7D
            EF6181792924848AE0C9CEDE5ED81D2DDD505D531B1A1E41FB82A7B0C80135C8
            4BDDC3FC050B6CEDEC69BF0BB271DB5D549650C84B3290973419F2520B3B07C7
            7F6F645011A006E2BCF418ED6E3EB42E2F65E6170ABB34AEA7A777F2CC23544A
            F73365CA94E07E02CFF3EEBEF73E2A85BF92F2CAC1C34651413CEDD9BB8F4AD1
            0C7FFF73E1CDF73E78E58DB75E7EFDCD175E794DFCEFAB6DFDDBFA3F5F7899FD
            FB1A1B5809AFBDF58E6478EF830F8FC627BABAF7A26DE64970C7BE7B0F1EB273
            16D2E48393AB7B665E0195D2FD787A7A1A0A6D3C7ACFFE03EC404D0529017949
            2BF8F8087944B0C5F4D973957C6CA10BF2D233AFBE45F36B1EE4254D86BCD4C2
            D2C6E6DF6BB7A8085003F633DC1DDAC763AA6B6B274C15D2E41A3365C62C2AA5
            FB79EB9D77692FF077E898F0FEA06BEAEA96AE594F05F1B464F5BADA3AD574DD
            A82AEC0C46E5AE676439B9BAD236F3F4D9679FD19AF154585A161C21303F4F98
            3C854AE97E62E3A6D25EE0EFF809D5F4AB8EBCA415D8577BF7DE7DB4EBF9F3F4
            F256F2CD425E9281BCA4C990975A985958FC73F52615016AD07DF2123375D61C
            5A7B9E7AF4E84145743FAF0BCD4BF68ECE515151548A2077EF3F4065F164DCD3
            E4D5D7DFA05274978B8B8B91A02AA626421BE160D8C99CE047985CDCDCA994EE
            47700B93FA0606B6B6B6548A729097B4C5934F3D2DDDFC2F2F46C63D0B4BCBA9
            2041909764202F6932E4A516661696B8BFA456DD2A2F058584F610D4CE1BF3F9
            575FB333452AA8DBF8EEFBEF478C1B4FBB80A7E163A3CB2A953A443B3A3A5259
            FCBDF49AEEE7A5E973859C993003860CA72204F1F117D87C85B58DCDFFFDFE07
            95D29D24A79E14D6CF2FD3ABB797AADA2F61A75B681F4F2BB0DFE5AD3B76D1DE
            E78F652D2A4810E425199A9597D09EB82CE4A516963636FF5CC7F34B6AD4ADF2
            527651691FBF40DA009E8243C3BBE1D3EAAFBDF5366D3F7FF727A6343428B5C7
            A64C890D8D1840C5F13478D8888F3F1158E54C5BCC5BB682B696A7A5ABD75111
            822C58B6921D99A92C9EA2BB6595BCD973E7D1F6F3977CFA417694A6829483BC
            A4453EFFE20BDAFB82502982202FC9405ED264C84B2DC4ED3DA07D3C35EA5679
            891D6DE2041DCC255E79F3AD6E758BE9B32FBE1839661C6D3C7F6FBCAB6CA382
            F50D0DF79D48A2E2F87BECC9A7A9205D545D533B36660A6D2A4FAFBCA1D4C949
            596555F80081AD1E9B989A7EF7C38F5450F770FC44BC9191316D3F7FE9192ABB
            6288BCA445D8D14F990EBBA81441909764202F6932E4A5168E2E2EC84B6AD5AD
            F21273D7BE83B401FCB9F7EE73CF3DF75041DDC0030F3F425BCE5FDF7E91F109
            895490123EFEE22B2A91BFE1A3C77EF1E5575490CE59B771B37780C09BA5F9F9
            CAB65337719AC0DE9F991163A3A994EE61C4E831B4E5FC59DBD8AAEAE61283BC
            A4451A1A1B070D1D466F004F76F6F6548A20C84B3290973419F2520B3B07C77F
            D09EB83A75B7BCB4F7C0BD4E2E029B1463366CDECA7EC6A82C9DF6C65B6F850F
            18489BCD5FEA0367EA1B54F0D0454AEAC9E0F07E54287FA9A7CF50413AC7C7DF
            9F369227259F6D9058B7698BA1A12195C8DFE9871EA68274DDE1A3C78C8D85DF
            5C7AF4C9A755784F9B9D6EA1BD076DC1DEF7D30F9EA13780A749B153A9144190
            9764202F6932E4A5165C7BE237D0DE831A7179E94121B711B4342FD5D4D6AE5A
            BF99B6813FBFA0E0EDDBB753593A6D87120DDA3257AFDFA08294C34257C2C9D3
            54287F43468E7D55171B7E28ABA8727275A78DE4292038944A51427945E5C871
            D154227FC3C68CA782745D7068186DB320548A8A08CE4BD63636DD302F955556
            6716966696D55756D7D24B9D8EDE009E060E1E42F30BD20579E985B734B74B78
            8DCA4BD3909764212FB5E0F2D275E42535627929F591C76977F3A1A5798939F3
            F893B40D824C9B31AB4115774E34D9B3CFBFD07FC850DA60FEC64D8CF9EEBBEF
            A92CA5FD7BF122952B48F4945815D668D210713366096EE971CDC6CD548A7258
            3954A220DB77EC6C6CD4F1A701EF3B72D448899B4BE1FD0752412AC24EB7501F
            AF1DE515557945A59286BC23070DB1B1B5937431BC66F3B6AEAA5620DEFDBC05
            872A754DA40BF2D2CBEF7E48F36B1E0DCA4BD5B571B384341D336A7C34F29234
            CDCF4B1EBDFBD0BA7698382FA55311A006DD302FBD73F6FD50256A9AB9F7EEFD
            CD773F5059BAA8B1B1716CB4C0BE6224924F9E56E1A9F02FBFFE3A7E522C15CD
            9FA38BCB332FBD4265E984FA8606FF90BEB4793C1919199FFDE8632A48394F3C
            F7A2936B2F2A97BF7E0306D669589FC22AE7E0E4445B2BC8B3CF3D4F05A988E0
            FB4B9656563A79BAC552507179A5A9A929DB464343436FBF0023714092E31F12
            565D5B47F3742E5A039E22070CA2F905415E9281BCA4C990975A70EDE3A13D71
            75EA8679896DF281A3C769330459B16EC3B7DF7E4BC5E99C071F79CC99FFF1A7
            451F6FDF279F7C92CA5291CF9468F58119317E822E75FB73EF91E356429BF376
            7475A3525461C1F23554AE2027CF3C4205E9A25D7BF609EE7294B1B2B6A68254
            47705EB2B0B4D48DD3ADC6C6C6B2CA2A3B3B3BB651E3274C1A346C8495B58D9E
            DE1D4E866DED1D2BAA6BA888CE456BC053F4C4C934BF20C84B3290973419F252
            0BE42575EB867989494C49353133A32D11C4D4D454276B135DB87439382C9C36
            5290338F3CA68E3DD37FB0F0FA81CC80A8212A697FA2CBD5D6D5BBB87BD056F1
            3775EE7C2A481576ECD94FE50A656F6FAF934DF47FFFBF9F7AF4E8411BC91F3B
            837F410D3745BB795E5AB76E5DF4E4584B6B6BBE39565F5FBFBC2B1E616A6A6A
            A235E069F6FC05548420C84B3290973419F2520BE42575EB9E79A9AEBEFEE011
            A56E31191B1B0F1E3254C722537965D5F829C26BBE31BD7DFCA82C9562E70D6F
            BE7B96962188958DEDBACD5B55D8D4585759BF6D076D127F0E8E4EAFBEF92615
            A40A35B57573172FA5D205B177748E8D9BAA03EF8B34F63D52A6C325C6CEC189
            CA52A96E9E976863046191894AE9445F7DFD0D2D9EA7711326521182202FC940
            5ED264C84B2D9097D4AD7BE625E6F2B5EBCAD49661EC1D1DD76ED8A833677AEC
            9CD5CBDB97B64DA87B8FC653716AE01B184C8B11C4DCD2EA896755FC404827FB
            E6BB1F4CC4CF5A08E3EAD99B0A529D6D3B7651E94285470CB87BEF3E9DF91E85
            86862AD3C603C34ECDCF3CFA3815A752DD3C2F999999B17D4B9BC4D3844993A8
            94CEC20EC8271285F7D64DA50882BC244383F2524D6DDCECB9B4003E9097E420
            2F8100DD362FD5D4D6ED3978883646A8E0B0F0E75F7C894AD4720B962E533240
            DAD83B3CF2881A9F4879E299E7694942F907F5A5B2B4133B1ED296F0D7435F3F
            76E61C2A48753EFCF0A3A56B37D032849A143BF5E5575FA312B59C7F60106D95
            504646466ABAE1D6CDF352754DADB5F8C92501A2860D6F68E8D426F21A1B1BE7
            CC5F488BE7C9D8D8984A1104794906F29226435E6A81BCA46EDD362F310F9E79
            E88E4FFADED1B849536EDED2FA26EFCF3CFA98ADD0330909763AFEC9975F5371
            EAC14E22FD94BBC5C4F805875071DA66FED215B40D82F80404D6AAA13D3AF6A6
            1CBCEF082D43094B56ADBD7953EBBF47F3172FA1ED11CAD0C8F8DDF7D4D5158D
            E0BC6469A50BED89D7D5378C9B14439BC49395B57569790515D4291A1A1B6DED
            EC69F17CF4E8A15F585A4EA50882BC2403794993212FB5405E52B7EE9C97D8A9
            5E629AF0BE505B4C993E934AD44E7F9D3BD7AB0FEFEFA69C29B3E6A9E9A2B8B4
            BFCEFF63666E498B14CA4F151DB676B257DE7C4B5FB9BB7FCBD76CA0B254EDA7
            9F7FDE72B7B20D3F30771F3844256AA7A79F55F6FE273368E8482A4E0DBAF9FD
            2576805AB77E3D6D127FCB57AEA2823AC57DF7DD470BE6C9C0C0B00079498574
            202F8D1C3B0E79499A8D8383EEE52571FF4BC84B6AD49DF312F3D34F3F0F1E39
            9A3649093354DAEC5867FAF8D3CFBCFDFC683394B065EB562A51CDD66CB98B16
            A9042FBF002A4E1BBCF3FE87CA3CB6C40404879E3BFF3715A7066C0D83C3FBD1
            C294B063EF3D54A2B63974F888E01E845BE8E9E9A9B59F9F6E7E7F8911FCFC12
            B360F1322AA553BCF2EA6BB4609E7AF5F12A57EECD425E92A1517969FA5C21BB
            1779498E4EE625DC5F52B76E9E97983973855CAF696DF898316FBEF53615AA25
            76EFDBEFE4EC4C1B20143B4DDCBCE36E2A51FDCE9C7948D2E9BE923CBCBC4F69
            43FF3F4F3CFBBCAD8303ADB4508B57AEA1E2D4A3A9A9694ADC545A987266CC9D
            FFC4134F50B95A62C29458655A0F97609FEA31E3C65189EAA1CCFDA50A9D38DD
            323434ECD143606472F3F02C57F509705B9E7FFE798F3E5EB4609E22070E52F2
            563FF2920CE4254D86FA782D9097D40D7989D9B6F36EDA2AE5F807062D5DD1A9
            753694316CD4281313135A75258C1A3FA9AEBE53BB364A7DE08CB995152D5E09
            76F68E1363A751A11AE9D1A79EB6B6B5A5D5152AB4FF805FD5DF5DEF4B2FBDB4
            7CDD665AA4728243C3A6C4C651B99ACDC2C2C2C3B38FF28F413201C121EAEE22
            0C79A9AEBEDEC656F8839A4ECECE54909A3DFBEC73B448FE6C6D6DA914A19097
            64202F6932E4A516C84BEA86BCC4FCF3CF3F110306D18629C7C9D52D38440B1E
            8FE9D1A387325553A4CD5FB8880AED44CBD76FA4C52BC7C0C0C0DCC2E2D2A54B
            54AE2679E091471D5D5D6945853232323A9E7C924A54B3DF7EFFC3A597F0BE74
            A539BBBA393975D2B9A9602FBDFC8AF2B7952458E2EA3F600095AB3682F392A5
            95B56EE4A5868686ED3B77D356F1676A6A5AA1FE5B4C0545C5CE42BFF856B676
            E55535549050C84B3290973419F2520BE42575435E92D8B069B3A58DB217F225
            24AD72E7E4E450D11AE6FCBF17C60B6D244A8EBDA3F3B69DBBA9DCCEF5CCB3CF
            797AFBD07A286DD8E8F18F3FA3595D332D5EBECA5368851C69A3A22776663BC8
            53E2A6D18295C6228493935ABA6D55890F3EFDCCDB3F80D65539EC1C77EAD4A9
            54AE3A212F31F50D0DB45582AC5ABB9E0A529B759B84DFA71D373146F9BB94C8
            4B3290973419F2520BE42575435E6AD1CB433597C625A6CF9A73FF916354B4C6
            38169F38302A8A5651697B0E1DA172BBC289C4943E3E2A68A942A28F8F6FCCD4
            69B5756A7CDABE8392534E1A1919F7544555C9BEFD073EA49E9E4FDBB179D75E
            5ABCD2F4F47A6CDE797742523215AD19CE9E3D3B6DC64C25DBDF6FC162E1B1C4
            4EDA40E42586FDE4452A519B807D31376FD94265A9C1BEFDF72873D3F2E0FD2A
            3826232FC9D0A8BC14374B60FB783AF3059683BCD4027949DD9097A48D9F14A3
            AA0A364C407048CF9E3D0F1CB8974AEF3A4D4DB7A3A327989999295FBFAB45EC
            9C053FFDFC332DA08BA49C3A436BA31A7ACBD76E78E1952EEB38B5A9A92929ED
            F490E1A3687594F6F40B2F53D19D6BFA5C81FD6C2A347CEC782323A3B7DE7E87
            4AEF3AF50D8DA71F7A6462AC6A5AB690983025B6A1B1936E00B2D3AD5EFC7F85
            195DCA4BEC5B7632ED146D9850060606549C4ACD9D3B57708FBA0CCBDEAB56AF
            A6B29480BC244307F212D7FF52B5B2D5343593B0BC84F6F14000E42539F3972E
            A32D5491B1D193C3C2FBEDDADD35F5D69A6EDF1E3C382A28B8AF5F7028AD902A
            0486F6DBBD771F2DA34BADD9B495D649455CDC3D468C1A3D76AC7A5B2A6B6DED
            DA7523C68C55493B161233E72E3877FE3C95DEE9060E1946EBA1220B96AFF4F1
            F57DEAE9A769019DABBEA1C1C1C12172D060E51B0D97E6E2E2B662C54A5A86FA
            09CE4B56D63AD29E780B236363DA36410C0C0C7BF6EC4965A9C8B871E3A974A1
            BC7DFD55D2F48E527969C6FC45B43A7C202F75445535CB4BF368017C8C1C3B1E
            F797A4B1BC7401790978425E9273F3E6CD7131536823552766FAAC790B166CDF
            BE9D16A37E8D8D8D1191914B96AF506D52621C5DDD468E1A458BE96AAFBFFEFA
            CC858B69CD542724A2FF8AB5EB222222946C99B723E2E2E20EDC7F64D484C9B4
            6C55F0F10BD8BEFD2E5A4057F8F9D75FFD0203696D5467E9EAB553E2E26A3AB1
            DA647D7D839D9DDDBCC54B95EF28598E958D4D5050102DA653B0BC24AC956A6B
            1B1B1D3BDD1A133D81B64D287D7D7D67D5359777EAC107DD7A7952D142050707
            5371CA415E92A14979A9266ED61C5A001F83860E2B282AA652748BB0BCE4ECEA
            7EB4B3DA411280E5250157B69097D40D79A9B5279F7E76C0B091B49D2A357BC9
            8A871F7D2C2A2A4A7D0D07FFF4D34FAC705353D37D07EF0D0C0DA705AB8EAD9D
            434848082D4C332426258D8B89A3F55329BFA0BE474E24B2B390BAFA7A5A98EA
            B0AF9EBFBFFF89A4D4E16395BDAE2CC7C9D56DF2E4C9B498AE93F6E01957F75E
            B44EAAA3A7A7B76EF3B6E52B560C1E3C587D35D91A1B1BEB1A1A2C2D2DB7EFDE
            DBD344A9CE8215B2B4B6717373A3857516C179C9DCC252F74EB7D80789364F28
            1353B3871F7974E0C08154A22013264C183274A8A1A1B27DCAF50DEFA7AA7E1D
            90976468545E8A9D3E8B16C047BF01037FF8F9D7B2F28AD8D8587AA94BF5ECD9
            93FDFED1562947585E727076193B5ED94B261D515651B176DD3A5AD70E435ED2
            4CEC439BF4C0C3B4BBF9D0E1BCC4DC77E4E8E051636853552D6AF8C8BBEFB9F7
            FD0F3FB2B5B56D6C6C52FEB8D1D4D4C44EEF4243B9FB488F3FFBC28C790B8D7B
            F6942C4BB5CC2DADBCBCBC68A99A64CB96AD83868EA0B554B5DE3E7ECBD76CF8
            F9B7DFC3C3C3D909BA92EF172B8015E2E2E2F2F0934F7B7879D33254EADB1F7E
            A48575B563F1895E2A6A44AEB50151C3D21E7EF491471FD3D7D767BB54257702
            59390E0E0EDEDEDE4FBFF84A50DF70E54FA91562E7D9B4BCCE25382F999A99BD
            F8EA6B25A565363636F4525753FEB0E9EDAB9A4F6648DFF01E3D7A0888EEEC50
            F0D0430F0D19319A0A524E54541495AB34E425193A9097340DFBC25C2D28A7AD
            528EB0BCD49982220654D4F2AB1181BCA4999097DA72FF91A36354D4EE765BAC
            ACAC17AF58FDD6D90FACADAD69A9FCB1D3C4FFFDFCCBBA8D9B7DFDFCA95CF5B0
            B0B6F1F0F0A0A56A9E59B366F9FAABBE0298342323E3D1D1311F7DFE152D923F
            2727A7930F3F3E62FC44F6634A85AADA93CFBD989E9E4ECBD30049A969FE4121
            B472EA616965B360D9CA675E789116295478BF7E6B376FB77774A472D5836530
            963A68919D4B705ED24057F3953DDD8A8888A0B294C6DED3888183FFEFB7DFA9
            E88E19375165BF2F23C746B3F445E52A0D794906F292EAE9E9F907AAA69A8AE6
            E7A5BE91032B6A90977401F2525B9A6EDF3E72FCC4A8E889B4C16AE6D6CB63CE
            C2453BF6EE3B9194F2F2EB6F9EFFE75F5A0F59D76FDC7CEBBDF74F3DF4C8961D
            3BA74C9B3174F8080B4B153F56A1909D9373E7571FE22B6AC8109F80605A6335
            F30B0C5AB26AF5D1C4E4175F7DFDFFFEF8F3830F3EA09590555C527AF6C38F13
            D34E4F9D3DDFB8A70A9A086F5FFCC9D3DF7CF30D2D5B33B03C7F3C3129284CF5
            5543150A0DEF372E7AE2E66D771D4F4C7EF3DDB3651595B41E52EAEAEBBFFAF6
            FBA79F7FF16842D2FA4D5B6367CE5277A26B616D6B979B974FEBD1E974292F19
            1B1BD3562961CCD8682A4E4558700A0E0DDBB2FDAE2FBFFDBEF5D34DD535B5FB
            0FDEEB171CA2DAFB96ACB479F3E6D1325401794906F2923AF4F6F6A1AD528E36
            E4A501C84BBA81E5A5D487F0FC92622C32DD77E448F414B53C1B7347EC57505F
            9FEBFA569A6A7F683BC8DB2FC0DBDB9B768A661B367C78C420957530D541D26F
            0AFB959474582CD199EF170B4BEFBFFF3EED084DC245A684A481512A6E31AF23
            A49BB36B792F54D867002F26A6A6EEEEEEB453BA82382FA9A50A68E7333434A4
            AD52427D43838181BAEEF4769AE56BD6D2F6A808F2920CE42575F0F2F1A5AD52
            8EE6E7A5E0F0C88A9A5A5ADD8E415ED24CC84B77949296B674ED7ADAECEE67E0
            D0912AAC19DF0966CC98313A5A956DCD69852389C95F7CF105ED028DF4E433CF
            4D9A369356B7FB7171EFE5E0E040FBA28BB0BCE4E9E5432BA4E554D503D20367
            1EEAAAFCAC12817D43D3D2D268635404794906F2923AF4F652CD2558CDCF4B81
            A1E195C84B3A0179A9233EF9F4D313274FB303206D7CB7316DDEC2E93366D05E
            D01E9BB76C11D64D8596DA75CF21DA72CDF6F9575F2F5DD31D2F3DF4EAE5E9E2
            E2427BA1EBE8525ED2D7D7A7AD529A6F502755E255396B1BDB850B17D166A80E
            F2920CE42575E83EF7970243C390977483382F3D46BB9B8F6E9597245CDDDCEC
            9C9C68FB759D959DFD8E7B0E9E888FA78DD736C78E1F5FB176236D8CEE72E9E5
            79DF8924DA666D909B97BFE7E0215AFB6E404F4F6FFDE6AD972E5FA1EDEF522C
            2FF5D695BCA492FA781213264C90AE43AB2DF40D0C424343691B544AA9BC143B
            673EAD201F2FBC7596E6D73C1A9597A6E84A5EF20D08A4AD528EE6E7259FC020
            017909FDD56A20E4255E064645458D1C45BB40A745F41F40DBACCDF6DF7FC4CD
            B3376D922E9A141B479BAA551E7CEC89B0C8FEB40DBACBB38FF79AF51B699B35
            009797BC75242F191919D156A9424FF574C0A0566666EA6A955EA9BC1427282F
            3DF3DADB34BFE6415E5287EE737FC9CBD70F794937B0BC84F6F1783978EFA1A5
            EBD6BBF4F2A01DA173FCC46D85D1D66ABF25CB5618EA62454A766C544913615D
            E55842E2CC058BA4DB63D0253DD886E9EBA79D3A4D5BAB1974292F5DC95571FF
            B9B1B1B1CA771ADB69A227AAB1436AE42519C84BEAD07DF2526F5F7FE425DD80
            BC24CCAA0D1BD5DD4F4BE7B377749ABB74F9FCF9F3692375457070F0A8E88946
            5A78095921030383FE5143070C1C489BA7CD4242C31C34FBC74E002B1B9B9869
            9AF8D49F382FF9D25A6A39D5DE5F92381E9FD0250D90F2B560C9725A63F5405E
            9281BCA40EDDA7BD873E3EFE95D5C84BBA007949B0050B174E9FBFC0C2CA9AF6
            88F63B9C904CDBA68BE62C5C4ADBA9E5662E58489BA413162C5A3C6A7CB46EDC
            68923C06F3E853CFD0B66918E4A53B3A74F8082D4023B138B768D90A5A57B541
            5E9281BCA40EDD272F79B3BC84FB4B3A01794949C793D30C0C0CD9B191F68B16
            727076DEB06D276D8F4ED3D7D71F1035544B9B0F66AB2DE96C943646B72C5ABE
            82BD3B922DD552F68E8E4B56ADA1EDD1482C2F79F9FAD1EA6A3915B6F720E7D8
            8904CD3C44B0B074F4D8715A4B75425E9281BCA40EC84BED405ED24CC84B2A71
            D7BE83B45FB40A3BA4078686959496D166740F0F3DF6046DBFF6303232DA73F0
            3EDA001DB573E7CEE9F316D0066B1596F4060D1D4E9BA1C190973AE8CF3FFFD2
            B44B606E9E9E969696B47E6A86BC240379491DBA4F5E42FB783A03794985566D
            DC4A7B471B04F40DFBF2BBEF69D5BB9F655AD2DAB8BE81C1E8F11369A5BB81B0
            B0B0990B96D0C66B3C3D3DBDC84151EFBCFB2EADBD666379C9DB2F80565DCBA9
            352F490C19368216D6D5A64CEFD4C7E1909764202FA943F769EF01794967202F
            A9DC965D7B34B9C6173BC38B9931FB9B6E9C94A4AD5ABBC149530FB6EC9D9A14
            D7A9E7499AC3C2C262DE9295B42334127B77662F5AFAC20B2FD01A6B03E425BE
            9E7EE639F646D322BB82BE81C199471EA3B5E92C5D90979E78F1559A5FF3E494
            560AF8456779A90C79A92D7A7A57730B69AB9473393D47C3F3927F70DFCA9A3A
            5ADD8EB99A918DBCA48104E7A5D11326E517975229D04A62DA29FF9030DA599A
            811DF377EC3BF8EDB7DFD22A825849494962EA496B5B3BDA4D9A61E18AD51F7F
            F209AD6277A5AFAF7FEFD1043B2767DA299AC1C2CAFA6872DA891327682DB507
            CB4B3EFEC84BBC8D183D8696DA890C8D8CEE3B7CACD3EAE049532A2FCD5DB68A
            B6808F17DF7887E6D73C5965D5C63D4D69453B8CFDDC16975750112AC2F252CC
            D419B400ADC6E5A522DA2AE55CC9CC73F1D0E8DE5D42FA0FACE09B976E65F6E2
            9F97DC3C7AFF7B0379498D585E4A38F900ED6E3EA2E366E697945329D04A5353
            93AFAFEF53CF3CBB76EB8EAE3DE13334325EB169DBD0A143D9DF0D8D8DB47E20
            A5B1B1919D7E6DDAB479D3AEBD66169692FDD625868D9D10D97F00FB63FFFEFD
            B472DD1BFBC4F6EAD5EBD9975E9E3E77BE89A9B9642F75092B5BDB555BEE7271
            71B1B2B2D2D2EF113BDDF2F442FB78BC353434B225F6F2F0D0D7E7DA3F54B79E
            2626CB96AF34353565BFCEB4069D4BA9BC347D919076485F78EB7D9A5FF3A497
            D5DA38F1BE83C1225651998AF3526575EDCC45CB6901DA4C4FAFC7E53CD55C6E
            FFFB56AEAB872795AB9122868D2AE799972EDEC8F0E27F65CBCEC5E5FCB5742A
            02D4809DD6273FF808ED6E3EE2162C435EEA88DABA7A7682357DF69C4D3BF738
            B9B8D2EE533F0B2BABD98B97989898B0DFDD9A5A7EDFD66E8BBD59E6E6E65EDE
            DEF357ADB57574A25DA97E7EC1A1FBEF3F36392666CA9429D1D1D1B436D08C1D
            A66AEAEAF4F5F50FDC7778E5C62DB68E9D7701C2CDDD738EF80C90C536B60EB4
            42DAA9B2A636B0AF66DDF416EC6A6E67D76E686C6C323636B6B0B0B0B4B2A195
            50351737F7418306B345B00F3C2DB52B289597D66FDC445BC3C7AFFFF71BCDAF
            79EA1A9BDCDDDD69453BCCDADA5AE597555880DEBA6D1B2D409BB12F524DBD6A
            764E4D5DBDB78F4677C21D3D6122DF2B1FEC8C2D343494E6EF304F4FCF6A9CEA
            A9D9D90F3EA4DDCDC7A6CD5BEB1B70B38287EA9A5A76CAE5EBEBF7D4CBAFCF5C
            B82C303C42C04DFEF605F40D9DB774C5F19434F677EFDEBD2BAA545C7DBAFBA8
            A8AAF6F0F0303232BAE7C8898953A7BBB8ABFE0216CB48B3E62F7CFCD917FA78
            790D1B368C45355A36B4ABAABAC6D2D232664A6CF2030FB3B7C6D5A337ED5015
            3132EED9B75FE492D5EBF6DF7B3FFBCF7EFDFAA59E3C49CBD672EC577BF8084D
            69C34049B52A3ADDE28B251976F26C6B6BBB6AE366276717E51BC1670799A123
            C7D88AEB03B3C30E2DA64B29959700000054A5A2BAA6A4B2DA4D7CD16ADBDEFD
            2B376E898E9D16121169EFE864607087766CF5F4F40C8D8CDD3D7A470C1A3269
            DA8C6D77EF9B3D9F6B85D9C4C4A4B4B2AAB2BA869601AAD0D0D8585E593D68D0
            20B68777ECDDB775CFFEE90B170D1D3BDE2FA46F4F1333F11B72678646461EBD
            BD060F1D3E7FC9B2798BB99B15A6A6A6A52CCED6E0CD128E9DB99657560D1D4A
            1D6AED3E78DFFCE5ABA3E3A6F68DE86FEFE4DC91C7F48D8D7BBAB8BA8545F49F
            1813B7F9AEDDBEFEFEEC45175757F63DAAAEE5D7A0117443ECC8606565C53E33
            D366CCB2B57730323666DFF4763E786C540F7DFD9E26261616964161FD242FB2
            F45559AD1131A905F212000068A2DABABAD2F2CA82D2F2C2B2CAE28A6A4B4BAB
            B6DAE3313232727070282EAF2E2CAD282C2D2FABA8AAABC77D894E5555535B5C
            51595056E1EBE7C7DE0E7A63DA606060606E6EEED9BB7761715949597915D2AC
            DA141717B3B7A694BD35EC7B545EC5BE26262626F436C8625F2EF6BEB073D6A2
            F2CAC292B222F6C65454D6E1FE1E28817D88D8674932B04F57EB03387B913B68
            8B27282A2D4F4C4AA239350FF21200000000008062C84B0000000000008A212F
            0100000000002886BC040000000000A018F21200000000008062C84B00000000
            00008A212F0100000000002886BC040000000000A018F21200000000008062C8
            4B0000000000008A212F0100000000002886BC040000000000A018F212000000
            00008062C84B0000000000008A212F0100000000002886BC040000000000A018
            F21200000000008062C84B0000000000008A212F0100000000002886BC040000
            000000A018F21200000000008062C84B0000000000008A212F01000000000028
            86BC040000000000A018F21200000000008062C84B0000000000008A212F0100
            000000002886BC040000000000A018F21200000000008062C84B000000000000
            8A212F0100000000002886BC040000000000A018F21200000000008062C84B00
            00000000008A212F0100000000002886BC040000000000A018F2120000000000
            8062C84B0000000000008A212F0100000000002886BC040000000000A018F212
            00000000008062C84B0000000000008A212F0100000000002886BC0400000000
            00A018F21200000000008062C84B0000000000008A212F0100000000002886BC
            040000000000A018F21200000000008062C84B0000000000008A212F01000000
            00002886BC040000000000A018F21200000000008062C84B0000000000008A21
            2F0100000000002886BC040000000000A018F21200000000008062C84B000000
            0000C029AAACF933A330A7B492FE1B90970000000000BAB99ABAFAECA28A84B3
            7F2C7DF9D7FBBFBA78B30479E93FC84B0000000000DD54436363794DDDEF37F2
            EFFEE48A28F1FF44C9BF6D7EFDB7AADA7A1A0DC84B0000000000DD53755DC35F
            37F30F7C787ED5473745A72E881EB8244AFBF7D05B7F343635D11480BC040000
            0000D0AD3434365ECD2C7CF5FB8BA7BEB8B8EEC39BA2F8F3A2C42BA2E4ABA207
            AF8B4E5F3CF1F6EF341D88212F01000000007417B5F50D7FDFCCDFF6DA79D189
            F3A2E3174547AE880E5F171DBF253A714374F2BACD03E79EFDF26F9A14C49097
            0000000000745F436363667EE9C7E732E6BE7645147F5194724B9490293A9129
            8ACF1525E48812D2458957767C7C3D1F8DE3C9425E0200000000D0654D4DB7CB
            2A6B7FB9921BFBECBFA213FF88E22F8BE26F8A12B34409D9A2C41C5122FB375B
            147F5D147F69FF8797CA2A6B683610435E0200000000D0659905651FFC9D33EA
            992B7A27AE8A4EE68852B24429D9A2940251521EF76F4A2EF7CAF12BA2F80B47
            3EF8A7BAAE81660331E4250000000000DD545BD77031BB78D493E72C12FF3538
            7E599494C145A3C49BA2C44C2E2C25E470FF26B1EC942D3A7A51947831F9C3BF
            EB1B1A696610435E0200000000D0354D4D4D7925955F5FC91FF2E4DF06272E88
            4EDC14C5DFE2F21237DCE202526A21DD5F4ACE11A5668B8E5C14255D7CF85334
            F6200F79090000000040A7E49754FE7EA360C8833F7B3D7A59EFC4452E2C25E5
            8A92D990CDDD5F4ACD12A51588520A4589E2BCC4DD5FCAE2EE2F25FDFBCC97FF
            5011D00C79090000000040473436369554D4BCF25B56E413974587FF16C55F13
            A5E58B52F3B8B09494C7B5EE9094298E4CB9A2845C517C9628455C1F8FBD78FC
            92E8C86FCF7E718E0A8266C84B0000000000BAA0A1B1F1FFAEE64E7CEC8FA047
            AE898E5D15C567720DDF9D2AE06ADF256772F5EEB88165A44C2E41B1BCC4E2D3
            A97CAEBD87A40CD189CBD39E3D7FFE7A2E9505CD90970000000000B45E554DDD
            47E7D2473D715E94745374F486E878A628A940949C2F4ACC1025DF12A5A4D36D
            A5941CD1C96CD1C97CF1C34BF9A2D3855CC3E28999A2F82B0F7E7DBDA6AE9E8A
            8366C84B00000000005AACA9E9764159D5EBBFDD1CF4F44551D255517CBA283E
            479498CFF5459B902E3A714394725374B2252FE5724D8A9F943CCE942F4ACDE7
            7AAD4DCA6179E9B1AF2FA371BCD690970000000000B4584651C5233FDEECFFCC
            359679B85094942B4ACC151DCF129DB8258ABF214A10E7A5B40CAE113C2E2CE5
            8A5273B8BB4CC939E229B3B9E0C4FE33FEF24BDF5F66D10BE4202F0100000000
            689FC6A6A6BAFA860F7EBB7ED70757829EC910F7AA942EAE6827CE4B0939A284
            6C713F4BE95C7DBC9399FFE525AECB5A495E6203CB4BE221FECAEB3F5CA6A241
            0AF212000000008096A96F68CC2E2A7FEDD75B210FFF234ABCCED5A94B143F95
            C435DE90CD05A114715BE129EC15F64736D78638CB486C6C6AF3FD25360DD75C
            1E0B4B59EC6F9707AE7FF9D74D2A1DA4202F0100000000689386C6A6EB39254F
            FC2FDDF3E1AB5C8DBB13E2A61D4E168A1BBBCBE69ABF4B6689A8489452221E0A
            C535EEB2C49D2F49F292B8C3252E56895B124F62A372B77C969F5950460B0029
            C84B00000000005AA3BEA1F15266D1133F67B89FB92C4AB8C955BD8B2F101D67
            49295FF420FBF7A6E86406770729B558945C261E4AC59DD5B21095F55F5EE2EE
            296573B7A4B80A7B5C2F4CAB3FCCCD2DA9A4658014E4250000000000EDD0D8D4
            F4EBD5DC877FCE763A7D4194748D6B0AEF184B3EA55C283A96C93DBF7426876B
            DAE1248B4085E2A4542A4A2CE69A0E973CA4249F97D82C92BC94BFFE6C7A5E05
            1A135700790900000000400B54D6D4FE703927ED7F398E67D2B9F6C113AF726D
            85734D871788524B4569A5E2A795B2446999E2D61DC42D8627E58B12F3B809D8
            1FC979E2679972C475F3B2B89B4B0999E2079FD87FE66D79FF563EF29222C84B
            00000000005AE087CBD9F6493F9B9EBAA9979CCDB57A9774936BE98E6B3A3C9B
            4B44C9855CFB0DA7F2456939A2B42CF14D24718BE14979A2A4426E2CF76FBEB8
            AA9E547D3C495E4ACCDAF9C18DC24AE4250590970000000000345A5159D55757
            0A1EFC395BFFF8DFA2B46C512A8B40E2C0437D28B1FF6C1EB89B48E2E6EFA8B9
            F09651F95C9B10EC5FAE4A5E1E77F7896B222F5B149F2D3A91218ABF72E4D3AB
            A5D5C84B0A202F010000000068AEDABA8677FFCCF04CFBD3E5CC75BDD40CEE21
            25EEFE52CBBDA38E0FE2C8945CC83DDAC4452696A9585ECAE5F2D2F18B895F5C
            29AF415E5200790900000000404355D5D4BDF4CB4DBFB4DF44099745A7734409
            B7B8679658644A6491492E0E7564C81725178852D990CBF5C8949C4579E9D885
            942FAF54D4222F2980BC0400000000A089AA6BEB5FF8DF0DDF87FE16255DE59E
            56E2EAE065722D83B3C894C0FE96CB421D1BB84798244F31898B6ACE4B27BFBC
            5A81FB4B8A202F0100000000689C9ABAFA177FBC1EF8C805AE4BA5941C2ED524
            E572CD3924668A1224F797F8D6C763D3E7720F38515ECA12E72556723ACB4B69
            5F5E415E52087909000000004083343636D5D635BCFCBFEB210FFF2B4ABACED5
            9D4BCA179D2A15A5148912B245692CF9883B4D12929772B846C665F252B6E8C4
            2DD1F10BA7BE425E520C790900000000405334353555D7D6BFF2D3F5BE8FFE2D
            3A795D949CC1B5749756223A53258A2F101DCD10A5895B6BE09ABF938B43771A
            1273B906C7B9BC246EEC81EB85A9F9FE52FCA507BFBE5A59DB402B0152909700
            000000003482242CBDF1F38D80337F8BD2AE89D26E703D299D14279C049679C4
            7D2825E48B4E958852D9DFB271E88E03E5A51C71630FD9CD7949FCFC52FCA5D3
            5F5FAB447B0F8A202F01000000006884DABA86F77E4DF749FE53147F59947A53
            74EA96282D5D949A213A7E834B3BA905A2E422D1A90A514A31D7CC1DD73E78AB
            50D4CEA0202F6571312C3E439470F9CCF7372AAA6B693D400AF2120000000040
            D76B6C6CFAFA7C669FA4BF44092C1DDD129DCCE02253C26551C2155182B8713C
            AE2FDA2251120B4BC5E27B4D82F25292B8375BEEF9251699C44F4625648A92AE
            ED7AE79FCC82525A159082BC0400000000D0C51A1A9BB20A2B7C8EFF4F74E23A
            D7021E0B332733458957450997B8BC947893BB17942CBEBFC425A502F92CD491
            41262FE58AABF935E725B6A09D1F7DF5C7555A1B9082BC0400000000D0C5AE64
            163DFF7F997DCE5CE6FAA23D99CFDD4D8ABF214ABE214A64AF5CE35E4C66D986
            C5241699C475EAE4B2504706CA4BB9A294BCFFF2526221D7E61E8B64FBBEFEE1
            EF1BB4362005790900000000A02BD5D6D5BFF657B64BEA39D1D17FB93B4B492C
            C0648892D2450957C53DD5DEE26E0A718147725B299B6BA721994D261B87EE38
            B4CE4B6CE01A90C816C55F111DFAE187BF6FD20A8114E4250000000080AEF4E3
            953CF7845FF48EFF233A7185CB4227F3C535E55864BA294A66618945A342EEB1
            A5C44251621E57318F8D129C9724ED894BC2526A3E576C428E28FE9AE8E82FC8
            4B0A212F01000000007481A6A6A69ADAFA0B19451E89BF888E9C131DBDC8A5A3
            93D9A2946CD149F12DA0C44C71586219A9B98D079676B89B4B82EE2F7183242F
            B13C962F5E443E572CCB4B09D744C77FFBEE3CEAE32980BC0400000000D0357E
            BF9CE393F287E8FEBF44C72E884EA68B526E8892D345A7F3C48F3089C34C7C21
            775B29A558945A224A2D12DF77CA12872871CD3AF938D4FE2029335F9452C085
            A534B69442515229D7A478E275D189DF3FFFE31AAD1648415E0200000000E802
            4565558F7C9F293A725974F812776729F98628F596E8815CD1E97CD169968E4A
            45F145A2F8522ED2A4B0FF2C16A51572392A3987BB2394C8372CE571CD9173FF
            8AD3D7C922519AF84613777F2997CB4BF17F9EFDE50AAD1948415E0200000000
            E86CB5750D1FFF95E5FFE84DD191EBA213B7B83A788919DCBF6979DCF345A945
            5CAA4928102516714332FB4F71253AF62FCB3C02C212D7CC83B819F194022E80
            25B10273B8C5B110C555EDBB254AF8FBB51F2ED1CA8114E4250000000080CEF6
            F5F9F4C14FFC2B3A7EB9B97E1D8B40D28324E448D251F31F4A0DB9E23E9DB2B8
            BC94502E8A2F1125B2B094C50D296CC810255E7CEEDB8B4D4DB47AD002790900
            000000A0539555D6DCFFF975D1F1BFB9BC949A43CD85AB7760792993EB0337B9
            4094582E4A2C15B7FDD09C97588E4AB8F4F05797EAEA1B6915A119F212000000
            0040E7A9AB6FF8E08FF481CF5DE7DA7848BCC1F545DB39792925938B4C2C2F25
            958B924BB9AA7DC9925B4C2C4765894E5C4CF9FA7A554D1DAD2534435E020000
            0000E83CDFFC9339EED90BA2237F8BE2AF73ADE1C5DFECBCBCC486641693CAC4
            79A948DC024436D79B13CB51C72FC6BD74E19F9B79B496D00C7909A07B29ADAC
            2AABAA29ADAC2EADAC29A9AECF2FAFAEAEABA771000000A066176E154C7BF24F
            51D23551C22DD1B1EB5C8049CCE88CBCC475DC24A97DC7825311D7E05E4A3197
            9D1273B85E9E585E8ABF284A3AF7DC97E76945A119F212701A9B9AAA6BEBAA6A
            6AAB6B6AAB6A6A6AEB7102AD839A9A9A76EDDEDDDBD7CFD4C2C2DED9C5C9DDC3
            DEC5FDE37FB2B28A2B680A00000050A7C6C6A6BB5FF94D947C5374EC06175452
            585C616129AB13F352A6B895BC42AEB1F25416990AC44D938B6BE5255C11A55E
            78E28B7FD80903AD2E88212FC1ED86C6C60D5BB7CF59B23C6ED69C2933674D9D
            B760CCA4C9B6B6B6341A74C5AFBFFEDFC469334452F4F5F56F1696D168000000
            50B3F3370BA63E77495C012F5F9452C875177B4CDC9278E7D4C74B12E7A2D46C
            AE5DF2D462514AA928A990F25252A628E9A628F152FC07E76BEB1B6875410C79
            096E1FB8EF88B995159D4137B3B2B51B33660C4D01DAAFA9A9E9A5D75EA777B7
            D9B1E4541A0D0000006AD6D0D8B4F4A99F44272E71D1E5A438AB241570B77DB8
            18D35979890D2939A293795C7FB5A9A55CDFB5096C145B7AA6F849AA8BF7BCF7
            4F59359A7C9081BCD4DDFDF2CB2F2E6EBDE8F4595678FF81341168BF84C4A4DE
            7D7CE8AD15DB7EF71E1A07000000EA7725AF6CD2B3FF88DB78C8E7824A0A4B2C
            2C32E5754A5862432E771F29314B362F15897B7662AF14702B76ECC2D2776FA4
            17A0EE890CE4A5EE2E3C72109D3E8B4491FD072C58BA94FE436CD5864D8DA8C3
            AAFDEA1B1AD66FDA466FAAD8AA0D1B3FFDF4531A0D0000006A565C5EF5C5C5DC
            512FA58B4E668B1F5B622925579C94D8BF72C1464D83382F2588EF2FA5E58AD2
            C455F25AF2524AAE28215D94787DE1FB9917328A68A5410C79A95B1B357E129D
            3E8B442E6EEE8F3FF1E4FBEFBF3F65E61C7A4924EAD1A3475159394D0D5A6BD7
            DD7B2CACACE94D1589E62D5EFAE24B2FD13800000050BFABB9A5D35EB9689C76
            83CB4B2C9F708F0C8987E47CD1C9E256D9461D83E4FE12CB4B2C2CE5894E8A1F
            A04A2EE056801B256E252F25D3F4D4D5840FFE6E6CC4E5F2FF202F755FE7AE65
            E81B184A4EA05D3D7ADFB58B6A673DF3C28B21E19192D7F5F4F4DEFFEB5A0D1E
            FBD36695D53533172F93BCA1EC1D9D3A7BFE0B2FBE48E300000040FD2A6BEA16
            3DFF5BCFA47F4509D7C52D2B8823538A38BAA474455E6261E9244B4A05E26627
            72B967A8B8561FD8704B947C65D77B17CBAA6A69D50179A93B2BADAC4E7DF0A1
            5E1E1EEC2C7A7CF48486C646C9EB4D4D4D1B366C642FF6E8D1C3C4C4A4B0A61E
            55F2B41A7B67EFDEB7BFE50D65F1894680EE3A927CD2DDCB27627094975F4048
            BFC86BD9E87C1000A0CB54D5D4FD9D5912F1F0DFA2F86BA2840CEE09A2E46CAE
            913A6A168FA594DC56D9461D83F826125B5C6A1ED72E5F6ABEB836600EF72F8B
            4CF1E27538912E4AB8E27AF2DCC31F9FA3B55785BFF24BAFE715D37F6821EDCB
            4B75F50D15552A3BE1ABA9ABAFAAEDEC005D515D535583D4AE2C96EBAAEBD07E
            4BD7AB6F6828ABACA2FFD015F5F50DC565E5DADB01C5D20D9BB9DB8962E69656
            DBF7DC4323542A27BF30A7A0B0A0A4B4A4A2B2BE812EB874AD8AAAEADCA292BC
            A2928292B29A5A1C1F004023B073D7652FFD6D997295EB6749D21A1E4B4AA9E2
            AE6325379A123AA5BD076ED1E274D49297B8F5C9A2DB5CF1EC3F8BB8BB4F0937
            448997B63DFF33ADBD2AFC989EFFC185CCEF6E16DD28D0CADF56F5E6A5C52B56
            393A394F8E8DDD7AD7AE59F316B8F7F2B8995B42E3F8889D3AC3CADA86FDF0BB
            B8B907F40DF7E8E31519359495CC9D0A5858DC77E4184DD731C1217DC5671122
            0B2B2B330B8B9E26266EBDBD24AFF4E8D163D3E6CD345D1BAA6BEB8E26A60E1E
            3A62F0D06183870C0D0B8F9832757A41497B0FF9B8B8B82C58BA52B288311326
            F51B18153964E8D8C95324AF8C1C3BBEE5DE8EB4C6C6A6F4DCC2ABD9C5D7B38B
            868F1A3D367AE2C49829D7B2F3E586EB6DFCCB0636FDA871E31F7FF645C97903
            5B4A6641F1E5BCB26B59C5FE8141EEBD7A2D5CB27CD8A851812121D772728242
            FAFAFA077878F6F1F50BBC96CD965BE81718E41710D8AB572F7FFF406F1F3F6F
            3FFF95EB36B4243DF6E5DFB0795B2F8FDEDE3E3E7DBCBCD804D7728B6FE516B4
            7F338A8DCD2F2EB99A557035BBE05A4E41405088B38BEBAE8E35D4565B573F7B
            DE7CB6C7F4F4F4FA0D8EEAE3E7EF171CE2E517C05E313030E8E5E1F9CDB7DFD2
            A46D604B67E75257738AAEE5145ECBCE0B8F8864DBBE6BDF3DD51D8BAF7DFA78
            E9EBEB1B19195DCFCCBD9695C7CAB999ABEC0391A515959733F2AEE5954AF6F9
            B5AC02F6F6DD10BF89D7B3F36E64E6B17FC543F32BEC9DCDCABBC65680FD674E
            E15536E4165FCD2A2C2C2965A5B17FAF66E65D631B985DC0FD91997B3D8B9B85
            0D573372D87FDEC8CCBD95957F3323EF6646C1F58CFCEB59F957D9A8ACDCEB39
            39D7720B2E67E6169676E871B5982971E20FAFC8D9CDBD67CF9E868686169696
            92579819B366D3746D6067D857D8BAB14DC8CABBCE969E5B78252B8FED0A1ADD
            0616CC96AC58EDE2EAEAD9BBB75F40C0F5DCD2AB39F217AB8ACB2B2EB3B786FB
            E2E473EF726EC9E58CFC92F23B942C91987ACAC3D393ADFFB031E342C2FAF58D
            88881C1C25D9226B1BDBC79E7A96A6E3AFBCB2FA7A5E716070C8F235EB566FD8
            1CDC37D4CDCDE38E871A65CC5EB25CB2E6126B36AA7859EC2B3364C448774F4F
            7776C4080C621F83F43CC5DF85E292D2F4EC9C6BE919D7D3B3AE676465E6E5B3
            43078DEBB0A2D232F6E9BD9A99733533FB5A46564E7E416575358D9315D6AFBF
            87978FA3A3B3ADBD4378FF418F3CF90C8D5005B6D599B9F9D732B2D9B6DCCCC8
            CACECBA7119DABA6B6362BBF80AD063B145CCFCCC9CC2B605F0D1AD731EC207C
            8DDB993957B37258397945C5F55A52E99ABDFB6CCDAF6466B3A3D6AD9CBC62FE
            8FD7161697DC60B36764B3CDCFC8C9AFAAE17DF9F5E3CFBE48CFCEBD768B7D9E
            736FB0BD57A8C597CCA1D3EC7EE51793E37F8B4EDCE2EE2325B3DCC2228A7860
            718505152EB774CAFD2599BC54244A612F668A92329AF352A12881BDC8D6F096
            28E9CAAA97CFA9B04ADEADA2F25567FFEDFFD43FE31EFEF5C4FB7F57D668D9F5
            2C35E6A5479E7C3A38821E8369A6E7E8E2F6F4333C4E3B264C8A61B3D9D93B4A
            E657C8D3C7775C4C6C44FF01344FDB1C9D9CD8F4EC6C5B32A3421696D61EBDBD
            FA8686D23CADB013EEC933E6B229D9A9B3A42876AEF0E48BAFD36859BFFDFEA7
            A5B86B231777AEDA9B42463D7BC64C9D3165EA8CB31F7E4CB389D5D5D79F7CEC
            594343A31EFAFA34A938D1B1FF6C67904CDF32B059662D5ACA7E1D5981B5F5F5
            EB76DCAD6F602079BD0557668F1EF41F6246C6C66C32FA0F2903878FCA2DE6CE
            CB99F2AAEAE8D86934428C15C2CE511E79F471C9040AB1CCB663CF3E030343E9
            359CB778298D6EC333CF3C6367EF606BE7602E7552DE5A58E4007B07C7E75F6C
            B32503765671F05842F31ED0936CF5C4A9D30B4BEEDC6EE6B2E52BD83B2E5950
            0BF6019875A76CD0BEABB7B2C6C6C4B135B1B2B635EED95332B005B5467B8C7B
            FFF5D934EC8D6683714F53530B0B6B7BFB2F7FF8997D605E7FFB3D1FFF40360D
            1BC53693DB52596C85251F5A46F28AF494C1FDFAFF753D9DD64C91A953A77A79
            7BB379D93A480A51C8C0907B2E6ECCD871345B2B3BF7ECB7175FEF90AC03FBC3
            D0C82866E62C1ADD06963A068F18C52DA099BDB3CB175F7C41A3C56EE6E4A53E
            F7B2A9B9B98797B7939B3BDBD82D7B0F5EBA9949A3DB306FC162565A60305D49
            512820A4AFA797F74EFE8DB057D7D62D5F2FB9DB2373E499BD608980E4D0410B
            96D1051A89351B36D2081579EEC597256F9C047BC75B5F333A74F4181B3572CC
            7817377713131336BDA5B50D7B5F868D1AEBE5EDFBC22BAFD274ED7276711935
            61524878A4ADA3A3B189094BE6EC20C00273DF7E11B13367AF59B79EA66B3630
            6A88649524C222FBD308E58C8D9E60666E3168E87047271703F101C4DCC2C2DD
            C33372E0606767E7D7DF7883A653A4B2BA66F9FA4D0BD7AE9FBF7CD5ECC54B67
            2E5C3C73E1A219F3E64B0FB3172F99BF7CC582556B566CDEFAD0732F2BBC82C6
            249E4C3332328A9D3D2FBCFF0017F75E360E8E7D7C7CC3FA0F9A3C63968F7FC0
            D90F3FA2E9DA161A161E1C16EEE9E3676A6621D910F687AB874760DFD0B11326
            6FD8B889A653A7FDF71C889D3E6BD8987123A2278D18171D3363D65D77EFA571
            6D603F5E43478C62879DF081839CDD7AD939385ADBD87907048E8C9E3463FE82
            7B0E1FA5E9DAC54E0022070F66BBCEBD771F7688609F46FFC0906123C70C1E36
            7272EC549AA85D6B376C621FAAD07E91AEEEBDD8AF243BBCD8D9D97BFBFA4D88
            9DC6FE5EBD6E034D0720ABB4B2C6E9F037A2E39745F12C20158A12594AC9E29A
            7C4865FF99C98596D4025102CB2D52C1464D03D70A5F2E97884E1688F3128B4F
            E9A2A45BE2F096CB85A5E3F9DCC35429B744F197A6BD76FD7A1E9DF229AFB6BE
            61E0C9EF4527FE119DB8607DF2E2E14F2E17952BBEECA599D4989722657FB75A
            2C5BD3A1634AD3EDDBECD788FD1ED06C7762656BBF6AD3569AB9154B4B4BF643
            4B937600CB309362E368665919B9F9DE7EFE345DB383F71FA7D1523EFCF4F3D9
            8B649AE76EDF94D90B1F7BE6399A59FC0BB1E39EFB699C12FC8383B3C4D741D9
            795BDC1CEEFE8C60EE7DBC728B295A94945784450EA41152868D1E9F90902099
            A6B58686C6156B37D0A4CD62A6CDA0D18AF8FAF9450C1A4C93764078E4C0A933
            662ABCE0CA4E4F576FDE4AD33563275E05CD21B01D9652EDCB490B080CA22904
            B97423C3C6D696CA52C213CFBE58555DF3C893CFD07F0B626266FEC78D36A385
            999999E4A66E07B130173170D0942953687E299BB6EDA089A4B0CC76CFA1FB69
            0A458A4ACBFBF8FAD1D4CDBEFFFE7B1A2DC6F2D2F071E3689C183B31FAFBEA0D
            1ADD4A7048C8B889931C9D5D68EA3BF10B085AB561D3D1630ABEEF6D993D771E
            3BD1A7F9A5840F1E5AD0B1BB7902CC5DD2DCC287D8CA35F2B942195F7DFDCDD4
            D93247927B8F9E6890FAC6C5B1603D7396AF3F77EFB72DFDA386CC5BBA7CDDFA
            F656CCD5CD9D05699A41116FFF00769EFAFCF32FD00CB76FBFF8D24B8ECE329F
            D2479E7C9AC6091217173765FACCF6AFD90D881A3A665C745BB7D63FFDEE7B9A
            AE63C2064735B42A6A35B3716378E4009A489151D113162D5F51D3462DE5575E
            7965FE92652C1DD1D48A78F6F162D3BCFA6A87A2AC60632751DD8A16FD060CA2
            718AAC59B366DCE429A6E66DAE39FB616269FC85975EA6195A61DFC1B839F3F4
            642F0B4A7376759F3A67EE9C79F3698656D8F903FB5CB979F6A619147175F318
            337E42FF0E5CBA856EA5A9A9E9CF5B457D4E9F131DBFCA75B5945A2A8A2FE06E
            F29CCC11E72536886FF870514A36DBA86B10E7256E4DC4F797B8A4C4325B06B7
            26F1922A79F9A254B63E57BC9EB8FEC4B757683354E1C8D973CE0F5CE1C258CA
            2DB3E47FF77D72F94A6E694D9D76DCDC56575E6267AB0E4E8A4F412C2CAD69A2
            B6B1D9FD028368063E36EF5270996AC89021C63D7BD2143C511152D2B3737D03
            E4CF03F6EE3F44A39BCD9E3BD7DACE9E46F3E1E6E62629819DDCEF3D9A40AF2A
            2134222233977BDABBBAA676F2F459F4AA207E21E179CD57918BCBCAC3E5EF1F
            92A1C347B455BB83E5A525ABD6D274CD62A7B799975C5DDDDAFF8157889D42B1
            F386D61564EBEAEBD76DDD4E13358B181C957FA7BCF4F1C71FB332690659EC77
            9A2612E4727A562F2FAA0EAA8CE75E7983EDDB279F7B494FAFCD73823BB2B2B5
            FFEBBAE2BC6461C1FB5D90605FE4EDDBB75329CDF6DE7B48E1FEB4B4B23970E0
            004DD44A7E7189B7B8FAA5341AD7EC464EEE30D9BCE41B10F8CFD5EB345A5644
            64A4938B2B4DC7C7CC454B3EFDEC332AE54E36EFD84DB3B512141C4213A9DA1C
            D9BCB46E8BFC5BA08CC32712A9DC667F9D3B4FE36EDF7EE0C107070D1F4923EE
            841D916AEBEB694E298F3EFAD8BC25CB5984A6E9DA153D25EE8F3FFEA0396FDF
            0E1B20132A5C3D3C69047F2CCE0586855341EDD2D737981437B575F3BB0D8D8D
            CFBF739626EA9891D1D172F7972AAA6A26C6C9DCCC6FC7D459735A3FB8F5CEBB
            EFB253799AE24E62672875CFBC7D5BB6EFA2C54899366B2E8D6E65DEBC7923A3
            3BB4E633162D3DFBFE87345BB3C6C6C6A933677AFAF8D244ED0A0C0DDBB9EB6E
            9A53CAC041833A7EBDB58F8FDF96AD6D5EBA856EA8A4BC7AF74797AD4F5DE232
            C9E912CA4B89E20E6A93B3B941F2FC12D703925CB051CF902C6E0A8FEB2A97AD
            4CA1B8D75AB62619A2845BA263E95C975089ECC512AE925EC2BF339EFE3F15D6
            83C828AC98F0DC45718B17B74427AE1825FDB3EAECD5631F9ECF2DAEA0293498
            BAF2D2BD478EB51351F6DFD3E62911C37E2AE62D5CACF097929D9B9A9B5B9A98
            9A1AB4FD3B1A1C12227D9D8FBDD37E016D46AFB64E825B040605C99D7667E4E4
            F98784D0E866BBF7CA6C51554DEDB82953699C14B6FE4E2E2E76F6F66C68EBD6
            99A797CFCA55AB5821B5F50D3B0FC7D3AB4A081F34282BBF8015C8F2528C9279
            A96F786E097DACCB2A2A0646D1D31D721C9D5C1E7AF431C96472D839FDB2956B
            68BA660AF3127B13E72F586860D8DED5E576D8DA3B1C4D4CA1B29A09CE4BA346
            8FA5A915397EFC044DC7DFA5F4ECDEBEF2B72B0578EA65AE46E83F576E289397
            D897EECFEB599215933673D62C49153B61468C194F0535DBB9FF008D6B65C294
            6934512B055C5E92DF5734AED9F59CDC3193B94ABC2DDACA4B671E7A989DD9D0
            44FCDD7D6F7BB7C25A9457552B3C1448F4EB3F504DCF8DC8DD5F52615EAAAEAD
            9DB16021952B367DF6DCEF7FF88146B38CB15DC1CDC3B6B043E286BB76B6AE7E
            366BA1CCFADFD1D69DBB6BEB2877252425FB0606D308B197DF7853328AAF911D
            CE188C8D9DFDB65D7BE47E2FD8EEDA7ECFBD3445C7840F182877AB6AEFFD5CCD
            C60EEA6962B2F7D061E91276EFDE3D6CD4681ADD318E8E8EEAE87AE599175EA6
            05C89A1C379DA69075E0E0C1815143692229A666666C33E93FA458DBD85656C9
            D4F079FBDDB37D5A1D34DA3178E4A8975E7E45FA4D5CB870A14F1B774ADBAA96
            1CD776FC83EE867D96CEA7171A1FF99F28ED9A283593AB02975CC4DDC3A1BC24
            894CEC5F96643A392F1588F35291B8629E242FDDE4FAB18D677F978A4E968952
            7345C72F843FF1CFBBBFDFA48D515A45755DDC53BF8912AF8A8EDFE0F258FC55
            D19173A2E3E7767F7CEDDCCDFCAADA7A4DEEF1495D79C9C9D58D8E1C8AC4CC68
            EF41850307EFF50F09A349A58485471C3A72ACB8B43C37BF30213965FE92A50E
            B2F52E249C5CDCE2E2FEAB8B3C64C8504345E7DC6EEE1E3B77ED4E4848B87BCF
            9E1D3B7785B651CFC1C2D2FAE59765EEF267E416F837B718D122E1E4691A2DB6
            FF683C3B0FA071CDBCFD03EEDABBBFA2AA8A0D390585CFBDF27A487884C203EE
            F8C95C152696F49E78ED5D2777776B3B3B1B5B7B63F103002C289A9A59B42E5C
            821B6B6161616DCD666103FB83CDB568DDC642F143B12C2FC5CEE49EBC6A8D15
            D882AD12F3DFDFE2875BB8415F3F303CB2B0B9BE6969799BF7979898E9333FFF
            5CE6C11209969756AFE7AA804B5398977EFBFDF7D0FE83680A59464646E61616
            E1FD070C1E3EC2DE817B264D21DFE090975E7D8D8A13139C97D812696A45AC6D
            6D693AFE6EE5158D8F9DC6DE26F6163B38395B5A5BB70C547A2B6666EC5369ED
            2CFE60B0BFCD2C2C5C3D7BFF73953BA25D49CF52789DC2C4D4546E609349FE60
            DF0EF6AFADA393859555BF21C3FEBDA9202F850D5050F1529A83A3A389A2D397
            168B162FA3B2C436B67B4A3D61C2049A4E565169994F40204DD48CC635539C97
            AE29C84BAB37DF4553C832323666BBC2C9C57572DCB4BEFD22F49836BE6E4FBD
            F80A95D536CFDEED56E0E9E5B97E935A5A7D505F5E9A1C1B6B255B83F4F997FE
            3BBFFCF1D7FF6B7D58167FC6CC82FA865B5A59B7BE44E5DEBBCF13520FB5B282
            962E531C96CC2D2D9DDD7AB5F5D5D87BF05E2AE2F6ED3113FEEB899B717271A7
            117C1C3EA1E0F63E3B2A5A59DB048686B13FE82529FD870C976BB6A4B2BA56BA
            5B70861D48D9078CED43F6CDE506F63F2B2B07575736B0179D5C5C662F5E261D
            202FDDB8E5D5EA7CDDD6C1C9DED131AC1FD72489B1B131BDDACC3F342CA7B911
            02F6D6CC5F28936F5BB01F087B6717F6F5A7FF9662626ABE67EF7E4909AAB276
            EDDAB60EA4D11363682259735A5568B7B6B55BBC72D57B1F7D74243E71428C82
            2B110F3EF65FF5CBFFFDEFA775DB76D208293EBEFE63A327848487B3A320BD24
            65E73D87A4AB73C7CE9C4D23A4040587B2B391DCC2E23DF71C08ED27FF3BC88E
            215F7CFBDF1504E8CE0A4B2B13BFB96E99FC87E8D4752E2F71ED2B14FC777F29
            45DCFF12FB834B320532A9464D039794240D88E789528A4429C55C843B99CBDD
            FB4ACCE02638912D4A2915A555708F541DBD244AFC3BFAE11F55D8FCE9AE377E
            333F75950B4B6C4D8EDFE2BAC73D7A4D74ECEAFCF7721EF8ECD295CC4215DECE
            522DB5E425B6B5EC449B8E1C8AB083E62FBFFC4253B7B2FFBEC3349D94B7DE3B
            4BA3A51414168D191F4D5348D9B66B77CBEF37BD242B3131513256DA8367CE58
            8A5BE193F3E08367A4AF3629CC4BF1690FD268B16163656A0431C35B5D629778
            ECC9275DDDE4B3A5A99919CB159209D80F67756D6D614919CB27A5E5156CA8AA
            AEF9E0B32F5B9F34CC5FB1E24646665945654171093BB32C292B677F97555635
            36FFF4721786E72DA2A99BB9B8BB6FBB7BDF37DF7E5750545C585C5251595554
            529A5F58949B5F90575098CF5E2C2965A5B17FF38A645A012A6DBB3E9EC4ACB9
            0AEA82B3CD59BB710B4DD1AC755E6A6C6C7AE8892769B4AC390B17D3445276EC
            BBA7A799194D2165D47899336F6179E989279EA049DB76E284F05B4C6C9FB0B7
            95EDE4DC82C2C2E252F6C6B1FFBC762B236EF63C2ABD59BFC8FECFBFF92EDB8A
            F2CAAAE2B2F2C2D232F65EB3B7ACA591A87FAFA7CBDD983532EAB966CB5D6C11
            852525EC4DE486E2FF06B65036B0333CF6A92A29AF60C54ACA91F6C0030F5259
            B29C5DDD56AD5E4D13351B357AB4A999394D212B2929892662EFD79E7DF4AA22
            E183A35A3EB4D2D8F60ABCBF744DFEF925B61F14D6F3F40B0C66FB93266AB6EF
            C0BD8386C9B43321C1CE59A58F0CAD3536358D183386A66E43ECF43BB472218C
            FAF2D2A2E5322D4930E919FFD5E11C32663CBDDA6CF4589943DF0F3FFED8FA1A
            47F4A4FF1E72DBB67DFBF0B1F2477553738B0352CFB6CD5DACE0B9D0C56BD6B7
            DC54899936935E156321ED9D77DE918CEA383373F9D665162D5F41E3C452D24E
            D18866ECFC3B24A42F8D161B3D7A8CA5A5CCB1FA97DFFE60C737F695ACACAEAE
            A86287F3DA9ADA5AB6E635B5750ABF80C35BD5465BB47A1D8D132B2E29751037
            65D4C2C0D07074F3A18FEDCFA8D1F2BF476EBD3CF649C5CBE8586AEE52DABCC5
            CB5478F3F395575E9924DB3E90B4C9710AEE2ADFCAC8EC299BE502FA863E25DB
            5ED4E215AB695CB3C52BD7B67C2B1F7FE6397AB599A1A1E1B32FC8F4D6BD71C7
            DD34AE995FDFB059B3FFAB91183552E62B6C686474CFA1FB685CB3E5ABD6C83D
            683774D4581A07DD18FB5EFF74395B74F42751FC3951DA0DEE1E4E5216D73E9E
            E41921EED9A15CEE4921495E4AEC94BC94C4F2124B6859E2E6F82455F24AB88E
            6BB96EA0B2440959A21359A29432515A25771F2CE196E8E83FA31EFDF35AEE9D
            9FF1EEA04BD925935EBC2C3A7E4D94C6D25AA1E8483A17D81E28161DBA244AB8
            76E0A3CBFFA617D46A6464524B5EDAB47BAFC26B6FD29E79F1A5B64E35366C93
            BFEEEB17D2F7F5362A54BCF9CED9D697AC96AC5EDFF2CCAB479F3EF46A3357F7
            5E9251AD85F455D040D694B8E9D28F3267E416B6CE4B698FFCD7281CDB2E2717
            F967B7F61E6CB3F6CEF2B5EBE5AEB93AB9B8A6E7B4D7BFE4ADAC9CBEADB2CADB
            67CFB2DF5D9A421196975ADF5F0AEA1B9A93C7D5D6E38BC52A362F95A248FFA8
            6169A74ED1D4CD580E5CB59EEB0C575AEBBC74E4E87185F7494EA49CA4295AB9
            70E142EBC81416D95FFABD139697DCDCDD69D2B6AD5EB3A6FD5367BED859D4DD
            07E4ABF1C4C44D65B196A650E4DF9B59A6B20F1AB1F8F4D7BF1769347F870E1D
            EA69A2E0F2B397AF3F4DA18883A3821BBFFBF6FF77B97AC53AF9363FA4B1AFC3
            E178054D86B0BCD4BA061D8D6BD691BCC4DEA9A8110A1EB06147129A4291E829
            0ACEF62E2BBA73D5E2EEBDFB42FBDFE1D61CD79D80A2B64994A4A6BC545B571F
            2D5BBD70E8E871376F526D0DB663BD65EF84787878484649FBF4CBAFE48E7851
            C347D2B8DBB71F7DEC717AB599A78FEFA851A36874B384949334BAD9B0F1934A
            2BE9EEF7B499B39C64DBF0389C98CAEB0BFACB2FBFD09CCD86B65A07E6E07D0A
            9AE4A17162BFFC718E5E158B1818F5FB9F7FD1B80E60BB346CA0CC4728326A28
            8D93F2EB6F7FC8FDE64E9C4A0964EFFE7BE8A56696D636A71F7C4832B6C5866D
            F207C6C1C346A9AA6FEB73E7CE1D547419B485B78F1F4D2A6552ACCC27CDC8B8
            E74E45B7BCE482CAB89829EC38CF5E67BB2EF1A47CA07DF975F9960CFFFAEBAF
            85CB57D1E8663FFDDF6F92B1AC9020D907D822062A6E9AC256F67165B75E6D9E
            6640F7C1CEFB5FFF3DD334E9BC28E9B228F516D748374B202C9324E48AEF2FB1
            BCC4828AB8F585E4FCCECD4B99E276260A44C925DC2DA654169CD86AE488E233
            45C733C5F5F1AAB8E7AC4E168A126E843C72F9ED3FB354758B29A7B862F68B7F
            8BE2AF8BE233B89D708A2D9D6D78AE28AD94EBC637F9DFFD1F5FFA874526CD6B
            04422D79C93758E634DADCDCDCCBDB87FEA3D99091230B8B14F7D73167D1129A
            A8D9C80993153E13CC9494958F9928737AC4CC58B0B8A59BA0D6792928244C32
            AAB579F3E639BBC99F1C0F1F3D56FA329BC2FB4BC90F3E4AA3B987976A5C7AF5
            A21162E696965B772A788A542233AF2028AC1F4D2A66EFEC72F196826A512D72
            0A8B47B4AA58FFF6FB1F2A6C14AE05DB273133E4AB1684F58BCC2D28A429F828
            2E2D0B0B9759EDD63C7B7BD1D4CD585E5AD9AA7DBCA9B2B5BDD9DE6E9DA998FB
            159D434B7BF9F53769D266B60E4E8B97AFA4D142F392DCB91DD3FA151353533B
            3B3B9A4115585EDADFEAA185D8E933F3EF94972C64DBF1B3B6B53D7F4978FB36
            3B77296EAB8046B7E1D0A1FB5A3F613878D87FE7C43BF6EC6BFF928AA99945EB
            5BD0452ABABFF4D5B7DFD13829C6C63D69741B8A8A4B2206CAB7D3B87EFB4E1A
            ADC8DACDDB68BA6681FD22E56AF759D9D84E6BB77EB2306ACA4B13264D76906D
            23F1BEE3092D35CE0B4BCB9D7B711D58B558D746FBD4367676348558BFC15192
            D7D9E9E99178F9C624562BEA3CEA89A79E76923D563BB9F72EAEA2CB64A5E595
            03641B68F50B091D34A8BD46D8E4A49C7A80E614635FF9434715348AF8D75F32
            714882C6897DF0E9E7F4AAD892D5EB7875565E5052EAE52F5307B5ADAE87FBC8
            FEC80E1B3946F27AEB20B444EA90D8E2BE2347E5EEB83ABAB895ABA86BF80F3F
            FE840A6D03FB92D2A452E48290BD83138D90F5C6D90F16AC5A3B73C1E2394B96
            C5CE997F7F526AB9F811A69ADADAA5ABD7D1CC622EEEBDD89A48E69276243E89
            A668F6C9575F4946959457F46AEE9E5162D7DE7D92517206C836E2EAE8E4D4A0
            E82639741FECC07823A738E587AC9E29E2B09492C10D0937C53981E5A57C715C
            E992BC9425BED395DD9C974AB95B4CA9E236F1D88B09D9A2C422EE16137B3DB9
            806B0D22F9C6E0077FC95651930C2C77AD7DE90F51EA0D2E1D9DC81225E670F9
            2D3597CB668959A293574469E7F77F74E97A4E8986F481DE42F579E9F2952B46
            B24F32F41F30E8D09163ADDBA1CACCCEA179646D6B555747D2ED068D96C57E5F
            EFBDF7DEF8D4D3478E271E399E703C2925FEE4E9E49494962B89BE81F20F3CB0
            33391AD74A53D3EDD56BD66CDDB16BE3E6ADABD7AE9FB768C9E2652B1E7C50A6
            AE1DCB4BBEAD1A90884F3B43A3C5ABE4D5AA013DB7B6DB6862D3BFFBD1279FFF
            F8CB4F7F9EFFE2FB9F3EF8EABB773FFE4CFA69DDD6B2F28B86B6AA62F1D937DF
            B57F8066BFD3ADAB620F881ACACE2D680A3E3A9297D8B9E0DE7B0ED20C620AEF
            2FC9E5257F7FFFD6ADF7F6ED17F189A207A2A47DFAE9A716AD6A549A9898D0E8
            36F252F8A0F6F2D2BEFDFB69BA6666E6E61327C93C90203164C8109A4715EAEA
            1BB6EF956F1461C18AD5EDF7CFF8CFCD2CB9930C2B1B9B8BD76FD168FECC2D14
            747835AE8DE78B5AB08FB4A525D7ED981C1A7DFBF6FAADF241A2B598A9D3CE9D
            3B47338889DBC7EB405E8AB9435EF20F966FAFC5D9ADD7FE7B0FD3E8B68D9930
            996668D6D3CC9CC629326BB1FC73386FBFF3EEE419F26DAE84F48BA01954474D
            7969C53AF92FEFB9F37FD3B8DBB7FFBE9963642C735BF8818715B7FB6224FBC8
            0D3B0A495E671F7BB9735C46E1CD4676341B2A5BF7AFA7A979591D1D36D92770
            5EAB3A7B9F75B8494366FA5C99677E6CECECAFDCCAA071B2680A2934427CC039
            9C984CAF8AA53CF298E4EE4707FD7D2D5D7A973A383B1F8EFFAF5EAB3477D9A4
            3A620C571FACAAA666CE42AE6F3169F72A0A7EA51555417D656EA4985A5896B7
            6A674F80FFFBED77B97E08060C1F6E275B8130B0AFFC45CCE4D367A49BAE613B
            61E4D8681A278BFD56B21F3EE981BDFBECF5B28AAA11B2D5F517AE5C57AD688B
            8E27A5D214CDBEFBDF4F9251ECCDF2F49209A277B5D1035B9CECB5480FCFDE34
            02BA2B76BAFFD15FE9C689E74527D3B90784B82776D245093744F1ECDF3C2E93
            24B381A5141615BA2E2F2515737793B82A79055C5E9284B7F81CAE893C368AAD
            278B31C9992167FEFEEA725E958A7A98DDFAE2AFA2C4CBDC0E61EB107F53947A
            5394962E3A714D94784D94CAF2D205A3A3BFAC7CE7CAC5CC62F1B7B9BD93E1CE
            A4FABC24D7AF3C3366FC84BABAFAD859F235C176ED3FA8F097E378B2FCC14B62
            EE92367B356D9445AF8A0D53F4FC809E9E5E4C6C9BCD7071EF4F531377146687
            DE5609242327BF757BE24952F79798D193E4CFAB9880BE6197AE296E6644B238
            C9BF6C89EC0F1AD186CCFCC281438753B9CDDEFAF013B6BE348522D535B5D3E6
            C8BF0BFD060E2E28E27AB3E58BE5A5C056F5F15AB73A1D355CA6120BDBA5ADFB
            5F92CB4B2B57CB3738CE8C183DBAE532763B9E7CF6F91D7BF6350FFBF71F3E76
            52AAE689C2BCD437B27F3B79C9CE5EBE51787B0707B69F5B779A14D97F20DB3A
            9A4D69F50D0D874EC85FF59CBF6C45FB79E9C2AD6CB9FA781656567F5FBE4AA3
            F9A352A4B03CD6FEC74CE2BEFBEE9FBF64D9E4B8697133674F8E9B1E3375C6D2
            95FF3DECB47E8BFCBBC0B4BEE3F4B26C97A605C5A5ADFB5FA271CD3A92976884
            1437778F8E6CD4EF7F9D7BF8C9678F2424A53EF050DA438F253FF4F82BEFBC4F
            E35A99B768716FD93B036C037FF9E59777CF7E40FFDDCC2F20A8A8F4CE3D26F3
            A2A6BC346FE90A2AB1198D10CB2E2C3991F6E0F67D0737EDDCB3F1AE9D271F7A
            44E10339BFFFF1A75C5E6AA90959535727D7B3532F1FDF827205D735AB6AEBE4
            1E2C7172F328A9FEEF07A5F567EC834F3EBBE3A1B5C5E9871E5DB97EF3F2751B
            97AE59BF60D9CAA349290AEFDE9F7AF0212ABD99B1B1318DE35A47AC5AB949E6
            714D49E87AEEC5971F7CF2B9A973170686844F9936E3B5F73E78EA69C59D4465
            E416243FF8C8DDF71CBA6BF7BEED77EF7FFCB9971456B5F8FBE2255B47996B4C
            73972E67AF67E71744CAB6626A626AFAC8E34F4AE692565E55EB2DFB7175F6EC
            5356AD6CD7FEAFBCFAEAF4D9323F3A3BEEDE73EEC245B967D8FC5B35ACBF70A9
            4C1DB9D0018332C4BD084ABCF9DEFB5B76EDB9E7E8F15B6D5C75652AAB6B4E9E
            7964CBEE3D5BF7ECDFBC7BDFDDF71F4F4C4E6EFDF65FBB766D59AB882E5D8F34
            A8AF4CEB53E3264DA611B2C222FAD31462E326296EC102BA8FE2F2AA67FE2F53
            147F49F4409128A54074225D94784394725DDC4E37CB24055C2691CE4B492CA2
            C8651B350CC92C1165731D2EB1ACC2325B62A928B94C5CF54E9C97923245A9D9
            A2E32CD1899F6EE26E40B159320D53AE0E7FECF7DCE24A95DCF3D9F5D2AFA2A4
            2BA2E3D745C7587ABC2E4AF85794785194CCF6CC5551D205D14916A52EF74CBC
            E078E28F832FFE4AF36800D5E7252B5B998A1696D6D6B1D3B8A642B7EC96BF6B
            14D037F4BDB30ACE3696AF5ADD56AF70FA060656D6D6E3274D7EEF430577D515
            0A0C6AAF1F27F63B1D1139E001D93B48ED4BCFCA697D913BE9814768B4D8AA56
            F57024D8B9A695ADEDE8E889C79252CB2A84DFDCCC5294973EFEF6C7F6CFF9C4
            F797E4AF6D87460C3877FEBFBE533A4E7C7F29824A69B67C857C4570768EC8CE
            98691E715E6ADD3EDE14A9FA48EC8466CD06F9062158213E3E3E34C59DB0D39A
            96814BBC5267482C2FAD963D7D617AFBFAB5939768A2662C69F712FF9406B4BA
            6F69DCB3A7F4233A4A622B7FA055EF5B0B57AE29296BEF63F3EFCD2C63D9169F
            AC6D6D2F5F17D218287B238E1C3D4AA548B1B1B1A129EE8495C0B682E57FC97B
            21FD46B43E97F5F1F79FD0EA2A8347EF3E070EFE777F32AFA8B877AB7E54685C
            338579E95FA9EB1497AF5DA7115282659FD16F07DB0AC94631E20F579BE7DF83
            5BF5413466C224C9F4728F5CB2F03062CC38C95CAA22D7FFD2C66D3B688412D8
            D68E966D77CEDCC28AC689B11DC2764E5D7D436D5D3D3BAD67FB894648F9EEBB
            EF5B573FDE7380FAAF63C7A80953659A6A18336D76B1A2D0B576DDBA9EA6322D
            8B840F8A2A959A92C55A1AD1ECAE3DFB15AE92426C4AB62192816D0EDB341A21
            E5E9679F3731957966D22FA8EFC6CD5B68F4EDDB251595A364F7586E41E1C429
            53E59E0994DC48F1F0F669BD7AE2D5A8AFADABABADAD636192ED531A21253D3D
            7DD04899F64858667BE9CDB7D9A8EC82C2882132BF147D2307E61428A8093F49
            B6162B133E7868B9D2CF2FDD77EC381527362176DA4F3FFDC47682DC75A8BEAD
            6EB106CAB6911B1DC3B508F2C4B3CFB3DF50E9AE90247508FB0FE6EA5E4A666C
            C1BE6BDC7B575FCFED40F66F1B95D5F7DF2F7F948B9D39B7A56D7A86E53DB90A
            D8AD6F31AD582B93B84CCDCC9E7AFE251A07DD123BD27FF74FBA4BF2AFDC034B
            A75826113FA5937083CB09C92C38E589128A4409C55CAB0F92D617B81A7A9D72
            7F89F25296B81260311796B8A1847B928AE5A5D40CEED1A64436B034D5FC9015
            8B7369E90689E7C73FF043752D8FDBE36DD9F1CC77A263E745F137B8F6F1126E
            8A922F8B122E70792999ED9F4BA2942BE206C7AFB2E54E7CE9D6E52C2117F4D5
            419579891D9ECE3C26DF92D8D8893115E2CAC4ABD66EE8D3AA1ADBE75F7D2D99
            575A7D636340AB0A33724C4C4DD9218C9D464F8C9D9A9EFBDF65A7D64E9E3CD9
            3ADEB42524AC5F5A9A7C1305726E65657BFBC95FE44E7BF8BFF61E98CA9ADAD6
            15C3A499989BB31F0CB66243468EDAB9FFA0C24A02EDC8CC5390973EFFDFFF29
            FC516F216EEF4141D3A876F68ECE6EEEBDFA78B5DFC7CEC4B869D235EF4B14B5
            8F77EAF403B1B22D53314EAEAE29A9A992B9D8EFFD9215EDF5BF54555D3359F6
            8489F1F30F2C6F7E925B19EC87734DABBC6463EFA0302FB1B3C3B973E55BA8B3
            B2B661E72E6CACABABABDC8F28131F1F2F9957796C4709C84BFF5CCF306AD54E
            068B4C8EAE8A7B657574726EB9AB13101C9A5FF2DF5D0EF6758E6D55738C09E9
            DBD168D10E96975A962B31202AEA8D37DE7094ADA5C3AC58BDAEE524B2B4BCA2
            F5574F32AA45FBF797D86F58C229F9E6FE5C5CDDD6AABA51EFCAEA9AC8C1F2FD
            C66C6DEEC572CCC429F452330727C5CF6608A68EBC945B54E22F7BAD7DC09011
            34AE6DECA0F4ECCBAFC74C9F356A5C347BD34D5A351F32726C74CB354B96408B
            CB2BD9E93EC35225B37AED3A8587B5951B36D3FCCD264D9D217D805ABA7C85A9
            6C98891814D5F1BCA4103BEDBEFBC0A12123C68484730DCDCBB545C98C9B3899
            05699AFAF66D0707475BD97EF6D89791FE522430BC5FCA4332551514623BE47A
            76DE5FD76E4E8A9B66636767DFEA5BB376CBF6EA1A2EEAB023DE848913D92BFA
            CD2DD64E9E3CB975E8FAE69B6FA227C54A2668316DDE4285F7B23AEEAD77CFB6
            2C97F10D0C8E4F4A66AF67E7E5DBC9DE0DF30D0892CCD2C24E76BF8D9A3871C1
            AAB5AD0FB9D2E253EFF0DB2D515E557DEE7AC65F57D3FBF8F9F73431915E43C6
            D6CE61F7DD7BA5AF83B0ECE4DCEA6902B75E1EE3264C1E397ACCD011A33C5B3D
            9E3D6FC932E912A01B62C7B4577EB92E3AF197289E85930AD18922AEA7A3A45B
            A2D4EBE296BB595E2AFE2F2F716DD37556FB785C5E123762CEB5CE27C94BE238
            979C2F7E3D4394724B1C99C40F17717D31E588D25864CA12255D734939773DB7
            4CF95B4C3F5EC81AF5D405D109B67F32B9D62F52594CBACA5511644B8FBFC80D
            6959A2D3452CB059C4DF58F4DA951B792AAE7F218C2AF3123B348F8A967FAE63
            D506BAD8565357BF6CC3567AB5D9E69D77B3B92413487BE6D967D98F1F4DD42E
            F603CC4EF7BD0302878DA2C75B5B3B7AEC98C286C215EAA1AFDFD3C4B49DEBCD
            B7B8FB4BADF2D219F96AFA5F7CF7A3A54D7B3F8D2DD809AE8F9FBFAF7FC00BAF
            715D8E764496E2BCF4EB9DF252DDF4798A3BE2E888D11363A46BD728CC4B0F3C
            78E6FB1F7E74F390A949CFB06428998B9DAF2C5B295FDD6EF2D4FF3A2B2CADA8
            1C3C4CFEC23C7BA5426D79C9CCDC5C615EB2B7B7B76EF50EF6F1F6968C653FA2
            1E9EF29B19DAAF9FC2CFB300EC9C66DFFD32976619715E6AAF3EDEB9ABB7E472
            48C7F5F6F54FCFF9EFD2033B738D1C24DF1FB19171CF89AAA867D2FAF9A5B0C8
            48F6FA8EDDF2CD4B989A998D6C6E972CBFB0D8CBBB03F797DA6EEF819DC26CDA
            D9AAF9E0A0904C414D44B663D3F69D724FF23034EEF6ED37DF7E47EE2CCDD1D5
            2D3E41F17329C2A8232FDDC82B36937D2C6DC9CAB534AE6D2CC32C5B2FFFA593
            70747659BE69FBDF1778B7DF989476BAF5A9F39295ABA54F528BCBCAC3647BD5
            3334347AF14599B6A4F92A2A2D6FFDE0A884938BEBD235EB3FFE44A6E2C3B65D
            F21FB63BF20D0EF9F5AF73ED9F6CB35DBA7137D7624AEB7E3B7A7B7BAFDE7A57
            5EA1E2B694DAB275C72E9A5FCA9A8D9B9539E9BFFFC89150D91F88E8499325E5
            E51614CA3DD1141CDE4F3CD37FE4BAA33510A3FF6883A1A161F2E9FF1E246ECB
            D5CC5CFF905085D16BD294D8D4530A2A9B9CFFF7E2CA2D7779F69169F8A12D13
            A7CD2893ED830BBAA1F2AADA477F4D17A55CE6F2524299E85821974958EA3875
            93EB8589C524CA4B05945EB830D389FDD572CF29B18054CCB5279ECC06715EE2
            DA5DC8E2424BF22D51623AF79C557C06D5D0E36A0C66F44CB838F9C9BF720ADB
            3B09E988A2F2EAD5AF5FE09A143F21BE8BC5764B4AA6B8DB5CB66E37B9ECC4ED
            13B6730A59A03249BDB6EA9D8B2515AA697B4619AACC4B172E5CA40346336B1B
            BB4D5BFFAB377F5F420A8D68E6E4E276F05EAA8921E7EB6FBE9D1013ABAF7F87
            43640B4323A3B0FE0367CD5F48F3CBDAB77F3FAF4EBE197B07A7F0F0709A5F4A
            7AB682BC743C298D464B79E793CFC6C728E8D7A22DEE1E1E23C78C7DEF830F69
            FEB665E51508CB4BB316CAB73DD8712C914AFF0C28CC4B8F3CC2E5C684E4D4D6
            67ED31B1716C547D7DC3CA35F2CF2FC54C9F292E92535C5611182AF3D8313363
            F6FC6A3E8D4AB545615E3231356DAB3E1E4D2125202080C6DDBE3D7ACC587AB5
            19FB0D1E3060008D568EC2BCB468C5EAF6F3D2BFD7335A5FF3EE204F2FEFCCDC
            FF62436363A34FAB3A87760E4E25825A0791B3A9557FB592BCF4E79F7F8E1A27
            DF818F8393F3B1E3DC13EAD97905EEADA2B8B8BCFFB4CE4B1E7DFAFC73F5BFBC
            B47AB37C55C0014386A9FCF1A19869F2977B868FF8AF7940C6A597078D68366D
            8E82FECA0453475EEAE3E5C33EE254A2D8E61DBB695CDB2AAA6BA2DBE878C7CD
            B3F78907E41BB6BEA3B90B165BB7BAFE35302AEAE4499983707965D5F0569FA5
            F69B97BCA3829252857DA9333E7EFE671E95BF6AF6C21BEFD26829EC67317A4A
            ECDC458BA7CD9EEDABA8BAF838A9EB470A55D6D4CE6F75975EC23F28F8C1A79E
            A7E93A66DEE22572E99D19317AEC030F3C4053F0575357376088CCFD55E99624
            B3F3F21D649F5FEA3760308D136B6C6C6AA70B476F3FFFFE51518EAD3AED605C
            3D7B3FF9DC0B544A1BFEB97EABF54D7889F59BB7D144AD1C4E3EC5E23D4DD7AE
            FD27EED08E2B7407DFFC9D1EF9CC7951EA55D1B10C517C89E8580197494EE58B
            D258FCC8E22AB92514728F0F71BD30896FF8B00CC33DC2D42ADBA869E0EE2615
            70CD88A78A9B9D4812AF495236B7262C1D7135065958BA298A1707A7641666D8
            EB39A263578C8E9FFFF96A7E9D72FD2355D6D46D7EF94FD1091626B3B8956131
            E924DB33655C93E2A772B99B4B89D9A263E23627B83E9A6E9AA6FEBDE5ECC5D2
            CA2E8E4C2ACB4B0D0D0D878ECA9FDE4D8C995251F9DFD9D5CB6FBC2577799239
            96C0DDA06F4B4464FF212347595829686B4B21334BCB58A9936F6929292976F6
            F6EEAD9A176F073BFDEDDFBF3FCDDF2C3D27B77505BF83F72B68718839FBE147
            1363A78E1C37BEE367B12C3CDCC868AF317146E1F34B9F7C7787E797585E9AD9
            AABBF48E333131B9635E7AF36DEA1452AE9316A657EF3EEC75AEADF056ED3DC4
            CD9C23998B6179C92F289846345BBA6A4DAD2A5A6AEA785E626921344CFEC4C8
            D1D151BA87ABC04005E73A2C44D168E5B4717FE90E79E99F6BF2FDD5769C8B8B
            EBADECFF7AFD627BC03F48BE5A2CCB4B92B67A95B46DD71EB9EBBBA1CD5FB467
            9F7FA17595AD8DDBB9CB2EE9D939760E0EF45233C95C2DEE989756B4BACB3D78
            E88822A98A88CA2B2E2D0B6EF568DF9B6F73CF93B418354EBE4BD6A030F94BEC
            CA50475E6ADDF6C9B6BB15B7AD2CADBCAA267ACA749AA1152767972DDB77D1A4
            77F2EDF73FC44C9FD5FA5A8CBDBDC39BEFBC4B1335ABA8AA1E3D49FE999C1BB7
            D269B4207945257E410AFAE8937077773F78FFE1967B32EC68B3E3A07CEF4CD3
            E72F5CBB715341714955754D7945E586CD5B7C0303E5DA6861F61C38D8CEC19C
            45D0690BDA3C92FB0706DD7F424187ECADBDFAFA9B434729E888D9D1C9E5A9A7
            64DA9F28ADA8BC959D9F995B90919B9F995F9855589255589A51C0FE2DCECC2B
            CCC8C967837447CFBBF6DE23FD051F3252E662C1CDCC2CB9CF925C7DBCEA9A5A
            85F7C9D9B17AC9B295B366CF2929AF98318BAB5B2ED71C283369FA4CE947255B
            FBEBF2F5D67349989A998D898EF9EAEB6F6852B17B0E1C983C75BAB9A5829642
            DBB278D5EA9F7FFE99E687EE877D799FFCFE9A28F17751E215D151963D8AB8D6
            1D528A45A70B4427591A61E98885967CAE49F1C41C5192B8CE1B979A64238D1A
            0716DE5858CA170F2C3289DB75E01A78C816A5E671ED4F700DE5658A12C4B798
            585EE25AF6CBE41E794A4A374EB83CEDC58B99054AFD62B26FE8BED7FF4F9470
            517CFF4A7CB38BADC9499697CAB89DC05225DB2D0979A278F13E617B2CE98A51
            EAF9EDEF5E609149250D4E08A3B2BCB463C70E774FF9BBD53B77CB743AC4CE35
            67CD9369FB8899BD60F11D6F1D4C109F00F9F8F9B9B8F552781895666661B97A
            C3A6B67E6C5E78E185DEE2C8646367DFFEE33A12ECC03A63E64CE96A0919B979
            3EADDAC7BBFF787B9794F28B4BFA78FB1818180E1B395AAEF7128522070F7EFE
            C5F69E16CD2A288A1A319AA66EF6E197DFDCF9FE52ABBEAD3A2E3A2656BAFB42
            857969C60C7A1229F5649AB56C172BCC9C854BD8A8F9AD329B747D3CF643D86F
            B07C35B098693355D27362C7F3D2A851A3E49AF0620202653A09696868F068D5
            30898B9B5B75BBBD067790C2BC347FD98AF6F3D27945F5F1588272E1B872432F
            0F6E10FFEDE0EC6C67EF28F94FF647CCAC39D9520F82B3235AEB4C6E6E69952B
            A83545397F5FBB492536EB37882E30B3F7685CAB861FDCFBF4F9E0E34FF20B8B
            1C649F6A602473B5B8635EBAAB552BED3EFE0119ED760FCD17FBA650D1CDAC6D
            6D695CB3871F7DD4D25AA6A72C2B5BBB071E9269364619EAC84BAD3F5AC79252
            685CDBEAEA1B566DD81239707050DFD0D6B707250E77E0FC7ECF817B5912A019
            A4F4EEE3BD6EC3C6D60F26D5D6D7C7CD5D401335FBFBDF0B345A10165426C4C6
            058786F90604B64EF58CBEBEFE09F1233A4C6D5DFDA32FBC3278D888B1936387
            8F8B1E133365E1EAF5AD0FD1EC8B367DB17C93DF5366CF6DE972BD3556F2CA8D
            5B478E8F664360DF50B9AA6B0C7BA7D21E7982A66EC3BAADDB5D3DE46F7232BD
            3C3D77EC944FB0FFCFDE59C04595BD0DF8ECAE1DABAEDDDD8A84022A48837483
            947487D26DD05D7677777777B728DD4823D8C5F79E7BCFE014A9EE7FBFDDFBFC
            CE0FC77BCEBD73671866EE33EF39EF0B4F72BF81837AF7ED0FADEFC04103870D
            1F386C44FF21C3FB0F19DA67C0C0BF7AF7FEB37B0F731B3BFAD18545C70E1CF2
            FD8DB157AF5EE9E9E9F471688A4B4AB8562A4E9CC23195031E206F7CA94D9B36
            5B77EC2123584C16E0CED13A5E50A8B0ACB1E988A595AF9535B4A74BCC129C26
            3A94277F0C304B4EB1B8B8981E9C9595A53587FB55048C9FF85D9B07F34B4F35
            CFBBC18A8B0CFF7AEEA7172B6F7E8AD3BEC564A308500EB09132145F8152404E
            A80C0A09E5942FBDC28114B014E24B602C5C62F38B1ADC3BE54B38AA4359138E
            7781A2D0DE025BC052C0E28AA8C40FA034052896AAB49B58842713463EB7DDF1
            B8A89CFFAC9C661276F03E8A4DC521AC18D030FA19A8444974C5A70A3C5710E7
            3D87E70A4E03540DEE3AF3F7C88701479EFF948413ADE3A7F9D2D2E52BC9FB04
            0BF8E4B0B0B5BFFBE849CD9B376FDFBDAF7DF3F6F98B740767EE45BA9D3A7756
            55C3A96F9A435641D1546A4DC56FBFFDD688ED8C183B2E78C142B24FC328ABAA
            B5EFD0A1478FBFF87EF2D5031F0FD6D6DF0BFC159494F1A957BB7425E96E94D7
            B56FDCDC3DFB0F1808BB0C1C3AAC91AFAC5CBCFCC93EFC282EAF9252C4AB78D9
            3970E25453BEF4519BC7578121F001E9E3BF382C222A363E216529FCF4F4F15B
            BB71F3B2D56B168545AEDDB43571E98A800521AFCA2BD98FDF50FD25D25D57A7
            AEA3C7F599F7FBEF7F8447C7EAF3ACA15266CBEDFEE6DD3B59CE8C528080F034
            3A6B487380EB8F8F9F3EC1653728075C33B12FBF868D36CEDCD9F9F8FA929E1E
            9F540753A608C2417183235377307326F79A7EA04F9F3EE4283F00DC45707834
            39220B03133378DAC9087E3CCFCA6FDB96E3AB53B87232B1B0CACC2F4CCFC32D
            23BF081A75BB2883DE925794995F9C5EF0AAB0AC02EE941C887A1A797F11F047
            2D2C8C27CE35133820DD3E7CFCF48D82DEFE3C2B871C918518DB37D09E9E9EE3
            384BC100FAA6A6AFCACA060DE2A8040D907D5834E94BE1F149A48345DF7EFDF2
            8A1ACC4ACC0B3C96F71F3EBC877F1A58AB3686272E2723270783DFBDFF00CF00
            FDFA84618387715F664D992A4A1FE1C7F915BE448EC5C6F65DDCD7AF8D008FBA
            ACB24A524A9A772E628F9EBDCE5DBA4AC6F1E01F10203F5B996F4C60B2D0D4A5
            CB1B9CD137D7DE918C6371E94A83F7D2223E7CFCE8E0E8A2AD6BC0FBADCA88D1
            A32FB00214F0EB86372EF8BD57D7D4C2EB85DEC84BE0C245433817E6FDD5A70F
            7BE1B84628ADAC52D7D61D338E7BEAECA0E1235E55F09F7C386CD8703925EE8F
            0F9A7113272FE7F77C92EE46919257006BFDF0E9F324CECCDA1252D2AF4A4AAB
            6A6ACBAB5F9757555754BD9EEFE1D98173469CD054D1D7B5B5D5B56FA0D1F7C8
            EB4BBA86FC27ACF6E6542FB0477021D2D728F007EC1D183445686A9B36DCD712
            0B2263A017C624F25CD800A3C78CB974E97BAAAA4D9B3675E5F9288737DE16FD
            7530FC6B80BFFAE5A79EA2E86738C95B7C1E2B3737580A7848355573097C008C
            858AE7D0ED7FE34BA528E5154A29C6D1A4F862EC4BD1A0281528A9122583B450
            1305617B5C213696B85C5C1F292E0F2597A0D86C14FFE2CC9382AFCD28F1D210
            3147EEA1B8A738095E7421B5C4AB1847DB12AA51CA1B3C3930A5127B544C01A5
            6DF97886DE72D0B91728F456E2B9971FFE47CAF4737C093E08E75A734FA76EDF
            BEA3A0B088D80C4985D92ADA8673949455A7CF9098CCB33405D0359CC37E51DB
            4C6047DECFAA7ABC0382C9B86600EF7732B2FC57F1D278FB7C9FA6CFD79796AD
            DF44BA9BCDF153A7E7FBF8CD9491EFD485232B2E4DAF7EFDE1BA8A0CE5A1B8A2
            4A928F2F9D6CD29778EB2F49C82A34F241DE0855AF5F37EE4B80A804778062F0
            F0114A2ADCDFBEABB2C597E0B5646A694D3A58C0E55433A57AFFE1A3564EAE9A
            FA86BA46C6B8999899DBD8913ECA97CC3913BF02BCBE049F9463787239025DBB
            76EDD77FC080C183FB0F1CD4A76FBF3E7DFBB6E7F70A1C3A6C7823BFBB66028E
            C1DF976A1AF3A5D4DC022E5FEA3B60406E11F9AEB445C09BBE354F591260F808
            92F1A271468D1A252822326DA684B09898B0A8F8244161293985BD7B494693A7
            99D95CF3F1868F194377D1ECDCB59B74B068DFA183B2BAE6C04183C8FF5970CD
            7BC97EF58A8F2F7DCF8FF7EDD0F193A483055CD968B1A5BC6F849A37EF6297AE
            32B3B436B5B08266E3ECE6C1F33EB379EB76DE1C6863C78D575655939153843F
            40DD39C6CAEA1A9ADADAEC699169FEEADDE707E785D7F3F7F8D29E0364FE6D8B
            3874E870EF7EDC61F6018306936E4ED66DDE22ADC0FFE2BE77DF7E64500398F2
            7C2ADDB9FF80F4FD24366EDE4A0ECD86AD53CBD22D8253D9CEF7203BB3983489
            BB2451235CBC7479C040EE3F0DD11912A49B0D78D7EADA8D23B059CF800183C8
            201EC8884651A00A1395BDAE9DC4996643608AE044010149050571496911F1E9
            A2D3670CE2896BC1DFC22C5979F15952520AB36FDEC27FD15C0EF3C71F7FB873
            4E57A9673E4F061780F4350F7B9EFA1FF0143D7E9E0A5D9385B827D66A68F35F
            5D067E4B46B0E8D9AB17E963F82FF1FEE3E7E8132F71D28218F0A57CBC040864
            00E40427ECA67D091A180BA8081DC0A17D8952266EB1F9350DA7760039015F2A
            462945D482259013F025E8ADC2B59852AAF1C2215026BCAA0A44EE158A055F4A
            C3FA07E7BCA4142566391D49CF79D5FAE5A049C7EEA398C7282C03CB126E4528
            0AD40854ED2D8AAD464955F84EA372705C6BC92BB4F41556A6C43C14F514253C
            BE9755FA3F8932FD1C5F12179FDEB56B0B66F772016FEBD758E5B4E1DAE5CF3F
            FFECD4A9539B366D3A74E8F0EED397C64B404C9E3C79A634F7B27BC09AFAC41A
            38104772C4C4C50D5889A145A865E50D0103E0EA991EC98EA98565FD15305F5F
            5AB9F97BDAA5F75FBEBDFBF4F5FDA7CF5D2811929292FAD8E835D0F2751B7997
            DB76E9D6ADFE9B365E5A1D5F52D7E54ED52D367356754D6B56F0F39D8F07906E
            8AC0058BFAF4E55E233B7818F71232AE7AB591711C15F1693C7CFDE062978C68
            18A1E9B8100717A48FF2257D9E1989BCBED4AD5B37AEABF916D1FDAF9EAFDFF0
            A918D322B02F45F0E613B76DE45501BCC82BE2FA1A7EE0D061994D2D876B0472
            1436060E1AD29C5FC4389E456800E9ABAB7B9CC1A70812E9A3D8B973E7349EEC
            7CF0C4F27E8F7BEB1679EBA0C92C2A9694E3F8EE83AABF9447BA2948071BD3A6
            4B34E72B1B6D8339BC5F7B933E162A1ACD4AECC9973FDAB45918F97352D2EB99
            704CF1FA45BEC4BEB61EDE7CFA715A502357FC520A4A64101BA48F455E5E5ECA
            B2E5F08940BAD9183A72A43BCF9C312EE055AACFF924002B57356BC6E3810307
            C90E14EDDAB5838746FA781832827B4ED76C0D4DD2D76C16C57157692F2C29FD
            FAF5DB38B6B9DFF0548C1D4B128DF2A2A66B40C6B141FA28B66DDBE6ED1FD8AE
            1D9FAF78468C19272BD758053032AE51E4285FAAA879339EDFF768CD67CFFE03
            709C3E9C29BCFBF4EFDF50B86CEDC6CD64101BB03D313999FC87A26FDF7E0DBD
            6DCDF7F46AC759B60E387C12A73AE4FA3673D090A1F42EBC9C3A7D9A6B9221FC
            39933E86FF121535EF7C8FA6A3D82C149D857364C7E66329A2531A2454E02813
            76153A74039642890AF6256AE11097D8FCAA464DC0837348A21AF6A557D47CBC
            32EC4BE02A4994B12456E0B38261D0E051C46453234B707AF11878744F37DDCA
            FEC056A9AC45A4802F45822F65614D8A8606BE54849F9928B0CA3728129E9032
            7C4771F928211F57858ACD41C9052831BB5DE81DBB33F90FB34A7FD6778BCD87
            FB23AA15C0C7928D03F7B487961297BC843E1ADCFEFD8F36F55998E0EA445C5A
            A1F1055EB7EFDFE7F50D132B1BE822FF6163F08826CA9E8E1CC55D4B01505056
            A99F7B53F08A5F7C69C316BA17E8D0B1137CB001F435F7A80902F37D9B28632A
            3643823E4E3DF0F69DDF708EE3A2B24ADEB52547CF5C68D297340DB9E34BD3A5
            655B77718F7D699A28390A1BA49BC55C9EECE1BC6819CC21A32962E2B9F32802
            2A7A06ECC555F872E3C68D4E5DB8574E77EEDC9974531222CF599C07E8D0B123
            BB2FC1EB7902BF6BFD16D19EADC67FEB80535D14CB3D73CCD6DDBBF17989CF73
            0AB9847FE0B061594525A4BBE5F0668F68DFA183939333E96E18BEE928495F5D
            9D576030AF91923E36B862657C815F3A194D9159582C222A46FA28260A0AA566
            73ACF2E7CDD73276E2A48D5B9BCE34AD3FD78AECC062D0509CC5A41E7897183C
            AC5949871B4264FA4C72AC1F834B159CD8B293B51A722C3662D9922FD7BE7BC7
            55746EC8F0064391B68ECE8DBF0076ECD811121E413A3891945120831A057E17
            9ABADC6F7700E96E187807D8BC7D2719CDA2FF8081A49B13B817A1E9B3C82016
            B24AB3A1EBC3C74F1FBF7CFDF0F9CB07FCF3EBFBCF0DBE397FFDF66D711CF71F
            3BF8D2874F9F868DE578ADC2AB8BECC3C3C2F018DEC011E9A3EA10BABA736786
            A49925AF4806350C19CA023E70E1D7079FCEECBF441D6ABE5C79754D4329049B
            C9312A43EC741959F27F8A4183879454F05F39B979FB0E3288858E315E286BEB
            C291D9A543E72E1326705779A2A979F36EA614C7DD01492B56C22B01DEEEC8FF
            29860E6FF0F907C64FE29888DBB66D5B3802E963F8CF50505E6B752C1F45A751
            D5690BB114E119779493E03978E000F0934AF3801BB505FB12B58EE8BBD2FC0D
            0D9C8D5235BA918D94CEE1563F0C1AF81275AAE07BE036C9E07BF928E2B1CDE9
            DC4739A58D5F763644E2A17B68F113145680224AF14C3C782A628B297B849F70
            77AC947DF8DCF27129DBC43C9452800BDA26E4A0D89761E7B2330A2BFFE6BFAF
            A63F3C9AA4F6EDBBD99A0DA63F6A26732DADE9EF77C9FFD900F1387EA2B114DB
            356FDE2872CEC001E8EB03F21F36E0FD9DDEAB212C2C2D79032006738CEBD713
            1796948DE6C9F7109E407C0F209BD850546BE2EBC68257A5A33927A0F71D38B8
            9467514D3D7CF3E31D3F7FA519BEC45D8075868C42EB7CE9F59BB7D324B92F14
            00D2CD62D7EE3D024D7DDDA833C7988CA6B0B5B5858F70D2C7023E9B8545A636
            FEE7B17AC346329A45A74E5DF4D8640C2464BA24773EA84E9D3BC3673C194155
            1AED472D30FB113A77EEF2837FC90DF952E3E9E95EE415B5E7FCA2B4EF800199
            052D589CC3056F766FA063C78EBD7BF72623F8111212D29927E5D7D809134977
            5D9D9B17779DA5A9FC3CC1CBCF9F74370C972F651572C797C0975EE414906E0A
            2F9E940F80908868E3B3B19FBF78397526F70BDE613E4794C3CBD78FF7BB9B16
            D1AE5DBBBC3C8E6858EBF815BED495E777EAEECF311D91AB2C729FBE7D1BFA2B
            70729DCFABE2A48FFAE2232C8A3BB80AB46DD7CE65BE0719D414F087ACA8C627
            8F39E96E0A329A05BCA8F83E960F1F3F8A34E04B492B5777FBABD73801C1FE83
            870E193B7EF444C1EB376FD27B715155FB566FAE25D999A27DC78EE04BD0D56F
            30C7823DF8E869E8295D1C15D7902FEDDEBDDB8A671E32D07FD090F10D2844AB
            A9AC7933651AC717162DE5C49933709C859C2F80366DDA2828E2679597F95EDC
            C5A3FC1787C3F6F018EE790A094949F42E5CC06799EC6CEE4B88F55BB642176F
            D1277A175EE0F72228C2F10562C78E9DE8958A0CFF299EE5951B1EA17D29974A
            9640AF50A21AED4838CD0334B0029690E068CFDFEF4B2D6D653871055E655481
            C365D12F51CCC3A0332FF3CB5EB7E26A27F9D05DB4E03E0A2F4451E524E0463F
            51B145F89989AB4071D55899E0298A05E7CCC6291F528A5132D5C0A0A29EAEBE
            9AFDF6C3DFFAF7D5DC0F8F4658BA6A0D280D7987682D82534543C3F07B5C972E
            5DB94A7C00AB366CBAD9C0270D70E0D06101CE09D3404402AEC541FEC3495203
            6F9A34BEFE0170C94286B2F0F3FF9E3697AF2F45C47FAF2CDEBD2777D65D7129
            E9C62FC5366CDDCEF53D56973FFF247DFCE05BAFF67833F2E3E9F24C50119F25
            55D568CAB586004FE6CDD107906E367C02F85C9EB2C3155F02B4B4F918F880C1
            4367C9C890113CF4EDDB97F75275F4F809EC39D03F7DFE22C4F359DEB94BD78A
            EAEFCF80AAAA1AE9F801DAB56B2FC29389BE45802F0545C492C3B1B076736FDC
            975273B8EB2F75EADCF5616A1AE96E15E4409C802F4948F0591D014C9CC83F3A
            E7E8EC4246D4D539BA717FD52D348D7FAA83BEFDB82BEB73C1351F2FFB5599B2
            36C7A453F0A5E79CF125A0274F9E3D1072752DDDC040FEA1600F0F0FDEB78536
            6DDBEE3D7C8C8CA0E03B43B5A5B8B8FF84B973BFC297BA7326F4036C5DBF97D7
            03C64CE4F87E7DD0D0E1FB0F1F217D9CF0CD3740FAEAEA8E1C3D4E36B1D1AB6F
            DFA52B579311CDE0CDBB0FB2CA1C7FCBF039D5A14307D2DD14641F1653A64E5B
            B192CF5CBE9C9C9C9163B8732D68EAE337B4A5ABD692FFB358BF6B1FFC5DD33B
            B2131C1ACAB516574159ED752D7E53E2FA731E3262446A1A47AEB97A748DB8DF
            DBA5944869E9F068EE7712A047AF5E0E9ECDCDE4DE7C4AABDF084FE72E38DE7C
            DA77EA74ED06F9AC87F72EB2956208672CB71ED1E91C1377070C1D66626E05DB
            57ACE7FEFA6C9E97EF277ED38762139378E7E16FDF8D175BF266197175E5BF38
            EDC2C58B234670C496C197481FC37F8994D34F50422A8A7C89A273B02F8100D4
            FB120EE3B04C896EB48AD089E0FEBEF978AD68D404421C65AAA4D27C833BE5A2
            88A728F641F089E735EF5BEC2D29876EA3809B28AA103F76B0AF142A94849F01
            CA9A70460AF025AA9E6F2CDC6F2E4E38915888738B2FADC0B31CA35EFA9E2F78
            945BF677A617FF09BE141CCA3D6B62E090A1976EDC1214E44EED202020505256
            7EFFE1C36D3B77914D6C7807E18C7665D53563D83275D2D095F2E9BBE325895F
            069B94556BA16B9AA828EFAC0F80DE912F3A06DC1118203C3C827453EB97787D
            2924F27B6DFEF9BE41BFF108A471A385F00DCDB817D58C9B2840FAF85158522E
            22264E86B23872E67C2B7C494E5975D4A826E628F2A5E6ED7BD159DCB11ABE97
            144F9F3ED5E5C989C78E86DEF7FA4B34E0B4A696B6A49B8D5EFDFAB7E13729FC
            EAF51BDD7A702FB2072464E4D8BFF9005F12E4CCDD0474EADCB9E2F5F74541A2
            3CD9CC81156BD6D0ABD1D8810BE88B172F2D5DBAD4CA9A3B4105D0CCBC080D01
            D755C1E1DC5FB15B3ABABC6EB472FCA38C1CAE528C9D3B77BE7EF71EE96E1596
            D636E4589C0889F0379C11A3B9AB39D3F8FB7F4FF908BEC4F587394584BF5E9E
            3D7BB6F1AF63C83816BCBE347ADCF86759B9A49BC5FEC3C7F8668B71F1E05F80
            D584DFB4D2AEDD7A707DAFC69BE9C1D2D179EFBE7DE43F6CACDFB0E1596AEA93
            A74F27F1BC4FF6E9D39F1CEE07F815BE24243295EBD5A56D644AFA287AF7E158
            BF0174EDCAE77B9FB3E7CFF3A624EDCB5A20047F5042A2DC7F837FF5ED373FB0
            E994A7EC54BCAEE5AA4C3068F8A8CFCD9E3AD29967452EAF6B151515C5257107
            8101776A02F6BE23DCD6D77FD01080DEB79EA5CB96E9F3E413F75D184AE7671B
            3186FBB346935F6E92CCAC6CDE5CEDE68EF81B8A43878FC003279B5874EDDACD
            B9D991BA16017F10CACADC7935D9397EE2C4A9B3E7FEE2ACBF24A3A472F3D62D
            B8F1F51B0ED4D08712E3FC4EB067EF3ED6B6DC1FA3E72F5F21DD2CA64ACCA2E7
            57C353CD353D1B5EBDF0364EEFC88EA33B77B28DAE7FFE79E4C449E8828B19B2
            898589059631BE90112CFA0E6C307F06C3BF95B71F3F071C7E82336587BFC0E9
            0A62F2397C09AF05A226B671F91234B0051C6361DBF2CF6A70CE5499DDD83214
            5688CF3C915AC514F37CEE89FCCBE925B5EF5A56466529F892DF259CCE21A90C
            A7E95B56869F99E4525CF729BE08FB5842358AAFC6256B41CFA2E9E2B9F9942C
            9560BF8A4A6F1B72C7F77C5E4955632BBA7F2E3FEA4BEE1E1EBCE9169C3CBDEB
            57FBF025232BBB3DA540EC18985B40175C261A5BF2BF3E9B212D77E3EE7DFA08
            349BB66C9BC173C90E8C1A3F494D5D0306C0690CE3B78E02183D61C2C68D1C25
            F9C2C223FB72AE31A5E9DDB7BF98981819D4802F45C427926E4A4BB892C3D20C
            1C3A2C69C59AAAEAEF93B0E183E1D4B90B1304F8CCF636B1FC9EC19C97067CE9
            5C2B7CA94574E8D8A9E21DF97EF4F5DB775325B8BF47DCB0917F9EC0B0C8A83E
            0D4F72E3F525F8C40C0C0A6A646AD34441210B3B87F8A414534B9BF153F8245D
            040445C54E9DC66B76EBF9F4E9F3E429DC9303B12FD5903F397FFF00DEAC65E3
            C64D68BC5A6E6C2C9FAF6F7B353A63AD49E00F81B7FE5293F91ED272B9E34B34
            7C37B203F602CF76E73FBB0D1E319A1C8B85A7A7273C45641C0F208D6233240D
            8C4DE594942734BC6E61D1E2C5E470146E9EDCF3F1A60809933E1ED4B4F9E476
            AF870C62915D52AE6EC4512F65C8F011CF797C09FEF4A68AF1C9050FC073356A
            DC787BB7F96B366E0E5814A26F64D6FD2FEE4A62000C7BF40C67D0AA2760C162
            D2C7A2DFA04157595F963784B92D770E37E0DAF5EBA4BBB5FC0A5F2A28AB18CE
            59AF4640781AE9A3485AB682576E270A0A16BFFA3E23342E2985D754FFECD163
            E79E7DD0FBF5EB57DFE085642B1B23264C94D7D4D633349EADAEA5A8AA29ADA8
            0C57D85A06C69A86C6FA732D754CE72A696A5F7C9A55C536B5585A4EAE1F67CA
            3845352DBEE11DBEF086408119D2DFE3DB050505368EDCA5B70121F1192B57E1
            38D8CB8C2C7813205B59C063675F4D979E9BCFB5E80568D3B6ED8A95AB6869C8
            2C2CF9AB0F772C544A56E1CCD973543F263C3A962BA736005B3272F1C44EC779
            DCC9DF8001438608088B0889894F119D2126292D29232F3C556C96BCC2744919
            F829375B454A71B6BCBAA686668B13573487928ACAFE9C892E2564F9AC495B14
            11FDDB6F1C2FA70E1D3BA6ACF81E63DCB0854F72C2D91ADAB471BD7DFFC1D09C
            7BC12190C816A57C5DFB464A8ECF94632B7B47E88201F0EA259B58B46FDFDEC6
            DE91DE9D1DD2CD86AA962EE963F8CF5054596B75241D853F41A1547CE9BB2F51
            3A441AE847FDD43BBE8B88FE818D8A2F61A3A37233802F255761D589CDE918F5
            C4E4786E6A616345CF784939780BF95D44F1B93841794A115A46992488504201
            8E23E19AB99528FE358AADC259FBA20B514C21B9EB653554C4290FC567758EB8
            1D7B26F5DDDF952BEF477D09DE38C87B031BD1F14D1431FCF0F1938E1EF74A5C
            41B119FE4141D07BE3D66DBE45C701F6CBBE46BE75866BAFFA747661E1E17F72
            AE426E29C3860D631D0CC3DF9762BEC79780BBCF5EF0AD16F2DBEFBFD72F2F81
            4B8486AE62E133D5CEEE7B166C5E8A4ACBF9AD5FBAD4E4FA25ED46E33CCDA1FE
            4B56BEBEB46EFD06BA978B2F5FBE8EE3A910528FA62EB72F01F099B77CF57A32
            A2E5C0D31B141A4A8EC502FC99D797BA76EB56C1CA10A8CC6F329EA26213EBA1
            E1226C30CFD790F0CB1D376E1C19D172E098813CBE6466E7D0787CE969664E43
            2FAA66D26F20F7F7DF40740C9FC524CD476C06F7DA247BCEA5D84043F125C0C5
            85BB64163B5CF3F17278E24BECF597D8C9CE2BE8DDA7E9E2D10DE1C41389E24D
            233172ECF8FA2FCB1B62EDE62DBC2F1E4B7BA726776C9C5FE14B9F3E7F91E0BC
            B8842B7BD24701EF3F12D2DCEBE669E065D9BB6FBF86DEB4AD1C5DE877EC771F
            3ECE90E233CBB73980F3B3E759F1F20F241D2C8243231B7F8764273636B607CF
            CC6A001E48FB0E1D1A2A3BDEB66D5B2B0767FA57F7F1D3A715EB37900E36BAFD
            450EDBA16327BE5F09ED3F8117F0D0C009CB2A712FAD01E867926B16373BD68E
            F82554545A3674249F0C46CD24A019650C5B41CDDB778339A7AE49C8F0C9CE07
            6FD7BCF36601DE2499F58077DD6685D3E1E1874646F37EFAD7BF08DBB56BC7FB
            ED1830595864E9B265F41FE09DFB0FFBF2246AA791915734B1B0D4D2D327FFE7
            A4FB5F3DADAC1A8C4431FC5BC92BAF313D9E8B163D46A169282A1B8744E0421F
            4766FE9FFB125E62444D9903F74B29A3523294A0A41AFC58E2F33AC53EB63E92
            56DC92504FF2C1DB28E00ACEDF900C072CC449C3C1C770315FF0A57CEC4B0995
            28E1359E9517538EA28AF1CC3DD0249CAFAF0225432BC31920163F743A99FBBC
            B0F2EFC995F743BE049F7086E61CAB5481C922D3E6CF9F4F463400BC13858484
            921DD89829254B0F484C59326E3277DDEE66E2E6E57BEC18C7A2823926A67C67
            E5350707A7EF8B2E68F8E6138F882135DDEB59B6614BEBAE5CFBF61F90D55402
            E8A2B20ADEBC05A7AF5C6FD29778F33DB414F880A78F069F79A233B97DE9C0A1
            C3742F2F8B172F9EC593039D86AF2FD1F804F1F9B2B939484849F37E97CCD797
            BAF5E8511F5F1ACA5342143E5C1B49254C039FABD2FC0CBF4BD7AE6444CB8193
            E79D8F37D7DEB1295FCAE52BEACDA7472FFE61310F2FEFD6FD1175EADCD9C888
            BBD0A4BD2BB72F894A48923E7EF8062DE07B650370E7C72BE2AEBFD477E0C067
            E959A49B934BD76F4DE0793D3487311327AF598367FCD673F4F809D2C7E2F73F
            FE90515022DD0D0357D5C34771CF6084B70ED2DD5A7E852F01CA9ADCD9D24907
            0B151515D2D16C468F1B9F948C979B02C3870FFFAB77EB2516A08F03F0C630EF
            3D7CD4220BDDB17B2FD9B3D90C1D36829E4747F3F6DD7B771E6D6B1C4B1737AE
            D4F66595D5E3F9CD416804A169A2EF3EE03A1C42C2C2ED79EA02359F456C13D1
            7F22259555433903953366918F7E2E3273F30445B867503704FCC545257C5F48
            0CC007622FCE897F4DD2A173174DADEFF5D381CD3B77F39DBBDB38CD5F29C7F0
            6F62D585E7BD963F478B9EA2907414918DA27271D1559C258F0A3141035FC2AB
            95A81C745845A8880DDD856D84D352FE392DBE1C178FC2CA548496556075892C
            C426135781F52931BF4B62AAFB91D4E6CFCA4B3A780705DD4051E928A900270A
            4FA032E3E1F551703B0F97D04DA42A418132E12979C55459DB424ACFCAD01250
            292AF1434C769F651921E7B36BDE365676E867F143BE34CFC383AB9237B03032
            B699DFE175E9DA8DECC362BA944CFD35AE97AF9FF074EE2CDB8DD3B55B7783B9
            96CF9E3DA38F50CFD7AFDF64E515E1B2988C6B1EF016399B5F5E3BFEBE144F3E
            EFEB01995C1019337A7CCB3253CB2AAB5DB8C1F17D395F8ACA2AC5797CE9FCCD
            3B4DFAD28FC79700FA68D4FA256E5F6A7C2954D082457CCB5BF1E67B60273834
            9CF79BFB46982C243271F26405053E133CC0977857E477EDDEA3FC355E5A3D7E
            FC84363C17E5824222BCDEC517B2031B9DBB74A94FABD852E04E17C5709764B1
            729D0F9A4A46F0E3454E7E235F3937073867722C1E3CBD7D87F3ACA6680450EB
            418387F4ECD993ECCFC63C9EFC786DDA70442A78E15ABB5F0F77FDA5C26239DE
            7AB5FCE24B34FA0686BCBFF446183474B8ACE26C414141B23F0B3D9EBFAC31E3
            27D2537A9A64F050EEF81290BC7C657D90BC15FC225F9A3099FBADEFECF90B5C
            12B26AFD4629C5C656B0D403063E68E830412121B227BF3FA296420E04CF80B1
            29D9C4E2E3C796CDB0078243C286F1D82C5F3A75EDFAE79F7F8E1F3F9EECC9A2
            E6CD5B2B673732A851BAF7E8E9E6EDBB73F71EB2271B576FDE96576E9688C28B
            79EAF4199AAC7974646B6B59C013A2FF299457BF1E3E96E39D447E36AEDDC497
            D4F40C497E53E6B818317A9CA6B62E6FEDF5DDBB77BB78FB7669A0442F1723C7
            4D1830904FE278FF858BFAF4E32E24D81082D3C4A263B9BF3F65F88FE0BBEF0E
            8A7E88C25FA2C5E92824032B53349D258F5A9643BC88C797EA95895D51FE418D
            CA8C076A94508E4F321994AF082596A34830960A3C712E191E4B76F7A4E7C147
            9FC393D09CAFA5120FDE450B6EA1F0543C252F311FD7778A7A851B3C57F1942F
            E10250E04B3538B7385DD0169EC30410CE52FC1394093C2DB914C5E6F45F96BA
            ECFC8B667AC78FF043BE041F0FE41DA29EDF7EDBBD0F179B6B0EB62EDCF3AA07
            8D189556F0BD564C4060106C9CC633F18C976E7FF5826BEE2942428D5C6148CE
            C2595F795724F3D2B66DBBF193260F1FC1BFD2427E491957ECEBB7DF7F8F485C
            4ABAD980178D9EC19C6123474E9DC17FA5043B528AB335F4F4E3121BCBDD574F
            4169A5A402F715C9C57B8F1A7FC5BCFBF051DDC0888C6E2DF5F1A5D76FDE8949
            F1A9144CF7F205C4753C4F320F802B9F382F1A5A5A8A6AEA70A94A7668007AA2
            BF877783499FB02F4DE5AE19D5B55B8F922A9C4F9CFC9F13730BBCACAE390C1B
            3E92ECC3025E18E9F93829702BF8F4F9CBE2C4E5E4402C6C3C7D1AF7A5E73905
            1D1A5E6BD41C1A8A2FD158585A8E1C35BAFF208E1CC70D316A34F752A87A9E64
            E5F346AB485F0338393BF351C1DF7EBB7DFB361941915950D49DF31BE5F15304
            1F6770AF5F62A77BF7EEA6D6B6322A6A8D4CF105BAFC89AB18CF562139C7B8E0
            2D1525DD8CB23634EEDE3E6305B89749C8A86AFFC81C032E5F7270FB398BFBF5
            8D8C8673A683F3F40FE02DF51B1B9F20222A3EB1D16C81EABAFA736DECB81230
            90BE1F803E0E588A1867B58391E327C4C6C6D2BD2D42534B5B6CA6643F9E3993
            F5FCD1A6CD6C2D5D451535B2030F55AF6BFAF6EDABACABDFD077196DDAB5EF37
            68F08449931B493F1D14BC40444C8C2B6335172A9A5AA616D66FD95268928ED6
            E2D0402EB81FA4BCAA7A28675618192565D2C70F7B47C7BF7AF5EED9C0673728
            A2A6AEA14F4063450E274C9C24A5A0D8C88C8F31E326EA9BCC95949C4576E061
            C64C09F8EC1BDBE8B497C92253878D1CA5A7DFE07409867F37B51F3E39ED7B80
            7D2934158567A1B04C14998D22B32865CAC78598B01415635F629F8FF7FFC097
            A08129812F41A366E5615F02B781C75286034138FD036CCCF92BEE51E809AC4C
            4D12B7FF2E5A780767118CA17285C7E4A3F05728925AAA14974FF9522535DF0F
            5A25F52C15E39812764EAA2597E3C97B78FE5E218ACD30DC975958D182D980AD
            E3877C09DE20FEEAD9D3C2D65E7E36F9EAABC75F3D9B53269F66CF5E9C364A4E
            69B6B185B589954DB7EEDDDBB66D5BF1863BAC96BC6449972E5DE466AB48CA29
            4C12141A346C78EFBEFDE08A6DBCC0146905C529C2C27010E9466B93B333875A
            0B3E6EC2A4414386C25B70BB76ED7EFFE38FB6EDDAC1BD0F193E7CD214A1BEFD
            FA355E92A2F6DD7B61CE3AAD9D3A772EAA68B056121016130B9E60E3E6AEA0A6
            39557CC6C83163870C1B2E3263E66C6D3D6BD7F9F02E0CA771E2CCF7F5BB4D52
            FBFE037C3492BB6791955FD8B8D57FFEF2C5DC8AE4D250D1D0D4D4D587069E69
            6461D9875598BF73972E8666163A734C14582B79D47474B4E7181B9A99C379C2
            7FE154E9A37DFCF459862A74A3AAA52DCB36D18EEE6D04328E0D2B5B5BD2D728
            B6540911384301E1A903870CEDD5B75F8F9E3D878F1E232A21A9A8AE0E5DB3D5
            70928F468017A7B40C5E1D31790A7ED9D0F4E9D387AE844BFECF89B575638937
            D8D1D5236909FEFCB3DBC8D1A3E98BEFCA372DFE4A9B06DC72C38EDDF401EB09
            0A0D639FEDC34B65CD1B782593D14DA16538C771BEBBB5A3A39583A3A3BBA7E8
            8C19B071E0A0A6733A79B10A9EC09F61878E1DE91225F0C7DBB377EF4942F889
            EDD913274820A3F951FEBA96777E1DE96B18DE7CD67010D2C7A2F6DDBBEB8F9F
            9DBF79EBE48DDB296B704267D1E933E9F861E39457D70C1C34185EE4B2CAAA63
            C74F1C3C7C78CF5E7DC64D14983663A6A9955D870E1D8444A6365215803E1F76
            0CA8F29DCDE1DBB76FAA9A9AB04BC78E1DE19D70B606BE0DEF6F3F31BEF4B37C
            E9C3C74FD32539A2CA709E6BD6AC21DD9C84C7C4D163145535264C111C3E72B4
            E0D469AA3A78BD478FBFFEE26B83F47840434F5F670E47DE8E612346C016152D
            6D2D03C319D4975F808EE11C352D1D251535DD3946F4EB903E8E9BA737D7C4D4
            F8A52BE8AED6A14BCD64EED2B52B7C0C8D1A376EC8A85170712C42E5DF1B39B2
            59F945B372F3468F19A7A1A3AF696028A9A82832434242464ED7642EBCAEE003
            ED457A2619D7280ECE782D1FBCB72828AB094E159D28202C2C2A262D2307EFE4
            E3274EA22BBDB2831F391B2262E2A091AC2649DA4C09B11933A1898ACF109F29
            C95E3CBDA1DCD93FC8FB0F1F860DE7F8F24B6936FFAF21EA79F3F6ED34517178
            F387E77FDA0C895163C789888BCBCEC69F3BF0674B06350A1C61D870BC684A48
            64DA4C699949C222E305046729288EA7668B34F3AFD5D86C6EBB76EDE5955584
            C5A68F9B3869C8D06123C68C99C92AADEBE5E34BC631FC2729AC7A63B4FF198A
            7C88163F4311592822034566A270B0264A9948EE07B8DC87ABFF7A0FF97FE24B
            E04509E5547CA99CAA8F54CC8AF694500645A5AD037589CBEC9AF028F614CE84
            D478119D58F0A545F75154068ACDC1BE145780C2C097CA7128091FB9142554A1
            A4D754ABA2FE0BBE044F5D216E70E37B0A0D78DE0A87AECC8E3F9BF1AB738BFF
            902FFDFDBCAE7D5350529E535C96FBAAACA2BA314569922F5FBE5456D7E41797
            E61495E41597FEE0D19AC9BB0F1F4A2AAAF28A4A728A4B8ACA2B1B8F15303404
            FCEE0B4BCAF3E065505C5A5C5EF937C46119F81215155D5251A9AAA60E573F9A
            9A5A6F1AAD0DF5FF859A376F0B4BCAF28B4B720A4B8A4A41A35A539DEC7FCE2F
            F22560324F3ACA9CDCC6C277404D6D6D554D2D3C99AFDFFCF2AF0069AC7916C8
            918E9FC1F3B4F4DBF71FD4FEC063C92F2ABA7AEBCEF397FC2B293593F4AC9C0B
            97AFE5E671D462FED75352569E9E957DE9DAF5AC9C265E758D50F3E6CDBD478F
            1F3C7D4AFEDF72AA5FD7A4BE4CBB7EEBCEE367CDFA369DE1BF406E598DEEA174
            14720F853C47612F51781A8A4843E1E994386593F4E224CA44AD62C22AF2FFC2
            97E06C6933A1F289C750C131D89208C6524CE56628C3F3E57050A808C5BCEC14
            F568D9D9B4F78D16938D3D700F853F4291195442BC7C7C9CA832145585B38763
            AB0437035FA25B254EC487EF0B4CA9002784C0D6449569C28BC14A706F74EEF0
            E4275BAEFE50A9C926F97FE64B0C0C0C0C0C4DF28BD62F0166E6165CCB56B7EF
            D9FB23A1B09FCEB76FDF649438A62B4F11F95E1082818181E15770E87ECEE4CD
            A968F15DB4F8090A7B8E22C094C09A5E626B8ACC42515494290E2EF7E9F0081D
            65822B7E30817FBE2F15615781D38E2921691E12CA2953A2633E54D00CFFB718
            87D422D33A25673DCDAB6C24E01373E83E8A79062371DA86E4226A2552258AAD
            46D1E063F03C802F55A024BA95E33CE3C497E0BEF2F13DE2001734CA97126130
            9C55BAF2AADBBF34C4C4F812030303C3BF0D5D238E6C07F66EEEA4E367606CC5
            51A0595E4D33F4D72406681D010B16F5644D30A6B1B069AC3C03030303C38F63
            B7F93A8ABD87C2EEA3450F50F8532C4BD8975E105FC2CA94432D64A2328CE3B0
            12AD22A019A5D4D432F6797AFFB0868D883E735A66AA5162150E2B6141CAC1B6
            B30424AA184517A0D8421493D735F285F3C9BCF4A2CA86723F441C7E88E2E099
            79893389A714E223C453BE0432164B4DFF8B07472AA3224B942C2516E3067787
            CF84124E68F8645EE1F981D8390B0456BFDC7B3B9BDCC12F80F125060606867F
            1B4A6A1AC415289A4CA9D2222C2CADB8CADA78797357A3FA1F329DB59E84E6CF
            3FBB910E060606865FC397AFDF6CB7DE421177295F026B7A84C29FA188E73805
            1C16A7743CF70C2F64CAA32A3251D7FA2006C446403CFEC9BEC45AB01457844F
            32B102255553CB8A2A29AB01E1818D94CF245313F322F371E1A9C8E70BCE6767
            BEAA224F10270B0F3CC0BE149E81525EA164F02578F815386C8513F1B19E105C
            B5967A5AE846DFC69E490797A051BE04C249276D4FC8174BBAF3E6FDA7E624E8
            6B058C2F31303030FCDB50E4ACBCACD17089B356F0E1C3472D7D8E82E31A0686
            AFFF190BBDCA2A2A478EFF9EC1EFB7DF7E9B636442FA181818187E0DB5EF3F99
            6DB98B42EEA045F0F31E0AB98FC29EE116FE9CF2256A2D13BD90095C22B688DB
            97E86C6FC44FFE698DB21438617AD25D5239959EAE0C4784E2E07625994F88A7
            CCD169184A514C118ACE42910F7D2FE63DC828FEF091234FD5D76FDF7CF73E44
            51F084E4A024B0A00294082606CF03C812D540C3E8098A704032591186B1124E
            C06D1C97A3B6636B2A40B19485C6954C599D75F251C12F2A5FCBF812030303C3
            BF8D5FEA4B80B58D4D8FBEDFF33BF7EAD73F23278FF4FD4FD97EE8287B41AD1E
            7FF5221D0C0C0C0CBF8CD2DAF7065BEFA3C5B7D1C2DB28F42E5A7C0F853E46A1
            E04BA928829A78169E86C329B42FE1105311955B1CAEFBA95A4CFF685FA2D33C
            80A894E1A54429A04C204ED4C4BCD82A14FF1A0785F02AA3125C3D298912A758
            2A0F444C368A7C86165DBBF93C9F3DE6F3EEC3A779BB9FE2985B543E1532CAC3
            39C4B1FC945229CBA1D1BE04CF0F15D4C2F3EEEABBA8869F341803AD0445A6A3
            B82C2AFA04275324187DED6DA3A9265A0DE34B0C0C0C0CFF36E47FB12F7DFEFC
            D9D6C1B9679FBE43478CEED9AFFFC011A33273F349DFFF94AD878F77EFD9AB7B
            CF9E1D3A769C2C281C16164E3A181818187E1939956F35B6DC470B6FA00537D1
            A29B68F11D14FA08853EC5F1A548DA97A0A5E3740838B738B5CE87F8121536C1
            E9132ABEFB49F31B8E53D1C19FFA06C7A47B59E11AB85DDF8B83456CBB37AB81
            2C55A068B0940A2C75C9D0A8A5447028BCBD1A2B138C81AEA5E55435DB422C84
            705F2965385DF8C27BB117B2328B2ADFBEFF485BD3ABCA37B63BC097D2A86A4B
            703EF9B8E103BEA29E8A4A365F02592AC60D8E8FB7C3395451CA54EF4BA067E0
            5AD99456C1DD154E5C937637BB9CFEA5FC5C185F62606060F8B7A1ACA9435489
            4243EFE7D7D0FCF2E5CBFB0F1FEA1BD9FABFE6D3A7CFF5A7F4F1E3AF9AC8CEC0
            C0C0C04E56C55BD5CD77D1E2AB68F14DB490F2A5908728E4310AA39429FC05E5
            4B6938A8129D852D22962A3A541F628A29A7F2CEB1590ABEFA2FFFDE625889BC
            EB1B969F5728B21085C0D15EA1256011E01854AEB944F096D728BE06C581C954
            52D198122A971D8807E539ECC76956A34E86BE8D4D86562F3849969291800F3C
            16BA8BFA89F33414A2A88CB6E18F3A049CD87C8164F00FDC72B9CDC2CB282E1D
            67BF00B34A2C42895496706A4E1D913DFA50701CEEB3E57C9660183C8DA05BD1
            05280A67CF1BBD3EF3446AC99B77AD2C7DD9088C2F31303030FCDB909DCD9150
            5BDBC090743030303030FC6C324B5FEB6F7F88165E410BAFA160F0256A1553E8
            03AC4CA14FF0C4BCB017288CF2A5A80C149D4D29532E9EC08695A079BE84E584
            6D00D689629C1D2EA604A7588829C033E5969452D9B76124080CC85235110C50
            296C53ADF6A5D63510213A4F430E8A7A1079FA65F96B5C743464E72D14791725
            66E1A989D18528A918CFE2039DC37314E141711DA4D1867D895AE304C6185D0C
            7AF647729AC8F27B59AFAAE9DFCB4F84F125060606867F1B3E81C1EE010BBD17
            86F92E0A0D0E8FDE77E808E96060606060F8D9E455D4DAEC7A8C82CFA30557D0
            821B68D16DBC96291494E9215EC81402BEF49CAAC5F40245BEC4A90E686B8A01
            CF014F28A1EC88D304685FA2A337DF1BDB00500BF09F88026C47B895E21013C8
            123DB72D969EEA46A9111DF98101387139F55FF6E3FCBA16456571C0491AE046
            46AFC4C723FD4F4F305DDBCB7E1FFC178795A24A507439AE489B5846390FB81C
            CF419A6CF879A07D09740B9E8DACC14B1F5FC928FBE9591F185F62606060F8B7
            F1E1E3C78AAAEACAAAEAEA9A9AEAD7359FBFFC927C410C0C0C0CFF0E3E7DFA5C
            55F3A6D53378830FDE1589B98C82CFA1E04B28F81A5A7C0BB7D03B38511E56A6
            27AC5C792F28657A819509AF65CA21B91F78633ECDF225F0047AA51055DA15E4
            24A50C25833950E59E70F00AAC898A5FC5B332252452C912D88FF38B5A4C298A
            A4541067090711CA41099968F123647312B95F43496050E528AA02C554A3C4D7
            28B1925A92D4C2E012DDF08EF05C817A1561FF8CCD6A179F2AB9FED1ABCA9F9C
            B295F125060606060606060686FF285FBF7D4B4DCF87F6E5EB57B2A98518AFBB
            302CE40C0A3E8B16802F5DC1891F16DD4021604D77B132853C6229532A8AA05A
            D44B14958EA2A88A4C385701BD9089AD6119A04C806EBCBE84AB12BDC2F91562
            F3F14A21F0A5B8621CB4492A463199A00D282E177761AD2AC7B9BFE97C097F9B
            2F81C0802F458229512E870B345189BF17BC408B3328C9A94251AF515C2DF625
            EC7270923C0769BA95A144AA782EDC80E710E4332617C565F64878FA24BFC16A
            B9AD83F1250606060606060686FF1FBCFFF09EDC62F819802C5555D73E7D9E7B
            EF7EDAE7D64EE232DF7869C4C253C497822EA3E0AB78211328D3A2DB280494E9
            014E9717561F657A8E2253719429129429075B0D0E048132512123BAC58135D5
            FB12B804E810A7E7902AAEAFC852A894125CFB353A073B58621E4A8263E65029
            25E06870042ABB1DCE3EF7B7F9D22B3C1F2F2C1F07CA9654537305E1848B7114
            28AA980A9DBD46313528B11697BE85536AE58995A1A4D7B87E2E762D6A41178E
            D7E577884B53DFF4B8ACEA0DF9F5FC0C185F6260606060606060F8A7B36DEFF6
            39AE26A5E5A59F3EFF920A33FF4DC0916EDE7EB676F9FE278F323E7DE2A8ACDA
            4CBE7CFDE6B0E1E2F8E0137D024FFFB1E0220ABC8C822EE1854CA04C0B6FA290
            DB5439A607280C94E9290A7F867D091A9D6A1CF42686121B922EAFDE9AC02EA8
            E54609E01274A956764FA09621E1DE2294908B163F460BEEA1886764A65F0258
            4A2E4A28A4EABD525A855D0B8E43EDF2B7F9524C110ACF4131C5B8A6EDD20A9C
            8B82CEDD072A18039A0737A8D05312B57829091E20CFA4C4261B3C96C42A1C62
            0259C24BB6C097C09A286F0C7B7C27A3E4278698185F6260606060606060F867
            C17EA9B76EEF36E3C5CED3FCD451F024B793F1BA112EC6E11E668BDD2D16CCB7
            F4713E7FE5223D8C49A0DF52BE7EFD5A595573EDD2C300FBE8ED6B0F97BC6A4D
            E99E0F9FBEB86DB82818747498DF897E41E73A065E44011770A009A7CBBB8116
            DD22BE14F2102B53F81314F114BB0D3D3D2F3203C58032E5E1B96AECBE447B0E
            F125AA71FB12A802B42294928F02AF23C34DC86813F2BF8262D35044068A025F
            A272D3E1F474F4043F687496BC966B492B5A6C315E4015934FB9502996A56565
            B840530A3C1050A9424A6F8AA89CE3A07CC5783BD80ED7419A6CF849A8C6F125
            9CE2829AD9085A185F098FB14B6CFA81C7AF3E7EFA696B77195F626060606060
            6060F8A7406BCFE7CF9F63D7243BC4F83B2D0F1159E586CEB8A26B6EE8A603BA
            E58C6ECE43373CD1197BB4C30825C84A07EABB84B96FDAB585DE9DA1F97CFCF8
            E9D6ADA73B571F8C748E5BEC189DFA2CF3DBD7163BE7DB0F9F3C365C120D3C32
            CEF7D8D880B343022FB5055F0ABA88165CC621265CC1F60E5A7C9FCCCA0B7D82
            C29F62590A7B8EC25271D2BC682AC484D71A15518D52A6EFBEC452265E5F822E
            9C8C3B17F95C40F2D143D5222D92CFAAAEB93F6C2938580E568844CA43E03820
            12704C2C24B48FFD7A65A27D095C08D7B7855682CF24A504CFCA8307887351E4
            A2F83CBCA829B190B226F0A556E47BA0E24B4955F8C1C6D1BE548E57462556B5
            8BCE32D8975958F69AFC927E18C6971818181818181818FE118026C1CFF065B1
            5E4B160ED9668E2E38A27B5EE8A62B3A67858E1AA043EA68FF6C7448159DD645
            570CD14D13F4D0065D36456B65A7FACC0E885FB06DDF4EFA380C4DF2F5CBD7CA
            8AD7670F5F8BB00E8D738C0A73887C782FF5CB9716A77C78FDF683E7864B3302
            8F4CF13B3A25E0F4E4A08B03022FB60DB88873E52DB88AD38B2FB88516DE458B
            A90AB621D42A26224B942F4552B9C5E3F2C9AC3CEC36ECCA445B13A54CECAA00
            BE04DA93548A62B286845E950FD8B9F5E82D3899EA371F922EE78E59FA1CC567
            E3A97AD855CAF0D438180CC7C4B9F8E0E07F4388890E6781CE156359A2172F25
            500F0A9C10642921072542CBC3C59712E9C55AE5D4BC41AEE334D5B049C25EF0
            00C1970AA92354A2D80A9CF821F2FE95D4C2AF3F29E8CAF81203030303030303
            C3FF9EDA37B585C545CBB7AFF93352159D744277BCD1793BB44BE7F725727D42
            24877A088D9E273CDE4B74A29FC4707F91AE1182689930DAAB884E1BA1DBF3D0
            1907142A29602971EECA057238864679FBE6DD835BCF8E6D3C96621799601B1E
            EE1071F3EAC3562C61025FF2DD70492AF0D074BFC36201A74403CF8E0D38D78F
            0E31E1C40FD7295FBA8316DDC753F270055B6A1513C8121D5F8A7889A232A972
            4CD4AC3C3A0F382853D3BE043F5FA1B8BC794732EAADE0CBD76F05653587EEE7
            8F49BE8F62535174064A0641A2EA3B2596B394E96FF025CA7FE09C71FD5CEA51
            E053A5EE17DB603E654AD00AA8C2507062203995DC39009BD3686F8C87672C0F
            FF84FB055982169DF75BD8BD2DF7F33FB46A4D1A2F8C2F3130303030B498CAAA
            EAD735B56FDFBE7BF3F6DD3F61D1049C069CCF9BB76FAB6B987A530CFF2F79FF
            E1FD8DBBB78E3C38DB76B51A3A678F2E3AFDB6776ED758D57E4ED366B928A5EC
            587EFCEA993BCF1FA5E5666517E49DBF73D527C54FDC517280EDA4EE711A6D0F
            DAA3F3A04C2E2871F658D369B71FDC61D63235496E76E1E175879739442EB70E
            4DB45C1C631771E3E2FD77EF3E90EE665355FBDE6FDD25D9808312BE8724FC4F
            CC0C3823E47F7654C0F9EE811771AE3C3AC4B4F0365A740F2D7E80A34C38B7F8
            73AA822D28D30B126222CA9443ADC3292013F34840067C839F2FC596E0D473B1
            F9367B5F96BD7E4BCE86E2EDFB8FB7334B06C75EE9BDEC05F6B124DA5EC0468A
            FF265FC277578D5B12DCA01E026C8C2DC726034A831F57219E899704372A503C
            3C8A6A5C8B290E7A790ED57403132BC2078C2F403125B8F4534C19F6A5C8A7F3
            CEE596FEA42C798C2F3130303030B400B091D9B367CFB1B4090A8F098F4B36B7
            770651217D9C7CFAFCF9EDBB77E05555AF5FC34FB8DDD26BB80F1F3F52BBE323
            800DBDFFF0A1A1FDED9CDD82C3621686472F8C8A5351D7707272221D3F09FAB1
            C069C0C9602F6BF6638161F5904D2CC8560AB2A951E01C6A6A6BABA973A09F4F
            474747D2D76CE020F4530A3FE1681F3FFDF24C6BF0E83E7CF8084F1AFD3280DB
            A4A325C0ABAEE6CD1BEACCC96BC9DDDD9DF4359BF71FE897133E023C767AE65B
            EB68FE6FAD997CFAFCE9C1D347279F5CFE7DAB1E3A6B09AD7D92D2440F99A055
            A1676E5ECC2ACCE7FB9BCA292E387FFB5AF2CE154A5156DD569BFF7EC113DDF0
            45EB8CC658CE78F7BEC57F6EFF293EBCFF7874DBF165F6112B2C16AEB25CBCD4
            3224C12EF2E291EBA565956444B3A9A879E7BBEE9262C021399F83D2BE4724FD
            4E4DF53B3336E0C290C08B6D82A8F4E20BA844790BEFA245E04BB4323D26B3F2
            F0943C50A634A24C51D9544526B65979B851BEC4B57E093730A832149635676F
            464E29F7429D8F9F3E67BCAADEF4B0B8EF9217BF45E762598AA172D6FD1DC125
            F0A50A945083125E53C9FD285F8A0587A9C20D6EE0A0D92BAA2813DCA8C4B214
            FBBAB5BE040F079E28704BEA27AEC204CA042D1F2564A1A807579FE59367E4C7
            607C8981818181A105AC59BF71C21421C4E2F73FDA149796913E16CACACA9327
            4F0E8F4D70F1F293929F3D75C6ACD95ABAFA267397AD5A232626F6A519F19FD1
            A347878686EA18188949C98C9E3879F25431450D2D1D6313050585DF7FFF9DF7
            08DD7AF424274431D7C69E74FC3063C78E959595B5757056D6D4192F203872DC
            849952B24AAA1A4ECECEC3860D6BE492342A2ACADBDBC7CADADAD9C5157EBAB8
            BA797A7AD5B7F9EE1EB0C5D9C5C5D6CE0E7ABDBCBD131212C89E3CC0E3959292
            3236359B29233B64E4A80143864D129AAAA8AAA1A9A3070F564646868C6B1838
            028CF4F5F3F70E0C56D737129826A6A2A3EFE0E52B243215B637E737D20ACCCD
            CD7BF4E8B174C5EA39732D0CCDADA64C1353D2D036B6B03E73FEA2B6B6B68686
            0619D7285FBF7E353232B277709252549A2C3275D8E831F0F253D33534323583
            3357525222E31AC6D4D41446FAF8FA19CDB59252549924385542464E5DD7C0CD
            DD332424A4A5254AE1373E70E0C00D9BB7242F5DBE7ED396B4F48C1FD7123842
            4171D195D4BB2851069DB54017ED508CA4418CF3E3F4176444536415E6FA6D4A
            E8BF722E3A6D87CE39086D75BC72FB6A59456BB2BDFD47C8CD2A38B5EED06AAB
            45AB4C03D65B85ACB45C9C621319E91477FBD69396FE42CB5FBFF35F7751C96F
            BF82CF41399FA3723E27257C4F0BFB9D9D10707E00AD4C74392650A645B749EE
            07B0265CC4F6296B15D30B14918E1B5126BAD42C2813ED4BACC6A50AB1A53835
            5C78CEDCBD2F8B2AF97F69F5BCA062F9DD577D93537F83A34517E1ECDE7CBCEB
            17345CF189F6A5529CF41C4E1EFB5235AE511B5B85CBE6E2E47E204B30920A2E
            418B6BDD7C3C3808ABC58110822F51692DE20A7111AAD007BB6EE7FE942C798C
            2F3130303030B400E7F91E70F5598FB2BA765535C7579BBEBEBEF2AA1AA49B87
            3EFD075A3BB91A1A1A92D10D307AEC04B2030F1D3B779E25234BC6B198EFE5D3
            A64D1B3202A1498282A4E3C7080E0E1E2B20480ECA43EFBEFD5CDCE691A13CCC
            929621E39AC7E0E123C99E3CC8CA2BFCF6DB6F641C0F42E233BA74E942863680
            8EA151434768D3B6EDB80993C9B89F871AA03F87DC073F94B5F5366EDC484637
            4CA74E9DDBB56F4FF6E1414C52AA5DBB7664283F860F1FAEACA14546F3D0B66D
            BBE1A34693A1CD2322320A9E31B23F421384455F64E690BE1F60F7B103EDBCC5
            D1092B74CE1225CD44DA9D83D7C6BE79CF31C9AA11E012FF79569A4288195A26
            832E58FF7ED2624A8251557535E966E0E1E896A31B1C23379A07AF35F6DD6A1D
            B2CA7CE152AB8858BBB82B67EEB434045A5AF53660ED2535DFFD2ADE0714BD0F
            29F91C97F63D39C3F7B490FFD9B101E77BE2554C577039263C2BEF165ECB147C
            9B4AFF40A5CBC3E598A82973912F711EF048962FE1B54CF954C2B7467D090423
            2AD76ACFB3921AFE558C41FDEE659726DE2AEEBF9C4AC1072E11CB5A47F46B1B
            E54BA040E06909B928A100FB4C4C158AACC1A1245C34898E3B515598706BB929
            4183E784C852198E53C551992D62E1BEF271E6BDB87C7856632EE755D5BE234F
            C70FC0F812030303034373F10D0CEE3F6830B954A43878F808FBD7B1D2327283
            860D277D0D3372FC040545FE91016717D73FBBF720E31AE6CF6E3D56AF5E4DF6
            A9AB7BFFFEFDE83163491F85EE1C63D2D75A6648CCFA83CDC11A62ECC4C91212
            12641F169F3E7F16979022239A479F7EFDC9CE9C4C6858D8D8919B3D9BECC0C9
            AD5BB70636E3372224369DECF0335050501837710A3974C38C992C1012124AF6
            E161D1A24523C68C23431B454D439BECC3C9BE7DFBFFEAD5870C6A986E3DFE22
            3B34030F1F3FB21BC57801A1171959A4AFB5C05FD0CA3D1BD1211774D605AD94
            47DAF0EBECB0FFE2D1ACC2DC3D678F1CB87432AFA4880C6D982F5FBFA4EC5CD5
            CD6118DA2087CE59FCBECB6CACA904A34C7CA928AB3CB67ADF26AB855BCDFC37
            99FA6CB25CB0C662D10ACB8844DBB8EBA76F5757D79071CDA3A4F24DD0DA4B1A
            3EFBD4BCF6AB781D54F13E26EF7B4AC2F79498DFE9090167FB059DA7123FB02A
            D8E2747954C6BC457771FA079CF8E129AE5D8B95291D97AF8DCAC12D9AF2259C
            FB819A66D6902FC594C260EBBD4F4B6B1B5C76F5F9CBD7F3E965C3931EA01830
            312ACAF477F8523995BF013426172566A0A41C9404F75B81A25FA338F0A56A1C
            5FC28F08CE844AD890508C938FF33EC6C61BF6A5573863044E295E8BEF31A610
            2716C79924A8124FD1395DE21E5D799A479E8B1F80F1250606060686E6A26384
            A736D53371D2E4C2A262D257576732D7A2FB5F1CF3E21A6192A090A79737D993
            E2F3E7CF7A8646A4BB198006903D29E698CE251D1423C68C211DAD42425A9E1C
            A8198C9F34D9D2D28AEC49F1AAB44C689A38E96E1EDDBAF7203BB37070701C34
            7828E96E8ADFFFF863E0C081644F163B77EDEEDCF54F32A229A64D9F4576FB31
            162D0E192FD0B42CD18C193FFEC245526E951D0747C7DE7DFA92414D018F7DE8
            D0A1644F16E06CCD116F9A6EDDBA93DD1A45515171B29030D987A2CF8041771F
            3C22DDADA5F05571DC9E75E8DC3CB4D71CD9F447721D2337446F3FB55B7AB179
            9F25B67D563B9AAD5A5C5E5D454637CCBDD4C7D2EE4AC86F043A66884ED8F48E
            D67D92FA94F431B0B12466E5D6F9899B4DFD779AF8EC32F35B6FECBBC93A62B5
            45C412AB98E53ECB1FDC6DD99306BEB478CD256DDFBDEADEFBD5BC0EA8FA1C56
            F43D2EED7B62A6DF2921FFD32302CF760FA473E551CAB48056A69B3803042ECA
            F4985464C253F2D25044168A84968D224199685F02016828BE04B6500E8A6571
            E045497563A1C8F71F3F0F5D700645BEC0C724B9C5390F855326B0240AA7DDA3
            1ADE083F5B15F98186B33B80E965A3C44CE24BF115D4BCBB6A1C0B82E3C3F9D3
            C12E7868B81053EB7CA90467B34802017B83E2AAA8055AF978265E7221BE8BF0
            6C149BBAEB5AFA8F6715677C8981818181A15938B9B88A4971CC3133B7B47EFF
            FEFBF79A02C2D3480727DD1BB86C95529CFD9E6DEA8B9A9A7AB766EB16CDA8F1
            13FDFCFCE8DDD33232FBF51B403AE01AFAF7DF2D6C1CE8AE56D0BE430772A0E6
            212DAFC49E3F405050B077DF7EA4AF7974ECD489ECCC62F4F849A4AF79FCF6DB
            6F32B27264E7BABA8B972FCB29CC267D9C808AC0F343FEC386E82C69B2F30FA0
            A18B5755351F0969EED995C08891634877F380C7AEC416615BB468F164410EB1
            A9A753E7CEE41627C3473521D83066D818EEB3EAD6E3AF2B3770DD9B1F61EFE9
            23234F78A353F6284A0929FDA532DF70F3D11DB281DABFC7CBA3730EE882D388
            651607AF9E21A31BE6C3C78F571FDE940DD44549D2E88CC380BDCECF335E5455
            57B77441CEBF9E30CF90FD7631FB8C02F7E9F9EE370ADC661CB8D96CE1BAB98B
            D65A4524DA86DF387FB345B9404ACA6B23979F9FE3BE4BCF7B9FBAF7BED95E7B
            657D0FCAF91D9FE57B72AADFE989FE6746FB9FEF1770F1B7C04B28E82A0ABE8E
            826FE0B54C8B6FA390FB28F4210A7F8CC21E6365C213F3D2709429929A98072D
            2607C5145093E8E8063AC16AE03CF42A9DA8974E47D35EBF6D22ADDFDD9745C3
            236EE123C7E56133C17198529408DE5241D52F7A85B7C0F1C131708686723C8F
            0E27372FA10CA78ACA2DC1A32B4D3770A142920A2F014C8635FB8E4E865E3F0C
            6B0F95B0A17E4B331B163F4A99124199AA70D80AEE02FF97AAD50BBD517928E2
            79ECF98C37EF5B9366861DC69718181818189A8592AA1AB94864919BF73DF5D0
            6C35EE354BA01C16D6360ECEAE43870EEDD2A58B929A3AE960316CF4B80BD76F
            D3BBD7D4D64A48CB910E166DDBB513139FA9A1ADAB6760A8A8A4DCB3776FD2C1
            86A3930B7D04404050846CA5002B201D2D64F4F889E4102CE0503A060626E696
            A6E6565A7A8613260B900E1663274D9194FC1E9F5151E57EB0930505A7894F17
            9B39536C868498F80CD1E933A689CFC0B767CC1411139F2E296564624A76A630
            313585874F7666314E4040547C3AB8C16C55B5893CE70008884C25FBD7D5B97B
            7892AD6CD83A3849484A8E1A35AA73E7CEBD7BF7EED5973B86B37071C88F5C5E
            7BF8F8F3467566C9CA59D9DAC5C627B66DDBB6DF80EF4E4B03E6B628349CEC4F
            6168C867E1D3A871E3543434B4F50D9455D5264C9E4CB6B23155FCFB9442334B
            6BB2950D731BDB2953A60C1E32046E77EFDEBD4BD7AEF4F67A121213F93EF6B0
            88A851E3F82FA8EBD6A3C7A56B37C8B856B179EF8E09019AE8AC3DDA3B07D94F
            69376BE0A18BA7C3D627FFE5218C0EA8A29BDAE88A46BB1D06DA29BE25CDC8DF
            00E77FF0D2F181C14AE8B843FB33AE4A2BEDD3B27E42468A7F132141E1715681
            7B4D171DD50F3CA11F78583F68AFC9C26D26C19BCD166CB40A49B15CB06EE1B2
            FBF79E90D1CDE055694D6CCA590BB79D46DE7B55BD772B7AEF91F7DDAFE07744
            DAF7F874BFD3A04C02FEE7C6065C181078B94DD035040D9409FBD22D14720785
            3E40610FB13561657A862252B13545D2B1266A7A5E4C1E5626E24B6014F5BE04
            3FC170725154EAE0841B1BCE351DE43C743B7B68FC23149741D58AA5633B6017
            E018A5282A9FDC0BF6A50A2A1D5F01362BEC4BAF7144A895BE048D0E5BC14F56
            FC8A4F6BA4ABD186A5917A2A12C191E0B154A1F8D7387885F395537A09121893
            1E7535BFA6299F6C12C69718181818189A859C0A872F8D1937917450F41F3488
            745074FFEB2F0F6F1FD247B166CD1A697945D24DF1FB1F7F74EDFA27DDEB1F10
            C8BB58082E6D2B2BBF4F439A636C3C7612F785B29AB6DE9BB7642E0A9DEDAD1E
            F08A94A5CBE8AEE603E749F667D17FF010573737D24D616965356C3477A8419A
            2DB6A34565AEABA76DDB76C9C9C9A4AF798CE05C8E0574EED2454D5D9D7463A9
            30149F2941FA580C18363CB7A0107AF71D3E2A24C227DCF7ECD9337A7700AEA2
            D5B4B4D9F364004A1ADA356F5A5FB14455479F1C8885848CECA953A748775D5D
            6959B9B028F74C45A1A9A2A49B62284F70A963A74E72F2F2A4BBAECEDADA464A
            867BC2E488D1635EA667406F664EEED419DCCF0CF0F0E1437A77A067CF9EF22A
            2A5C3930E467AB7EFCF83D6D378C69D7BEBDE054D146660642D7B55BC4F95B47
            704A384A5643179DD13205A43A70B2816C467EAE6D9C6FBB8513D1796974751C
            3A37129D501FBDC4E6E2A366DD517975A5FDEA50B4CD129D77455152D7EFFD68
            F8EB5F4680B3EF26DBC53B74BC4E18F89D360838ACE7BBD738688749D016A3A0
            8DE60B57592F5CE1167DE6C42532BA19BC2AAB8D5B7ACE66FE2E53EFBDBA5EBB
            557DF6CEF63DA0E87B48DE1794E924A54CE726075C181178B15FD0159CFB21F8
            2A5A701D2DBA4129D35D147A8F0A343DC219C64196707A71AA8E2D0E3451BE84
            BDA808E77EA8F7251C578156840BBFC6BC440B2FFB6E6EFA84BF7CFDBAFD46F6
            C8A54F517C3A4EC0004700358A29C379C6134A507421F616BAD013FC17D77E05
            65022DA946F1AD8E2FFDE2869F043879AAE1BAB795D897E06C695F8AA6F2A7C7
            674D5EF3EC4E1A7E57FC11185F6260606060681A1B3B0721CECB5C43E3EFF190
            A257253D7B72047F1455BE5FD9D753565ECE9E5B8C86EED2D23324FF6721A5A0
            C49BE7DAD2CA9674B3109D25FD8A95D0DCC4CCAC77BFFEA48342B5814C000DF1
            EDDB372B1BEEBBD0D6D527DD6C040505936E162A5A3AA4AFAE0EDC896CA5183F
            79728B56DEBFFFF0E1B7DF38E6CBF5ECD3C7C4C48474B3D191737659FB4E9D74
            0D70EE41A7F9EE64138B71538466CDE25EA1F4F9F317BD3926640405FC829495
            9549770B292A29159A3E831C880284E4249B2CD1F8FAF971A5BC6BDBAEDDDDFB
            F7E9DEF0F070B295C5A021434150E95E7640A2C8088A3FBBF73873E1326CEFDD
            BB37578C0B548ADE859D8F9F3F73D91D3C76D247795DDFFE1CAF25BE8C1837EE
            496A73B37EF3257C6D3CDA61824E59A1C5D390642F8D79D685A525926E3A2878
            183A278C2EFF892E764167A40725EA6D3AB79FECD328F01A5E73F2004AD64327
            6DBAAED57D9995F6FE03FFE469FF41622313175A7A6CB70ADCA33BEFA4A1F731
            1D8FC37A5EBB0CBC779A046C31F0DF6216BCC97AF132FB905387CEC19F06D9A7
            294A2B6A6397832FEDB4F4DC3DC76BB7B6F75E359F032ADE07E5B132E15C7912
            BE6744FCCF4D08383F2CE862EFE0CBB8221351266A565E2895613CE401A72F51
            21A6A84C14934B790BD80BAF2F8115C0F64C70B0A06D57C8D934CAE72F5F575D
            C91CBA3C1545A5E1984C4A358A2AC6BEB4AC1AE78148282769EBB02F5186064E
            82C335951C96F2CF69E449A00BFBC27F2B28BB036BA23264C0003CC93013453E
            DC75ED87FE4801C69718181818189A4676B632B94264B167FF01D25757B7F7C8
            09B834261D0875E9D6DDDCDA96F471D2A913F7EA11D8F8E9F367DEE38784F2C9
            9C3667CE9C7102DFAB3F01DDFEEA995748B28755BD7E2D22369D745074EBC69D
            44A1713E7EFC2825CB11B8E83360A0E95C0BD2CDC6B163C7C808164A6A4411E1
            E1884C15255B29740DE7C046BAB739B8B8BA923D59088989933E4E04A77284D4
            0009191C87B1717426FF6711141AF1E50B9F5A4331F18964048B3926661F3EB6
            66BABF92AADA80A1C3C85128464F9844FA38E9CCB388C8C681D4DEB5B2E69E4A
            37439A7F81A9A9E25C6EF67BCF9EBD60FB149E954B7E0B16F3ADB314C1F3D86D
            EC1C684BCFCCCEEED9B3E9D574E305855F6464D2476B05FB8E1E94F2D14247E6
            A2239AC87B089AD57BD9AEADEF3E7C305934BFC3FC51E89038BA26882E8C401B
            47F5771BBFE6C856B25BA37CF9FA65F9A11D2854019D9CDB6EF79CF9EB433373
            B249DF7F1EBB397629266EDB8DDD8E1BCD3B6338FF88B6D31183F93BF5DCF79A
            FAED32F2DB691AB8D92C6895F5C273FBCED6D43437CA5A51F52676F919FBF93B
            7088C963B7BEE75E6DAFBD1A5EFB55BCF7CFF63E24EB7B6C96EF49313FBA22D3
            85414117DBE0DC0F9771EE8745D7A910D32DB4F82E0E31853DA1D2E53DC7756C
            715DA617282A1D4567E3754424C444F9129800F1252AAD5C5C360ABCE4B9FE02
            399BA628AD7E1B793E73F4CA74AC61789D1295670F4B11985225E54B601AD464
            36E8C2D3F3CAA8054E3CAEF24F68B42FE162B5ECBE54416D842DE5D897A2D351
            D4C30D97537F70522AE34B0C0C0C0C0C4DA3AAAB4BAE10297EFFE30FD241B16D
            DF21C16962C3468F1E356E3CFC9C25AF94935F40FAD878FCE409D7EC2F00B617
            97942A702EF8E9D1AB57625212BD173BCF5EA609704E33EBDAAD3BFB7D492970
            4CF9039AFF3D31009E305B4D73E0B0E13DFBF4E9336040AF3E7DC46749959457
            906E3640E7C81DB0D0D4D1A3BB7272F347702606484A5902DBE7CE9DFBF0E9F3
            41830777E9D265E2A449D96CABBFB8D0D0D2267BB2109D3193F47122CAE90CC0
            4C299C3EC1C4CA8AFC9FC5CEBDDFFD969DADDB77FEF1C71F6410859A8EC1AB92
            52D2DD12C424679143B0986B6543FA381933662C57C209650D4DBA4B599D7B21
            DC744929BA8B1DB8FA993A7D2619C1623095254F8F338B2370F4C4697A2F2EAC
            6CEDC908167AA69635B5F842B9BCA2B22F67AC922FE3A608A5A6B7DE973C16FB
            A0F9A3D129237448EE37D7363DD5C7E614E1894397EEDD19642D86564BA36B9A
            E894380AEBD053AF67DC96A5F45E8D535DFB3A786D0C0A1243A74DD121636434
            FADEA3EF1311FFE3F8DACEDB6AE97EC0D8F19491F31903A793FA0E470D5DF71A
            CCDB67E27DD0D46F8FB1DF3623DF4DD68B0FC46F7B72FF39D9A7292A5FBF8D5F
            71DAD97D87A3DB2E6BB79DC69E7B0CBCF6E87AECD1F4DC03D6A4E4839569A6DF
            094A99CE8D0E3C3728E83C0ABE80822FA28557590B99A0DDC3AB9870AEBC2728
            EC290AA5C4092719CF44D174E92496321119A055E1158ACD1E1F7F73FBA5E6E6
            F4FBF8E94B6669CDDC43592836074517A024B08B7214558A926B8835E16316E1
            F2B2201EB8DA2CDC1718546B9718FDD2C6C7972AF1C321DBCB704AF1982C14FD
            24F17CEAC7967C10F0C2F8120303030343137CFAFC5992738259FBF61D481F45
            664E5E5A6636B49759D98F5FBC7CF3964F7DC0F0F0F0D99C1923DA75E820282C
            025D2F33B2C467711C5F709A78762E1F9DF0F5F3E7CA5C27203CAD802DA7395C
            5B930E16DB77EF257DCDE0DBB76F7945C54525A50F9F3D7F9E9E919E934B3A38
            B1B0B49C2CCC11C480AB7F63B3B974AF90B070E7CE5D4807C5D1A347E1E7B8C9
            02FD070DA1D7CCB46BDF7ED214A1CE5DBA74E2498B0748C82A809152BB62FA0C
            1874FA0AFFA40243478E228328DA77EAA4A2A601DB0D8C3866D90127CF9CA377
            E1E2E499B3ED38134B8C9B3425979FEE3689ACB22A3904053C27EB376D217D9C
            1C3F7DB6576F8E4541A3C793E57012321CAF844123475FB8C17FDDCEE0E123C9
            200AB03E7AE6246FEA91861E7BBFFEFDB9B23E088A4B545491999323468F265B
            598C9DC89D0864EC248117D4A2A9D6E11B15883CC660B139A2F4BBFDEF2ADE26
            15AFF1BD7FFDFAD52E2AA083A7243A30075D34402BA7B4B1EEA01360D89CA565
            6555E5EE29C1C85F001DD347FB0D90F1B8874F5B90BDE0DF0A9DF422C4CEFD90
            A5FB6913A7133A5627756DCE183A1E3374DE6FE0B6CFC8F390B1EF6E03AFFDA6
            015BCC0257DA856E49D89A9E31B805E400006EE649444154C6FFCF9F8BEA9A77
            892B4FCF73DFE6E6B6C3C1758785FB6E53CF3D733C76E979EED6F53AA0EA7D50
            C9E7A8ACEFF1997EA784FD4E4F09383B36E87C4FBA28D382CB68E10D6A56DE4D
            2AF703F8129D2B0F94091A28D30B5294290694A9805399A8F8526C318ACE0A38
            F6F2534B64E0DDC7CF31675E0E5A998DD345C0D192A8197709D5783913760C96
            2F817B2494E1CC1038D71C35BDED9FD6BEFB12B5F28A54BF859FD476FCB308C5
            E7A1E8670BCE6556FE58D55AC69718181818189AE0F9CB7441CE096643868D20
            7D0DF3F9F3E757A565A96919CF5FA675EDDA55555387ECCC42447C666636BE22
            297A552A3E4B1A44A27397AE9D3B77861B320AB3E9AFF9D9812B1E752DEE8328
            6BE854547DCF0931455018348CF451681BFC68E15A008C31AFB0E8457AE68C99
            33AD6DEDB9124B006233242B59D7D970154EB6B298636A466EF14378AAE8A449
            1CF3D60E9C3EDFF5CF6E7FFCD1A62DB5DC6BEC24C1179939A48F8DA8A828AED0
            50BF41431E3E4B852E736BEE555861B1F170154EEFC8CEDA4D5BC8081643878F
            CCCB6FCDF26831CE804F878E1D3F7DE23F0BF1E69DBB5C213878207497D84C89
            D11305C0B5DAB4C10F7FB2F0D49C023ED55AE3E2E2C89E2C060D1FF1E8297EEC
            1A3C6BE11297AEE05B8065E0C08164048B311305EB7D8997C2C2A2C1C34690A1
            14A3C74DF8115FF2090F406EE3D1092B7448E70FFB9EB6D1BE6FDF93B546C5E5
            65C661DE1DC3B5D0590774D1122D17ED673374CBD11DB56F9B50A657E5A5CE89
            7EC86F323AA28B76EA22E3094F52BF27F9F8CF02EF1EDB366C4FB4703F61EC72
            5EDFEE9C8ED5691D8B53FA76278C5CF6EBB91C005FD2F73A68E47BC82C60BB91
            F72AABA06497A82DABF7D296D538356FDE27AE3CE1E9B6C5D379AB93F3366BB7
            9DE6EE3B8D3D771978EDD1F73AA0E97D50D9E7A8BCEF0929BF93627E2745FCCF
            4C0C3C3F28E8424FBA22D3A26B38F1C3A25BDFD38B873DC219C64199EAEBD846
            656065C2A5930A71A37D090B0395CF203CCD67FFE316054FBE7CFD9A5756E37E
            021C2C1345E7A2C40A2A275E35E51BA5387D39CE600EFA41F952125549F69F1C
            5F22C125365FC23309A9ED389B791E8A78AA7520E36EC62BF2F85B05E34B0C0C
            0C0C0C4D70F8E4993E9C0EA0A48A83188D5358FCCAC5C367ECC4C923C78CA583
            2AEC0C1D355ADF600E19DA3CBC7D7C077066E103B4F50CD817DB1C3B739EEB54
            27080892BE1F203D2B474DD7B0DF8081EDDBF3A9CB347CD4682DEDEF89253AB4
            B076133074C468232323B27FF370767616E14934376E92007D85A76FCC1D5F52
            50D770F7F0A0F7AD070CCA67C1423282050867EFDEBDC98896306D3A4756BAB6
            EDDA910E1EF20A0A05A772CCAB845708E96B062E2E2EC23C0BB7A64C13FF4C2D
            3D5252E14EE62E375BC5DEDE9EDEB79EAF5FBF8988727C0B0074E8D8B97BF706
            6BD73E78FC94AB28D6A81FF3A5B815C97D5D67A043B6E888699BF963ED62FD6B
            59C91E819CA242958879BF2DD147E7EDD019BD76C9E2627ECA09DB963FCD7899
            56987EF4E68593F76E3C2ACDCDAD2AA9A8A97EFFF103EDC305258536B11E6891
            283A6EFCFB2E8351F35498F54B34EEFA76BB8CDDCFE8D89DD7B4BCAC6F7756D7
            FA84AECD6923D7433ACE47B12F799C340BDC079663EABBC97A41A2D582BD6B0F
            B0D7976B889A37EF12571CF376DDE8EDB8C9CD71B3B5EB0ECBF93BE77AEC32C5
            CAB45FC7FBA0B6F751259F63B2BEC767F99E10F53F2D14787674E0B99E4117B0
            2F055F450BAFB3CAD7DEA1563151CA84DB633C310F2B531A9E95179583A2F3BE
            8798B030BCC249EDC2D3820E3C6C693D56F0AB8863CF402470DE70B08EC802B4
            047CA90C07ACB02F15A118508E729C742EB118974E8231ECA2F20F69588AE8EC
            146CBE84D75C511B93600B954230FC194A7A9E74F287A2AC8C2F313030303034
            C1B88993D8A787FDF6FBEF46FC52207071F7E163AE8248F5484AC9AE5EB3968C
            6B06702DE0E1E929C419E302FA0C1CC4751D7CEBDE8351E3C6936E8A3E030692
            BE1FE0FAED7BFD0670AB1A8DA2B23257AE70A16962A4AF25C8CA2B92FD9B81BE
            BEBE324F8927406216A9FD3A68F0E0FE8371A1217604A64C819FF4009AE465CB
            26F3C4CA80FA684F8B10E65C4CD5882FBDAEA911E759EC44FA9A62EEDCB9B339
            53DB03A05BF28AA45E6DFBF6EDB9628CC0046A2A1D3D0080CB4BDFC0A0612339
            66F4D1F4E8D1608E90B4ACECF10282641CC50FFA1210BA2A1EEDB041C71D7E0F
            939270D6CC2DE208A66D3F7DB8979314DAAC856E5AE08979CBC4904DD7DF357F
            EF34A707F2198D8E39A26DB613536C5DD747EEBF7CBAAAE635EC925B9C6F1CEB
            865254D031E3AE1B7552335EB6A8FAEABF957B77EE8798B91E3576BFA8657F59
            D3E6A2B6F5391DEB33BAB627F41C4FE8CF3B6A30FFB0AEFB7113DF43C6DE3B0C
            E66DB5F45F651DBC3F657B661A9FB82E17B56FDEA7AC3CE6E3BAC1DB6183BBF3
            16FBF93B2CDC775A78606532F2DCA7EB7540DBEB88B2CF31051F9C2B6FBADF69
            1C62F23F3B38E07CC7C08B2890CA95174417B10565A2D28B873DC02126909908
            BA22D34B5C8B0957B0CDC10558D9573145E6A3B8DCF0A3AD3181A337D3BA45DF
            C32925701C866A712538575E4C09155C2AC3411B3C198F0ED4FC33E7E3D5FB12
            E85C1935138FDECEF2257CE6F9283A03453C8E3EF6846FD29766C2F812030303
            034313F4E7540570A7EDFB0E92BE86799AFA527C16F76A229AEE7FFD656A69B3
            69D32632B451BE7EFDAAA5AD3D6A02F7D2112032328A0C620117AFC2E21C29F2
            7EFFFD77D2F703DCBC737FF0303ED7D640FBF61D4CCCCC172D5A448FFCF6EDDB
            2421EEFC6CC038812973E69AFB070559DBDA0F1A3C946CE5444EEE7B05A78680
            61020202A23325E95DD8993EEB7B1EB9ACDC3C095905D2C162C828BC20A75FBF
            7E70926DDBB69D3D7BB68A36471A0F76E8E37CF9F2E533D53E7EFC44DFA86FF5
            5BEAE72C090873848C3A74EC486FE7A5A2B252740677B606D2D730704763C68C
            1197E0F3A29265C912909357203A83FBF91944CDA31B3870201C046E4C9F3E5D
            5482CF7308EC3BC03F3106F03223EBA7FB52F8CA44B4D2049D9B8F926723A541
            7BCF9DFAF8E97B0DA8F2EA2AB3C51E7F388C471BE4D0791374D3111DD34591FD
            5078377468063A2D8F6E18A3DBF3D04613A58479CF737069DA872F9FCC58A48F
            761AA3CBB65D92956EDCBF5DFF0BFA2FA32FA999AC6A7D5A7FDE350DBBEBEA36
            97B5AC2F6ADB9CD3B63FA3EB784A6FDE093DF7E3FA9E278C7C8E1A7BED3570DB
            65EEBBCE3260996DC8F6653BF9CE6265E7DDFB0FCB961F0D705DE7EBB8CECB65
            8BA3DB366BB76D56EEDB2965DA03CAA4EF7948CBEB888AF75179DFE3927E2745
            FD4F4F09383336E06CBF80F328F0120ABA4215B1BD41A24C8BEEE2DC0F6174A0
            89B6265A99E0A23F0B2B533438523169D1E04E7961871E93536909200F5BAEA6
            B7497889120BF1AC3C381A2EF0FA8A5AB944657AA897A57FE6643C687C7C096E
            8023D1BE544AE50F2C40D15928EA79F0A167EF3E7CFFCB6A298C2F3130303030
            3401573E00B80EBEDA8C1A9D39F985AA7A46641F7E4C9792B971837F1A037606
            0E1ADC8B5FA632352D5DDE0BC1E2921209CED41400E9FB01EE3C7CCC5B40961D
            2945C56DDBB6C14878D483860E275B5924A52C51505080B3A5397EFCB8A50D77
            663660AAF80CFAEE1A0186F5EDC7BDEA06183A7294A39313194445E49439B36B
            D4D3E3AFBF044544FEECD68DFCBF01E8E3C829CE56D2D0915650949091939257
            92575153D1D2859F328A4AE292B36414674F9D3ED3C59514F315E60CACB56FD8
            97F20B0A79A370A4AF61EC1D1CE0B54746B33166DC048EC7FEAD4E8633297C3D
            BDFAF4193D662C6F924676B66EDF410EC4C3AFF0A5C475CB518832BAEC8A76EA
            20CBF1E661EE159CA5BA728A0ACD16BB23E36168B53A3A678B2EE8A39B1AE8EA
            0C7461103AD7035D988CAEA8A3BD0622A186DB4FEE7F9AF172C1EAF076AEA3D0
            115374CAB4ABE7B8C7CF9FC24B8E1CEB3F8C838AD1460D7024C7DB6A76B7D46C
            2E6B5A5DD286FFDA5FD0763CAF33FF8CAEFB295DCFE3FAF38F99B81F3072DB3F
            D767EB5C9FB5D6C1FB96EC282E2C218768808F1F3F2F5F7E38D8756DA0D35A1F
            D78DAEAE9BEC5C37D9CFDF61E5BED3C27D9789C71E7DCFFDBA5E87D5F1ACBCE3
            D2BE27A6FB9D9CEA775AC0FFDCA8800B7D022FA3203ABE7493A54CB7F0C43C1C
            65A227E63DC5E59822D2B02F8567B2295301361CB082C482C8438FC8A9B490E2
            8A5AAF53B938AB444C369E9887D747D199F12AC94C3CF0A57FE64C3CBA7DF725
            7A0B254BB8511B13E127F85211AEF91B9DEEB9FF79D5DBD69449A0617C898181
            8181A109E84BC37ABA74EB76EDD61DD2D7305FBE7CF1F2F65EB37EC33C2F1FDB
            79EE7CE77DC9CC5625A3F9B170E1C2D163F98495005D8339969696641C1BD5AF
            6BC478622FA4EF07F8FCE58B85A5A587B7B7B1B9859ABE41DF4183C9A1D950D5
            D2C2233F7F098B8AD631343635B736B7B6B57670DAB071D38E1DDC97E0797979
            A2333856FB00BDFBF627DD0D304B8E3B5B3A8D8898B8B68E0ED76571456595AA
            5683E1A346E8D8A953BF7EFDE883904D8D22AF44EADB723DF36DD9CABF72919D
            9B2720C851470B207DFCD0D7D79F29C53F56395D729686A626D7630F0F0F97E3
            4CD6D77CB6F1FCB2EAF915BEB472F37AE428828E9AA1E366285C51C6C3F0EEB3
            27EC310D7868D94505BE4BA3FF9A33112D9E8E8E9AA00B1AE8B612BA26806E08
            A10BA2E8C15CB45A1569F70F58B678E7A9FD03CCC7A39869E8A23D1630BD1E99
            3959E440FF61AA2AABFCB4CD0F6ADB5D55B7BFA3627D5BCDF29AA6E5554DEB6B
            9AB657351D2F69BA5CD0763FA5ED764CC7ED84D1BC8386CE874C3D769A796F9C
            EBBFDA3962CB8AEDE4280D00BFACE5CB0E2D705B13ECB8CACF79AD9BCB0667D7
            4D2E6EDBECE76FB79D8F95C9D873AFBEE7016DA24CC7A47D8F4BF882329DA194
            E922A54C547CA93ECAB498AEC8442B13CB97C2D35158066E11D45A26BA8E2D28
            4D5261EC91D6C497800F9F3EAFB99481DD2C3A1DA7E08BC9A726FB81299551BE
            F4CF0E2ED18D0E25C5D70797E8C81B15714A0265A27C2F361F4567D91CC82AAA
            A8258FBCE530BEC4C0C0C0C0D004E4DA90458F3E7D1E3E6B6E71120064E3754D
            ED840913B474F5C92158F4EADD574BD7808CE344649AE89FDD7B90716C0C1A36
            DCC9D979DEBC79641C2770712929CF3D0F8DF4FD0CE0B15455BF161611992E25
            438ECEA24FFFFE93264F86315FBF7EFBF419BC09CF55E35B22962634228AECC9
            06E9E3A177EFDE431A087049C9293A383890716CC053111E1E31C7CC9CBD9430
            2FA3274C9CCE396D72E88851B9ACFC786453A348B1565E89CEE058BFD4C84CC8
            67A92FC64DE4489CD0AE7D7BD2C743FFFEFD070DE53F83515155CDC5C5858CE3
            24343454CB700E19D70043478C1016E7C899D1AD478F1B376F9143F0F032336B
            3CA7E68D1A37F1077D69D5E60D4877084A9640676CD0268B0E8602CB766F79F7
            8164C9ABA7BAB6E661DA53B7A4903F2D04702E876D3AE8A81E3A3D07A78258AE
            8A0C47A8791B1DBA7CCC24D8F437CBBE68B72E3AEFF0479CD2CAED6B2AABBF67
            8FFCCF027F8EEBEC7C2EE8DBDF56B7BAA7627E5BD5F4BA86E9350DF31BEA5637
            35EC6EA9395FD79C7F46CBE5B88ECB0923B703FA8E878CE61D30F1D866E4B366
            6ED0EEB88D05B94DA48B5CBE1CFB5290C3F200A7D51E2E6BDDDD36CC73DDECE4
            B60594C9CA9DCCCAD3C5B9F20EA9781D56F43E2AED7B6286EF2950A689FEE741
            990607D051A6AB68C1759CFE61D10D2AF70328D303CA979EA3F097283C0D8581
            32510D94299A4A329E50801272620EDD27E7D142E02D22B3A8D2EB54164E5F1E
            9585BD221E0E48056D12A9F64F0E2ED1EDBB2F555053F2EA7DA9ECBB2FC196E8
            1CF3C3F9858C2F3130303030FC3AE84BC37A3A76E9D2225FAAA7B2B272E468EE
            8BFE366DDA906E36FEEAD9877473327AECB8B1E3C691410D20A5A84446B3201D
            3F95B9E6E6E4E86C189A9891EE6650F3E6ED409E940CA48F13F10656DA8C1A33
            BE43870E7C65A99EF7EF3FB46BD74E40984F70AF67EF3E4EEE5E1BB66E9F252D
            4B365188CE94AA2F694536358A84B41C9D5140827316DC6FBFFD76F6DC79FA38
            5C5CBA7A7D3867E5A8EE3D7B913E4E780BF2D28C1E33AE63C78EDEDEDE641C3F
            962F5F0EAFAE7193392242347F76EF6EEBECB27CDD7A314EC79B282058C6AF3C
            310DF8D224CE6772F4F8493F52AF16C0BEA4DC1DF90C4467EDD13E676425ECB7
            2C3A2D3787EFDAF4E2F2D2AD270EABFA5B0DB399894C4723CB71C8640C5219B0
            707DDCF52777CC83CDBB1AF5412B55D119BBC17B1C0EDFBF909699CE1579FB6F
            A2A3A4B35ADDE2969EDD3D35D3FB4A467754E7DCD030BAA56E72576DEE3D759B
            FBAA4EB7D45D2E69BB9CD173396EE87250D7FEB0BEF36163F73DC6BE5B4D02B7
            3845ED4BD9FEF163634B5F56AC3CB8D07D7590C3B2208715BECEAB7DDDD67BB9
            6C9CE7BAC9C96D9BEDFC1D96F377CFF5D84B2B9396E701754F4A99BC8F4FF739
            298CA34CE7C7F9D351A6CB68C135EC4B0BEB733F3C248598C25EA030F025568B
            C8A0EAD88232652BECCABB97D9FA4CD99F3E7F39703F0F453EC5478BCBC36B99
            128AA8C8127848BD938087B029CA3FAA615F829FE5547C89E54BB1942F25D34B
            B0A0B71445E7FD9594B1F5526B3EB668185F62606060606802726DC8027CE9DA
            DD7BA40F2FAFCFA7CB04D1C0ED818306913E1E9435B4C83816A3C64D207D2C46
            8F9B40FAD81839769CA68EEEEB9A1A32A861B8AEDA01D2D1149FBF7CB1B6B123
            FB50C063E9D2A50BE9E664D6AC5913A6705F885B393A93EE66F0E5CB97B13C49
            2C481F1B7CD31B00E23325E5E5E5C9A0A6487D990EBB68E91928A96A5ADBBBF4
            E8F117FC77C284891F3F7D2A7A55326EE264EA9004152D9DE292527A47B2A951
            A49554E88B72351D3DB289859D13FFE08F90C8D48E9D384AFA4E9CC227EDFB0C
            29EEA56840878E9D651567CB362337068DD2ECD9F33CBCCD2CAC649494E7DA3B
            B76FDF1E0E327EFC7878ECF71F3DEE3B90239789A48C7C5535CE32C7175E5F1A
            3379CA4FF025A56EC8A71F3A6B8B7658202BC1F04D2BD9B38A7301A79D9697B5
            F7ECC9CDC70EAEDCBBCD2F3974E9EE35E5D51549DB93BBE8FD856267A2B3CEE8
            A44BCF406590D8DA37ADFF42FDDF84A290CC4635B3BB5A160F95E73C5036B8AB
            A6775343F78EDA9C87AAA68F54AD1EAB38DC5371BEA2ED725ECFE584BED3613D
            C7E3FA4E270C3C0E19F9ED3109DE6E1CBCD9367CDF9AFDE458FC58BEEAC022F7
            950B1D96063B2C0B745A11E0BAD6DB79BD87EB4657B7CD8E5899765AB9EF36F5
            D863889569BF96D70115EF43723E4767F91E17A3D2E54DF13B3F38E022E54B57
            B032E1281315620A7D80421FA1D06728E439D6A4F0741C658A48A7328C67503F
            5F3A1CC92EA96ABA8A7123E496549B1EC8F93D361B47AB92403040990AF1D2A0
            D872144B056DFE7FF8129C2A6CA19207D6FB52423135B1B08CCAC39E11DBDA40
            1CC0F812030303034313906B4316EDDAB73F7EFE7BDCA0ACBC922B7DF3788129
            A48F074353B3DF7FFF9D8CA398367326E9ABABF3F6F619369AA38C29CD1F7FFC
            21AFA04006354A59659548CB13AFD1C045BFAF7F00D987C584891C9564EB79FF
            E1838A26B7FBCD5653D73130801B9D3A77EED0B163FBF61D860E1B4E76E02134
            2C6CF0B061F48EF5903E16C23C159600503835758DE0E06032A82580707EE0FC
            A63C32369E1C9785A59DFD870FA4EC0CFC77D8F0E152720AD2F20A9326E374E4
            3432720AB3A489CCE8E9E9D183E594667315DA9251F89EB68E9D313C4A4CAFFE
            6287AB9A134DB71E3D070D1A4C46B410F8957DE2CCACEDE1E34F8ECBC2C1C5B5
            91ECDBBCBE346E8AD00FFAD2CA4DEB907A0F14351A5DB4401B3491415FAD20FB
            8B776FA6E5E694555536141DAADF9E5990FB3237236A6BCC20DB09286A063A69
            8D2ECCEF9AA81FBA349A1EC0F0E9D3A739329ABB352DEFAA993E56D07FA8AC7D
            5F45EBAE9AF60335FDC7AAC64F552C9E29DB3D5071B8A6E17451C7F9848EC329
            4397D306AEC7755C8FE87B1F340ADC6710B077EEE275BE2915E50DCE6C5CB112
            FB5288E3D2450ECB163AAC08745AEDEBBCD6D375FD7CD78D2E6E5B1CDDF0AC3C
            7392FB61AF8EF73E75EF034A3E87657D8F49FA9D026512F63B3BC2FF3C0ABA84
            2B322D006BBA8A16DCA0123FDC43210F51C86314F20487984096B02F8129A5A3
            48B0A61728ECA9EB81D4F25AEED99B2DE2E3A72F3BEE16B6894CC39A940CBE54
            807370C71661598AA9C0D6144F4F75A3ADA984D5E0369747D1F3F7E82EEABFE4
            67FD162AD4837FD2478346F572ECD5C2C6D797F0314B497EBCA47294588EF358
            C465C61C79401E73CB617C8981818181A109E0029D5C1E52FCF6FBEF76CE1C71
            83CE5DBB923E0A310929D2C1C36C754D328885E03431BA2B313171D8489CF09A
            9D3FDAB499306952F5EB06BFF2E7E24546D6B419AD2CEC03080808907D588849
            48923E4E72737385382BAE022A1A9A12D2DCEB9AB66CC579F378515452262358
            FCD98DA352AAB0181F591A327CA4B58D0D19D130C525A57B0F9F84B6EFF0F1BD
            D08E9E7AF4FCE567AA9C2B1716B60EE4D02CD6AE5B47FA5AC8B53BF7C77286AA
            FA0F1A4AFAD880EBD75163B9A7654644715CDF4F11E17E6E814143870934ACE2
            F5E4151649CAC80F1E32041A3CFC7D474F3E789ACAF7B1AB697304C4C0E4AF5F
            BF4EFAF8F132337BB2304711B01FF7A5A5EB5721FD7E68871C3AAF85E2C6224D
            D455B9EB341B69391F53AD407BAF84B08D47765F7978A7B0B4E4EDFB775C8F22
            AB203F6A5DB296AF4E77BB416889143A6381AE38F5DE69E397B8988C60A8AB2B
            2C2CF2D5343DAC69F940D5F89982EE3345CD274A9A604D8F94F51FA9183F56B1
            78A46A7D4FCDE69A86FD252D87B33A0EE7F45DCEEABB9CD0713DA6E771C4C0E7
            8891FF7ED3A05D0129D969391F3FF04FB0B63C716794C7EA08A765A1CE2BFDEC
            97812F0538ADF6765EEBE5B2C1C56D938BDB565BF79D56F37781321979ECD1F5
            DAABE5B55FD5FBA09CCF61399F1312BEA745FDCF4D0838D73DF01C0A3E4F29D3
            35EC4B0B6EA245B7A9554CF7B135853D41A1A9D47CBC7414F61227B58B7886A2
            9E051F7EFAF6E30FD5D702F7BE97FE0A07B2E2725072114AC847F17928B61047
            6912AB50E26B14578512AAB035C5BEA20ADA524E82ABD956E396508DF3E98102
            E16C75C5D4F2A752AC280930BE048FC73924583A9400DB2B718B8703527BE15D
            5841217A4CF31B5D9A16E7C103F5A2CF8155990A1A9E8947958DC2DB41FF3222
            0E3F248FB9E530BEC4C0C0C0C0D004A3478FE58A1B189ACE257D147FFED99D74
            50F4EADF5F594D9DF471326C1877AE6D292A04B16AF5EAE952D264131B9A8646
            F48ECDE4DEE3A7E3277D0F83003D1A5818C317B20F1B7DFA0F10151525DD6C2C
            58B8908C60C3C2D65E5B1FC797D899384588ECC386BDBDFDD011DC059DC4D90A
            28CD3132265BD91839B689B55BF5BC4CCF52D1C4D935DAB56FFFFB1F7FB46BDF
            71869C929313F774C1B9E616E3267128A2829AFA9B862783354E45553557F805
            58141A4EBA592C0C09E37A39F5EADB97F451888AF129F8DBA64D9BC0C04032A2
            511E3F4B95F89E48F03778F8336414B9EA1A03FA06867D0770646657D4D0E20A
            4071919E953389D397C60B8ABCCCFCA1047429EB56229BD1E884163A2985C27E
            438E08797647E162285903C5A82317D1FEE6D3A65A2BE8FB5AD9847879C487EE
            3C79E4DCED2B07CE9CF0898FD0F1B1EA6526803C27A14DCAE88603BAE1DC779B
            D1B2735B3F7FFE5C53CBCCC4233CB8F7204ACBFCA486F94355A354459D3479CD
            970A5A204E4F150D1E29193F5431BBA736F7B6BAE50D0D9B6B5AB697B51D2EEA
            389DD3753EA5E77642CFFD989EE751439F03463EDB1D179FDC7A342F877FE287
            73276EAC5EB43DD4267991C39200A715812EAB031C57F93AAEF1755EEFE6B6D1
            C56DB393DB76DBF9BBACDC779979EE9AE3B557D76BBF86D74125AFC3F2DEC7A5
            7D4FCDF43B3B25E0EC68FFD37D02CFA0C08BB8822DED4B7856DE4D1402D64407
            9A9EA1D01728F425FE1906EEF404C5BF883DF1ECEB0F2F51ABAE7DA7BFF549BB
            D83494988F62F348AE3C708CA44A945883E26B50622DD61B309FE8429CCD1C6E
            800E4157F25B94F40625BCC6C6822D854A410EA29204BD5528B614CB554C018A
            82F165785E1CA814F625185F4BFD04E92AC486867D89729B1635EC4B70776068
            B42F818CC16D4E5F8AA1FC0D2B59C68203CC7C3C06060606865FC6FE63A77AF5
            ED47AE1029664A49933E8A193CC9E280D163C6926E0A3B3B3BF9D92AA48F45C7
            4E9D1C5DE743AFA1199FF40963274CD23336BB76F3D6ADBBF7AFDDBC7DF3EEBD
            DBF7EEDFBEFFE0F6FD87576EDCBE79E7FEF5DB772FDFB8FDEEFDF7E928A72E5C
            EECD59AC69A6D477096912090989C9FC5223C8C8CA9211149292925CE90A80CE
            5DBB7AFBFA19F1F31C93B916CB962D233BD7D5CD9B3F9F77421A606A4AD245B8
            B8B8FCD5AB37D9CAE28F3FDA08894A242C5D71EED2955B77EFC1C3BF79E7DEF5
            5BB7A15DBB7507FE7BEBDEC36B77EFE751A91AAA5FD768EA729BDB84091C730B
            4F9F3D473AD808090F6F680E58731010E4AED5DBADFB5F3E3EBEA4BBAE6ECF9E
            3D13267307F194D4BE4FC60B0E0E1E30947B9A22306682406C5C025853CF9E3D
            FBF6ED3B60C080CE9D3BC3CF6E1470434040405858188E505E5129C313BB1313
            9F4E1F9F66C5CA55A4838DA5CB9635FED8A9F9781CBE3476D28FAE5F4A065FF2
            1743E734D199E968DB18B46B2A3A3707DD7241777CD04D5F74D209ADD64081C2
            C87118321F8474FB0CB3159D304F79A4BB2CB21D878245D0066D74C115DDF142
            67EC866C345B7E66CBA7CF9FAA382B38FD97815FE8CBD497CB0DEDCE6A9A3F54
            314855D04C97574F97D77829AFF34C51FF8992D10365E3FBAAA677D4E6DE52B7
            B8AE69754DCBE6928EFD791DE7337AAE2729653AA2EFB1DFC0738BA9EF32DB45
            C7B71C2B7D55CEFB22292FABDABDEA448875E222DBA410B755FE0E4B039D5606
            813251B3F2E6E1F4E25BE98A4C961EBBCCBDF68032697BED57F73CA4E87D54D6
            FBB804CE95777AA2FFA95101A7BA075EC00B9982AF53CA741D2DBA8E426E50CA
            F480F22568A954A0E9390A075F4A8D3BD6CA64E2EC7CFDFAED715E45BBA84728
            9ECA541E91856B1625817594A2D84A94548BA34CE03671E04BF9B82BB6900A0D
            55E3AEA41A2A5E54424D842B22A242CF828B2BC151A36850264A5A92A9F80F6C
            C1C125D8AB9A8A0EE5A3843CCA70E8197A3C52D44883BDF8F8121D6282235303
            E0EEC0D3C0FDE233FCF731F3F118181818187E190F9F3D9F28C4711DDCADC75F
            A48FC2C7D7AF3FE7BA79A0EF80815A0673ACEC1D6D1C9D0D4DCDA672266EA691
            94C5A9A82B2AAB44A6F349830657C67F76EFDEA77FFF214387C3F1070C1A3C6C
            D4E8E123470F1F3DB66FBF0143868E18326CC4E0E123B5D896BE8C1D3F916B7D
            94AD932BE96B067025646E6149F66463D8A831A3A8855503060C54D1D4E27DB0
            C08C59D82183172CECD5A72FD9C486B0C854E3B91676CEAE732DADB85269D34C
            9C82AFF569D434B5C956367EFBEDB79EBD7A813575EADCB977DFBEBDFBF6EFDD
            A72F6815F9D9B77FDF8183068E18D9AF3F29E2B430349CECC9028CCE2B20E8F2
            CD5B15D5D501C1C106A6DC8E3A791A9F485A8BB0757010101421876321C83371
            919D0E1D3B85844590FDEBEAB474B893CEB708FA202EF33DC8FF59F4EEDB6F9E
            B7EFFE23C71C9D9DDD3DBDE515B9AB334DE29770820BF025AEFA4B23C68E4F4D
            FBA17CE209EB56A0143D74CB12DD5045D774D00D6374CE08ED52421BE5D02E35
            74D612DDF140B7DDD1290BB45303C791D6CF469B34D1116374DE04DDB3460FDD
            D065A7A16B2DA6FB1B7845FAC301DFBD7F471F990178F7EE7D88EF82B586B617
            35CD1F29E9A6C9AB67CAAB666265D24AC573F30C1F29CD79A8422993BAE90D8D
            B9D7342DAF6065723CA7EB7C46D7F594BEDB51FDF9078DBC7698F8AE30F05A62
            B9F0CCF6535595DC3A5A5D5DBB79D5D148A7E5118ECB239C5704D9242D705C11
            EC88D38BFBB880326D7073DBE4347FABADFB0E6B5026CF5DC69EBBF43D776B79
            EE9F8DD38BE38A4CD3FD4E0AF99F181B707C189E987711055EA572E55D438BAE
            A1C5A04C7488E909CB979EA270688F86AE7EB1F7463A39891FA3A0ECB5D4FA27
            EDE2A9424CB81E6E2155AF164CA302EB50223430A2221C7D82165740C576A820
            129125E82AC47BC5516A842B38812CC1C6121403DE528EC727976099C1D3F3E0
            B095D4EE303817FB12B80D1C87AC416A76C36E46CDC7C3AEC5EE4BD4D43E7C9B
            BA01770D27169FE9BBAF95857D01C69718181818189A4652AE89A473D325F9A7
            716B843E7DFB5BD9D8C1BE771F3EFE8B9F633493E89858FA1C009007B295E28F
            366D1E3E794AFA9ACD187E3ED33823C68C319C3387DEDDD0C8846C6D365DBA76
            A5F7A519347404E96815F441B6EDD8318A27FF1ED0BB776FA1A97C626863264E
            DCBB6F1FBDEF8F60EDE0488ED83C649454C89E14FD06F2A905DC7CE8834446C7
            F4ECC327257DC78E1D27F07B4E060F1B46EFD838B85E2D67006DD4B889A9693F
            74C11ABF7135DAE68D4E7BA07D86688D92C0FAB9D3520CA606C94C329F24E834
            A3FB0249B446071DB141675CD1250F742F18DD5D802E7BA18BA0490EE888FEF0
            654602C1DAE12BE3E0509F3F7FFEF4B9B1B4D7FF416A6A6B25FE1ABB5EC3EC8A
            96D913459D4C39B55C59E55C39D54C398D3479CDE70A7A78569EF29C072A46F7
            558D6965BA0ECAA46D7B51C7F1A28EF3593DD79306F38E18791E34F63B60B160
            B3D982651621170E5E78FF9E2444A179FFFEE3FA5587A29D9647DB2E89B04D89
            715EB1D8216591E3D260C715D442A6751EAE1B5CDD363BCDDF663F7F9BB5FBF6
            B91E3B8D3C76E879EE56F3DAAFEC7378B6EF7119FFA3627EC7419926FA9F19E1
            7FA167C065147C05A7CB5B78052DBA8A67E5E18A4C8F5821A6A728EC310A7BE0
            7536AFB8F28792E3D5F3E1E3E70B6965FD929E5189C541398AB1632494E1B052
            4C314A02FF7985E2418740A54096A82549203CD08B5707BDC293EE70B95BCA97
            70E8E915AEE604C61559887D2906ACA61CA5C04128AD8AA12257F434B9F83C2A
            2F1FB85335955882D3881A6F38BE04A741FB12B52F9C36DC757D2FF6BD72EABF
            7047595EFB5B1F8B637C8981818181A169C4394B9A02BC2BE3878E68C1557ED7
            6EDD274C9C48EFD8A76FEB6509080CFA9E296E9642FDC2154CC74EFCB3813749
            973FFF24876806EDDAB79F2C2040F6A45051D5207DCDA06DBB763ABA24C51C0D
            5788ACA590A3D4D5CD9E3D9BEBFABE21468E9F70F5EA55B2DB8F71F4D8314959
            3E79C0F932439A7BB6E41F7FFC41FA5A05390ABC62C5C5FB702E4F6A88C10DE7
            30E402C797389FCFB19304527FAC5EED86037B4745798E0AB41A35576EB4D6B4
            BB0FEFBD7BFFAEAABAAAA616A7CEB7F4B01DA52336D2567144C09C91119603A3
            AD50FC1C1467347A95F39868E3B11E0A1B776FA18FC3C097CAAA6A9D51623BD4
            E7DE50377EA6A89925AB5220AD982FAB942DAF9221AFFE5241F399A2CE1325DD
            07CAFA0F558CEEA9998032DDD430BBA6697D092B93C3795D9793BA2E470D3C4E
            9AFA1F3709D867E8B7C128609D63F4B5B337DEBEFD3E0DF8EBD7AF9BD61D8D73
            5E116B951461111B679F12619F1C0ACAE400CAB4D2DF698D97CBBAF96E1B9DE7
            6F729ABFC5D67D9B95FB0E73F71D461EBB743CF76A7A1F50F339ACE07744CAEF
            A8B8FFB1A97EA72753E9C5DB045DC219F3165C428B2EE359798B6EA3450FD1E2
            C728E42916A7B08728E2FEA2336935EFF8A7A068054FF3CA0725DE43D19928BA
            00CB0C5E5304D6F40AAF59C2611C9013B08E7C6C4D745A0518033FF1B07C149D
            4B4DD5A31291E3685219554E371F8565A2D01C7C10F0A564F0A842149D878F0F
            0283E357301E7C895A289554F303BE548A624199A8F8D5775F021FA3F2E6C552
            E1AFB84C7726BEC4C0C0C0C0F04B193F6952C7CE1C59F2162C0A237D6CA86B6A
            37E75A7FDC4481C99327937DEAEAB40DF9ACF9693EEE1E9EF471DEBD7F2FC259
            7E74E8B09174572B98D43CD3182B3065C08001641F3666ABA891118DD2B75F7F
            535353B20F0BD2D75AC851282E5CBCD4A64D1BD2D100204B274E9E243BFC0CBC
            BCBC94D4B81321F22226C9B10A0E58BD7A35E96B2DE44014D1B1715C89257819
            33B9E9847BF5A4FDECFC789F3F7F6EE6F4B94F9F3F7DFBF66DF7917DFD14260E
            5712CCCDCF2B2D2F858D0019C1C08FA2A262E3B133F7A99ADE53337A21AF922D
            235F280D4D31577676B69C5ABABC66AA82E673AC4C7A8F55E63C54350665BAAD
            617A43D3EA8A96F5652D7B9CFBC160DE0983F907341C8F6ACD3F62E4B3CBD86F
            9D59E072878827F79F7DFDFA7D21D3A6F547639D9727DAA62459274699C7C4D8
            2783322D7658B2C0714590E36A5FAC4C38F783EBFCCDCEEE5B6DDDB75BB86F37
            71DF69E0B147C7739FBAF741259FC3F2BE87A5FC8ECCF43B25E27F6E54C0853E
            81173BE2DC0F17D1C24B7862DEC25B68E103B4E8115AF4182D7E8042EFA1C8BB
            2B2FA67EFAC2A7AE71EBA87DF77158D45514958EC273716426892A5B14432F49
            82068603B7C1700A596B84C04CA015E1C812B620DA97C05E2AA9EC0EF928F225
            723E87821F61294A2EC53128EC33C5282A17C5C26D4AC0C0A0409CB02F5129F8
            EA5DA839AD715FA28363D897A8AEB82CB73D4C7C8981818181E157F234F5A590
            2847D63245150DD2C7899E9E9E92860E19C443EFBEFD13977CCF7C40A3AAAD4B
            BA5B85B78F0F7D1C53738B7E9C2B8B54B574E8AED66138678EC0543EB9DA6886
            8E1A1318184486F203C6C8CFE65E27534FD73FBBF7EEDD9B0CE5848C682DE428
            6C18CEB5E8FC6737D2CD89BA8EC1BD7BDFAB0FFF444222A2FA0F1E4AEE8693F1
            82C203060E24E3D8080FE75E73D552C881D8D0D2E7BF20EA8F3FFE5054D73E71
            E20419D70CD2B3732672D55F12107A999943BA5B05581040FED314F5B5A19ABF
            CB7F9CCCCC6CBBF1B38E281B3D52D74F9355CA93922D9A255328259F273D3B47
            5635534E939A95A7F35451EF998AC123D5390FD48CEFA81B530B99ACAF68D95E
            D2B63FA7EB745ADFF5B4FEBC33BA6EC7F53D0E9878EF30F55D6D127065F7D9E2
            C292FA5FC4E60D47236C9352AC1257D9A724DBC4C5DB2445DB2587D92F59E4B0
            8C0A31ADA22AD86E7273DBECE2BED9C17DABD5FCED66EE3BE7B8EFD1F3D8A7ED
            754095522659DF23D2BEA766F89E9BE2777154C0C5AE4117103450265C91E926
            5A708F0A318135DD4721B7DBC6DE3E7AF787728DF03229F8C8EF114FB0D88081
            8032E16CE06047942681D860B761290AB611CA58F0FC3A2A09043D1F0F47752A
            F080B85C38CF8E6A299D5C0F775878EBB7A4021441059A922B50642E1E8C7D89
            3A5A6209CE0F010DF6AD77A1E6342E5FC271247A26217481B051612E3C4F8F3A
            724CA6CB6E26BEC4C0C0C0C0F08B11E65CB5DFAB37470E68764C4D4D61C08409
            13B6EDDC6D6C6E65E9E01497BC74C5EA35B071C08001BC977AD6D6D6D4215B09
            394A5DDD88D11CE59BDA77E8505A5646FA5ACBCC99B8FAADA4A464F0828506A6
            73D5B5754CE75AB8B8BAC2C64993F897B265C7D89884CE4C4CCD4C2CAC25A4E5
            9555D4939353C68E1DFBFBEFBF93413CC0783F3FBF7DFBF6C1307A779AD1A347
            6FDFBE3D3939B971AF204761039EF1B66DDBAE5CB9121C669E4F80BB7FD0AA4D
            DB6650B1380B0B0B32E86703BFE8E1C371FAF87BF7EFDBB9CC73F5F1B77371CD
            C8CE1113131B33660C19C4038C0F0909D9BC79F3C99327E119C68F87AA8C44DF
            E022222262CD9A35B1B1B17BF7EE9D4A2DCA224761C3C6C606B62F59B22460E1
            42171F3F5BD7F9C6E6169BB76E7371E1A821D64CE0E4A97B264C9B368D7430FC
            F38057E093474F5C27489D54347CAEAA9F292D9F2F215D242953344BB6008798
            94B3E5A85C790A9AA90A3ACF950D1EAB823251B3F2D4E6DE50B7A494C9EEBCA6
            C3195DE7B386F38E6B399C3070396CE8B6CFC8F3A0E582B5660B2EEE3D575A52
            41DFD7F6CDC797CC5FB5D43A7EC9DCF02596D109B68931765899163B2C5BE4B0
            22C87195BFD35A1F1750A68D782193DB663BB7ADE65899761979EE35F0DAAFE1
            7350D5FB8882CF51399F53B37CCF88F99D13F03F3F22F07CD7A0F328E8225ECB
            8433E6DDA5424C0FD0C23B28E4A6E7F99C92AA9FB378A99EEC92EAF14B9EE258
            5064018A2CA294A3084FB7C3F9E5A8D010D61B501190257EBE84973C51C59760
            70C833E47AFA49564975EDFBA34F8A472D4BC56B9FC05BA25FE1F4E26062D876
            E05015D401612F1E1D6AB235E94B70FC583A0F44398ACE627C8981818181E197
            334940A05DFBF6E43A91A2F16235005CAF7CF8F0F1EDBB771F3E7E3C7FFE3CD9
            FACBE8DEA32739338AB19338D614FD209F3F7F810702ADFE3BFE16316FDEBC0F
            1F3ED04F05D9F4BFE0F317F228E0F722CB9924FD97028FFA9FF0D8FF09A7C1F0
            B701EF3FF7EEDCF39C28754A4EF7B9A2668E8C7CE12CA95712D2C592B285528A
            7932CA39B2EA99729A190A5A690ABA38F783B23ECEFDA06A7C4FDDEC8E86D50D
            4D9BAB9A3617B5ECCFEB3A9ED5733AA9EF78D4C0F1A091F34143B723463EFB0C
            8336DB445DDC77A1B6064BCBEE8D4712ED1397DBC4ADB38B4B310F4BB68D8FB3
            4D8AB14D0EB35F1662BF22D8715580E31A5FA7759E4E1BDC9C37BAB86E7674DD
            6AEDB6DD72FE6E138FBDC65EFB75BC0FAA7B1E56C4CA7452C6E7CC0CDFB322FE
            67C7F99FE91E7816059E43011750F00DCA97EEE39F0B6EA2C5D7175FCAAEAAFD
            C9B910BF7EFD363EF11EB623509A687024CA46709A3BCA70B087807B80E15460
            15A1D3E281A224C1306A3DD292721C80822D0985EDC31FEDBB9DF381AAA55B5A
            F566C7FDC291ABB2A8724C25280A2CAB0267154FACC233E5E8297F78C5146B2A
            5D335BE3BE046718538C33A1C75273F3E2725D763FA11F662B607C8981818181
            81818181E1DF06F8D29D9B77BCC7CF3A2FA7F752413D4F4AB6586256A984D42B
            49E96229B94269A55C19956C39F54C799D0C05DD54059D674AFA4F950D1FA91A
            3DA02A32DD50B7BAA66E7359D3EE928EFD593DFB6306F6470CED0F1A3B1E3674
            39A5E779D2C07FBB9EFF66C784648F14F5E926BA62264BECE353CC4396982E5A
            6B17B7C43A2EC12621CE3639DA6E4984DDF2C50E2B4199FC9DD6F8B02993BDDB
            369BF93BCDDD4199F619781DD4F23CA0E27564B6F7C9D9DEA7A57C4E8BF99D9E
            1070BA5FC0D9DF02CFA3E0CBB81653F06D3C252FF8160ABE86165F5971F9E5FB
            4F5FC843FD49C033B6E166FED0E57928AA102B137808684C6C21C90C8E27B681
            2F556165A2933A80B1E0BC79E02DAFB0352597A2142A3344F80B147035BBB80A
            0E481F36ADA86AD9F582491BA8097BB19528B202C5822F55E3697878C5517DE3
            91A2465AD3BE04A7578DBBB08C65BB30EB9718181818181818181818EA81CBF4
            AB97AEFA4DC0BE942EAF5680834B92653367958132CD92C3212669951C59B56C
            39CD0C79AD97F23AA98AFACF950C1FAB183D5435BD8B2BD85A5E57B7BEAE617B
            4DDBF69CAEED5143DB4346D8978E1ABA9ED3F538A7E37DD634749BE18264B3C5
            017A3E0E52568B343DD7D8442D33095E631BB5D42A76897542BC0D0E3145DA2D
            0BB55FB1D0818498BC5DD67BB86C7475DDE2E4B6CDCE6DA7D5FCDD66EEFB8C3C
            0FE97A1C54F73CA4E67542C5FB34352BEFD454BF53A37188E91C4E9417780D05
            DCC0CA14083FAFD81F4F7F905DF2852DE1C4CFE2414EB9C0CA9728320FA7028F
            A71617C5812C51855F63CB719923BAD2116EA025F4EC3B7A0D12DC066B2A46B1
            39BF853C587131830E2ED17CFAF2F5417EB5D0DA54149E8562AB51F207145985
            434C4BC076F2F111E02ED85DA8398DCB9778F33DC039D7FB527CB6DB1E26BEC4
            C0C0C0C0C0C0C0C0C0C0027CE9CAC52BE04B17E47533E4540A674A94CD9C5931
            53A262E6AC520999E2590A0552B373A555B365D5326435D2E5B4531574419970
            8849C5E4BEAAD91D358BDB6A96B7D5AD6F6ADB5ED2B13966687BC4D0FE8891E3
            7143D78B3A1E97B47DCEE805ECD30FDA681CBCD23224C93428C538709D65E85A
            8BC5AB2CC39659C52CB58E4FB64EA4123F2C09B75B1162BF6AA1C3EA60C7B501
            CEEBBC9D377AB86C7175DD6AEFB6D3DA6DA7F9FC3D26EEFBC097B4BCA01DD1F0
            3A3EDBEB849CCFC9E97E2727049CEC1770068798022E21BFAB28E8060AB88682
            2FA5DCC8AFACFD9ED0FC27F2AAEAADD8D2FB28320B2F618A63858FB02F8193D0
            BE44655088033FA17C09C40967B7ABA0E24BA03DD97FC63C753D959B5154458E
            C8A2F6DDC70D37B2A7ACCE44D16528F93D8AAAC6874A2E443159D897706E064E
            1D6AB235E94BF827F812FC04EBCB74DFCBAC5F626060606060606060606001BE
            74E1EC05BF091217E53533E56617CD9C5E212E5E3D7D7AC5CC99E51292AF2464
            8B66298132E549AB803251B91F345315B49E2BEB3D5599F348D51894E9AEEADC
            BB6A167734ACAEE8589F32B43D66E870CCC0E9A4BEDB791DF70BBADE47B53D0F
            E8FBEE375FB0C52C68FDDCE04DD6211B2D17ADB358BCD62274A565C432ABA8A5
            5671A04CD4ACBCA561F6CB173BAC58E4B82AC8798D9FF33A2F970DF35C3739BA
            6EB573DD66EBBAD3C26DD71C8FBD7A9EFBF53C0F697B1DA6723F1C93F43B2A1C
            706474E089DEC1E73B065E46FEE04BD7DBE2BC7967D75CCF7AF7B327E3D17CFE
            F25530EA028A48C36597C0978881806F9451BE04B2448B0D6C0151819FA528E5
            354AA9C2C3120B51646ABFA447FB9F95BEFDC027D37DCDBB8F5A5B9FE3624D8B
            F350DC6B2ADF77364ACCA39630C16D36176A4EFBEE4B704A15D41C3CEA84E95E
            1C5382AE721C65C2BE94E5C9D45F62606060606060606060A8077CE9FC99F3DE
            E3679C9355CF905328993EBD4A4CB4464CF4B5B8382853D9CC59C5127245924A
            85524AB9D2CAB9B2AAD9F254BA3C45CDE74A7A5494C9F8818AE94355B307EA16
            D7B52CCEEAD99CD67738A5E77C56D7EDACAEFB295DCF1346BE7BF5DC0F9AFAED
            36F2DD66E4B7C362E106B3A035A641EBADC2D65884ADB6085F6E19B3C42A2EC1
            2629D62E25CA7E4998C332AC4C0EABA88A4C6B3D9DD7BB396F7276D9E2E0BADD
            DA6D87A9C76E43CFBD869EFBF43D0F687B1D54F63928E377502CE0D0C4C06343
            82CFF60CBAD833E04ACFA02BFD02CE0F0B38B9F75ED6E7AF3FADF212174BCF3E
            1F96928A8B29E10545942FD17124224BE01EE024C57851131D174AAA41C9AFF1
            C2A1C87414F974C8AA67F773CAC9B178D87F375B686D3A0ACFC4611F101E90A5
            E4022A9944AB7C0917D2A57D89CE8347F9126D71D8DFA81BB4F5C565F8EC677C
            898181818181818181818105ED4B9EE3C44FC9A8A6C9CA97CE9C5E2D3AAD76DA
            D41A51D14A4A994A25A48A25E50A67C9154829E6C952CA84A34CEA2F15749EE3
            8979B882ED23559387AAA63735CC2FEAD89CD775B8A4ED725E67FE495D8F237A
            1E874CBC771BCDDBAB3F6FBF81C70113BFBD7303B79A07AF370B5E631ABCD622
            64AD45D80ACBC8259631C936090936C9A04C91F64B42ED70BA3C6A2DD36A1FA7
            B5EECE1BDC5C36530B9976CCF5D865E4B9DBC8738F91E77E7DCFFDEADEFBE5FC
            F64F0F383025E0F0A880E3FD02CE0C0EB83820F0C2E8E0732E9B6FBF28685048
            7E9CEAB71F14373CC569C4695FC2611C6A7A1B0901817B14629BC2D59640572A
            51620D4E4307DB439FA3F007BD136FBE79DF580A4ACF034FD1925C14958D5390
            2F05A5C9C3B57171AC89CD859AD3EA7D094FBD63F725103C382CF4D223616311
            8A4BF7DDF7909C41CB617C898181818181818181E1DF06351FEFBCFB38F11352
            2A69D2F26533C55F8B89D44E15AC99260CE254395DBC4242B25452BA78964C91
            945CA1AC1255914935535EEDA582E67345DD67CA864F548D1FAB183F5431BEA3
            6E7645CBFA9296FD354D974B5AF34FE87A1CD09FBFC778FE6E13B7FD866E478D
            DC0F1BFBEC31F1DB65BE608BF9C2B5C6811BB02F855021A6C8A5D671C93689F1
            B649D1762911B62921F6CB16E28A4C2B7D9D567B3BAF9FEFBAC9D56D8BC3FCED
            56EE3B4C3D76997AEC36F5DC63E0B547DB6BEF6CDFBD32FEFBC4020E4E08383A
            C2FFD4B080F323FCCF882D3877E979F1A7CFBF64321E0D1C5C75CD5D149F8713
            8B831A115F2AC151A6B812AA886D01AE698BF3E6819694635F4AA846510528E2
            4587D09BF3F73451FFFACCC36C81558F516C068A2FA0F28F1762B1496E852F81
            298114C1E9D5FB12B5840947BD28D383C3C6508BAFA8F852C001C69718181818
            18181818181858802F5DBB74D565E4B49352EAD9B3142A44456BA709BE992AF0
            669A60ADE8D4D7E2629533252A24A4CAE8F4E2324A7972B373E45432E555D314
            345E2AE8A42AE93F579AF354C9E8912AF892E90D0DABEB9A76D7341D2F69BA9C
            D1753BA6E776C878DE3E4397A3C6F38F197B1C32F2DA63ECBBDD2860ABD9C2AD
            168B379A2FDA60BE788D45F80ACB88E596B1C9D6F189D60971364951B649A176
            58991638AE08705A15E0BCDEDB65A387EB6617B7ADF66E5B6DB135EDB4F6D869
            E6B9D3C06B979ACF1E79DFBD33030E8B049E98E87F4A28F0EC44DFE353038E9E
            7D9CF7F9CBAF9A8C47A3BEFC0A4AC84209741C89E54B78621E7808952B0F879E
            A8A476389B42355EDA1499DB3531C374C7930F9FBE7C6D2A71DFBE3BD9C3D6A6
            A1846CBC7229A902BB4D32E53F1C460416C4D5D87B418AA853C26705AE4525A2
            88A7AB42D1830BF131638B7015269C643C3388F125060606060606060606867A
            C0971EDE7B683340E4BCAC5EBEA462B588C87B1181F7D3A009BE159D5A2B26F6
            5A5CA272E6AC7249E95752B245D28AF932B373E594C19732E435D2A80CE3CF15
            F49E28193E5431BEAF6A7A5BDDE286A6F5752DBBCBDA4EE7759CCFEABA9CD277
            3EA1EF7A5C7FDE1143CF83C63E7B8DFD769B04EE305DB075EE822D73176E325F
            BCDE3C7CB545C44A8B982596714956F171568931B64951F6B888ED2207AA88AD
            D37A5FE70D5E2E1BE78132B96C7476D9EC307FAB83FB766B8F1D265E3B75BDF6
            CCF63A20EB7B44D2EFD454BF93E281A7A7061C999374E6516EC957AAAED1AFC3
            7FCFEDEE4B5EA0C47C5CB5369A8AD8802FE1480E4B4E12A0556159C2DE5281C3
            38919953D6A4DFCCAE684EECABA2E65DD0F94C14FD14EF0EBA155F44E6D17DD7
            21101EB823CE869751D5374ADE70034102E3A2139D8332C1ED2A7C92B1F928A5
            08C515907ABB71B9C1CCFA25060606060606060606867AC0979E3F4D351F30F5
            B49C7E8E9452EDD4A91F44267F1099F871EAE40FD384DF8A4EAB159B512D3EB3
            62A6245EC824255B202D9F23AB902D3F3B535E2D5D5E1394294D41F7B992C143
            E5390F548CEEA999DDD6B0BAA1697345DBEE8AB60328D3795DE7B37ACE27F4DC
            8E1A781C32F2DE6FECB7D7D87FB771E00EB3053BE62EDC62BE68E3DCD0B55899
            A25758C62EB18A4BA42A32C5DA2545DAA5845221A640A7357ECE6BBD5DD67BB9
            6C7273DEE0E2B2C905CFCDDB6AEDBECDC26387A1E75E35AF03F2DE47A57D4FCC
            0A3835CDF7985CE8C93B19A5BF3AB804E495D7CEDE91866241690AB00BE12540
            D4CC379C5E9C5EC85441A5CBA36A1CE12DC528F285C8D2BB99AF5E934334C596
            EB693D97A7A2C85C9C8E3CB610255177D1625FA26709822351CA847DA91A67DE
            C383E198E07B39942C8153E5851D62E24B0C0C0C0C0C0C0C0C0C0C6CE4E5E6EB
            0E14DE2FAF93262357252AFC71EAC44FC2E33E094FFA2822F46E9A482DCE9537
            BD72FACCF2999225B3240BA5A4F2642865C2B3F2D4331434D315745215F51E2B
            1B3C5499F350D5F49EBAC56D0DEB6B5AA04CF617751CCFEB3A9ED5733AA9EF72
            5CDFE588E1FC83C65EFB8D7DF618FBEF3409D86116B875EE82CD7317AF370F5D
            6311B1D2327AA9554C92755C824D42BC5D62B45D52987DF2228725C14E2B029D
            57FB3AAFF376D9807DC975A3B3EB2627B72DF6F3B759B9EF34F2D8A3E5B94FC5
            EBB0ACEF71E9806333FD8E18C69DBDFEA2E85707978082F25AD5CD4F514C06F6
            252C1BC5B8E1C96F743E3A6A4A5EF42B145D8E33E3C516A3E8AC76292F8D36DC
            24FB378357956F822F82CFA4E359730945D45A29765FA21B9735511BB97C890C
            A346C6833251BE9450818F99988FA272F099E3F1F9B147185F62606060606060
            6060E0E41B1B64D37F89F2F20A9D313336CAA93F96952E1713F82832EEB3F098
            CFC2133E094FA694696AADA8D86B317150A6528919C5B366154AC9E4CBC8E7CA
            CCCEC6E9C5353214B55E2A6A3D53D205657AA46CFC40D5F48EBA259E95A76973
            59CBEEB28EFD055D074A999C8F19B81D31743F60E8B5CFD0678F91EF6E13FFED
            A681DB4C176C325BB46E6EE84AAC4C91A04C2956B14936712C654A59ECB87CA1
            D3AA40A735A04CF35CD6832FB9B8802F6D7298BFD566FE4E138F3D7A1EFBB470
            6EF1A3523E8734224EDC492F492FAEFC1B7E93D56F3FE86DB887E232506C1EF6
            0D9CEF1B7CA90425955281A062BCEE28B2084580B154A2C4577FC4BD50DFFCB8
            B0A2B6F92FB30F9F3EAFBB9AD92EE139B69AC462149947DD4BBD29D1ADA5BE04
            9A5481E2ABA89F8528A100FB522C285F218ACF4E3AC6F8120303030303030303
            031B70F19A969571FDEECD5B0FEE904DFF316A6BDF1C3F7864A596FE7DB95995
            E2933E0A8FFE2A38FA9BE098CF42A04CA04FC2EFA68ABC119DFA5A4CB462E674
            4A99248BA4A40AA4E572659572E5544099D271AE3C8DA74A5A4F4199548DEEA9
            99DCD1987B43D3F29A96F5156D9B4B3A76E7751DCE6165723DA23FEFB0810756
            2623EF3D463E3B4C7C4099B698056F98BB709D45C82ACBF06556114BAC2253AC
            62E26DE262EC1223ED9243ED972E7200655AE9E7BCC6DD65AD8BEB7A57B78D2E
            6E9B5CDCB639BAEDB072DF6DEC898BD8AA79ED97F6DEAB137EEC6E46097960BF
            1EF34DB751421AAE270BBE81A7B451BE940CBE548412F2717EBCC84214F90A45
            41CB96DA9E7939BDA44559FBBE7EFD965954B9F0521E4A484731B9D897706206
            DA82A864120DF912DDEA47E2C154C312554E2DACAA468915280ECE13CE3C1FB7
            981C14FD22E9E80372DF2D87F1250606060606060606867F27572F5D895656BB
            2337B372E6848F8223BF4D1E553779F43781B15F05277E169EF269AAE0FB69C2
            B56253ABC5B13295D1CA242D8BA34CB2B373645533E5D4D314345249115B5026
            6350A6DBEA66D735CCAF6B5A5DD1B2B9A8657B0E47999C4FEA51B91F0C3C0E1A
            7A1D30F2D96BE2B3D3C47FBB59D056B3851BCC17AFB508596319BE8252A664EB
            9804DBF8185B50A69430FBA58B1D97073BADF2725E3BDF75033437B78D5486F1
            6DB6F3775AB8EF36F0D8A3E9B147C57BAF7AF0BE273965E451FD7AACD75F45B1
            CF507C368ACFC7EE014292588292A051BE145788A20AF1CAA5887C149DA6BAF5
            6961E51BB267B379FBE1D3EA1BE0634F51581AA53D2DF7255C7C89E54BB04BBD
            2FE16A4E942FC517E2105964065A7C2FF9481389CE1B81F12506060606060606
            06867F270FEF3FF49796BF253BA35A7CFCC7C9C3BE4D1A5937119469CC378109
            DF04277F1611FA88733F4C0565AA9C29562131FDD5AC194552B30AA5E5F2A467
            E7CAA864CAA9A45115995215749F2919E0724CAA2677D5CC6EE1747996D7B5AC
            2E6BDB5CD0B63DABEB704ADFF584FEBCA3FAF30FE3F40F782DD36E13FF1D6641
            DBCD70AEBC0DE6B8822D15650A07654AB2898EB78D8FB64B0EB75BB2D861D942
            A795DECEABDD5DD6510D17657273DBE2E4B6DD66FE2E13F79DBA1E3BED228F5F
            7F969F5B52451ED5AFE77E56C9EC6D2F705671F0259CBF8E92137AF1124ECFCD
            9AA4179E36757BDE91C7054DE610E7E5EBB76FA71EE6A0B0BB28EC394E598E63
            442C6522BE444FBDABB726365FA25B62299E2288C7C38EC554DE732A711F5EBF
            041B695FCA4791E9C8E772CAC1DBE48E5B0EE34B0C0C0C0C0C0C0C0C0CFF4E5E
            BE48731597BA2A35A36ADAB88F1387D64D185E376104A54C63BF094DFE2A3CE5
            CB54C10FD3A8597933452B678A9749E2854CB882ADB4122853B68C4A869C5A9A
            BCC64B05AD541C629A438798EEE07479E6D735CCAF69595DD2B63DA7ED7856CF
            E524AD4C069E87E91093B12FCEFD6012BCD96CE186B98BD6E28A4C5899965B46
            E010934D7C8C6D72049E95B76491C30A1FA7955ECE6BBC9C57C34F0F978D6E2E
            9B9C5DB7DACEDF31D76387BEE776F345FBB28AAA3E7DF985656AB9A87EF3C172
            CF5394988E120BF082252C4BD4CA256C3294358190C4E4A2B874B3ED8FDEBCFF
            48766B21A555B5F34E64FE16F5125B0D58596B7CA904A776F85E57975AC2042D
            A98C3A66218ACB4391A9C8F558DCAE2BE45E5B0EE34B0C0C0C0C0C0C0C0C0CFF
            4E8A0A8B2C85669E1515AD1099F871C2D06F13409946D44D1A5337797C9DD064
            50A6CFC2533E4C157C336D6A8D9848F574F14A8919A592B38A67C9154A29E64A
            29E5C8A864CBA967CA69A62968BD54D47BA63CE7B18AF1035593FBAA6677D42C
            B02F695A5DD6B2BD4065183FA3E77A526FDE717D8F23065E070D7DF6635FF2DF
            6982A7E46D9EBB68BD79C81AF3B055E661CB2D229650E9F2E26C12A36DE810D3
            F240A795BECED0567B3BAEF17258E7E1B471BEDB36178F1D369E3B3CA20E9FBF
            939EF7EAEF0B2E015FBE7E73D9FD102565E0ACDCA0499179D84C9655E2F4E231
            657881106C8C489DB5E5C5E5D442B24FCBF9F2F5EBC9278528FC318ACFC3CE43
            87898835819541632913B626BAB1F9129DAF0FA7D72BA0F6A2729D136502E3A2
            4C2F2A13453E315B7F3BB3B09CDC6BCB617C898181818181818181E1DF497575
            B5DA68C1E353A7974F13FE3061E4D7F1548869D2E8BA49E3EA0426D60982324D
            F92432E5DD54C19A6922AFC5442BF12AA659AF66C916CE52C89FA58867E551B9
            F2D2E5355F2AEAA62A193E55317AA48A73E5DD5533BBAD6E715DDDF22A952EEF
            A2B6E3395D9753BAF34EE8791CD5F7386CE075C0D067AF891FAEC864BA009469
            230E3185AEB1085B6911BED42A2AD93A36DE2621C63639DA7649A8FDD2C54E2B
            FD9D96F9392CF7775A13E0BCC1C769A3BBF34667D78DD66E9B16A49C282EAF79
            FFF13379487F175E7BEEA2A4349CBF0E6C04C77028A549A07288839644E78B6F
            CDD97537E7C3A7D69FD8B76FDF725F559BECCB68179F85C341E04B4499A828D3
            775FA21A6F9429810A31E1732BA0F6A5225124BE548E620A717C29F2258A799A
            722695DC65AB607C898181818181818181E1DF095C914BFC356AB7D08CE269A2
            EF268DF946FBD2C4517513C7D44D1A5F3779629D90C067A1291F8405DE51891F
            5E8B8B554A48964A4A174BCA164A2A16486165CA9653CD94D74C57D479A164F0
            4CD9F0918AF1235593076A7821D36D75CBEB9A365735C1979CC097CEEABA8132
            D1891F0E1978EF37F2D96384434C546EF1851BCC43D659803285AFB08C5C6A1D
            9B6493186F9B1C679B12699F12E6B86C91E3D26087E50B9C562D705EEFEFB07E
            9EC33AF025DBF91BE785EF292E6F6E1DD89F88D78E1B28FE259E8F07D68127B6
            E552E9C55FA144909657282AD3F7587A65ED7B32BAB57CFCF465CFA3E2CED1CF
            506C0E7547542EBEC67C898A32C54203532A438965942FE5E3F554B0B13EBE94
            5C89A2E16805282A15C53D5D72E211B9BF56C1F8120303030303030303C3BF13
            F025370BC75553659F0B8BD6088EAF9B30B46EDC90BAF123EB268EAE9B388E8E
            327D159CF45168F207912994324DAB9E3EB35C6256A9A44CB1A442E12CAC4C39
            32CA39721A99F25A690A7ACF950C1E2BCF01657AA866720F9449DDE2A686CD75
            4DBBCBDA8E17749D4199CEE8BA9ED4773D6600CAE475C0C0679FA1DF6E131C62
            DA62B670B3D9A28DE68BD79A87AE328F586E1993629590649D186F9314639B14
            6E9B1CE9B42CC2796588FDF285F6AB031DD67A3AAD9F3F7F5360F8FEDDC7EFBC
            6DED02A11F61EFCDF431EBB2A9ACDC0528261FA7C54B2AC2372273507886C8EA
            B4738FF2C8D01F007E4157528B51C81D149D493234E0C548F553F2787D896AB1
            D0C0941AF6253C7FAF182514A2C8E7621B9E5D7D9E4FEEAF5530BEC4C0C0C0C0
            C0C0C0C0F0EF042EC76B6B6A2367A95D1216AD9E26F86DC290BA3103EBC60EA9
            9B30B26EFCE8BA096328651AFB4560C227A149EFA74E79334DF8B59858E57489
            8A9952A533658B25E40AA5E40BA49472A555409932E4B4B1322962657AAC6AF4
            50CDF89E9AE93D358BDB9AD6D7B46CAF683B5CD4A19489CAFD705C7FFE117DAF
            0386BE7B8C03769B046D370DDE621ABCD96CC106B3C56B7011DBF0A55899E292
            AC12E26C12A26C12631C53A21D9785DA2D0DB15FB9C875BDAFDB461797B5D129
            C72AAA5B9CAAFBA7905756637898CAC71D9D87950927CACB45713968F1E371AB
            32F6DDC9FFF2F52B19FA03C02FA8A8BC4671CBF3F631E9F88EB02C81328102F1
            8498B87D09D4085A299622F025B023D812472F5EAAC0EBACF054BD4214951A7E
            21ABD5192968185F626060606060606060F8D7525E5E613C51FCB0A86485E4F4
            6F1306D78DE95B377660DDF8A138CA347E44DDF851783993C0D8AF42E33E894C
            7E3F6D4AADE8B4D762E295E21215D3A54A25648AA5648BA4E471BA3C19555A99
            5ECAEB82323D57367CAA82D3E53D5033B983D38B5B5D0765D272A426E639B194
            C9E388A1F74123BFBDC6FE3B4D024199B69A51CA3477D11A8B901596114BADA2
            9658C525D8C425D82547DB24465B2746D82F8D705A15E2BCCEC7659D7FE0F64D
            BBAF9456D69047F2F79251F25A7B77368ACE251A9308EE9189229EA2F8D415D7
            F26ADFFDB490D7D7AFDF8EA796F64A7881EFEBBB2FD52F64AA57A672DCD8AD09
            6F81ED54BE87D85728B602C5559161E04B0965B8526DECCB8473691F5B524B97
            17C697181818181818181818FECD680848AC17932C949A5E376140DDC89E75A3
            FAD68D1B5C378E9A9B073F278EAC9B3CAA4E70EC57E109A04CEFA60AD78A8A56
            8BCDA81497AC982955364BBA78966CB194225626594A99E4B55215745315F59E
            29E93F569EF3004799CCEEA85BDED0B4BEA6697759CBFE928EC3795DA7B37A2E
            A70CDC8E19781C6529D31E93C05D66C1DBCD166C9EBB70BDF9E2D516E12B2DF1
            C4BC25D6314BED93622DE3626D12E31C5744D8AF0CB05DEEEDB87AF5DA736515
            359F3EFFDD991E6872ABDE1B6E7F81A272712686C45728B1084F990BBE357963
            6A7A7EEB73CDF1E55E66E95F514F7082F2586A3E1EED4B64215303BE44FF176F
            8761B00BE54BB12C5FC26B9C4A5064168A4FDB78F905B99BD6C2F81203030303
            03030303C3BF194521A9C513859F4F17A99B3CB86E448FBA91BDEBC6F6C751A6
            B183709B301CFB92C0E83A21AC4C1F4584DE4D9D5A2B2A562536A362BA4485A4
            54C92CE95752F245D24AF97821936A86BC469A82C64B45ADE74ABA4F95F41FAA
            8032E18A4C3734CCAF6B5A5DD1B2BDA4637F5EC7F19CAED3293D97E3FA6E470D
            DD0F1A7A1F30F6DE6BE2B7CB2C60BB59D096B9C1385D9E45E84ACBB01596B882
            ED52BBF804CBD844BBE44487158BAD96802F2DF2D9B269CBC5F2FF51700928AC
            7A6FB6838EF9D0F9F17251D4CB6171F79EE7967FFEF21366E2B153F1FA9DF0D2
            A76D704A09CA97E8C8125F5F223A547F9BF6A5221C5F8AA98F2F95E1897938F5
            792E8A79BEFB2AE34B0C0C0C0C0C0C0C0C0C0C0DA3395BCF7CA4E07991299F45
            86D78DEC51379C52A6317DEBC60CA81B33A86EFC90BAC9C3EA0487D5098DFA26
            3496CA9837F5BD88E8EB696295E2332B256651CA245B2CA55428333B5756251B
            879834D215355F28693F57D27BAC6CF040D5E8AEBAE92DF5B937D42DAF69DA5E
            D6B2BBA4E5704EC7E18C9ED3193DE713FA2E47F5DD0E1AB9EF35F1DE69E2B7C3
            24608B69D036D3851BE72E5E631EBAC23C7C8965F8329BD824EBF8049BC4389B
            9450EB94C52E6B766EB95058545EFBE61D790C7F3B25AFDF5BED788E62E8C54B
            B8EAEBE098DBB7324A3FFDD8DC36BE7CF8F879D7C392FECBB229C329C0CA0486
            060DCFB52BC1C1A278CA85E22ABFFB125126E80265A24ADCE2454D15946215E3
            6CE3D1709CBC6E318FCE3FC82677D35A185F626060606060606060F8976328AD
            B64548F89D9450DD989E75FD3AD40DE95637B447DDF841756386E1B9794283EA
            84A10DAC131A8E938C4F12FE2804BE245E253683CAFDF03D5D5E9EB4728EAC06
            A54C9A698A3A2F15F59E2A193C54317AA0667A476DEE2D35CB6BEA3657356C2F
            69DAE322B6BAF6E7F41C4FEB3B9E30703A68E8BAC7C47D87A9CF7653FFEDA6C1
            3B4C176D370DD96416B6DA2262A955C412ABA865F689B1E651097629D14ECB82
            9D966ED870AAA4AC9A9CFDFF828ADA0F0E3B9F625F4A28FA2D2E6B70FC9D87B9
            E55FBF7E23DD3F9BEBE9A5C3929FA3E86C14958FEF34B10025514926124A71B0
            28AE06C5D7A004AAF4131624CAA0482A3C70279025CA97A02BA1102515A29432
            149E81225E469ECB79FDE647939E33BEC4C0C0C0C0C0C0C0C0F02F4753463349
            5834435CE0EBF87E75237AD50DEC5237E84F9C2B6FE460BC8A69F2806FC27DEB
            84FAD7090EC57599260A7D1612AD1615AB1417AB16170765AA9C29532A215B2C
            A99827353B4F5A1594291317B1D54853D079AEA4F748C5F0812ACE957747CDF2
            86BAF575755BAC4CDA76E774ECCEE9D99ED5B73B61E070C4D069AF89DB0E33CF
            EDA67EBB8D83761B2FD86DB4789B49E81AF3F01596114B2CC393AD2397DAC4C5
            5AC686D927EDD972363DA3E07F185C026ADF7F9ABFEB118A4947B11903131E5C
            4D2F211DBF86E705952313EFA3883414958D93F28129258235412B41F195280E
            4C8956261024DA97CAA8FC78A04C656C156C5FE102BBD070A9A85C14FE6CE5F9
            F41F2FF5CBF8120303030303030303C3BF9C674F9F07A8685D9E36A556680CD6
            A4415DEA8674A91BDEBB6E487F1C629AD0BF6E52BFBAC9FDEB260FA99B34A66E
            F2E48F22C2AF45A7568B4E7B2D2EF67AFACCAA9912151252A592B238BDB8B452
            AE2C5EC89429AF9E26AF91AAA8F55C59FFB1CA9C07AA267755E7DE56B3BCA56E
            7D4DC3FABC8ECD595D9BD3FAB6270DEC8E193A1C3272DE6F3C6F8F89D71E13DF
            FDC681070C17EC3758BCCB3864B369C86AF3B065D611C996614B2D6396D92486
            DB256EDB70B2A2B2E6DBB75F15CC690E5FBE7EF3DFF71025BD18B6E4E1EDACD2
            9AB71F48C7AFA1ACFAEDB8C4DB28FC39F6A5F8221C26C2CA5480534DE0985235
            E54BAF8920258044D1EB9AE8F978B42F95504B9E0A51421ED5B251E493033732
            C81DFC008C2F313030303030303030FCCB01F7B09557DD232A5A21295E37AC3F
            9E8C37AC2BB6A6FEDDEA460EC46B99C6F7AD9BD8AF6E12F8D2E83A81899F44A6
            D48A0AD6880ABF1115AD1513AF119F593953B24C12E7CA2B9256CC93A195498D
            A54CBA4F950D1F2A1B3D5031BDAF6A7147D5EA9A86D5396D2BF0A593FA36270C
            E8F892F30123B77D469EFB0C7D0FE8FB1FD60F3A6CB0709FE1C2AD268BD6CD5D
            BCC43274896DC432ABC865D60987D69E78FC28E3EDDB1F9D45F683BCFFF8F9E0
            83BCA04B79679FE67DF9FAF557CB1BDCC3F0A84B28FC294E029E54822345749E
            8984623C252FBE12C58232D5FB126C614BA047CB129D2202E7D62B40290528EC
            110ABD75EA6E16B9831F80F1250606060606060606867F3FBA339512264FCF94
            927B377258DDB01E75A3BAD40D6A5FD7B763DDF03E7523FAE024E363FBD54D18
            5C37117C69C21791896F4505DE880ABE9F26FC466C6AED74B1D724C424533C4B
            AE505A1147996494B2E554D215D45215349E29693F563600657AA86202CA745D
            DDF282B6C5593DEB937A3627F46D4FE93B9C30703E6AE87AD870FE21039FC3FA
            BE87F5FD0F1904ED310ADE62BA70ADF9822573172CB78D586B1DB5C42CF2C8A6
            D36565552028E4BCFF4780C0BC2C28BF9553F6D3B3E135C4B6DBB9C3963C4571
            5928B9022582179562598A2FA4A6E4D1B9C2ABB02F2595525BA86C106047F5CA
            441B541C255AC9F968D1AD9013A9E5D56FC9D17F00C697181818181818181818
            FEE57CFEFC79C7969D9E0A5AD7C4A4DF0B4DC159C54775A81BD6A66E48279CFB
            012B53DFBA51FD70BA3C9C5E7C749DF0B88FD326BE9F36E9FD5481F7A2826FC5
            A7BE993EFDB5382BF783945C319E98279F23A39829AF9C21AFF6525EE3B992EE
            13251C657AA46A725BCDF4B2D6DCB33A166775ADA1FD5F7BF71D5E65952770FC
            A58362A30762BA090949B8E9C9A47748A72494008215D74167061547C732164C
            4FD0B10F0E63636DE3884891416011446A8040486FA4F75E2EC9D9F7DC447766
            F65DD759015DF3FD3CEF731F4AEEE5FEC9F739E7FCCEDE456BE578F145EB76C6
            DFBF3DFE814FE3377C12FFF0C74B1E7D3FF1776FAEFCDDE6D58FBF78DBE3CFAF
            79E2D5351B5FBF67D3B6AD9FEBAFC00CBAFF835EFDA5EEBEABF74D4AEBDB742F
            9E54D28A0CBDD46E48A31AB9C494A556539D92D22047E46536295983FBF12E2A
            6915F25566D2602FA9E1343828AF72447A61E2B6929CB2FACBB22C462F010000
            E0676EF0FFCDEB6256BC6BEBD9E2E9D5337B8AB019252C1461395E188F970799
            D45E521F4B4332D99A0B9D95DED5BAD76576AFB37DAFEBDC1E77D70E0F8F364F
            AF262F9F061FBF9AC18D79FE21E581E1A541F38A82A30A42637343E3CEC97179
            4B4E472C3B1E95782876C581B85507E36E579F43716B0FC7DD7B206EDD9E45F7
            ED8CFFD5A7090FFC75C9431F2EDFB075C5C35B563DF2C7358FBD7EF75359B73E
            F2C2EAA7B63DFF515EEE0F9D7FFDFF544F9FDE3EE34B25BDC8B0B8D4A96434CB
            5ECA1CECA55AD94BA9865EDA542F0F35657CD34B724DA9DE3073DCB0D024CF32
            558E48CE4D3D52D5F28327E30DA297000000302CAC0E5B9261E652E8E1D1EE34
            4BD88F16A68AB01829CCC60BCB49C27CBA309B265F2D67CAAB6C1D4C079C6ED1
            3BDBE89DEDF4AE8E3DEE2E9D1E6EED9E9E2D5E5E0DDE3EF53EBE758664AA0C08
            2B35ECCA2B0C89C90B893D6F1897772622E144D4D223B1898763577C1DBDFA48
            CC6DC763EE3E1E738F9A4C7BE51293DC95F7F1F2073E5CFEE0BFAFDCF0D6ADBF
            DDBCE677AFAE79FCE5BB9E7AE9DE94033B0E5EB999DD3F7D4F7E9E37EDB552C3
            E0BB4EB9FB4E4DA0CC4A25CBB0E92EA55E496D52B21A0DBD542D7B29DD30462F
            AD465EBB246F64527BA94EBE37B562C49327B71C2DEFBD4CCB74F41200000086
            85CCA44D0FBA877DE134B7C9C7A6D7618C3053E463324A985F27CCA7C85E329B
            2E93C96ABAB09B291CCD079CADFB9DE7E85D1C7BDC74DDEE2E7289C9CBABC9DB
            A7C9DBAFDED7BFDA2FD0B0C41456163CBF2838BA2054EDA5B8F3E10B72221664
            472D3E16B5EC58CCF2E3512B4F44DF961D75D789A8B55FC6ACFDDBC27B772DB9
            FF9365F77FA4BEAED8F0E18A0D5B576E7873E5A3AFDFFAD81FEE7A666BC6DB25
            C5E543DF75583A5454EFF066B9617DA943D6517AADBC4C497DD2AB95943A79C3
            5256FDD0FA92DA5183A3C3E582528B92A226539D92D9309458CF9E3A9A5F7DB9
            CE80D14B000000182EEE5F94F89A9555659873A7EE1A61A988996A2F8D14A6E3
            E589268B2972639EFA584E15B38D8483A9D0DD229CEDF4CE0EBDCE8EDDAEBA0E
            77B7364FCF566FEF661FBF061FBF3A9F802AFFA04AFFB0B240B597A20C4B4C71
            E7C2E2CE86C79C8E58703232E154D4F2ECA895D9916BB223EE381679E781D83B
            772D5ABB7DC92F3F5DB66E5BC2BA6DF1EB3F5CF8EB8F121F7937F1D13FAE7C6C
            EB339BCF9FCD1BFA96C3D5D7A50DBACDF9327BD2DA640265D4CAA524B9BE64E8
            A594062553EDA53AB94F4F8DA84D55F2AF32EAE5E8BC946625B5DE70B4A96A74
            7A51D09BE76A9BDA873EF407A397000000305CFCFEA1DF3DEBEE79D47F6EA7E7
            CDC262B498A608E351C26C82B0BC51584C12E686C772929C9537C744385A0A9D
            4DBFCE4EEFE4D0E3E2D4E5EAD2EEE1DEEAE9D5E2E5DD2877E5F955FB0554FA07
            1B4E31CD2F098E2E0C8ECD0D8BCD91BD147B2A727176E4B2ECC815D911B71E8B
            5C7328FAB67D8BEFDCBDE4EE6DF1776D4FB877CFB25F6D8F59F7D7E8FB77263E
            F6FEF2C75E5BF5E4C90327BABBAFEC1D473F7DE7AA5BDD5F3D633892D46A585F
            AA91A5A4D691DC8FF74D2F650DF65295F27CB5ACA9D41A25B951F65272BD7C63
            56D598A74E1CCCAFEBEEED1BFAD01F8C5E020000C070D1D2D2F2C0D2C437669B
            36F9CFD55B4C14C663C5B491865EBA4E2E3199ABCF0DC2E27A613DD57089ADA9
            E13A261BA173E8779ADBEBE2D2E5E6D6EAEED1E2EE2993C9C7A7D6CFAFDA3FB0
            2A504DA6F965C15125C13105A1D139F3634E47C69E8E5C981DB9343B72F9A9C8
            555FC5AC3A10B77ACFE2DB772CBF63C792BB762FFEB7BD8BD6ED5FB07EEFE20D
            BB963CFAEEB2C7DE79F8E592C2B2C16F389C9536B4FBBC724A492D57D21AE57A
            911C17AE2690E16E25D94BF5723529B3563E59837F5EAD24572B49F54A52A3EC
            A5D4CAD1E985CEAF9F2EAE6E1EFAC4CB815E020000C070313030F0C87DEB37EA
            5C727CDD9AAC6708B31BC5CCB1C2FC5A6139519E6232539F89C2E21A617D83B0
            9D26E6180B7B33395EDCD1AE5F67AF7799DBE3EADCE1E6DAEAEEDEE6E9D9ECED
            D5E82D93A9C63FA832205C4DA6D2E0C882D0C8F361916A32196E645A723A62F9
            A988955FC5ACD81FB76AD7C2559F2D5EF579C29DFBE2EEDA1379D78105EB772D
            DAF041FC23EFDC979E977DA1ABEB47BEA0F6A7A0BAB9D3FFE5E34A4AB1923278
            9392E146DA8C5AF9C87CAA1BEA25B94FAF66E849AF55926A958D754AB2FA94DD
            9874EA93F3B597717149452F01000060B8E8EBEB2B2FAF78E2F67BDEB6B5ABF7
            7117B6378B59D708733596260AD389C264BC3CCB643E5E585D27664F964B4CDF
            2693CEA6DFD9BE4F2693AEC34DD7E1E1D6E6E525C7E5C955A680AA80E08B0121
            6541E145A111B96111E7C3A3CE87C59E0F8F3F17BEF47444E29198C403712BF6
            C5DFFA45C2EA2F17DF7174E1DAC3B1F7EE5FF8C027F11B3EFCCDA6B3874FB7B5
            5EB6C336FFAFB576F604BF7454492E5492CB95D40A79236D669D925E2F9FD446
            F92A93C9D04B83C994A5BED629296A2FD528CF558D7A36DF36F3444E45E3D0C7
            5D26F4120000008697277EF3F06366B6B9C1817D1E0E7D6A2F995D274CAF95E1
            346B9CDCA1673656585E236C0C4B4CB6B384DDCD628EA570B0163ABB7E670735
            99BA5D759D725C9E1CFFD0E4ED55EFEB5BE31B58E51F5C191856123CAF202422
            2F342A2F34362F64715ED8D29CF0E5C7A2130FC525EE8B5DB63F7AD9A1A81547
            236F3F1273EFAED85F7D70D753A70F9EA8ABA91FFA5AC35EAFFE52D8CB6A2FE5
            29CF15CA5D79F2B25A432CC9ED798DF2559E681A9C1B6EB87029AD5A2E37A5D5
            CA644AAA9E995EF0DEE99ACEEEDEA18FBB4CE8250000000C237ABDFE7C4EEEC7
            992F6E9E3DBBD6CFA5DB7686B0B851985C2B8C2688E9E384D168613A5A588C17
            D68625A6D93384AD91B03315F696C2D17AC0C94EEFE2D0EBA6EB71D7757A38B7
            79B8B478B937FA78D5F9FA54F90554FA059705A8C934BF3024AA2438B6307871
            4170425EE8D233116A322D3F12B34C7DCD8E5C7926F28EAFE3D6ED58F2E09BBF
            4AE6D8D23F897CE5889292AB241528A9654A7AA51CF090A2C652B392A63E7FD7
            4B72C5A94649A992679CE4A326538D45FAB9C30575431F74F9D04B000000185E
            D464FAE88F6F3F68649A1F1650EF602127891B5F2B6369C628613C42988D90A3
            F32C2708EB9B84CD74616324661B1B92C94A4D26E13CE792ABA3A19AE6767AE8
            DA3C5C5B3C3DE5B83C5FFF1ADFC08B01C11541F34B83234A83624A831616052F
            CE0F4938377FD9A9C8E5A762571E8F4C3C16967822EACE030BEE7B2FE1C1E76E
            7FE4D2A5FEA1EF0483D8D7BE5252CECB2D796986FD78725CB8FA34C94B96642F
            A9A534D84B75727129F5A29252A1A456AAE164FC52E52B87ABDA3A2EFF8C417A
            09000000C38BDA4B478F1CFB38EDC57766CFBDE8E521EC2C84C944613EC1104B
            8A30373C96236532594D95BD647BB3A1972C06278C0F38CDE977B6D73B3BF6C9
            8D79864B99BC7C9A7CFC6BFD02ABE5AEBCF08BC1F32B02234B02A38B8263F3C3
            E2CF862764472C3B15B5E258F4EAAF22D7EC8FBE63C7B2F59B573F5A9C5FDC73
            592713FC0C2CFEC35EE5B96C25A34CD954234787A7D5C8D90F29B5F2B2DA8C66
            25AB49EED0931734A97F5EA6A4A98F1A4B354AD2C5D92FE41D2EA81FB84C77D4
            FE3D7A09000000C38E9A4C2F2467FEE67A9333FE21ADF676C27A9A301925AC47
            C84B6CD558B230F492C50461395958CD1036B36432C91B99CCE5AE3C471BE164
            372093696EAFAB73B7BB47BB87778B976F834F805C62926799C22A82E69587C4
            1487C55D088EC90E8ACA0E5F7C267AD5D1A8D5FBA26FFF7CD9FAF7EF792AE7EB
            EC8EF6CEFE7ED697FEC19217762BCF1C5732CAE5BDB4996A2FA9396458414A53
            7FDBAC3CDFA43CAF865383DC89977151492D529E2B5592AA95D40AFBF4A3DDBD
            FAA14FB9ACE8250000000C4747BE3AFAF693299BED9C2ABDBCDBAC660AAB89C2
            6EAC305584B19A4CE3E4AC3CE36BE4A54C965385F5747990C96EA67030110E96
            FD8E56033ADB4B2E725C5EAFAB4BA7BB7B9BC72F5ABCBC9B7CFC1A7CFCE53DB6
            BE81E581E1C5A1D105A131E782A37282A3F2E627E4842F3D1AB96A5FFCBA1DEB
            938FEE3CD8DDDD73497F69E8ABE01B09CFEF549E3CA2A4942A1935F254526A95
            E13AA68B4A469D92D5A86C6A342C3AD5CA45A7A45225BD42C9A8563696DE9C96
            F3D71357EA2418BD04000080E1A8AF4FFFD6E62DAB274E3BE4E9735137A7DF6E
            BAB0521B69A498395218DF20664C1233AE93D7D7AA8FD56461334DD8CE10F66A
            3299F53B9A0F38D9E89DEDFA9C1D0DEB4B6E6D1E9E2D5E5ECDDEDECDDEBE6DDE
            BEB57E016581E1F941F3CF0547E686C51485C715862E3A1BBAF8E0FC153B96FF
            FA8D5F27F574F75C899D633F03F119DB95470F2A4945B29492ABE5CA527A9992
            592147876735C858921D65B8A636BD4626D3C662B3D7CAB3F617F75DB1F8A497
            000000304C9D3E93B32E61E533B3AC0A43836BEC8C2E998D176613C48C7162DA
            4DC2C848CC9C2ACF35995E2B2CAE37CC7E982CEC6608879B071C4D079CACF5CE
            367D2EF6BDAE73BBE56C718F362FCF167990C9BBDDCBA7C1C7BF32705E5170D4
            8590E8BCB0D8C2F0B833411147C317FDC7B2B57FBEF3B747F67F3DF4CFE3BF89
            4FDBA63CBC4FCE134FA952922AE5CA525699B2E99B5E92D731D528A9D54A4AA5
            3CC5F45CB99254E0FBC6B9EAE6CEA1F75F01F41200000086AFB36772D257FFDB
            F6C0907C0FFB763587AC270BA36BC49449C2D84C98A8C93441DE60AB4694E544
            617DBD983D45D81BA9C9241CAD069CADFB9DED7A9D1D7A5C75DD1E6E1D1EEEED
            9EEEED5E9EED5EDE75EEDED57EF32A421715842C3C171C733E2CF6D4FCB8830B
            12B7DFF7DBFFF874CFD03F0C2DF37EFF9EF2D05E25A958EEB84BAE9423C53795
            CA5E9277D4D6CB9D7869D5F250535A855C804AAB367EA5E8950379436FBE32E8
            250000000C530303030D0D8DFB3FDFFBCB29E65F0505547B39F4DBDF2C4C6F14
            C65384A98998A5B6D3587983ADC9D8A164B2B941D84D372493A970B2ECD759F7
            39DBE95DE58D4CDD6E2EDDEEAE1D9E1E6DDEBED5EEDE553EE195410B8AFCE372
            0217E444C49F58B4F2C3D8657F7AE4697D9F9E19E2DFE1A51DC7CD9F3BA4A494
            18C68557299955865E329C5F4A6B5052D55EAA5232D47CAA5052CA6F7EADF2E9
            BF15775CEE0B6AFF09BD0400008061EDECE99CC797DCB9C95677C2CFB3C1C3B6
            5FDE603B4998DC246FB0351A2D668E12B3460993713299AC0C97D8DA4D15F6C6
            C2D144E82CFB9D6E311C6472E87599DBE3A66B73776BF4F6AAF6F6ABF69D57EE
            1359E01D9317BCEC78ECCACF6257A4C62CFFF04FEF124BDFAD7F6020E1AD334A
            7A89926938A124A78A572859954A7A83E1E2DA6F7A29B34C492D59FC4171516D
            6B7FFF953D09462F0100006058EBEAEA2E2D2E797AE18AAD7E81B901EEAD2E16
            03D637C940321E234BC968A430527B698C301D27F7E6595E2F93C976BAB033AC
            32E9ACE4EC07A7397A67873E17A7767797066FF76A5FDF5AFFB072DF885CDFB8
            9C885BF7C4DEF662F4CADD5B3F5663A9970B97BE534B674FEC1B27652FA9A5A4
            26D3A65A25A352FE22B95E496E50D2EBE566BC7435960A67FCE142D2AEDC9EBE
            2B3E63905E020000C0705755557D36FBCC1301F33EF5F528F19DD3657F93B01A
            25CCD44C1A2D668D96BD64364E988D95BF5693C9E6066175A3B09E2AEC8C8583
            85D0DD229CEC84CE41EFE4D8E5E6DCE6E371D1C3B5CAD7AF3C24EA4CC8A27D91
            896F2DBA7BCF3B7F696F6DEFEDBDB23BC77E06DABA7AE3361F57324A94AC6A25
            B346DEC2945E2537E3C95EAA5336D52B991795E4829B36E53FBDB7A8BEB5F32A
            8C19A49700000000D1D6D6BEE01781493AA7AF035D1BDC66099BD172B6B8E958
            61719D301E27668D91D7D7AA8FC958994C16136532CD9E222F65B2B71C9097D8
            CEB9E4E8D0E564DFEE3EB7C675EE453F9F82F0E883D1096F2E5875E0C3ED8DF5
            8DC4D2F7D1DEDDB7E00DB5978AE49A929A4999F586010FB5CA4B5D4A56939C03
            9159AA3C7B6EEDCE8A73171B2F5D95DB7EE925000000406A6E6E79685EDC9FDD
            1C2B439C2E394CEE37192533C97CA230B946CC182377E8998C91C799ACAE9197
            DB5A5FF74D2F990987A15EEA75B4EFD53974F9FEA2C8DFFB70D8BC77172FDDF7
            D1275517ABFAD886F7FD74F6F42DDC7242C92C5132AA0CBBEFEA94D41AF92457
            2A2F36C83FDF983D21FDDCEB7BF3AEDAFD55F41200000020B5B4B41E3A703025
            76E17647EB660F9B018799F2C225AB49C2EC5A31CB3025CF7CBC3CD1643C5258
            8C93B31F6C2789393384BDC98083D52547BB3E9D639F9353AF8B6B9DB7F7F9C8
            888FC2A3F6BCBDB5B8A8A4AF8F58FABEE4FAD296934A46A96159A95E49A99557
            2DA554282F342819E54A56DEC894139BF61536B7770DBDE1CAA3970000008021
            05F985D9878FBE999098EDEB53E76ADF3DE76639DA417DCC27CA5979A66385D9
            6861A408E311C262ACB05193698A9863AC9F63D1ED60DBED3CB7DDCDBDD6DD3B
            2F28FCB388D8B5E6730EEFFFF2D2A52B3E90E0E7449E5F527B29AD440E134FAD
            57926B94D40A25BD5CCE7848BEA06CFCFAF10325D58DED57E1D8D2B7E8250000
            0060885EAFCFCBCD3BBC63CFFBF1AB4A43C39A9D6DBA6CA689D9EA3349F6D294
            11C26494301929668D10A62385F50461277BA9D7DEA2CBD1A6DDC5A9DADBFB7C
            E8FC5DA131771BCDFEE2AF3BDBDB3B863E17DF4F73674F8CDA4BA9C586EB68EB
            94B41A39E021A548C6D2D3271FDB5F76E162C3D539B6F42D7A09000000F82F7D
            7D7DF917F2BFFCCBCEBD2B6EEF0EF1EA7134E9B098246CA7C9B1783347CA9525
            B9BEA408B391C24AEDA5C9C2DEB8D7C1B25B67DBECE2941F18F89788A844A35B
            F67DB2BBBD8D58FA97D5B77645FDF9B40C24B597326A0DF7D596299945CA7317
            94A43307CF57EAAFFA0556F412000000F00FF47A7D7141D18688855F5859F604
            7974EACCFBAC6F92C3F18C0CDBF0662AC26484301D252CC70ADB1B061C67763B
            5B37BBCEADF4F6DD1716F1D9EB6FECF96C0FD3F0FE6F6A9A3B22B7642B49F94A
            CA4525BD5A4E7D507B29A35079E2C4CB9F5F6869EF1EFAB9AB885E02000000FE
            D9C0C0C0DB7FDCF26A44FC5E9DAE29D8A3C96ED2258BD1C26294301B2F37E699
            0C8E141F33603BBE4B37ADDECDA63C30E048ECF2DD9B5EABADAE1BFA08FCEB2A
            1ADAC2B79C56365E90BD9456A764D62AA925CAEF4FA6ECCC6D6EEBBA9AC796BE
            452F010000001A3ADA3BBEDAB57F73C2CAC3DE4E0D01B64D366384ED3831739C
            30BE51984C1633AFEDB718D7E130B1DED3A42CF4173BBDFC1ED705D555D6EAFB
            F443EFC7BFAEA2B13DEC4F67958DB94A72B9F24CE9E894B2251F953DFBF1E99E
            3EFD553EB6F42D7A09000000D0A0D7EB9B9B9A9FB86FFD33E666C703DD2B3D2D
            3AEC2609D3EB84F95461365598DCD06133B9CACBE27CB8DB075E6EBFB69EFBFE
            2B6FF672CFD20F93B23BD7F8F95CE5993CE5D9A2F1C9F9BFFCB438B7B2B94FFF
            E394D2207A09000000F81FBDB7F583DBFC439EB5B0CA0EF62E77B6168EE6C26C
            8A30B949CC9ED5E6A33B1DE2F5AAAB6EED1CDD7BAFFF59FDE1FE1F690DE467C3
            FF85AFE570BCA70BAECF2C5CB7BDB0B8B675E82F7E3CF412000000F05D3EDFB1
            7B8D4750A6A5DDE900FF160F97761B93768B591DEEBA9C00BFB782C39E5ABCEA
            9D57DF1AFA51FC30A16A2FA514DC9855F8E08EC29AE68E1FE5C0D23FA1970000
            0080EFA2FEAF7DDFE75FFCC62BE2657BCFA3DE7E051E1EE5BEBEC73DBD5F71F7
            FD28E3A5B696B6A19FC30FD3D3A75FF9D629EBD7F31EFA2CAFF9C71885A7895E
            02000000FE172D2DAD278F9D5CA5F37B67E9ED9F84447E121AF5E45C8F6DAF6D
            69AC6FECED6174F8E5D1D8D6F5694EE5EEFCFA968E9F4A2CA9E825000000E07F
            D7DED1D9DED65E7DB12AE99EF52BBDE6FD6DDBEE9E9E5E0E2C5D46CD1DDD0DAD
            9D3F812D78FF805E02000000BEAFCECEAE9696B69696D6DE3E46E10D0BF41200
            00000068A39700000000401BBD0400000000DAE82500000000D0462F01000000
            80367A0900000000B4D14B00000000A08D5E02000000006DF4120000000068A3
            9700000000401BBD0400000000DAE82500000000D0462F0100000080367A0900
            000000B4D14B00000000A08D5E02000000006DF4120000000068A39700000000
            401BBD0400000000DAE82500000000D0462F0100000080367A0900000000B4D1
            4B00000000A08D5E02000000006DF4120000000068A39700000000401BBD0400
            000000DAE82500000000D0462F0100000080367A0900000000B4D14B00000000
            A08D5E02000000006DF4120000000068A39700000000401BBD0400000000DAE8
            2500000000D0462F0100000080367A0900000000B4D14B00000000A08D5E0200
            0000006DF4120000000068A39700000000401BBD0400000000DAE82500000000
            D0462F0100000080367A0900000000B4D14B00000000A08D5E02000000006DF4
            120000000068A39700000000401BBD0400000000DAE82500000000D0462F0100
            000080367A0900000000B4D14B00000000A08D5E02000000006DF41200000000
            68A39700000000401BBD0400000000DAE82500000000D0462F0100000080367A
            0900000000B4D14B00000000A08D5E02000000006DF4120000000068A3970000
            0000401BBD0400000000DAE82500000000D0462F0100000080367A0900000000
            B4D14B00000000A08D5E02000000006DF4120000000068A39700000000401BBD
            0400000000DAE82500000000D0462F0100000080367A0900000000B4D14B0000
            0000A08D5E02000000006DF4120000000068A39700000000401BBD0400000000
            DAE82500000000D0462F0100000080367A0900000000B4D14B00000000A08D5E
            02000000006DF4120000000068A39700000000401BBD0400000000DAE8250000
            0000D0462F0100000080367A0900000000B4D14B00000000A08D5E0200000000
            6DF4120000000068A39700000000401BBD0400000000DAE82500000000D0462F
            0100000080367A0900000000B4D14B00000000A08D5E02000000006DF4120000
            000068A39700000000401BBD0400000000DAE82500000000D0462F0100000080
            367A0900000000B4D14B00000000A08D5E02000000002D42FC27C536803C1E05
            580C0000000049454E44AE426082}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object frxDBDatasetIMP_OSCLI_RSOCIAL_NOME: TfrxMemoView
          Left = 87.000000000000000000
          Top = 62.102350000000000000
          Width = 429.850650000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              '[frxDBDatasetIMP_OS."OSB_CLIENTE"] - [frxDBDatasetIMP_OS."CLI_RS' +
              'OCIAL_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo6: TfrxMemoView
          Left = 87.000000000000000000
          Top = 79.102350000000000000
          Width = 428.850650000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            
              '[frxDBDatasetIMP_OS."CLI_ENDERECO"] [frxDBDatasetIMP_OS."CLI_NUM' +
              'ERO"]')
          Formats = <
            item
            end
            item
            end>
        end
        object Memo7: TfrxMemoView
          Left = 87.000000000000000000
          Top = 97.102350000000000000
          Width = 411.732530000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CLI_BAIRRO"]')
        end
        object Line2: TfrxLineView
          Align = baWidth
          Top = 136.102350000000000000
          Width = 755.905999999999900000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo11: TfrxMemoView
          Top = 62.102350000000000000
          Width = 85.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CLIENTE ....:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Top = 79.102350000000000000
          Width = 85.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ENDERE'#199'O:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Top = 97.102350000000000000
          Width = 83.149628270000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'BAIRRO .....:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 87.000000000000000000
          Top = 116.102350000000000000
          Width = 175.992270000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."CID_NOME"]')
        end
        object Memo15: TfrxMemoView
          Top = 116.102350000000000000
          Width = 86.929136300000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CIDADE ......:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 609.000000000000000000
          Top = 139.102350000000000000
          Width = 142.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'S'#201'RIE: [frxDBDatasetIMP_OS."OSB_NR_SERIE"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Top = 139.102350000000000000
          Width = 71.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'MODELO :')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 71.000000000000000000
          Top = 139.102350000000000000
          Width = 247.110390000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."PGRU_DESCRICAO"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 326.000000000000000000
          Top = 139.102350000000000000
          Width = 60.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'MARCA:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 385.000000000000000000
          Top = 139.102350000000000000
          Width = 160.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."PMAR_DESCRICAO"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Top = 158.102350000000000000
          Width = 73.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'DEFEITO :')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 71.000000000000000000
          Top = 158.102350000000000000
          Width = 366.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_DESFEITOS"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 420.000000000000000000
          Top = 158.102350000000000000
          Width = 98.645669291338600000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'ACESS'#211'RIOS:')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 518.000000000000000000
          Top = 158.102350000000000000
          Width = 244.535433070000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMP_OS."OSB_ACESSORIOS"]')
          ParentFont = False
        end
        object frxDBDatasetIMP_OSOSB_DESCRICAO_SERVICOS: TfrxMemoView
          Left = 71.000000000000000000
          Top = 179.102350000000000000
          Width = 638.740570000000000000
          Height = 20.787401570000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'SERVI'#199'OS: [frxDBDatasetIMP_OS."OSB_DESCRICAO_SERVICOS"]')
          ParentFont = False
          WordBreak = True
        end
        object Memo54: TfrxMemoView
          Left = 510.708720000000000000
          Top = 205.078850000000000000
          Width = 97.858380000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'UNIT'#193'RIO')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 604.708720000000000000
          Top = 205.078850000000000000
          Width = 89.952782760000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 696.567410000000000000
          Top = 205.078850000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'TOTAL')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Top = 205.078850000000000000
          Width = 521.165740000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS_PECAS
          DataSetName = 'frxDBDatasetIMP_OS_PECAS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'DESCRI'#199#195'O DA MERCADORIA')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 297.921460000000000000
          Top = 116.102350000000000000
          Width = 198.669450000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstIMP_OS
          DataSetName = 'frxDBDatasetIMP_OS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'TELEFONE: [frxDBDatasetIMP_OS."CLI_TELEFONE"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Top = 179.102350000000000000
          Width = 73.322834645669300000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'OBS ........:')
          ParentFont = False
        end
      end
    end
  end
  object frxBijuteria: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44676.378966180560000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '//  if Frac(<Line> / 2) = 0.5 then'
      '//   mmoLinha.Color := $00EBEBEB'
      '//  else'
      '//   mmoLinha.Color := clWhite;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 651
    Top = 346
    Datasets = <
      item
        DataSet = frxdbdtstIMP_OS
        DataSetName = 'frxDBDatasetIMP_OS'
      end
      item
        DataSet = frxdbdtstIMP_OS_PECAS
        DataSetName = 'frxDBDatasetIMP_OS_PECAS'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vEndEmpresa'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelOSBalancaHelp: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 94.495980000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo1: TfrxMemoView
          Top = 24.102350000000000000
          Width = 145.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '00177 00118 000295')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Align = baWidth
          Top = 59.102350000000000000
          Width = 755.905999999999900000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo2: TfrxMemoView
          Left = 28.779530000000000000
          Top = 41.574830000000000000
          Width = 77.456710000000100000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CR4450ROD')
          ParentFont = False
        end
      end
    end
  end
end
