object DMCaixa: TDMCaixa
  OldCreateOrder = False
  Height = 268
  Width = 514
  object fdtrnsctnCaixa: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
  object fdqryLISTA_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnCaixa
    SQL.Strings = (
      'select '
      '    tb_caixa.cax_empresa,'
      '    tb_caixa.cax_id,'
      '    tb_caixa.cax_descricao,'
      '    tb_caixa.cax_status,'
      '    tb_caixa.cax_tipo,'
      '    tb_caixa.cax_usuario,'
      '    tb_usuario.usu_nome,'
      '    tb_caixa.cax_sistema'
      'from tb_caixa'
      
        '   left outer join tb_usuario on (tb_caixa.cax_usuario = tb_usua' +
        'rio.usu_id)'
      'where '
      '   ('
      '      (tb_caixa.cax_empresa = :pcax_empresa)'
      '   )'
      'order by tb_caixa.cax_descricao')
    Left = 48
    Top = 104
    ParamData = <
      item
        Name = 'PCAX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CAIXACAX_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CAX_EMPRESA'
      Origin = 'CAX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_CAIXACAX_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CAX_ID'
      Origin = 'CAX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CAIXACAX_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Conta'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_CAIXACAX_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'CAX_STATUS'
      Origin = 'CAX_STATUS'
      Size = 1
    end
    object fdqryLISTA_CAIXACAX_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'CAX_TIPO'
      Origin = 'CAX_TIPO'
      Size = 1
    end
    object fdqryLISTA_CAIXACAX_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CAX_USUARIO'
      Origin = 'CAX_USUARIO'
    end
    object fdqryLISTA_CAIXAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CAIXACAX_SISTEMA: TStringField
      FieldName = 'CAX_SISTEMA'
      Origin = 'CAX_SISTEMA'
      Size = 1
    end
  end
  object dsLISTA_CAIXA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CAIXA
    Left = 48
    Top = 176
  end
  object dsTB_CAIXA: TDataSource
    DataSet = fdqryTB_CAIXA
    Left = 160
    Top = 176
  end
  object fdqryTB_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnCaixa
    SQL.Strings = (
      'select'
      '    tb_caixa.cax_empresa,'
      '    tb_caixa.cax_id,'
      '    tb_caixa.cax_descricao,'
      '    tb_caixa.cax_status,'
      '    tb_caixa.cax_tipo,'
      '    tb_caixa.cax_usuario,'
      '    tb_caixa.cax_conta_ativo,'
      '    tb_caixa.cax_sistema'
      'from tb_caixa'
      'where '
      '   ('
      '      (tb_caixa.cax_empresa = :pcax_empresa)'
      '    and'
      '      (tb_caixa.cax_id = :pcax_id)'
      '   )')
    Left = 160
    Top = 104
    ParamData = <
      item
        Name = 'PCAX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCAX_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CAIXACAX_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CAX_EMPRESA'
      Origin = 'CAX_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CAIXACAX_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Caixa'
      FieldName = 'CAX_ID'
      Origin = 'CAX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CAIXACAX_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
    end
    object fdqryTB_CAIXACAX_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CAX_STATUS'
      Origin = 'CAX_STATUS'
      Size = 1
    end
    object fdqryTB_CAIXACAX_TIPO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Tipo'
      FieldName = 'CAX_TIPO'
      Origin = 'CAX_TIPO'
      Size = 1
    end
    object fdqryTB_CAIXACAX_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CAX_USUARIO'
      Origin = 'CAX_USUARIO'
    end
    object fdqryTB_CAIXACAX_CONTA_ATIVO: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'CAX_CONTA_ATIVO'
      Origin = 'CAX_CONTA_ATIVO'
    end
    object fdqryTB_CAIXACAX_SISTEMA: TStringField
      FieldName = 'CAX_SISTEMA'
      Origin = 'CAX_SISTEMA'
      Size = 1
    end
  end
  object fdqryPESQUISA_CAIXA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnCaixa
    SQL.Strings = (
      'select '
      '    tb_caixa.cax_empresa,'
      '    tb_caixa.cax_id,'
      '    tb_caixa.cax_descricao,'
      '    tb_caixa.cax_status,'
      '    tb_caixa.cax_tipo'
      'from tb_caixa'
      'where '
      '   ('
      '      (tb_caixa.cax_empresa = :cax_empresa)'
      '    and '
      '      (tb_caixa.cax_status <> '#39'I'#39')'
      '    and '
      '      (tb_caixa.cax_tipo <> '#39'P'#39')'
      '   )'
      'order by tb_caixa.cax_descricao')
    Left = 272
    Top = 104
    ParamData = <
      item
        Name = 'CAX_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_CAIXACAX_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CAX_ID'
      Origin = 'CAX_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CAIXACAX_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_CAIXACAX_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CAX_TIPO'
      Origin = 'CAX_TIPO'
      Visible = False
      Size = 1
    end
  end
end
