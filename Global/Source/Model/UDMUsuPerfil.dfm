object DMUsuarioPerfil: TDMUsuarioPerfil
  OldCreateOrder = False
  Height = 284
  Width = 701
  object fdtrnsUsuPerfil: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 80
    Top = 32
  end
  object fdqryLISTA_USU_PERFIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuPerfil
    SQL.Strings = (
      'select '
      '    tb_usu_perfil.upl_id,'
      '    tb_usu_perfil.upl_descricao,'
      
        '   tb_usu_perfil.upl_id || '#39' - '#39' || tb_usu_perfil.upl_descricao ' +
        'as Perfil,'
      '    tb_formulario.form_descricao,'
      '    tb_usu_perfil_form.uplf_formulario,'
      '    tb_usu_perfil_form.uplf_incluir,'
      '    tb_usu_perfil_form.uplf_alterar,'
      '    tb_usu_perfil_form.uplf_excluir,'
      '    tb_usu_perfil_form.uplf_cancelar'
      'from tb_usu_perfil'
      
        '   left outer join tb_usu_perfil_form on (tb_usu_perfil.upl_id =' +
        ' tb_usu_perfil_form.uplf_usu_perfil)'
      
        '   left outer join tb_formulario on (tb_usu_perfil_form.uplf_for' +
        'mulario = tb_formulario.form_id)'
      'order by tb_usu_perfil.upl_id')
    Left = 80
    Top = 130
    object fdqryLISTA_USU_PERFILUPL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'UPL_ID'
      Origin = 'UPL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_USU_PERFILUPL_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Perfil'
      FieldName = 'UPL_DESCRICAO'
      Origin = 'UPL_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_USU_PERFILPERFIL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Perfil'
      FieldName = 'PERFIL'
      Origin = 'PERFIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 114
    end
    object fdqryLISTA_USU_PERFILUPLF_FORMULARIO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Form.'
      FieldName = 'UPLF_FORMULARIO'
      Origin = 'UPLF_FORMULARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_USU_PERFILFORM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Form.'
      FieldName = 'FORM_DESCRICAO'
      Origin = 'FORM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_USU_PERFILUPLF_INCLUIR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Incluir'
      FieldName = 'UPLF_INCLUIR'
      Origin = 'UPLF_INCLUIR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_USU_PERFILUPLF_ALTERAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Alterar'
      FieldName = 'UPLF_ALTERAR'
      Origin = 'UPLF_ALTERAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_USU_PERFILUPLF_EXCLUIR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Excluir'
      FieldName = 'UPLF_EXCLUIR'
      Origin = 'UPLF_EXCLUIR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_USU_PERFILUPLF_CANCELAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cancelar'
      FieldName = 'UPLF_CANCELAR'
      Origin = 'UPLF_CANCELAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_USU_PERFIL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_USU_PERFIL
    Left = 80
    Top = 186
  end
  object dsTB_USU_PERFIL: TDataSource
    DataSet = fdqryTB_USU_PERFIL
    Left = 232
    Top = 186
  end
  object fdqryTB_USU_PERFIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuPerfil
    SQL.Strings = (
      'select '
      '    tb_usu_perfil.upl_id,'
      '    tb_usu_perfil.upl_descricao'
      'from tb_usu_perfil'
      'where '
      '   ('
      '    (tb_usu_perfil.upl_id = :upl_id)'
      '   )')
    Left = 232
    Top = 130
    ParamData = <
      item
        Name = 'UPL_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_USU_PERFILUPL_ID: TIntegerField
      FieldName = 'UPL_ID'
      Origin = 'UPL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_USU_PERFILUPL_DESCRICAO: TStringField
      FieldName = 'UPL_DESCRICAO'
      Origin = 'UPL_DESCRICAO'
      Size = 100
    end
  end
  object dsTB_USU_PERFIL_FORM: TDataSource
    DataSet = fdqryTB_USU_PERFIL_FORM
    Left = 384
    Top = 183
  end
  object fdqryTB_USU_PERFIL_FORM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuPerfil
    SQL.Strings = (
      'select '
      '    tb_usu_perfil_form.uplf_usu_perfil,'
      '    tb_usu_perfil_form.uplf_formulario,'
      '    tb_usu_perfil_form.uplf_incluir,'
      '    tb_usu_perfil_form.uplf_alterar,'
      '    tb_usu_perfil_form.uplf_excluir,'
      '    tb_usu_perfil_form.uplf_cancelar,'
      '    tb_formulario.form_descricao'
      'from tb_usu_perfil_form'
      
        '   left outer join tb_formulario on (tb_usu_perfil_form.uplf_for' +
        'mulario = tb_formulario.form_id)'
      'where '
      '   ('
      '      (tb_usu_perfil_form.uplf_usu_perfil = :uplf_usu_perfil)'
      '   )'
      'order by tb_formulario.form_descricao')
    Left = 384
    Top = 127
    ParamData = <
      item
        Name = 'UPLF_USU_PERFIL'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_USU_PERFIL_FORMUPLF_USU_PERFIL: TIntegerField
      FieldName = 'UPLF_USU_PERFIL'
      Origin = 'UPLF_USU_PERFIL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_USU_PERFIL_FORMUPLF_FORMULARIO: TIntegerField
      DisplayLabel = 'C'#243'digo Form.'
      FieldName = 'UPLF_FORMULARIO'
      Origin = 'UPLF_FORMULARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_USU_PERFIL_FORMFORM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Form.'
      FieldName = 'FORM_DESCRICAO'
      Origin = 'FORM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_USU_PERFIL_FORMUPLF_INCLUIR: TStringField
      DisplayLabel = 'Incluir'
      FieldName = 'UPLF_INCLUIR'
      Origin = 'UPLF_INCLUIR'
      Size = 1
    end
    object fdqryTB_USU_PERFIL_FORMUPLF_ALTERAR: TStringField
      DisplayLabel = 'Alterar'
      FieldName = 'UPLF_ALTERAR'
      Origin = 'UPLF_ALTERAR'
      Size = 1
    end
    object fdqryTB_USU_PERFIL_FORMUPLF_EXCLUIR: TStringField
      DisplayLabel = 'Excluir'
      FieldName = 'UPLF_EXCLUIR'
      Origin = 'UPLF_EXCLUIR'
      Size = 1
    end
    object fdqryTB_USU_PERFIL_FORMUPLF_CANCELAR: TStringField
      DisplayLabel = 'Cancelar'
      FieldName = 'UPLF_CANCELAR'
      Origin = 'UPLF_CANCELAR'
      Size = 1
    end
  end
  object fdqryTB_FORMULARIO_HABILITADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuPerfil
    SQL.Strings = (
      'select '
      '    tb_formulario.form_id,'
      '    tb_formulario.form_acao,'
      '    tb_formulario.form_descricao,'
      '    tb_formulario.form_habilitar,'
      '    tb_formulario.form_escolher'
      'from tb_formulario'
      '  where'
      '    (tb_formulario.form_habilitar = :form_habilitar)'
      '  and '
      '    (tb_formulario.form_id not in  '
      '                 (select '
      '                    tb_usu_perfil_form.uplf_formulario '
      '                   from tb_usu_perfil_form'
      '                   where '
      
        '                     (tb_usu_perfil_form.uplf_usu_perfil = :uplf' +
        '_usu_perfil)'
      '                   )'
      '      ) '
      'order by tb_formulario.form_descricao'
      ''
      '')
    Left = 560
    Top = 130
    ParamData = <
      item
        Name = 'FORM_HABILITAR'
        DataType = ftString
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'UPLF_USU_PERFIL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FORMULARIO_HABILITADOFORM_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FORM_ID'
      Origin = 'FORM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FORMULARIO_HABILITADOFORM_ACAO: TStringField
      DisplayLabel = 'A'#231#227'o'
      FieldName = 'FORM_ACAO'
      Origin = 'FORM_ACAO'
      Size = 50
    end
    object fdqryTB_FORMULARIO_HABILITADOFORM_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'FORM_DESCRICAO'
      Origin = 'FORM_DESCRICAO'
      Size = 100
    end
    object fdqryTB_FORMULARIO_HABILITADOFORM_HABILITAR: TStringField
      FieldName = 'FORM_HABILITAR'
      Origin = 'FORM_HABILITAR'
      Size = 1
    end
    object fdqryTB_FORMULARIO_HABILITADOFORM_ESCOLHER: TStringField
      DisplayLabel = 'Escolher'
      FieldName = 'FORM_ESCOLHER'
      Origin = 'FORM_ESCOLHER'
      Size = 1
    end
  end
  object dsTB_FORMULARIO_HABILITADO: TDataSource
    DataSet = fdqryTB_FORMULARIO_HABILITADO
    Left = 568
    Top = 186
  end
  object dsTB_USU_PERFIL_PESQUISA: TDataSource
    DataSet = fdqryTB_USU_PERFIL_PESQUISA
    Left = 496
    Top = 64
  end
  object fdqryTB_USU_PERFIL_PESQUISA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuPerfil
    SQL.Strings = (
      'select '
      '    tb_usu_perfil.upl_id,'
      '    tb_usu_perfil.upl_descricao'
      'from tb_usu_perfil'
      '   order by tb_usu_perfil.upl_descricao')
    Left = 496
    Top = 16
    object IntegerField1: TIntegerField
      DisplayLabel = 'C'#243'digo Perfil'
      FieldName = 'UPL_ID'
      Origin = 'UPL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField1: TStringField
      DisplayLabel = 'Descri'#231#227'o Perfil'
      FieldName = 'UPL_DESCRICAO'
      Origin = 'UPL_DESCRICAO'
      Size = 100
    end
  end
end
