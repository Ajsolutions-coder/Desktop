object DMDashBoard: TDMDashBoard
  Height = 577
  Width = 792
  object fdqryRECEBER_TIPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDashboard
    SQL.Strings = (
      'select '
      '    Sum(coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '     * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)    '
      '    ) as VALOR_TOTAL,'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date)) * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)) as VALOR_AB' +
        'ERTO,'
      '    tb_especie_moeda.esp_id,'
      '    tb_especie_moeda.esp_sequencia,'
      
        '    coalesce(tb_especie_moeda.esp_descricao, '#39'N'#195'O INFORMADO'#39') as' +
        ' esp_descricao'
      'from tb_recebimento'
      
        '   left outer join tb_especie_moeda on (tb_recebimento.rec_espec' +
        'ie_moeda = tb_especie_moeda.esp_id)'
      'where'
      '    (tb_recebimento.rec_empresa = :rec_empresa)'
      '  and '
      
        '    (tb_recebimento.rec_dt_vencimento between :dt_inicial and :d' +
        't_final)'
      '  and '
      '    (tb_recebimento.rec_status <> '#39'CN'#39')'
      ' and '
      '    (tb_recebimento.rec_status <> '#39'NG'#39')'
      '  and '
      '    (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      'group by tb_especie_moeda.esp_id,'
      '    tb_especie_moeda.esp_sequencia,'
      '    tb_especie_moeda.esp_descricao'
      
        'having sum((select coalesce(valor_aberto, 0) from sp_recebimento' +
        '_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curre' +
        'nt_date)) * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)) <> 0'
      ''
      
        'order by tb_especie_moeda.esp_sequencia, tb_especie_moeda.esp_de' +
        'scricao'
      '')
    Left = 64
    Top = 96
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRECEBER_TIPOESP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Tipo'
      FieldName = 'ESP_ID'
      Origin = 'ESP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRECEBER_TIPOESP_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'ESP_SEQUENCIA'
      Origin = 'ESP_SEQUENCIA'
    end
    object fdqryRECEBER_TIPOESP_DESCRICAO: TStringField
      DisplayLabel = 'Tipo Documento'
      FieldName = 'ESP_DESCRICAO'
      Origin = 'ESP_DESCRICAO'
      Size = 50
    end
    object fdqryRECEBER_TIPOVALOR_TOTAL: TBCDField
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
    object fdqryRECEBER_TIPOVALOR_ABERTO: TBCDField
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
  object dsREEBER_TIPO: TDataSource
    DataSet = fdqryRECEBER_TIPO
    Left = 64
    Top = 144
  end
  object fdqryRECEBER_DIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDashboard
    SQL.Strings = (
      'select '
      '   tb_recebimento.rec_dt_vencimento,'
      '    (CASE EXTRACT(MONTH FROM tb_recebimento.rec_dt_vencimento)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      
        '      END || '#39'-'#39' || substring(extract(year from tb_recebimento.r' +
        'ec_dt_vencimento) from 3 for 4)) as mes,'
      
        '    (lpad(extract(day from tb_recebimento.rec_dt_vencimento), 2,' +
        ' '#39'0'#39') || '#39'-'#39' ||'
      '    (CASE EXTRACT(MONTH FROM tb_recebimento.rec_dt_vencimento)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      '      END)) as vencimento,'
      '    ROW_NUMBER() OVER () as seq,   '
      'Sum(coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0) '
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento, tb_recebimento.re' +
        'c_valor_multa, 0), 0) +'
      
        '     (coalesce(tb_recebimento.rec_valor_juros, 0) + (select coal' +
        'esce(valor_juros, 0) from sp_rec_juros_aberto(tb_recebimento.rec' +
        '_empresa, tb_recebimento.rec_id, current_date)))'
      '     * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)    '
      '    ) as VALOR_TOTAL,'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_recebimento_ab' +
        'erto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_' +
        'date)) * iif(tb_recebimento.rec_tipo = '#39'CR'#39', -1, 1)) as VALOR_AB' +
        'ERTO'
      ''
      'from tb_recebimento'
      'where'
      '    (tb_recebimento.rec_empresa = :rec_empresa)'
      '  and '
      
        '    (tb_recebimento.rec_dt_vencimento between :dt_inicial and :d' +
        't_final)'
      '  and '
      '    (tb_recebimento.rec_status <> '#39'CN'#39')'
      ' and '
      '    (tb_recebimento.rec_status <> '#39'NG'#39')'
      '   and '
      '    (tb_recebimento.rec_aberto = '#39'S'#39')'
      'group by 1, 2,3'
      ''
      'order by 1')
    Left = 176
    Top = 96
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRECEBER_DIAVENCIMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vencimento'
      FieldName = 'VENCIMENTO'
      Origin = 'VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryRECEBER_DIAVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRECEBER_DIAVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRECEBER_DIAMES: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MES'
      Origin = 'MES'
      ProviderFlags = []
      ReadOnly = True
      Size = 9
    end
    object fdqryRECEBER_DIAREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryRECEBER_DIASEQ: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'SEQ'
      Origin = 'SEQ'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsRECEBER_DIA: TDataSource
    DataSet = fdqryRECEBER_DIA
    Left = 176
    Top = 140
  end
  object fdtrnsDashboard: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 56
    Top = 16
  end
  object fdqryTB_DASH_BOARD: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDashboard
    SQL.Strings = (
      'select '
      '    tb_dash_board.*'
      'from tb_dash_board'
      'where '
      '   ('
      '      (tb_dash_board.dsh_empresa = :dsh_empresa)'
      '   and '
      '      (tb_dash_board.dsh_usuario = :dsh_usuario)'
      '   )')
    Left = 72
    Top = 248
    ParamData = <
      item
        Name = 'DSH_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'DSH_USUARIO'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_DASH_BOARDDSH_EMPRESA: TIntegerField
      FieldName = 'DSH_EMPRESA'
      Origin = 'DSH_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DASH_BOARDDSH_USUARIO: TIntegerField
      FieldName = 'DSH_USUARIO'
      Origin = 'DSH_USUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC: TStringField
      DisplayLabel = 'Tipo Filtro Contas '#224' Receber'
      FieldName = 'DSH_TIPO_FILTRO_REC'
      Origin = 'DSH_TIPO_FILTRO_REC'
      Size = 1
    end
    object fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC: TIntegerField
      DisplayLabel = 'Valor Filtrar Contas '#224' Receber'
      FieldName = 'DSH_VALOR_FILTRO_REC'
      Origin = 'DSH_VALOR_FILTRO_REC'
    end
    object fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG: TStringField
      DisplayLabel = 'Tipo Filtro Contas '#224' Pagar'
      FieldName = 'DSH_TIPO_FILTRO_PAG'
      Origin = 'DSH_TIPO_FILTRO_PAG'
      Size = 1
    end
    object fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG: TIntegerField
      DisplayLabel = 'Valor Filtrar Contas '#224' Pagar'
      FieldName = 'DSH_VALOR_FILTRO_PAG'
      Origin = 'DSH_VALOR_FILTRO_PAG'
    end
    object fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT: TStringField
      DisplayLabel = 'Tipo filtro faturamento'
      FieldName = 'DSH_TIPO_FILTRO_FAT'
      Origin = 'DSH_TIPO_FILTRO_FAT'
      Size = 1
    end
    object fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT: TIntegerField
      DisplayLabel = 'Valor filtrar faturamento'
      FieldName = 'DSH_VALOR_FILTRO_FAT'
      Origin = 'DSH_VALOR_FILTRO_FAT'
    end
    object fdqryTB_DASH_BOARDDSH_PADRAO: TStringField
      DisplayLabel = 'Dashboard padr'#227'o para outros usu'#225'rios'
      FieldName = 'DSH_PADRAO'
      Origin = 'DSH_PADRAO'
      Size = 1
    end
    object fdqryTB_DASH_BOARDDSH_ABERTO: TStringField
      DisplayLabel = 'Dashboard aberto ao abrir sistema'
      FieldName = 'DSH_ABERTO'
      Origin = 'DSH_ABERTO'
      Size = 1
    end
    object fdqryTB_DASH_BOARDDSH_LAYOUT_PADRAO: TBlobField
      FieldName = 'DSH_LAYOUT_PADRAO'
      Origin = 'DSH_LAYOUT_PADRAO'
    end
    object fdqryTB_DASH_BOARDDSH_LAYOUT_ATUAL: TBlobField
      FieldName = 'DSH_LAYOUT_ATUAL'
      Origin = 'DSH_LAYOUT_ATUAL'
    end
  end
  object dsTB_DASH_BOARD: TDataSource
    DataSet = fdqryTB_DASH_BOARD
    Left = 72
    Top = 296
  end
  object fdqryPAGAR_TIPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDashboard
    SQL.Strings = (
      'select '
      '    Sum(coalesce(tb_pagamento.pag_valor, 0)'
      '     - coalesce(tb_pagamento.pag_valor_desconto, 0)'
      '     + coalesce(tb_pagamento.pag_valor_acrescimo, 0)'
      '     * iif(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1)'
      '    ) as VALOR_TOTAL,'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))' +
        ' * iif(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1)) as VALOR_ABERTO,'
      '    tb_especie_moeda.esp_id,'
      '    tb_especie_moeda.esp_sequencia,'
      
        '    coalesce(tb_especie_moeda.esp_descricao, '#39' N'#195'O INFORMADO'#39') a' +
        's esp_descricao'
      'from tb_pagamento'
      
        '   left outer join tb_especie_moeda on (tb_pagamento.pag_especie' +
        '_moeda = tb_especie_moeda.esp_id)'
      'where'
      '    (tb_pagamento.pag_empresa = :rec_empresa)'
      '  and '
      
        '    (tb_pagamento.pag_dt_vencimento between :dt_inicial and :dt_' +
        'final)'
      '  and '
      '    (tb_pagamento.pag_status <> '#39'CN'#39')'
      'group by tb_especie_moeda.esp_id,'
      '    tb_especie_moeda.esp_sequencia,'
      '    tb_especie_moeda.esp_descricao'
      
        'having sum((select coalesce(valor_aberto, 0) from sp_pagamento_a' +
        'berto(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_dat' +
        'e)) * iif(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1)) <> 0'
      ''
      
        'order by tb_especie_moeda.esp_sequencia, tb_especie_moeda.esp_de' +
        'scricao')
    Left = 312
    Top = 112
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPAGAR_TIPOVALOR_TOTAL: TBCDField
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPAGAR_TIPOVALOR_ABERTO: TBCDField
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      Precision = 18
      Size = 2
    end
    object fdqryPAGAR_TIPOESP_ID: TIntegerField
      FieldName = 'ESP_ID'
      Origin = 'ESP_ID'
    end
    object fdqryPAGAR_TIPOESP_SEQUENCIA: TIntegerField
      FieldName = 'ESP_SEQUENCIA'
      Origin = 'ESP_SEQUENCIA'
    end
    object fdqryPAGAR_TIPOESP_DESCRICAO: TStringField
      FieldName = 'ESP_DESCRICAO'
      Origin = 'ESP_DESCRICAO'
      Size = 50
    end
  end
  object dsPAGAR_TIPO: TDataSource
    DataSet = fdqryPAGAR_TIPO
    Left = 312
    Top = 160
  end
  object fdqryPAGAR_DIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDashboard
    SQL.Strings = (
      'select'
      '    tb_pagamento.pag_dt_vencimento,'
      '    (CASE EXTRACT(MONTH FROM tb_pagamento.pag_dt_vencimento)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      
        '      END || '#39'-'#39' || substring(extract(year from tb_pagamento.pag' +
        '_dt_vencimento) from 3 for 4)) as mes,'
      
        '    (lpad(extract(day from tb_pagamento.pag_dt_vencimento), 2, '#39 +
        '0'#39') || '#39'-'#39' ||'
      '    (CASE EXTRACT(MONTH FROM tb_pagamento.pag_dt_vencimento)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      '      END)) as vencimento,'
      '    ROW_NUMBER() OVER () as seq,'
      '    Sum(coalesce(tb_pagamento.pag_valor, 0)'
      '     - coalesce(tb_pagamento.pag_valor_desconto, 0)'
      '     + coalesce(tb_pagamento.pag_valor_acrescimo, 0)'
      '     * iif(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1)'
      '    ) as VALOR_TOTAL,'
      
        '    sum((select coalesce(valor_aberto, 0) from sp_pagamento_aber' +
        'to(tb_pagamento.pag_empresa, tb_pagamento.pag_id, current_date))' +
        ' * iif(tb_pagamento.pag_tipo = '#39'CR'#39', -1, 1)) as VALOR_ABERTO'
      ''
      'from tb_pagamento'
      'where'
      '    (tb_pagamento.pag_empresa = :rec_empresa)'
      '  and '
      
        '    (tb_pagamento.pag_dt_vencimento between :dt_inicial and :dt_' +
        'final)'
      '  and '
      '    (tb_pagamento.pag_status <> '#39'CN'#39')'
      'and '
      '    (tb_pagamento.pag_tipo <> '#39'CR'#39')'
      '   and '
      '    (tb_pagamento.pag_aberto = '#39'S'#39')'
      'group by 1, 2, 3'
      ''
      'order by 1, 2, 3')
    Left = 424
    Top = 112
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryPAGAR_DIAMES: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MES'
      Origin = 'MES'
      ProviderFlags = []
      ReadOnly = True
      Size = 7
    end
    object fdqryPAGAR_DIAVENCIMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VENCIMENTO'
      Origin = 'VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryPAGAR_DIAVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPAGAR_DIAVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPAGAR_DIAPAG_DT_VENCIMENTO: TDateField
      FieldName = 'PAG_DT_VENCIMENTO'
      Origin = 'PAG_DT_VENCIMENTO'
    end
    object fdqryPAGAR_DIASEQ: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'SEQ'
      Origin = 'SEQ'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsPAGAR_DIA: TDataSource
    DataSet = fdqryPAGAR_DIA
    Left = 424
    Top = 156
  end
  object fdqryPEDIDO_FAT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDashboard
    SQL.Strings = (
      'select '
      '    tb_pedido_venda.pev_dt_faturamento,'
      '    (CASE EXTRACT(MONTH FROM tb_pedido_venda.pev_dt_faturamento)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      
        '      END || '#39'-'#39' || substring(extract(year from tb_pedido_venda.' +
        'pev_dt_faturamento) from 3 for 4)) as mes,'
      
        '    (lpad(extract(day from tb_pedido_venda.pev_dt_faturamento), ' +
        '2, '#39'0'#39') || '#39'-'#39' ||'
      '    (CASE EXTRACT(MONTH FROM tb_pedido_venda.pev_dt_faturamento)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      '      END)) as data_faturamento,'
      '    ROW_NUMBER() OVER () as seq,'
      '    coalesce(count(tb_pedido_venda.pev_id) ,0) as qtde_pedido,'
      
        '    coalesce(sum(coalesce(tb_pedido_venda.pev_valor_total, 0)), ' +
        '0) as pev_valor_total,'
      
        '    coalesce(sum(iif((coalesce(tb_nota_fiscal.nf_status, '#39#39') in ' +
        '('#39'T'#39', '#39'A'#39', '#39'S'#39', '#39'N'#39', '#39'E'#39')), tb_pedido_venda.pev_total_nota, 0)),' +
        ' 0) as pev_total_nota'
      'from tb_pedido_venda'
      
        '  left outer join tb_natureza_operacao on (tb_pedido_venda.pev_n' +
        'atureza_operacao = tb_natureza_operacao.nop_id)'
      
        '  left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empresa' +
        ' = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fisc' +
        'al = tb_nota_fiscal.nf_id)'
      'where '
      '   ('
      '      (tb_pedido_venda.pev_empresa = :empresa)'
      '   and'
      '      (tb_pedido_venda.pev_status = '#39'F'#39')'
      '   and'
      '      (tb_pedido_venda.PEV_PEDIDO_ENTREGA is null)'
      '   and'
      
        '       (tb_pedido_venda.pev_dt_faturamento between :dt_inicial a' +
        'nd :dt_final)'
      '   )'
      '   group by 1,2,3'
      '   order by 1,2,3')
    Left = 384
    Top = 272
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPEDIDO_FATPEV_DT_FATURAMENTO: TDateField
      FieldName = 'PEV_DT_FATURAMENTO'
      Origin = 'PEV_DT_FATURAMENTO'
    end
    object fdqryPEDIDO_FATMES: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#234's'
      FieldName = 'MES'
      Origin = 'MES'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryPEDIDO_FATDATA_FATURAMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data'
      FieldName = 'DATA_FATURAMENTO'
      Origin = 'DATA_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryPEDIDO_FATSEQ: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'SEQ'
      Origin = 'SEQ'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPEDIDO_FATQTDE_PEDIDO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_PEDIDO'
      Origin = 'QTDE_PEDIDO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPEDIDO_FATPEV_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Pedidos'
      FieldName = 'PEV_VALOR_TOTAL'
      Origin = 'PEV_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPEDIDO_FATPEV_TOTAL_NOTA: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Notas Fiscais'
      FieldName = 'PEV_TOTAL_NOTA'
      Origin = 'PEV_TOTAL_NOTA'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsPEDIDO_FAT: TDataSource
    DataSet = fdqryPEDIDO_FAT
    Left = 384
    Top = 320
  end
  object dsNOTAS_FAT: TDataSource
    DataSet = fdqryNOTAS_FAT
    Left = 552
    Top = 328
  end
  object fdqryNOTAS_FAT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDashboard
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    (CASE EXTRACT(MONTH FROM tb_nota_fiscal.nf_dt_emissao)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      
        '      END || '#39'-'#39' || substring(extract(year from tb_nota_fiscal.n' +
        'f_dt_emissao) from 3 for 4)) as mes,'
      
        '    (lpad(extract(day from tb_nota_fiscal.nf_dt_emissao), 2, '#39'0'#39 +
        ') || '#39'-'#39' ||'
      '    (CASE EXTRACT(MONTH FROM tb_nota_fiscal.nf_dt_emissao)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      '      END)) as data_faturamento,'
      '    ROW_NUMBER() OVER () as seq,'
      
        '    coalesce(sum(iif((coalesce(tb_nota_fiscal.nf_status, '#39#39') in ' +
        '('#39'T'#39', '#39'N'#39')), tb_nota_fiscal.nf_valor_total, 0)), 0) as valor_tra' +
        'nsmitido,'
      
        '    coalesce(sum(iif((coalesce(tb_nota_fiscal.nf_status, '#39#39') = '#39 +
        'C'#39'), tb_nota_fiscal.nf_valor_total, 0)), 0) as valor_cancelado,'
      
        '    coalesce(sum(iif((coalesce(tb_nota_fiscal.nf_status, '#39#39') in ' +
        '('#39'A'#39', '#39'S'#39', '#39'E'#39')), tb_nota_fiscal.nf_valor_total, 0)), 0) as valo' +
        'r_pendente'
      'from tb_nota_fiscal'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_na' +
        'tureza_operacao = tb_natureza_operacao.nop_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and'
      '      (tb_nota_fiscal.nf_emitir_receber = '#39'E'#39')'
      '   and'
      
        '      (tb_nota_fiscal.nf_status in ('#39'T'#39', '#39'N'#39', '#39'C'#39', '#39'A'#39', '#39'S'#39', '#39'E'#39 +
        '))'
      '     and'
      
        '      (tb_nota_fiscal.nf_dt_emissao between :dt_inicial and :dt_' +
        'final)'
      '   )'
      'group by 1,2,3'
      'order by 1,2,3')
    Left = 552
    Top = 272
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object fdqryNOTAS_FATNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryNOTAS_FATMES: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M'#234's'
      FieldName = 'MES'
      Origin = 'MES'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryNOTAS_FATDATA_FATURAMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data'
      FieldName = 'DATA_FATURAMENTO'
      Origin = 'DATA_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryNOTAS_FATSEQ: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Seq.'
      FieldName = 'SEQ'
      Origin = 'SEQ'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryNOTAS_FATVALOR_TRANSMITIDO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Transmitido'
      FieldName = 'VALOR_TRANSMITIDO'
      Origin = 'VALOR_TRANSMITIDO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryNOTAS_FATVALOR_CANCELADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cancelado'
      FieldName = 'VALOR_CANCELADO'
      Origin = 'VALOR_CANCELADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryNOTAS_FATVALOR_PENDENTE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sem Retorno'
      FieldName = 'VALOR_PENDENTE'
      Origin = 'VALOR_PENDENTE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryOS_FAT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDashboard
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_dt_faturamento,'
      '    (CASE EXTRACT(MONTH FROM tb_ordem_servico.os_dt_faturamento)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      
        '      END || '#39'-'#39' || substring(extract(year from tb_ordem_servico' +
        '.os_dt_faturamento) from 3 for 4)) as mes,'
      
        '    (lpad(extract(day from tb_ordem_servico.os_dt_faturamento), ' +
        '2, '#39'0'#39') || '#39'-'#39' ||'
      '    (CASE EXTRACT(MONTH FROM tb_ordem_servico.os_dt_faturamento)'
      '        WHEN 1 THEN '#39'JAN'#39
      '        WHEN 2 THEN '#39'FEV'#39
      '        WHEN 3 THEN '#39'MAR'#39
      '        WHEN 4 THEN '#39'ABR'#39
      '        WHEN 5 THEN '#39'MAI'#39
      '        WHEN 6 THEN '#39'JUN'#39
      '        WHEN 7 THEN '#39'JUL'#39
      '        WHEN 8 THEN '#39'AGO'#39
      '        WHEN 9 THEN '#39'SET'#39
      '        WHEN 10 THEN '#39'OUT'#39
      '        WHEN 11 THEN '#39'NOV'#39
      '        WHEN 12 THEN '#39'DEZ'#39
      '      END)) as data_faturamento,'
      '    ROW_NUMBER() OVER () as seq,'
      '    coalesce(count(tb_ordem_servico.os_id) ,0) as qtde_pedido,'
      
        '    coalesce(sum(coalesce(tb_ordem_servico.os_valor_total, 0)), ' +
        '0) as os_valor_total,'
      
        '    coalesce(sum(coalesce(tb_ordem_servico.os_valor_produtos, 0)' +
        '), 0) as os_valor_produtos,'
      
        '    coalesce(sum(coalesce(tb_ordem_servico.os_valor_servico, 0))' +
        ', 0) as os_valor_servico'
      'from tb_ordem_servico'
      
        '  left outer join tb_natureza_operacao on (tb_ordem_servico.os_n' +
        'atureza_operacao = tb_natureza_operacao.nop_id)'
      'where'
      '   ('
      '      (tb_ordem_servico.os_empresa = :empresa)'
      '   and'
      '      (tb_ordem_servico.os_status = '#39'F'#39')'
      '   and'
      
        '       (tb_ordem_servico.os_dt_faturamento between :dt_inicial a' +
        'nd :dt_final)'
      '   )'
      '   group by 1,2,3'
      '   order by 1,2,3')
    Left = 248
    Top = 272
    ParamData = <
      item
        Name = 'EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
        Value = 44562d
      end
      item
        Name = 'DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
        Value = 44810d
      end>
    object fdqryOS_FATOS_DT_FATURAMENTO: TDateField
      FieldName = 'OS_DT_FATURAMENTO'
      Origin = 'OS_DT_FATURAMENTO'
    end
    object fdqryOS_FATMES: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MES'
      Origin = 'MES'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryOS_FATDATA_FATURAMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DATA_FATURAMENTO'
      Origin = 'DATA_FATURAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryOS_FATSEQ: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'SEQ'
      Origin = 'SEQ'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryOS_FATQTDE_PEDIDO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_PEDIDO'
      Origin = 'QTDE_PEDIDO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryOS_FATOS_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryOS_FATOS_VALOR_PRODUTOS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Produtos'
      FieldName = 'OS_VALOR_PRODUTOS'
      Origin = 'OS_VALOR_PRODUTOS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryOS_FATOS_VALOR_SERVICO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Servi'#231'os'
      FieldName = 'OS_VALOR_SERVICO'
      Origin = 'OS_VALOR_SERVICO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsOS_FAT: TDataSource
    DataSet = fdqryOS_FAT
    Left = 249
    Top = 323
  end
end
