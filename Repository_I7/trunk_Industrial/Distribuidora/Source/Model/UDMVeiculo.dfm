object DMVeiculo: TDMVeiculo
  OldCreateOrder = False
  Height = 417
  Width = 579
  object fdtrnsVeiculo: TFDTransaction
    Options.AutoStop = False
    Connection = DMBase.fdconBase
    Left = 80
    Top = 40
  end
  object fdqryLISTA_VEICULO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVeiculo
    SQL.Strings = (
      'select '
      '    tb_veiculo.vei_empresa,'
      '    tb_veiculo.vei_id,'
      '    tb_veiculo.vei_descricao,'
      '    tb_veiculo.vei_marca,'
      '    tb_veiculo.vei_modelo,'
      '    tb_veiculo.vei_ano_fab,'
      '    tb_veiculo.vei_ano_modelo,'
      '    tb_veiculo.vei_chassi,'
      '    tb_veiculo.vei_cor,'
      '    tb_veiculo.vei_placa,'
      '    tb_veiculo.vei_placa_uf,'
      '    tb_veiculo.vei_renavam,'
      '    tb_veiculo.vei_peso_bruto,'
      '    tb_veiculo.vei_peso_carga,'
      '    tb_veiculo.vei_metragem_cubica,'
      '    tb_veiculo.vei_tipo,'
      '    tb_veiculo.vei_status,'
      '    tb_veiculo.vei_observacao,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome'
      'from tb_veiculo'
      
        '   left outer join tb_cliente_veiculo on (tb_veiculo.vei_empresa' +
        ' = tb_cliente_veiculo.cliv_empresa) and'
      
        '                                         (tb_veiculo.vei_id = tb' +
        '_cliente_veiculo.cliv_veiculo)'
      
        '   left outer join tb_cliente on (tb_cliente_veiculo.cliv_empres' +
        'a = tb_cliente.cli_empresa) and'
      
        '                                 (tb_cliente_veiculo.cliv_client' +
        'e = tb_cliente.cli_id)'
      ''
      'where '
      '  (tb_veiculo.vei_empresa = :vei_empresa)'
      'order by tb_veiculo.vei_descricao'
      '')
    Left = 80
    Top = 120
    ParamData = <
      item
        Name = 'VEI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_VEICULOVEI_EMPRESA: TIntegerField
      FieldName = 'VEI_EMPRESA'
      Origin = 'VEI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VEICULOVEI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VEI_ID'
      Origin = 'VEI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VEICULOVEI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'VEI_DESCRICAO'
      Origin = 'VEI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_VEICULOVEI_MARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'VEI_MARCA'
      Origin = 'VEI_MARCA'
      Size = 50
    end
    object fdqryLISTA_VEICULOVEI_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'VEI_MODELO'
      Origin = 'VEI_MODELO'
      Size = 50
    end
    object fdqryLISTA_VEICULOVEI_ANO_FAB: TIntegerField
      DisplayLabel = 'Ano Fabrica'#231#227'o'
      FieldName = 'VEI_ANO_FAB'
      Origin = 'VEI_ANO_FAB'
    end
    object fdqryLISTA_VEICULOVEI_ANO_MODELO: TIntegerField
      DisplayLabel = 'Ano Modelo'
      FieldName = 'VEI_ANO_MODELO'
      Origin = 'VEI_ANO_MODELO'
    end
    object fdqryLISTA_VEICULOVEI_CHASSI: TStringField
      DisplayLabel = 'Chassi'
      FieldName = 'VEI_CHASSI'
      Origin = 'VEI_CHASSI'
    end
    object fdqryLISTA_VEICULOVEI_COR: TStringField
      DisplayLabel = 'Cor'
      FieldName = 'VEI_COR'
      Origin = 'VEI_COR'
    end
    object fdqryLISTA_VEICULOVEI_PLACA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Placa'
      FieldName = 'VEI_PLACA'
      Origin = 'VEI_PLACA'
      Size = 8
    end
    object fdqryLISTA_VEICULOVEI_PLACA_UF: TStringField
      Alignment = taCenter
      DisplayLabel = 'UF'
      FieldName = 'VEI_PLACA_UF'
      Origin = 'VEI_PLACA_UF'
      Size = 2
    end
    object fdqryLISTA_VEICULOVEI_RENAVAM: TStringField
      DisplayLabel = 'RENAVAM'
      FieldName = 'VEI_RENAVAM'
      Origin = 'VEI_RENAVAM'
    end
    object fdqryLISTA_VEICULOVEI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'VEI_PESO_BRUTO'
      Origin = 'VEI_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VEICULOVEI_PESO_CARGA: TBCDField
      DisplayLabel = 'Peso Carga'
      FieldName = 'VEI_PESO_CARGA'
      Origin = 'VEI_PESO_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VEICULOVEI_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Mt. C'#250'bicos'
      FieldName = 'VEI_METRAGEM_CUBICA'
      Origin = 'VEI_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VEICULOVEI_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'VEI_TIPO'
      Origin = 'VEI_TIPO'
      Size = 1
    end
    object fdqryLISTA_VEICULOVEI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'VEI_STATUS'
      Origin = 'VEI_STATUS'
      Size = 1
    end
    object fdqryLISTA_VEICULOVEI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'VEI_OBSERVACAO'
      Origin = 'VEI_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_VEICULOCLI_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_VEICULOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dtsLISTA_VEICULO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_VEICULO
    Left = 80
    Top = 184
  end
  object dsTB_VEICULO: TDataSource
    DataSet = fdqryTB_VEICULO
    Left = 256
    Top = 192
  end
  object fdqryPESQUISA_VEICULO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVeiculo
    SQL.Strings = (
      'select '
      '    tb_veiculo.vei_empresa,'
      '    tb_veiculo.vei_id,'
      '    tb_veiculo.vei_descricao,'
      '    tb_veiculo.vei_placa,'
      '    tb_veiculo.vei_placa_uf,'
      '    tb_veiculo.vei_peso_bruto,'
      '    tb_veiculo.vei_peso_carga,'
      '    tb_veiculo.vei_metragem_cubica,'
      '    case tb_veiculo.vei_tipo when '#39'P'#39' then '#39'PR'#211'PRIO'#39
      '                             when '#39'T'#39' then '#39'TERCEIRO'#39
      '                             end as vei_tipo '
      'from tb_veiculo'
      'where '
      '   ('
      '     (tb_veiculo.vei_empresa = :vei_empresa)      '
      '   and '
      '     (tb_veiculo.vei_status = '#39'A'#39')      '
      '   )'
      'order by tb_veiculo.vei_descricao')
    Left = 80
    Top = 264
    ParamData = <
      item
        Name = 'VEI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_VEICULOVEI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VEI_ID'
      Origin = 'VEI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_VEICULOVEI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'VEI_DESCRICAO'
      Origin = 'VEI_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_VEICULOVEI_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'VEI_PLACA'
      Origin = 'VEI_PLACA'
      Size = 8
    end
    object fdqryPESQUISA_VEICULOVEI_PLACA_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'VEI_PLACA_UF'
      Origin = 'VEI_PLACA_UF'
      Size = 2
    end
    object fdqryPESQUISA_VEICULOVEI_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'VEI_TIPO'
      Origin = 'VEI_TIPO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_VEICULOVEI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'VEI_PESO_BRUTO'
      Origin = 'VEI_PESO_BRUTO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_VEICULOVEI_PESO_CARGA: TBCDField
      DisplayLabel = 'Peso Carga'
      FieldName = 'VEI_PESO_CARGA'
      Origin = 'VEI_PESO_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_VEICULOVEI_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Mt.C'#250'bica'
      FieldName = 'VEI_METRAGEM_CUBICA'
      Origin = 'VEI_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_VEICULOVEI_EMPRESA: TIntegerField
      FieldName = 'VEI_EMPRESA'
      Origin = 'VEI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_VEICULO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_VEICULO
    Left = 80
    Top = 320
  end
  object fdqryTB_VEICULO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVeiculo
    SQL.Strings = (
      'select '
      '    tb_veiculo.vei_empresa,'
      '    tb_veiculo.vei_id,'
      '    tb_veiculo.vei_descricao,'
      '    tb_veiculo.vei_marca,'
      '    tb_veiculo.vei_modelo,'
      '    tb_veiculo.vei_ano_fab,'
      '    tb_veiculo.vei_ano_modelo,'
      '    tb_veiculo.vei_chassi,'
      '    tb_veiculo.vei_cor,'
      '    tb_veiculo.vei_placa,'
      '    tb_veiculo.vei_placa_uf,'
      '    tb_veiculo.vei_renavam,'
      '    tb_veiculo.vei_peso_bruto,'
      '    tb_veiculo.vei_peso_carga,'
      '    tb_veiculo.vei_metragem_cubica,'
      '    tb_veiculo.vei_tipo,'
      '    tb_veiculo.vei_status,'
      '    tb_veiculo.vei_km_litro,'
      '    tb_veiculo.vei_observacao,'
      '    tb_veiculo.vei_tara,'
      '    tb_veiculo.vei_tipo_veiculo,'
      '    tb_veiculo.vei_tipo_carroceria,'
      '    tb_veiculo.vei_RNTRC'
      'from tb_veiculo'
      'where '
      '   ('
      '      (tb_veiculo.vei_empresa = :vei_empresa)'
      '   and '
      '      (tb_veiculo.vei_id = :vei_id)'
      '   )')
    Left = 256
    Top = 128
    ParamData = <
      item
        Name = 'VEI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VEI_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_VEICULOVEI_EMPRESA: TIntegerField
      FieldName = 'VEI_EMPRESA'
      Origin = 'VEI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VEICULOVEI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VEI_ID'
      Origin = 'VEI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VEICULOVEI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'VEI_DESCRICAO'
      Origin = 'VEI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_VEICULOVEI_MARCA: TStringField
      DisplayLabel = 'Marca'
      FieldName = 'VEI_MARCA'
      Origin = 'VEI_MARCA'
      Size = 50
    end
    object fdqryTB_VEICULOVEI_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'VEI_MODELO'
      Origin = 'VEI_MODELO'
      Size = 50
    end
    object fdqryTB_VEICULOVEI_ANO_FAB: TIntegerField
      DisplayLabel = 'Ano Fabrica'#231#227'o'
      FieldName = 'VEI_ANO_FAB'
      Origin = 'VEI_ANO_FAB'
    end
    object fdqryTB_VEICULOVEI_ANO_MODELO: TIntegerField
      DisplayLabel = 'Ano Modelo'
      FieldName = 'VEI_ANO_MODELO'
      Origin = 'VEI_ANO_MODELO'
    end
    object fdqryTB_VEICULOVEI_CHASSI: TStringField
      DisplayLabel = 'Chassi'
      FieldName = 'VEI_CHASSI'
      Origin = 'VEI_CHASSI'
    end
    object fdqryTB_VEICULOVEI_COR: TStringField
      DisplayLabel = 'Cor'
      FieldName = 'VEI_COR'
      Origin = 'VEI_COR'
    end
    object fdqryTB_VEICULOVEI_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'VEI_PLACA'
      Origin = 'VEI_PLACA'
      Size = 8
    end
    object fdqryTB_VEICULOVEI_PLACA_UF: TStringField
      Alignment = taCenter
      DisplayLabel = 'Placa UF'
      FieldName = 'VEI_PLACA_UF'
      Origin = 'VEI_PLACA_UF'
      Size = 2
    end
    object fdqryTB_VEICULOVEI_RENAVAM: TStringField
      DisplayLabel = 'RENAVAM'
      FieldName = 'VEI_RENAVAM'
      Origin = 'VEI_RENAVAM'
    end
    object fdqryTB_VEICULOVEI_PESO_BRUTO: TBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'VEI_PESO_BRUTO'
      Origin = 'VEI_PESO_BRUTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VEICULOVEI_PESO_CARGA: TBCDField
      DisplayLabel = 'Peso Carga'
      FieldName = 'VEI_PESO_CARGA'
      Origin = 'VEI_PESO_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VEICULOVEI_METRAGEM_CUBICA: TBCDField
      DisplayLabel = 'Mt. C'#250'bicos'
      FieldName = 'VEI_METRAGEM_CUBICA'
      Origin = 'VEI_METRAGEM_CUBICA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VEICULOVEI_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'VEI_TIPO'
      Origin = 'VEI_TIPO'
      Size = 1
    end
    object fdqryTB_VEICULOVEI_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'VEI_STATUS'
      Origin = 'VEI_STATUS'
      Size = 1
    end
    object fdqryTB_VEICULOVEI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'VEI_OBSERVACAO'
      Origin = 'VEI_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_VEICULOVEI_KM_LITRO: TBCDField
      DisplayLabel = 'Km por Litro'
      FieldName = 'VEI_KM_LITRO'
      Origin = 'VEI_KM_LITRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VEICULOVEI_TARA: TBCDField
      FieldName = 'VEI_TARA'
      Origin = 'VEI_TARA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VEICULOVEI_TIPO_VEICULO: TIntegerField
      FieldName = 'VEI_TIPO_VEICULO'
      Origin = 'VEI_TIPO_VEICULO'
    end
    object fdqryTB_VEICULOVEI_TIPO_CARROCERIA: TIntegerField
      FieldName = 'VEI_TIPO_CARROCERIA'
      Origin = 'VEI_TIPO_CARROCERIA'
    end
    object fdqryTB_VEICULOVEI_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'VEI_RNTRC'
      Origin = 'VEI_RNTRC'
    end
  end
  object dsLISTA_VEICULO_MANUTENCAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_VEICULO_MANUTENCAO
    Left = 256
    Top = 320
  end
  object fdqryLISTA_VEICULO_MANUTENCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVeiculo
    SQL.Strings = (
      'select '
      '    tb_veiculo_manutencao.veim_empresa,'
      '    tb_veiculo_manutencao.veim_veiculo,'
      '    tb_veiculo_manutencao.veim_sequencia,'
      '    tb_veiculo_manutencao.veim_dt_manutencao,'
      '    tb_veiculo_manutencao.veim_dt_lancamento,'
      '    tb_veiculo_manutencao.veim_usuario,'
      '    tb_veiculo_manutencao.veim_descricao,'
      '    tb_veiculo_manutencao.veim_observacao,'
      '    tb_veiculo_manutencao.veim_valor,'
      '    tb_veiculo_manutencao.veim_km_veiculo,'
      '    tb_usuario.usu_nome'
      'from tb_veiculo_manutencao'
      
        '   left outer join tb_usuario on (tb_veiculo_manutencao.veim_usu' +
        'ario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_veiculo_manutencao.veim_empresa = :veim_empresa)'
      '   and '
      '      (tb_veiculo_manutencao.veim_veiculo = :veim_veiculo)'
      '   )'
      'order by tb_veiculo_manutencao.veim_sequencia desc')
    Left = 256
    Top = 264
    ParamData = <
      item
        Name = 'VEIM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VEIM_VEICULO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_EMPRESA: TIntegerField
      FieldName = 'VEIM_EMPRESA'
      Origin = 'VEIM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_VEICULO: TIntegerField
      DisplayLabel = 'Veiculo'
      FieldName = 'VEIM_VEICULO'
      Origin = 'VEIM_VEICULO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'VEIM_SEQUENCIA'
      Origin = 'VEIM_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_DT_MANUTENCAO: TDateField
      DisplayLabel = 'Dt. Manuten'#231#227'o'
      FieldName = 'VEIM_DT_MANUTENCAO'
      Origin = 'VEIM_DT_MANUTENCAO'
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'VEIM_USUARIO'
      Origin = 'VEIM_USUARIO'
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'VEIM_DESCRICAO'
      Origin = 'VEIM_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'VEIM_OBSERVACAO'
      Origin = 'VEIM_OBSERVACAO'
      Size = 2000
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VEIM_VALOR'
      Origin = 'VEIM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_KM_VEICULO: TBCDField
      DisplayLabel = 'Km Ve'#237'culo'
      FieldName = 'VEIM_KM_VEICULO'
      Origin = 'VEIM_KM_VEICULO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VEICULO_MANUTENCAOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_VEICULO_MANUTENCAOVEIM_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'VEIM_DT_LANCAMENTO'
      Origin = 'VEIM_DT_LANCAMENTO'
    end
  end
  object fdqryTB_VEICULO_MANUTENCAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVeiculo
    SQL.Strings = (
      'select '
      '    tb_veiculo_manutencao.veim_empresa,'
      '    tb_veiculo_manutencao.veim_veiculo,'
      '    tb_veiculo_manutencao.veim_sequencia,'
      '    tb_veiculo_manutencao.veim_dt_manutencao,'
      '    tb_veiculo_manutencao.veim_dt_lancamento,'
      '    tb_veiculo_manutencao.veim_usuario,'
      '    tb_veiculo_manutencao.veim_descricao,'
      '    tb_veiculo_manutencao.veim_observacao,'
      '    tb_veiculo_manutencao.veim_valor,'
      '    tb_veiculo_manutencao.veim_km_veiculo'
      'from tb_veiculo_manutencao'
      'where '
      '   ('
      '      (tb_veiculo_manutencao.veim_empresa = :veim_empresa)'
      '   and '
      '      (tb_veiculo_manutencao.veim_veiculo = :veim_veiculo)'
      '   and '
      '      (tb_veiculo_manutencao.veim_sequencia = :veim_sequencia)'
      '   )')
    Left = 456
    Top = 264
    ParamData = <
      item
        Name = 'VEIM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'VEIM_VEICULO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'VEIM_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_VEICULO_MANUTENCAOVEIM_EMPRESA: TIntegerField
      FieldName = 'VEIM_EMPRESA'
      Origin = 'VEIM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_VEICULO: TIntegerField
      DisplayLabel = 'Ve'#237'culo'
      FieldName = 'VEIM_VEICULO'
      Origin = 'VEIM_VEICULO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_SEQUENCIA: TIntegerField
      DisplayLabel = 'Sequ'#234'ncia'
      FieldName = 'VEIM_SEQUENCIA'
      Origin = 'VEIM_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_DT_MANUTENCAO: TDateField
      DisplayLabel = 'Dt. Manuten'#231#227'o'
      FieldName = 'VEIM_DT_MANUTENCAO'
      Origin = 'VEIM_DT_MANUTENCAO'
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'VEIM_USUARIO'
      Origin = 'VEIM_USUARIO'
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'VEIM_DESCRICAO'
      Origin = 'VEIM_DESCRICAO'
      Size = 100
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'VEIM_OBSERVACAO'
      Origin = 'VEIM_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VEIM_VALOR'
      Origin = 'VEIM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_KM_VEICULO: TBCDField
      DisplayLabel = 'Km Ve'#237'culo'
      FieldName = 'VEIM_KM_VEICULO'
      Origin = 'VEIM_KM_VEICULO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VEICULO_MANUTENCAOVEIM_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'VEIM_DT_LANCAMENTO'
      Origin = 'VEIM_DT_LANCAMENTO'
    end
  end
  object dsTB_VEICULO_MANUTENCAO: TDataSource
    DataSet = fdqryTB_VEICULO_MANUTENCAO
    Left = 456
    Top = 320
  end
  object fdqryLISTA_CARGA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVeiculo
    SQL.Strings = (
      'select '
      '    tb_carga.carg_empresa,'
      '    tb_carga.carg_status,'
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
      '     (tb_carga.carg_veiculo = :carg_veiculo)'
      '   )'
      'order by tb_carga.carg_id desc')
    Left = 464
    Top = 136
    ParamData = <
      item
        Name = 'CARG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CARG_VEICULO'
        DataType = ftInteger
        ParamType = ptInput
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
  end
  object dsLISTA_CARGA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CARGA
    Left = 464
    Top = 200
  end
  object fdqryRel_Frota_Veiculo_Sintetico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVeiculo
    SQL.Strings = (
      'select '
      '    tb_veiculo.vei_id,'
      '    tb_veiculo.vei_descricao,'
      '    tb_veiculo.vei_placa,'
      '    (select'
      '            coalesce(sum(tb_veiculo_manutencao.veim_valor), 0)'
      '        from tb_veiculo_manutencao'
      '        where'
      
        '              (tb_veiculo_manutencao.veim_empresa = :vei_empresa' +
        ')'
      '           and '
      
        '              (tb_veiculo_manutencao.veim_veiculo = tb_veiculo.v' +
        'ei_id)'
      '           and '
      
        '              (tb_veiculo_manutencao.veim_dt_manutencao between ' +
        ':data_inicial and :data_final)'
      ''
      '    ) as Valor_Manutencao,'
      '    (select'
      '            count(tb_veiculo_manutencao.veim_sequencia)'
      '        from tb_veiculo_manutencao'
      '        where'
      
        '              (tb_veiculo_manutencao.veim_empresa = :vei_empresa' +
        ')'
      '           and '
      
        '              (tb_veiculo_manutencao.veim_veiculo = tb_veiculo.v' +
        'ei_id)'
      '           and '
      
        '              (tb_veiculo_manutencao.veim_dt_manutencao between ' +
        ':data_inicial and :data_final)'
      ''
      '    ) as Qtde_Manutencao,'
      '    (select'
      '        coalesce(sum(tb_carga.carg_valor_total), 0)'
      '    from tb_carga'
      '    where'
      '          (tb_carga.carg_empresa = :vei_empresa)'
      '       and '
      '          (tb_carga.carg_veiculo = tb_veiculo.vei_id)'
      '       and'
      
        '          (tb_carga.carg_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '       and '
      '          (tb_carga.carg_status <> '#39'C'#39')'
      '     ) as Valor_Carga,'
      '    (select'
      '        coalesce(sum(tb_carga.carg_km_gasto), 0)'
      '    from tb_carga'
      '    where'
      '          (tb_carga.carg_empresa = :vei_empresa)'
      '       and '
      '          (tb_carga.carg_veiculo = tb_veiculo.vei_id)'
      '       and'
      
        '          (tb_carga.carg_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '       and '
      '          (tb_carga.carg_status <> '#39'C'#39')'
      '     ) as Km_Gasto,'
      '     (select'
      '        count(tb_carga.carg_id)'
      '    from tb_carga'
      '    where'
      '          (tb_carga.carg_empresa = :vei_empresa)'
      '       and '
      '          (tb_carga.carg_veiculo = tb_veiculo.vei_id)'
      '       and '
      
        '          (tb_carga.carg_dt_emissao between :data_inicial and :d' +
        'ata_final)'
      '       and '
      '          (tb_carga.carg_status <> '#39'C'#39')'
      '     ) as Qtde_Carga'
      'from tb_veiculo'
      'where'
      '  (tb_veiculo.vei_empresa = :vei_empresa)')
    Left = 256
    Top = 40
    ParamData = <
      item
        Name = 'VEI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    object fdqryRel_Frota_Veiculo_SinteticoVEI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Ve'#237'culo'
      FieldName = 'VEI_ID'
      Origin = 'VEI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Frota_Veiculo_SinteticoVEI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Ve'#237'culo'
      FieldName = 'VEI_DESCRICAO'
      Origin = 'VEI_DESCRICAO'
      Size = 100
    end
    object fdqryRel_Frota_Veiculo_SinteticoVEI_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'VEI_PLACA'
      Origin = 'VEI_PLACA'
      Size = 8
    end
    object fdqryRel_Frota_Veiculo_SinteticoVALOR_MANUTENCAO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Manuten'#231#227'o'
      FieldName = 'VALOR_MANUTENCAO'
      Origin = 'VALOR_MANUTENCAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Frota_Veiculo_SinteticoQTDE_MANUTENCAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Manuten'#231#227'o'
      FieldName = 'QTDE_MANUTENCAO'
      Origin = 'QTDE_MANUTENCAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryRel_Frota_Veiculo_SinteticoVALOR_CARGA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Carga'
      FieldName = 'VALOR_CARGA'
      Origin = 'VALOR_CARGA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Frota_Veiculo_SinteticoKM_GASTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'KM Rodado'
      FieldName = 'KM_GASTO'
      Origin = 'KM_GASTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Frota_Veiculo_SinteticoQTDE_CARGA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Carga'
      FieldName = 'QTDE_CARGA'
      Origin = 'QTDE_CARGA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
  end
end
