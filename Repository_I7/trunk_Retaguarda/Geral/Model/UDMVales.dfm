object DMVales: TDMVales
  OldCreateOrder = False
  Height = 411
  Width = 658
  object fdtrnsVales: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 24
  end
  object fdqryLISTA_VALES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVales
    SQL.Strings = (
      'select '
      '    tb_vales.val_empresa,'
      '    tb_vales.val_status,'
      '    tb_vales.val_id,'
      '    tb_vales.val_dt_emissao,'
      '    tb_vales.val_valor,'
      '    tb_vales.val_colaborador,'
      '    tb_colaborador.col_nome,'
      '    tb_usuario.usu_nome'
      'from tb_vales'
      
        '   left outer join tb_colaborador on (tb_vales.val_empresa = tb_' +
        'colaborador.col_empresa) and (tb_vales.val_colaborador = tb_cola' +
        'borador.col_id)'
      
        '   left outer join tb_usuario on (tb_vales.val_usuario = tb_usua' +
        'rio.usu_id)'
      'where '
      '   ('
      '      (tb_vales.val_empresa = :pval_empresa)'
      '   )'
      'order by tb_vales.val_id desc')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'PVAL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_VALESVAL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'VAL_EMPRESA'
      Origin = 'VAL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VALESVAL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'VAL_STATUS'
      Origin = 'VAL_STATUS'
      Size = 1
    end
    object fdqryLISTA_VALESVAL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'VAL_ID'
      Origin = 'VAL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_VALESVAL_DT_EMISSAO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'VAL_DT_EMISSAO'
      Origin = 'VAL_DT_EMISSAO'
    end
    object fdqryLISTA_VALESVAL_VALOR: TBCDField
      DisplayLabel = 'Valor do Vale'
      FieldName = 'VAL_VALOR'
      Origin = 'VAL_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_VALESVAL_COLABORADOR: TIntegerField
      DisplayLabel = 'C'#243'd. Colaborador'
      FieldName = 'VAL_COLABORADOR'
      Origin = 'VAL_COLABORADOR'
    end
    object fdqryLISTA_VALESCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_VALESUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryTB_VALES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsVales
    SQL.Strings = (
      'select '
      '    tb_vales.val_empresa,    '
      '    tb_vales.val_id,    '
      '    tb_vales.val_dt_emissao,'
      '    tb_vales.val_valor,'
      '    tb_vales.val_colaborador,'
      '    tb_vales.val_observacao,'
      '    tb_vales.val_status,'
      '    tb_vales.val_usuario'
      'from tb_vales'
      'where '
      '   ('
      '      (tb_vales.val_empresa = :pval_empresa)'
      '    and'
      '      (tb_vales.val_id = :pval_id)'
      '   )')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'PVAL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PVAL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_VALESVAL_EMPRESA: TIntegerField
      FieldName = 'VAL_EMPRESA'
      Origin = 'VAL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VALESVAL_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'VAL_ID'
      Origin = 'VAL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_VALESVAL_DT_EMISSAO: TDateField
      Alignment = taCenter
      FieldName = 'VAL_DT_EMISSAO'
      Origin = 'VAL_DT_EMISSAO'
    end
    object fdqryTB_VALESVAL_VALOR: TBCDField
      FieldName = 'VAL_VALOR'
      Origin = 'VAL_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_VALESVAL_COLABORADOR: TIntegerField
      Alignment = taCenter
      FieldName = 'VAL_COLABORADOR'
      Origin = 'VAL_COLABORADOR'
    end
    object fdqryTB_VALESVAL_OBSERVACAO: TBlobField
      FieldName = 'VAL_OBSERVACAO'
      Origin = 'VAL_OBSERVACAO'
    end
    object fdqryTB_VALESVAL_STATUS: TStringField
      FieldName = 'VAL_STATUS'
      Origin = 'VAL_STATUS'
      Size = 1
    end
    object fdqryTB_VALESVAL_USUARIO: TIntegerField
      FieldName = 'VAL_USUARIO'
      Origin = 'VAL_USUARIO'
    end
  end
  object dsLISTA_VALES: TDataSource
    DataSet = fdqryLISTA_VALES
    Left = 80
    Top = 168
  end
  object dsTB_VALES: TDataSource
    DataSet = fdqryTB_VALES
    Left = 224
    Top = 168
  end
end
