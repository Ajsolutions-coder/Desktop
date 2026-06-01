object DMUsuario: TDMUsuario
  OldCreateOrder = False
  Height = 448
  Width = 753
  object fdtrnsUsuario: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 32
  end
  object fdqryTB_USUARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuario
    SQL.Strings = (
      'select '
      '    tb_usuario.usu_id,'
      '    tb_usuario.usu_nome,'
      '    tb_usuario.usu_login,'
      '    tb_usuario.usu_senha,'
      '    tb_usuario.usu_perfil'
      'from tb_usuario'
      'where'
      '   (tb_usuario.usu_id =:usu_id)')
    Left = 200
    Top = 112
    ParamData = <
      item
        Name = 'USU_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_USUARIOUSU_ID: TIntegerField
      FieldName = 'USU_ID'
      Origin = 'USU_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_USUARIOUSU_NOME: TStringField
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      Size = 80
    end
    object fdqryTB_USUARIOUSU_LOGIN: TStringField
      FieldName = 'USU_LOGIN'
      Origin = 'USU_LOGIN'
    end
    object fdqryTB_USUARIOUSU_SENHA: TStringField
      FieldName = 'USU_SENHA'
      Origin = 'USU_SENHA'
    end
    object fdqryTB_USUARIOUSU_PERFIL: TIntegerField
      FieldName = 'USU_PERFIL'
      Origin = 'USU_PERFIL'
    end
  end
  object fdqryLISTA_USUARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuario
    SQL.Strings = (
      'select '
      '    tb_usuario.usu_id,'
      '    tb_usuario.usu_nome,'
      '    tb_usuario.usu_login,'
      '    tb_usuario.usu_senha,'
      '    tb_usuario.usu_perfil,'
      '    tb_usu_perfil.upl_descricao'
      'from tb_usuario'
      
        '   left outer join tb_usu_perfil on (tb_usuario.usu_perfil = tb_' +
        'usu_perfil.upl_id)'
      '    order by tb_usuario.usu_id desc')
    Left = 88
    Top = 112
    object fdqryLISTA_USUARIOUSU_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'USU_ID'
      Origin = 'USU_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_USUARIOUSU_NOME: TStringField
      DisplayLabel = 'Nome '
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      Size = 80
    end
    object fdqryLISTA_USUARIOUSU_LOGIN: TStringField
      DisplayLabel = 'Login'
      FieldName = 'USU_LOGIN'
      Origin = 'USU_LOGIN'
    end
    object fdqryLISTA_USUARIOUSU_SENHA: TStringField
      DisplayLabel = 'Senha'
      FieldName = 'USU_SENHA'
      Origin = 'USU_SENHA'
    end
    object fdqryLISTA_USUARIOUSU_PERFIL: TIntegerField
      FieldName = 'USU_PERFIL'
      Origin = 'USU_PERFIL'
    end
    object fdqryLISTA_USUARIOUPL_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Perfil Usu'#225'rio'
      FieldName = 'UPL_DESCRICAO'
      Origin = 'UPL_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_USUARIO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_USUARIO
    Left = 88
    Top = 176
  end
  object dsTB_USUARIO: TDataSource
    DataSet = fdqryTB_USUARIO
    Left = 208
    Top = 176
  end
  object fdqryLISTA_USU_PERMISSOES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuario
    SQL.Strings = (
      'select '
      '    tb_usu_permissoes.uper_usuario,'
      '    tb_usu_permissoes.uper_empresa,'
      '    tb_usu_permissoes.uper_formulario,'
      '    tb_usu_permissoes.uper_incluir,'
      '    tb_usu_permissoes.uper_alterar,'
      '    tb_usu_permissoes.uper_excluir,'
      '    tb_usu_permissoes.uper_cancelar,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_fantasia,   '
      '    tb_formulario.form_descricao'
      'from tb_usu_permissoes'
      
        '   left outer join tb_empresa on (tb_usu_permissoes.uper_empresa' +
        ' = tb_empresa.emp_id)'
      
        '   left outer join tb_formulario on (tb_usu_permissoes.uper_form' +
        'ulario = tb_formulario.form_id)'
      'where '
      '   ('
      '      (tb_usu_permissoes.uper_usuario = :uper_usuario)'
      '   )'
      
        '   order by tb_usu_permissoes.uper_empresa, tb_formulario.form_d' +
        'escricao')
    Left = 440
    Top = 272
    ParamData = <
      item
        Name = 'UPER_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_USU_PERMISSOESUPER_USUARIO: TIntegerField
      FieldName = 'UPER_USUARIO'
      Origin = 'UPER_USUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_USU_PERMISSOESUPER_EMPRESA: TIntegerField
      DisplayLabel = 'C'#243'digo Empresa'
      FieldName = 'UPER_EMPRESA'
      Origin = 'UPER_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_USU_PERMISSOESEMP_RAZAO_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Empresa'
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_USU_PERMISSOESEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_USU_PERMISSOESUPER_FORMULARIO: TIntegerField
      DisplayLabel = 'C'#243'digo Form.'
      FieldName = 'UPER_FORMULARIO'
      Origin = 'UPER_FORMULARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_USU_PERMISSOESFORM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Formul'#225'rio'
      FieldName = 'FORM_DESCRICAO'
      Origin = 'FORM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_USU_PERMISSOESUPER_INCLUIR: TStringField
      DisplayLabel = 'Incluir'
      FieldName = 'UPER_INCLUIR'
      Origin = 'UPER_INCLUIR'
      Size = 1
    end
    object fdqryLISTA_USU_PERMISSOESUPER_ALTERAR: TStringField
      DisplayLabel = 'Alterar'
      FieldName = 'UPER_ALTERAR'
      Origin = 'UPER_ALTERAR'
      Size = 1
    end
    object fdqryLISTA_USU_PERMISSOESUPER_EXCLUIR: TStringField
      DisplayLabel = 'Excluir'
      FieldName = 'UPER_EXCLUIR'
      Origin = 'UPER_EXCLUIR'
      Size = 1
    end
    object fdqryLISTA_USU_PERMISSOESUPER_CANCELAR: TStringField
      DisplayLabel = 'Cancelar'
      FieldName = 'UPER_CANCELAR'
      Origin = 'UPER_CANCELAR'
      Size = 1
    end
  end
  object dsLISTA_USU_PERMISSOES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_USU_PERMISSOES
    Left = 440
    Top = 328
  end
  object dsTB_USU_PERMISSOES: TDataSource
    DataSet = fdqryTB_USU_PERMISSOES
    Left = 280
    Top = 328
  end
  object fdqryTB_USU_PERMISSOES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuario
    SQL.Strings = (
      'select '
      '    tb_usu_permissoes.uper_usuario,'
      '    tb_usu_permissoes.uper_empresa,'
      '    tb_usu_permissoes.uper_formulario,'
      '    tb_usu_permissoes.uper_incluir,'
      '    tb_usu_permissoes.uper_alterar,'
      '    tb_usu_permissoes.uper_excluir,'
      '    tb_usu_permissoes.uper_cancelar,'
      '    tb_formulario.form_descricao,'
      '    tb_usuario.usu_nome'
      'from tb_usu_permissoes'
      
        '   left outer join tb_formulario on (tb_usu_permissoes.uper_form' +
        'ulario = tb_formulario.form_id)'
      
        '   left outer join tb_usuario on (tb_usu_permissoes.uper_usuario' +
        ' = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_usu_permissoes.uper_usuario = :uper_usuario)'
      '     and'
      '      (tb_usu_permissoes.uper_empresa = :uper_empresa)'
      '   )'
      'order by tb_formulario.form_descricao')
    Left = 280
    Top = 272
    ParamData = <
      item
        Name = 'UPER_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'UPER_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_USU_PERMISSOESUPER_USUARIO: TIntegerField
      FieldName = 'UPER_USUARIO'
      Origin = 'UPER_USUARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_USU_PERMISSOESUPER_EMPRESA: TIntegerField
      FieldName = 'UPER_EMPRESA'
      Origin = 'UPER_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_USU_PERMISSOESUPER_FORMULARIO: TIntegerField
      DisplayLabel = 'C'#243'digo Form.'
      FieldName = 'UPER_FORMULARIO'
      Origin = 'UPER_FORMULARIO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_USU_PERMISSOESUPER_INCLUIR: TStringField
      DisplayLabel = 'Incluir'
      FieldName = 'UPER_INCLUIR'
      Origin = 'UPER_INCLUIR'
      Size = 1
    end
    object fdqryTB_USU_PERMISSOESUPER_ALTERAR: TStringField
      DisplayLabel = 'Alterar'
      FieldName = 'UPER_ALTERAR'
      Origin = 'UPER_ALTERAR'
      Size = 1
    end
    object fdqryTB_USU_PERMISSOESUPER_EXCLUIR: TStringField
      DisplayLabel = 'Excluir'
      FieldName = 'UPER_EXCLUIR'
      Origin = 'UPER_EXCLUIR'
      Size = 1
    end
    object fdqryTB_USU_PERMISSOESUPER_CANCELAR: TStringField
      DisplayLabel = 'Cancelar'
      FieldName = 'UPER_CANCELAR'
      Origin = 'UPER_CANCELAR'
      Size = 1
    end
    object fdqryTB_USU_PERMISSOESFORM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Formul'#225'rio'
      FieldName = 'FORM_DESCRICAO'
      Origin = 'FORM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryTB_USU_PERMISSOESUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryTB_FORMULARIO_HABILITADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuario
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
      '                    tb_usu_permissoes.uper_formulario '
      '                   from tb_usu_permissoes'
      '                   where '
      
        '                     (tb_usu_permissoes.uper_usuario = :uper_usu' +
        'ario)'
      '                    and '
      
        '                     (tb_usu_permissoes.uper_empresa = :uper_emp' +
        'resa)'
      '                   )'
      '      ) '
      'order by tb_formulario.form_descricao'
      ''
      '')
    Left = 88
    Top = 272
    ParamData = <
      item
        Name = 'FORM_HABILITAR'
        DataType = ftString
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'UPER_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'UPER_EMPRESA'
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
    Left = 96
    Top = 320
  end
  object fdqryPESQUISA_USUARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuario
    SQL.Strings = (
      'select '
      '    tb_usuario.usu_id,'
      '    tb_usuario.usu_nome'
      'from tb_usuario'
      'order by tb_usuario.usu_nome')
    Left = 328
    Top = 112
    object fdqryPESQUISA_USUARIOUSU_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'USU_ID'
      Origin = 'USU_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_USUARIOUSU_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      Size = 80
    end
  end
  object dsPESQUISA_USUARIO: TDataSource
    AutoEdit = False
    Left = 328
    Top = 176
  end
end
