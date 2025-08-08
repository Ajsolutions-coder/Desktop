object DMConvenio: TDMConvenio
  OldCreateOrder = False
  Height = 366
  Width = 486
  object fdtrnsConvenio: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
  object fdqryLISTA_CONVENIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConvenio
    SQL.Strings = (
      'select '
      '    tb_convenio.con_empresa,'
      '    tb_convenio.con_id,'
      '    tb_convenio.con_descricao'
      'from tb_convenio'
      'where'
      '   (tb_convenio.con_empresa = :con_empresa)'
      'order by tb_convenio.con_descricao')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'CON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CONVENIOCON_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CON_EMPRESA'
      Origin = 'CON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONVENIOCON_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CON_ID'
      Origin = 'CON_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONVENIOCON_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CON_DESCRICAO'
      Origin = 'CON_DESCRICAO'
      Size = 100
    end
  end
  object fdqryTB_CONVENIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConvenio
    SQL.Strings = (
      'select '
      '    tb_convenio.con_empresa,'
      '    tb_convenio.con_id,'
      '    tb_convenio.con_descricao'
      'from tb_convenio'
      'where'
      '   ('
      '      (tb_convenio.con_empresa = :con_empresa)'
      '   and '
      '      (tb_convenio.con_id = :con_id)'
      '   )')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'CON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CON_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONVENIOCON_EMPRESA: TIntegerField
      FieldName = 'CON_EMPRESA'
      Origin = 'CON_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONVENIOCON_ID: TIntegerField
      FieldName = 'CON_ID'
      Origin = 'CON_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONVENIOCON_DESCRICAO: TStringField
      FieldName = 'CON_DESCRICAO'
      Origin = 'CON_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_CONVENIO: TDataSource
    DataSet = fdqryLISTA_CONVENIO
    Left = 80
    Top = 168
  end
  object dsTB_CONVENIO: TDataSource
    DataSet = fdqryTB_CONVENIO
    Left = 224
    Top = 168
  end
  object fdqryPESQUISA_CONVENIO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '   tb_convenio.con_empresa,'
      '   tb_convenio.con_id,'
      '   tb_convenio.con_descricao'
      'from tb_convenio'
      'where'
      '     (tb_convenio.con_empresa = :CON_empresa)'
      'order by tb_convenio.con_descricao')
    Left = 372
    Top = 104
    ParamData = <
      item
        Name = 'CON_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CONVENIOCON_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CON_ID'
      Origin = 'CON_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONVENIOCON_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CON_DESCRICAO'
      Origin = 'CON_DESCRICAO'
      Size = 100
    end
  end
  object dsPESQUISA_CONVENIO: TDataSource
    DataSet = fdqryPESQUISA_CONVENIO
    Left = 372
    Top = 162
  end
end
