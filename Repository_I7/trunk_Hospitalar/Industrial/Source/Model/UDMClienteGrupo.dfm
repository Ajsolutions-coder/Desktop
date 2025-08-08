object DMClienteGrupo: TDMClienteGrupo
  OldCreateOrder = False
  Height = 501
  Width = 844
  object fdtrnsClienteGrupo: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 40
  end
  object fdqryLISTA_CLIENTE_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteGrupo
    SQL.Strings = (
      'select '
      '    tb_cliente_grupo.clig_empresa,'
      '    tb_cliente_grupo.clig_id,'
      '    tb_cliente_grupo.clig_descricao,    '
      '    (select'
      
        '        sum(coalesce(tb_cliente_grupo_limite.clgl_limite_credito' +
        ', 0)) as limite_credito'
      '    from tb_cliente_grupo_limite'
      '    where'
      
        '        (tb_cliente_grupo_limite.clgl_grupo = tb_cliente_grupo.c' +
        'lig_id)'
      '    ) as limite_credito,'
      ''
      '    (select'
      
        '        sum((select coalesce(valor_disponivel, 0) from sp_limite' +
        '_disponivel_grupo_emp(tb_cliente_grupo_limite.clgl_empresa, tb_c' +
        'liente_grupo_limite.clgl_grupo, current_date)))as limite_disponi' +
        'vel'
      '    from tb_cliente_grupo_limite'
      '    where'
      
        '      (tb_cliente_grupo_limite.clgl_grupo = tb_cliente_grupo.cli' +
        'g_id)'
      '    )as limite_disponivel'
      'from tb_cliente_grupo'
      'order by tb_cliente_grupo.clig_id desc')
    Left = 88
    Top = 128
    object fdqryLISTA_CLIENTE_GRUPOCLIG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLIG_ID'
      Origin = 'CLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_GRUPOCLIG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_CLIENTE_GRUPOCLIG_EMPRESA: TIntegerField
      FieldName = 'CLIG_EMPRESA'
      Origin = 'CLIG_EMPRESA'
      Required = True
    end
    object fdqryLISTA_CLIENTE_GRUPOLIMITE_CREDITO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'LIMITE_CREDITO'
      Origin = 'LIMITE_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_GRUPOLIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_CLIENTE_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteGrupo
    SQL.Strings = (
      'select '
      '    tb_cliente_grupo.clig_empresa,'
      '    tb_cliente_grupo.clig_id,'
      '    tb_cliente_grupo.clig_descricao,'
      '    tb_cliente_grupo.clig_tabela_preco,'
      '    tb_cliente_grupo.clig_limite_credito,'
      
        '    (select coalesce(valor_disponivel, 0) from sp_limite_disponi' +
        'vel_grupo(tb_cliente_grupo.clig_id, current_date))as limite_disp' +
        'onivel,'
      
        '    (coalesce(tb_cliente_grupo.clig_limite_credito, 0)) - (selec' +
        't coalesce(valor_disponivel, 0) from sp_limite_disponivel_grupo(' +
        'tb_cliente_grupo.clig_id, current_date))as limite_utilizado'
      'from tb_cliente_grupo'
      'where '
      '   ('
      '      (tb_cliente_grupo.clig_id = :clig_id)'
      '   )')
    Left = 291
    Top = 128
    ParamData = <
      item
        Name = 'CLIG_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CLIENTE_GRUPOCLIG_EMPRESA: TIntegerField
      FieldName = 'CLIG_EMPRESA'
      Origin = 'CLIG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_GRUPOCLIG_ID: TIntegerField
      FieldName = 'CLIG_ID'
      Origin = 'CLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_GRUPOCLIG_DESCRICAO: TStringField
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      Size = 100
    end
    object fdqryTB_CLIENTE_GRUPOCLIG_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLIG_LIMITE_CREDITO'
      Origin = 'CLIG_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTE_GRUPOCLIG_TABELA_PRECO: TIntegerField
      DisplayLabel = 'Tabela de Pre'#231'o'
      FieldName = 'CLIG_TABELA_PRECO'
      Origin = 'CLIG_TABELA_PRECO'
    end
    object fdqryTB_CLIENTE_GRUPOLIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Dispon'#237'vel'
      DisplayWidth = 19
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTE_GRUPOLIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_CLIENTE_GRUPO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE_GRUPO
    Left = 88
    Top = 176
  end
  object dsTB_CLIENTE_GRUPO: TDataSource
    DataSet = fdqryTB_CLIENTE_GRUPO
    Left = 291
    Top = 176
  end
  object fdqryPESQUISA_GRUPO_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteGrupo
    SQL.Strings = (
      'select '
      '    tb_cliente_grupo.clig_empresa,'
      '    tb_cliente_grupo.clig_id,'
      '    tb_cliente_grupo.clig_descricao,'
      '    tb_cliente_grupo.clig_limite_credito'
      'from tb_cliente_grupo'
      'order by tb_cliente_grupo.clig_id desc')
    Left = 467
    Top = 128
    object fdqryPESQUISA_GRUPO_CLIENTECLIG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      DisplayWidth = 20
      FieldName = 'CLIG_ID'
      Origin = 'CLIG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_GRUPO_CLIENTECLIG_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 80
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_GRUPO_CLIENTECLIG_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLIG_LIMITE_CREDITO'
      Origin = 'CLIG_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_CLIENTE_GRUPO_LIMITE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteGrupo
    SQL.Strings = (
      'select '
      '    tb_cliente_grupo_limite.clgl_grupo,'
      '    tb_cliente_grupo_limite.clgl_empresa,'
      '    tb_cliente_grupo_limite.clgl_limite_credito,'
      
        '    (select coalesce(valor_disponivel, 0) from sp_limite_disponi' +
        'vel_grupo_emp(tb_cliente_grupo_limite.clgl_empresa, tb_cliente_g' +
        'rupo_limite.clgl_grupo, current_date))as limite_disponivel,'
      
        '    (coalesce(tb_cliente_grupo_limite.clgl_limite_credito, 0)) -' +
        ' (select coalesce(valor_disponivel, 0) from sp_limite_disponivel' +
        '_grupo_emp(tb_cliente_grupo_limite.clgl_empresa, tb_cliente_grup' +
        'o_limite.clgl_grupo, current_date))as limite_utilizado'
      'from tb_cliente_grupo_limite'
      'where '
      '   ('
      '      (tb_cliente_grupo_limite.clgl_grupo = :clgl_grupo)'
      '     and'
      '      (tb_cliente_grupo_limite.clgl_empresa = :clgl_empresa)'
      '   )')
    Left = 290
    Top = 231
    ParamData = <
      item
        Name = 'CLGL_GRUPO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CLGL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CLIENTE_GRUPO_LIMITECLGL_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'CLGL_GRUPO'
      Origin = 'CLGL_GRUPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_GRUPO_LIMITECLGL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLGL_EMPRESA'
      Origin = 'CLGL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CLIENTE_GRUPO_LIMITECLGL_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLGL_LIMITE_CREDITO'
      Origin = 'CLGL_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTE_GRUPO_LIMITELIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite D'#237'sponivel'
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CLIENTE_GRUPO_LIMITELIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Utilizado'
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_CLIENTE_GRUPO_LIMITE: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CLIENTE_GRUPO_LIMITE
    Left = 290
    Top = 277
  end
  object fdqryLISTA_CLIENTE_GRUPO_LIMITE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsClienteGrupo
    SQL.Strings = (
      'select '
      '    tb_cliente_grupo_limite.clgl_grupo,'
      '    tb_cliente_grupo_limite.clgl_empresa,'
      '    tb_cliente_grupo_limite.clgl_limite_credito,'
      '    tb_empresa.emp_fantasia,'
      
        '   (select coalesce(valor_disponivel, 0) from sp_limite_disponiv' +
        'el_grupo_emp(tb_cliente_grupo_limite.clgl_empresa, tb_cliente_gr' +
        'upo_limite.clgl_grupo, current_date))as limite_disponivel,'
      
        '   (coalesce(tb_cliente_grupo_limite.clgl_limite_credito, 0)) - ' +
        '(select coalesce(valor_disponivel, 0) from sp_limite_disponivel_' +
        'grupo_emp(tb_cliente_grupo_limite.clgl_empresa, tb_cliente_grupo' +
        '_limite.clgl_grupo, current_date))as limite_utilizado'
      'from tb_cliente_grupo_limite'
      
        '   left outer join tb_empresa on (tb_cliente_grupo_limite.clgl_e' +
        'mpresa = tb_empresa.emp_id)'
      'where '
      '   ('
      '      (tb_cliente_grupo_limite.clgl_grupo = :clgl_grupo)'
      '   )')
    Left = 88
    Top = 231
    ParamData = <
      item
        Name = 'CLGL_GRUPO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTE_GRUPO_LIMITECLGL_GRUPO: TIntegerField
      DisplayLabel = 'Grupo'
      FieldName = 'CLGL_GRUPO'
      Origin = 'CLGL_GRUPO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_GRUPO_LIMITECLGL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLGL_EMPRESA'
      Origin = 'CLGL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTE_GRUPO_LIMITECLGL_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite Cr'#233'dito'
      FieldName = 'CLGL_LIMITE_CREDITO'
      Origin = 'CLGL_LIMITE_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_GRUPO_LIMITEEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CLIENTE_GRUPO_LIMITELIMITE_DISPONIVEL: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Limite Dispon'#237'vel'
      FieldName = 'LIMITE_DISPONIVEL'
      Origin = 'LIMITE_DISPONIVEL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CLIENTE_GRUPO_LIMITELIMITE_UTILIZADO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'LIMITE_UTILIZADO'
      Origin = 'LIMITE_UTILIZADO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_CLIENTE_GRUPO_LIMITE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTE_GRUPO_LIMITE
    Left = 92
    Top = 277
  end
end
