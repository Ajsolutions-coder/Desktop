object DMSuporteTecnico: TDMSuporteTecnico
  OldCreateOrder = False
  Height = 325
  Width = 631
  object fdtrnsSuporteTecnico: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryTB_SUPORTE_TECNICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSuporteTecnico
    SQL.Strings = (
      'select '
      '    tb_suporte_tecnico.sup_empresa,'
      '    tb_suporte_tecnico.sup_id,'
      '    tb_suporte_tecnico.sup_usuario,'
      '    tb_suporte_tecnico.sup_status,'
      '    tb_suporte_tecnico.sup_dt_lancamento,'
      '    tb_suporte_tecnico.sup_dt_inicio,'
      '    tb_suporte_tecnico.sup_hr_inicio,'
      '    tb_suporte_tecnico.sup_dt_termino,'
      '    tb_suporte_tecnico.sup_hr_termino,'
      '    tb_suporte_tecnico.sup_cliente,'
      '    tb_suporte_tecnico.sup_contato,'
      '    tb_suporte_tecnico.sup_mensagem_alerta,'
      '    tb_suporte_tecnico.sup_desc_resumida,'
      '    tb_suporte_tecnico.sup_categoria,'
      '    tb_suporte_tecnico.sup_software,'
      '    tb_suporte_tecnico.sup_versao,'
      '    tb_suporte_tecnico.sup_formulario,'
      '    tb_suporte_tecnico.sup_descricao'
      'from tb_suporte_tecnico'
      'where '
      '   ('
      '      (tb_suporte_tecnico.sup_empresa = :sup_empresa)'
      '   and '
      '      (tb_suporte_tecnico.sup_id = :sup_id)'
      '   )')
    Left = 112
    Top = 96
    ParamData = <
      item
        Name = 'SUP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SUP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SUPORTE_TECNICOSUP_EMPRESA: TIntegerField
      FieldName = 'SUP_EMPRESA'
      Origin = 'SUP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SUPORTE_TECNICOSUP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SUP_ID'
      Origin = 'SUP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SUPORTE_TECNICOSUP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'SUP_USUARIO'
      Origin = 'SUP_USUARIO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SUP_STATUS'
      Origin = 'SUP_STATUS'
      Size = 1
    end
    object fdqryTB_SUPORTE_TECNICOSUP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'SUP_DT_LANCAMENTO'
      Origin = 'SUP_DT_LANCAMENTO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_DT_INICIO: TDateField
      DisplayLabel = 'Dt. Inicio'
      FieldName = 'SUP_DT_INICIO'
      Origin = 'SUP_DT_INICIO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_HR_INICIO: TTimeField
      DisplayLabel = 'Hora Inicio'
      FieldName = 'SUP_HR_INICIO'
      Origin = 'SUP_HR_INICIO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_DT_TERMINO: TDateField
      DisplayLabel = 'Dt. T'#233'rmino'
      FieldName = 'SUP_DT_TERMINO'
      Origin = 'SUP_DT_TERMINO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_HR_TERMINO: TTimeField
      DisplayLabel = 'Hora T'#233'rmino'
      FieldName = 'SUP_HR_TERMINO'
      Origin = 'SUP_HR_TERMINO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'SUP_CLIENTE'
      Origin = 'SUP_CLIENTE'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_CONTATO: TIntegerField
      DisplayLabel = 'Contato'
      FieldName = 'SUP_CONTATO'
      Origin = 'SUP_CONTATO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_MENSAGEM_ALERTA: TStringField
      DisplayLabel = 'Mensagem Alerta'
      FieldName = 'SUP_MENSAGEM_ALERTA'
      Origin = 'SUP_MENSAGEM_ALERTA'
      Size = 2000
    end
    object fdqryTB_SUPORTE_TECNICOSUP_DESC_RESUMIDA: TStringField
      DisplayLabel = 'Descri'#231#227'o Resumida'
      FieldName = 'SUP_DESC_RESUMIDA'
      Origin = 'SUP_DESC_RESUMIDA'
      Size = 100
    end
    object fdqryTB_SUPORTE_TECNICOSUP_CATEGORIA: TStringField
      DisplayLabel = 'Categoria'
      FieldName = 'SUP_CATEGORIA'
      Origin = 'SUP_CATEGORIA'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_SOFTWARE: TStringField
      DisplayLabel = 'Software'
      FieldName = 'SUP_SOFTWARE'
      Origin = 'SUP_SOFTWARE'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_VERSAO: TStringField
      DisplayLabel = 'Vers'#227'o'
      FieldName = 'SUP_VERSAO'
      Origin = 'SUP_VERSAO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_FORMULARIO: TIntegerField
      DisplayLabel = 'Formul'#225'rio'
      FieldName = 'SUP_FORMULARIO'
      Origin = 'SUP_FORMULARIO'
    end
    object fdqryTB_SUPORTE_TECNICOSUP_DESCRICAO: TBlobField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'SUP_DESCRICAO'
      Origin = 'SUP_DESCRICAO'
    end
  end
  object fdqryLISTA_SUPORTE_TECNICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSuporteTecnico
    SQL.Strings = (
      'select '
      '    tb_suporte_tecnico.sup_empresa,'
      '    tb_suporte_tecnico.sup_id,'
      '    tb_suporte_tecnico.sup_usuario,'
      '    tb_suporte_tecnico.sup_status,'
      '    tb_suporte_tecnico.sup_dt_lancamento,'
      '    tb_suporte_tecnico.sup_dt_inicio,'
      '    tb_suporte_tecnico.sup_hr_inicio,'
      '    tb_suporte_tecnico.sup_dt_termino,'
      '    tb_suporte_tecnico.sup_hr_termino,'
      '    tb_suporte_tecnico.sup_cliente,'
      '    tb_suporte_tecnico.sup_contato,'
      '    tb_suporte_tecnico.sup_mensagem_alerta,'
      '    tb_suporte_tecnico.sup_desc_resumida,'
      '    tb_suporte_tecnico.sup_categoria,'
      '    tb_suporte_tecnico.sup_software,'
      '    tb_suporte_tecnico.sup_versao,'
      '    tb_suporte_tecnico.sup_formulario,'
      '    tb_suporte_tecnico.sup_descricao,'
      '    tb_contato.con_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_usuario.usu_nome,'
      '    tb_formulario.form_descricao'
      'from tb_suporte_tecnico'
      
        '   left outer join tb_cliente on (tb_suporte_tecnico.sup_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_suporte_tecnico.sup_cliente =' +
        ' tb_cliente.cli_id)'
      
        '   left outer join tb_contato on (tb_suporte_tecnico.sup_empresa' +
        ' = tb_contato.con_empresa) and (tb_suporte_tecnico.sup_contato =' +
        ' tb_contato.con_id)'
      
        '   left outer join tb_usuario on (tb_suporte_tecnico.sup_usuario' +
        ' = tb_usuario.usu_id)'
      
        '   left outer join tb_formulario on (tb_suporte_tecnico.sup_form' +
        'ulario = tb_formulario.form_id)'
      'where '
      '   ('
      '      (tb_suporte_tecnico.sup_empresa = :sup_empresa)'
      '   and '
      '      (tb_suporte_tecnico.sup_usuario = :sup_usuario)'
      '   and '
      '      (tb_suporte_tecnico.sup_dt_inicio = :sup_dt_inicio)'
      '   )'
      'order by tb_suporte_tecnico.sup_dt_lancamento desc')
    Left = 296
    Top = 96
    ParamData = <
      item
        Name = 'SUP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SUP_USUARIO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SUP_DT_INICIO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_SUPORTE_TECNICOSUP_EMPRESA: TIntegerField
      FieldName = 'SUP_EMPRESA'
      Origin = 'SUP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SUP_ID'
      Origin = 'SUP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'SUP_USUARIO'
      Origin = 'SUP_USUARIO'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'SUP_STATUS'
      Origin = 'SUP_STATUS'
      Size = 1
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'SUP_DT_LANCAMENTO'
      Origin = 'SUP_DT_LANCAMENTO'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_DT_INICIO: TDateField
      DisplayLabel = 'Dt. Inicio'
      FieldName = 'SUP_DT_INICIO'
      Origin = 'SUP_DT_INICIO'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_HR_INICIO: TTimeField
      DisplayLabel = 'Hora Inicio'
      FieldName = 'SUP_HR_INICIO'
      Origin = 'SUP_HR_INICIO'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_DT_TERMINO: TDateField
      DisplayLabel = 'Dt. T'#233'rmino'
      FieldName = 'SUP_DT_TERMINO'
      Origin = 'SUP_DT_TERMINO'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_HR_TERMINO: TTimeField
      DisplayLabel = 'Hora T'#233'rmino'
      FieldName = 'SUP_HR_TERMINO'
      Origin = 'SUP_HR_TERMINO'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'SUP_CLIENTE'
      Origin = 'SUP_CLIENTE'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_CONTATO: TIntegerField
      DisplayLabel = 'Contato'
      FieldName = 'SUP_CONTATO'
      Origin = 'SUP_CONTATO'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_MENSAGEM_ALERTA: TStringField
      DisplayLabel = 'Mensagem Alerta'
      FieldName = 'SUP_MENSAGEM_ALERTA'
      Origin = 'SUP_MENSAGEM_ALERTA'
      Size = 2000
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_DESC_RESUMIDA: TStringField
      DisplayLabel = 'Descri'#231#227'o Resumida'
      FieldName = 'SUP_DESC_RESUMIDA'
      Origin = 'SUP_DESC_RESUMIDA'
      Size = 100
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_CATEGORIA: TStringField
      DisplayLabel = 'Categoria'
      FieldName = 'SUP_CATEGORIA'
      Origin = 'SUP_CATEGORIA'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_SOFTWARE: TStringField
      DisplayLabel = 'Software'
      FieldName = 'SUP_SOFTWARE'
      Origin = 'SUP_SOFTWARE'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_VERSAO: TStringField
      DisplayLabel = 'Vers'#227'o'
      FieldName = 'SUP_VERSAO'
      Origin = 'SUP_VERSAO'
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_DESCRICAO: TBlobField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'SUP_DESCRICAO'
      Origin = 'SUP_DESCRICAO'
    end
    object fdqryLISTA_SUPORTE_TECNICOCON_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Contato'
      FieldName = 'CON_NOME'
      Origin = 'CON_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_SUPORTE_TECNICOCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cliente'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_SUPORTE_TECNICOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_SUPORTE_TECNICOSUP_FORMULARIO: TIntegerField
      DisplayLabel = 'Formul'#225'rio'
      FieldName = 'SUP_FORMULARIO'
      Origin = 'SUP_FORMULARIO'
    end
    object fdqryLISTA_SUPORTE_TECNICOFORM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Formul'#225'rio'
      FieldName = 'FORM_DESCRICAO'
      Origin = 'FORM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsTB_SUPORTE_TECNICO: TDataSource
    DataSet = fdqryTB_SUPORTE_TECNICO
    Left = 112
    Top = 152
  end
  object dsLISTA_SUPORTE_TECNICO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SUPORTE_TECNICO
    Left = 296
    Top = 152
  end
end
