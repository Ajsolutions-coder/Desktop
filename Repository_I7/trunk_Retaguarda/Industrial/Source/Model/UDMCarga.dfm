object DMCarga: TDMCarga
  Height = 647
  Width = 1281
  object fdtrnsCarga: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 15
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
      
        '   left outer join tb_transportador on (tb_carga.carg_transporta' +
        'dor = tb_transportador.transp_id)   '
      'where '
      '   ('
      '     (tb_carga.carg_empresa = :carg_empresa)'
      '    and'
      '     (tb_carga.carg_status in ('#39'A'#39', '#39'P'#39'))'
      '   )'
      'order by tb_carga.carg_id desc')
    Left = 72
    Top = 66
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
      '    tb_carga.carg_informacoes_acerto,'
      '    tb_carga.carg_usuario_conferencia,'
      '    tb_carga.carg_dt_conferencia'
      'from tb_carga'
      'where '
      '   ('
      '      (tb_carga.carg_empresa = :carg_empresa)'
      '   and'
      '      (tb_carga.carg_id = :carg_id)'
      '   )'
      'order by tb_carga.carg_id desc')
    Left = 237
    Top = 66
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
    object fdqryTB_CARGACARG_DT_CONFERENCIA: TDateField
      DisplayLabel = 'Dt. Confer'#234'ncia'
      FieldName = 'CARG_DT_CONFERENCIA'
      Origin = 'CARG_DT_CONFERENCIA'
    end
    object fdqryTB_CARGACARG_USUARIO_CONFERENCIA: TIntegerField
      DisplayLabel = 'Usu'#225'rio Confer'#234'ncia'
      FieldName = 'CARG_USUARIO_CONFERENCIA'
      Origin = 'CARG_USUARIO_CONFERENCIA'
    end
  end
  object dsLISTA_CARGA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CARGA
    Left = 72
    Top = 113
  end
  object dsTB_CARGA: TDataSource
    DataSet = fdqryTB_CARGA
    Left = 237
    Top = 113
  end
  object fdqryLISTA_CARGA_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    FetchOptions.AssignedValues = [evRowsetSize]
    FetchOptions.RowsetSize = 150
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
      '    tb_pedido_venda.pev_total_geral,'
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
      '    tb_regiao.reg_descricao'
      'from tb_carga_item'
      
        '   left outer join tb_pedido_venda on (tb_carga_item.cargi_empre' +
        'sa = tb_pedido_venda.pev_empresa) and (tb_carga_item.cargi_pedid' +
        'o = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_carga_item.cargi_empresa = :cargi_empresa)'
      '   and '
      '      (tb_carga_item.cargi_carga = :cargi_carga)'
      '   )'
      
        'order by tb_carga_item.cargi_ordem_entrega, tb_carga_item.cargi_' +
        'sequencia')
    Left = 385
    Top = 66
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
    object fdqryLISTA_CARGA_ITEMPEV_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
    Left = 385
    Top = 256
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
    Left = 385
    Top = 113
  end
  object dsTB_CARGA_ITEM: TDataSource
    DataSet = fdqryTB_CARGA_ITEM
    Left = 385
    Top = 306
  end
  object fdqryTB_PEDIDO_VENDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_empresa,'
      '    tb_pedido_venda.pev_id,'
      '    tb_pedido_venda.pev_carga,'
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
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_id = :pev_id)'
      '   )')
    Left = 237
    Top = 158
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
    object fdqryTB_PEDIDO_VENDAPEV_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'PEV_CARGA'
      Origin = 'PEV_CARGA'
    end
  end
  object dsTB_PEDIDO_VENDA: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_PEDIDO_VENDA
    Left = 237
    Top = 206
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
      
        '   left outer join tb_transportador on (tb_carga.carg_transporta' +
        'dor = tb_transportador.transp_id)'
      
        '   left outer join tb_veiculo on (tb_carga.carg_veiculo = tb_vei' +
        'culo.vei_id)'
      'where  '
      '   ('
      '      (tb_carga.carg_empresa = :carg_empresa)'
      '    and'
      '     (tb_carga.carg_id = :carg_id)'
      '   )')
    Left = 724
    Top = 66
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
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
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
    Left = 724
    Top = 113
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
      '    tb_nota_fiscal_nfe.nfe_xml,'
      
        '    tb_cliente.cli_email                                        ' +
        '                '
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_cliente = tb' +
        '_cliente.cli_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_na' +
        'tureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa) and'
      '      (tb_nota_fiscal.nf_carga = :nf_carga)'
      '   )'
      'order by tb_nota_fiscal.nf_id ')
    Left = 385
    Top = 158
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
    object fdqryLISTA_NOTA_FISCALNFE_XML: TBlobField
      AutoGenerateValue = arDefault
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_NOTA_FISCAL: TDataSource
    DataSet = fdqryLISTA_NOTA_FISCAL
    Left = 385
    Top = 206
  end
  object dsPESQUISA_PEDIDO_VENDA: TDataSource
    DataSet = fdqryPESQUISA_PEDIDO_VENDA
    Left = 72
    Top = 206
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
      '    tb_pedido_venda.pev_total_geral,'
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
      '   and '
      '      (tb_pedido_venda.pev_carga is null)'
      '   )'
      'order by tb_pedido_venda.pev_id desc')
    Left = 72
    Top = 158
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
    object fdqryPESQUISA_PEDIDO_VENDAPEV_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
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
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      'where'
      '  (tb_pedido_venda.pev_empresa = :pev_empresa)'
      '  and'
      '  (tb_pedido_venda.pev_carga = :pev_carga)'
      '  and'
      '  (tb_pedido_venda.pev_status = '#39'F'#39')'
      
        'group by tb_pedido_venda.pev_forma_pagamento, tb_forma_pagto.fpg' +
        '_descricao'
      'order by tb_forma_pagto.fpg_descricao')
    Left = 547
    Top = 66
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
    Left = 547
    Top = 113
  end
  object fdqryImprimir_Resumo_Produtos: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    coalesce(tb_produto.prd_grupo , 0) as prd_grupo,'
      
        '    coalesce(tb_prod_grupo.pgru_descricao, '#39' SEM GRUPO'#39') as pgru' +
        '_descricao,'
      '    tb_produto.prd_local,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_produto || '#39'.'#39' || tb_pedido_venda_item' +
        '_grade.pevg_grade'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_produto'
      '    end as pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_descricao || '#39' - '#39' || tb_grade.gra_des' +
        'cricao'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_descricao'
      '    end as pevi_descricao,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'sum(tb_pedido_venda_item_grade.pevg_quantidade)'
      
        '                                                  else sum(tb_pe' +
        'dido_venda_item.pevi_quantidade)'
      '    end as Quantidade,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item_grade.pevg_obs'
      
        '                                                           else ' +
        'tb_pedido_venda_item.pevi_observacao'
      '    end as pevi_observacao'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on  (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id)'
      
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
      '      (tb_pedido_venda.pev_carga = :pev_carga)'
      '   )'
      '   group by tb_pedido_venda_item.pevi_utilizar_grade,'
      '            tb_produto.prd_grupo,'
      '            tb_prod_grupo.pgru_descricao,'
      '            tb_produto.prd_local,'
      '            pevi_produto,'
      '            pevi_un_venda,'
      '            pevi_descricao,'
      '            pevi_observacao'
      '   order by tb_prod_grupo.pgru_descricao, pevi_descricao')
    Left = 724
    Top = 306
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
    object fdqryImprimir_Resumo_ProdutosPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryImprimir_Resumo_ProdutosPGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryImprimir_Resumo_ProdutosPRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryImprimir_Resumo_ProdutosPEVI_PRODUTO: TStringField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
      Size = 23
    end
    object fdqryImprimir_Resumo_ProdutosPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryImprimir_Resumo_ProdutosPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 181
    end
    object fdqryImprimir_Resumo_ProdutosQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryImprimir_Resumo_ProdutosPEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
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
      '    tb_pedido_venda.pev_total_geral,'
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
      
        '       (tb_produto.prd_estoque < tb_pedido_venda_item.pevi_qtde_' +
        'estoque )'
      
        '     ) order by tb_pedido_venda_item.pevi_sequencia) as produto_' +
        'negativo'
      'from tb_pedido_venda'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_natureza_operacao on (tb_pedido_venda.pev_' +
        'natureza_operacao = tb_natureza_operacao.nop_id)'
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
    Left = 547
    Top = 158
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
      DisplayLabel = 'Valor Pedido'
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
    object fdqrySELECIONAR_PEDIDOSPEV_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEV_TOTAL_GERAL'
      Origin = 'PEV_TOTAL_GERAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsSELECIONAR_PEDIDOS: TDataSource
    DataSet = fdqrySELECIONAR_PEDIDOS
    Left = 547
    Top = 206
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
      '    tb_pedido_venda_item.pevi_total_geral,'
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
      '    tb_produto.prd_estoque_nf as estoque_nf'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_pedido_venda_item.pevi_grade ' +
        '= tb_grade.gra_id)'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_regiao on (tb_cliente.cli_regiao = tb_regi' +
        'ao.reg_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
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
    Left = 547
    Top = 256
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
      DisplayLabel = 'Valor Pedido'
      FieldName = 'PEVI_VALOR_TOTAL'
      Origin = 'PEVI_VALOR_TOTAL'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_TOTAL_GERAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'PEVI_TOTAL_GERAL'
      Origin = 'PEVI_TOTAL_GERAL'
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
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_PESO_LIQUIDO: TBCDField
      FieldName = 'PEVI_PESO_LIQUIDO'
      Origin = 'PEVI_PESO_LIQUIDO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqrySEL_PEDIDO_VENDA_ITEMPEVI_METRAGEM: TBCDField
      DisplayLabel = 'Mt. C'#250'bica'
      FieldName = 'PEVI_METRAGEM'
      Origin = 'PEVI_METRAGEM'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsSEL_PEDIDO_VENDA_ITEM: TDataSource
    DataSet = fdqrySEL_PEDIDO_VENDA_ITEM
    Left = 547
    Top = 306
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
    Left = 724
    Top = 158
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
      'NF_NUMERO=NF_NUMERO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_CEP=CLI_CEP'
      'PEV_OBSERVACAO=PEV_OBSERVACAO'
      'PEV_METRAGEM_CUBICA=PEV_METRAGEM_CUBICA'
      'PEV_DIAS_DESCARGA=PEV_DIAS_DESCARGA'
      'PEV_QTDE_ITENS=PEV_QTDE_ITENS'
      'PEV_DT_FATURAMENTO=PEV_DT_FATURAMENTO')
    DataSet = fdqryIMPRIMIR_CARGA_PEDIDOS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1113
    Top = 113
  end
  object frxCarga: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43181.383803564820000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '   '
      'begin'
      ''
      'end.')
    Left = 1113
    Top = 353
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
      end
      item
        DataSet = frxdbIMPRIMIR_CARGA_ITEM_PED
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_ITEM_PED'
      end
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoCargaIndustrial: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.897637800000000000
        Top = 805.039890000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209530000000000
          Top = 1.889763780000000000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 138.538795450000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 57.467924430000000000
          Width = 755.906000000000000000
          Height = 81.070871020000000000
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
          AllowVectorExport = True
          Left = 114.000000000000000000
          Top = 0.911873810000000000
          Width = 385.643166670000000000
          Height = 49.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Relat'#243'rio de Carregamento')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 500.127628070000000000
          Top = 0.911873810000000000
          Width = 256.062848110000000000
          Height = 49.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 59.164967170000000000
          Width = 532.380952370000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CARGA: [<frxDBDatasetIMPRIMIR_CARGA."CARG_ID">] - [<frxDBDataset' +
              'IMPRIMIR_CARGA."CARG_DESCRICAO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 35.601114290000000000
          Top = 78.164967170000000000
          Width = 222.257266660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_DT_SAIDA">] HORA: [<frxDBData' +
              'setIMPRIMIR_CARGA."CARG_HORA_SAIDA">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 91.000000000000000000
          Top = 97.403062410000000000
          Width = 662.190476180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_TRANSPORTADOR">] - [<frxDBDat' +
              'asetIMPRIMIR_CARGA."TRANSP_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 115.641157650000000000
          Width = 312.694186180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_VEICULO">] - [<frxDBDatasetIM' +
              'PRIMIR_CARGA."VEI_DESCRICAO"> ]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 422.857142850000000000
          Top = 115.641157650000000000
          Width = 76.008966180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."VEI_PLACA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 567.714285710000000000
          Top = 115.641157650000000000
          Width = 185.174396180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_AJUDANTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Top = 0.911873810000000000
          Width = 111.488250000000000000
          Height = 49.133877800000000000
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 78.102350000000000000
          Width = 35.708720000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 97.102350000000000000
          Width = 90.519790000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 115.641157650000000000
          Width = 52.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Ve'#237'culo:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 370.000000000000000000
          Top = 115.641157650000000000
          Width = 52.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 115.641157650000000000
          Width = 63.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ajudante:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 194.677180000000000000
        Top = 264.567100000000000000
        Width = 755.906000000000000000
        DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
        RowCount = 0
        object Memo48: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 175.779530000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 0.968150000000000000
          Width = 69.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Tipo Frete:')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 70.000000000000000000
          Top = 0.968150000000000000
          Width = 122.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_TIPO_FRETE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 672.000000000000000000
          Top = 0.968150000000000000
          Width = 82.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'SEQ.: [frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CARGI_SEQUENCIA"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 50.000000000000000000
          Top = 20.172850000000000000
          Width = 703.883426180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_CLIENTE">] - [frxDBDat' +
              'asetIMPRIMIR_CARGA_PEDIDOS."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 20.172850000000000000
          Width = 48.519790000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 60.000000000000000000
          Top = 38.968150000000000000
          Width = 397.544836180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_FANTASIA_APELIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 38.968150000000000000
          Width = 59.078850000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fantasia:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 537.000000000000000000
          Top = 38.968150000000000000
          Width = 216.544836180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_CNPJ_CPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 465.000000000000000000
          Top = 38.968150000000000000
          Width = 72.078850000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CNPJ/CPF:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 65.000000000000000000
          Top = 57.968150000000000000
          Width = 688.765306180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_ENDERECO">] [<frxDBDat' +
              'asetIMPRIMIR_CARGA_PEDIDOS."CLI_NUMERO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 57.968150000000000000
          Width = 63.519790000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 46.000000000000000000
          Top = 76.968150000000000000
          Width = 707.662956180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_BAIRRO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 76.968150000000000000
          Width = 44.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 51.000000000000000000
          Top = 95.968150000000000000
          Width = 328.867656180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CID_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 95.968150000000000000
          Width = 49.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 446.000000000000000000
          Top = 95.968150000000000000
          Width = 41.544836180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."EST_SIGLA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 417.000000000000000000
          Top = 95.968150000000000000
          Width = 29.078850000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 567.000000000000000000
          Top = 95.968150000000000000
          Width = 91.820346180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_CNPJ_CPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 530.000000000000000000
          Top = 95.968150000000000000
          Width = 37.078850000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 114.968150000000000000
          Width = 58.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 60.000000000000000000
          Top = 114.968150000000000000
          Width = 319.820346180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_TELEFONE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 133.968150000000000000
          Width = 52.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Pedido:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 54.000000000000000000
          Top = 133.968150000000000000
          Width = 319.820346180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 154.968150000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = cl3DLight
          Memo.UTF8W = (
            'Rela'#231#227'o de Itens')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 175.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 83.000000000000000000
          Top = 175.779530000000000000
          Width = 132.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 217.000000000000000000
          Top = 175.779530000000000000
          Width = 265.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Item')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_ID"'
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 216.677180000000000000
        Top = 529.134200000000000000
        Width = 755.906000000000000000
        object frxDBDatasetIMPRIMIR_CARGA_PEDIDOSPEV_OBSERVACAO: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 216.677180000000000000
          DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
          DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '.'
            '.'
            'Observa'#231#227'o do Pedido:'
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_OBSERVACAO"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 192.000000000000000000
          Top = 2.440320000000000000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Volumes: [frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_VOLUME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 401.000000000000000000
          Top = 2.440320000000000000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'M3: [frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_VOLUME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 606.039580000000000000
          Top = 2.440320000000000000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Peso: [frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_VOLUME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 483.779840000000000000
        Width = 755.906000000000000000
        Filter = 
          '<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_ID">=<frxDBDatasetIMPRI' +
          'MIR_CARGA_ITEM_PED."PEVI_PEDIDO_VENDA">'
        RowCount = 0
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 1.220160000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PRODUTO."QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 83.000000000000000000
          Top = 1.220160000000000000
          Width = 132.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PRODUTO."PEVI_PRODUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 217.000000000000000000
          Top = 1.220160000000000000
          Width = 538.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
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
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    tb_pedido_venda.pev_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_carga_item.cargi_empresa,'
      '    tb_carga_item.cargi_carga,'
      '    tb_carga_item.cargi_sequencia,'
      '    tb_carga_item.cargi_pedido,'
      '    tb_carga_item.cargi_ordem_entrega,'
      '    tb_pedido_venda.pev_valor_total,'
      '    tb_pedido_venda.pev_peso_bruto,'
      '    tb_pedido_venda.pev_peso_liquido,'
      '    tb_pedido_venda.pev_volume,'
      '    tb_pedido_venda.pev_metragem_cubica,'
      '    tb_pedido_venda.pev_observacao,'
      '    tb_pedido_venda.pev_dias_descarga,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_pedido_venda.pev_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_nota_fiscal.nf_numero,'
      '    (select'
      '        count(*) as pevi_qtde_item'
      '     from tb_pedido_venda_item'
      
        '       left outer join tb_pedido_venda tb_pedido_venda_conta on ' +
        '(tb_pedido_venda_item.pevi_empresa = tb_pedido_venda_conta.pev_e' +
        'mpresa) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_' +
        'venda_conta.pev_id)'
      
        '       left outer join tb_pedido_venda_item_grade on (tb_pedido_' +
        'venda_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empres' +
        'a) and (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_venda' +
        '_item_grade.pevg_pedido_venda) and (tb_pedido_venda_item.pevi_se' +
        'quencia = tb_pedido_venda_item_grade.pevg_pedido_venda_item)'
      '     where'
      '       ('
      '          (tb_pedido_venda_item.pevi_empresa = :cargi_empresa)'
      '       and '
      
        '          (tb_pedido_venda_item.pevi_pedido_venda = tb_pedido_ve' +
        'nda.pev_id)'
      '       and'
      '          (tb_pedido_venda_conta.pev_carga = :cargi_carga)'
      '       )'
      '    ) as pev_qtde_itens'
      'from tb_carga_item'
      
        '   left outer join tb_pedido_venda on (tb_carga_item.cargi_empre' +
        'sa = tb_pedido_venda.pev_empresa) and (tb_carga_item.cargi_pedid' +
        'o = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_cliente on (tb_pedido_venda.pev_cliente = ' +
        'tb_cliente.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_pedido_venda.pev_vendedor ' +
        '= tb_vendedor.vdr_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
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
    Left = 921
    Top = 113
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
    object fdqryIMPRIMIR_CARGA_PEDIDOSCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCLI_TELEFONE: TStringField
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCLI_CNPJ_CPF: TStringField
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCLI_FANTASIA_APELIDO: TStringField
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSCLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_OBSERVACAO: TStringField
      FieldName = 'PEV_OBSERVACAO'
      Origin = 'PEV_OBSERVACAO'
      Size = 2000
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_METRAGEM_CUBICA: TBCDField
      FieldName = 'PEV_METRAGEM_CUBICA'
      Origin = 'PEV_METRAGEM_CUBICA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_DIAS_DESCARGA: TIntegerField
      FieldName = 'PEV_DIAS_DESCARGA'
      Origin = 'PEV_DIAS_DESCARGA'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_QTDE_ITENS: TIntegerField
      FieldName = 'PEV_QTDE_ITENS'
      Origin = 'PEV_QTDE_ITENS'
    end
    object fdqryIMPRIMIR_CARGA_PEDIDOSPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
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
      'CARG_DESCRICAO=CARG_DESCRICAO'
      'CARG_DT_CHEGADA=CARG_DT_CHEGADA'
      'CARG_KM_SAIDA=CARG_KM_SAIDA'
      'CARG_KM_CHEGADA=CARG_KM_CHEGADA'
      'CARG_KM_LITRO=CARG_KM_LITRO'
      'CARG_KM_GASTO=CARG_KM_GASTO'
      'CARG_LITROS_GASTO=CARG_LITROS_GASTO'
      'CARG_INFORMACOES_ACERTO=CARG_INFORMACOES_ACERTO')
    DataSet = fdqryIMPRIMIR_CARGA_ROMANEIO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1113
    Top = 66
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
    Left = 385
    Top = 351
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
    Left = 385
    Top = 401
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
      
        '  left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_p' +
        'agamento = tb_forma_pagto.fpg_id)'
      'where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and'
      '      (tb_pedido_venda.pev_carga = :cargi_carga)'
      '   and '
      '      (tb_recebimento.rec_status <> '#39'CN'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 921
    Top = 158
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
    DataSetOptions = []
    Left = 1113
    Top = 158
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
      '    tb_carga.carg_dt_chegada,'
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
      '    tb_carga.carg_informacoes_acerto,'
      '    tb_veiculo.vei_descricao,'
      '    tb_veiculo.vei_placa,'
      '    tb_carga.carg_veiculo,'
      '    tb_carga.carg_km_saida,'
      '    tb_carga.carg_km_chegada,'
      '    tb_carga.carg_km_litro,'
      '    tb_carga.carg_km_gasto,'
      '    tb_carga.carg_litros_gasto'
      'from tb_carga'
      
        '   left outer join tb_transportador on (tb_carga.carg_transporta' +
        'dor = tb_transportador.transp_id)'
      
        '   left outer join tb_veiculo on (tb_carga.carg_veiculo = tb_vei' +
        'culo.vei_id)'
      'where  '
      '   ('
      '      (tb_carga.carg_empresa = :carg_empresa)'
      '    and'
      '     (tb_carga.carg_id = :carg_id)'
      '   )')
    Left = 921
    Top = 66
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
    object fdqryIMPRIMIR_CARGA_ROMANEIOCARG_DT_CHEGADA: TDateField
      FieldName = 'CARG_DT_CHEGADA'
      Origin = 'CARG_DT_CHEGADA'
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIOCARG_KM_SAIDA: TBCDField
      FieldName = 'CARG_KM_SAIDA'
      Origin = 'CARG_KM_SAIDA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIOCARG_KM_CHEGADA: TBCDField
      FieldName = 'CARG_KM_CHEGADA'
      Origin = 'CARG_KM_CHEGADA'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIOCARG_KM_LITRO: TBCDField
      FieldName = 'CARG_KM_LITRO'
      Origin = 'CARG_KM_LITRO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIOCARG_KM_GASTO: TBCDField
      FieldName = 'CARG_KM_GASTO'
      Origin = 'CARG_KM_GASTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIOCARG_LITROS_GASTO: TBCDField
      FieldName = 'CARG_LITROS_GASTO'
      Origin = 'CARG_LITROS_GASTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMPRIMIR_CARGA_ROMANEIOCARG_INFORMACOES_ACERTO: TStringField
      FieldName = 'CARG_INFORMACOES_ACERTO'
      Origin = 'CARG_INFORMACOES_ACERTO'
      Size = 2000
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
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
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
    Left = 921
    Top = 206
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
    DataSetOptions = []
    Left = 1113
    Top = 206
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
    Top = 256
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
    Top = 306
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
    Left = 237
    Top = 256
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
    Left = 237
    Top = 306
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      
        '    (current_date - tb_recebimento.rec_dt_vencimento) as DIAS_AT' +
        'RASO,'
      '    tb_recebimento.rec_dias_atraso,'
      '    tb_recebimento.rec_cobrar_juros,'
      '    tb_recebimento.rec_juros,'
      '    (select first 1 tb_recebimento_item.rit_dt_acao'
      '    from tb_recebimento_item'
      '    where '
      
        '          (tb_recebimento_item.rit_empresa = tb_recebimento.rec_' +
        'empresa)'
      '       and '
      
        '          (tb_recebimento_item.rit_recebimento = tb_recebimento.' +
        'rec_id)'
      '       and'
      '          (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      
        '     order by tb_recebimento_item.rit_sequencial desc) as Data_U' +
        'lt_Rec,'
      '    tb_recebimento.rec_dt_lancamento,'
      '    tb_recebimento.rec_documento,'
      '    (coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '     * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)   '
      '     ) as VALOR_TOTAL,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)  as VALOR_ABERTO' +
        ','
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO,   '
      
        '    (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coale' +
        'sce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec_' +
        'empresa, tb_recebimento.rec_id, current_date))) as JUROS_TOTAL,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_acrescimo,'
      
        '    coalesce(tb_recebimento.rec_valor_juros, 0) as rec_valor_jur' +
        'os,'
      
        '    coalesce(tb_recebimento.rec_valor_multa, 0) as rec_valor_mul' +
        'ta,'
      '    tb_recebimento.rec_observacao,'
      '    tb_recebimento.rec_usuario,'
      '    tb_recebimento.rec_aberto,'
      '    tb_recebimento.rec_selecionado,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_plano_contas,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_multa,'
      '    tb_recebimento.rec_perc_comissao,'
      '    tb_recebimento.rec_valor_comissao,'
      '    tb_recebimento.rec_vendedor,'
      '    tb_vendedor.vdr_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_recebimento'
      
        '   left outer join tb_vendedor on (tb_recebimento.rec_vendedor =' +
        ' tb_vendedor.vdr_id)'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_cliente = t' +
        'b_cliente.cli_id)'
      
        '   left outer join tb_emp_conf_cadastros on (tb_recebimento.rec_' +
        'empresa = tb_emp_conf_cadastros.empc_empresa)'
      
        '   left outer join tb_pedido_venda on (tb_recebimento.rec_origem' +
        ' = '#39'VENDA'#39') and (tb_recebimento.rec_empresa = tb_pedido_venda.pe' +
        'v_empresa) and (tb_recebimento.rec_id_origem = tb_pedido_venda.p' +
        'ev_id)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_pedido_venda.pev_carga = :pev_carga)'
      '   )'
      'order by tb_recebimento.rec_id desc')
    Left = 72
    Top = 351
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'PEV_CARGA'
        DataType = ftInteger
        ParamType = ptInput
      end>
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
    object fdqryLISTA_RECEBIMENTOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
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
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'REC_DT_LANCAMENTO'
      Origin = 'REC_DT_LANCAMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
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
    object fdqryLISTA_RECEBIMENTOREC_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'REC_USUARIO'
      Origin = 'REC_USUARIO'
    end
    object fdqryLISTA_RECEBIMENTOREC_ABERTO: TStringField
      DisplayLabel = 'Aberto'
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_SELECIONADO: TStringField
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_OBSERVACAO: TBlobField
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      DisplayLabel = 'Pedido'
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'REC_PLANO_CONTAS'
      Origin = 'REC_PLANO_CONTAS'
    end
    object fdqryLISTA_RECEBIMENTODATA_ULT_REC: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Pagto'
      FieldName = 'DATA_ULT_REC'
      Origin = 'DATA_ULT_REC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RECEBIMENTOREC_JUROS: TBCDField
      DisplayLabel = 'Juros (%)'
      FieldName = 'REC_JUROS'
      Origin = 'REC_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_COBRAR_JUROS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Cobr.Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_JUROS: TBCDField
      DisplayLabel = 'Juros Rec.'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DIAS_ATRASO: TIntegerField
      DisplayLabel = 'Dias Atraso'
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
    end
    object fdqryLISTA_RECEBIMENTOJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOJUROS_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Juros'
      FieldName = 'JUROS_TOTAL'
      Origin = 'JUROS_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_MULTA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Multa'
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_MULTA: TBCDField
      DisplayLabel = 'Multa(%)'
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_PERC_COMISSAO: TBCDField
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'REC_PERC_COMISSAO'
      Origin = 'REC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'REC_VALOR_COMISSAO'
      Origin = 'REC_VALOR_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'REC_VENDEDOR'
      Origin = 'REC_VENDEDOR'
    end
    object fdqryLISTA_RECEBIMENTOVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RECEBIMENTOVALOR_TOTAL: TBCDField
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
    object fdqryLISTA_RECEBIMENTODIAS_ATRASO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dias Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 72
    Top = 401
  end
  object fdqryLISTA_BORDERO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento.bdr_empresa,'
      '    tb_bordero_recebimento.bdr_id,'
      '    tb_bordero_recebimento.bdr_fechamento,'
      '    tb_bordero_recebimento.bdr_cliente,'
      '    tb_bordero_recebimento.bdr_dt_lancamento,'
      '    tb_bordero_recebimento.bdr_dt_emissao,'
      '    tb_bordero_recebimento.bdr_quantidade_cheque,'
      '    tb_bordero_recebimento.bdr_valor_cheque,'
      '    tb_bordero_recebimento.bdr_quantidade_recebimento,'
      '    tb_bordero_recebimento.bdr_valor_recebimento,'
      '    tb_bordero_recebimento.bdr_quantidade_credito,'
      '    tb_bordero_recebimento.bdr_valor_credito,'
      '    tb_bordero_recebimento.bdr_quantidade_juros,'
      '    tb_bordero_recebimento.bdr_valor_juros,'
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_status,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_bordero_recebimento'
      
        '   left outer join tb_cliente on (tb_bordero_recebimento.bdr_cli' +
        'ente = tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and '
      '      (tb_bordero_recebimento.bdr_origem = '#39'CARGA'#39')'
      '   and '
      '      (tb_bordero_recebimento.bdr_id_origem = :bdr_id_origem)'
      '   )'
      'order by tb_bordero_recebimento.bdr_id desc')
    Left = 237
    Top = 351
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_RECBDR_EMPRESA: TIntegerField
      FieldName = 'BDR_EMPRESA'
      Origin = 'BDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RECBDR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDR_STATUS'
      Origin = 'BDR_STATUS'
      Required = True
      Size = 1
    end
    object fdqryLISTA_BORDERO_RECBDR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_RECBDR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryLISTA_BORDERO_RECCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_RECBDR_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField
      DisplayLabel = 'Qtde Cheques'
      FieldName = 'BDR_QUANTIDADE_CHEQUE'
      Origin = 'BDR_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor Cheque'
      FieldName = 'BDR_VALOR_CHEQUE'
      Origin = 'BDR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField
      DisplayLabel = 'Qtde Rec.'
      FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDR_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField
      DisplayLabel = 'Valor Recebimentos'
      FieldName = 'BDR_VALOR_RECEBIMENTO'
      Origin = 'BDR_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField
      DisplayLabel = 'Qtde Cr'#233'dito'
      FieldName = 'BDR_QUANTIDADE_CREDITO'
      Origin = 'BDR_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito'
      FieldName = 'BDR_VALOR_CREDITO'
      Origin = 'BDR_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField
      DisplayLabel = 'Qtde Juros'
      DisplayWidth = 10
      FieldName = 'BDR_QUANTIDADE_JUROS'
      Origin = 'BDR_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'BDR_VALOR_JUROS'
      Origin = 'BDR_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Dinheiro'
      FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField
      DisplayLabel = 'Valor Cart'#227'o'
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_USUARIO: TIntegerField
      FieldName = 'BDR_USUARIO'
      Origin = 'BDR_USUARIO'
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField
      DisplayLabel = 'Total '#224' Receber'
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldName = 'BDR_VALOR_MOV_BANCARIA'
      Origin = 'BDR_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_RECBDR_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'BDR_FECHAMENTO'
      Origin = 'BDR_FECHAMENTO'
    end
  end
  object dsLISTA_BORDERO_REC: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_REC
    Left = 237
    Top = 401
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cheque_recebido.chr_fechamento,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cheque_recebido.chr_caixa, '
      '    tb_caixa.cax_descricao'
      'from tb_cheque_recebido'
      
        '   left outer join tb_caixa on (tb_cheque_recebido.chr_caixa = t' +
        'b_caixa.cax_id)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_cliente' +
        ' = tb_cliente.cli_id)'
      
        'left outer join tb_bordero_recebimento on (tb_cheque_recebido.ch' +
        'r_empresa = tb_bordero_recebimento.bdr_empresa) and (tb_cheque_r' +
        'ecebido.chr_origem = '#39'BD.REC'#39') and (tb_cheque_recebido.chr_id_or' +
        'igem = tb_bordero_recebimento.bdr_id)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '    and '
      '      (tb_bordero_recebimento.bdr_origem = '#39'CARGA'#39')'
      '   and '
      '      (tb_bordero_recebimento.bdr_id_origem = :bdr_id_origem)'
      '   )'
      'order by tb_cheque_recebido.chr_id desc')
    Left = 72
    Top = 451
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID_ORIGEM'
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
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd.Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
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
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TITULAR: TStringField
      DisplayLabel = 'Titular'
      FieldName = 'CHR_TITULAR'
      Origin = 'CHR_TITULAR'
      Size = 30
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
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_USUARIO: TIntegerField
      FieldName = 'CHR_USUARIO'
      Origin = 'CHR_USUARIO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CHR_DT_LANCAMENTO'
      Origin = 'CHR_DT_LANCAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ORIGEM: TStringField
      FieldName = 'CHR_ORIGEM'
      Origin = 'CHR_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID_ORIGEM: TIntegerField
      FieldName = 'CHR_ID_ORIGEM'
      Origin = 'CHR_ID_ORIGEM'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SELECIONADO: TStringField
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BORDERO_DEPOSITO: TIntegerField
      FieldName = 'CHR_BORDERO_DEPOSITO'
      Origin = 'CHR_BORDERO_DEPOSITO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'CHR_BORDERO_PAGAMENTO'
      Origin = 'CHR_BORDERO_PAGAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'CHR_FECHAMENTO'
      Origin = 'CHR_FECHAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 72
    Top = 498
  end
  object fdqryLISTA_DEVOLUCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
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
      '    tb_devolucao.dev_orcamento,'
      '    case tb_devolucao.dev_origem when '#39'O'#39' then '#39'ORCAMENTO'#39
      '                                 when '#39'P'#39' then '#39'PEDIDO'#39
      '    end as dev_origem,'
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
      '      (tb_devolucao.dev_carga = :dev_carga)'
      '   )'
      'order by tb_devolucao.dev_id desc')
    Left = 237
    Top = 451
    ParamData = <
      item
        Name = 'DEV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DEV_CARGA'
        DataType = ftInteger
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
  end
  object dsLISTA_DEVOLUCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_DEVOLUCAO
    Left = 237
    Top = 498
  end
  object fdqryLISTA_MOVIMENTO_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_movimento_caixa.mov_empresa,'
      '    tb_movimento_caixa.mov_id,'
      '    tb_movimento_caixa.mov_caixa,'
      '    tb_movimento_caixa.mov_debito_credito,'
      '    tb_movimento_caixa.mov_dt_emissao,'
      
        '    case tb_movimento_caixa.mov_debito_credito when '#39'C'#39' then tb_' +
        'movimento_caixa.mov_valor'
      
        '                                               when '#39'D'#39' then tb_' +
        'movimento_caixa.mov_valor * -1'
      '                                               end as mov_valor,'
      '    tb_movimento_caixa.mov_compensado,'
      '    tb_movimento_caixa.mov_fechamento,'
      '    tb_movimento_caixa.mov_dt_compensado,'
      '    tb_movimento_caixa.mov_dt_agendado,'
      '    tb_movimento_caixa.mov_usuario,'
      '    tb_movimento_caixa.mov_dt_lancamento,'
      '    tb_movimento_caixa.mov_historico,'
      '    tb_movimento_caixa.mov_observacao,'
      '    tb_movimento_caixa.mov_status,'
      '    tb_movimento_caixa.mov_plano_conta,'
      '    tb_movimento_caixa.mov_especie_moeda,'
      '    tb_movimento_caixa.mov_origem,'
      '    tb_movimento_caixa.mov_id_origem,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_caixa.cax_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_movimento_caixa'
      
        '   left outer join tb_plano_conta on (tb_movimento_caixa.mov_pla' +
        'no_conta = tb_plano_conta.plc_id)'
      
        '   left outer join tb_caixa on (tb_movimento_caixa.mov_caixa = t' +
        'b_caixa.cax_id)'
      
        '   left outer join tb_usuario on (tb_movimento_caixa.mov_usuario' +
        ' = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_movimento_caixa.mov_empresa = :mov_empresa)'
      '     and'
      '      (tb_movimento_caixa.mov_origem = '#39'CARGA'#39') '
      '     and'
      '      (tb_movimento_caixa.mov_id_origem = :mov_id_origem)'
      '   )'
      '   order by tb_movimento_caixa.mov_id desc')
    Left = 547
    Top = 351
    ParamData = <
      item
        Name = 'MOV_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MOV_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_EMPRESA: TIntegerField
      FieldName = 'MOV_EMPRESA'
      Origin = 'MOV_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MOV_ID'
      Origin = 'MOV_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'MOV_CAIXA'
      Origin = 'MOV_CAIXA'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DEBITO_CREDITO: TStringField
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'MOV_DEBITO_CREDITO'
      Origin = 'MOV_DEBITO_CREDITO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'MOV_DT_EMISSAO'
      Origin = 'MOV_DT_EMISSAO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'MOV_VALOR'
      Origin = 'MOV_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_COMPENSADO: TStringField
      DisplayLabel = 'Compensado'
      FieldName = 'MOV_COMPENSADO'
      Origin = 'MOV_COMPENSADO'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_COMPENSADO: TDateField
      DisplayLabel = 'Dt. Compensa'#231#227'o'
      FieldName = 'MOV_DT_COMPENSADO'
      Origin = 'MOV_DT_COMPENSADO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_AGENDADO: TDateField
      DisplayLabel = 'Dt. Agendamento'
      FieldName = 'MOV_DT_AGENDADO'
      Origin = 'MOV_DT_AGENDADO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'MOV_USUARIO'
      Origin = 'MOV_USUARIO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data hora lan'#231'amento'
      FieldName = 'MOV_DT_LANCAMENTO'
      Origin = 'MOV_DT_LANCAMENTO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'MOV_HISTORICO'
      Origin = 'MOV_HISTORICO'
      Size = 100
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'MOV_OBSERVACAO'
      Origin = 'MOV_OBSERVACAO'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MOV_STATUS'
      Origin = 'MOV_STATUS'
      Size = 1
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_PLANO_CONTA: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'MOV_PLANO_CONTA'
      Origin = 'MOV_PLANO_CONTA'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Plano de Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_MOVIMENTO_CAIXAPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano de Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CAIXACAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_MOVIMENTO_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ESPECIE_MOEDA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Esp'#233'cie Moeda'
      FieldName = 'MOV_ESPECIE_MOEDA'
      Origin = 'MOV_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'MOV_ORIGEM'
      Origin = 'MOV_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'd. Origem'
      FieldName = 'MOV_ID_ORIGEM'
      Origin = 'MOV_ID_ORIGEM'
    end
    object fdqryLISTA_MOVIMENTO_CAIXAMOV_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'MOV_FECHAMENTO'
      Origin = 'MOV_FECHAMENTO'
    end
  end
  object dsLISTA_MOVIMENTO_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_MOVIMENTO_CAIXA
    Left = 547
    Top = 401
  end
  object fdqryLISTA_PAGAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pagamento.pag_id,'
      '    tb_pagamento.pag_empresa,'
      '    tb_pagamento.pag_tipo,'
      '    tb_pagamento.pag_status,'
      '    tb_pagamento.pag_fornecedor,'
      '    tb_pagamento.pag_dt_emissao,'
      '    tb_pagamento.pag_dt_vencimento,'
      '    tb_pagamento.pag_dt_lancamento,'
      '    tb_pagamento.pag_documento,'
      
        '    (tb_pagamento.pag_parcela || '#39'/'#39' || tb_pagamento.pag_nr_parc' +
        'elas) as PARCELA,'
      '    tb_pagamento.pag_valor,'
      '    tb_pagamento.pag_valor_desconto,'
      '    tb_pagamento.pag_valor_acrescimo,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagament' +
        'o.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acres' +
        'cimo, 0) ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_ABERTO,'
      
        '    ( coalesce(tb_pagamento.pag_valor, 0) - coalesce(tb_pagament' +
        'o.pag_valor_desconto, 0) + coalesce(tb_pagamento.pag_valor_acres' +
        'cimo, 0) ) -'
      
        '    (select coalesce(valor_aberto, 0) from sp_pagamento_aberto(t' +
        'b_pagamento.pag_empresa, tb_pagamento.pag_id, current_date)) as ' +
        'VALOR_PAGO,'
      '    tb_pagamento.pag_usuario,'
      '    tb_pagamento.pag_aberto,'
      '    tb_pagamento.pag_selecionado,'
      '    tb_pagamento.pag_observacao,'
      '    tb_pagamento.pag_origem,'
      '    tb_pagamento.pag_plano_contas,'
      '    tb_pagamento.pag_conta_debito,'
      '    tb_pagamento.pag_conta_credito,'
      '    tb_pagamento.pag_id_origem,'
      '    (select first 1 tb_pagamento_item.pit_dt_acao'
      '    from tb_pagamento_item'
      '    where '
      
        '          (tb_pagamento_item.pit_empresa = tb_pagamento.pag_empr' +
        'esa)'
      '       and '
      
        '          (tb_pagamento_item.pit_pagamento = tb_pagamento.pag_id' +
        ')'
      '       and'
      '          (tb_pagamento_item.pit_acao = '#39'PG'#39')'
      
        '     order by tb_pagamento_item.pit_sequencial desc) as Data_Ult' +
        '_Pag,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao'
      'from tb_pagamento'
      
        '   left outer join tb_plano_conta on (tb_pagamento.pag_plano_con' +
        'tas = tb_plano_conta.plc_id)'
      
        '   left outer join tb_fornecedor on (tb_pagamento.pag_fornecedor' +
        ' = tb_fornecedor.for_id)'
      'where '
      '   ('
      '      (tb_pagamento.pag_empresa = :pag_empresa)'
      '   and '
      '      (tb_pagamento.pag_origem = '#39'CARGA'#39')'
      '   and '
      '      (tb_pagamento.pag_id_origem = :pag_id_origem)'
      '   )'
      'order by tb_pagamento.pag_id desc')
    Left = 724
    Top = 206
    ParamData = <
      item
        Name = 'PAG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PAG_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PAGAMENTOPAG_EMPRESA: TIntegerField
      FieldName = 'PAG_EMPRESA'
      Origin = 'PAG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTOPAG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PAG_STATUS'
      Origin = 'PAG_STATUS'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'PAG_TIPO'
      Origin = 'PAG_TIPO'
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PAG_ID'
      Origin = 'PAG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'PAG_DT_EMISSAO'
      Origin = 'PAG_DT_EMISSAO'
    end
    object fdqryLISTA_PAGAMENTOPAG_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'PAG_DOCUMENTO'
      Origin = 'PAG_DOCUMENTO'
    end
    object fdqryLISTA_PAGAMENTOPARCELA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Parcela'
      FieldName = 'PARCELA'
      Origin = 'PARCELA'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryLISTA_PAGAMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOVALOR_ABERTO: TBCDField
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
    object fdqryLISTA_PAGAMENTOPAG_FORNECEDOR: TIntegerField
      DisplayLabel = 'Fornecedor'
      FieldName = 'PAG_FORNECEDOR'
      Origin = 'PAG_FORNECEDOR'
    end
    object fdqryLISTA_PAGAMENTOFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PAGAMENTOPAG_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'PAG_DT_LANCAMENTO'
      Origin = 'PAG_DT_LANCAMENTO'
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'PAG_VALOR'
      Origin = 'PAG_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'PAG_VALOR_DESCONTO'
      Origin = 'PAG_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'scimo'
      FieldName = 'PAG_VALOR_ACRESCIMO'
      Origin = 'PAG_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_USUARIO: TIntegerField
      FieldName = 'PAG_USUARIO'
      Origin = 'PAG_USUARIO'
    end
    object fdqryLISTA_PAGAMENTOPAG_ABERTO: TStringField
      FieldName = 'PAG_ABERTO'
      Origin = 'PAG_ABERTO'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTOPAG_SELECIONADO: TStringField
      FieldName = 'PAG_SELECIONADO'
      Origin = 'PAG_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_PAGAMENTOPAG_OBSERVACAO: TBlobField
      FieldName = 'PAG_OBSERVACAO'
      Origin = 'PAG_OBSERVACAO'
    end
    object fdqryLISTA_PAGAMENTOPAG_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'PAG_ORIGEM'
      Origin = 'PAG_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_PAGAMENTOPAG_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'PAG_ID_ORIGEM'
      Origin = 'PAG_ID_ORIGEM'
    end
    object fdqryLISTA_PAGAMENTOPAG_PLANO_CONTAS: TIntegerField
      FieldName = 'PAG_PLANO_CONTAS'
      Origin = 'PAG_PLANO_CONTAS'
    end
    object fdqryLISTA_PAGAMENTOPLC_CODIGO: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'Plano Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_PAGAMENTOPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PAGAMENTODATA_ULT_PAG: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Pag.'
      FieldName = 'DATA_ULT_PAG'
      Origin = 'DATA_ULT_PAG'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PAGAMENTOVALOR_PAGO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Pago'
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PAGAMENTOPAG_CONTA_DEBITO: TIntegerField
      FieldName = 'PAG_CONTA_DEBITO'
      Origin = 'PAG_CONTA_DEBITO'
    end
    object fdqryLISTA_PAGAMENTOPAG_CONTA_CREDITO: TIntegerField
      FieldName = 'PAG_CONTA_CREDITO'
      Origin = 'PAG_CONTA_CREDITO'
    end
  end
  object dsLISTA_PAGAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PAGAMENTO
    Left = 724
    Top = 256
  end
  object frxREL_ACERTO_CARGA: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42972.460196030090000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure DespesasOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaMov.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaMov.Color := clWhite;  '
      'end;'
      ''
      'procedure PagamentosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaPgto.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaPgto.Color := clWhite;  '
      'end;'
      ''
      'procedure CreditosOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinhaCred.Color := $00EBEBEB'
      '  else'
      '   mmoLinhaCred.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 921
    Top = 450
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
      end
      item
        DataSet = frxdbdtstREL_ACER_MOVI
        DataSetName = 'frxDBDatasetREL_ACER_MOVI'
      end
      item
        DataSet = frxdbdtstREL_ACER_PGTO
        DataSetName = 'frxDBDatasetREL_ACER_PGTO'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelAcertoCarga: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
      DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897637800000000000
        Top = 899.528140000000000000
        Width = 755.906000000000000000
        object Memo35: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897637800000000000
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
          Top = 1.889763779527580000
          Width = 373.333333330000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209530000000000
          Top = 1.889763779527580000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Despesas: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 464.882190000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'DespesasOnBeforePrint'
        DataSet = frxdbdtstREL_ACER_MOVI
        DataSetName = 'frxDBDatasetREL_ACER_MOVI'
        Filter = '<frxDBDatasetREL_ACER_MOVI."MOV_DEBITO_CREDITO"> = '#39'D'#39
        RowCount = 0
        object mmoLinhaMov: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 1.799628570000000000
          Width = 351.496077640000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_ACER_MOVI."MOV_HISTORICO"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 1.799628570000000000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          AutoWidth = True
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Abs(<frxDBDatasetREL_ACER_MOVI."MOV_VALOR">)]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 355.000000000000000000
          Top = 1.799628570000000000
          Width = 300.629904170000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_ACER_MOVI."PLC_CODIGO"] - [frxDBDatasetREL_ACER' +
              '_MOVI."PLC_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object Rodape_Despesas: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 510.236550000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 566.871091780000000000
          Top = 2.927024760000000000
          Width = 88.758812390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL ==>')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object mmTotMov: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 2.927024760000000000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haRight
          Memo.UTF8W = (
            '[Abs(SUM(<frxDBDatasetREL_ACER_MOVI."MOV_VALOR">,Despesas))]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 135.307086610000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 57.148101610000000000
          Width = 755.906000000000000000
          Height = 77.480314960629900000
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
          AllowVectorExport = True
          Top = 1.911873810000000000
          Width = 200.840136670000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Acerto de Carga')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 471.971193030000000000
          Top = 1.911873810000000000
          Width = 281.574803150000000000
          Height = 52.913407800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 57.000000000000000000
          Top = 57.148101610000000000
          Width = 355.837662370000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_ID">] - [<frxDBDatasetIMPRIMI' +
              'R_CARGA."CARG_DESCRICAO">]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmTotalCarga: TfrxMemoView
          AllowVectorExport = True
          Left = 632.601114290000000000
          Top = 57.148101610000000000
          Width = 120.944881890000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Top = 57.148101610000000000
          Width = 57.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'CARGA:')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 576.000000000000000000
          Top = 57.148101610000000000
          Width = 57.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'VALOR:')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 57.000000000000000000
          Top = 76.102350000000000000
          Width = 100.837662370000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_PLACA"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Top = 76.102350000000000000
          Width = 57.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'PLACA:')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 260.000000000000000000
          Top = 76.543290000000000000
          Width = 494.362202280000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."TRANSP_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 170.000000000000000000
          Top = 76.102350000000000000
          Width = 90.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'MOTORISTA:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 89.000000000000000000
          Top = 95.102350000000000000
          Width = 79.821892370000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_DT_SAIDA"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Top = 95.102350000000000000
          Width = 88.818897640000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA SAIDA:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 292.000000000000000000
          Top = 95.102350000000000000
          Width = 79.748031500000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_DT_CHEGADA"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 177.000000000000000000
          Top = 95.102350000000000000
          Width = 115.275607640000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA CHEGADA:')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 74.000000000000000000
          Top = 114.102350000000000000
          Width = 59.042362370000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_KM_SAIDA"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Top = 114.102350000000000000
          Width = 73.700777640000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'KM SAIDA:')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 241.000000000000000000
          Top = 114.102350000000000000
          Width = 59.042362370000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_KM_CHEGADA"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 141.000000000000000000
          Top = 114.102350000000000000
          Width = 100.157487640000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'KM CHEGADA:')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 401.000000000000000000
          Top = 114.102350000000000000
          Width = 59.042362370000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_KM_GASTO"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 308.000000000000000000
          Top = 114.102350000000000000
          Width = 92.598427640000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'KM RODADO:')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 576.000000000000000000
          Top = 114.102350000000000000
          Width = 59.042362370000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_LITROS_GASTO"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 468.000000000000000000
          Top = 114.102350000000000000
          Width = 107.716547640000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'TOTAL LITROS:')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 694.000000000000000000
          Top = 114.102350000000000000
          Width = 60.472440940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_KM_LITRO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 643.000000000000000000
          Top = 114.102350000000000000
          Width = 51.157487640000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'MEDIA:')
          ParentFont = False
        end
      end
      object Rodape_Pgto: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 680.315400000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 566.871091780000000000
          Top = 2.927024760000000000
          Width = 88.758812390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL ==>')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object mmTotPgto: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 2.927024760000000000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetREL_ACER_PGTO."PAG_VALOR">,Pagamentos)]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
      end
      object Cab_Despesas: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 55.094427170000000000
        Top = 385.512060000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 55.094427170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 34.307023150000000000
          Width = 351.496077640000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 34.307023150000000000
          Width = 94.488250000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR R$')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000000000
          Width = 755.906000000000000000
          Height = 24.566934020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = 15461355
          Memo.UTF8W = (
            'DESPESAS')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 355.000000000000000000
          Top = 34.307023150000000000
          Width = 300.629904170000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'PLANO DE CONTAS')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Cab_Pgto: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 55.094427170000000000
        Top = 555.590910000000000000
        Width = 755.906000000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 55.094427170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 34.307023150000000000
          Width = 351.496077640000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 34.307023150000000000
          Width = 94.488250000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR R$')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000000000
          Width = 755.906000000000000000
          Height = 24.566934020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Fill.BackColor = 15461355
          Memo.UTF8W = (
            'PAGAMENTOS')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 355.000000000000000000
          Top = 34.307023150000000000
          Width = 300.629904170000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'PLANO DE CONTAS')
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
        Height = 20.787401570000000000
        Top = 634.961040000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PagamentosOnBeforePrint'
        DataSet = frxdbdtstREL_ACER_PGTO
        DataSetName = 'frxDBDatasetREL_ACER_PGTO'
        RowCount = 0
        object mmoLinhaPgto: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Top = 1.799628570000000000
          Width = 351.496077640000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_ACER_PGTO."PAG_FORNECEDOR"] - [frxDBDatasetREL_' +
              'ACER_PGTO."FOR_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 1.799628570000000000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          AutoWidth = True
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetREL_ACER_PGTO."PAG_VALOR"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 355.000000000000000000
          Top = 1.799628570000000000
          Width = 300.629904170000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_ACER_PGTO."PLC_CODIGO"] - [frxDBDatasetREL_ACER' +
              '_PGTO."PLC_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 114.677180000000000000
        Top = 763.465060000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 544.000000000000000000
          Top = 30.889763780000000000
          Width = 112.758812390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CUSTO CARGA ==>')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object mmTotalCusto: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 30.889763780000000000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haRight
          Memo.UTF8W = (
            '[(mmTotMov.Value + mmTotPgto.Value) - mmTotCredito.Value]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 544.000000000000000000
          Top = 50.613790000000000000
          Width = 112.758812390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '% DA CARGA ==>')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 50.613790000000000000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haRight
          Memo.UTF8W = (
            '[((mmTotalCusto.Value * 100) / mmTotalCarga.Value)]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 2.534940000000000000
          Width = 755.906000000000000000
          Height = 24.566934020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Fill.BackColor = 15461355
          Memo.UTF8W = (
            'RESUMO')
          ParentFont = False
          VAlign = vaCenter
        end
        object frxDBDatasetIMPRIMIR_CARGACARG_OBSERVACAO: TfrxMemoView
          AllowVectorExport = True
          Top = 30.889763780000000000
          Width = 540.472790000000000000
          Height = 37.039370080000000000
          DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
          DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_INFORMACOES_ACERTO"]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Top = 87.534940000000000000
          Width = 540.472790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Ass: ___________________________________________________________' +
              '__________')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Creditos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 294.803340000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'CreditosOnBeforePrint'
        DataSet = frxdbdtstREL_ACER_MOVI
        DataSetName = 'frxDBDatasetREL_ACER_MOVI'
        Filter = '<frxDBDatasetREL_ACER_MOVI."MOV_DEBITO_CREDITO"> = '#39'C'#39
        RowCount = 0
        object mmoLinhaCred: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 1.799628570000000000
          Width = 351.496077640000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetREL_ACER_MOVI."MOV_HISTORICO"]')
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
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 1.799628570000000000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          AutoWidth = True
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Abs(<frxDBDatasetREL_ACER_MOVI."MOV_VALOR">)]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 355.000000000000000000
          Top = 1.799628570000000000
          Width = 300.629904170000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDatasetREL_ACER_MOVI."PLC_CODIGO"] - [frxDBDatasetREL_ACER' +
              '_MOVI."PLC_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object Rodape_Credito: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401570000000000
        Top = 340.157700000000000000
        Width = 755.906000000000000000
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Left = 566.871091780000000000
          Top = 2.927024760000000000
          Width = 88.758812390000000000
          Height = 17.007874020000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'TOTAL ==>')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
        object mmTotCredito: TfrxMemoView
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 2.927024760000000000
          Width = 94.488250000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Fill.BackColor = 15461355
          HAlign = haRight
          Memo.UTF8W = (
            '[Abs(SUM(<frxDBDatasetREL_ACER_MOVI."MOV_VALOR">,Creditos))]')
          ParentFont = False
          WordWrap = False
          Wysiwyg = False
        end
      end
      object Cab_Credito: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 55.094427170000000000
        Top = 215.433210000000000000
        Width = 755.906000000000000000
        object Memo55: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 55.094427170000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Top = 34.307023150000000000
          Width = 351.496077640000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 661.417750000000000000
          Top = 34.307023150000000000
          Width = 94.488250000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR R$')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Top = 1.889763780000000000
          Width = 755.906000000000000000
          Height = 24.566934020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Fill.BackColor = 15461355
          Memo.UTF8W = (
            'CR'#201'DITOS')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 355.000000000000000000
          Top = 34.307023150000000000
          Width = 300.629904170000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'PLANO DE CONTAS')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxdbdtstREL_ACER_MOVI: TfrxDBDataset
    UserName = 'frxDBDatasetREL_ACER_MOVI'
    CloseDataSource = False
    FieldAliases.Strings = (
      'MOV_EMPRESA=MOV_EMPRESA'
      'MOV_ID=MOV_ID'
      'MOV_CAIXA=MOV_CAIXA'
      'MOV_DEBITO_CREDITO=MOV_DEBITO_CREDITO'
      'MOV_DT_EMISSAO=MOV_DT_EMISSAO'
      'MOV_VALOR=MOV_VALOR'
      'MOV_COMPENSADO=MOV_COMPENSADO'
      'MOV_DT_COMPENSADO=MOV_DT_COMPENSADO'
      'MOV_DT_AGENDADO=MOV_DT_AGENDADO'
      'MOV_USUARIO=MOV_USUARIO'
      'MOV_DT_LANCAMENTO=MOV_DT_LANCAMENTO'
      'MOV_HISTORICO=MOV_HISTORICO'
      'MOV_OBSERVACAO=MOV_OBSERVACAO'
      'MOV_STATUS=MOV_STATUS'
      'MOV_PLANO_CONTA=MOV_PLANO_CONTA'
      'PLC_CODIGO=PLC_CODIGO'
      'PLC_DESCRICAO=PLC_DESCRICAO'
      'CAX_DESCRICAO=CAX_DESCRICAO'
      'USU_NOME=USU_NOME'
      'MOV_ESPECIE_MOEDA=MOV_ESPECIE_MOEDA'
      'MOV_ORIGEM=MOV_ORIGEM'
      'MOV_ID_ORIGEM=MOV_ID_ORIGEM'
      'MOV_FECHAMENTO=MOV_FECHAMENTO')
    DataSet = fdqryLISTA_MOVIMENTO_CAIXA
    BCDToCurrency = False
    DataSetOptions = []
    Left = 921
    Top = 353
  end
  object frxdbdtstREL_ACER_PGTO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_ACER_PGTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PAG_EMPRESA=PAG_EMPRESA'
      'PAG_STATUS=PAG_STATUS'
      'PAG_TIPO=PAG_TIPO'
      'PAG_ID=PAG_ID'
      'PAG_DT_EMISSAO=PAG_DT_EMISSAO'
      'PAG_DOCUMENTO=PAG_DOCUMENTO'
      'PARCELA=PARCELA'
      'PAG_DT_VENCIMENTO=PAG_DT_VENCIMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'VALOR_ABERTO=VALOR_ABERTO'
      'PAG_FORNECEDOR=PAG_FORNECEDOR'
      'FOR_RSOCIAL_NOME=FOR_RSOCIAL_NOME'
      'PAG_DT_LANCAMENTO=PAG_DT_LANCAMENTO'
      'PAG_VALOR=PAG_VALOR'
      'PAG_VALOR_DESCONTO=PAG_VALOR_DESCONTO'
      'PAG_VALOR_ACRESCIMO=PAG_VALOR_ACRESCIMO'
      'PAG_USUARIO=PAG_USUARIO'
      'PAG_ABERTO=PAG_ABERTO'
      'PAG_SELECIONADO=PAG_SELECIONADO'
      'PAG_OBSERVACAO=PAG_OBSERVACAO'
      'PAG_ORIGEM=PAG_ORIGEM'
      'PAG_ID_ORIGEM=PAG_ID_ORIGEM'
      'PAG_PLANO_CONTAS=PAG_PLANO_CONTAS'
      'PLC_CODIGO=PLC_CODIGO'
      'PLC_DESCRICAO=PLC_DESCRICAO'
      'DATA_ULT_PAG=DATA_ULT_PAG'
      'VALOR_PAGO=VALOR_PAGO'
      'PAG_CONTA_DEBITO=PAG_CONTA_DEBITO'
      'PAG_CONTA_CREDITO=PAG_CONTA_CREDITO')
    DataSet = fdqryLISTA_PAGAMENTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 921
    Top = 403
  end
  object fdqryIMPRIMIR_CARGA_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_produto || '#39'.'#39' || tb_pedido_venda_item' +
        '_grade.pevg_grade'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_produto'
      '    end as codigo_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'tb_pedido_venda_item.pevi_descricao || '#39'.'#39' || tb_grade.gra_descr' +
        'icao'
      
        '                                                  else tb_pedido' +
        '_venda_item.pevi_descricao'
      '    end as pevi_descricao,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then ' +
        'sum(tb_pedido_venda_item_grade.pevg_quantidade)'
      
        '                                                  else sum(tb_pe' +
        'dido_venda_item.pevi_quantidade)'
      '    end as Quantidade'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on  (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id)'
      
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
      '      (tb_pedido_venda.pev_carga = :pev_carga)'
      '   )'
      '   group by tb_pedido_venda_item.pevi_utilizar_grade,'
      '            codigo_produto,'
      '            pevi_un_venda,'
      '            pevi_descricao'
      '   order by pevi_descricao')
    Left = 921
    Top = 256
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
    object fdqryIMPRIMIR_CARGA_PRODUTOPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOPEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 100
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOQUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryIMPRIMIR_CARGA_PRODUTOCODIGO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CODIGO_PRODUTO'
      Origin = 'CODIGO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
  end
  object frxdbIMPRIMIR_CARGA_PRODUTO: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_CARGA_PRODUTO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEVI_PEDIDO_VENDA=PEVI_PEDIDO_VENDA'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'QUANTIDADE=QUANTIDADE')
    DataSet = fdqryIMPRIMIR_CARGA_PRODUTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1113
    Top = 256
  end
  object fdqryIMPRIMIR_CARGA_ITEM_PED: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    tb_pedido_venda_item.pevi_pedido_venda,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when  '#39'S'#39' then' +
        ' tb_pedido_venda_item.pevi_produto || '#39'.'#39' || tb_pedido_venda_ite' +
        'm_grade.pevg_grade'
      
        '                                                            else' +
        ' tb_pedido_venda_item.pevi_produto'
      '    end as pevi_produto,'
      '    tb_pedido_venda_item.pevi_un_venda,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when  '#39'S'#39' then' +
        ' tb_pedido_venda_item.pevi_descricao || '#39' - '#39' || tb_grade.gra_de' +
        'scricao'
      
        '                                                            else' +
        ' tb_pedido_venda_item.pevi_descricao'
      '    end as pevi_descricao,'
      
        '    case tb_pedido_venda_item.pevi_utilizar_grade when  '#39'S'#39' then' +
        ' sum(tb_pedido_venda_item_grade.pevg_quantidade)'
      
        '                                                            else' +
        ' sum(tb_pedido_venda_item.pevi_quantidade)'
      '    end as Quantidade'
      'from tb_pedido_venda_item'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda_item.pevi' +
        '_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_ite' +
        'm.pevi_pedido_venda = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_produto on (tb_pedido_venda_item.pevi_empr' +
        'esa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pro' +
        'duto = tb_produto.prd_id)'
      
        '   left outer join tb_prod_marca on (tb_produto.prd_marca = tb_p' +
        'rod_marca.pmar_id)'
      
        '   left outer join tb_prod_grupo on  (tb_produto.prd_grupo = tb_' +
        'prod_grupo.pgru_id)'
      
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
      '      (tb_pedido_venda.pev_carga = :pev_carga)'
      '   )'
      '   group by tb_pedido_venda_item.pevi_pedido_venda,'
      '            pevi_produto,'
      '            tb_pedido_venda_item.pevi_un_venda,'
      '            pevi_descricao,'
      '            tb_pedido_venda_item.pevi_utilizar_grade   '
      ''
      '   order by pevi_descricao')
    Left = 921
    Top = 306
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
    object fdqryIMPRIMIR_CARGA_ITEM_PEDPEVI_PEDIDO_VENDA: TIntegerField
      FieldName = 'PEVI_PEDIDO_VENDA'
      Origin = 'PEVI_PEDIDO_VENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PEDPEVI_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 23
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PEDPEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PEDPEVI_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 183
    end
    object fdqryIMPRIMIR_CARGA_ITEM_PEDQUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
  end
  object frxCargaCarregamento: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43339.608522523100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vTmImpresso: double;'
      '    '
      'procedure Titulo_RelatorioOnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  vDir: string;                                        '
      'begin'
      '  vDir := <vLogoMarca>;'
      '  if (vDir <> '#39#39') then                          '
      '    LogoMarca.Picture.LoadFromFile(vDir);'
      '                   '
      
        '  vTmImpresso := Titulo_Relatorio.Height;                       ' +
        '    '
      'end;  '
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTmImpresso := vTmImpresso + GroupHeader1.Height;           '
      'end;  '
      '             '
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTmImpresso := vTmImpresso + MasterData1.Height;'
      'end;'
      ''
      'procedure GroupFooterOnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  vTamanhoDetail: double;                              '
      'begin'
      ''
      
        '  if <frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_OBSERVACAO"> = '#39#39' ' +
        'then'
      '  begin              '
      '    mmObservacao.Visible := False;'
      '    GroupFooter.Stretched := False;'
      '    GroupFooter.Height := 20;                        '
      '  end            '
      '  else'
      '  begin              '
      '    mmObservacao.Visible := True;'
      '    GroupFooter.Stretched := True;        '
      '  end;                    '
      '  '
      '  vTmImpresso := vTmImpresso + GroupFooter.Height;'
      ''
      
        '  vTamanhoDetail := (<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_QT' +
        'DE_ITENS"> * DetailData1.Height);'
      '        '
      
        '  if ((vTmImpresso + vTamanhoDetail + MasterData1.Height + Group' +
        'Footer.Height) > 790)'
      '  then'
      '    GroupHeader1.StartNewPage := True'
      '  else'
      '    GroupHeader1.StartNewPage := False;'
      'end;'
      ''
      'begin'
      ''
      '  vTmImpresso := 0;                         '
      '                        '
      'end.')
    Left = 1113
    Top = 403
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
      end
      item
        DataSet = frxdbIMPRIMIR_CARGA_ITEM_PED
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_ITEM_PED'
      end
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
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
        Name = 'vLogoMarca'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelCargaCarregamentoIndustrial: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.897637800000000000
        Top = 699.213050000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209530000000000
          Top = 1.889763779999953000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 138.538795450000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Titulo_RelatorioOnBeforePrint'
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = -1.047619050000000000
          Top = 57.467924430000000000
          Width = 755.906000000000000000
          Height = 81.070871020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 114.000000000000000000
          Top = 0.911873810000003000
          Width = 638.871676670000000000
          Height = 26.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Relat'#243'rio de Carregamento')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 114.000000000000000000
          Top = 28.911873810000000000
          Width = 639.291358110000000000
          Height = 21.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 59.164967170000000000
          Width = 532.380952370000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CARGA: [<frxDBDatasetIMPRIMIR_CARGA."CARG_ID">] - [<frxDBDataset' +
              'IMPRIMIR_CARGA."CARG_DESCRICAO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 35.601114290000000000
          Top = 78.164967170000000000
          Width = 222.257266660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[<frxDBDatasetIMPRIMIR_CARGA."CARG_DT_SAIDA">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 91.000000000000000000
          Top = 97.403062410000000000
          Width = 662.190476180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_TRANSPORTADOR">] - [<frxDBDat' +
              'asetIMPRIMIR_CARGA."TRANSP_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 115.641157650000000000
          Width = 312.694186180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_VEICULO">] - [<frxDBDatasetIM' +
              'PRIMIR_CARGA."VEI_DESCRICAO"> ]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 422.857142850000000000
          Top = 115.641157650000000000
          Width = 76.008966180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."VEI_PLACA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 567.714285710000000000
          Top = 115.641157650000000000
          Width = 185.174396180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_AJUDANTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 78.102350000000000000
          Width = 35.708720000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 97.102350000000000000
          Width = 90.519790000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 115.641157650000000000
          Width = 52.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Ve'#237'culo:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 370.000000000000000000
          Top = 115.641157650000000000
          Width = 52.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 115.641157650000000000
          Width = 63.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ajudante:')
          ParentFont = False
          VAlign = vaCenter
        end
        object LogoMarca: TfrxPictureView
          AllowVectorExport = True
          Top = 0.911873810000003000
          Width = 111.488250000000000000
          Height = 49.133877800000000000
          Center = True
          Frame.Typ = []
          KeepAspectRatio = False
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 217.354360000000000000
        Top = 241.889920000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        AllowSplit = True
        DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
        PrintIfDetailEmpty = True
        RowCount = 0
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 217.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 23.968150000000010000
          Width = 69.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Tipo Frete:')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 70.000000000000000000
          Top = 23.968150000000010000
          Width = 122.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_TIPO_FRETE"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 542.000000000000000000
          Top = 23.968150000000010000
          Width = 212.047310000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              'Ordem Entrega: [FormatMaskText('#39'00000000'#39', <frxDBDatasetIMPRIMIR' +
              '_CARGA_PEDIDOS."CARGI_ORDEM_ENTREGA">)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 50.000000000000000000
          Top = 43.172850000000010000
          Width = 703.883426180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_CLIENTE">] - [frxDBDat' +
              'asetIMPRIMIR_CARGA_PEDIDOS."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 43.172850000000010000
          Width = 48.519790000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cliente:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 60.000000000000000000
          Top = 61.968150000000010000
          Width = 397.544836180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_FANTASIA_APELIDO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 61.968150000000010000
          Width = 59.078850000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Fantasia:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 537.000000000000000000
          Top = 61.968150000000010000
          Width = 216.544836180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_CNPJ_CPF"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 465.000000000000000000
          Top = 61.968150000000010000
          Width = 72.078850000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CNPJ/CPF:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 65.000000000000000000
          Top = 80.968150000000010000
          Width = 688.765306180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_ENDERECO">] [<frxDBDat' +
              'asetIMPRIMIR_CARGA_PEDIDOS."CLI_NUMERO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 80.968150000000010000
          Width = 63.519790000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 46.000000000000000000
          Top = 99.968150000000010000
          Width = 707.662956180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_BAIRRO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 99.968150000000010000
          Width = 44.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 51.000000000000000000
          Top = 118.968150000000000000
          Width = 328.867656180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CID_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 118.968150000000000000
          Width = 49.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 446.000000000000000000
          Top = 118.968150000000000000
          Width = 41.544836180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."EST_SIGLA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 417.000000000000000000
          Top = 118.968150000000000000
          Width = 29.078850000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 567.000000000000000000
          Top = 118.968150000000000000
          Width = 91.820346180000000000
          Height = 18.897637800000000000
          DataField = 'CLI_CEP'
          DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
          DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 530.000000000000000000
          Top = 118.968150000000000000
          Width = 37.078850000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 137.968150000000000000
          Width = 58.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 60.000000000000000000
          Top = 137.968150000000000000
          Width = 319.820346180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."CLI_TELEFONE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 156.968150000000000000
          Width = 52.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Pedido:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 54.000000000000000000
          Top = 156.968150000000000000
          Width = 319.820346180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[FormatMaskText('#39'0000000'#39', <frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."' +
              'PEV_ID">)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 177.968150000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = cl3DLight
          HAlign = haCenter
          Memo.UTF8W = (
            'Rela'#231#227'o de Itens')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 198.456710000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 83.000000000000000000
          Top = 198.456710000000000000
          Width = 132.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 217.000000000000000000
          Top = 198.456710000000000000
          Width = 265.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Item')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 447.128944290000000000
          Top = 156.968150000000000000
          Width = 101.312306660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 381.732530000000000000
          Top = 156.968150000000000000
          Width = 62.165430000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 644.444034290000000000
          Top = 156.968150000000000000
          Width = 101.312306660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_DT_FATURAMENTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 556.031850000000000000
          Top = 156.968150000000000000
          Width = 84.842610000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Faturamento:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 0.984230000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_ID"'
      end
      object GroupFooter: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 63.677180000000000000
        Top = 525.354670000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooterOnBeforePrint'
        AllowSplit = True
        Stretched = True
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 63.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object mmObservacao: TfrxMemoView
          AllowVectorExport = True
          Top = 24.000000000000110000
          Width = 755.906000000000000000
          Height = 39.677180000000000000
          StretchMode = smActualHeight
          DataSet = frxdbdtstIMPRIMIR_CARGA_PEDIDOS
          DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_PEDIDOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Observa'#231#227'o Pedido:'
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_OBSERVACAO"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 192.000000000000000000
          Top = 2.440320000000042000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Volumes: [frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_VOLUME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 401.000000000000000000
          Top = 2.440320000000042000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'M3: [frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_METRAGEM_CUBICA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 606.039580000000000000
          Top = 2.440320000000042000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Peso: [frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_PESO_BRUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.677180000000000000
        Top = 650.079160000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ReportSummary1OnBeforePrint'
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 192.000000000000000000
          Top = 1.960109999999986000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Volumes: [frxDBDatasetIMPRIMIR_CARGA."CARG_VOLUMES"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 401.000000000000000000
          Top = 1.960109999999986000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'M3: [frxDBDatasetIMPRIMIR_CARGA."CARG_METRAGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 606.039580000000000000
          Top = 1.960109999999986000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Peso: [frxDBDatasetIMPRIMIR_CARGA."CARG_PESO_BRUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 483.779840000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'DetailData1OnBeforePrint'
        DataSet = frxdbIMPRIMIR_CARGA_ITEM_PED
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA_ITEM_PED'
        Filter = 
          '<frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_ID">=<frxDBDatasetIMPRI' +
          'MIR_CARGA_ITEM_PED."PEVI_PEDIDO_VENDA">'
        RowCount = 0
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 0.377952760000027900
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_ITEM_PED."QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 83.000000000000000000
          Top = 0.377952755905539600
          Width = 132.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_ITEM_PED."PEVI_PRODUTO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 217.000000000000000000
          Top = 0.377952760000027900
          Width = 538.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_ITEM_PED."PEVI_DESCRICAO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 1081.310454290000000000
          Top = 14.180737169999990000
          Width = 101.312306660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA_PEDIDOS."PEV_DT_EMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 990.236860000000000000
          Top = 14.118119999999980000
          Width = 88.622140000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data Emiss'#227'o:')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxdbIMPRIMIR_CARGA_ITEM_PED: TfrxDBDataset
    UserName = 'frxDBDatasetIMPRIMIR_CARGA_ITEM_PED'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEVI_PEDIDO_VENDA=PEVI_PEDIDO_VENDA'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'QUANTIDADE=QUANTIDADE')
    DataSet = fdqryIMPRIMIR_CARGA_ITEM_PED
    BCDToCurrency = False
    DataSetOptions = []
    Left = 1113
    Top = 306
  end
  object frxResumoProdutos: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43192.720054062500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '   '
      'procedure Titulo_RelatorioOnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  vDir: string;                                        '
      'begin'
      '  vDir := <vLogoMarca>;'
      '  if (vDir <> '#39#39') then                          '
      '    LogoMarca.Picture.LoadFromFile(vDir)'
      '  else'
      '    LogoMarca.Clear;                          '
      'end;'
      ''
      'procedure ItensOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := clBtnFace'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      '  '
      '  if <ResumoProdutos."PEVI_OBSERVACAO"> = '#39#39' then'
      '  begin             '
      '    mmoObs.Visible := False;'
      
        '    Itens.Height := 17;                                         ' +
        '             '
      '  end'
      '  else'
      '  begin             '
      '    mmoObs.Visible := True;'
      '    Itens.Height := 30;    '
      '  end;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 724
    Top = 401
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
      end
      item
        DataSet = frxdbdtstRESUMO_PRODUTOS
        DataSetName = 'ResumoProdutos'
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
        Name = 'vLogoMarca'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelCargaResumoProdutos: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.897637800000000000
        Top = 472.441250000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209530000000000
          Top = 1.889763779999896000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 34.818800000000000000
        Top = 283.464750000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ItensOnBeforePrint'
        DataSet = frxdbdtstRESUMO_PRODUTOS
        DataSetName = 'ResumoProdutos'
        RowCount = 0
        object Memo26: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 34.818800000000000000
          Frame.Typ = []
        end
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 34.818800000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ResumoProdutos."QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 132.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoProdutos."PEVI_PRODUTO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 2.000000000000000000
          Width = 498.921460000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoProdutos."PEVI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 632.071120000000000000
          Top = 2.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ResumoProdutos."PEVI_UN_VENDA"]')
          ParentFont = False
        end
        object mmoObs: TfrxMemoView
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 17.535250000000020000
          Width = 619.183056190000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'OBS: [ResumoProdutos."PEVI_OBSERVACAO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 42.574830000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        AllowSplit = True
        Condition = '<ResumoProdutos."PGRU_DESCRICAO">'
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 42.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 22.677179999999990000
          Width = 755.905999999999900000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Top = 22.677179999999990000
          Width = 132.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            ' C'#243'digo')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 134.370130000000000000
          Top = 22.677179999999990000
          Width = 495.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Item')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 22.677179999999990000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 632.071120000000000000
          Top = 22.677179999999990000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 1.559059999999988000
          Width = 737.094930000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Grupo: [ResumoProdutos."PGRU_DESCRICAO"]')
          ParentFont = False
        end
      end
      object GroupFooter: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.102350000000000000
        Top = 340.157700000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        AllowSplit = True
        Stretched = True
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.102350000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 575.803340000000000000
          Top = 1.440319999999986000
          Width = 179.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade: [SUM(<ResumoProdutos."QUANTIDADE">,Itens)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.677180000000000000
        Top = 423.307360000000000000
        Width = 755.906000000000000000
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 44.000000000000000000
          Top = 1.960109999999986000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Volumes: [frxDBDatasetIMPRIMIR_CARGA."CARG_VOLUMES"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 223.362090000000000000
          Top = 1.960109999999986000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'M3: [frxDBDatasetIMPRIMIR_CARGA."CARG_METRAGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 404.622140000000000000
          Top = 1.960109999999986000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Peso: [frxDBDatasetIMPRIMIR_CARGA."CARG_PESO_BRUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 575.268090000000000000
          Top = 1.960109999999986000
          Width = 179.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade: [SUM(<ResumoProdutos."QUANTIDADE">,itens)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 138.538795450000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Titulo_RelatorioOnBeforePrint'
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 57.467924430000000000
          Width = 755.906000000000000000
          Height = 81.070871020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 114.000000000000000000
          Top = 0.911873809999999500
          Width = 638.871676670000000000
          Height = 26.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Itens da Carga')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 114.000000000000000000
          Top = 28.911873810000000000
          Width = 639.291358110000000000
          Height = 21.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 59.164967170000000000
          Width = 532.380952370000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CARGA: [<frxDBDatasetIMPRIMIR_CARGA."CARG_ID">] - [<frxDBDataset' +
              'IMPRIMIR_CARGA."CARG_DESCRICAO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 35.601114290000000000
          Top = 78.164967170000000000
          Width = 222.257266660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[<frxDBDatasetIMPRIMIR_CARGA."CARG_DT_SAIDA">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 91.000000000000000000
          Top = 97.403062410000000000
          Width = 662.190476180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_TRANSPORTADOR">] - [<frxDBDat' +
              'asetIMPRIMIR_CARGA."TRANSP_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 115.641157650000000000
          Width = 312.694186180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_VEICULO">] - [<frxDBDatasetIM' +
              'PRIMIR_CARGA."VEI_DESCRICAO"> ]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 422.857142850000000000
          Top = 115.641157650000000000
          Width = 76.008966180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."VEI_PLACA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 567.714285710000000000
          Top = 115.641157650000000000
          Width = 185.174396180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_AJUDANTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 78.102350000000000000
          Width = 35.708720000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 97.102350000000000000
          Width = 90.519790000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 115.641157650000000000
          Width = 52.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Ve'#237'culo:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 370.000000000000000000
          Top = 115.641157650000000000
          Width = 52.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 115.641157650000000000
          Width = 63.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ajudante:')
          ParentFont = False
          VAlign = vaCenter
        end
        object LogoMarca: TfrxPictureView
          AllowVectorExport = True
          Top = 0.911873809999999500
          Width = 111.488250000000000000
          Height = 49.133877800000000000
          Center = True
          Frame.Typ = []
          KeepAspectRatio = False
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
      end
    end
  end
  object frxdbdtstRESUMO_PRODUTOS: TfrxDBDataset
    UserName = 'ResumoProdutos'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_GRUPO=PRD_GRUPO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PRD_LOCAL=PRD_LOCAL'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'QUANTIDADE=QUANTIDADE'
      'PEVI_OBSERVACAO=PEVI_OBSERVACAO')
    DataSet = fdqryImprimir_Resumo_Produtos
    BCDToCurrency = False
    DataSetOptions = []
    Left = 724
    Top = 351
  end
  object fdqryLISTA_BOLETO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      'select '
      '    distinct'
      '    tb_boleto_conf.bolc_id'
      'from tb_carga_item'
      
        '   left outer join tb_pedido_venda on (tb_carga_item.cargi_empre' +
        'sa = tb_pedido_venda.pev_empresa) and (tb_carga_item.cargi_pedid' +
        'o = tb_pedido_venda.pev_id)'
      
        '   left outer join tb_forma_pagto on (tb_pedido_venda.pev_forma_' +
        'pagamento = tb_forma_pagto.fpg_id)'
      
        '   left outer join tb_boleto_conf on (tb_forma_pagto.fpg_boleto_' +
        'conf = tb_boleto_conf.bolc_id)'
      'where '
      '   ('
      '      (tb_carga_item.cargi_empresa = :cargi_empresa)'
      '   and '
      '      (tb_carga_item.cargi_carga = :cargi_carga)'
      '   )'
      'order by tb_boleto_conf.bolc_id')
    Left = 387
    Top = 451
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
    object fdqryLISTA_BOLETO_CONFBOLC_EMPRESA: TIntegerField
      FieldName = 'BOLC_EMPRESA'
      Origin = 'BOLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ID: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'BOLC_ID'
      Origin = 'BOLC_ID'
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_BANCO: TIntegerField
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_BANCO_NOME: TStringField
      DisplayLabel = 'Nome do Banco'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_NOME: TStringField
      DisplayLabel = 'Nome Cedente'
      FieldName = 'BOLC_CEDENTE_NOME'
      Origin = 'BOLC_CEDENTE_NOME'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'BOLC_CEDENTE_CNPJ_CPF'
      Origin = 'BOLC_CEDENTE_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_COD: TStringField
      DisplayLabel = 'C'#243'd. Cedente'
      FieldName = 'BOLC_CEDENTE_COD'
      Origin = 'BOLC_CEDENTE_COD'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONVENIO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'BOLC_CEDENTE_CONVENIO'
      Origin = 'BOLC_CEDENTE_CONVENIO'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_ENDERECO: TStringField
      FieldName = 'BOLC_CEDENTE_ENDERECO'
      Origin = 'BOLC_CEDENTE_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_NUMERO: TStringField
      FieldName = 'BOLC_CEDENTE_NUMERO'
      Origin = 'BOLC_CEDENTE_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_COMPL: TStringField
      FieldName = 'BOLC_CEDENTE_COMPL'
      Origin = 'BOLC_CEDENTE_COMPL'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_BAIRRO: TStringField
      FieldName = 'BOLC_CEDENTE_BAIRRO'
      Origin = 'BOLC_CEDENTE_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CIDADE: TStringField
      FieldName = 'BOLC_CEDENTE_CIDADE'
      Origin = 'BOLC_CEDENTE_CIDADE'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_UF: TStringField
      FieldName = 'BOLC_CEDENTE_UF'
      Origin = 'BOLC_CEDENTE_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CEP: TStringField
      FieldName = 'BOLC_CEDENTE_CEP'
      Origin = 'BOLC_CEDENTE_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOLC_CARTEIRA'
      Origin = 'BOLC_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_REMESSA: TStringField
      FieldName = 'BOLC_CAMINHO_REMESSA'
      Origin = 'BOLC_CAMINHO_REMESSA'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_RETORNO: TStringField
      FieldName = 'BOLC_CAMINHO_RETORNO'
      Origin = 'BOLC_CAMINHO_RETORNO'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BOLC_CEDENTE_AGENCIA'
      Origin = 'BOLC_CEDENTE_AGENCIA'
      Required = True
      Size = 15
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_AGENCIA_DIG: TStringField
      DisplayLabel = 'Dig'
      FieldName = 'BOLC_CEDENTE_AGENCIA_DIG'
      Origin = 'BOLC_CEDENTE_AGENCIA_DIG'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'BOLC_CEDENTE_CONTA'
      Origin = 'BOLC_CEDENTE_CONTA'
      Required = True
      Size = 15
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONTA_DIG: TStringField
      DisplayLabel = 'Dig'
      FieldName = 'BOLC_CEDENTE_CONTA_DIG'
      Origin = 'BOLC_CEDENTE_CONTA_DIG'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_LOGO: TStringField
      FieldName = 'BOLC_CAMINHO_LOGO'
      Origin = 'BOLC_CAMINHO_LOGO'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_VISUALIZAR: TStringField
      FieldName = 'BOLC_VISUALIZAR'
      Origin = 'BOLC_VISUALIZAR'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ESPECIE_DOC: TStringField
      FieldName = 'BOLC_ESPECIE_DOC'
      Origin = 'BOLC_ESPECIE_DOC'
      Size = 4
    end
    object fdqryLISTA_BOLETO_CONFBOLC_TIPO: TStringField
      FieldName = 'BOLC_TIPO'
      Origin = 'BOLC_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_VARIACAO: TStringField
      DisplayLabel = 'Varia'#231#227'o'
      FieldName = 'BOLC_VARIACAO'
      Origin = 'BOLC_VARIACAO'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'BOLC_MENSAGEM'
      Origin = 'BOLC_MENSAGEM'
      Size = 2000
    end
    object fdqryLISTA_BOLETO_CONFBOLC_LOCAL_PAG: TStringField
      DisplayLabel = 'Local Pagmento'
      FieldName = 'BOLC_LOCAL_PAG'
      Origin = 'BOLC_LOCAL_PAG'
      Size = 2000
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PROTESTO_TIPO: TStringField
      DisplayLabel = 'Protesto Tipo'
      FieldName = 'BOLC_PROTESTO_TIPO'
      Origin = 'BOLC_PROTESTO_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PROTESTO_DIAS: TIntegerField
      DisplayLabel = 'Protesto Dias'
      FieldName = 'BOLC_PROTESTO_DIAS'
      Origin = 'BOLC_PROTESTO_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_TIPO: TStringField
      DisplayLabel = 'Juros Tipo'
      FieldName = 'BOLC_JUROS_TIPO'
      Origin = 'BOLC_JUROS_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_VALOR: TBCDField
      DisplayLabel = 'Juros Valor'
      FieldName = 'BOLC_JUROS_VALOR'
      Origin = 'BOLC_JUROS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_DIAS: TIntegerField
      DisplayLabel = 'Juros Dias'
      FieldName = 'BOLC_JUROS_DIAS'
      Origin = 'BOLC_JUROS_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ABAT_VALOR: TBCDField
      DisplayLabel = 'Abatimento Valor'
      FieldName = 'BOLC_ABAT_VALOR'
      Origin = 'BOLC_ABAT_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ABAT_DIAS: TIntegerField
      DisplayLabel = 'Abatimento Dias'
      FieldName = 'BOLC_ABAT_DIAS'
      Origin = 'BOLC_ABAT_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_DESC_VALOR: TBCDField
      DisplayLabel = 'Desconto Valor'
      FieldName = 'BOLC_DESC_VALOR'
      Origin = 'BOLC_DESC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_DESC_DIAS: TIntegerField
      DisplayLabel = 'Desconto Dias'
      FieldName = 'BOLC_DESC_DIAS'
      Origin = 'BOLC_DESC_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MULTA_VALOR: TBCDField
      DisplayLabel = 'Multa Valor'
      FieldName = 'BOLC_MULTA_VALOR'
      Origin = 'BOLC_MULTA_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MULTA_TIPO: TStringField
      FieldName = 'BOLC_MULTA_TIPO'
      Origin = 'BOLC_MULTA_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_TIPO_CARTEIRA: TStringField
      DisplayLabel = 'Tipo Carteira'
      FieldName = 'BOLC_TIPO_CARTEIRA'
      Origin = 'BOLC_TIPO_CARTEIRA'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_LAYOUT_CONV: TStringField
      DisplayLabel = 'Layout '
      FieldName = 'BOLC_LAYOUT_CONV'
      Origin = 'BOLC_LAYOUT_CONV'
      Size = 3
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'BOLC_PADRAO'
      Origin = 'BOLC_PADRAO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFAGENCIA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETO_CONFCONTA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETO_CONFBOLC_HOST: TStringField
      FieldName = 'BOLC_HOST'
      Origin = 'BOLC_HOST'
      Size = 255
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PORTA: TIntegerField
      FieldName = 'BOLC_PORTA'
      Origin = 'BOLC_PORTA'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_EMAIL: TStringField
      FieldName = 'BOLC_EMAIL'
      Origin = 'BOLC_EMAIL'
      Size = 255
    end
    object fdqryLISTA_BOLETO_CONFBOLC_SENHA: TStringField
      FieldName = 'BOLC_SENHA'
      Origin = 'BOLC_SENHA'
    end
  end
  object frxResumoSemGrade: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45352.606344120370000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '   '
      'procedure Titulo_RelatorioOnBeforePrint(Sender: TfrxComponent);'
      'var'
      '  vDir: string;                                        '
      'begin'
      '  vDir := <vLogoMarca>;'
      '  if (vDir <> '#39#39') then                          '
      '    LogoMarca.Picture.LoadFromFile(vDir)'
      '  else'
      '    LogoMarca.Clear;                          '
      'end;'
      ''
      'procedure ItensOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := clBtnFace'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 732
    Top = 545
    Datasets = <
      item
        DataSet = frxdbdtstIMPRIMIR_CARGA_ROMANEIO
        DataSetName = 'frxDBDatasetIMPRIMIR_CARGA'
      end
      item
        DataSet = frxdbdtstRESUMO_SEMGRADE
        DataSetName = 'ResumoProdutosSemGrade'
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
        Name = 'vLogoMarca'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelCargaResumoProdutosSemGrade: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.897637800000000000
        Top = 457.323130000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 21.897637800000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 569.839209530000000000
          Top = 1.889763779999900000
          Width = 186.066790470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object Itens: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 19.700680000000000000
        Top = 283.464750000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'ItensOnBeforePrint'
        DataSet = frxdbdtstRESUMO_SEMGRADE
        DataSetName = 'ResumoProdutosSemGrade'
        RowCount = 0
        object Memo26: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 19.700680000000000000
          Frame.Typ = []
        end
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 19.700680000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'QUANTIDADE'
          DataSet = frxdbdtstRESUMO_SEMGRADE
          DataSetName = 'ResumoProdutosSemGrade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[ResumoProdutosSemGrade."QUANTIDADE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 132.370130000000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_PRODUTO'
          DataSet = frxdbdtstRESUMO_SEMGRADE
          DataSetName = 'ResumoProdutosSemGrade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoProdutosSemGrade."PEVI_PRODUTO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 132.370130000000000000
          Top = 2.000000000000000000
          Width = 498.921460000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRESUMO_SEMGRADE
          DataSetName = 'ResumoProdutosSemGrade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[ResumoProdutosSemGrade."PEVI_DESCRICAO"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 632.071120000000000000
          Top = 2.000000000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'PEVI_UN_VENDA'
          DataSet = frxdbdtstRESUMO_SEMGRADE
          DataSetName = 'ResumoProdutosSemGrade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[ResumoProdutosSemGrade."PEVI_UN_VENDA"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 42.574830000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        AllowSplit = True
        Condition = '<ResumoProdutosSemGrade."PGRU_DESCRICAO">'
        object Memo30: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 42.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 22.677180000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Top = 22.677180000000000000
          Width = 132.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            ' C'#243'digo')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 134.370130000000000000
          Top = 22.677180000000000000
          Width = 495.921460000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Descri'#231#227'o do Item')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 677.425480000000000000
          Top = 22.677180000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 632.071120000000000000
          Top = 22.677180000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Unid.')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 3.000000000000000000
          Top = 1.559060000000000000
          Width = 737.094930000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Grupo: [ResumoProdutosSemGrade."PGRU_DESCRICAO"]')
          ParentFont = False
        end
      end
      object GroupFooter: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.102350000000000000
        Top = 325.039580000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        AllowSplit = True
        Stretched = True
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 22.102350000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 575.803340000000000000
          Top = 1.440320000000000000
          Width = 179.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade: [SUM(<ResumoProdutosSemGrade."QUANTIDADE">,Itens)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 24.677180000000000000
        Top = 408.189240000000000000
        Width = 755.906000000000000000
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 44.000000000000000000
          Top = 1.960110000000000000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Volumes: [frxDBDatasetIMPRIMIR_CARGA."CARG_VOLUMES"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 223.362090000000000000
          Top = 1.960109999999990000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'M3: [frxDBDatasetIMPRIMIR_CARGA."CARG_METRAGEM"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 404.622140000000000000
          Top = 1.960110000000000000
          Width = 149.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Peso: [frxDBDatasetIMPRIMIR_CARGA."CARG_PESO_BRUTO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 575.268090000000000000
          Top = 1.960110000000000000
          Width = 179.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Quantidade: [SUM(<ResumoProdutosSemGrade."QUANTIDADE">,itens)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Titulo_Relatorio: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 138.538795450000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'Titulo_RelatorioOnBeforePrint'
        object Memo13: TfrxMemoView
          Align = baBottom
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 57.467924430000000000
          Width = 755.906000000000000000
          Height = 81.070871020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 114.000000000000000000
          Top = 0.911873810000000000
          Width = 638.871676670000000000
          Height = 26.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Resumo Itens da Carga')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 114.000000000000000000
          Top = 28.911873810000000000
          Width = 639.291358110000000000
          Height = 21.133877800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Top = 59.164967170000000000
          Width = 532.380952370000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CARGA: [<frxDBDatasetIMPRIMIR_CARGA."CARG_ID">] - [<frxDBDataset' +
              'IMPRIMIR_CARGA."CARG_DESCRICAO">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 35.601114290000000000
          Top = 78.164967170000000000
          Width = 222.257266660000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[<frxDBDatasetIMPRIMIR_CARGA."CARG_DT_SAIDA">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 91.000000000000000000
          Top = 97.403062410000000000
          Width = 662.190476180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_TRANSPORTADOR">] - [<frxDBDat' +
              'asetIMPRIMIR_CARGA."TRANSP_RSOCIAL_NOME">]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 53.000000000000000000
          Top = 115.641157650000000000
          Width = 312.694186180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetIMPRIMIR_CARGA."CARG_VEICULO">] - [<frxDBDatasetIM' +
              'PRIMIR_CARGA."VEI_DESCRICAO"> ]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 422.857142850000000000
          Top = 115.641157650000000000
          Width = 76.008966180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."VEI_PLACA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 567.714285710000000000
          Top = 115.641157650000000000
          Width = 185.174396180000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetIMPRIMIR_CARGA."CARG_AJUDANTE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Top = 78.102350000000000000
          Width = 35.708720000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Data:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 97.102350000000000000
          Width = 90.519790000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Transportador:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 115.641157650000000000
          Width = 52.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Ve'#237'culo:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 370.000000000000000000
          Top = 115.641157650000000000
          Width = 52.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Placa:')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 504.000000000000000000
          Top = 115.641157650000000000
          Width = 63.724490000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ajudante:')
          ParentFont = False
          VAlign = vaCenter
        end
        object LogoMarca: TfrxPictureView
          AllowVectorExport = True
          Top = 0.911873810000000000
          Width = 111.488250000000000000
          Height = 49.133877800000000000
          Center = True
          Frame.Typ = []
          KeepAspectRatio = False
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
      end
    end
  end
  object fdqryImprimir_Resumo_SemGrade: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCarga
    SQL.Strings = (
      
        ' select                                                         ' +
        '                                                                ' +
        '                          '
      
        '     coalesce(tb_produto.prd_grupo , 0) as prd_grupo,           ' +
        '                                                                ' +
        '                          '
      
        '     coalesce(tb_prod_grupo.pgru_descricao, '#39' SEM GRUPO'#39') as pgr' +
        'u_descricao,                                                    ' +
        '                        '
      
        '     tb_produto.prd_local,                                      ' +
        '                                                                ' +
        '                          '
      
        '     cast(tb_pedido_venda_item.pevi_produto as varchar(15)) as p' +
        'evi_produto,                                                    ' +
        '                          '
      
        '     tb_pedido_venda_item.pevi_un_venda,                        ' +
        '                                                                ' +
        '                          '
      
        '     tb_pedido_venda_item.pevi_descricao as pevi_descricao,     ' +
        '                                                                ' +
        '                          '
      
        '     case tb_pedido_venda_item.pevi_utilizar_grade when '#39'S'#39' then' +
        ' sum(tb_pedido_venda_item_grade.pevg_quantidade)                ' +
        '                        '
      
        '                                                   else sum(tb_p' +
        'edido_venda_item.pevi_quantidade)                               ' +
        '                          '
      
        '     end as Quantidade,                                         ' +
        '                                                                ' +
        '                          '
      
        '     '#39#39' as pevi_observacao                                      ' +
        '                                                                ' +
        '                        '
      
        ' from tb_pedido_venda_item                                      ' +
        '                                                                ' +
        '                          '
      
        '    left outer join tb_pedido_venda on (tb_pedido_venda_item.pev' +
        'i_empresa = tb_pedido_venda.pev_empresa) and (tb_pedido_venda_it' +
        'em.pevi_pedido_venda = tb_pedido_venda.pev_id) '
      
        '    left outer join tb_produto on (tb_pedido_venda_item.pevi_emp' +
        'resa = tb_produto.prd_empresa) and (tb_pedido_venda_item.pevi_pr' +
        'oduto = tb_produto.prd_id)                     '
      
        '    left outer join tb_prod_marca on (tb_produto.prd_marca = tb_' +
        'prod_marca.pmar_id)                                             ' +
        '                          '
      
        '    left outer join tb_prod_grupo on  (tb_produto.prd_grupo = tb' +
        '_prod_grupo.pgru_id)                                            ' +
        '                          '
      
        '    left outer join tb_pedido_venda_item_grade on (tb_pedido_ven' +
        'da_item.pevi_empresa = tb_pedido_venda_item_grade.pevg_empresa) ' +
        'and                       '
      
        '                                                  (tb_pedido_ven' +
        'da_item.pevi_pedido_venda = tb_pedido_venda_item_grade.pevg_pedi' +
        'do_venda) and             '
      
        '                                                  (tb_pedido_ven' +
        'da_item.pevi_sequencia = tb_pedido_venda_item_grade.pevg_pedido_' +
        'venda_item)               '
      
        '    left outer join tb_grade on (tb_pedido_venda_item_grade.pevg' +
        '_grade = tb_grade.gra_id)                                       ' +
        '                          '
      
        ' where                                                          ' +
        '                                                                ' +
        '                          '
      
        '    (                                                           ' +
        '                        '
      
        '       (tb_pedido_venda_item.pevi_empresa = :pevi_empresa)      ' +
        '                        '
      
        '    and                                                         ' +
        '                        '
      
        '       (tb_pedido_venda.pev_carga = :pev_carga)                 ' +
        '                        '
      
        '    )                                                           ' +
        '                        '
      
        '    group by tb_pedido_venda_item.pevi_utilizar_grade,          ' +
        '                        '
      
        '             tb_produto.prd_grupo,                              ' +
        '                        '
      
        '             tb_prod_grupo.pgru_descricao,                      ' +
        '                        '
      
        '             tb_produto.prd_local,                              ' +
        '                        '
      
        '             pevi_produto,                                      ' +
        '                        '
      
        '             pevi_un_venda,                                     ' +
        '                        '
      
        '             pevi_descricao,                                    ' +
        '                        '
      
        '             pevi_observacao                                    ' +
        '                        '
      
        '    order by tb_prod_grupo.pgru_descricao, pevi_descricao       ' +
        '                        ')
    Left = 732
    Top = 450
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
    object fdqryImprimir_Resumo_SemGradePRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
    end
    object fdqryImprimir_Resumo_SemGradePGRU_DESCRICAO: TStringField
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryImprimir_Resumo_SemGradePRD_LOCAL: TStringField
      FieldName = 'PRD_LOCAL'
      Origin = 'PRD_LOCAL'
      Size = 30
    end
    object fdqryImprimir_Resumo_SemGradePEVI_PRODUTO: TStringField
      FieldName = 'PEVI_PRODUTO'
      Origin = 'PEVI_PRODUTO'
      Size = 23
    end
    object fdqryImprimir_Resumo_SemGradePEVI_UN_VENDA: TStringField
      FieldName = 'PEVI_UN_VENDA'
      Origin = 'PEVI_UN_VENDA'
      Size = 3
    end
    object fdqryImprimir_Resumo_SemGradePEVI_DESCRICAO: TStringField
      FieldName = 'PEVI_DESCRICAO'
      Origin = 'PEVI_DESCRICAO'
      Size = 183
    end
    object fdqryImprimir_Resumo_SemGradeQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryImprimir_Resumo_SemGradePEVI_OBSERVACAO: TStringField
      FieldName = 'PEVI_OBSERVACAO'
      Origin = 'PEVI_OBSERVACAO'
      Size = 2000
    end
  end
  object frxdbdtstRESUMO_SEMGRADE: TfrxDBDataset
    UserName = 'ResumoProdutosSemGrade'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRD_GRUPO=PRD_GRUPO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PRD_LOCAL=PRD_LOCAL'
      'PEVI_PRODUTO=PEVI_PRODUTO'
      'PEVI_UN_VENDA=PEVI_UN_VENDA'
      'PEVI_DESCRICAO=PEVI_DESCRICAO'
      'QUANTIDADE=QUANTIDADE'
      'PEVI_OBSERVACAO=PEVI_OBSERVACAO')
    DataSet = fdqryImprimir_Resumo_SemGrade
    BCDToCurrency = False
    DataSetOptions = []
    Left = 732
    Top = 495
  end
end
