object DMParteDiaria: TDMParteDiaria
  OldCreateOrder = False
  Height = 455
  Width = 936
  object fdtrnsParteDiaria: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_ParteDiaria: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsParteDiaria
    SQL.Strings = (
      'select '
      '    tb_parte_diaria.ptd_empresa,'
      '    tb_parte_diaria.ptd_id,'
      '    tb_parte_diaria.ptd_nr_controle,'
      '    tb_parte_diaria.ptd_emissao,'
      '    tb_parte_diaria.ptd_cliente,'
      '    tb_parte_diaria.ptd_obra,'
      '    tb_parte_diaria.ptd_veiculo,'
      '    tb_parte_diaria.ptd_transportador,'
      '    tb_parte_diaria.ptd_tipo,'
      '    tb_parte_diaria.ptd_existe_diesel,'
      '    tb_parte_diaria.ptd_observacao,'
      '    tb_parte_diaria.ptd_usuario_baixa,'
      '    tb_parte_diaria.ptd_data_baixa,'
      '    tb_parte_diaria.ptd_hora_baixa,'
      '    tb_parte_diaria.ptd_status,'
      '    tb_parte_diaria.ptd_hora_manha_ini,'
      '    tb_parte_diaria.ptd_hora_manha_fim,'
      '    tb_parte_diaria.ptd_hora_tarde_ini,'
      '    tb_parte_diaria.ptd_hora_tarde_fim,'
      '    tb_parte_diaria.ptd_hora_odometro_ini,'
      '    tb_parte_diaria.ptd_hora_odometro_fim,'
      '    tb_parte_diaria.ptd_hora_odometro_dif,'
      '    tb_parte_diaria.ptd_hora_qtde_hora,'
      '    tb_parte_diaria.ptd_hora_valor_hora,'
      '    tb_parte_diaria.ptd_hora_valor_total,'
      '    tb_parte_diaria.ptd_diaria_qtde,'
      '    tb_parte_diaria.ptd_diaria_km_ini,'
      '    tb_parte_diaria.ptd_diaria_km_fim,'
      '    tb_parte_diaria.ptd_diaria_km_dif,'
      '    tb_parte_diaria.ptd_diaria_valor,'
      '    tb_parte_diaria.ptd_diaria_valor_total,'
      '    tb_parte_diaria.ptd_frete_qtde,'
      '    tb_parte_diaria.ptd_frete_km_ini,'
      '    tb_parte_diaria.ptd_frete_km_fim,'
      '    tb_parte_diaria.ptd_frete_km_dif,'
      '    tb_parte_diaria.ptd_frete_valor,'
      '    tb_parte_diaria.ptd_frete_valor_total,'
      '    tb_parte_diaria.ptd_m3_qtde,'
      '    tb_parte_diaria.ptd_m3_qtde_m3,'
      '    tb_parte_diaria.ptd_m3_total_m3,'
      '    tb_parte_diaria.ptd_m3_valor,'
      '    tb_parte_diaria.ptd_m3_valor_total,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_obras.obr_endereco,'
      '    tb_veiculo.vei_descricao'
      ''
      ''
      'from tb_parte_diaria'
      ''
      
        '   right outer join tb_cliente on (tb_parte_diaria.ptd_cliente =' +
        ' tb_cliente.cli_id) and (tb_parte_diaria.ptd_empresa = tb_client' +
        'e.cli_empresa)'
      ''
      
        '   right outer join tb_obras on (tb_parte_diaria.ptd_obra = tb_o' +
        'bras.obr_id)'
      ''
      
        '   right outer join tb_veiculo on (tb_parte_diaria.ptd_veiculo =' +
        ' tb_veiculo.vei_id)'
      ''
      'where '
      '   ('
      '      (tb_parte_diaria.ptd_empresa = :ptd_empresa)'
      '   )'
      'order by tb_parte_diaria.ptd_id desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'PTD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ParteDiariaPTD_EMPRESA: TIntegerField
      FieldName = 'PTD_EMPRESA'
      Origin = 'PTD_EMPRESA'
    end
    object fdqryLISTA_ParteDiariaPTD_ID: TIntegerField
      FieldName = 'PTD_ID'
      Origin = 'PTD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ParteDiariaPTD_NR_CONTROLE: TIntegerField
      FieldName = 'PTD_NR_CONTROLE'
      Origin = 'PTD_NR_CONTROLE'
    end
    object fdqryLISTA_ParteDiariaPTD_EMISSAO: TDateField
      FieldName = 'PTD_EMISSAO'
      Origin = 'PTD_EMISSAO'
    end
    object fdqryLISTA_ParteDiariaPTD_CLIENTE: TIntegerField
      FieldName = 'PTD_CLIENTE'
      Origin = 'PTD_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ParteDiariaCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ParteDiariaPTD_OBRA: TIntegerField
      FieldName = 'PTD_OBRA'
      Origin = 'PTD_OBRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ParteDiariaOBR_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OBR_ENDERECO'
      Origin = 'OBR_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ParteDiariaPTD_VEICULO: TIntegerField
      FieldName = 'PTD_VEICULO'
      Origin = 'PTD_VEICULO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ParteDiariaVEI_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VEI_DESCRICAO'
      Origin = 'VEI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ParteDiariaPTD_TRANSPORTADOR: TIntegerField
      FieldName = 'PTD_TRANSPORTADOR'
      Origin = 'PTD_TRANSPORTADOR'
      Required = True
    end
    object fdqryLISTA_ParteDiariaPTD_TIPO: TStringField
      FieldName = 'PTD_TIPO'
      Origin = 'PTD_TIPO'
      Size = 10
    end
    object fdqryLISTA_ParteDiariaPTD_EXISTE_DIESEL: TStringField
      FieldName = 'PTD_EXISTE_DIESEL'
      Origin = 'PTD_EXISTE_DIESEL'
      Size = 3
    end
    object fdqryLISTA_ParteDiariaPTD_OBSERVACAO: TBlobField
      FieldName = 'PTD_OBSERVACAO'
      Origin = 'PTD_OBSERVACAO'
    end
    object fdqryLISTA_ParteDiariaPTD_USUARIO_BAIXA: TStringField
      FieldName = 'PTD_USUARIO_BAIXA'
      Origin = 'PTD_USUARIO_BAIXA'
    end
    object fdqryLISTA_ParteDiariaPTD_DATA_BAIXA: TDateField
      FieldName = 'PTD_DATA_BAIXA'
      Origin = 'PTD_DATA_BAIXA'
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_BAIXA: TTimeField
      FieldName = 'PTD_HORA_BAIXA'
      Origin = 'PTD_HORA_BAIXA'
    end
    object fdqryLISTA_ParteDiariaPTD_STATUS: TStringField
      FieldName = 'PTD_STATUS'
      Origin = 'PTD_STATUS'
      Size = 10
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_MANHA_INI: TTimeField
      FieldName = 'PTD_HORA_MANHA_INI'
      Origin = 'PTD_HORA_MANHA_INI'
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_MANHA_FIM: TTimeField
      FieldName = 'PTD_HORA_MANHA_FIM'
      Origin = 'PTD_HORA_MANHA_FIM'
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_TARDE_INI: TTimeField
      FieldName = 'PTD_HORA_TARDE_INI'
      Origin = 'PTD_HORA_TARDE_INI'
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_TARDE_FIM: TTimeField
      FieldName = 'PTD_HORA_TARDE_FIM'
      Origin = 'PTD_HORA_TARDE_FIM'
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_ODOMETRO_INI: TBCDField
      FieldName = 'PTD_HORA_ODOMETRO_INI'
      Origin = 'PTD_HORA_ODOMETRO_INI'
      EditFormat = '#,#00.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_ODOMETRO_FIM: TBCDField
      FieldName = 'PTD_HORA_ODOMETRO_FIM'
      Origin = 'PTD_HORA_ODOMETRO_FIM'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_ODOMETRO_DIF: TBCDField
      FieldName = 'PTD_HORA_ODOMETRO_DIF'
      Origin = 'PTD_HORA_ODOMETRO_DIF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_QTDE_HORA: TBCDField
      FieldName = 'PTD_HORA_QTDE_HORA'
      Origin = 'PTD_HORA_QTDE_HORA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_VALOR_HORA: TBCDField
      FieldName = 'PTD_HORA_VALOR_HORA'
      Origin = 'PTD_HORA_VALOR_HORA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_HORA_VALOR_TOTAL: TBCDField
      FieldName = 'PTD_HORA_VALOR_TOTAL'
      Origin = 'PTD_HORA_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_DIARIA_QTDE: TBCDField
      FieldName = 'PTD_DIARIA_QTDE'
      Origin = 'PTD_DIARIA_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_DIARIA_KM_INI: TBCDField
      FieldName = 'PTD_DIARIA_KM_INI'
      Origin = 'PTD_DIARIA_KM_INI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_DIARIA_KM_FIM: TBCDField
      FieldName = 'PTD_DIARIA_KM_FIM'
      Origin = 'PTD_DIARIA_KM_FIM'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_DIARIA_KM_DIF: TBCDField
      FieldName = 'PTD_DIARIA_KM_DIF'
      Origin = 'PTD_DIARIA_KM_DIF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_DIARIA_VALOR: TBCDField
      FieldName = 'PTD_DIARIA_VALOR'
      Origin = 'PTD_DIARIA_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_DIARIA_VALOR_TOTAL: TBCDField
      FieldName = 'PTD_DIARIA_VALOR_TOTAL'
      Origin = 'PTD_DIARIA_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_FRETE_QTDE: TBCDField
      FieldName = 'PTD_FRETE_QTDE'
      Origin = 'PTD_FRETE_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_FRETE_KM_INI: TBCDField
      FieldName = 'PTD_FRETE_KM_INI'
      Origin = 'PTD_FRETE_KM_INI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_FRETE_KM_FIM: TBCDField
      FieldName = 'PTD_FRETE_KM_FIM'
      Origin = 'PTD_FRETE_KM_FIM'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_FRETE_KM_DIF: TBCDField
      FieldName = 'PTD_FRETE_KM_DIF'
      Origin = 'PTD_FRETE_KM_DIF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_FRETE_VALOR: TBCDField
      FieldName = 'PTD_FRETE_VALOR'
      Origin = 'PTD_FRETE_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_FRETE_VALOR_TOTAL: TBCDField
      FieldName = 'PTD_FRETE_VALOR_TOTAL'
      Origin = 'PTD_FRETE_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_M3_QTDE: TBCDField
      FieldName = 'PTD_M3_QTDE'
      Origin = 'PTD_M3_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_M3_QTDE_M3: TBCDField
      FieldName = 'PTD_M3_QTDE_M3'
      Origin = 'PTD_M3_QTDE_M3'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_M3_TOTAL_M3: TBCDField
      FieldName = 'PTD_M3_TOTAL_M3'
      Origin = 'PTD_M3_TOTAL_M3'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_M3_VALOR: TBCDField
      FieldName = 'PTD_M3_VALOR'
      Origin = 'PTD_M3_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ParteDiariaPTD_M3_VALOR_TOTAL: TBCDField
      FieldName = 'PTD_M3_VALOR_TOTAL'
      Origin = 'PTD_M3_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_ParteDiaria: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsParteDiaria
    SQL.Strings = (
      'select '
      '    tb_parte_diaria.ptd_empresa,'
      '    tb_parte_diaria.ptd_id,'
      '    tb_parte_diaria.ptd_nr_controle,'
      '    tb_parte_diaria.ptd_emissao,'
      '    tb_parte_diaria.ptd_cliente,'
      '    tb_parte_diaria.ptd_obra,'
      '    tb_parte_diaria.ptd_veiculo,'
      '    tb_parte_diaria.ptd_transportador,'
      '    tb_parte_diaria.ptd_tipo,'
      '    tb_parte_diaria.ptd_existe_diesel,'
      '    tb_parte_diaria.ptd_observacao,'
      '    tb_parte_diaria.ptd_usuario_baixa,'
      '    tb_parte_diaria.ptd_data_baixa,'
      '    tb_parte_diaria.ptd_hora_baixa,'
      '    tb_parte_diaria.ptd_status,'
      '    tb_parte_diaria.ptd_hora_manha_ini,'
      '    tb_parte_diaria.ptd_hora_manha_fim,'
      '    tb_parte_diaria.ptd_hora_tarde_ini,'
      '    tb_parte_diaria.ptd_hora_tarde_fim,'
      '    tb_parte_diaria.ptd_hora_odometro_ini,'
      '    tb_parte_diaria.ptd_hora_odometro_fim,'
      '    tb_parte_diaria.ptd_hora_odometro_dif,'
      '    tb_parte_diaria.ptd_hora_qtde_hora,'
      '    tb_parte_diaria.ptd_hora_valor_hora,'
      '    tb_parte_diaria.ptd_hora_valor_total,'
      '    tb_parte_diaria.ptd_diaria_qtde,'
      '    tb_parte_diaria.ptd_diaria_km_ini,'
      '    tb_parte_diaria.ptd_diaria_km_fim,'
      '    tb_parte_diaria.ptd_diaria_km_dif,'
      '    tb_parte_diaria.ptd_diaria_valor,'
      '    tb_parte_diaria.ptd_diaria_valor_total,'
      '    tb_parte_diaria.ptd_frete_qtde,'
      '    tb_parte_diaria.ptd_frete_km_ini,'
      '    tb_parte_diaria.ptd_frete_km_fim,'
      '    tb_parte_diaria.ptd_frete_km_dif,'
      '    tb_parte_diaria.ptd_frete_valor,'
      '    tb_parte_diaria.ptd_frete_valor_total,'
      '    tb_parte_diaria.ptd_m3_qtde,'
      '    tb_parte_diaria.ptd_m3_qtde_m3,'
      '    tb_parte_diaria.ptd_m3_total_m3,'
      '    tb_parte_diaria.ptd_m3_valor,'
      '    tb_parte_diaria.ptd_m3_valor_total'
      ''
      'from tb_parte_diaria'
      ''
      'where '
      '   ('
      
        '      (tb_parte_diaria.ptd_empresa = :ptd_empresa) and (tb_parte' +
        '_diaria.ptd_id = :ptd_id)'
      '   )'
      'order by tb_parte_diaria.ptd_id')
    Left = 256
    Top = 104
    ParamData = <
      item
        Name = 'PTD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTD_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ParteDiariaPTD_EMPRESA: TIntegerField
      FieldName = 'PTD_EMPRESA'
      Origin = 'PTD_EMPRESA'
    end
    object fdqryTB_ParteDiariaPTD_ID: TIntegerField
      FieldName = 'PTD_ID'
      Origin = 'PTD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ParteDiariaPTD_NR_CONTROLE: TIntegerField
      FieldName = 'PTD_NR_CONTROLE'
      Origin = 'PTD_NR_CONTROLE'
    end
    object fdqryTB_ParteDiariaPTD_EMISSAO: TDateField
      FieldName = 'PTD_EMISSAO'
      Origin = 'PTD_EMISSAO'
    end
    object fdqryTB_ParteDiariaPTD_CLIENTE: TIntegerField
      FieldName = 'PTD_CLIENTE'
      Origin = 'PTD_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ParteDiariaPTD_OBRA: TIntegerField
      FieldName = 'PTD_OBRA'
      Origin = 'PTD_OBRA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ParteDiariaPTD_VEICULO: TIntegerField
      FieldName = 'PTD_VEICULO'
      Origin = 'PTD_VEICULO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ParteDiariaPTD_TRANSPORTADOR: TIntegerField
      FieldName = 'PTD_TRANSPORTADOR'
      Origin = 'PTD_TRANSPORTADOR'
      Required = True
    end
    object fdqryTB_ParteDiariaPTD_TIPO: TStringField
      FieldName = 'PTD_TIPO'
      Origin = 'PTD_TIPO'
      Size = 10
    end
    object fdqryTB_ParteDiariaPTD_EXISTE_DIESEL: TStringField
      FieldName = 'PTD_EXISTE_DIESEL'
      Origin = 'PTD_EXISTE_DIESEL'
      Size = 3
    end
    object fdqryTB_ParteDiariaPTD_OBSERVACAO: TBlobField
      FieldName = 'PTD_OBSERVACAO'
      Origin = 'PTD_OBSERVACAO'
    end
    object fdqryTB_ParteDiariaPTD_USUARIO_BAIXA: TStringField
      FieldName = 'PTD_USUARIO_BAIXA'
      Origin = 'PTD_USUARIO_BAIXA'
    end
    object fdqryTB_ParteDiariaPTD_DATA_BAIXA: TDateField
      FieldName = 'PTD_DATA_BAIXA'
      Origin = 'PTD_DATA_BAIXA'
    end
    object fdqryTB_ParteDiariaPTD_HORA_BAIXA: TTimeField
      FieldName = 'PTD_HORA_BAIXA'
      Origin = 'PTD_HORA_BAIXA'
    end
    object fdqryTB_ParteDiariaPTD_STATUS: TStringField
      FieldName = 'PTD_STATUS'
      Origin = 'PTD_STATUS'
      Size = 10
    end
    object fdqryTB_ParteDiariaPTD_HORA_MANHA_INI: TTimeField
      FieldName = 'PTD_HORA_MANHA_INI'
      Origin = 'PTD_HORA_MANHA_INI'
    end
    object fdqryTB_ParteDiariaPTD_HORA_MANHA_FIM: TTimeField
      FieldName = 'PTD_HORA_MANHA_FIM'
      Origin = 'PTD_HORA_MANHA_FIM'
    end
    object fdqryTB_ParteDiariaPTD_HORA_TARDE_INI: TTimeField
      FieldName = 'PTD_HORA_TARDE_INI'
      Origin = 'PTD_HORA_TARDE_INI'
    end
    object fdqryTB_ParteDiariaPTD_HORA_TARDE_FIM: TTimeField
      FieldName = 'PTD_HORA_TARDE_FIM'
      Origin = 'PTD_HORA_TARDE_FIM'
    end
    object fdqryTB_ParteDiariaPTD_HORA_ODOMETRO_INI: TBCDField
      FieldName = 'PTD_HORA_ODOMETRO_INI'
      Origin = 'PTD_HORA_ODOMETRO_INI'
      EditFormat = '#,#00.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_HORA_ODOMETRO_FIM: TBCDField
      FieldName = 'PTD_HORA_ODOMETRO_FIM'
      Origin = 'PTD_HORA_ODOMETRO_FIM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_HORA_ODOMETRO_DIF: TBCDField
      FieldName = 'PTD_HORA_ODOMETRO_DIF'
      Origin = 'PTD_HORA_ODOMETRO_DIF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_HORA_QTDE_HORA: TBCDField
      FieldName = 'PTD_HORA_QTDE_HORA'
      Origin = 'PTD_HORA_QTDE_HORA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_HORA_VALOR_HORA: TBCDField
      FieldName = 'PTD_HORA_VALOR_HORA'
      Origin = 'PTD_HORA_VALOR_HORA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_HORA_VALOR_TOTAL: TBCDField
      FieldName = 'PTD_HORA_VALOR_TOTAL'
      Origin = 'PTD_HORA_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_DIARIA_QTDE: TBCDField
      FieldName = 'PTD_DIARIA_QTDE'
      Origin = 'PTD_DIARIA_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_DIARIA_KM_INI: TBCDField
      FieldName = 'PTD_DIARIA_KM_INI'
      Origin = 'PTD_DIARIA_KM_INI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_DIARIA_KM_FIM: TBCDField
      FieldName = 'PTD_DIARIA_KM_FIM'
      Origin = 'PTD_DIARIA_KM_FIM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_DIARIA_KM_DIF: TBCDField
      FieldName = 'PTD_DIARIA_KM_DIF'
      Origin = 'PTD_DIARIA_KM_DIF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_DIARIA_VALOR: TBCDField
      FieldName = 'PTD_DIARIA_VALOR'
      Origin = 'PTD_DIARIA_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_DIARIA_VALOR_TOTAL: TBCDField
      FieldName = 'PTD_DIARIA_VALOR_TOTAL'
      Origin = 'PTD_DIARIA_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_FRETE_QTDE: TBCDField
      FieldName = 'PTD_FRETE_QTDE'
      Origin = 'PTD_FRETE_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_FRETE_KM_INI: TBCDField
      FieldName = 'PTD_FRETE_KM_INI'
      Origin = 'PTD_FRETE_KM_INI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_FRETE_KM_FIM: TBCDField
      FieldName = 'PTD_FRETE_KM_FIM'
      Origin = 'PTD_FRETE_KM_FIM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_FRETE_KM_DIF: TBCDField
      FieldName = 'PTD_FRETE_KM_DIF'
      Origin = 'PTD_FRETE_KM_DIF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_FRETE_VALOR: TBCDField
      FieldName = 'PTD_FRETE_VALOR'
      Origin = 'PTD_FRETE_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_FRETE_VALOR_TOTAL: TBCDField
      FieldName = 'PTD_FRETE_VALOR_TOTAL'
      Origin = 'PTD_FRETE_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_M3_QTDE: TBCDField
      FieldName = 'PTD_M3_QTDE'
      Origin = 'PTD_M3_QTDE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_M3_QTDE_M3: TBCDField
      FieldName = 'PTD_M3_QTDE_M3'
      Origin = 'PTD_M3_QTDE_M3'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_M3_TOTAL_M3: TBCDField
      FieldName = 'PTD_M3_TOTAL_M3'
      Origin = 'PTD_M3_TOTAL_M3'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_M3_VALOR: TBCDField
      FieldName = 'PTD_M3_VALOR'
      Origin = 'PTD_M3_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ParteDiariaPTD_M3_VALOR_TOTAL: TBCDField
      FieldName = 'PTD_M3_VALOR_TOTAL'
      Origin = 'PTD_M3_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_ParteDiaria: TDataSource
    DataSet = fdqryLISTA_ParteDiaria
    Left = 80
    Top = 168
  end
  object dsTB_ParteDiaria: TDataSource
    DataSet = fdqryTB_ParteDiaria
    Left = 256
    Top = 168
  end
end
