object DMFormulario: TDMFormulario
  OldCreateOrder = False
  Height = 260
  Width = 463
  object fdtrnsFormulario: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryTB_FORMULARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFormulario
    SQL.Strings = (
      'select '
      '    tb_formulario.form_id,'
      '    tb_formulario.form_acao,'
      '    tb_formulario.form_descricao,'
      '    tb_formulario.form_habilitar,'
      '    tb_formulario.form_escolher'
      'from tb_formulario'
      '  order by tb_formulario.form_descricao;')
    Left = 80
    Top = 104
    object fdqryTB_FORMULARIOFORM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FORM_ID'
      Origin = 'FORM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FORMULARIOFORM_ACAO: TStringField
      DisplayLabel = 'A'#231#227'o'
      FieldName = 'FORM_ACAO'
      Origin = 'FORM_ACAO'
      Size = 50
    end
    object fdqryTB_FORMULARIOFORM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FORM_DESCRICAO'
      Origin = 'FORM_DESCRICAO'
      Size = 100
    end
    object fdqryTB_FORMULARIOFORM_HABILITAR: TStringField
      DisplayLabel = 'Habilitar'
      FieldName = 'FORM_HABILITAR'
      Origin = 'FORM_HABILITAR'
      Size = 1
    end
  end
  object dsTB_FORMULARIO: TDataSource
    DataSet = fdqryTB_FORMULARIO
    Left = 80
    Top = 168
  end
  object fdqryPESQUISAR_FORMULARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFormulario
    SQL.Strings = (
      'select '
      '    tb_formulario.form_id,    '
      '    tb_formulario.form_descricao,'
      '    tb_formulario.form_acao   '
      'from tb_formulario'
      '  order by tb_formulario.form_descricao')
    Left = 248
    Top = 104
    object fdqryPESQUISAR_FORMULARIOFORM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FORM_ID'
      Origin = 'FORM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISAR_FORMULARIOFORM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      DisplayWidth = 50
      FieldName = 'FORM_DESCRICAO'
      Origin = 'FORM_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISAR_FORMULARIOFORM_ACAO: TStringField
      DisplayLabel = 'A'#231#227'o'
      FieldName = 'FORM_ACAO'
      Origin = 'FORM_ACAO'
      Size = 50
    end
  end
end
