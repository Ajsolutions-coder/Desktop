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
      '    tb_devolucao.dev_orcamento,'
      '    tb_devolucao.dev_motivo,'
      '    tb_devolucao.dev_plano_contas,'
      '    tb_devolucao.dev_conta_credito,'
      '    tb_devolucao.dev_conta_custo,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_devolucao.dev_pedido,'
      '    case tb_devolucao.dev_origem when '#39'O'#39' then '#39'ORCAMENTO'#39
      '                                 when '#39'P'#39' then '#39'PEDIDO'#39
      '    end as dev_origem,'
      '    tb_devolucao.dev_gerar_credito,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_usuario.usu_nome,'
      '    tb_devolucao_motivo.devm_descricao'
      'from tb_devolucao'
      
        '   left outer join tb_cliente on (tb_devolucao.dev_cliente = tb_' +
        'cliente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_devolucao.dev_vendedor = t' +
        'b_vendedor.vdr_id)'
      
        '   left outer join tb_usuario on (tb_devolucao.dev_empresa = tb_' +
        'usuario.usu_id) and (tb_devolucao.dev_usuario = tb_usuario.usu_n' +
        'ome)'
      
        '   left outer join tb_devolucao_motivo on (tb_devolucao.dev_moti' +
        'vo = tb_devolucao_motivo.devm_id)'
      'where '
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   and '
      '      (tb_devolucao.dev_dt_emissao = :dev_dt_emissao)'
      '   )'
      'order by tb_devolucao.dev_id desc')
    Left = 88
    Top = 105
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
    object fdqryLISTA_DEVOLUCAOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome Fantasia Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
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
    object fdqryLISTA_DEVOLUCAODEVM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Motivo'
      FieldName = 'DEVM_DESCRICAO'
      Origin = 'DEVM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_DEVOLUCAODEV_EMPRESA: TIntegerField
      FieldName = 'DEV_EMPRESA'
      Origin = 'DEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEVOLUCAODEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEV_ID'
      Origin = 'DEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DEVOLUCAODEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'DEV_DT_EMISSAO'
      Origin = 'DEV_DT_EMISSAO'
    end
    object fdqryLISTA_DEVOLUCAODEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'DEV_CLIENTE'
      Origin = 'DEV_CLIENTE'
    end
    object fdqryLISTA_DEVOLUCAODEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'DEV_VENDEDOR'
      Origin = 'DEV_VENDEDOR'
    end
    object fdqryLISTA_DEVOLUCAODEV_TOTAL_DEVOLUCAO: TBCDField
      DisplayLabel = 'Total Devolvido'
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAODEV_USUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'DEV_USUARIO'
      Origin = 'DEV_USUARIO'
      Size = 10
    end
    object fdqryLISTA_DEVOLUCAODEV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'DEV_OBSERVACAO'
      Origin = 'DEV_OBSERVACAO'
    end
    object fdqryLISTA_DEVOLUCAODEV_PEDIDO: TIntegerField
      DisplayLabel = 'Pedido'
      FieldName = 'DEV_PEDIDO'
      Origin = 'DEV_PEDIDO'
    end
    object fdqryLISTA_DEVOLUCAODEV_GERAR_CREDITO: TStringField
      DisplayLabel = 'Gerar Cr'#233'dito'
      FieldName = 'DEV_GERAR_CREDITO'
      Origin = 'DEV_GERAR_CREDITO'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAODEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DEV_STATUS'
      Origin = 'DEV_STATUS'
      Size = 1
    end
    object fdqryLISTA_DEVOLUCAODEV_ORCAMENTO: TIntegerField
      DisplayLabel = 'Or'#231'amento'
      FieldName = 'DEV_ORCAMENTO'
      Origin = 'DEV_ORCAMENTO'
    end
    object fdqryLISTA_DEVOLUCAODEV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'DEV_ORIGEM'
      Origin = 'DEV_ORIGEM'
    end
    object fdqryLISTA_DEVOLUCAODEV_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'DEV_VALOR_COMISSAO'
      Origin = 'DEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_DEVOLUCAODEV_MOTIVO: TIntegerField
      DisplayLabel = 'Motivo'
      FieldName = 'DEV_MOTIVO'
      Origin = 'DEV_MOTIVO'
    end
    object fdqryLISTA_DEVOLUCAODEV_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'DEV_PLANO_CONTAS'
      Origin = 'DEV_PLANO_CONTAS'
    end
    object fdqryLISTA_DEVOLUCAODEV_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'DEV_CONTA_CREDITO'
      Origin = 'DEV_CONTA_CREDITO'
    end
    object fdqryLISTA_DEVOLUCAODEV_CONTA_CUSTO: TIntegerField
      DisplayLabel = 'Conta Custo'
      FieldName = 'DEV_CONTA_CUSTO'
      Origin = 'DEV_CONTA_CUSTO'
    end
    object fdqryLISTA_DEVOLUCAODEV_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'DEV_CARGA'
      Origin = 'DEV_CARGA'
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
    object fdqryLISTA_DEVOLUCAOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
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
      '    tb_devolucao.dev_conta_custo'
      'from tb_devolucao'
      'where '
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   and '
      '      (tb_devolucao.dev_id = :dev_id)'
      '   )')
    Left = 264
    Top = 105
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
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEV_ID'
      Origin = 'DEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DEVOLUCAODEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'DEV_DT_EMISSAO'
      Origin = 'DEV_DT_EMISSAO'
    end
    object fdqryTB_DEVOLUCAODEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'DEV_CLIENTE'
      Origin = 'DEV_CLIENTE'
    end
    object fdqryTB_DEVOLUCAODEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'DEV_VENDEDOR'
      Origin = 'DEV_VENDEDOR'
    end
    object fdqryTB_DEVOLUCAODEV_TOTAL_DEVOLUCAO: TBCDField
      DisplayLabel = 'Total Devolvido'
      FieldName = 'DEV_TOTAL_DEVOLUCAO'
      Origin = 'DEV_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_DEVOLUCAODEV_USUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'DEV_USUARIO'
      Origin = 'DEV_USUARIO'
      Size = 10
    end
    object fdqryTB_DEVOLUCAODEV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'DEV_OBSERVACAO'
      Origin = 'DEV_OBSERVACAO'
    end
    object fdqryTB_DEVOLUCAODEV_PEDIDO: TIntegerField
      DisplayLabel = 'Pedido'
      FieldName = 'DEV_PEDIDO'
      Origin = 'DEV_PEDIDO'
    end
    object fdqryTB_DEVOLUCAOFC_TOTAL_DEVOLUCAO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DEVOLUCAO'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_DEVOLUCAODEV_GERAR_CREDITO: TStringField
      DisplayLabel = 'Gerar Cr'#233'dito'
      FieldName = 'DEV_GERAR_CREDITO'
      Origin = 'DEV_GERAR_CREDITO'
      Size = 1
    end
    object fdqryTB_DEVOLUCAODEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'DEV_STATUS'
      Origin = 'DEV_STATUS'
      Size = 1
    end
    object fdqryTB_DEVOLUCAODEV_ORCAMENTO: TIntegerField
      DisplayLabel = 'Or'#231'amento'
      FieldName = 'DEV_ORCAMENTO'
      Origin = 'DEV_ORCAMENTO'
    end
    object fdqryTB_DEVOLUCAODEV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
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
      FieldKind = fkInternalCalc
      FieldName = 'FC_SALDO_FLEX'
    end
  end
  object dsLISTA_DEVOLUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEVOLUCAO
    Left = 88
    Top = 161
  end
  object dsTB_DEVOLUCAO: TDataSource
    DataSet = fdqryTB_DEVOLUCAO
    Left = 263
    Top = 160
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
      '    tb_devolucao_item.devi_codigo,'
      '    tb_devolucao_item.devi_descricao,'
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
      '    tb_devolucao_item.devi_selecionado'
      'from tb_devolucao_item'
      
        '   left outer join tb_produto on (tb_devolucao_item.devi_empresa' +
        ' = tb_produto.prd_empresa) and (tb_devolucao_item.devi_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_devolucao_item.devi_grade = t' +
        'b_grade.gra_id)'
      'where '
      '   ('
      '      (tb_devolucao_item.devi_empresa = :devi_empresa)'
      '   and '
      '      (tb_devolucao_item.devi_devolucao = :devi_devolucao)'
      '   )'
      'order by tb_devolucao_item.devi_sequencia desc')
    Left = 88
    Top = 224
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
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEVI_CODIGO'
      Origin = 'DEVI_CODIGO'
      Size = 60
    end
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Item'
      FieldName = 'DEVI_DESCRICAO'
      Origin = 'DEVI_DESCRICAO'
      Size = 120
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
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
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
    object fdqryLISTA_DEVOLUCAO_ITEMDEVI_FATOR_CONVERSAO: TStringField
      FieldName = 'DEVI_FATOR_CONVERSAO'
      Origin = 'DEVI_FATOR_CONVERSAO'
      Size = 1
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
      '    tb_devolucao_item.devi_codigo,'
      '    tb_devolucao_item.devi_descricao,'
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
      '    tb_devolucao_item.devi_grade,'
      '    tb_devolucao_item.devi_tipo_produto,'
      '    tb_devolucao_item.devi_sequencial_origem,'
      '    tb_devolucao_item.devi_selecionado'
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
    Top = 224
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
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'DEVI_VALOR_UNITARIO'
      Origin = 'DEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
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
    object fdqryTB_DEVOLUCAO_ITEMDEVI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Item'
      FieldName = 'DEVI_DESCRICAO'
      Origin = 'DEVI_DESCRICAO'
      Size = 120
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
    object fdqryTB_DEVOLUCAO_ITEMDEVI_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'DEVI_CODIGO'
      Origin = 'DEVI_CODIGO'
      Size = 60
    end
  end
  object dsLISTA_DEVOLUCAO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEVOLUCAO_ITEM
    Left = 88
    Top = 280
  end
  object dsTB_DEVOLUCAO_ITEM: TDataSource
    DataSet = fdqryTB_DEVOLUCAO_ITEM
    Left = 272
    Top = 280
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
      '    tb_pedido_venda.pev_plano_contas,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_natureza_operacao.nop_movimenta_estoque'
      'from tb_pedido_venda'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id = :pev_id)'
      '   )')
    Left = 472
    Top = 104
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
    object fdqryIMPORTAR_PEDIDO_VENDAPEV_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'PEV_PLANO_CONTAS'
      Origin = 'PEV_PLANO_CONTAS'
    end
  end
  object dsIMPORTAR_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryIMPORTAR_PEDIDO_VENDA
    Left = 472
    Top = 160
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
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_produto || '#39'.'#39' || tb_pedido_venda_item' +
        '_grade.pevg_grade'
      
        '                                                  else  tb_pedid' +
        'o_venda_item.pevi_produto'
      '    end as pevi_codigo,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_descricao || '#39' - '#39' || tb_grade.gra_des' +
        'cricao'
      
        '                                                  else  tb_pedid' +
        'o_venda_item.pevi_descricao'
      '    end as pevi_descricao,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        ' '
      
        '                                                        tb_pedid' +
        'o_venda_item_grade.pevg_quantidade - (select coalesce(SUM(tb_dev' +
        'olucao_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                                                ' +
        '                                 from tb_devolucao_item'
      
        '                                                                ' +
        '                                   left outer join tb_devolucao ' +
        'on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) a' +
        'nd (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id)'
      
        '                                                                ' +
        '                                 where '
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_empre' +
        'sa = :pevi_empresa)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_pedido = :p' +
        'evi_pedido_venda)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_seque' +
        'ncial_origem = tb_pedido_venda_item.pevi_sequencia)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_grade' +
        ' = tb_pedido_venda_item_grade.pevg_grade)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_status <> '#39 +
        'C'#39')'
      
        '                                                                ' +
        '                                  )'
      '                                                   else'
      
        '                                                        tb_pedid' +
        'o_venda_item.pevi_quantidade - (select coalesce(SUM(tb_devolucao' +
        '_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                                                ' +
        '                                 from tb_devolucao_item'
      
        '                                                                ' +
        '                                   left outer join tb_devolucao ' +
        'on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) a' +
        'nd (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id)'
      
        '                                                                ' +
        '                                 where '
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_empre' +
        'sa = :pevi_empresa)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_pedido = :p' +
        'evi_pedido_venda)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_seque' +
        'ncial_origem = tb_pedido_venda_item.pevi_sequencia)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_status <> '#39 +
        'C'#39')'
      
        '                                                                ' +
        '                                  )'
      '     end as quantidade,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'round((tb_pedido_venda_item_grade.pevg_total_geral / tb_pedido_v' +
        'enda_item_grade.pevg_quantidade) , 4)'
      
        '                                                   else round((t' +
        'b_pedido_venda_item.pevi_total_geral / tb_pedido_venda_item.pevi' +
        '_quantidade) , 4)'
      '    end as pevi_valor_unitario,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item_grade.pevg_total_geral'
      
        '                                             else tb_pedido_vend' +
        'a_item.pevi_total_geral'
      '    end  as pevi_total_geral,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item_grade.pevg_valor_desconto'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_valor_desconto'
      '    end as pevi_valor_desconto,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item_grade.pevg_valor_acrescimo'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_valor_acrescimo'
      '    end as pevi_valor_acrescimo,'
      '    tb_pedido_venda_item.pevi_valor_frete,'
      '    tb_pedido_venda_item.pevi_qtde_estoque,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_pedido_venda_item.pevi_sub_total,'
      '    tb_pedido_venda_item.pevi_valor_comissao,'
      '    tb_pedido_venda_item.pevi_desconto,'
      '    tb_pedido_venda_item.pevi_desc_rateado,'
      '    tb_pedido_venda_item.pevi_acrescimo,'
      '    tb_pedido_venda_item.pevi_acresc_rateado,'
      '    tb_pedido_venda_item.pevi_comissao,'
      '    tb_pedido_venda_item.pevi_frete,'
      '    tb_pedido_venda_item.pevi_fator_conversao,'
      '    tb_pedido_venda_item.pevi_qtde_conversao,'
      '    tb_pedido_venda_item.pevi_tipo_produto,'
      '    tb_pedido_venda_item.pevi_saldo_flex,'
      '    tb_pedido_venda_item.pevi_unitario_flex,'
      '    tb_pedido_venda_item.pevi_valor_unitario_nf,'
      '    tb_pedido_venda_item.pevi_valor_total_nf,'
      '    tb_pedido_venda_item.pevi_selecionado,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido   '
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   and'
      '      (tb_pedido_venda_item.pevi_sequencia = :pevi_sequencia)'
      '   and'
      
        '      (coalesce(tb_pedido_venda_item_grade.pevg_grade, 0) = :pev' +
        'i_grade)'
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia')
    Left = 472
    Top = 224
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
        Name = 'PEVI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PEVI_GRADE'
        DataType = ftInteger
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
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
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
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEVI_CODIGO'
      Origin = 'PEVI_CODIGO'
      Size = 23
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVG_GRADE: TIntegerField
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 183
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_TOTAL_GERAL: TBCDField
      FieldName = 'PEVI_TOTAL_GERAL'
      Origin = 'PEVI_TOTAL_GERAL'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_SALDO_FLEX: TBCDField
      FieldName = 'PEVI_SALDO_FLEX'
      Origin = 'PEVI_SALDO_FLEX'
      Precision = 18
    end
    object fdqryIMPORTAR_PEDIDO_VENDA_ITEMPEVI_UNITARIO_FLEX: TBCDField
      FieldName = 'PEVI_UNITARIO_FLEX'
      Origin = 'PEVI_UNITARIO_FLEX'
      Precision = 18
    end
  end
  object dsIMPORTAR_PEDIDO_VENDA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryIMPORTAR_PEDIDO_VENDA_ITEM
    Left = 472
    Top = 280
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
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      'where'
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_status <> '#39'C'#39')'
      '   and'
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 80
    Top = 360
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
    Left = 80
    Top = 416
  end
  object fdqryPESQUISA_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDevolucao
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_produto || '#39'.'#39' || tb_pedido_venda_item' +
        '_grade.pevg_grade'
      
        '                                                  else  tb_pedid' +
        'o_venda_item.pevi_produto'
      '    end as pevi_codigo,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_descricao || '#39' - '#39' || tb_grade.gra_des' +
        'cricao'
      
        '                                                  else  tb_pedid' +
        'o_venda_item.pevi_descricao'
      '    end as pevi_descricao,'
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_pedido_venda_item_grade.pevg_grade,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        ' '
      
        '                                                        tb_pedid' +
        'o_venda_item_grade.pevg_quantidade - (select coalesce(SUM(tb_dev' +
        'olucao_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                                                ' +
        '                                 from tb_devolucao_item'
      
        '                                                                ' +
        '                                   left outer join tb_devolucao ' +
        'on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) a' +
        'nd (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id)'
      
        '                                                                ' +
        '                                 where '
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_empre' +
        'sa = :pevi_empresa)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_pedido = :p' +
        'evi_pedido_venda)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_seque' +
        'ncial_origem = tb_pedido_venda_item.pevi_sequencia)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_grade' +
        ' = tb_pedido_venda_item_grade.pevg_grade)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_status <> '#39 +
        'C'#39')'
      
        '                                                                ' +
        '                                  )'
      '                                                   else'
      
        '                                                        tb_pedid' +
        'o_venda_item.pevi_quantidade - (select coalesce(SUM(tb_devolucao' +
        '_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                                                ' +
        '                                 from tb_devolucao_item'
      
        '                                                                ' +
        '                                   left outer join tb_devolucao ' +
        'on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) a' +
        'nd (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id)'
      
        '                                                                ' +
        '                                 where '
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_empre' +
        'sa = :pevi_empresa)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_pedido = :p' +
        'evi_pedido_venda)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_seque' +
        'ncial_origem = tb_pedido_venda_item.pevi_sequencia)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_status <> '#39 +
        'C'#39')'
      
        '                                                                ' +
        '                                  )'
      '     end as pevi_quantidade,'
      
        '         case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' ' +
        'then  '
      
        '                                                       (round((t' +
        'b_pedido_venda_item_grade.pevg_total_geral / tb_pedido_venda_ite' +
        'm_grade.pevg_quantidade) , 4) *'
      
        '                                                        cast(tb_' +
        'pedido_venda_item_grade.pevg_quantidade - (select coalesce(SUM(t' +
        'b_devolucao_item.devi_quantidade),0)'
      
        '                                                                ' +
        '                                 from tb_devolucao_item'
      
        '                                                                ' +
        '                                   left outer join tb_devolucao ' +
        'on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) a' +
        'nd (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id)'
      
        '                                                                ' +
        '                                 where '
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_empre' +
        'sa = :pevi_empresa)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_pedido = :p' +
        'evi_pedido_venda)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_seque' +
        'ncial_origem = tb_pedido_venda_item.pevi_sequencia)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_grade' +
        ' = tb_pedido_venda_item_grade.pevg_grade)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_status <> '#39 +
        'C'#39')'
      
        '                                                                ' +
        '                                  ) as numeric(15,4))'
      '                                                        )'
      '                                                   else'
      
        '                                                       (round((t' +
        'b_pedido_venda_item.pevi_total_geral / tb_pedido_venda_item.pevi' +
        '_quantidade) , 4) *'
      
        '                                                        cast(tb_' +
        'pedido_venda_item.pevi_quantidade - (select coalesce(SUM(tb_devo' +
        'lucao_item.devi_quantidade),0)'
      
        '                                                                ' +
        '                                 from tb_devolucao_item'
      
        '                                                                ' +
        '                                   left outer join tb_devolucao ' +
        'on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) a' +
        'nd (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id)'
      
        '                                                                ' +
        '                                 where '
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_empre' +
        'sa = :pevi_empresa)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_pedido = :p' +
        'evi_pedido_venda)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_seque' +
        'ncial_origem = tb_pedido_venda_item.pevi_sequencia)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_status <> '#39 +
        'C'#39')'
      
        '                                                                ' +
        '                                  ) as numeric(15, 4))'
      '                                                        )'
      '     end as pevi_total_geral,'
      ''
      
        '     case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then' +
        ' round((tb_pedido_venda_item_grade.pevg_total_geral / tb_pedido_' +
        'venda_item_grade.pevg_quantidade) , 4)'
      
        '                                                   else round((t' +
        'b_pedido_venda_item.pevi_total_geral / tb_pedido_venda_item.pevi' +
        '_quantidade) , 4)'
      '     end as pevi_valor_unitario,'
      ''
      '    tb_pedido_venda_item.pevi_comissao,'
      '    tb_pedido_venda_item.pevi_valor_comissao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_pedido_venda_item_grade on (tb_pedido_vend' +
        'a_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) a' +
        'nd (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda_ite' +
        'm_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_sequen' +
        'cia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item_grade.pevg_' +
        'grade = tb_grade.gra_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   and'
      
        '      ((case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' t' +
        'hen'
      
        '                                                 tb_pedido_venda' +
        '_item_grade.pevg_quantidade - (select coalesce(SUM(tb_devolucao_' +
        'item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                                                ' +
        '                                 from tb_devolucao_item'
      
        '                                                                ' +
        '                                   left outer join tb_devolucao ' +
        'on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) a' +
        'nd (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id)'
      
        '                                                                ' +
        '                                 where '
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_empre' +
        'sa = :pevi_empresa)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_pedido = :p' +
        'evi_pedido_venda)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_seque' +
        'ncial_origem = tb_pedido_venda_item.pevi_sequencia)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_grade' +
        ' = tb_pedido_venda_item_grade.pevg_grade)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_status <> '#39 +
        'C'#39')'
      
        '                                                                ' +
        '                                  )'
      '                                                   else'
      
        '                                                        tb_pedid' +
        'o_venda_item.pevi_quantidade - (select coalesce(SUM(tb_devolucao' +
        '_item.devi_quantidade),0) as QtdeDevolvida'
      
        '                                                                ' +
        '                                 from tb_devolucao_item'
      
        '                                                                ' +
        '                                   left outer join tb_devolucao ' +
        'on (tb_devolucao_item.devi_empresa = tb_devolucao.dev_empresa) a' +
        'nd (tb_devolucao_item.devi_devolucao = tb_devolucao.dev_id)'
      
        '                                                                ' +
        '                                 where '
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_empre' +
        'sa = :pevi_empresa)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_pedido = :p' +
        'evi_pedido_venda)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao_item.devi_seque' +
        'ncial_origem = tb_pedido_venda_item.pevi_sequencia)'
      
        '                                                                ' +
        '                                 and'
      
        '                                                                ' +
        '                                   (tb_devolucao.dev_status <> '#39 +
        'C'#39')'
      
        '                                                                ' +
        '                                  )'
      '       end ) > 0)'
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia')
    Left = 272
    Top = 360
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
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEVI_CODIGO'
      Origin = 'PEVI_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 183
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVG_GRADE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grade'
      FieldName = 'PEVG_GRADE'
      Origin = 'PEVG_GRADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vlr Unit'#225'rio'
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 10
    end
    object fdqryPESQUISA_PEDIDO_VENDA_ITEMPEVI_TOTAL_GERAL: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_TOTAL_GERAL'
      Origin = 'PEVI_TOTAL_GERAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 16
    end
  end
  object dsPESQUISA_PEDIDO_VENDA_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_PEDIDO_VENDA_ITEM
    Left = 272
    Top = 416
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
      
        '   left outer join tb_devolucao_motivo on (tb_devolucao.dev_moti' +
        'vo = tb_devolucao_motivo.devm_id)'
      
        '   left outer join tb_cliente on (tb_devolucao.dev_cliente = tb_' +
        'cliente.cli_id)'
      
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
    Left = 904
    Top = 104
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
      '    tb_produto.prd_descricao'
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
    Left = 904
    Top = 160
    ParamData = <
      item
        Name = 'DEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DEVI_DEVOLUCAO'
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
    object fdqryIMPRIMIR_DEVOLUCAO_ITEMDEVI_VALOR_UNITARIO: TBCDField
      FieldName = 'DEVI_VALOR_UNITARIO'
      Origin = 'DEVI_VALOR_UNITARIO'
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
      
        '   left outer join tb_devolucao_motivo on (tb_devolucao.dev_moti' +
        'vo = tb_devolucao_motivo.devm_id)'
      
        '   left outer join tb_cliente on (tb_devolucao.dev_cliente = tb_' +
        'cliente.cli_id)'
      
        '   left outer join tb_vendedor on (tb_devolucao.dev_vendedor = t' +
        'b_vendedor.vdr_id)'
      'where'
      '   ('
      '      (tb_devolucao.dev_empresa = :dev_empresa)'
      '   )'
      
        'order by devm_descricao, tb_devolucao.dev_dt_emissao, tb_devoluc' +
        'ao.dev_id')
    Left = 904
    Top = 224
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
      
        '   left outer join tb_cliente on (tb_orcamento.orc_cliente = tb_' +
        'cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id)'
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
    Left = 488
    Top = 360
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_ORCAMENTOORC_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Or'#231'amento'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORC_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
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
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_ORCAMENTOORC_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_ORCAMENTOORC_CIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'ORC_CIDADE'
      Origin = 'ORC_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 85
    end
    object fdqryPESQUISA_ORCAMENTOEST_SIGLA: TStringField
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
    Left = 488
    Top = 416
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
      
        '   left outer join tb_grade on (tb_orcamento_item.orci_grade = t' +
        'b_grade.gra_id)'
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
    Left = 680
    Top = 360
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
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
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
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPESQUISA_ORCAMENTO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_ORCAMENTO_ITEM
    Left = 680
    Top = 416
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
    Left = 696
    Top = 104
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
    Left = 696
    Top = 160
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
    Left = 696
    Top = 224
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
    Left = 696
    Top = 280
  end
end
