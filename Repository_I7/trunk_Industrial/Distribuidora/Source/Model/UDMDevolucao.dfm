object DMDevolucao: TDMDevolucao
  OldCreateOrder = False
  Height = 524
  Width = 1197
  object fdtrnsDevolucao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 32
  end
  object fdqryLISTA_DEVOLUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_devolucao.dev_id,'
      '    tb_devolucao.dev_status,'
      '    tb_devolucao.dev_dt_emissao,'
      '    tb_devolucao.dev_vendedor,'
      '    tb_devolucao.dev_total_devolucao,'
      '    tb_devolucao.dev_usuario,'
      '    tb_devolucao.dev_cliente, '
      '    tb_devolucao.dev_motivo, '
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_devolucao.dev_pedido,'
      '    tb_devolucao.dev_saldo_flex,'
      '    tb_devolucao.dev_orcamento,'
      '    case tb_devolucao.dev_origem when '#39'O'#39' then '#39'ORCAMENTO'#39
      '                                 when '#39'P'#39' then '#39'PEDIDO'#39
      '    end as dev_origem,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_usuario.usu_nome,'
      '    tb_devolucao_motivo.devm_descricao'
      'from tb_devolucao'
      
        '   left outer join tb_cliente on (tb_devolucao.dev_empresa = tb_' +
        'cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_vendedor on (tb_devolucao.dev_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_devolucao.dev_vendedor = tb_vende' +
        'dor.vdr_id)'
      
        '   left outer join tb_usuario on (tb_devolucao.dev_empresa = tb_' +
        'usuario.usu_id) and (tb_devolucao.dev_usuario = tb_usuario.usu_n' +
        'ome)'
      
        '   left outer join tb_devolucao_motivo on (tb_devolucao.dev_empr' +
        'esa = tb_devolucao_motivo.devm_empresa) and (tb_devolucao.dev_mo' +
        'tivo = tb_devolucao_motivo.devm_id)'
      'where '
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   and '
      '      (tb_devolucao.dev_dt_emissao = :dev_dt_emissao)'
      '   )'
      'order by tb_devolucao.dev_id desc')
    Left = 88
    Top = 96
    ParamData = <
      item
        Name = 'DEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEV_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_DEVOLUCAODEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DEV_STATUS'
      Origin = 'DEV_STATUS'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAODEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEV_ID'
      Origin = 'DEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEVOLUCAODEV_PEDIDO: TIntegerField
      DisplayLabel = 'C'#243'd. Pedido'
      FieldName = 'DEV_PEDIDO'
      Origin = 'DEV_PEDIDO'
    end
    object fdqryLISTA_DEVOLUCAODEV_ORCAMENTO: TIntegerField
      DisplayLabel = 'C'#243'd. Or'#231'amento'
      FieldName = 'DEV_ORCAMENTO'
      Origin = 'DEV_ORCAMENTO'
    end
    object fdqryLISTA_DEVOLUCAODEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'DEV_DT_EMISSAO'
      Origin = 'DEV_DT_EMISSAO'
    end
    object fdqryLISTA_DEVOLUCAODEV_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'DEV_CLIENTE'
      Origin = 'DEV_CLIENTE'
    end
    object fdqryLISTA_DEVOLUCAOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Fantasia Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DEVOLUCAODEV_TOTAL_DEVOLUCAO: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DEVOLUCAODEV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'DEV_ORIGEM'
      Origin = 'DEV_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAODEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'DEV_VENDEDOR'
      Origin = 'DEV_VENDEDOR'
    end
    object fdqryLISTA_DEVOLUCAODEV_USUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'DEV_USUARIO'
      Origin = 'DEV_USUARIO'
      Size = 10
    end
    object fdqryLISTA_DEVOLUCAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_DEVOLUCAODEV_MOTIVO: TIntegerField
      DisplayLabel = 'Motivo'
      FieldName = 'DEV_MOTIVO'
      Origin = 'DEV_MOTIVO'
    end
    object fdqryLISTA_DEVOLUCAODEVM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Motivo'
      FieldName = 'DEVM_DESCRICAO'
      Origin = 'DEVM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DEVOLUCAODEV_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'DEV_SALDO_FLEX'
      Origin = 'DEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_DEVOLUCAO: TFDQuery
    OnCalcFields = fdqryTB_DEVOLUCAOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_devolucao.dev_empresa,'
      '    tb_devolucao.dev_id,'
      '    tb_devolucao.dev_carga,'
      '    tb_devolucao.dev_status,'
      '    tb_devolucao.dev_dt_emissao,'
      '    tb_devolucao.dev_cliente,'
      '    tb_devolucao.dev_vendedor,'
      '    tb_devolucao.dev_total_devolucao,'
      '    tb_devolucao.dev_usuario,'
      '    tb_devolucao.dev_observacao,'
      '    tb_devolucao.dev_valor_comissao,'
      '    tb_devolucao.dev_saldo_flex,'
      '    tb_devolucao.dev_gerar_credito, '
      '    tb_devolucao.dev_pedido,'
      '    tb_devolucao.dev_orcamento,'
      '    tb_devolucao.dev_motivo,'
      '    tb_devolucao.dev_origem,'
      '    tb_devolucao.dev_plano_contas,'
      '    tb_devolucao.dev_conta_credito,'
      '    tb_devolucao.dev_conta_custo,'
      '    tb_devolucao.dev_avulsa'
      'from tb_devolucao'
      'where '
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   and '
      '      (tb_devolucao.dev_id = :dev_id)'
      '   )')
    Left = 264
    Top = 96
    ParamData = <
      item
        Name = 'DEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DEVOLUCAODEV_EMPRESA: TIntegerField
      FieldName = 'DEV_EMPRESA'
      Origin = 'DEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEVOLUCAODEV_ID: TIntegerField
      FieldName = 'DEV_ID'
      Origin = 'DEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEVOLUCAODEV_DT_EMISSAO: TDateField
      FieldName = 'DEV_DT_EMISSAO'
      Origin = 'DEV_DT_EMISSAO'
    end
    object fdqryTB_DEVOLUCAODEV_CLIENTE: TIntegerField
      FieldName = 'DEV_CLIENTE'
      Origin = 'DEV_CLIENTE'
    end
    object fdqryTB_DEVOLUCAODEV_VENDEDOR: TIntegerField
      FieldName = 'DEV_VENDEDOR'
      Origin = 'DEV_VENDEDOR'
    end
    object fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO: TBCDField
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEVOLUCAODEV_USUARIO: TStringField
      FieldName = 'DEV_USUARIO'
      Origin = 'DEV_USUARIO'
      Size = 10
    end
    object fdqryTB_DEVOLUCAODEV_OBSERVACAO: TBlobField
      FieldName = 'DEV_OBSERVACAO'
      Origin = 'DEV_OBSERVACAO'
    end
    object fdqryTB_DEVOLUCAODEV_PEDIDO: TIntegerField
      FieldName = 'DEV_PEDIDO'
      Origin = 'DEV_PEDIDO'
    end
    object fdqryTB_DEVOLUCAOFC_TOTAL_DEVOLUCAO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_DEVOLUCAODEV_GERAR_CREDITO: TStringField
      FieldName = 'DEV_GERAR_CREDITO'
      Origin = 'DEV_GERAR_CREDITO'
      Size = 1
    end
    object fdqryTB_DEVOLUCAODEV_STATUS: TStringField
      FieldName = 'DEV_STATUS'
      Origin = 'DEV_STATUS'
      Size = 1
    end
    object fdqryTB_DEVOLUCAODEV_ORCAMENTO: TIntegerField
      FieldName = 'DEV_ORCAMENTO'
      Origin = 'DEV_ORCAMENTO'
    end
    object fdqryTB_DEVOLUCAODEV_ORIGEM: TStringField
      FieldName = 'DEV_ORIGEM'
      Origin = 'DEV_ORIGEM'
      Size = 1
    end
    object fdqryTB_DEVOLUCAOFC_TOTAL_COMISSAO: TCurrencyField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_DEVOLUCAODEV_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'DEV_VALOR_COMISSAO'
      Origin = 'DEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEVOLUCAODEV_MOTIVO: TIntegerField
      DisplayLabel = 'Motivo'
      FieldName = 'DEV_MOTIVO'
      Origin = 'DEV_MOTIVO'
    end
    object fdqryTB_DEVOLUCAODEV_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'DEV_PLANO_CONTAS'
      Origin = 'DEV_PLANO_CONTAS'
    end
    object fdqryTB_DEVOLUCAODEV_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'DEV_CONTA_CREDITO'
      Origin = 'DEV_CONTA_CREDITO'
    end
    object fdqryTB_DEVOLUCAODEV_CONTA_CUSTO: TIntegerField
      DisplayLabel = 'Conta Custo'
      FieldName = 'DEV_CONTA_CUSTO'
      Origin = 'DEV_CONTA_CUSTO'
    end
    object fdqryTB_DEVOLUCAODEV_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'DEV_CARGA'
      Origin = 'DEV_CARGA'
    end
    object fdqryTB_DEVOLUCAODEV_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'DEV_SALDO_FLEX'
      Origin = 'DEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEVOLUCAOFC_SALDO_FLEX: TCurrencyField
      DisplayLabel = 'Saldo Flex'
      FieldKind = fkInternalCalc
      FieldName = 'FC_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_DEVOLUCAODEV_AVULSA: TStringField
      FieldName = 'DEV_AVULSA'
      Origin = 'DEV_AVULSA'
      Size = 1
    end
  end
  object dsLISTA_DEVOLUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEVOLUCAO
    Left = 88
    Top = 144
  end
  object dsTB_DEVOLUCAO: TDataSource
    DataSet = fdqryTB_DEVOLUCAO
    Left = 263
    Top = 144
  end
  object fdqryLISTA_DEVOLUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_devolucao_item.devi_empresa,'
      '    tb_devolucao_item.devi_devolucao,'
      '    tb_devolucao_item.devi_sequencia,'
      '    tb_devolucao_item.devi_produto,'
      '    tb_devolucao_item.devi_quantidade,'
      '    tb_devolucao_item.devi_qtde_estoque,'
      '    tb_devolucao_item.devi_qtde_conversao,'
      '    tb_devolucao_item.devi_fator_conversao,'
      '    tb_devolucao_item.devi_un_venda,'
      '    tb_devolucao_item.devi_valor_unitario,'
      '    tb_devolucao_item.devi_valor_total,'
      '    tb_devolucao_item.devi_unitario_flex,'
      '    tb_devolucao_item.devi_saldo_flex,'
      '    tb_devolucao_item.devi_comissao,'
      '    tb_devolucao_item.devi_valor_comissao,'
      '    tb_devolucao_item.devi_tipo_produto,'
      '    tb_devolucao_item.devi_sequencial_origem,'
      '    tb_devolucao_item.devi_grade,'
      '    tb_devolucao_item.devi_selecionado,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras  '
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :devi_empres' +
        'a)                     '
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)               '
      
        '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')    ' +
        '                    '
      '    ) as prd_cod_barras'
      'from tb_devolucao_item'
      
        '   left outer join tb_produto on (tb_devolucao_item.devi_empresa' +
        ' = tb_produto.prd_empresa) and (tb_devolucao_item.devi_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_devolucao_item.devi_empresa =' +
        ' tb_grade.gra_empresa) and (tb_devolucao_item.devi_grade = tb_gr' +
        'ade.gra_id)'
      'where '
      '   ('
      '      (tb_devolucao_item.devi_empresa = :devi_empresa)'
      '   and '
      '      (tb_devolucao_item.devi_devolucao = :devi_devolucao)'
      '   )'
      'order by tb_devolucao_item.devi_sequencia desc')
    Left = 88
    Top = 193
    ParamData = <
      item
        Name = 'DEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEVI_DEVOLUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_DEVOLUCAO_ITEMPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_DEVOLUCAO_ITEMGRA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'DEVI_EMPRESA'
      Origin = 'DEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_DEVOLUCAO: TIntegerField
      DisplayLabel = 'C'#243'd. Devolu'#231#227'o'
      FieldName = 'DEVI_DEVOLUCAO'
      Origin = 'DEVI_DEVOLUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'DEVI_SEQUENCIA'
      Origin = 'DEVI_SEQUENCIA'
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'DEVI_PRODUTO'
      Origin = 'DEVI_PRODUTO'
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'DEVI_QUANTIDADE'
      Origin = 'DEVI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'DEVI_VALOR_UNITARIO'
      Origin = 'DEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'DEVI_VALOR_TOTAL'
      Origin = 'DEVI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO: TStringField
      FieldName = 'DEVI_TIPO_PRODUTO'
      Origin = 'DEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_GRADE: TIntegerField
      DisplayLabel = 'C'#243'd. Grade'
      FieldName = 'DEVI_GRADE'
      Origin = 'DEVI_GRADE'
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'DEVI_SELECIONADO'
      Origin = 'DEVI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_UN_VENDA: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'DEVI_UN_VENDA'
      Origin = 'DEVI_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_SEQUENCIAL_ORIGEM: TIntegerField
      FieldName = 'DEVI_SEQUENCIAL_ORIGEM'
      Origin = 'DEVI_SEQUENCIAL_ORIGEM'
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_COMISSAO: TBCDField
      DisplayLabel = 'Com.(%)'
      FieldName = 'DEVI_COMISSAO'
      Origin = 'DEVI_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Vlr. Comiss'#227'o'
      FieldName = 'DEVI_VALOR_COMISSAO'
      Origin = 'DEVI_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE: TBCDField
      DisplayLabel = 'Mov. Estoque'
      FieldName = 'DEVI_QTDE_ESTOQUE'
      Origin = 'DEVI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO: TBCDField
      FieldName = 'DEVI_QTDE_CONVERSAO'
      Origin = 'DEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO: TStringField
      FieldName = 'DEVI_FATOR_CONVERSAO'
      Origin = 'DEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_UNITARIO_FLEX: TBCDField
      DisplayLabel = 'Unit'#225'rio Flex'
      FieldName = 'DEVI_UNITARIO_FLEX'
      Origin = 'DEVI_UNITARIO_FLEX'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'DEVI_SALDO_FLEX'
      Origin = 'DEVI_SALDO_FLEX'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_DEVOLUCAO_ITEMPRD_COD_BARRAS: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
  end
  object fdqryTB_DEVOLUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_devolucao_item.devi_empresa,'
      '    tb_devolucao_item.devi_devolucao,'
      '    tb_devolucao_item.devi_sequencia,'
      '    tb_devolucao_item.devi_produto,'
      '    tb_devolucao_item.devi_quantidade,'
      '    tb_devolucao_item.devi_qtde_estoque,'
      '    tb_devolucao_item.devi_qtde_conversao,'
      '    tb_devolucao_item.devi_fator_conversao,'
      '    tb_devolucao_item.devi_un_venda,'
      '    tb_devolucao_item.devi_valor_unitario,'
      '    tb_devolucao_item.devi_unitario_flex,'
      '    tb_devolucao_item.devi_saldo_flex,'
      '    tb_devolucao_item.devi_valor_total,'
      '    tb_devolucao_item.devi_comissao,'
      '    tb_devolucao_item.devi_valor_comissao,'
      '    tb_devolucao_item.devi_grade,'
      '    tb_devolucao_item.devi_tipo_produto,'
      '    tb_devolucao_item.devi_sequencial_origem,'
      '    tb_devolucao_item.devi_selecionado,'
      '    tb_devolucao_item.devi_referencia'
      'from tb_devolucao_item'
      'where '
      '   ('
      '      (tb_devolucao_item.devi_empresa = :devi_empresa)'
      '   and '
      '      (tb_devolucao_item.devi_devolucao = :devi_devolucao)'
      '   and '
      '      (tb_devolucao_item.devi_sequencia = :devi_sequencia)'
      '   )')
    Left = 272
    Top = 193
    ParamData = <
      item
        Name = 'DEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEVI_DEVOLUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DEVI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_DEVOLUCAO_ITEMDEVI_EMPRESA: TIntegerField
      FieldName = 'DEVI_EMPRESA'
      Origin = 'DEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_DEVOLUCAO: TIntegerField
      FieldName = 'DEVI_DEVOLUCAO'
      Origin = 'DEVI_DEVOLUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_SEQUENCIA: TIntegerField
      FieldName = 'DEVI_SEQUENCIA'
      Origin = 'DEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_PRODUTO: TIntegerField
      FieldName = 'DEVI_PRODUTO'
      Origin = 'DEVI_PRODUTO'
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_QUANTIDADE: TBCDField
      FieldName = 'DEVI_QUANTIDADE'
      Origin = 'DEVI_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'DEVI_VALOR_UNITARIO'
      Origin = 'DEVI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_TOTAL: TBCDField
      FieldName = 'DEVI_VALOR_TOTAL'
      Origin = 'DEVI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_TIPO_PRODUTO: TStringField
      FieldName = 'DEVI_TIPO_PRODUTO'
      Origin = 'DEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_GRADE: TIntegerField
      FieldName = 'DEVI_GRADE'
      Origin = 'DEVI_GRADE'
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_SELECIONADO: TStringField
      FieldName = 'DEVI_SELECIONADO'
      Origin = 'DEVI_SELECIONADO'
      Size = 1
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_UN_VENDA: TStringField
      FieldName = 'DEVI_UN_VENDA'
      Origin = 'DEVI_UN_VENDA'
      Size = 3
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_SEQUENCIAL_ORIGEM: TIntegerField
      FieldName = 'DEVI_SEQUENCIAL_ORIGEM'
      Origin = 'DEVI_SEQUENCIAL_ORIGEM'
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o(%)'
      FieldName = 'DEVI_COMISSAO'
      Origin = 'DEVI_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'DEVI_VALOR_COMISSAO'
      Origin = 'DEVI_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_ESTOQUE: TBCDField
      FieldName = 'DEVI_QTDE_ESTOQUE'
      Origin = 'DEVI_QTDE_ESTOQUE'
      Precision = 18
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_QTDE_CONVERSAO: TBCDField
      FieldName = 'DEVI_QTDE_CONVERSAO'
      Origin = 'DEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO: TStringField
      FieldName = 'DEVI_FATOR_CONVERSAO'
      Origin = 'DEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_UNITARIO_FLEX: TBCDField
      DisplayLabel = 'Unit'#225'rio Flex'
      FieldName = 'DEVI_UNITARIO_FLEX'
      Origin = 'DEVI_UNITARIO_FLEX'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'DEVI_SALDO_FLEX'
      Origin = 'DEVI_SALDO_FLEX'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_DEVOLUCAO_ITEMDEVI_REFERENCIA: TStringField
      FieldName = 'DEVI_REFERENCIA'
      Origin = 'DEVI_REFERENCIA'
    end
  end
  object dsLISTA_DEVOLUCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEVOLUCAO_ITEM
    Left = 88
    Top = 242
  end
  object dsTB_DEVOLUCAO_ITEM: TDataSource
    DataSet = fdqryTB_DEVOLUCAO_ITEM
    Left = 272
    Top = 242
  end
  object fdqryIMPORTAR_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_natureza_operacao.nop_movimenta_estoque,'
      
        '    coalesce(tb_natureza_operacao.nop_conta_debito_aprazo, 0) as' +
        ' nop_conta_debito_aprazo'
      'from tb_pedido_venda'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id = :pev_id)'
      '   )')
    Left = 630
    Top = 96
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_STATUS: TStringField
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_USUARIO: TIntegerField
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Op.'
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryIMPORTAR_PEDIDO_VENDANOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_VENDANOP_MOVIMENTA_ESTOQUE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_MOVIMENTA_ESTOQUE'
      Origin = 'NOP_MOVIMENTA_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_VENDANOP_CONTA_DEBITO_APRAZO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_CONTA_DEBITO_APRAZO'
      Origin = 'NOP_CONTA_DEBITO_APRAZO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsIMPORTAR_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryIMPORTAR_PEDIDO_VENDA
    Left = 630
    Top = 144
  end
  object fdqryIMPORTAR_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      
        '    (tb_pedido_venda_item.pevi_quantidade - (select coalesce(SUM' +
        '(tb_devolucao_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                             from tb_devolucao_i' +
        'tem'
      
        '                                               left outer join t' +
        'b_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.de' +
        'v_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.' +
        'dev_id)'
      '                                             where '
      
        '                                               (tb_devolucao_ite' +
        'm.devi_empresa = :pevi_empresa)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_pedido = :pevi_pedido_venda)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_produto = tb_pedido_venda_item.pevi_produto)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_sequencia = tb_pedido_venda_item.pevi_sequencia)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_status <> '#39'C'#39')'
      '                                              )'
      '     ) as quantidade,    '
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_valor_desconto,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_valor_frete,'
      '    tb_pedido_venda_item.pevi_qtde_estoque,'
      '    tb_pedido_venda_item.pevi_grade,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_comissao,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_pedido_venda_item.pevi_desconto,'
      '    tb_pedido_venda_item.pevi_desc_rateado,'
      '    tb_pedido_venda_item.pevi_acrescimo,'
      '    tb_pedido_venda_item.pevi_acresc_rateado,'
      '    tb_pedido_venda_item.pevi_comissao,'
      '    tb_pedido_venda_item.pevi_frete,'
      '    tb_pedido_venda_item.pevi_fator_conversao,'
      '    tb_pedido_venda_item.pevi_qtde_conversao,'
      '    tb_pedido_venda_item.pevi_tipo_produto,'
      '    tb_pedido_venda_item.pevi_valor_unitario_nf,'
      '    tb_pedido_venda_item.pevi_valor_total_nf,'
      '    tb_pedido_venda_item.pevi_saldo_flex,'
      '    tb_pedido_venda_item.pevi_unitario_flex,'
      '    tb_pedido_venda_item.pevi_selecionado,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido   '
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item.pevi_empres' +
        'a = tb_grade.gra_empresa) and (tb_pedido_venda_item.pevi_grade =' +
        ' tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   and'
      '      (tb_pedido_venda_item.pevi_produto = :pevi_produto)'
      '   and'
      '      (tb_pedido_venda_item.pevi_sequencia = :pevi_sequencia)'
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia')
    Left = 630
    Top = 193
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVI_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEVI_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEVI_SEQUENCIA'
        ParamType = ptInput
      end>
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMGRA_DESCRICAO: TStringField
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_EMPRESA: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Produto'
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_DESCONTO: TBCDField
      FieldName = 'PEVI_DESCONTO'
      Origin = 'PEVI_DESCONTO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO: TBCDField
      FieldName = 'PEVI_ACRESCIMO'
      Origin = 'PEVI_ACRESCIMO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO: TStringField
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO: TBCDField
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO: TStringField
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO_NF: TBCDField
      FieldName = 'PEVI_VALOR_UNITARIO_NF'
      Origin = 'PEVI_VALOR_UNITARIO_NF'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_SELECIONADO: TStringField
      FieldName = 'PEVI_SELECIONADO'
      Origin = 'PEVI_SELECIONADO'
      Size = 1
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEVI_SALDO_FLEX'
      Origin = 'PEVI_SALDO_FLEX'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX: TBCDField
      DisplayLabel = 'Unit'#225'rio Flex'
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsIMPORTAR_PEDIDO_VENDA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryIMPORTAR_PEDIDO_VENDA_ITEM
    Left = 630
    Top = 242
  end
  object fdqryPESQUISA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      
        '   (tb_pedido_venda.pev_cliente || '#39' - '#39' || tb_cliente.cli_rsoci' +
        'al_nome) as pev_cliente,'
      '    tb_pedido_venda.pev_valor_total,'
      '    case tb_pedido_venda.pev_status when '#39'A'#39' then '#39'ABERTO'#39
      '                                    when '#39'F'#39' then '#39'FATURADO'#39
      '    end as pev_status,  '
      
        '    (tb_cidade.cid_nome || '#39' - '#39' || tb_estado.est_sigla) as pev_' +
        'Cidade,'
      '    tb_vendedor.vdr_fantasia_apelido         '
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where'
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '   and'
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 88
    Top = 291
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PEDIDO_VENDAPEV_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status Pedido'
      DisplayWidth = 13
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Pedido'
      DisplayWidth = 12
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      DisplayWidth = 12
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_CLIENTE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      DisplayWidth = 72
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Pedido'
      DisplayWidth = 15
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_CIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 35
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object fdqryPESQUISA_PEDIDO_VENDAVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      DisplayWidth = 25
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsPESQUISA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO_VENDA
    Left = 88
    Top = 346
  end
  object fdqryPESQUISA_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_pedido_venda_item.pevi_grade,'
      '    tb_pedido_venda_item.pevi_un_venda,       '
      
        '    (tb_pedido_venda_item.pevi_quantidade - (select coalesce(SUM' +
        '(tb_devolucao_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                             from tb_devolucao_i' +
        'tem'
      
        '                                               left outer join t' +
        'b_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.de' +
        'v_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.' +
        'dev_id)'
      '                                             where '
      
        '                                               (tb_devolucao_ite' +
        'm.devi_empresa = :pevi_empresa)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_pedido = :pevi_pedido_venda)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_produto = tb_pedido_venda_item.pevi_produto)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_sequencia = tb_pedido_venda_item.pevi_sequencia)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_status <> '#39'C'#39')'
      '                                              )'
      '     ) as pevi_quantidade,    '
      '    tb_pedido_venda_item.pevi_valor_unitario,'
      '    tb_pedido_venda_item.pevi_valor_total,'
      '    tb_pedido_venda_item.pevi_comissao,'
      '    tb_pedido_venda_item.pevi_valor_comissao,'
      
        '     (select first 1 tb_prod_codigo_barras.prdc_cod_barras from ' +
        'tb_prod_codigo_barras  '
      
        '         where (tb_prod_codigo_barras.prdc_empresa = :pevi_empre' +
        'sa)                     '
      
        '            and (tb_prod_codigo_barras.prdc_produto = tb_produto' +
        '.prd_id)               '
      
        '            and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')   ' +
        '                     '
      '      ) as prd_cod_barras'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item.pevi_empres' +
        'a = tb_grade.gra_empresa) and (tb_pedido_venda_item.pevi_grade =' +
        ' tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   and'
      
        '      (tb_pedido_venda_item.pevi_quantidade > (select coalesce(S' +
        'UM(tb_devolucao_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                             from tb_devolucao_i' +
        'tem'
      
        '                                               left outer join t' +
        'b_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.de' +
        'v_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.' +
        'dev_id)'
      '                                             where '
      
        '                                               (tb_devolucao_ite' +
        'm.devi_empresa = :pevi_empresa)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_pedido = :pevi_pedido_venda)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_produto = tb_pedido_venda_item.pevi_produto)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_sequencia = tb_pedido_venda_item.pevi_sequencia)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_status <> '#39'C'#39')'
      '                                              )'
      '       )'
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia')
    Left = 272
    Top = 291
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEVI_PEDIDO_VENDA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Seq.'
      DisplayWidth = 6
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      DisplayWidth = 13
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      DisplayWidth = 60
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grade'
      DisplayWidth = 25
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      DisplayLabel = 'Unid.'
      DisplayWidth = 7
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      DisplayWidth = 12
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Vlr Unit'#225'rio'
      DisplayWidth = 13
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      DisplayWidth = 13
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsPESQUISA_PEDIDO_VENDA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO_VENDA_ITEM
    Left = 272
    Top = 346
  end
  object rdprntDevolucao: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Impress'#227'o de Romaneio'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Impress'#227'o de Romaneio'
    TitulodoRelatorio = 'Impress'#227'o de Romaneio'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=BOBINA'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 33
    TamanhoQteColunas = 95
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprntDevolucaoNewPage
    Left = 264
    Top = 32
  end
  object fdqryIMPRIMIR_DEVOLUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_devolucao.dev_id,'
      '    tb_devolucao.dev_dt_emissao,'
      '    tb_devolucao.dev_total_devolucao,'
      
        '    (tb_devolucao.dev_cliente || '#39' - '#39' || tb_cliente.cli_rsocial' +
        '_nome ) dev_cliente,'
      
        '    coalesce(tb_cliente.cli_fantasia_apelido, tb_cliente.cli_rso' +
        'cial_nome) as cli_rsocial_nome,'
      '    tb_devolucao.dev_pedido,'
      '    tb_devolucao.dev_orcamento,'
      '    tb_devolucao.dev_observacao,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_cep,'
      '    tb_devolucao.dev_motivo,'
      '    tb_devolucao_motivo.devm_descricao'
      'from tb_devolucao'
      
        '   left outer join tb_devolucao_motivo on (tb_devolucao.dev_empr' +
        'esa = tb_devolucao_motivo.devm_empresa) and (tb_devolucao.dev_mo' +
        'tivo = tb_devolucao_motivo.devm_id)'
      
        '   left outer join tb_cliente on (tb_devolucao.dev_empresa = tb_' +
        'cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   and '
      '      (tb_devolucao.dev_id = :dev_devolucao)'
      '   )'
      
        'order by tb_devolucao_motivo.devm_descricao, tb_devolucao.dev_id' +
        ' ')
    Left = 1062
    Top = 96
    ParamData = <
      item
        Name = 'DEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEV_DEVOLUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_DEVOLUCAODEV_ID: TIntegerField
      FieldName = 'DEV_ID'
      Origin = 'DEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_DEVOLUCAODEV_DT_EMISSAO: TDateField
      FieldName = 'DEV_DT_EMISSAO'
      Origin = 'DEV_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_DEVOLUCAODEV_TOTAL_DEVOLUCAO: TBCDField
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_DEVOLUCAODEV_CLIENTE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEV_CLIENTE'
      Origin = 'DEV_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
    object fdqryIMPRIMIR_DEVOLUCAODEV_PEDIDO: TIntegerField
      FieldName = 'DEV_PEDIDO'
      Origin = 'DEV_PEDIDO'
    end
    object fdqryIMPRIMIR_DEVOLUCAODEV_ORCAMENTO: TIntegerField
      FieldName = 'DEV_ORCAMENTO'
      Origin = 'DEV_ORCAMENTO'
    end
    object fdqryIMPRIMIR_DEVOLUCAODEV_OBSERVACAO: TBlobField
      FieldName = 'DEV_OBSERVACAO'
      Origin = 'DEV_OBSERVACAO'
    end
    object fdqryIMPRIMIR_DEVOLUCAOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryIMPRIMIR_DEVOLUCAOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_DEVOLUCAOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMPRIMIR_DEVOLUCAOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMPRIMIR_DEVOLUCAOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMPRIMIR_DEVOLUCAOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryIMPRIMIR_DEVOLUCAOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_DEVOLUCAOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMPRIMIR_DEVOLUCAOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_DEVOLUCAODEV_MOTIVO: TIntegerField
      FieldName = 'DEV_MOTIVO'
      Origin = 'DEV_MOTIVO'
    end
    object fdqryIMPRIMIR_DEVOLUCAODEVM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEVM_DESCRICAO'
      Origin = 'DEVM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryIMPRIMIR_DEVOLUCAO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_devolucao_item.devi_empresa,'
      '    tb_devolucao_item.devi_devolucao,'
      '    tb_devolucao_item.devi_sequencia,'
      '    tb_devolucao_item.devi_produto,'
      '    tb_devolucao_item.devi_quantidade,'
      '    tb_devolucao_item.devi_valor_unitario,'
      '    tb_devolucao_item.devi_valor_total,'
      '    tb_produto.prd_descricao,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras  '
      
        '     where (tb_prod_codigo_barras.prdc_empresa = :devi_empresa) ' +
        '                    '
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_produto.' +
        'prd_id)               '
      
        '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')    ' +
        '                    '
      '    ) as prd_cod_barras'
      'from tb_devolucao_item'
      
        '   left outer join tb_produto on (tb_devolucao_item.devi_produto' +
        ' = tb_produto.prd_id) and (tb_devolucao_item.devi_empresa = tb_p' +
        'roduto.prd_empresa)'
      'where'
      '   ('
      '      (tb_devolucao_item.devi_empresa = :devi_empresa)'
      '   and '
      '      (tb_devolucao_item.devi_devolucao = :devi_devolucao)'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 1062
    Top = 144
    ParamData = <
      item
        Name = 'DEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DEVI_DEVOLUCAO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_EMPRESA: TIntegerField
      FieldName = 'DEVI_EMPRESA'
      Origin = 'DEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_DEVOLUCAO: TIntegerField
      FieldName = 'DEVI_DEVOLUCAO'
      Origin = 'DEVI_DEVOLUCAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_SEQUENCIA: TIntegerField
      FieldName = 'DEVI_SEQUENCIA'
      Origin = 'DEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_PRODUTO: TIntegerField
      FieldName = 'DEVI_PRODUTO'
      Origin = 'DEVI_PRODUTO'
    end
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_QUANTIDADE: TBCDField
      FieldName = 'DEVI_QUANTIDADE'
      Origin = 'DEVI_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_VALOR_TOTAL: TBCDField
      FieldName = 'DEVI_VALOR_TOTAL'
      Origin = 'DEVI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'DEVI_VALOR_UNITARIO'
      Origin = 'DEVI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryRELATORIO_DEVOLUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_devolucao.dev_dt_emissao,'
      '    tb_devolucao.dev_id,'
      '    tb_devolucao.dev_pedido,'
      '    tb_devolucao.dev_cliente,'
      
        '    coalesce(tb_cliente.cli_fantasia_apelido, tb_cliente.cli_rso' +
        'cial_nome) as cli_rsocial_nome,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_devolucao.dev_total_devolucao,'
      '    coalesce(tb_devolucao.dev_motivo, 0) as dev_motivo,'
      
        '    coalesce(tb_devolucao_motivo.devm_descricao, '#39' SEM MOTIVO'#39') ' +
        'as devm_descricao'
      'from tb_devolucao'
      
        '   left outer join tb_devolucao_motivo on (tb_devolucao.dev_empr' +
        'esa = tb_devolucao_motivo.devm_empresa) and (tb_devolucao.dev_mo' +
        'tivo = tb_devolucao_motivo.devm_id)'
      
        '   left outer join tb_cliente on (tb_devolucao.dev_empresa = tb_' +
        'cliente.cli_empresa) and (tb_devolucao.dev_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_vendedor on (tb_devolucao.dev_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_devolucao.dev_vendedor = tb_vende' +
        'dor.vdr_id)'
      'where'
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   )'
      
        'order by devm_descricao, tb_devolucao.dev_dt_emissao, tb_devoluc' +
        'ao.dev_id')
    Left = 1062
    Top = 193
    ParamData = <
      item
        Name = 'DEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRELATORIO_DEVOLUCAODEV_DT_EMISSAO: TDateField
      FieldName = 'DEV_DT_EMISSAO'
      Origin = 'DEV_DT_EMISSAO'
    end
    object fdqryRELATORIO_DEVOLUCAODEV_ID: TIntegerField
      FieldName = 'DEV_ID'
      Origin = 'DEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRELATORIO_DEVOLUCAODEV_PEDIDO: TIntegerField
      FieldName = 'DEV_PEDIDO'
      Origin = 'DEV_PEDIDO'
    end
    object fdqryRELATORIO_DEVOLUCAODEV_CLIENTE: TIntegerField
      FieldName = 'DEV_CLIENTE'
      Origin = 'DEV_CLIENTE'
    end
    object fdqryRELATORIO_DEVOLUCAOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRELATORIO_DEVOLUCAOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRELATORIO_DEVOLUCAODEV_TOTAL_DEVOLUCAO: TBCDField
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_DEVOLUCAODEV_MOTIVO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'DEV_MOTIVO'
      Origin = 'DEV_MOTIVO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRELATORIO_DEVOLUCAODEVM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEVM_DESCRICAO'
      Origin = 'DEVM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryPESQUISA_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_cliente,'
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
      
        '      ((tb_orcamento.orc_status = '#39'F'#39') or (tb_orcamento.orc_stat' +
        'us = '#39'I'#39'))'
      ''
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 630
    Top = 291
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_ORCAMENTOORC_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Or'#231'amento'
      DisplayWidth = 15
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORC_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Data Emiss'#227'o'
      DisplayWidth = 11
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryPESQUISA_ORCAMENTOORC_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryPESQUISA_ORCAMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Fantasia Cliente'
      DisplayWidth = 60
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_ORCAMENTOORC_STATUS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      DisplayWidth = 11
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryPESQUISA_ORCAMENTOORC_CIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 40
      FieldName = 'ORC_CIDADE'
      Origin = 'ORC_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object fdqryPESQUISA_ORCAMENTOEST_SIGLA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      DisplayWidth = 35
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
    Left = 630
    Top = 346
  end
  object fdqryPESQUISA_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_orcamento_item.orci_grade,'
      '    tb_orcamento_item.orci_unidade,'
      
        '    (tb_orcamento_item.orci_quantidade - (select coalesce(SUM(tb' +
        '_devolucao_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                             from tb_devolucao_i' +
        'tem'
      
        '                                               left outer join t' +
        'b_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.de' +
        'v_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.' +
        'dev_id)'
      '                                             where '
      
        '                                               (tb_devolucao_ite' +
        'm.devi_empresa = :orci_empresa)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_orcamento = :orci_orcamento)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_sequencial_origem = tb_orcamento_item.orci_sequencial)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_status <> '#39'C'#39')'
      '                                              )'
      '     ) as orci_quantidade,'
      
        '   (tb_orcamento_item.orci_valor_unitario - tb_orcamento_item.or' +
        'ci_valor_desconto) + tb_orcamento_item.orci_valor_acrescimo as o' +
        'rci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_total,'
      
        '    coalesce(tb_orcamento_item.orci_comissao, 0) as orci_comissa' +
        'o'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_orcamento_item.orci_empresa =' +
        ' tb_grade.gra_empresa) and (tb_orcamento_item.orci_grade = tb_gr' +
        'ade.gra_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   and'
      
        '      (tb_orcamento_item.orci_quantidade > (select coalesce(SUM(' +
        'tb_devolucao_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                             from tb_devolucao_i' +
        'tem'
      
        '                                               left outer join t' +
        'b_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.de' +
        'v_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.' +
        'dev_id)'
      '                                             where '
      
        '                                               (tb_devolucao_ite' +
        'm.devi_empresa = :orci_empresa)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_orcamento = :orci_orcamento)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_sequencial_origem = tb_orcamento_item.orci_sequencial)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_status <> '#39'C'#39')'
      '                                              )'
      '       )'
      '   )'
      'order by tb_orcamento_item.orci_sequencial')
    Left = 854
    Top = 291
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_GRADE: TIntegerField
      FieldName = 'ORCI_GRADE'
      Origin = 'ORCI_GRADE'
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'ORCI_COMISSAO'
      Origin = 'ORCI_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsPESQUISA_ORCAMENTO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_ORCAMENTO_ITEM
    Left = 854
    Top = 346
  end
  object fdqryIMPORTAR_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_vendedor'
      'from tb_orcamento'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_id = :orc_id)'
      '   )')
    Left = 854
    Top = 96
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPORTAR_ORCAMENTOORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_ORCAMENTOORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_ORCAMENTOORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryIMPORTAR_ORCAMENTOORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryIMPORTAR_ORCAMENTOORC_CLIENTE: TIntegerField
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryIMPORTAR_ORCAMENTOORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryIMPORTAR_ORCAMENTOORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_ORCAMENTOORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
  end
  object dsIMPORTAR_ORCAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryIMPORTAR_ORCAMENTO
    Left = 854
    Top = 144
  end
  object fdqryIMPORTAR_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_grade.gra_descricao,'
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      
        '    (tb_orcamento_item.orci_quantidade - (select coalesce(SUM(tb' +
        '_devolucao_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                             from tb_devolucao_i' +
        'tem'
      
        '                                               left outer join t' +
        'b_devolucao on (tb_devolucao_item.devi_empresa = tb_devolucao.de' +
        'v_empresa) and (tb_devolucao_item.devi_devolucao = tb_devolucao.' +
        'dev_id)'
      '                                             where '
      
        '                                               (tb_devolucao_ite' +
        'm.devi_empresa = :orci_empresa)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_orcamento = :orci_orcamento)'
      '                                             and'
      
        '                                               (tb_devolucao_ite' +
        'm.devi_sequencial_origem = tb_orcamento_item.orci_sequencial)'
      '                                             and'
      
        '                                               (tb_devolucao.dev' +
        '_status <> '#39'C'#39')'
      '                                              )'
      '     ) as pevi_quantidade,    '
      
        '   (tb_orcamento_item.orci_valor_unitario - tb_orcamento_item.or' +
        'ci_valor_desconto) + tb_orcamento_item.orci_valor_acrescimo as o' +
        'rci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_grade,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_indicador_desconto,'
      '    tb_orcamento_item.orci_indicador_acrescimo'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_orcamento_item.orci_empresa =' +
        ' tb_grade.gra_empresa) and (tb_orcamento_item.orci_grade = tb_gr' +
        'ade.gra_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   and'
      '      (tb_orcamento_item.orci_sequencial = :orci_sequencial)'
      '   )'
      'order by tb_orcamento_item.orci_sequencial')
    Left = 854
    Top = 193
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCI_SEQUENCIAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPORTAR_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMGRA_DESCRICAO: TStringField
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_VALOR_DESCONTO: TBCDField
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_GRADE: TIntegerField
      FieldName = 'ORCI_GRADE'
      Origin = 'ORCI_GRADE'
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_SUB_TOTAL: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO: TBCDField
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      Precision = 18
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORCI_INDICADOR_DESCONTO'
      Origin = 'ORCI_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMORCI_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORCI_INDICADOR_ACRESCIMO'
      Origin = 'ORCI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryIMPORTAR_ORCAMENTO_ITEMPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
  end
  object dsIMPORTAR_ORCAMENTO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryIMPORTAR_ORCAMENTO_ITEM
    Left = 854
    Top = 242
  end
  object fdqryPESQUISAR_PRE_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_cliente,'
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
      
        '      ((tb_orcamento.orc_status = '#39'F'#39') or (tb_orcamento.orc_stat' +
        'us = '#39'I'#39'))'
      ''
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 1062
    Top = 242
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object IntegerField1: TIntegerField
      DisplayLabel = 'C'#243'd. Or'#231'amento'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object DateField1: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object IntegerField2: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object StringField1: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Fantasia Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object StringField2: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object StringField3: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'ORC_CIDADE'
      Origin = 'ORC_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object StringField4: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object StringField5: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryLISTA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_valor_comissao,'
      '    tb_pedido_venda.pev_valor_comissao_supervisor,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda.pev_cod_ped_vendedor,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_transportador,'
      '    tb_pedido_venda.pev_destacar_transp,'
      '    tb_pedido_venda.pev_limite_credito,'
      '    tb_pedido_venda.pev_limite_disponivel,'
      '    tb_pedido_venda.pev_limite_utilizado,'
      '    tb_pedido_venda.pev_dt_saida,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_total_nota,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_recepcao_pedido,'
      '    tb_pedido_venda.pev_valor_receber_avista,'
      '    tb_pedido_venda.pev_valor_receber_aprazo,'
      '    tb_pedido_venda.pev_valor_recebido_dinheiro,'
      '    tb_pedido_venda.pev_valor_recebido_cartao,'
      '    tb_pedido_venda.pev_valor_recebido_cheque,'
      '    tb_pedido_venda.pev_valor_recebido_credito,'
      '    tb_pedido_venda.pev_valor_total_recebido,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_valor_imposto,'
      '    tb_pedido_venda.pev_tabela_preco,'
      '    tb_pedido_venda.pev_acresc_desc_nf,'
      '    tb_pedido_venda.pev_tipo_desconto,'
      '    tb_pedido_venda.pev_desconto,'
      '    tb_pedido_venda.pev_valor_desc_rat,'
      '    tb_pedido_venda.pev_conferente,'
      '    tb_pedido_venda.pev_embalador,'
      '    tb_pedido_venda.pev_pedido_tablet,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_placa,'
      '    tb_pedido_venda.pev_placa_uf,'
      '    tb_pedido_venda.pev_rntrc,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_caixa,'
      '    tb_pedido_venda.pev_ordem_servico,'
      '    tb_pedido_venda.pev_usuario_liberacao,'
      '    tb_pedido_venda.pev_dt_liberacao,'
      '    tb_pedido_venda.pev_senha_liberacao,'
      '    tb_pedido_venda.pev_dt_cancelamento,'
      '    tb_pedido_venda.pev_desp_acessoria,'
      '    tb_pedido_venda.pev_tipo_acrescimo,'
      '    tb_pedido_venda.pev_acrescimo,'
      '    tb_pedido_venda.pev_valor_custo_medio,'
      '    tb_pedido_venda.pev_saldo_flex,'
      '    tb_pedido_venda.pev_preco_venda_custo,'
      '    tb_pedido_venda.pev_calculo_dollar_net,'
      '    tb_pedido_venda.pev_supervisor,'
      '    tb_pedido_venda.pev_relato_cliente,'
      '    tb_pedido_venda.pev_relato_tecnico,'
      '    tb_pedido_venda.pev_rsocial_nome,'
      '    tb_pedido_venda.pev_fantasia_apelido,'
      '    tb_pedido_venda.pev_endereco,'
      '    tb_pedido_venda.pev_numero,'
      '    tb_pedido_venda.pev_bairro,'
      '    tb_pedido_venda.pev_cidade,'
      '    tb_pedido_venda.pev_cnpj_cpf,'
      '    tb_pedido_venda.pev_ie_rg,'
      '    tb_pedido_venda.pev_telefone,'
      '    tb_pedido_venda.pev_uf,'
      '    tb_pedido_venda.pev_cep,'
      '    tb_pedido_venda.pev_dt_embalagem,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    supervisor.vdr_fantasia_apelido as sup_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_regiao.reg_id, '
      '    tb_cidade.cid_nome,'
      '    tb_regiao.reg_descricao,'
      '    tb_cliente_rede.clir_descricao,'
      '    tb_colaborador.col_apelido,'
      '    tb_pedido_venda.pev_cod_tecnico,'
      '    tb_tecnico.tec_apelido'
      'from tb_devolucao_pedido'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda.pev_empre' +
        'sa = tb_devolucao_pedido.dvp_empresa) and (tb_pedido_venda.pev_i' +
        'd = tb_devolucao_pedido.dvp_pedido)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_cliente_rede on (tb_cliente.cli_empresa = ' +
        'tb_cliente_rede.clir_empresa) and (tb_cliente.cli_rede = tb_clie' +
        'nte_rede.clir_id)'
      
        '   left outer join tb_vendedor supervisor on (tb_pedido_venda.pe' +
        'v_empresa = supervisor.vdr_empresa) and (tb_pedido_venda.pev_sup' +
        'ervisor = supervisor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_colaborador on (tb_pedido_venda.pev_empres' +
        'a = tb_colaborador.col_empresa) and (tb_pedido_venda.pev_separad' +
        'or = tb_colaborador.col_id)'
      
        '   left outer join tb_tecnico on (tb_pedido_venda.pev_empresa = ' +
        'tb_tecnico.tec_empresa) and (tb_pedido_venda.pev_cod_tecnico = t' +
        'b_tecnico.tec_id)'
      'where '
      '   ('
      '     (tb_devolucao_pedido.dvp_empresa = :dvp_empresa)'
      '   and'
      '     (tb_devolucao_pedido.dvp_devolucao = :dvp_devolucao)'
      '   )'
      'order by tb_pedido_venda.pev_id')
    Left = 88
    Top = 397
    ParamData = <
      item
        Name = 'DVP_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'DVP_DEVOLUCAO'
        ParamType = ptInput
      end>
    object fdqryLISTA_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_COD_PED_CLIENTE: TStringField
      DisplayLabel = 'C'#243'd. Pedido Cliente'
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_COD_PED_VENDEDOR: TStringField
      DisplayLabel = 'C'#243'd. Pedido Vendedor'
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryLISTA_PEDIDO_VENDAFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome do Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat.Op'
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_PEDIDO_VENDANOP_DESCRICAO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CONFERENTE: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_EMBALADOR: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PEDIDO_TABLET: TIntegerField
      DisplayLabel = 'Pedido Tablet'
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_ENTREGA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryLISTA_PEDIDO_VENDANF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nr Nota Fiscal'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_FATURAMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_CANCELAMENTO: TDateField
      DisplayLabel = 'Dt. Cancelamento'
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqryLISTA_PEDIDO_VENDAREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAREG_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'REG_ID'
      Origin = 'REG_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TIPO_ACRESCIMO: TStringField
      DisplayLabel = 'Tipo de Acr'#233'scimo'
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_SALDO_FLEX: TBCDField
      DisplayLabel = 'Saldo Flex'
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DESP_ACESSORIA: TBCDField
      DisplayLabel = 'Desp. Acess'#243'ria'
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDACID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      DisplayWidth = 40
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TIPO_FRETE: TIntegerField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DESTACAR_TRANSP: TStringField
      DisplayLabel = 'Destacar Transp.'
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL: TBCDField
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_LIMITE_UTILIZADO: TBCDField
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_SAIDA: TDateField
      DisplayLabel = 'Dt Sa'#237'da'
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
      DisplayFormat = ',0.00'
      EditMask = ',0.00'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TOTAL_NOTA: TBCDField
      DisplayLabel = 'Total Nota'
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO: TIntegerField
      DisplayLabel = 'Recep'#231#227'o Pedido'
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Valor '#224' Vista'
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Receber '#224' Prazo'
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Recebido Dinheiro'
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Recebido Cart'#227'o'
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Recebido Cheque'
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO: TBCDField
      DisplayLabel = 'Recebido Cr'#233'dito'
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_IMPOSTO: TBCDField
      DisplayLabel = 'Valor Imposto'
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TABELA_PRECO: TIntegerField
      DisplayLabel = 'Tabela Pre'#231'o'
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ACRESC_DESC_NF: TStringField
      DisplayLabel = 'Acresc.Desc. NF'
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_DESC_RAT: TBCDField
      DisplayLabel = 'Valor Desc. Rat'
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PLACA_UF: TStringField
      DisplayLabel = 'Placa UF'
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_USUARIO_LIBERACAO: TIntegerField
      DisplayLabel = 'Usu'#225'rio Libera'#231#227'o'
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_LIBERACAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Libera'#231#227'o'
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_CUSTO_MEDIO: TBCDField
      DisplayLabel = 'Custo M'#233'dio'
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CALCULO_DOLLAR_NET: TStringField
      FieldName = 'PEV_CALCULO_DOLLAR_NET'
      Origin = 'PEV_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_VALOR_COMISSAO_SUPERVISOR: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o Supervisor'
      FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ORDEM_SERVICO: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_SENHA_LIBERACAO: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_SUPERVISOR: TIntegerField
      DisplayLabel = 'Supervisor'
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqryLISTA_PEDIDO_VENDASUP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Supervisor'
      FieldName = 'SUP_RSOCIAL_NOME'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDACLIR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Rede'
      FieldName = 'CLIR_DESCRICAO'
      Origin = 'CLIR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDACOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Separador'
      DisplayWidth = 20
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_RELATO_CLIENTE: TStringField
      FieldName = 'PEV_RELATO_CLIENTE'
      Origin = 'PEV_RELATO_CLIENTE'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_RELATO_TECNICO: TStringField
      FieldName = 'PEV_RELATO_TECNICO'
      Origin = 'PEV_RELATO_TECNICO'
      Size = 2000
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_RSOCIAL_NOME: TStringField
      FieldName = 'PEV_RSOCIAL_NOME'
      Origin = 'PEV_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_FANTASIA_APELIDO: TStringField
      FieldName = 'PEV_FANTASIA_APELIDO'
      Origin = 'PEV_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_ENDERECO: TStringField
      FieldName = 'PEV_ENDERECO'
      Origin = 'PEV_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_NUMERO: TStringField
      FieldName = 'PEV_NUMERO'
      Origin = 'PEV_NUMERO'
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_BAIRRO: TStringField
      FieldName = 'PEV_BAIRRO'
      Origin = 'PEV_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CIDADE: TStringField
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      Size = 30
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CNPJ_CPF: TStringField
      FieldName = 'PEV_CNPJ_CPF'
      Origin = 'PEV_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_IE_RG: TStringField
      FieldName = 'PEV_IE_RG'
      Origin = 'PEV_IE_RG'
      Size = 18
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_TELEFONE: TStringField
      FieldName = 'PEV_TELEFONE'
      Origin = 'PEV_TELEFONE'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_UF: TStringField
      FieldName = 'PEV_UF'
      Origin = 'PEV_UF'
      Size = 2
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_CEP: TStringField
      FieldName = 'PEV_CEP'
      Origin = 'PEV_CEP'
      Size = 10
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_DT_EMBALAGEM: TDateField
      FieldName = 'PEV_DT_EMBALAGEM'
      Origin = 'PEV_DT_EMBALAGEM'
    end
    object fdqryLISTA_PEDIDO_VENDAPEV_COD_TECNICO: TIntegerField
      DisplayLabel = 'C'#243'd. T'#233'c.'
      FieldName = 'PEV_COD_TECNICO'
      Origin = 'PEV_COD_TECNICO'
    end
    object fdqryLISTA_PEDIDO_VENDATEC_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome T'#233'cnico'
      FieldName = 'TEC_APELIDO'
      Origin = 'TEC_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PEDIDO_VENDA
    Left = 88
    Top = 445
  end
  object dsSEL_PEDIDOS: TDataSource
    DataSet = fdqrySEL_PEDIDOS
    Left = 272
    Top = 445
  end
  object fdqrySEL_PEDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select'
      '    tb_pedido_venda.pev_selecionado,'
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_valor_comissao,'
      '    tb_pedido_venda.pev_valor_comissao_supervisor,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda.pev_cod_ped_vendedor,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_transportador,'
      '    tb_pedido_venda.pev_destacar_transp,'
      '    tb_pedido_venda.pev_limite_credito,'
      '    tb_pedido_venda.pev_limite_disponivel,'
      '    tb_pedido_venda.pev_limite_utilizado,'
      '    tb_pedido_venda.pev_dt_saida,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_total_nota,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_recepcao_pedido,'
      '    tb_pedido_venda.pev_valor_receber_avista,'
      '    tb_pedido_venda.pev_valor_receber_aprazo,'
      '    tb_pedido_venda.pev_valor_recebido_dinheiro,'
      '    tb_pedido_venda.pev_valor_recebido_cartao,'
      '    tb_pedido_venda.pev_valor_recebido_cheque,'
      '    tb_pedido_venda.pev_valor_recebido_credito,'
      '    tb_pedido_venda.pev_valor_total_recebido,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_valor_imposto,'
      '    tb_pedido_venda.pev_tabela_preco,'
      '    tb_pedido_venda.pev_acresc_desc_nf,'
      '    tb_pedido_venda.pev_tipo_desconto,'
      '    tb_pedido_venda.pev_desconto,'
      '    tb_pedido_venda.pev_valor_desc_rat,'
      '    tb_pedido_venda.pev_conferente,'
      '    tb_pedido_venda.pev_embalador,'
      '    tb_pedido_venda.pev_pedido_tablet,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_placa,'
      '    tb_pedido_venda.pev_placa_uf,'
      '    tb_pedido_venda.pev_rntrc,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_caixa,'
      '    tb_pedido_venda.pev_ordem_servico,'
      '    tb_pedido_venda.pev_usuario_liberacao,'
      '    tb_pedido_venda.pev_dt_liberacao,'
      '    tb_pedido_venda.pev_senha_liberacao,'
      '    tb_pedido_venda.pev_dt_cancelamento,'
      '    tb_pedido_venda.pev_desp_acessoria,'
      '    tb_pedido_venda.pev_tipo_acrescimo,'
      '    tb_pedido_venda.pev_acrescimo,'
      '    tb_pedido_venda.pev_valor_custo_medio,'
      '    tb_pedido_venda.pev_saldo_flex,'
      '    tb_pedido_venda.pev_preco_venda_custo,'
      '    tb_pedido_venda.pev_calculo_dollar_net,'
      '    tb_pedido_venda.pev_supervisor,'
      '    tb_pedido_venda.pev_relato_cliente,'
      '    tb_pedido_venda.pev_relato_tecnico,'
      '    tb_pedido_venda.pev_rsocial_nome,'
      '    tb_pedido_venda.pev_fantasia_apelido,'
      '    tb_pedido_venda.pev_endereco,'
      '    tb_pedido_venda.pev_numero,'
      '    tb_pedido_venda.pev_bairro,'
      '    tb_pedido_venda.pev_cidade,'
      '    tb_pedido_venda.pev_cnpj_cpf,'
      '    tb_pedido_venda.pev_ie_rg,'
      '    tb_pedido_venda.pev_telefone,'
      '    tb_pedido_venda.pev_uf,'
      '    tb_pedido_venda.pev_cep,'
      '    tb_pedido_venda.pev_dt_embalagem,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    supervisor.vdr_fantasia_apelido as sup_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_regiao.reg_id, '
      '    tb_cidade.cid_nome,'
      '    tb_regiao.reg_descricao,'
      '    tb_cliente_rede.clir_descricao,'
      '    tb_colaborador.col_apelido,'
      '    tb_pedido_venda.pev_cod_tecnico,'
      '    tb_tecnico.tec_apelido'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_cliente_rede on (tb_cliente.cli_empresa = ' +
        'tb_cliente_rede.clir_empresa) and (tb_cliente.cli_rede = tb_clie' +
        'nte_rede.clir_id)'
      
        '   left outer join tb_vendedor supervisor on (tb_pedido_venda.pe' +
        'v_empresa = supervisor.vdr_empresa) and (tb_pedido_venda.pev_sup' +
        'ervisor = supervisor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_colaborador on (tb_pedido_venda.pev_empres' +
        'a = tb_colaborador.col_empresa) and (tb_pedido_venda.pev_separad' +
        'or = tb_colaborador.col_id)'
      
        '   left outer join tb_tecnico on (tb_pedido_venda.pev_empresa = ' +
        'tb_tecnico.tec_empresa) and (tb_pedido_venda.pev_cod_tecnico = t' +
        'b_tecnico.tec_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status in ('#39'A'#39', '#39'O'#39'))'
      '   and '
      '      (coalesce(tb_pedido_venda.pev_origem, '#39'NFE'#39') <> '#39'NFCE'#39')'
      '   and'
      '      ('
      '        not exists'
      '           (select '#39#39' from tb_devolucao_pedido'
      
        '            where (tb_devolucao_pedido.dvp_empresa = tb_pedido_v' +
        'enda.pev_empresa) and'
      
        '                  (tb_devolucao_pedido.dvp_devolucao = :dev_id) ' +
        'and'
      
        '                  (tb_devolucao_pedido.dvp_pedido = tb_pedido_ve' +
        'nda.pev_id))'
      '       )'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 272
    Top = 397
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DEV_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqrySEL_PEDIDOSPEV_SELECIONADO: TStringField
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_PEDIDOSPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PEDIDOSPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PEDIDOSPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqrySEL_PEDIDOSPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqrySEL_PEDIDOSPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqrySEL_PEDIDOSPEV_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqrySEL_PEDIDOSPEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqrySEL_PEDIDOSPEV_USUARIO: TIntegerField
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqrySEL_PEDIDOSPEV_SUB_TOTAL: TBCDField
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_DESCONTO: TBCDField
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_ACRESCIMO: TBCDField
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_STATUS: TStringField
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqrySEL_PEDIDOSPEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_COMISSAO: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_COMISSAO_SUPERVISOR: TBCDField
      FieldName = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Origin = 'PEV_VALOR_COMISSAO_SUPERVISOR'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_COD_PED_CLIENTE: TStringField
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqrySEL_PEDIDOSPEV_COD_PED_VENDEDOR: TStringField
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqrySEL_PEDIDOSPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqrySEL_PEDIDOSPEV_DT_ENTREGA: TDateField
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqrySEL_PEDIDOSPEV_AJUSTE: TBCDField
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_COMISSAO: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_TIPO_FRETE: TIntegerField
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqrySEL_PEDIDOSPEV_TRANSPORTADOR: TIntegerField
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqrySEL_PEDIDOSPEV_DESTACAR_TRANSP: TStringField
      FieldName = 'PEV_DESTACAR_TRANSP'
      Origin = 'PEV_DESTACAR_TRANSP'
      Size = 1
    end
    object fdqrySEL_PEDIDOSPEV_LIMITE_CREDITO: TBCDField
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_LIMITE_DISPONIVEL: TBCDField
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_LIMITE_UTILIZADO: TBCDField
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_DT_SAIDA: TDateField
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqrySEL_PEDIDOSPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_METRAGEM_CUBICA: TBCDField
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqrySEL_PEDIDOSPEV_TOTAL_NOTA: TBCDField
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_NOTA_FISCAL: TIntegerField
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqrySEL_PEDIDOSPEV_RECEPCAO_PEDIDO: TIntegerField
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_RECEBIDO_CREDITO: TBCDField
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_IMPOSTO: TBCDField
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_TABELA_PRECO: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqrySEL_PEDIDOSPEV_ACRESC_DESC_NF: TStringField
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqrySEL_PEDIDOSPEV_TIPO_DESCONTO: TStringField
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqrySEL_PEDIDOSPEV_DESCONTO: TBCDField
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_DESC_RAT: TBCDField
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_CONFERENTE: TIntegerField
      FieldName = 'PEV_CONFERENTE'
      Origin = 'PEV_CONFERENTE'
    end
    object fdqrySEL_PEDIDOSPEV_EMBALADOR: TIntegerField
      FieldName = 'PEV_EMBALADOR'
      Origin = 'PEV_EMBALADOR'
    end
    object fdqrySEL_PEDIDOSPEV_PEDIDO_TABLET: TIntegerField
      FieldName = 'PEV_PEDIDO_TABLET'
      Origin = 'PEV_PEDIDO_TABLET'
    end
    object fdqrySEL_PEDIDOSPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqrySEL_PEDIDOSPEV_PLACA: TStringField
      FieldName = 'PEV_PLACA'
      Origin = 'PEV_PLACA'
      Size = 8
    end
    object fdqrySEL_PEDIDOSPEV_PLACA_UF: TStringField
      FieldName = 'PEV_PLACA_UF'
      Origin = 'PEV_PLACA_UF'
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_RNTRC: TStringField
      FieldName = 'PEV_RNTRC'
      Origin = 'PEV_RNTRC'
    end
    object fdqrySEL_PEDIDOSPEV_CARGA_ORDEM: TIntegerField
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqrySEL_PEDIDOSPEV_CAIXA: TIntegerField
      FieldName = 'PEV_CAIXA'
      Origin = 'PEV_CAIXA'
    end
    object fdqrySEL_PEDIDOSPEV_ORDEM_SERVICO: TIntegerField
      FieldName = 'PEV_ORDEM_SERVICO'
      Origin = 'PEV_ORDEM_SERVICO'
    end
    object fdqrySEL_PEDIDOSPEV_USUARIO_LIBERACAO: TIntegerField
      FieldName = 'PEV_USUARIO_LIBERACAO'
      Origin = 'PEV_USUARIO_LIBERACAO'
    end
    object fdqrySEL_PEDIDOSPEV_DT_LIBERACAO: TSQLTimeStampField
      FieldName = 'PEV_DT_LIBERACAO'
      Origin = 'PEV_DT_LIBERACAO'
    end
    object fdqrySEL_PEDIDOSPEV_SENHA_LIBERACAO: TIntegerField
      FieldName = 'PEV_SENHA_LIBERACAO'
      Origin = 'PEV_SENHA_LIBERACAO'
    end
    object fdqrySEL_PEDIDOSPEV_DT_CANCELAMENTO: TDateField
      FieldName = 'PEV_DT_CANCELAMENTO'
      Origin = 'PEV_DT_CANCELAMENTO'
    end
    object fdqrySEL_PEDIDOSPEV_DESP_ACESSORIA: TBCDField
      FieldName = 'PEV_DESP_ACESSORIA'
      Origin = 'PEV_DESP_ACESSORIA'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_TIPO_ACRESCIMO: TStringField
      FieldName = 'PEV_TIPO_ACRESCIMO'
      Origin = 'PEV_TIPO_ACRESCIMO'
      Size = 1
    end
    object fdqrySEL_PEDIDOSPEV_ACRESCIMO: TBCDField
      FieldName = 'PEV_ACRESCIMO'
      Origin = 'PEV_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_VALOR_CUSTO_MEDIO: TBCDField
      FieldName = 'PEV_VALOR_CUSTO_MEDIO'
      Origin = 'PEV_VALOR_CUSTO_MEDIO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_SALDO_FLEX: TBCDField
      FieldName = 'PEV_SALDO_FLEX'
      Origin = 'PEV_SALDO_FLEX'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_PRECO_VENDA_CUSTO: TStringField
      FieldName = 'PEV_PRECO_VENDA_CUSTO'
      Origin = 'PEV_PRECO_VENDA_CUSTO'
      Size = 1
    end
    object fdqrySEL_PEDIDOSPEV_CALCULO_DOLLAR_NET: TStringField
      FieldName = 'PEV_CALCULO_DOLLAR_NET'
      Origin = 'PEV_CALCULO_DOLLAR_NET'
      Size = 1
    end
    object fdqrySEL_PEDIDOSPEV_SUPERVISOR: TIntegerField
      FieldName = 'PEV_SUPERVISOR'
      Origin = 'PEV_SUPERVISOR'
    end
    object fdqrySEL_PEDIDOSPEV_RELATO_CLIENTE: TStringField
      FieldName = 'PEV_RELATO_CLIENTE'
      Origin = 'PEV_RELATO_CLIENTE'
      Size = 500
    end
    object fdqrySEL_PEDIDOSPEV_RELATO_TECNICO: TStringField
      FieldName = 'PEV_RELATO_TECNICO'
      Origin = 'PEV_RELATO_TECNICO'
      Size = 500
    end
    object fdqrySEL_PEDIDOSPEV_RSOCIAL_NOME: TStringField
      FieldName = 'PEV_RSOCIAL_NOME'
      Origin = 'PEV_RSOCIAL_NOME'
      Size = 100
    end
    object fdqrySEL_PEDIDOSPEV_FANTASIA_APELIDO: TStringField
      FieldName = 'PEV_FANTASIA_APELIDO'
      Origin = 'PEV_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqrySEL_PEDIDOSPEV_ENDERECO: TStringField
      FieldName = 'PEV_ENDERECO'
      Origin = 'PEV_ENDERECO'
      Size = 100
    end
    object fdqrySEL_PEDIDOSPEV_NUMERO: TStringField
      FieldName = 'PEV_NUMERO'
      Origin = 'PEV_NUMERO'
      Size = 10
    end
    object fdqrySEL_PEDIDOSPEV_BAIRRO: TStringField
      FieldName = 'PEV_BAIRRO'
      Origin = 'PEV_BAIRRO'
      Size = 50
    end
    object fdqrySEL_PEDIDOSPEV_CIDADE: TStringField
      FieldName = 'PEV_CIDADE'
      Origin = 'PEV_CIDADE'
      Size = 30
    end
    object fdqrySEL_PEDIDOSPEV_CNPJ_CPF: TStringField
      FieldName = 'PEV_CNPJ_CPF'
      Origin = 'PEV_CNPJ_CPF'
      Size = 14
    end
    object fdqrySEL_PEDIDOSPEV_IE_RG: TStringField
      FieldName = 'PEV_IE_RG'
      Origin = 'PEV_IE_RG'
      Size = 18
    end
    object fdqrySEL_PEDIDOSPEV_TELEFONE: TStringField
      FieldName = 'PEV_TELEFONE'
      Origin = 'PEV_TELEFONE'
    end
    object fdqrySEL_PEDIDOSPEV_UF: TStringField
      FieldName = 'PEV_UF'
      Origin = 'PEV_UF'
      Size = 2
    end
    object fdqrySEL_PEDIDOSPEV_CEP: TStringField
      FieldName = 'PEV_CEP'
      Origin = 'PEV_CEP'
      Size = 10
    end
    object fdqrySEL_PEDIDOSPEV_DT_EMBALAGEM: TDateField
      FieldName = 'PEV_DT_EMBALAGEM'
      Origin = 'PEV_DT_EMBALAGEM'
    end
    object fdqrySEL_PEDIDOSFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PEDIDOSVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PEDIDOSSUP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'SUP_RSOCIAL_NOME'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PEDIDOSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PEDIDOSNOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PEDIDOSNF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_PEDIDOSREG_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REG_ID'
      Origin = 'REG_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_PEDIDOSCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_PEDIDOSREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PEDIDOSCLIR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLIR_DESCRICAO'
      Origin = 'CLIR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_PEDIDOSCOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_PEDIDOSPEV_COD_TECNICO: TIntegerField
      FieldName = 'PEV_COD_TECNICO'
      Origin = 'PEV_COD_TECNICO'
    end
    object fdqrySEL_PEDIDOSTEC_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_APELIDO'
      Origin = 'TEC_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
end
