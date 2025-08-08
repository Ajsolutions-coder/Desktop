object DMUsuario: TDMUsuario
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
      'select *    '
      'from tb_usuario'
      'where'
      '   (tb_usuario.usu_id =:usu_id)')
    Left = 260
    Top = 84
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
    object fdqryTB_USUARIOUSU_VER_CUSTO: TStringField
      DisplayLabel = 'Visualizar Custo'
      FieldName = 'USU_VER_CUSTO'
      Origin = 'USU_VER_CUSTO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_FINALIZAR_ORCAMENTO: TStringField
      DisplayLabel = 'Finalizar Or'#231'amento'
      FieldName = 'USU_FINALIZAR_ORCAMENTO'
      Origin = 'USU_FINALIZAR_ORCAMENTO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_DEMO: TStringField
      DisplayLabel = 'Demo'
      FieldName = 'USU_DEMO'
      Origin = 'USU_DEMO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_FILTRAR_ORCAMENTO: TStringField
      FieldName = 'USU_FILTRAR_ORCAMENTO'
      Origin = 'USU_FILTRAR_ORCAMENTO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_FILTRAR_FINANCEIRO: TStringField
      FieldName = 'USU_FILTRAR_FINANCEIRO'
      Origin = 'USU_FILTRAR_FINANCEIRO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PROD_ACABADO: TStringField
      DisplayLabel = 'Produto Acabado'
      FieldName = 'USU_PROD_ACABADO'
      Origin = 'USU_PROD_ACABADO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_MAT_PRIMA: TStringField
      DisplayLabel = 'Mat'#233'ria Prima'
      FieldName = 'USU_MAT_PRIMA'
      Origin = 'USU_MAT_PRIMA'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_EMBALAGEM: TStringField
      DisplayLabel = 'Embalagem'
      FieldName = 'USU_EMBALAGEM'
      Origin = 'USU_EMBALAGEM'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_USO_CONSUMO: TStringField
      DisplayLabel = 'Uso Consumo'
      FieldName = 'USU_USO_CONSUMO'
      Origin = 'USU_USO_CONSUMO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_BALANCA: TStringField
      DisplayLabel = 'Balan'#231'a'
      FieldName = 'USU_BALANCA'
      Origin = 'USU_BALANCA'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_SERVICO: TStringField
      DisplayLabel = 'Servi'#231'o'
      FieldName = 'USU_SERVICO'
      Origin = 'USU_SERVICO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PEDIDO_QUANTIDADE: TStringField
      FieldName = 'USU_PEDIDO_QUANTIDADE'
      Origin = 'USU_PEDIDO_QUANTIDADE'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PEDIDO_VALOR_UNITARIO: TStringField
      FieldName = 'USU_PEDIDO_VALOR_UNITARIO'
      Origin = 'USU_PEDIDO_VALOR_UNITARIO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PEDIDO_COMISSAO: TStringField
      FieldName = 'USU_PEDIDO_COMISSAO'
      Origin = 'USU_PEDIDO_COMISSAO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PEDIDO_FORMA_PGTO: TStringField
      FieldName = 'USU_PEDIDO_FORMA_PGTO'
      Origin = 'USU_PEDIDO_FORMA_PGTO'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PRIVILEGIO_ADMINISTRADOR: TStringField
      FieldName = 'USU_PRIVILEGIO_ADMINISTRADOR'
      Origin = 'USU_PRIVILEGIO_ADMINISTRADOR'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_CLIENTE_F6: TStringField
      FieldName = 'USU_CLIENTE_F6'
      Origin = 'USU_CLIENTE_F6'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_CLIENTE_STATUS: TStringField
      FieldName = 'USU_CLIENTE_STATUS'
      Origin = 'USU_CLIENTE_STATUS'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_SIMULAR_TABLET: TStringField
      FieldName = 'USU_SIMULAR_TABLET'
      Origin = 'USU_SIMULAR_TABLET'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_VENDEDOR: TIntegerField
      FieldName = 'USU_VENDEDOR'
      Origin = 'USU_VENDEDOR'
    end
    object fdqryTB_USUARIOUSU_VER_CUSTO_PRE_VENDA: TStringField
      FieldName = 'USU_VER_CUSTO_PRE_VENDA'
      Origin = 'USU_VER_CUSTO_PRE_VENDA'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PEDIDO_ALTERAR_VEND: TStringField
      FieldName = 'USU_PEDIDO_ALTERAR_VEND'
      Origin = 'USU_PEDIDO_ALTERAR_VEND'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_SETOR_MOV: TIntegerField
      FieldName = 'USU_SETOR_MOV'
      Origin = 'USU_SETOR_MOV'
    end
    object fdqryTB_USUARIOUSU_PRE_VENDA_F6: TStringField
      FieldName = 'USU_PRE_VENDA_F6'
      Origin = 'USU_PRE_VENDA_F6'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PRE_VENDA_CAN_ITEM: TStringField
      FieldName = 'USU_PRE_VENDA_CAN_ITEM'
      Origin = 'USU_PRE_VENDA_CAN_ITEM'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_PRE_VENDA_SEL_VARIAS: TStringField
      FieldName = 'USU_PRE_VENDA_SEL_VARIAS'
      Origin = 'USU_PRE_VENDA_SEL_VARIAS'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_STATUS: TStringField
      FieldName = 'USU_STATUS'
      Origin = 'USU_STATUS'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_IMPRESSORA: TIntegerField
      FieldName = 'USU_IMPRESSORA'
      Origin = 'USU_IMPRESSORA'
    end
    object fdqryTB_USUARIOUSU_EMAIL_HOST: TStringField
      FieldName = 'USU_EMAIL_HOST'
      Origin = 'USU_EMAIL_HOST'
      Size = 100
    end
    object fdqryTB_USUARIOUSU_EMAIL_PORTA: TStringField
      FieldName = 'USU_EMAIL_PORTA'
      Origin = 'USU_EMAIL_PORTA'
      Size = 10
    end
    object fdqryTB_USUARIOUSU_EMAIL_LOGIN: TStringField
      FieldName = 'USU_EMAIL_LOGIN'
      Origin = 'USU_EMAIL_LOGIN'
      Size = 100
    end
    object fdqryTB_USUARIOUSU_EMAIL_NOME: TStringField
      FieldName = 'USU_EMAIL_NOME'
      Origin = 'USU_EMAIL_NOME'
      Size = 100
    end
    object fdqryTB_USUARIOUSU_EMAIL_SENHA: TStringField
      FieldName = 'USU_EMAIL_SENHA'
      Origin = 'USU_EMAIL_SENHA'
      Size = 40
    end
    object fdqryTB_USUARIOUSU_EMAIL_ASSUNTO: TStringField
      FieldName = 'USU_EMAIL_ASSUNTO'
      Origin = 'USU_EMAIL_ASSUNTO'
      Size = 200
    end
    object fdqryTB_USUARIOUSU_EMAIL_SSL: TStringField
      FieldName = 'USU_EMAIL_SSL'
      Origin = 'USU_EMAIL_SSL'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_EMAIL_TSL: TStringField
      FieldName = 'USU_EMAIL_TSL'
      Origin = 'USU_EMAIL_TSL'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_EMAIL_CONFIRMA: TStringField
      FieldName = 'USU_EMAIL_CONFIRMA'
      Origin = 'USU_EMAIL_CONFIRMA'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_EMAIL_THREAD: TStringField
      FieldName = 'USU_EMAIL_THREAD'
      Origin = 'USU_EMAIL_THREAD'
      Size = 1
    end
    object fdqryTB_USUARIOUSU_EMAIL_REPLAY: TStringField
      FieldName = 'USU_EMAIL_REPLAY'
      Origin = 'USU_EMAIL_REPLAY'
      Size = 100
    end
    object fdqryTB_USUARIOUSU_EMAIL_REPLAY_NOME: TStringField
      FieldName = 'USU_EMAIL_REPLAY_NOME'
      Origin = 'USU_EMAIL_REPLAY_NOME'
      Size = 100
    end
  end
  object fdqryLISTA_USUARIO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuario
    SQL.Strings = (
      'select '
      '    tb_usuario.usu_id,'
      '    tb_usuario.usu_demo,'
      '    tb_usuario.usu_nome,'
      '    tb_usuario.usu_login,'
      '    tb_usuario.usu_senha,'
      '    tb_usuario.usu_perfil,'
      '    coalesce(tb_usuario.usu_status, '#39'A'#39') as usu_status,'
      '    tb_usu_perfil.upl_descricao'
      'from tb_usuario'
      
        '   left outer join tb_usu_perfil on (tb_usuario.usu_perfil = tb_' +
        'usu_perfil.upl_id)'
      'order by tb_usuario.usu_id desc')
    Left = 96
    Top = 84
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
    object fdqryLISTA_USUARIOUSU_DEMO: TStringField
      DisplayLabel = 'Demo'
      FieldName = 'USU_DEMO'
      Origin = 'USU_DEMO'
      Size = 1
    end
    object fdqryLISTA_USUARIOUSU_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'USU_STATUS'
      Origin = 'USU_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_USUARIO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_USUARIO
    Left = 96
    Top = 134
  end
  object dsTB_USUARIO: TDataSource
    DataSet = fdqryTB_USUARIO
    Left = 260
    Top = 134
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
    Left = 413
    Top = 181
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
    Left = 413
    Top = 237
  end
  object dsTB_USU_PERMISSOES: TDataSource
    DataSet = fdqryTB_USU_PERMISSOES
    Left = 260
    Top = 237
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
    Left = 260
    Top = 181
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
    Left = 96
    Top = 181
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
    Top = 237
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
    Left = 413
    Top = 84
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
    Left = 413
    Top = 134
  end
  object fdqryLISTA_USU_LOGIN: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsUsuario
    SQL.Strings = (
      'select '
      '    tb_usu_login.usul_empresa,'
      '    tb_usu_login.usul_id,'
      '    tb_usu_login.usul_usuario,'
      '    tb_usu_login.usul_dt_login,'
      '    tb_usu_login.usul_dt_saida,'
      '    tb_usu_login.usul_nome_pc,'
      '    tb_usu_login.usul_serie_hd,'
      '    tb_usu_login.usul_ip,'
      '    tb_usu_login.usul_status,'
      
        '    coalesce(tb_empresa.emp_fantasia, tb_empresa.emp_razao_socia' +
        'l) as emp_razao_social'
      'from tb_usu_login'
      
        '   left outer join tb_empresa on (tb_usu_login.usul_empresa = tb' +
        '_empresa.emp_id)'
      'where '
      '   ('
      '      (tb_usu_login.usul_usuario = :usul_usuario)'
      '   )'
      'order by tb_usu_login.usul_empresa, tb_usu_login.usul_id desc')
    Left = 554
    Top = 84
    ParamData = <
      item
        Name = 'USUL_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_USU_LOGINUSUL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'USUL_EMPRESA'
      Origin = 'USUL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_USU_LOGINUSUL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo Login'
      FieldName = 'USUL_ID'
      Origin = 'USUL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_USU_LOGINUSUL_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USUL_USUARIO'
      Origin = 'USUL_USUARIO'
    end
    object fdqryLISTA_USU_LOGINUSUL_DT_LOGIN: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Login'
      FieldName = 'USUL_DT_LOGIN'
      Origin = 'USUL_DT_LOGIN'
    end
    object fdqryLISTA_USU_LOGINUSUL_DT_SAIDA: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Sa'#237'da'
      FieldName = 'USUL_DT_SAIDA'
      Origin = 'USUL_DT_SAIDA'
    end
    object fdqryLISTA_USU_LOGINUSUL_NOME_PC: TStringField
      DisplayLabel = 'Nome Computador'
      FieldName = 'USUL_NOME_PC'
      Origin = 'USUL_NOME_PC'
      Size = 50
    end
    object fdqryLISTA_USU_LOGINUSUL_SERIE_HD: TStringField
      DisplayLabel = 'N'#250'mero s'#233'rie HD'
      FieldName = 'USUL_SERIE_HD'
      Origin = 'USUL_SERIE_HD'
    end
    object fdqryLISTA_USU_LOGINUSUL_IP: TStringField
      DisplayLabel = 'Endere'#231'o IP'
      FieldName = 'USUL_IP'
      Origin = 'USUL_IP'
    end
    object fdqryLISTA_USU_LOGINUSUL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'USUL_STATUS'
      Origin = 'USUL_STATUS'
      Size = 1
    end
    object fdqryLISTA_USU_LOGINEMP_RAZAO_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_USU_LOGIN: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_USU_LOGIN
    Left = 554
    Top = 134
  end
end
