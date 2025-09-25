object DMGondola: TDMGondola
  Height = 470
  Width = 1118
  object fdtrnsGondola: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryLISTA_GONDOLA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGondola
    SQL.Strings = (
      'select '
      '    tb_gondola.gdl_empresa,'
      '    tb_gondola.gdl_id,'
      '    tb_gondola.gdl_produto,'
      '    tb_gondola.gdl_descricao,'
      '    tb_gondola.gdl_quantidade,'
      '    tb_gondola.gdl_selecionado,'
      '    tb_gondola.gdl_usuario,'
      '    tb_gondola.gdl_valor,'
      '    tb_gondola.gdl_un,'
      '    tb_gondola.gdl_codigo_barras,'
      '    tb_produto.prd_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_gondola'
      
        '   left outer join tb_produto on (tb_gondola.gdl_empresa = tb_pr' +
        'oduto.prd_empresa) and (tb_gondola.gdl_produto = tb_produto.prd_' +
        'id)'
      
        '   left outer join tb_usuario on (tb_gondola.gdl_usuario = tb_us' +
        'uario.usu_id)'
      'where '
      '   ('
      '      (tb_gondola.gdl_empresa = :gdl_empresa)'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 56
    Top = 102
    ParamData = <
      item
        Name = 'GDL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_GONDOLAGDL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'GDL_EMPRESA'
      Origin = 'GDL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GONDOLAGDL_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GDL_PRODUTO'
      Origin = 'GDL_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GONDOLAGDL_QUANTIDADE: TIntegerField
      DisplayLabel = 'Quantidade'
      FieldName = 'GDL_QUANTIDADE'
      Origin = 'GDL_QUANTIDADE'
    end
    object fdqryLISTA_GONDOLAGDL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'GDL_SELECIONADO'
      Origin = 'GDL_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_GONDOLAGDL_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'GDL_USUARIO'
      Origin = 'GDL_USUARIO'
    end
    object fdqryLISTA_GONDOLAPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_GONDOLAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_GONDOLAGDL_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Gondola'
      FieldName = 'GDL_DESCRICAO'
      Origin = 'GDL_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_GONDOLAGDL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GDL_ID'
      Origin = 'GDL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GONDOLAGDL_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'GDL_VALOR'
      Origin = 'GDL_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_GONDOLAGDL_UN: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'GDL_UN'
      Origin = 'GDL_UN'
      Size = 4
    end
    object fdqryLISTA_GONDOLAGDL_CODIGO_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'GDL_CODIGO_BARRAS'
      Origin = 'GDL_CODIGO_BARRAS'
    end
  end
  object fdqryTB_GONDOLA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsGondola
    SQL.Strings = (
      'select *'
      'from tb_gondola'
      'where '
      '   ('
      '      (tb_gondola.gdl_empresa = :gdl_empresa)'
      '   and'
      '      (tb_gondola.gdl_id = :gdl_id)'
      '   )')
    Left = 193
    Top = 102
    ParamData = <
      item
        Name = 'GDL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'GDL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_GONDOLAGDL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'GDL_EMPRESA'
      Origin = 'GDL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GONDOLAGDL_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GDL_PRODUTO'
      Origin = 'GDL_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GONDOLAGDL_QUANTIDADE: TIntegerField
      DisplayLabel = 'Quantidade'
      FieldName = 'GDL_QUANTIDADE'
      Origin = 'GDL_QUANTIDADE'
    end
    object fdqryTB_GONDOLAGDL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'GDL_SELECIONADO'
      Origin = 'GDL_SELECIONADO'
      Size = 1
    end
    object fdqryTB_GONDOLAGDL_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'GDL_USUARIO'
      Origin = 'GDL_USUARIO'
    end
    object fdqryTB_GONDOLAGDL_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'GDL_DESCRICAO'
      Origin = 'GDL_DESCRICAO'
      Size = 100
    end
    object fdqryTB_GONDOLAGDL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'GDL_ID'
      Origin = 'GDL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_GONDOLAGDL_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'GDL_VALOR'
      Origin = 'GDL_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_GONDOLAGDL_UN: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'GDL_UN'
      Origin = 'GDL_UN'
      Size = 4
    end
    object fdqryTB_GONDOLAGDL_CODIGO_BARRAS: TStringField
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'GDL_CODIGO_BARRAS'
      Origin = 'GDL_CODIGO_BARRAS'
    end
    object fdqryTB_GONDOLAGDL_DT_VALIDADE: TDateField
      FieldName = 'GDL_DT_VALIDADE'
      Origin = 'GDL_DT_VALIDADE'
    end
    object fdqryTB_GONDOLAGDL_TAMANHO: TIntegerField
      Alignment = taCenter
      FieldName = 'GDL_TAMANHO'
      Origin = 'GDL_TAMANHO'
    end
    object fdqryTB_GONDOLAGDL_ALGODAO: TIntegerField
      Alignment = taCenter
      FieldName = 'GDL_ALGODAO'
      Origin = 'GDL_ALGODAO'
    end
    object fdqryTB_GONDOLAGDL_POLIESTER: TIntegerField
      Alignment = taCenter
      FieldName = 'GDL_POLIESTER'
      Origin = 'GDL_POLIESTER'
    end
    object fdqryTB_GONDOLAGDL_ELASTANO: TIntegerField
      Alignment = taCenter
      FieldName = 'GDL_ELASTANO'
      Origin = 'GDL_ELASTANO'
    end
  end
  object dsLISTA_GONDOLA: TDataSource
    DataSet = fdqryLISTA_GONDOLA
    Left = 56
    Top = 156
  end
  object dsTB_GONDOLA: TDataSource
    DataSet = fdqryTB_GONDOLA
    Left = 193
    Top = 156
  end
  object ACBrETQ: TACBrETQ
    Porta = 'LPT1'
    Ativo = False
    Device.HandShake = hsRTS_CTS
    Device.HardFlow = True
    Left = 56
    Top = 274
  end
end
