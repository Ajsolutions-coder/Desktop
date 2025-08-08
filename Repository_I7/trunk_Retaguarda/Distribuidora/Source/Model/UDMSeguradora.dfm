object DMSeguradora: TDMSeguradora
  OldCreateOrder = False
  Height = 324
  Width = 618
  object fdtrnsSeguradora: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryTB_SEGURADORA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeguradora
    SQL.Strings = (
      'select '
      '    tb_seguradora.seg_empresa,'
      '    tb_seguradora.seg_id,'
      '    tb_seguradora.seg_status,'
      '    tb_seguradora.seg_nome,'
      '    tb_seguradora.seg_cnpj,'
      '    tb_seguradora.seg_apolice,'
      '    tb_seguradora.seg_averbacao,'
      '    tb_seguradora.seg_principal'
      'from tb_seguradora'
      'where '
      '   ('
      '      (tb_seguradora.seg_empresa = :seg_empresa)'
      '    and'
      '      (tb_seguradora.seg_id = :seg_id)'
      '   )')
    Left = 248
    Top = 120
    ParamData = <
      item
        Name = 'SEG_EMPRESA'
        ParamType = ptInput
      end
      item
        Name = 'SEG_ID'
        ParamType = ptInput
      end>
    object fdqryTB_SEGURADORASEG_EMPRESA: TIntegerField
      FieldName = 'SEG_EMPRESA'
      Origin = 'SEG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SEGURADORASEG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SEG_ID'
      Origin = 'SEG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SEGURADORASEG_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'SEG_NOME'
      Origin = 'SEG_NOME'
      Size = 100
    end
    object fdqryTB_SEGURADORASEG_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'SEG_CNPJ'
      Origin = 'SEG_CNPJ'
      Size = 14
    end
    object fdqryTB_SEGURADORASEG_APOLICE: TStringField
      DisplayLabel = 'Ap'#243'lice'
      FieldName = 'SEG_APOLICE'
      Origin = 'SEG_APOLICE'
    end
    object fdqryTB_SEGURADORASEG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SEG_STATUS'
      Origin = 'SEG_STATUS'
      Size = 1
    end
    object fdqryTB_SEGURADORASEG_AVERBACAO: TStringField
      DisplayLabel = 'Averba'#231#227'o'
      FieldName = 'SEG_AVERBACAO'
      Origin = 'SEG_AVERBACAO'
      Size = 10
    end
    object fdqryTB_SEGURADORASEG_PRINCIPAL: TStringField
      DisplayLabel = 'Principal'
      FieldName = 'SEG_PRINCIPAL'
      Origin = 'SEG_PRINCIPAL'
      Size = 1
    end
  end
  object dsTB_SEGURADORA: TDataSource
    DataSet = fdqryTB_SEGURADORA
    Left = 248
    Top = 168
  end
  object fdqryPESQUISA_SEGURADORA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeguradora
    SQL.Strings = (
      'select '
      '    tb_seguradora.seg_id,'
      '    tb_seguradora.seg_status,'
      '    tb_seguradora.seg_nome,'
      '    tb_seguradora.seg_cnpj,'
      '    tb_seguradora.seg_apolice'
      'from tb_seguradora'
      'where '
      '   ('
      '      (tb_seguradora.seg_empresa = :seg_empresa)'
      '   )'
      'order by tb_seguradora.seg_nome')
    Left = 400
    Top = 120
    ParamData = <
      item
        Name = 'SEG_EMPRESA'
        ParamType = ptInput
      end>
    object fdqryPESQUISA_SEGURADORASEG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SEG_ID'
      Origin = 'SEG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SEGURADORASEG_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'SEG_NOME'
      Origin = 'SEG_NOME'
      Size = 100
    end
    object fdqryPESQUISA_SEGURADORASEG_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'SEG_CNPJ'
      Origin = 'SEG_CNPJ'
      Size = 14
    end
    object fdqryPESQUISA_SEGURADORASEG_APOLICE: TStringField
      DisplayLabel = 'Ap'#243'lice'
      FieldName = 'SEG_APOLICE'
      Origin = 'SEG_APOLICE'
    end
    object fdqryPESQUISA_SEGURADORASEG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SEG_STATUS'
      Origin = 'SEG_STATUS'
      Visible = False
      Size = 1
    end
  end
  object dsPESQUISA_SEGURADORA: TDataSource
    DataSet = fdqryPESQUISA_SEGURADORA
    Left = 400
    Top = 168
  end
  object fdqryLISTA_SEGURADORA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSeguradora
    SQL.Strings = (
      'select '
      '    tb_seguradora.seg_id,'
      '    tb_seguradora.seg_status,'
      '    tb_seguradora.seg_nome,'
      '    tb_seguradora.seg_cnpj,'
      '    tb_seguradora.seg_apolice,'
      '    tb_seguradora.seg_averbacao,'
      '    tb_seguradora.seg_principal'
      'from tb_seguradora'
      'where '
      '   ('
      '      (tb_seguradora.seg_empresa = :seg_empresa)'
      '   )'
      'order by tb_seguradora.seg_nome')
    Left = 80
    Top = 122
    ParamData = <
      item
        Name = 'SEG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_SEGURADORASEG_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SEG_ID'
      Origin = 'SEG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SEGURADORASEG_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'SEG_NOME'
      Origin = 'SEG_NOME'
      Size = 100
    end
    object fdqryLISTA_SEGURADORASEG_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'SEG_CNPJ'
      Origin = 'SEG_CNPJ'
      Size = 14
    end
    object fdqryLISTA_SEGURADORASEG_APOLICE: TStringField
      DisplayLabel = 'Ap'#243'lice'
      FieldName = 'SEG_APOLICE'
      Origin = 'SEG_APOLICE'
    end
    object fdqryLISTA_SEGURADORASEG_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SEG_STATUS'
      Origin = 'SEG_STATUS'
      Size = 1
    end
    object fdqryLISTA_SEGURADORASEG_PRINCIPAL: TStringField
      DisplayLabel = 'Principal'
      FieldName = 'SEG_PRINCIPAL'
      Origin = 'SEG_PRINCIPAL'
      Size = 1
    end
    object fdqryLISTA_SEGURADORASEG_AVERBACAO: TStringField
      DisplayLabel = 'Averba'#231#227'o'
      FieldName = 'SEG_AVERBACAO'
      Origin = 'SEG_AVERBACAO'
      Size = 10
    end
  end
  object dsLISTA_SEGURADORA: TDataSource
    DataSet = fdqryLISTA_SEGURADORA
    Left = 80
    Top = 170
  end
end
