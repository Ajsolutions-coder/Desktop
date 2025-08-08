object DMDiversos: TDMDiversos
  OldCreateOrder = False
  Height = 582
  Width = 742
  object fdtrnsDiversos: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 104
    Top = 40
  end
  object fdqryTB_EST_CIVIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDiversos
    SQL.Strings = (
      'select *'
      'from tb_estado_civil'
      'where '
      '   ('
      '      (tb_estado_civil.esc_id = :esc_id)'
      '   )')
    Left = 104
    Top = 112
    ParamData = <
      item
        Name = 'ESC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_EST_CIVILESC_ID: TIntegerField
      FieldName = 'ESC_ID'
      Origin = 'ESC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_EST_CIVILESC_DESCRICAO: TStringField
      FieldName = 'ESC_DESCRICAO'
      Origin = 'ESC_DESCRICAO'
      Size = 50
    end
  end
  object dsTB_EST_CIVIL: TDataSource
    DataSet = fdqryTB_EST_CIVIL
    Left = 104
    Top = 160
  end
  object fdqryTB_PARENTESCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDiversos
    SQL.Strings = (
      'select *'
      'from tb_parentesco'
      'where '
      '   ('
      '      (tb_parentesco.par_id = :par_id)'
      '   )')
    Left = 264
    Top = 112
    ParamData = <
      item
        Name = 'PAR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PARENTESCOPAR_ID: TIntegerField
      FieldName = 'PAR_ID'
      Origin = 'PAR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PARENTESCOPAR_DESCRICAO: TStringField
      FieldName = 'PAR_DESCRICAO'
      Origin = 'PAR_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_PARENTESCO: TDataSource
    DataSet = fdqryTB_PARENTESCO
    Left = 264
    Top = 160
  end
  object fdqryPESQUISA_EST_CIVIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDiversos
    SQL.Strings = (
      'select '
      '    tb_estado_civil.esc_descricao'
      'from tb_estado_civil'
      'order by tb_estado_civil.esc_descricao')
    Left = 104
    Top = 224
    object fdqryPESQUISA_EST_CIVILESC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'ESC_DESCRICAO'
      Origin = 'ESC_DESCRICAO'
      Size = 50
    end
  end
  object dsPESQUISA_EST_CIVIL: TDataSource
    DataSet = fdqryPESQUISA_EST_CIVIL
    Left = 104
    Top = 272
  end
  object fdqryPESQUISA_PARENTESCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDiversos
    SQL.Strings = (
      'select '
      '    tb_parentesco.par_descricao'
      'from tb_parentesco'
      'order by tb_parentesco.par_descricao')
    Left = 264
    Top = 224
    object fdqryPESQUISA_PARENTESCOPAR_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PAR_DESCRICAO'
      Origin = 'PAR_DESCRICAO'
      Size = 100
    end
  end
  object dsPESQUISA_PARENTESCO: TDataSource
    DataSet = fdqryPESQUISA_PARENTESCO
    Left = 264
    Top = 272
  end
  object fdqryTB_PROFISSAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDiversos
    SQL.Strings = (
      'select *'
      'from tb_profissao'
      'where '
      '   ('
      '      (tb_profissao.pro_id = :pro_id)'
      '   )')
    Left = 432
    Top = 112
    ParamData = <
      item
        Name = 'PRO_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PROFISSAOPRO_ID: TIntegerField
      FieldName = 'PRO_ID'
      Origin = 'PRO_ID'
      Required = True
    end
    object fdqryTB_PROFISSAOPRO_DESCRICAO: TStringField
      FieldName = 'PRO_DESCRICAO'
      Origin = 'PRO_DESCRICAO'
      Size = 50
    end
  end
  object dsTB_PROFISSAO: TDataSource
    DataSet = fdqryTB_PROFISSAO
    Left = 432
    Top = 160
  end
  object fdqryPESQUISA_PROFISSAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDiversos
    SQL.Strings = (
      'select '
      '    tb_profissao.pro_descricao'
      'from tb_profissao'
      'order by tb_profissao.pro_descricao')
    Left = 432
    Top = 224
    object fdqry3: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRO_DESCRICAO'
      Origin = 'PRO_DESCRICAO'
      Size = 100
    end
  end
  object dsPESQUISA_PROFISSAO: TDataSource
    DataSet = fdqryPESQUISA_PROFISSAO
    Left = 432
    Top = 272
  end
  object fdqryTB_TIPO_GUIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDiversos
    SQL.Strings = (
      'select *'
      'from tb_tipo_servico'
      'where '
      '   ('
      '      (tb_tipo_servico.tps_id = :tps_id)'
      '   )')
    Left = 584
    Top = 120
    ParamData = <
      item
        Name = 'TPS_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_TIPO_GUIATPS_ID: TIntegerField
      FieldName = 'TPS_ID'
      Origin = 'TPS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TIPO_GUIATPS_DESCRICAO: TStringField
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_TIPO_GUIA: TDataSource
    DataSet = fdqryTB_TIPO_GUIA
    Left = 584
    Top = 168
  end
  object fdqryPESQUISA_TIPO_GUIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsDiversos
    SQL.Strings = (
      'select '
      '    tb_tipo_servico.tps_id,'
      '    tb_tipo_servico.tps_descricao'
      'from tb_tipo_servico'
      'order by tb_tipo_servico.tps_descricao')
    Left = 584
    Top = 224
    object fdqryPESQUISA_TIPO_GUIATPS_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'TPS_DESCRICAO'
      Origin = 'TPS_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_TIPO_GUIATPS_ID: TIntegerField
      FieldName = 'TPS_ID'
      Origin = 'TPS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_TIPO_GUIA: TDataSource
    DataSet = fdqryPESQUISA_TIPO_GUIA
    Left = 584
    Top = 272
  end
end
