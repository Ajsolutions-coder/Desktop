object DMRegistroUtilizado: TDMRegistroUtilizado
  OldCreateOrder = False
  Height = 392
  Width = 501
  object fdtrnsRegistroUtilizado: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 40
  end
  object fdqryLISTA_REGISTRO_UTILIZADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRegistroUtilizado
    SQL.Strings = (
      'select '
      '    tb_registro_utilizado.reg_empresa,'
      '    tb_registro_utilizado.reg_tabela,'
      '    tb_registro_utilizado.reg_id_registro,'
      '    tb_registro_utilizado.reg_usuario,'
      '    tb_registro_utilizado.reg_acao,'
      '    tb_registro_utilizado.reg_dt_lancamento,'
      '    tb_usuario.usu_nome'
      'from tb_registro_utilizado'
      
        '   left outer join tb_usuario on (tb_registro_utilizado.reg_usua' +
        'rio = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_registro_utilizado.reg_empresa = :reg_empresa)'
      '   )'
      'order by tb_registro_utilizado.reg_dt_lancamento desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'REG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_REGISTRO_UTILIZADOREG_EMPRESA: TIntegerField
      FieldName = 'REG_EMPRESA'
      Origin = 'REG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REGISTRO_UTILIZADOREG_TABELA: TStringField
      DisplayLabel = 'Tabela'
      FieldName = 'REG_TABELA'
      Origin = 'REG_TABELA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 50
    end
    object fdqryLISTA_REGISTRO_UTILIZADOREG_ID_REGISTRO: TStringField
      DisplayLabel = 'C'#243'digo Registro'
      FieldName = 'REG_ID_REGISTRO'
      Origin = 'REG_ID_REGISTRO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REGISTRO_UTILIZADOREG_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'REG_USUARIO'
      Origin = 'REG_USUARIO'
    end
    object fdqryLISTA_REGISTRO_UTILIZADOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_REGISTRO_UTILIZADOREG_ACAO: TStringField
      DisplayLabel = 'Ac'#227'o'
      FieldName = 'REG_ACAO'
      Origin = 'REG_ACAO'
      Size = 1
    end
    object fdqryLISTA_REGISTRO_UTILIZADOREG_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'REG_DT_LANCAMENTO'
      Origin = 'REG_DT_LANCAMENTO'
    end
  end
  object dsLISTA_REGISTRO_UTILIZADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REGISTRO_UTILIZADO
    Left = 80
    Top = 152
  end
end
