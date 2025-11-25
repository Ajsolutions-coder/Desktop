object DMCarga: TDMCarga
  OldCreateOrder = False
  Height = 542
  Width = 1140
  object fdtrnsCarga: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryLISTA_CARGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_carga.carg_empresa,'
      '    tb_carga.carg_status,'
      '    tb_carga.carg_descricao,'
      '    tb_carga.carg_id,'
      '    tb_carga.carg_dt_emissao,'
      '    tb_carga.carg_dt_faturamento,'
      '    tb_carga.carg_dt_lancamento,'
      '    tb_carga.carg_dt_saida,'
      '    tb_carga.carg_hora_saida,'
      '    tb_carga.carg_qtde_pedidos,'
      '    tb_carga.carg_usuario,'
      '    tb_carga.carg_valor_total,'
      '    tb_carga.carg_volumes,'
      '    tb_carga.carg_transportador,'
      '    tb_transportador.transp_rsocial_nome,'
      '    case tb_carga.carg_tipo_frete when '#39'0'#39' then '#39'EMITENTE'#39
      '                                  when '#39'1'#39' then '#39'DESTINAT'#193'RIO'#39
      '                                  when '#39'2'#39' then '#39'TERCEIROS'#39
      '                                  when '#39'9'#39' then '#39'SEM FRETE'#39
      '    end as carg_tipo_frete,'
      '    tb_carga.carg_metragem,'
      '    tb_carga.carg_peso_bruto,'
      '    tb_carga.carg_peso_liquido,'
      '    tb_carga.carg_placa,'
      '    tb_carga.carg_uf    '
      'from tb_carga  '
      
        '   left outer join tb_transportador on (tb_carga.carg_empresa = ' +
        'tb_transportador.transp_empresa) and (tb_carga.carg_transportado' +
        'r = tb_transportador.transp_id)   '
      'where '
      '   ('
      '     (tb_carga.carg_empresa = :carg_empresa)'
      '    and'
      '     (tb_carga.carg_status in ('#39'A'#39', '#39'P'#39'))'
      '   )'
      'order by tb_carga.carg_id desc')
    Left = 64
    Top = 83
    ParamData = <
      item
        Name = 'CARG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CARGACARG_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CARG_EMPRESA'
      Origin = 'CARG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGACARG_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Carga'
      FieldName = 'CARG_ID'
      Origin = 'CARG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGACARG_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CARG_DT_EMISSAO'
      Origin = 'CARG_DT_EMISSAO'
    end
    object fdqryLISTA_CARGACARG_DT_FATURAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'CARG_DT_FATURAMENTO'
      Origin = 'CARG_DT_FATURAMENTO'
    end
    object fdqryLISTA_CARGACARG_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'CARG_DT_LANCAMENTO'
      Origin = 'CARG_DT_LANCAMENTO'
    end
    object fdqryLISTA_CARGACARG_DT_SAIDA: TDateField
      DisplayLabel = 'Dt. Sa'#237'da'
      FieldName = 'CARG_DT_SAIDA'
      Origin = 'CARG_DT_SAIDA'
    end
    object fdqryLISTA_CARGACARG_HORA_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'CARG_HORA_SAIDA'
      Origin = 'CARG_HORA_SAIDA'
    end
    object fdqryLISTA_CARGACARG_QTDE_PEDIDOS: TIntegerField
      DisplayLabel = 'Qtde Pedidos'
      FieldName = 'CARG_QTDE_PEDIDOS'
      Origin = 'CARG_QTDE_PEDIDOS'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CARGACARG_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CARG_USUARIO'
      Origin = 'CARG_USUARIO'
    end
    object fdqryLISTA_CARGACARG_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CARG_VALOR_TOTAL'
      Origin = 'CARG_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGACARG_VOLUMES: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'CARG_VOLUMES'
      Origin = 'CARG_VOLUMES'
      DisplayFormat = ',0.00'
    end
    object fdqryLISTA_CARGACARG_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'CARG_TRANSPORTADOR'
      Origin = 'CARG_TRANSPORTADOR'
    end
    object fdqryLISTA_CARGATRANSP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Transportador'
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryLISTA_CARGACARG_METRAGEM: TBCDField
      DisplayLabel = 'Metragem'
      FieldName = 'CARG_METRAGEM'
      Origin = 'CARG_METRAGEM'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGACARG_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'CARG_PESO_BRUTO'
      Origin = 'CARG_PESO_BRUTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGACARG_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'CARG_PESO_LIQUIDO'
      Origin = 'CARG_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGACARG_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'CARG_PLACA'
      Origin = 'CARG_PLACA'
      Size = 8
    end
    object fdqryLISTA_CARGACARG_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CARG_UF'
      Origin = 'CARG_UF'
      Size = 2
    end
    object fdqryLISTA_CARGACARG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CARG_STATUS'
      Origin = 'CARG_STATUS'
      Size = 1
    end
    object fdqryLISTA_CARGACARG_TIPO_FRETE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Frete'
      FieldName = 'CARG_TIPO_FRETE'
      Origin = 'CARG_TIPO_FRETE'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
    object fdqryLISTA_CARGACARG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CARG_DESCRICAO'
      Origin = 'CARG_DESCRICAO'
      Size = 100
    end
  end
  object fdqryTB_CARGA: TFDQuery
    OnCalcFields = fdqryTB_CARGACalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_carga.carg_empresa,'
      '    tb_carga.carg_id,'
      '    tb_carga.carg_descricao,'
      '    tb_carga.carg_tipo,'
      '    tb_carga.carg_status,'
      '    tb_carga.carg_dt_emissao,'
      '    tb_carga.carg_dt_faturamento,'
      '    tb_carga.carg_dt_lancamento,'
      '    tb_carga.carg_dt_saida,'
      '    tb_carga.carg_hora_saida,'
      '    tb_carga.carg_qtde_pedidos,'
      '    tb_carga.carg_usuario,'
      '    tb_carga.carg_valor_total,'
      '    tb_carga.carg_volumes,'
      '    tb_carga.carg_transportador,'
      '    tb_carga.carg_metragem,'
      '    tb_carga.carg_peso_bruto,'
      '    tb_carga.carg_peso_liquido,'
      '    tb_carga.carg_placa,'
      '    tb_carga.carg_uf,'
      '    tb_carga.carg_rntrc, '
      '    tb_carga.carg_tipo_frete,'
      '    tb_carga.carg_ajudante,'
      '    tb_carga.carg_observacao,'
      '    tb_carga.carg_veiculo,'
      '    tb_carga.carg_km_litro,'
      '    tb_carga.carg_km_saida,'
      '    tb_carga.carg_km_chegada,'
      '    tb_carga.carg_km_gasto,'
      '    tb_carga.carg_dt_chegada,'
      '    tb_carga.carg_valor_prev,'
      '    tb_carga.carg_valor_gasto,'
      
        '    coalesce((tb_carga.carg_valor_prev - tb_carga.carg_valor_gas' +
        'to), 0) as carg_valor_restante,'
      '    tb_carga.carg_rec_dinheiro,'
      '    tb_carga.carg_rec_cheque,'
      '    tb_carga.carg_rec_cartao,'
      
        '    coalesce((tb_carga.carg_rec_dinheiro + tb_carga.carg_rec_che' +
        'que + tb_carga.carg_rec_cartao), 0) as carg_total_recebido,'
      '    tb_carga.carg_litros_gasto,'
      
        '    coalesce((tb_carga.carg_valor_total - tb_carga.carg_valor_ga' +
        'sto), 0) as carg_valor_liquido,'
      '    tb_carga.carg_informacoes_acerto'
      'from tb_carga'
      'where '
      '   ('
      '      (tb_carga.carg_empresa = :carg_empresa)'
      '   and'
      '      (tb_carga.carg_id = :carg_id)'
      '   )'
      'order by tb_carga.carg_id desc')
    Left = 217
    Top = 83
    ParamData = <
      item
        Name = 'CARG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARG_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CARGACARG_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CARG_EMPRESA'
      Origin = 'CARG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGACARG_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Carga'
      FieldName = 'CARG_ID'
      Origin = 'CARG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGACARG_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CARG_DT_EMISSAO'
      Origin = 'CARG_DT_EMISSAO'
    end
    object fdqryTB_CARGACARG_DT_FATURAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'CARG_DT_FATURAMENTO'
      Origin = 'CARG_DT_FATURAMENTO'
    end
    object fdqryTB_CARGACARG_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'CARG_DT_LANCAMENTO'
      Origin = 'CARG_DT_LANCAMENTO'
    end
    object fdqryTB_CARGACARG_DT_SAIDA: TDateField
      DisplayLabel = 'Dt. Sa'#237'da'
      FieldName = 'CARG_DT_SAIDA'
      Origin = 'CARG_DT_SAIDA'
    end
    object fdqryTB_CARGACARG_HORA_SAIDA: TTimeField
      DisplayLabel = 'Hora Sa'#237'da'
      FieldName = 'CARG_HORA_SAIDA'
      Origin = 'CARG_HORA_SAIDA'
    end
    object fdqryTB_CARGACARG_QTDE_PEDIDOS: TIntegerField
      DisplayLabel = 'Qtde Pedidos'
      FieldName = 'CARG_QTDE_PEDIDOS'
      Origin = 'CARG_QTDE_PEDIDOS'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_CARGACARG_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CARG_USUARIO'
      Origin = 'CARG_USUARIO'
    end
    object fdqryTB_CARGACARG_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CARG_VALOR_TOTAL'
      Origin = 'CARG_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_VOLUMES: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'CARG_VOLUMES'
      Origin = 'CARG_VOLUMES'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_CARGACARG_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'CARG_TRANSPORTADOR'
      Origin = 'CARG_TRANSPORTADOR'
    end
    object fdqryTB_CARGACARG_METRAGEM: TBCDField
      DisplayLabel = 'Metragem'
      FieldName = 'CARG_METRAGEM'
      Origin = 'CARG_METRAGEM'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'CARG_PESO_BRUTO'
      Origin = 'CARG_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'CARG_PESO_LIQUIDO'
      Origin = 'CARG_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'CARG_PLACA'
      Origin = 'CARG_PLACA'
      Size = 8
    end
    object fdqryTB_CARGACARG_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CARG_UF'
      Origin = 'CARG_UF'
      Size = 2
    end
    object fdqryTB_CARGACARG_TIPO_FRETE: TIntegerField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'CARG_TIPO_FRETE'
      Origin = 'CARG_TIPO_FRETE'
    end
    object fdqryTB_CARGACARG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CARG_STATUS'
      Origin = 'CARG_STATUS'
      Size = 1
    end
    object fdqryTB_CARGACARG_AJUDANTE: TStringField
      DisplayLabel = 'Nome Ajudante'
      FieldName = 'CARG_AJUDANTE'
      Origin = 'CARG_AJUDANTE'
      Size = 50
    end
    object fdqryTB_CARGAFC_VALOR_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_CARGAFC_QTDE_PEDIDOS: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_PEDIDOS'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_CARGAFC_VOLUMES: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VOLUMES'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_CARGAFC_METRAGEM: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_METRAGEM'
      DisplayFormat = ',0.00'
    end
    object fdqryTB_CARGAFC_PESO_BRUTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_BRUTO'
      DisplayFormat = ',0.0000'
    end
    object fdqryTB_CARGAFC_PESO_LIQUIDO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
    end
    object fdqryTB_CARGACARG_OBSERVACAO: TStringField
      FieldName = 'CARG_OBSERVACAO'
      Origin = 'CARG_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_CARGAFC_NOTAS_TRANSMITIDAS: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_NOTAS_TRANSMITIDAS'
    end
    object fdqryTB_CARGAFC_NOTAS_PENDENTES: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'FC_NOTAS_PENDENTES'
    end
    object fdqryTB_CARGACARG_VEICULO: TIntegerField
      DisplayLabel = 'Ve'#237'culo'
      FieldName = 'CARG_VEICULO'
      Origin = 'CARG_VEICULO'
    end
    object fdqryTB_CARGACARG_KM_SAIDA: TBCDField
      DisplayLabel = 'Km Sa'#237'da'
      FieldName = 'CARG_KM_SAIDA'
      Origin = 'CARG_KM_SAIDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_KM_CHEGADA: TBCDField
      DisplayLabel = 'Km Chegada'
      FieldName = 'CARG_KM_CHEGADA'
      Origin = 'CARG_KM_CHEGADA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_VALOR_PREV: TBCDField
      DisplayLabel = 'Valor Desp. Prev.'
      FieldName = 'CARG_VALOR_PREV'
      Origin = 'CARG_VALOR_PREV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_VALOR_GASTO: TBCDField
      DisplayLabel = 'Valor Desp. Gasto'
      FieldName = 'CARG_VALOR_GASTO'
      Origin = 'CARG_VALOR_GASTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_REC_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Rec. Dinheiro'
      FieldName = 'CARG_REC_DINHEIRO'
      Origin = 'CARG_REC_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_REC_CHEQUE: TBCDField
      DisplayLabel = 'Valor Rec. Cheque'
      FieldName = 'CARG_REC_CHEQUE'
      Origin = 'CARG_REC_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_REC_CARTAO: TBCDField
      DisplayLabel = 'Valor Rec. Cart'#227'o'
      FieldName = 'CARG_REC_CARTAO'
      Origin = 'CARG_REC_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_LITROS_GASTO: TBCDField
      DisplayLabel = 'Litros Gastos'
      FieldName = 'CARG_LITROS_GASTO'
      Origin = 'CARG_LITROS_GASTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_DT_CHEGADA: TDateField
      DisplayLabel = 'Dt. Chegada'
      FieldName = 'CARG_DT_CHEGADA'
      Origin = 'CARG_DT_CHEGADA'
    end
    object fdqryTB_CARGACARG_VALOR_RESTANTE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Restante'
      FieldName = 'CARG_VALOR_RESTANTE'
      Origin = 'CARG_VALOR_RESTANTE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_TOTAL_RECEBIDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Total Recebido'
      FieldName = 'CARG_TOTAL_RECEBIDO'
      Origin = 'CARG_TOTAL_RECEBIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_KM_LITRO: TBCDField
      DisplayLabel = 'Km Litro'
      FieldName = 'CARG_KM_LITRO'
      Origin = 'CARG_KM_LITRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_VALOR_LIQUIDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor L'#237'quido'
      FieldName = 'CARG_VALOR_LIQUIDO'
      Origin = 'CARG_VALOR_LIQUIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_KM_GASTO: TBCDField
      DisplayLabel = 'Km Gasto'
      FieldName = 'CARG_KM_GASTO'
      Origin = 'CARG_KM_GASTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARGACARG_INFORMACOES_ACERTO: TStringField
      DisplayLabel = 'Informa'#231#245'es do Acerto'
      FieldName = 'CARG_INFORMACOES_ACERTO'
      Origin = 'CARG_INFORMACOES_ACERTO'
      Size = 2000
    end
    object fdqryTB_CARGACARG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CARG_DESCRICAO'
      Origin = 'CARG_DESCRICAO'
      Size = 100
    end
    object fdqryTB_CARGACARG_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'CARG_RNTRC'
      Origin = 'CARG_RNTRC'
    end
    object fdqryTB_CARGACARG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CARG_TIPO'
      Origin = 'CARG_TIPO'
      Size = 10
    end
  end
  object dsLISTA_CARGA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CARGA
    Left = 64
    Top = 130
  end
  object dsTB_CARGA: TDataSource
    DataSet = fdqryTB_CARGA
    Left = 217
    Top = 130
  end
  object fdqryLISTA_CARGA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome,'
      '    tb_carga_item.cargi_empresa,'
      '    tb_carga_item.cargi_carga,'
      '    tb_carga_item.cargi_sequencia,'
      '    tb_carga_item.cargi_pedido,'
      '    tb_carga_item.cargi_ordem_entrega,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_regiao,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_especie_moeda,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_mensagem_alerta,'
      '    tb_regiao.reg_descricao,'
      '    (select first 1'
      '        coalesce(tb_pedido_venda_item.pevi_produto, 0)'
      '     from tb_pedido_venda_item'
      
        '     left outer join tb_produto on (tb_pedido_venda_item.pevi_em' +
        'presa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_p' +
        'roduto = tb_produto.prd_id)'
      '     where'
      '     ('
      
        '       (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_' +
        'empresa)'
      '      and '
      
        '       (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda' +
        '.pev_id)'
      '      and'
      
        '       ((select coalesce (produto_estoque, 0) from sp_produto_es' +
        'toque_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_ite' +
        'm.pevi_produto, current_date)) < tb_pedido_venda_item.pevi_qtde_' +
        'estoque )'
      
        '     ) order by tb_pedido_venda_item.pevi_sequencia) as produto_' +
        'negativo'
      'from tb_carga_item'
      
        '   left outer join tb_pedido_venda on (tb_carga_item.cargi_empre' +
        'sa = tb_pedido_venda.pev_empresa) and (tb_carga_item.cargi_pedid' +
        'o = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_carga_item.cargi_empresa = :cargi_empresa)'
      '   and '
      '      (tb_carga_item.cargi_carga = :cargi_carga)'
      '   )'
      
        'order by tb_carga_item.cargi_ordem_entrega, tb_carga_item.cargi_' +
        'sequencia')
    Left = 352
    Top = 83
    ParamData = <
      item
        Name = 'CARGI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARGI_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object dtfldLISTA_CARGA_ITEMPEV_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryLISTA_CARGA_ITEMEST_SIGLA: TStringField
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryLISTA_CARGA_ITEMCID_NOME: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryLISTA_CARGA_ITEMCARGI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CARGI_SEQUENCIA'
      Origin = 'CARGI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGA_ITEMCARGI_PEDIDO: TIntegerField
      DisplayLabel = 'C'#243'd. Pedido'
      FieldName = 'CARGI_PEDIDO'
      Origin = 'CARGI_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGA_ITEMVDR_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_CARGA_ITEMPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Pedido'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGA_ITEMPEV_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGA_ITEMPEV_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso Liq.'
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGA_ITEMPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_CARGA_ITEMPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
    end
    object fdqryLISTA_CARGA_ITEMCARGI_EMPRESA: TIntegerField
      FieldName = 'CARGI_EMPRESA'
      Origin = 'CARGI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGA_ITEMCARGI_CARGA: TIntegerField
      FieldName = 'CARGI_CARGA'
      Origin = 'CARGI_CARGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGA_ITEMCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_CARGA_ITEMPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryLISTA_CARGA_ITEMCLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_CARGA_ITEMPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryLISTA_CARGA_ITEMPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Size = 1
    end
    object fdqryLISTA_CARGA_ITEMPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGA_ITEMFPG_DESCRICAO: TStringField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CARGA_ITEMPEV_FORMA_PAGAMENTO: TIntegerField
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryLISTA_CARGA_ITEMPEV_COMISSAO: TBCDField
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGA_ITEMPEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_CARGA_ITEMPEV_MENSAGEM_ALERTA: TBlobField
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryLISTA_CARGA_ITEMPEV_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryLISTA_CARGA_ITEMPEV_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARGA_ITEMCARGI_ORDEM_ENTREGA: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'CARGI_ORDEM_ENTREGA'
      Origin = 'CARGI_ORDEM_ENTREGA'
    end
    object fdqryLISTA_CARGA_ITEMPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
    end
    object fdqryLISTA_CARGA_ITEMCLI_REGIAO: TIntegerField
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
    end
    object fdqryLISTA_CARGA_ITEMREG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CARGA_ITEMPRODUTO_NEGATIVO: TIntegerField
      DisplayLabel = 'Produto Negativo'
      FieldName = 'PRODUTO_NEGATIVO'
      Origin = 'PRODUTO_NEGATIVO'
    end
    object fdqryLISTA_CARGA_ITEMPEV_DT_ENTREGA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryLISTA_CARGA_ITEMFPG_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      Size = 2
    end
  end
  object fdqryTB_CARGA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_carga_item.cargi_empresa,'
      '    tb_carga_item.cargi_carga,'
      '    tb_carga_item.cargi_pedido,'
      '    tb_carga_item.cargi_sequencia,'
      '    tb_carga_item.cargi_ordem_entrega'
      'from tb_carga_item'
      'where '
      '   ('
      '      (tb_carga_item.cargi_empresa = :cargi_empresa)'
      '   and '
      '      (tb_carga_item.cargi_carga = :cargi_carga)'
      '   and '
      '      (tb_carga_item.cargi_sequencia = :cargi_sequencia)'
      '   )')
    Left = 487
    Top = 83
    ParamData = <
      item
        Name = 'CARGI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARGI_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CARGI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CARGA_ITEMCARGI_EMPRESA: TIntegerField
      FieldName = 'CARGI_EMPRESA'
      Origin = 'CARGI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGA_ITEMCARGI_CARGA: TIntegerField
      FieldName = 'CARGI_CARGA'
      Origin = 'CARGI_CARGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGA_ITEMCARGI_PEDIDO: TIntegerField
      FieldName = 'CARGI_PEDIDO'
      Origin = 'CARGI_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGA_ITEMCARGI_SEQUENCIA: TIntegerField
      FieldName = 'CARGI_SEQUENCIA'
      Origin = 'CARGI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGA_ITEMCARGI_ORDEM_ENTREGA: TIntegerField
      DisplayLabel = 'Ordem Entrega'
      FieldName = 'CARGI_ORDEM_ENTREGA'
      Origin = 'CARGI_ORDEM_ENTREGA'
    end
  end
  object dsLISTA_CARGA_ITEM: TDataSource
    DataSet = fdqryLISTA_CARGA_ITEM
    Left = 352
    Top = 130
  end
  object dsTB_CARGA_ITEM: TDataSource
    DataSet = fdqryTB_CARGA_ITEM
    Left = 487
    Top = 130
  end
  object rdprntCarga: TRDprint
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
    OpcoesPreview.CaptionPreview = 'Rdprint Preview'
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
    CaptionSetup = 'Rdprint Setup'
    TitulodoRelatorio = 'Gerado por RDprint'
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
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprntCargaNewPage
    Left = 217
    Top = 32
  end
  object fdqryTB_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_natureza_operacao,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_dt_lancamento,'
      '    tb_pedido_venda.pev_usuario,'
      '    tb_pedido_venda.pev_sub_total,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_valor_desconto,'
      '    tb_pedido_venda.pev_valor_acrescimo,'
      '    tb_pedido_venda.pev_valor_imposto,'
      '    tb_pedido_venda.pev_status,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_pedido_venda.pev_qtde_itens,'
      '    tb_pedido_venda.pev_valor_comissao,'
      '    tb_pedido_venda.pev_cod_ped_cliente,'
      '    tb_pedido_venda.pev_cod_ped_vendedor,'
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_dt_saida,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_pedido_venda.pev_comissao,'
      '    tb_pedido_venda.pev_tipo_frete,'
      '    tb_pedido_venda.pev_transportador,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_mensagem_alerta,'
      '    tb_pedido_venda.pev_limite_credito,'
      '    tb_pedido_venda.pev_limite_disponivel,'
      '    tb_pedido_venda.pev_limite_utilizado,'
      '    tb_pedido_venda.pev_total_nota,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_recepcao_pedido,'
      '    tb_pedido_venda.pev_valor_receber_avista,'
      '    tb_pedido_venda.pev_valor_receber_aprazo,'
      '    tb_pedido_venda.pev_valor_recebido_dinheiro,'
      '    tb_pedido_venda.pev_valor_recebido_cartao,'
      '    tb_pedido_venda.pev_valor_recebido_cheque,'
      '    tb_pedido_venda.pev_valor_recebido_credito,'
      '    tb_pedido_venda.pev_tabela_preco,'
      '    tb_pedido_venda.pev_acresc_desc_nf,'
      '    tb_pedido_venda.pev_tipo_desconto,'
      '    tb_pedido_venda.pev_desconto,'
      '    tb_pedido_venda.pev_valor_desc_rat,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_valor_total_recebido,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_complemento,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_fantasia_apelido'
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
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id = :pev_id)'
      '   )')
    Left = 217
    Top = 175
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
    object fdqryTB_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'PEV_DT_LANCAMENTO'
      Origin = 'PEV_DT_LANCAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'PEV_USUARIO'
      Origin = 'PEV_USUARIO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEV_SUB_TOTAL'
      Origin = 'PEV_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Total Desconto'
      FieldName = 'PEV_VALOR_DESCONTO'
      Origin = 'PEV_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Total Acr'#233'scimo'
      FieldName = 'PEV_VALOR_ACRESCIMO'
      Origin = 'PEV_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PEV_STATUS'
      Origin = 'PEV_STATUS'
      Required = True
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_QTDE_ITENS: TIntegerField
      DisplayLabel = 'Qtde Itens'
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEV_VALOR_COMISSAO'
      Origin = 'PEV_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_PED_CLIENTE: TStringField
      DisplayLabel = 'C'#243'd.Ped. Cliente'
      FieldName = 'PEV_COD_PED_CLIENTE'
      Origin = 'PEV_COD_PED_CLIENTE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_COD_PED_VENDEDOR: TStringField
      DisplayLabel = 'C'#243'd.Ped. Vendedor'
      FieldName = 'PEV_COD_PED_VENDEDOR'
      Origin = 'PEV_COD_PED_VENDEDOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_FATURAMENTO: TDateField
      DisplayLabel = 'Data Faturamento'
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_ENTREGA: TDateField
      DisplayLabel = 'Data Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste (%)'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'PEV_COMISSAO'
      Origin = 'PEV_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_FRETE: TIntegerField
      DisplayLabel = 'Tipo Frete'
      FieldName = 'PEV_TIPO_FRETE'
      Origin = 'PEV_TIPO_FRETE'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TRANSPORTADOR: TIntegerField
      DisplayLabel = 'Transportador'
      FieldName = 'PEV_TRANSPORTADOR'
      Origin = 'PEV_TRANSPORTADOR'
    end
    object fdqryTB_PEDIDO_VENDAPEV_MENSAGEM_ALERTA: TBlobField
      DisplayLabel = 'Mensagem Alerta'
      FieldName = 'PEV_MENSAGEM_ALERTA'
      Origin = 'PEV_MENSAGEM_ALERTA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite de Cr'#233'dito'
      FieldName = 'PEV_LIMITE_CREDITO'
      Origin = 'PEV_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_DISPONIVEL: TBCDField
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'PEV_LIMITE_DISPONIVEL'
      Origin = 'PEV_LIMITE_DISPONIVEL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_LIMITE_UTILIZADO: TBCDField
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'PEV_LIMITE_UTILIZADO'
      Origin = 'PEV_LIMITE_UTILIZADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_DT_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'PEV_DT_SAIDA'
      Origin = 'PEV_DT_SAIDA'
    end
    object fdqryTB_PEDIDO_VENDAPEV_TOTAL_NOTA: TBCDField
      DisplayLabel = 'Total Nota'
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
    end
    object fdqryTB_PEDIDO_VENDAPEV_RECEPCAO_PEDIDO: TIntegerField
      DisplayLabel = 'Rec. Pedido'
      FieldName = 'PEV_RECEPCAO_PEDIDO'
      Origin = 'PEV_RECEPCAO_PEDIDO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_AVISTA: TBCDField
      DisplayLabel = 'Valor Receber '#224' Vista'
      FieldName = 'PEV_VALOR_RECEBER_AVISTA'
      Origin = 'PEV_VALOR_RECEBER_AVISTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBER_APRAZO: TBCDField
      DisplayLabel = 'Valor Receber '#224' Prazo'
      FieldName = 'PEV_VALOR_RECEBER_APRAZO'
      Origin = 'PEV_VALOR_RECEBER_APRAZO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Recebido Dinheiro'
      FieldName = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'PEV_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Recebido Cart'#227'o'
      FieldName = 'PEV_VALOR_RECEBIDO_CARTAO'
      Origin = 'PEV_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CHEQUE: TBCDField
      DisplayLabel = 'Valor Recebido Cheque'
      FieldName = 'PEV_VALOR_RECEBIDO_CHEQUE'
      Origin = 'PEV_VALOR_RECEBIDO_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_RECEBIDO_CREDITO: TBCDField
      DisplayLabel = 'Valor Recebido Cr'#233'dito'
      FieldName = 'PEV_VALOR_RECEBIDO_CREDITO'
      Origin = 'PEV_VALOR_RECEBIDO_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_TOTAL_RECEBIDO: TBCDField
      DisplayLabel = 'Valor Total Recebido'
      FieldName = 'PEV_VALOR_TOTAL_RECEBIDO'
      Origin = 'PEV_VALOR_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'PEV_NATUREZA_OPERACAO'
      Origin = 'PEV_NATUREZA_OPERACAO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_IMPOSTO: TBCDField
      DisplayLabel = 'Valor Imposto'
      FieldName = 'PEV_VALOR_IMPOSTO'
      Origin = 'PEV_VALOR_IMPOSTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_TABELA_PRECO: TIntegerField
      FieldName = 'PEV_TABELA_PRECO'
      Origin = 'PEV_TABELA_PRECO'
    end
    object fdqryTB_PEDIDO_VENDAPEV_ACRESC_DESC_NF: TStringField
      DisplayLabel = 'Destaca Acr'#233'sc/Desc NF'
      FieldName = 'PEV_ACRESC_DESC_NF'
      Origin = 'PEV_ACRESC_DESC_NF'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_TIPO_DESCONTO: TStringField
      DisplayLabel = 'Tipo Desconto'
      FieldName = 'PEV_TIPO_DESCONTO'
      Origin = 'PEV_TIPO_DESCONTO'
      Size = 1
    end
    object fdqryTB_PEDIDO_VENDAPEV_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PEV_DESCONTO'
      Origin = 'PEV_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_VALOR_DESC_RAT: TBCDField
      DisplayLabel = 'Valor Desc. Rateado'
      FieldName = 'PEV_VALOR_DESC_RAT'
      Origin = 'PEV_VALOR_DESC_RAT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDACLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDACLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDACLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_PEDIDO_VENDACLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_PEDIDO_VENDACLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_PEDIDO_VENDACLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_PEDIDO_VENDACID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_PEDIDO_VENDAEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryTB_PEDIDO_VENDAVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsTB_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_PEDIDO_VENDA
    Left = 217
    Top = 223
  end
  object fdqryIMPRIMIR_CARGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_carga.carg_empresa,'
      '    tb_carga.carg_status,'
      '    tb_carga.carg_id,'
      '    tb_carga.carg_ajudante,'
      '    tb_carga.carg_descricao,'
      '    tb_carga.carg_dt_emissao,'
      '    tb_carga.carg_dt_faturamento,'
      '    tb_carga.carg_dt_lancamento,'
      '    tb_carga.carg_dt_saida,'
      '    tb_carga.carg_hora_saida,'
      '    tb_carga.carg_qtde_pedidos,'
      '    tb_carga.carg_usuario,'
      '    tb_carga.carg_valor_total,'
      '    tb_carga.carg_volumes,'
      '    tb_carga.carg_transportador,'
      '    tb_transportador.transp_rsocial_nome,'
      '    case tb_carga.carg_tipo_frete when '#39'0'#39' then '#39'EMITENTE'#39
      '                                  when '#39'1'#39' then '#39'DESTINAT'#193'RIO'#39
      '                                  when '#39'2'#39' then '#39'TERCEIROS'#39
      '                                  when '#39'9'#39' then '#39'SEM FRETE'#39
      '    end as carg_tipo_frete,'
      '    tb_carga.carg_metragem,'
      '    tb_carga.carg_peso_bruto,'
      '    tb_carga.carg_peso_liquido,'
      '    tb_carga.carg_placa,'
      '    tb_carga.carg_uf,'
      '    tb_carga.carg_observacao,'
      '    tb_veiculo.vei_descricao,'
      '    tb_veiculo.vei_placa,'
      '    tb_carga.carg_veiculo'
      'from tb_carga'
      
        '   left outer join tb_transportador on (tb_carga.carg_empresa = ' +
        'tb_transportador.transp_empresa) and (tb_carga.carg_transportado' +
        'r = tb_transportador.transp_id)'
      
        '   left outer join tb_veiculo on (tb_carga.carg_empresa = tb_vei' +
        'culo.vei_empresa) and (tb_carga.carg_veiculo = tb_veiculo.vei_id' +
        ')'
      'where  '
      '   ('
      '      (tb_carga.carg_empresa = :carg_empresa)'
      '    and'
      '     (tb_carga.carg_id = :carg_id)'
      '   )')
    Left = 819
    Top = 32
    ParamData = <
      item
        Name = 'CARG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARG_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_CARGACARG_EMPRESA: TIntegerField
      FieldName = 'CARG_EMPRESA'
      Origin = 'CARG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGACARG_STATUS: TStringField
      FieldName = 'CARG_STATUS'
      Origin = 'CARG_STATUS'
      Size = 1
    end
    object fdqryIMPRIMIR_CARGACARG_ID: TIntegerField
      FieldName = 'CARG_ID'
      Origin = 'CARG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGACARG_DT_EMISSAO: TDateField
      FieldName = 'CARG_DT_EMISSAO'
      Origin = 'CARG_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_CARGACARG_DT_FATURAMENTO: TSQLTimeStampField
      FieldName = 'CARG_DT_FATURAMENTO'
      Origin = 'CARG_DT_FATURAMENTO'
    end
    object fdqryIMPRIMIR_CARGACARG_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CARG_DT_LANCAMENTO'
      Origin = 'CARG_DT_LANCAMENTO'
    end
    object fdqryIMPRIMIR_CARGACARG_DT_SAIDA: TDateField
      FieldName = 'CARG_DT_SAIDA'
      Origin = 'CARG_DT_SAIDA'
    end
    object fdqryIMPRIMIR_CARGACARG_HORA_SAIDA: TTimeField
      FieldName = 'CARG_HORA_SAIDA'
      Origin = 'CARG_HORA_SAIDA'
    end
    object fdqryIMPRIMIR_CARGACARG_QTDE_PEDIDOS: TIntegerField
      FieldName = 'CARG_QTDE_PEDIDOS'
      Origin = 'CARG_QTDE_PEDIDOS'
    end
    object fdqryIMPRIMIR_CARGACARG_USUARIO: TIntegerField
      FieldName = 'CARG_USUARIO'
      Origin = 'CARG_USUARIO'
    end
    object fdqryIMPRIMIR_CARGACARG_VALOR_TOTAL: TBCDField
      FieldName = 'CARG_VALOR_TOTAL'
      Origin = 'CARG_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGACARG_VOLUMES: TIntegerField
      FieldName = 'CARG_VOLUMES'
      Origin = 'CARG_VOLUMES'
    end
    object fdqryIMPRIMIR_CARGACARG_TRANSPORTADOR: TIntegerField
      FieldName = 'CARG_TRANSPORTADOR'
      Origin = 'CARG_TRANSPORTADOR'
    end
    object fdqryIMPRIMIR_CARGATRANSP_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryIMPRIMIR_CARGACARG_TIPO_FRETE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CARG_TIPO_FRETE'
      Origin = 'CARG_TIPO_FRETE'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
    object fdqryIMPRIMIR_CARGACARG_METRAGEM: TBCDField
      FieldName = 'CARG_METRAGEM'
      Origin = 'CARG_METRAGEM'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGACARG_PESO_BRUTO: TBCDField
      FieldName = 'CARG_PESO_BRUTO'
      Origin = 'CARG_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGACARG_PESO_LIQUIDO: TBCDField
      FieldName = 'CARG_PESO_LIQUIDO'
      Origin = 'CARG_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGACARG_PLACA: TStringField
      FieldName = 'CARG_PLACA'
      Origin = 'CARG_PLACA'
      Size = 8
    end
    object fdqryIMPRIMIR_CARGACARG_UF: TStringField
      FieldName = 'CARG_UF'
      Origin = 'CARG_UF'
      Size = 2
    end
    object fdqryIMPRIMIR_CARGACARG_AJUDANTE: TStringField
      FieldName = 'CARG_AJUDANTE'
      Origin = 'CARG_AJUDANTE'
      Size = 50
    end
    object fdqryIMPRIMIR_CARGACARG_OBSERVACAO: TStringField
      FieldName = 'CARG_OBSERVACAO'
      Origin = 'CARG_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMPRIMIR_CARGAVEI_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VEI_DESCRICAO'
      Origin = 'VEI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_CARGAVEI_PLACA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VEI_PLACA'
      Origin = 'VEI_PLACA'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryIMPRIMIR_CARGACARG_VEICULO: TIntegerField
      FieldName = 'CARG_VEICULO'
      Origin = 'CARG_VEICULO'
    end
    object fdqryIMPRIMIR_CARGACARG_DESCRICAO: TStringField
      FieldName = 'CARG_DESCRICAO'
      Origin = 'CARG_DESCRICAO'
      Size = 100
    end
  end
  object fdqryIMPRIMIR_CARGA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome,'
      '    tb_carga_item.cargi_empresa,'
      '    tb_carga_item.cargi_carga,'
      '    tb_carga_item.cargi_sequencia,'
      '    tb_carga_item.cargi_pedido,'
      '    tb_carga_item.cargi_ordem_entrega,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_cliente.cli_endereco,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_nota_fiscal.nf_numero'
      'from tb_carga_item'
      
        '   left outer join tb_pedido_venda on (tb_carga_item.cargi_empre' +
        'sa = tb_pedido_venda.pev_empresa) and (tb_carga_item.cargi_pedid' +
        'o = tb_pedido_venda.pev_id)'
      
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
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_carga_item.cargi_empresa = :cargi_empresa)'
      '   and '
      '      (tb_carga_item.cargi_carga = :cargi_carga)'
      '   )'
      
        'order by tb_carga_item.cargi_ordem_entrega, tb_cidade.cid_nome, ' +
        'tb_cliente.cli_rsocial_nome')
    Left = 819
    Top = 83
    ParamData = <
      item
        Name = 'CARGI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARGI_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_CARGA_ITEMPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
    end
    object fdqryIMPRIMIR_CARGA_ITEMPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_CARGA_ITEMPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryIMPRIMIR_CARGA_ITEMCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_ITEMEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ITEMCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryIMPRIMIR_CARGA_ITEMCARGI_EMPRESA: TIntegerField
      FieldName = 'CARGI_EMPRESA'
      Origin = 'CARGI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_ITEMCARGI_CARGA: TIntegerField
      FieldName = 'CARGI_CARGA'
      Origin = 'CARGI_CARGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_ITEMCARGI_SEQUENCIA: TIntegerField
      FieldName = 'CARGI_SEQUENCIA'
      Origin = 'CARGI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_ITEMCARGI_PEDIDO: TIntegerField
      FieldName = 'CARGI_PEDIDO'
      Origin = 'CARGI_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_ITEMPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ITEMPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ITEMPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ITEMPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryIMPRIMIR_CARGA_ITEMCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_ITEMPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryIMPRIMIR_CARGA_ITEMVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_ITEMFPG_DESCRICAO: TStringField
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_ITEMCARGI_ORDEM_ENTREGA: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'CARGI_ORDEM_ENTREGA'
      Origin = 'CARGI_ORDEM_ENTREGA'
    end
    object fdqryIMPRIMIR_CARGA_ITEMNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
  end
  object fdqryLISTA_NOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal.nf_selecionado, '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_pedido_venda,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_volume,'
      '    tb_nota_fiscal.nf_peso_liquido,'
      '    tb_nota_fiscal.nf_peso_bruto,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_forma_pagto,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_bc_ipi,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal_nfe.nfe_caminho_pdf,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      
        '    tb_cliente.cli_email                                        ' +
        '                '
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa) and'
      '      (tb_nota_fiscal.nf_carga = :nf_carga)'
      '   )'
      'order by tb_nota_fiscal.nf_id ')
    Left = 352
    Top = 175
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'NF_CARGA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryLISTA_NOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo '
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NOTA_FISCALNF_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'C'#243'd.Nat.Op'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_NOTA_FISCALNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_NOTA_FISCALNF_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso l'#237'quido'
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCALNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryLISTA_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho PDF'
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNFE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Mensagem de Retorno'
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryLISTA_NOTA_FISCALNFE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma de Emiss'#227'o'
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho XML'
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALCLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'E-mail Cliente'
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object dsLISTA_NOTA_FISCAL: TDataSource
    DataSet = fdqryLISTA_NOTA_FISCAL
    Left = 352
    Top = 223
  end
  object dsPESQUISA_PEDIDO_VENDA: TDataSource
    DataSet = fdqryPESQUISA_PEDIDO_VENDA
    Left = 64
    Top = 223
  end
  object fdqryPESQUISA_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_selecionado,'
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
      '   and '
      '      (tb_pedido_venda.pev_carga is null)'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 64
    Top = 175
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PEDIDO_VENDAPEV_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status '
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
    object fdqryPESQUISA_PEDIDO_VENDAPEV_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqryPESQUISA_PEDIDO_VENDAPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object fdqryVALORES_RECEBER: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '  tb_pedido_venda.pev_forma_pagamento,'
      '  tb_forma_pagto.fpg_descricao,'
      '  sum(tb_pedido_venda.pev_valor_total) as Valor_Total,'
      '  count(tb_pedido_venda.pev_id) as Qtde_Pedido'
      'from tb_pedido_venda'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      'where'
      '  (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '  and'
      '  (tb_pedido_venda.pev_carga = :pev_carga)'
      '  and'
      '  (tb_pedido_venda.pev_status = '#39'F'#39')'
      
        'group by tb_pedido_venda.pev_forma_pagamento, tb_forma_pagto.fpg' +
        '_descricao'
      'order by tb_forma_pagto.fpg_descricao')
    Left = 624
    Top = 83
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryVALORES_RECEBERPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqryVALORES_RECEBERFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryVALORES_RECEBERVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryVALORES_RECEBERQTDE_PEDIDO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Pedidos'
      FieldName = 'QTDE_PEDIDO'
      Origin = 'QTDE_PEDIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
  end
  object dsVALORES_RECEBER: TDataSource
    AutoEdit = False
    DataSet = fdqryVALORES_RECEBER
    Left = 624
    Top = 130
  end
  object fdqryIMPRIMIR_CARGA_PRODUTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_produto.prd_local, '
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    sum(tb_pedido_venda_item.pevi_quantidade) as Quantidade'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_empresa = tb' +
        '_prod_marca.pmar_empresa) and (tb_produto.prd_marca = tb_prod_ma' +
        'rca.pmar_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_carga = :pev_carga)'
      '   )'
      '   group by'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_produto.prd_local, '
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_grupo.pgru_descricao'
      
        '   order by tb_prod_grupo.pgru_descricao, tb_pedido_venda_item.p' +
        'evi_descricao')
    Left = 819
    Top = 175
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOSPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOSPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOSPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOSQUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOSPRD_LOCAL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Local'
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
  end
  object fdqrySELECIONAR_PEDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_selecionado,'
      '    tb_pedido_venda.pev_carga_ordem,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_dt_entrega,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_pedido_venda.pev_ajuste,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_regiao,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_regiao.reg_descricao,'
      '    (select first 1'
      '        coalesce(tb_pedido_venda_item.pevi_produto, 0)'
      '     from tb_pedido_venda_item'
      
        '     left outer join tb_produto on (tb_pedido_venda_item.pevi_em' +
        'presa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_p' +
        'roduto = tb_produto.prd_id)'
      '     where'
      '     ('
      
        '       (tb_pedido_venda_item.pevi_empresa = tb_pedido_venda.pev_' +
        'empresa)'
      '      and '
      
        '       (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda' +
        '.pev_id)'
      '      and'
      
        '       ((select coalesce (produto_estoque, 0) from sp_produto_es' +
        'toque_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_ite' +
        'm.pevi_produto, current_date)) < tb_pedido_venda_item.pevi_qtde_' +
        'estoque )'
      
        '     ) order by tb_pedido_venda_item.pevi_sequencia) as produto_' +
        'negativo'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'empresa = tb_natureza_operacao.nop_empresa) and (tb_pedido_venda' +
        '.pev_natureza_operacao = tb_natureza_operacao.nop_id)'
      ''
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '     (                                           '
      '       ((tb_pedido_venda.pev_status = '#39'A'#39')     '
      '       and                                         '
      '       (tb_pedido_venda.pev_carga is null))     '
      '      )'
      '   and                                      '
      '     (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '   and '
      '      (tb_cliente.cli_regiao = :cli_regiao)'
      '   and '
      '      (tb_cliente.cli_cidade = :cli_cidade)'
      '   and '
      
        '      (tb_pedido_venda.pev_dt_emissao between :data_inicial and ' +
        ':data_final)'
      '   )'
      '  order by tb_pedido_venda.pev_id')
    Left = 624
    Top = 175
    ParamData = <
      item
        Name = 'PEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLI_REGIAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLI_CIDADE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqrySELECIONAR_PEDIDOSPEV_EMPRESA: TIntegerField
      FieldName = 'PEV_EMPRESA'
      Origin = 'PEV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySELECIONAR_PEDIDOSPEV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySELECIONAR_PEDIDOSPEV_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqrySELECIONAR_PEDIDOSPEV_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqrySELECIONAR_PEDIDOSPEV_AJUSTE: TBCDField
      DisplayLabel = 'Ajuste'
      FieldName = 'PEV_AJUSTE'
      Origin = 'PEV_AJUSTE'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySELECIONAR_PEDIDOSPEV_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSPEV_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSPEV_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSPEV_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Metragem C'#250'bica'
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySELECIONAR_PEDIDOSPEV_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqrySELECIONAR_PEDIDOSCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Endere'#231'o '
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySELECIONAR_PEDIDOSCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySELECIONAR_PEDIDOSCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Complemento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySELECIONAR_PEDIDOSCLI_REGIAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Regi'#227'o'
      FieldName = 'CLI_REGIAO'
      Origin = 'CLI_REGIAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySELECIONAR_PEDIDOSPEV_VENDEDOR: TIntegerField
      DisplayLabel = 'Vendedor'
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqrySELECIONAR_PEDIDOSVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Forma Pagto'
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSPEV_FORMA_PAGAMENTO: TIntegerField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
    end
    object fdqrySELECIONAR_PEDIDOSREG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o '
      FieldName = 'REG_DESCRICAO'
      Origin = 'REG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSPEV_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEV_SELECIONADO'
      Origin = 'PEV_SELECIONADO'
      Size = 1
    end
    object fdqrySELECIONAR_PEDIDOSPEV_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'PEV_CARGA_ORDEM'
      Origin = 'PEV_CARGA_ORDEM'
    end
    object fdqrySELECIONAR_PEDIDOSPEV_CARGA: TIntegerField
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
    object fdqrySELECIONAR_PEDIDOSPRODUTO_NEGATIVO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produto Negativo'
      FieldName = 'PRODUTO_NEGATIVO'
      Origin = 'PRODUTO_NEGATIVO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySELECIONAR_PEDIDOSNOP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySELECIONAR_PEDIDOSPEV_DT_ENTREGA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Entrega'
      FieldName = 'PEV_DT_ENTREGA'
      Origin = 'PEV_DT_ENTREGA'
    end
  end
  object dsSELECIONAR_PEDIDOS: TDataSource
    DataSet = fdqrySELECIONAR_PEDIDOS
    Left = 624
    Top = 223
  end
  object fdqrySEL_PEDIDO_VENDA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_produto.prd_descricao,'
      '    tb_grade.gra_descricao,'
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_quantidade,'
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
      '    tb_pedido_venda_item.pevi_selecionado,'
      '    tb_pedido_venda_item.pevi_peso_bruto,'
      '    tb_pedido_venda_item.pevi_peso_liquido,'
      '    tb_pedido_venda_item.pevi_metragem,'
      
        '   (select coalesce (produto_estoque, 0) from sp_produto_estoque' +
        '_nf (tb_pedido_venda_item.pevi_empresa, tb_pedido_venda_item.pev' +
        'i_produto, current_date)) as estoque_nf'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item.pevi_empres' +
        'a = tb_grade.gra_empresa) and (tb_pedido_venda_item.pevi_grade =' +
        ' tb_grade.gra_id)'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_empresa = ' +
        'tb_cliente.cli_empresa) and (tb_pedido_venda.pev_cliente = tb_cl' +
        'iente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_empresa =' +
        ' tb_vendedor.vdr_empresa) and (tb_pedido_venda.pev_vendedor = tb' +
        '_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '     and '
      '     (                                           '
      '       ((tb_pedido_venda.pev_status = '#39'A'#39')     '
      '       and                                         '
      '       (tb_pedido_venda.pev_carga is null))     '
      '      )'
      '   and                                      '
      '     (tb_pedido_venda.pev_vendedor = :pev_vendedor)'
      '   and '
      '      (tb_cliente.cli_regiao = :cli_regiao)'
      '   and '
      '      (tb_cliente.cli_cidade = :cli_cidade)'
      '   and '
      
        '      (tb_pedido_venda.pev_dt_emissao between :data_inicial and ' +
        ':data_final)'
      '   )'
      
        'order by tb_pedido_venda_item.pevi_pedido_venda, tb_pedido_venda' +
        '_item.pevi_sequencia ')
    Left = 624
    Top = 270
    ParamData = <
      item
        Name = 'PEVI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEV_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLI_REGIAO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CLI_CIDADE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqrySEL_PEDIDO_VENDA_ITEMPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMGRA_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Grade'
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido de Venda'
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_UN_VENDA: TStringField
      DisplayLabel = 'UN'
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PEVI_VALOR_UNITARIO'
      Origin = 'PEVI_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'PEVI_VALOR_DESCONTO'
      Origin = 'PEVI_VALOR_DESCONTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_FRETE: TBCDField
      DisplayLabel = 'Valo Frete'
      FieldName = 'PEVI_VALOR_FRETE'
      Origin = 'PEVI_VALOR_FRETE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QTDE_ESTOQUE: TFMTBCDField
      DisplayLabel = 'Qtde Mov. Estoque'
      FieldName = 'PEVI_QTDE_ESTOQUE'
      Origin = 'PEVI_QTDE_ESTOQUE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_GRADE: TIntegerField
      DisplayLabel = 'Grade'
      FieldName = 'PEVI_GRADE'
      Origin = 'PEVI_GRADE'
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'PEVI_SUB_TOTAL'
      Origin = 'PEVI_SUB_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'PEVI_VALOR_COMISSAO'
      Origin = 'PEVI_VALOR_COMISSAO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o do Item'
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESCONTO: TBCDField
      DisplayLabel = 'Desconto(%)'
      FieldName = 'PEVI_DESCONTO'
      Origin = 'PEVI_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo(%)'
      FieldName = 'PEVI_ACRESCIMO'
      Origin = 'PEVI_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_FRETE: TBCDField
      DisplayLabel = 'Frete(%)'
      FieldName = 'PEVI_FRETE'
      Origin = 'PEVI_FRETE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'PEVI_VALOR_ACRESCIMO'
      Origin = 'PEVI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_COMISSAO: TBCDField
      DisplayLabel = 'Comiss'#227'o(%)'
      FieldName = 'PEVI_COMISSAO'
      Origin = 'PEVI_COMISSAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PEVI_FATOR_CONVERSAO'
      Origin = 'PEVI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Convers'#227'o'
      FieldName = 'PEVI_QTDE_CONVERSAO'
      Origin = 'PEVI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PEVI_TIPO_PRODUTO'
      Origin = 'PEVI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_UNITARIO_NF: TBCDField
      DisplayLabel = 'Valor Un NF-e'
      FieldName = 'PEVI_VALOR_UNITARIO_NF'
      Origin = 'PEVI_VALOR_UNITARIO_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_VALOR_TOTAL_NF: TBCDField
      DisplayLabel = 'Valor Total NF-e'
      FieldName = 'PEVI_VALOR_TOTAL_NF'
      Origin = 'PEVI_VALOR_TOTAL_NF'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'PEVI_SELECIONADO'
      Origin = 'PEVI_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMESTOQUE_NF: TBCDField
      DisplayLabel = 'Estoque Loja'
      FieldName = 'ESTOQUE_NF'
      Origin = 'ESTOQUE_NF'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_DESC_RATEADO: TBCDField
      DisplayLabel = 'Desc Rat'
      FieldName = 'PEVI_DESC_RATEADO'
      Origin = 'PEVI_DESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_ACRESC_RATEADO: TBCDField
      DisplayLabel = 'Acr'#233's Rat'
      FieldName = 'PEVI_ACRESC_RATEADO'
      Origin = 'PEVI_ACRESC_RATEADO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PESO_BRUTO: TBCDField
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 2
    end
  end
  object dsSEL_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqrySEL_PEDIDO_VENDA_ITEM
    Left = 624
    Top = 318
  end
  object fdqryIMPRIMIR_CARGA_ITEM_PROD: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_descricao,'
      '    tb_pedido_venda_item.pevi_empresa,'
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      '    tb_pedido_venda_item.pevi_sequencia,'
      '    tb_pedido_venda_item.pevi_produto,'
      '    tb_pedido_venda_item.pevi_quantidade,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      '    tb_pedido_venda_item.pevi_peso_bruto'
      'from tb_pedido_venda_item   '
      
        '  left outer join tb_produto on (tb_pedido_venda_item.pevi_empre' +
        'sa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_prod' +
        'uto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_pedido_venda = :pevi_pedido_ven' +
        'da)'
      '   )'
      'order by tb_pedido_venda_item.pevi_sequencia ')
    Left = 819
    Top = 130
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
    object fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_EMPRESA: TIntegerField
      FieldName = 'PEVI_EMPRESA'
      Origin = 'PEVI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_SEQUENCIA: TIntegerField
      FieldName = 'PEVI_SEQUENCIA'
      Origin = 'PEVI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_PRODUTO: TIntegerField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_QUANTIDADE: TFMTBCDField
      FieldName = 'PEVI_QUANTIDADE'
      Origin = 'PEVI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PRODPEVI_PESO_BRUTO: TBCDField
      FieldName = 'PEVI_PESO_BRUTO'
      Origin = 'PEVI_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstIMPRIMIR_CARGA_PEDIDOS: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_ID=PEV_ID'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'EST_SIGLA=EST_SIGLA'
      'CID_NOME=CID_NOME'
      'CARGI_EMPRESA=CARGI_EMPRESA'
      'CARGI_CARGA=CARGI_CARGA'
      'CARGI_SEQUENCIA=CARGI_SEQUENCIA'
      'CARGI_PEDIDO=CARGI_PEDIDO'
      'CARGI_ORDEM_ENTREGA=CARGI_ORDEM_ENTREGA'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'PEV_PESO_BRUTO=PEV_PESO_BRUTO'
      'PEV_PESO_LIQUIDO=PEV_PESO_LIQUIDO'
      'PEV_VOLUME=PEV_VOLUME'
      'CLI_ENDERECO=CLI_ENDERECO'
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'NF_NUMERO=NF_NUMERO')
    DataSet = fdqryIMPRIMIR_CARGA_PEDIDOS
    BCDToCurrency = False
    Left = 1010
    Top = 270
  end
  object frxCarga: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42546.445549166670000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '//  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '//  else'
      '//   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'procedure Memo24OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  mmFormaPgto.Text := IntToStr(<frxDBDatasetIMPRIMIR_CARGA_PGTO.' +
        '"PEV_FORMA_PAGAMENTO">)  + '#39' - '#39' + <frxDBDatasetIMPRIMIR_CARGA_P' +
        'GTO."FPG_DESCRICAO"> ;             '
      'end;'
      '      '
      'begin'
      ''
      'end.')
    Left = 1010
    Top = 411
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
      end
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
      end
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_PGTO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PGTO'
      end
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_RESUMO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_RESUMO'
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
        Name = 'vFormaPgto'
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
    object ImpressaoRomaneioUnibelle: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
      DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897637795275600000
        Top = 529.134200000000000000
        Width = 755.906000000000000000
        object Memo35: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 18.897637795275600000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 1.889763779527560000
          Width = 373.333333330000000000
          Height = 15.118120000000000000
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
          Left = 569.839209530000000000
          Top = 1.889763779527560000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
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
      end
      object Pedidos: TfrxMasterData
        FillType = ftBrush
        Height = 20.787401570000000000
        Top = 226.771800000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Top = 1.799628570000010000
          Width = 68.601422380000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."NF_NUMERO"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo19: TfrxMemoView
          Left = 71.238095240000000000
          Top = 1.799628570000040000
          Width = 332.170995720000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_CLIENTE">] - [<frxDBDa' +
              'tasetIMPRIMIR_CARGA_PEDIDOS."CLI_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo20: TfrxMemoView
          Left = 407.047619050000000000
          Top = 1.799628570000000000
          Width = 175.688002390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CID_NOME">] - [<frxDBDatas' +
              'etIMPRIMIR_CARGA_PEDIDOS."EST_SIGLA">]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
      end
      object Legendas_Relatorio: TfrxColumnHeader
        FillType = ftBrush
        Height = 20.787401570000000000
        Top = 143.622140000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Top = 1.889763780000010000
          Width = 68.601422380000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Nota Fiscal')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 71.238095240000000000
          Top = 1.889763780000010000
          Width = 332.170995720000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 407.047619050000000000
          Top = 1.889763780000000000
          Width = 175.688002390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cidade')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 586.095238100000000000
          Top = 2.092145710000000000
          Width = 88.758812390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 677.142857140000000000
          Top = 2.092145710000000000
          Width = 78.614173230000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor (R$)')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Pagamentos: TfrxDetailData
        FillType = ftBrush
        Height = 20.787401570000000000
        Top = 272.126160000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstIMPRIMIR_CARGA_PGTO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PGTO'
        Filter = 
          '<frxDBDatasetIMPRIMIR_CARGA_PGTO."PEV_ID">=<frxDBDatasetIMPRIMIR' +
          '_CARGA_PEDIDOS."PEV_ID">'
        RowCount = 0
        object Memo24: TfrxMemoView
          Left = 586.095238100000000000
          Top = 1.889763780000000000
          Width = 88.758812390000000000
          Height = 17.007874020000000000
          OnBeforePrint = 'Memo24OnBeforePrint'
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetIMPRIMIR_CARGA_PGTO."REC_DT_VENCIMENTO"] - [frxDBDa' +
              'tasetIMPRIMIR_CARGA_PGTO."REC_PRAZO"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo25: TfrxMemoView
          Left = 676.900978210000000000
          Top = 1.889763780000000000
          Width = 78.614173230000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PGTO."REC_VALOR"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
      end
      object Rodape_Pgto: TfrxFooter
        FillType = ftBrush
        Height = 20.787401570000000000
        Top = 317.480520000000000000
        Width = 755.906000000000000000
        object mmFormaPgto: TfrxMemoView
          Top = 1.927024760000000000
          Width = 413.763779530000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo23: TfrxMemoView
          Left = 586.095238100000000000
          Top = 1.927024760000000000
          Width = 88.758812390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total ==>')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo26: TfrxMemoView
          Left = 676.900978210000000000
          Top = 1.927024760000000000
          Width = 78.614173230000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetIMPRIMIR_CARGA_PGTO."REC_VALOR">,Pagamentos)]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        Height = 103.181102360000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo13: TfrxMemoView
          Left = 0.952380950000000000
          Top = 53.148101610000000000
          Width = 755.906000000000000000
          Height = 49.511811020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          Top = 1.911873810000000000
          Width = 200.840136670000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Romaneio de Carga')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 473.393862840000000000
          Top = 1.911873810000000000
          Width = 283.464518110000000000
          Height = 49.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Top = 55.164967170000000000
          Width = 532.380952370000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              'CARGA: [<frxDBDatasetIMPRIMIR_CARGA."CARG_ID">] - [<frxDBDataset' +
              'IMPRIMIR_CARGA."CARG_DESCRICAO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          Left = 534.601114290000000000
          Top = 55.164967170000000000
          Width = 222.257266660000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              'SAIDA: [<frxDBDatasetIMPRIMIR_CARGA."CARG_DT_SAIDA">] HORA: [<fr' +
              'xDBDatasetIMPRIMIR_CARGA."CARG_HORA_SAIDA">]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Top = 70.403062410000000000
          Width = 756.190476180000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              'TRANSPORTADOR: [<frxDBDatasetIMPRIMIR_CARGA."CARG_TRANSPORTADOR"' +
              '>] - [<frxDBDatasetIMPRIMIR_CARGA."TRANSP_RSOCIAL_NOME">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo14: TfrxMemoView
          Top = 85.641157650000000000
          Width = 404.694186180000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              'VEICULO: [<frxDBDatasetIMPRIMIR_CARGA."CARG_VEICULO">] - [<frxDB' +
              'DatasetIMPRIMIR_CARGA."VEI_DESCRICAO"> ]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 408.857142850000000000
          Top = 85.641157650000000000
          Width = 98.552256180000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'PLACA: [frxDBDatasetIMPRIMIR_CARGA."VEI_PLACA"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 510.714285710000000000
          Top = 85.641157650000000000
          Width = 245.953926180000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'AJUDANTE: [frxDBDatasetIMPRIMIR_CARGA."CARG_AJUDANTE"]')
          ParentFont = False
        end
      end
      object Resumo_Especie: TfrxMasterData
        FillType = ftBrush
        Height = 20.787401570000000000
        Top = 445.984540000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstIMPRIMIR_CARGA_RESUMO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_RESUMO'
        RowCount = 0
        object Memo33: TfrxMemoView
          Top = 1.889763780000000000
          Width = 150.678726190000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_RESUMO."FPG_ESPECIE_MOEDA"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo34: TfrxMemoView
          Left = 152.238095240000000000
          Top = 1.889763779527560000
          Width = 82.647186190000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_RESUMO."PEV_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 58.582677165354330000
        Top = 362.834880000000000000
        Width = 755.906000000000000000
        object Memo8: TfrxMemoView
          Top = 0.974643810000000000
          Width = 755.906000000000000000
          Height = 21.165354330000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Top = 41.144093330000000000
          Width = 235.086614170000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Top = 22.334569520000000000
          Width = 204.012059520000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Resumo do Romaneio')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Top = 39.144093330000000000
          Width = 135.560606190000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Esp'#233'cie Moeda')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 152.238095240000000000
          Top = 39.144093330000000000
          Width = 82.647186190000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor (R$)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Top = 3.007264730000000000
          Width = 58.522572390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Peso Bruto:')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo22: TfrxMemoView
          Left = 58.520025820000000000
          Top = 3.007264730000000000
          Width = 78.614173230000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_PESO_BRUTO"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo27: TfrxMemoView
          Left = 153.333333330000000000
          Top = 3.007264730000000000
          Width = 66.081632390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Peso Liquido:')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo28: TfrxMemoView
          Left = 218.900978200000000000
          Top = 3.007264730000000000
          Width = 78.614173230000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_PESO_LIQUIDO"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo29: TfrxMemoView
          Left = 677.853359160000000000
          Top = 3.007264730000000000
          Width = 78.614173230000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
      end
    end
  end
  object fdqryIMPRIMIR_CARGA_PEDIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_dt_emissao,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cidade.cid_nome,'
      '    tb_carga_item.cargi_empresa,'
      '    tb_carga_item.cargi_carga,'
      '    tb_carga_item.cargi_sequencia,'
      '    tb_carga_item.cargi_pedido,'
      '    tb_carga_item.cargi_ordem_entrega,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_cliente.cli_endereco,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_nota_fiscal.nf_numero'
      'from tb_carga_item'
      
        '   left outer join tb_pedido_venda on (tb_carga_item.cargi_empre' +
        'sa = tb_pedido_venda.pev_empresa) and (tb_carga_item.cargi_pedid' +
        'o = tb_pedido_venda.pev_id)'
      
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
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_carga_item.cargi_empresa = :cargi_empresa)'
      '   and '
      '      (tb_carga_item.cargi_carga = :cargi_carga)'
      '   )'
      
        'order by tb_carga_item.cargi_ordem_entrega, tb_cliente.cli_rsoci' +
        'al_nome')
    Left = 1011
    Top = 83
    ParamData = <
      item
        Name = 'CARGI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARGI_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_ID: TIntegerField
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_DT_EMISSAO: TDateField
      FieldName = 'PEV_DT_EMISSAO'
      Origin = 'PEV_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_CLIENTE: TIntegerField
      FieldName = 'PEV_CLIENTE'
      Origin = 'PEV_CLIENTE'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSEST_SIGLA: TStringField
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCID_NOME: TStringField
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      Size = 80
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_EMPRESA: TIntegerField
      FieldName = 'CARGI_EMPRESA'
      Origin = 'CARGI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_CARGA: TIntegerField
      FieldName = 'CARGI_CARGA'
      Origin = 'CARGI_CARGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_SEQUENCIA: TIntegerField
      FieldName = 'CARGI_SEQUENCIA'
      Origin = 'CARGI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_PEDIDO: TIntegerField
      FieldName = 'CARGI_PEDIDO'
      Origin = 'CARGI_PEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCARGI_ORDEM_ENTREGA: TIntegerField
      FieldName = 'CARGI_ORDEM_ENTREGA'
      Origin = 'CARGI_ORDEM_ENTREGA'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_VALOR_TOTAL: TBCDField
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_PESO_BRUTO: TBCDField
      FieldName = 'PEV_PESO_BRUTO'
      Origin = 'PEV_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_PESO_LIQUIDO: TBCDField
      FieldName = 'PEV_PESO_LIQUIDO'
      Origin = 'PEV_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_VOLUME: TIntegerField
      FieldName = 'PEV_VOLUME'
      Origin = 'PEV_VOLUME'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCLI_ENDERECO: TStringField
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_VENDEDOR: TIntegerField
      FieldName = 'PEV_VENDEDOR'
      Origin = 'PEV_VENDEDOR'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSFPG_DESCRICAO: TStringField
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
  end
  object frxdbdtstIMPRIMIR_CARGA_ROMANEIO: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_CARGA'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CARG_EMPRESA=CARG_EMPRESA'
      'CARG_STATUS=CARG_STATUS'
      'CARG_ID=CARG_ID'
      'CARG_DT_EMISSAO=CARG_DT_EMISSAO'
      'CARG_DT_FATURAMENTO=CARG_DT_FATURAMENTO'
      'CARG_DT_LANCAMENTO=CARG_DT_LANCAMENTO'
      'CARG_DT_SAIDA=CARG_DT_SAIDA'
      'CARG_HORA_SAIDA=CARG_HORA_SAIDA'
      'CARG_QTDE_PEDIDOS=CARG_QTDE_PEDIDOS'
      'CARG_USUARIO=CARG_USUARIO'
      'CARG_VALOR_TOTAL=CARG_VALOR_TOTAL'
      'CARG_VOLUMES=CARG_VOLUMES'
      'CARG_TRANSPORTADOR=CARG_TRANSPORTADOR'
      'TRANSP_RSOCIAL_NOME=TRANSP_RSOCIAL_NOME'
      'CARG_TIPO_FRETE=CARG_TIPO_FRETE'
      'CARG_METRAGEM=CARG_METRAGEM'
      'CARG_PESO_BRUTO=CARG_PESO_BRUTO'
      'CARG_PESO_LIQUIDO=CARG_PESO_LIQUIDO'
      'CARG_PLACA=CARG_PLACA'
      'CARG_UF=CARG_UF'
      'CARG_AJUDANTE=CARG_AJUDANTE'
      'CARG_OBSERVACAO=CARG_OBSERVACAO'
      'VEI_DESCRICAO=VEI_DESCRICAO'
      'VEI_PLACA=VEI_PLACA'
      'CARG_VEICULO=CARG_VEICULO'
      'CARG_DESCRICAO=CARG_DESCRICAO')
    DataSet = fdqryIMPRIMIR_CARGA_ROMANEIO
    BCDToCurrency = False
    Left = 1010
    Top = 223
  end
  object fdqryCARGA_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_carga_config.cargc_empresa,'
      '    tb_carga_config.cargc_tipo_impressao,'
      '    tb_carga_config.cargc_arquivo_impresao,'
      '    tb_carga_config.cargc_enviar_email,'
      '    tb_carga_config.cargc_tipo_carga'
      'from tb_carga_config'
      'where '
      '   ('
      '      (tb_carga_config.cargc_empresa = :cargc_empresa)'
      '   )')
    Left = 488
    Top = 190
    ParamData = <
      item
        Name = 'CARGC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryCARGA_CONFIGCARGC_EMPRESA: TIntegerField
      FieldName = 'CARGC_EMPRESA'
      Origin = 'CARGC_EMPRESA'
    end
    object fdqryCARGA_CONFIGCARGC_TIPO_IMPRESSAO: TStringField
      FieldName = 'CARGC_TIPO_IMPRESSAO'
      Origin = 'CARGC_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryCARGA_CONFIGCARGC_ARQUIVO_IMPRESAO: TStringField
      FieldName = 'CARGC_ARQUIVO_IMPRESAO'
      Origin = 'CARGC_ARQUIVO_IMPRESAO'
      Size = 255
    end
    object fdqryCARGA_CONFIGCARGC_ENVIAR_EMAIL: TStringField
      DisplayLabel = 'Enviar Email NFe'
      FieldName = 'CARGC_ENVIAR_EMAIL'
      Origin = 'CARGC_ENVIAR_EMAIL'
      Size = 1
    end
    object fdqryCARGA_CONFIGCARGC_TIPO_CARGA: TStringField
      DisplayLabel = 'Tipo Carga'
      FieldName = 'CARGC_TIPO_CARGA'
      Origin = 'CARGC_TIPO_CARGA'
      Size = 10
    end
  end
  object dsCARGA_CONFIG: TDataSource
    DataSet = fdqryCARGA_CONFIG
    Left = 488
    Top = 238
  end
  object fdqryIMPRIMIR_CARGA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      
        '    (tb_recebimento.rec_dt_vencimento - tb_recebimento.rec_dt_em' +
        'issao) as rec_prazo,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_carga,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_forma_pagamento,'
      '    tb_forma_pagto.fpg_descricao'
      'from tb_recebimento'
      
        '  left outer join tb_pedido_venda on (tb_recebimento.rec_empresa' +
        ' = tb_pedido_venda.pev_empresa) and (tb_recebimento.rec_origem =' +
        ' '#39'VENDA'#39') and (tb_recebimento.rec_id_origem = tb_pedido_venda.pe' +
        'v_id)'
      
        '  left outer join tb_forma_pagto on (tb_pedido_venda.pev_empresa' +
        ' = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_pa' +
        'gamento = tb_forma_pagto.fpg_id)'
      'where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and'
      '      (tb_pedido_venda.pev_carga = :cargi_carga)'
      '   and '
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 1011
    Top = 130
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARGI_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_CARGA_PGTOREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_PGTOREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMPRIMIR_CARGA_PGTOREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryIMPRIMIR_CARGA_PGTOREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMPRIMIR_CARGA_PGTOREC_PRAZO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_PRAZO'
      Origin = 'REC_PRAZO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_CARGA_PGTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMPRIMIR_CARGA_PGTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryIMPRIMIR_CARGA_PGTOREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMPRIMIR_CARGA_PGTOPEV_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_CARGA_PGTOPEV_CARGA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_CARGA_PGTOPEV_NOTA_FISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_CARGA_PGTOPEV_FORMA_PAGAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_FORMA_PAGAMENTO'
      Origin = 'PEV_FORMA_PAGAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMPRIMIR_CARGA_PGTOFPG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PGTOREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstIMPRIMIR_CARGA_PGTO: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_CARGA_PGTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_EMISSAO=REC_DT_EMISSAO'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_PRAZO=REC_PRAZO'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'PEV_ID=PEV_ID'
      'PEV_CARGA=PEV_CARGA'
      'PEV_NOTA_FISCAL=PEV_NOTA_FISCAL'
      'PEV_FORMA_PAGAMENTO=PEV_FORMA_PAGAMENTO'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'REC_VALOR=REC_VALOR')
    DataSet = fdqryIMPRIMIR_CARGA_PGTO
    BCDToCurrency = False
    Left = 1010
    Top = 318
  end
  object fdqryIMPRIMIR_CARGA_ROMANEIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_carga.carg_empresa,'
      '    tb_carga.carg_status,'
      '    tb_carga.carg_id,'
      '    tb_carga.carg_ajudante,'
      '    tb_carga.carg_descricao,'
      '    tb_carga.carg_dt_emissao,'
      '    tb_carga.carg_dt_faturamento,'
      '    tb_carga.carg_dt_lancamento,'
      '    tb_carga.carg_dt_saida,'
      '    tb_carga.carg_hora_saida,'
      '    tb_carga.carg_qtde_pedidos,'
      '    tb_carga.carg_usuario,'
      '    tb_carga.carg_valor_total,'
      '    tb_carga.carg_volumes,'
      '    tb_carga.carg_transportador,'
      '    tb_transportador.transp_rsocial_nome,'
      '    case tb_carga.carg_tipo_frete when '#39'0'#39' then '#39'EMITENTE'#39
      '                                  when '#39'1'#39' then '#39'DESTINAT'#193'RIO'#39
      '                                  when '#39'2'#39' then '#39'TERCEIROS'#39
      '                                  when '#39'9'#39' then '#39'SEM FRETE'#39
      '    end as carg_tipo_frete,'
      '    tb_carga.carg_metragem,'
      '    tb_carga.carg_peso_bruto,'
      '    tb_carga.carg_peso_liquido,'
      '    tb_carga.carg_placa,'
      '    tb_carga.carg_uf,'
      '    tb_carga.carg_observacao,'
      '    tb_veiculo.vei_descricao,'
      '    tb_veiculo.vei_placa,'
      '    tb_carga.carg_veiculo'
      'from tb_carga'
      
        '   left outer join tb_transportador on (tb_carga.carg_empresa = ' +
        'tb_transportador.transp_empresa) and (tb_carga.carg_transportado' +
        'r = tb_transportador.transp_id)'
      
        '   left outer join tb_veiculo on (tb_carga.carg_empresa = tb_vei' +
        'culo.vei_empresa) and (tb_carga.carg_veiculo = tb_veiculo.vei_id' +
        ')'
      'where  '
      '   ('
      '      (tb_carga.carg_empresa = :carg_empresa)'
      '    and'
      '     (tb_carga.carg_id = :carg_id)'
      '   )')
    Left = 1011
    Top = 32
    ParamData = <
      item
        Name = 'CARG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARG_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqry2: TIntegerField
      FieldName = 'CARG_EMPRESA'
      Origin = 'CARG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry3: TStringField
      FieldName = 'CARG_STATUS'
      Origin = 'CARG_STATUS'
      Size = 1
    end
    object fdqry4: TIntegerField
      FieldName = 'CARG_ID'
      Origin = 'CARG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqry5: TDateField
      FieldName = 'CARG_DT_EMISSAO'
      Origin = 'CARG_DT_EMISSAO'
    end
    object fdqry6: TSQLTimeStampField
      FieldName = 'CARG_DT_FATURAMENTO'
      Origin = 'CARG_DT_FATURAMENTO'
    end
    object fdqry7: TSQLTimeStampField
      FieldName = 'CARG_DT_LANCAMENTO'
      Origin = 'CARG_DT_LANCAMENTO'
    end
    object fdqry8: TDateField
      FieldName = 'CARG_DT_SAIDA'
      Origin = 'CARG_DT_SAIDA'
    end
    object fdqry9: TTimeField
      FieldName = 'CARG_HORA_SAIDA'
      Origin = 'CARG_HORA_SAIDA'
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO0: TIntegerField
      FieldName = 'CARG_QTDE_PEDIDOS'
      Origin = 'CARG_QTDE_PEDIDOS'
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO1: TIntegerField
      FieldName = 'CARG_USUARIO'
      Origin = 'CARG_USUARIO'
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO2: TBCDField
      FieldName = 'CARG_VALOR_TOTAL'
      Origin = 'CARG_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO3: TIntegerField
      FieldName = 'CARG_VOLUMES'
      Origin = 'CARG_VOLUMES'
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO4: TIntegerField
      FieldName = 'CARG_TRANSPORTADOR'
      Origin = 'CARG_TRANSPORTADOR'
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO5: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TRANSP_RSOCIAL_NOME'
      Origin = 'TRANSP_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 150
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO6: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CARG_TIPO_FRETE'
      Origin = 'CARG_TIPO_FRETE'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 12
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO7: TBCDField
      FieldName = 'CARG_METRAGEM'
      Origin = 'CARG_METRAGEM'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO8: TBCDField
      FieldName = 'CARG_PESO_BRUTO'
      Origin = 'CARG_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIO9: TBCDField
      FieldName = 'CARG_PESO_LIQUIDO'
      Origin = 'CARG_PESO_LIQUIDO'
      Precision = 18
      Size = 2
    end
    object fdqry20: TStringField
      FieldName = 'CARG_PLACA'
      Origin = 'CARG_PLACA'
      Size = 8
    end
    object fdqry21: TStringField
      FieldName = 'CARG_UF'
      Origin = 'CARG_UF'
      Size = 2
    end
    object fdqry22: TStringField
      FieldName = 'CARG_AJUDANTE'
      Origin = 'CARG_AJUDANTE'
      Size = 50
    end
    object fdqry23: TStringField
      FieldName = 'CARG_OBSERVACAO'
      Origin = 'CARG_OBSERVACAO'
      Size = 2000
    end
    object fdqry24: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VEI_DESCRICAO'
      Origin = 'VEI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqry25: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VEI_PLACA'
      Origin = 'VEI_PLACA'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqry26: TIntegerField
      FieldName = 'CARG_VEICULO'
      Origin = 'CARG_VEICULO'
    end
    object fdqry27: TStringField
      FieldName = 'CARG_DESCRICAO'
      Origin = 'CARG_DESCRICAO'
      Size = 100
    end
  end
  object fdqryIMPRIMIR_CARGA_RESUMO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      
        '    case tb_forma_pagto.fpg_especie_moeda when '#39'DN'#39' then '#39'DINHEI' +
        'RO'#39
      
        '                                          when '#39'CH'#39' then '#39'CHEQUE' +
        #39
      
        '                                          when '#39'CC'#39' then '#39'CARTAO' +
        #39
      
        '                                          when '#39'BL'#39' then '#39'BOLETO' +
        #39
      '                                          else '#39'OUTROS'#39
      '    end as fpg_especie_moeda,'
      
        '    Sum(coalesce(tb_pedido_venda.pev_valor_total, 0)) as pev_val' +
        'or_total'
      'from tb_carga_item'
      
        '   left outer join tb_pedido_venda on (tb_carga_item.cargi_empre' +
        'sa = tb_pedido_venda.pev_empresa) and (tb_carga_item.cargi_pedid' +
        'o = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_empres' +
        'a = tb_forma_pagto.fpg_empresa) and (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_carga_item.cargi_empresa = :cargi_empresa)'
      '   and '
      '      (tb_carga_item.cargi_carga = :cargi_carga)'
      '   )'
      'group by fpg_especie_moeda'
      'order by fpg_especie_moeda')
    Left = 1011
    Top = 175
    ParamData = <
      item
        Name = 'CARGI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARGI_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMPRIMIR_CARGA_RESUMOFPG_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryIMPRIMIR_CARGA_RESUMOPEV_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbdtstIMPRIMIR_CARGA_RESUMO: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_CARGA_RESUMO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'FPG_ESPECIE_MOEDA=FPG_ESPECIE_MOEDA'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL')
    DataSet = fdqryIMPRIMIR_CARGA_RESUMO
    BCDToCurrency = False
    Left = 1010
    Top = 364
  end
  object fdqryTB_CARGA_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_carga_produto.cargp_empresa,'
      '    tb_carga_produto.cargp_carga,'
      '    tb_carga_produto.cargp_sequencia,'
      '    tb_carga_produto.cargp_produto,'
      '    tb_carga_produto.cargp_quantidade,'
      '    tb_carga_produto.cargp_metragem,'
      '    tb_carga_produto.cargp_peso_bruto,'
      '    tb_carga_produto.cargp_peso_liquido,'
      '    tb_carga_produto.cargp_volumes,'
      '    tb_carga_produto.cargp_unidade,'
      '    tb_carga_produto.cargp_valor_unitario,'
      '    tb_carga_produto.cargp_valor_total'
      'from tb_carga_produto'
      'where '
      '   ('
      '      (tb_carga_produto.cargp_empresa = :cargp_empresa)'
      '   and '
      '      (tb_carga_produto.cargp_carga = :cargp_carga)'
      '   and '
      '      (tb_carga_produto.cargp_sequencia = :cargp_sequencia)'
      '   )')
    Left = 72
    Top = 312
    ParamData = <
      item
        Name = 'CARGP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARGP_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CARGP_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CARGA_PRODUTOCARGP_EMPRESA: TIntegerField
      FieldName = 'CARGP_EMPRESA'
      Origin = 'CARGP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGA_PRODUTOCARGP_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'CARGP_CARGA'
      Origin = 'CARGP_CARGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGA_PRODUTOCARGP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CARGP_SEQUENCIA'
      Origin = 'CARGP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARGA_PRODUTOCARGP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'CARGP_PRODUTO'
      Origin = 'CARGP_PRODUTO'
    end
    object fdqryTB_CARGA_PRODUTOCARGP_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'CARGP_QUANTIDADE'
      Origin = 'CARGP_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryTB_CARGA_PRODUTOCARGP_METRAGEM: TBCDField
      DisplayLabel = 'Metragem'
      FieldName = 'CARGP_METRAGEM'
      Origin = 'CARGP_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_CARGA_PRODUTOCARGP_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'CARGP_PESO_BRUTO'
      Origin = 'CARGP_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_CARGA_PRODUTOCARGP_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'CARGP_PESO_LIQUIDO'
      Origin = 'CARGP_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_CARGA_PRODUTOCARGP_VOLUMES: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'CARGP_VOLUMES'
      Origin = 'CARGP_VOLUMES'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_CARGA_PRODUTOCARGP_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'CARGP_UNIDADE'
      Origin = 'CARGP_UNIDADE'
      Size = 3
    end
    object fdqryTB_CARGA_PRODUTOCARGP_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'CARGP_VALOR_UNITARIO'
      Origin = 'CARGP_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_CARGA_PRODUTOCARGP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CARGP_VALOR_TOTAL'
      Origin = 'CARGP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsTB_CARGA_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CARGA_PRODUTO
    Left = 72
    Top = 360
  end
  object fdqryLISTA_CARGA_PRODUTO: TFDQuery
    OnCalcFields = fdqryLISTA_CARGA_PRODUTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_carga_produto.cargp_empresa,'
      '    tb_carga_produto.cargp_carga,'
      '    tb_carga_produto.cargp_sequencia,'
      '    tb_carga_produto.cargp_produto,'
      '    tb_carga_produto.cargp_quantidade,'
      '(select'
      
        '    coalesce(sum(coalesce(tb_pedido_venda_item.pevi_quantidade, ' +
        '0)), 0) as qtde_pedido'
      'from tb_pedido_venda_item'
      
        '   inner join tb_pedido_venda on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_item.pev' +
        'i_pedido_venda = tb_pedido_venda.pev_id)'
      'where'
      
        '      (tb_pedido_venda_item.pevi_empresa = tb_carga_produto.carg' +
        'p_empresa)'
      '   and '
      
        '      (tb_pedido_venda_item.pevi_produto = tb_carga_produto.carg' +
        'p_produto)'
      '   and '
      '      (tb_pedido_venda.pev_carga = tb_carga_produto.cargp_carga)'
      '   ) as qtde_pedido,'
      '    tb_carga_produto.cargp_metragem,'
      '    tb_carga_produto.cargp_peso_bruto,'
      '    tb_carga_produto.cargp_peso_liquido,'
      '    tb_carga_produto.cargp_volumes,'
      '    tb_carga_produto.cargp_valor_unitario,'
      '    tb_carga_produto.cargp_valor_total,'
      '    tb_carga_produto.cargp_unidade,'
      '    tb_produto.prd_descricao'
      'from tb_carga_produto'
      
        '   inner join tb_produto on (tb_carga_produto.cargp_empresa = tb' +
        '_produto.prd_empresa) and (tb_carga_produto.cargp_produto = tb_p' +
        'roduto.prd_id)'
      'where '
      '   ('
      '      (tb_carga_produto.cargp_empresa = :cargp_empresa)'
      '   and '
      '      (tb_carga_produto.cargp_carga = :cargp_carga)'
      '   )')
    Left = 224
    Top = 312
    ParamData = <
      item
        Name = 'CARGP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARGP_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CARGA_PRODUTOCARGP_EMPRESA: TIntegerField
      FieldName = 'CARGP_EMPRESA'
      Origin = 'CARGP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'CARGP_CARGA'
      Origin = 'CARGP_CARGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CARGP_SEQUENCIA'
      Origin = 'CARGP_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'CARGP_PRODUTO'
      Origin = 'CARGP_PRODUTO'
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'CARGP_QUANTIDADE'
      Origin = 'CARGP_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_METRAGEM: TBCDField
      DisplayLabel = 'Metragem'
      FieldName = 'CARGP_METRAGEM'
      Origin = 'CARGP_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'CARGP_PESO_BRUTO'
      Origin = 'CARGP_PESO_BRUTO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_PESO_LIQUIDO: TBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'CARGP_PESO_LIQUIDO'
      Origin = 'CARGP_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_VOLUMES: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'CARGP_VOLUMES'
      Origin = 'CARGP_VOLUMES'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_CARGA_PRODUTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_UNIDADE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'CARGP_UNIDADE'
      Origin = 'CARGP_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'CARGP_VALOR_UNITARIO'
      Origin = 'CARGP_VALOR_UNITARIO'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_CARGA_PRODUTOCARGP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CARGP_VALOR_TOTAL'
      Origin = 'CARGP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_CARGA_PRODUTOQTDE_PEDIDO: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Vendida'
      FieldName = 'QTDE_PEDIDO'
      Origin = 'QTDE_PEDIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_CARGA_PRODUTOFC_QTDE_RESTANTE: TCurrencyField
      DisplayLabel = 'Qtde Restante'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_RESTANTE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
    end
  end
  object dsLISTA_CARGA_PRODUTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CARGA_PRODUTO
    Left = 224
    Top = 360
  end
end
