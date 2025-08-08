object DMSenhaLiberacao: TDMSenhaLiberacao
  OldCreateOrder = False
  Height = 361
  Width = 526
  object transSenhaLiberacao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryLISTA_LIB_SENHA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = transSenhaLiberacao
    SQL.Strings = (
      'select '
      '    tb_senha_liberacao.sen_lib_empresa,'
      '    tb_senha_liberacao.sen_lib_id,'
      '    tb_senha_liberacao.sen_lib_nome_responsavel,'
      '    tb_senha_liberacao.sen_lib_senha,'
      '    tb_senha_liberacao.sen_lib_data_cadastro,'
      '    tb_senha_liberacao.sen_lib_confirmacao_senha,'
      '    tb_senha_liberacao.sen_lib_status,'
      '    tb_usuario.usu_nome'
      'from tb_senha_liberacao'
      
        '   left outer join tb_usuario on (tb_senha_liberacao.sen_lib_usu' +
        'ario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_senha_liberacao.sen_lib_empresa = :sen_lib_empresa)'
      '   )'
      'order by tb_senha_liberacao.sen_lib_id desc')
    Left = 56
    Top = 88
    ParamData = <
      item
        Name = 'SEN_LIB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_LIB_SENHASEN_LIB_EMPRESA: TIntegerField
      FieldName = 'SEN_LIB_EMPRESA'
      Origin = 'SEN_LIB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LIB_SENHASEN_LIB_ID: TIntegerField
      FieldName = 'SEN_LIB_ID'
      Origin = 'SEN_LIB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_LIB_SENHASEN_LIB_NOME_RESPONSAVEL: TStringField
      FieldName = 'SEN_LIB_NOME_RESPONSAVEL'
      Origin = 'SEN_LIB_NOME_RESPONSAVEL'
      Size = 40
    end
    object fdqryLISTA_LIB_SENHASEN_LIB_SENHA: TStringField
      FieldName = 'SEN_LIB_SENHA'
      Origin = 'SEN_LIB_SENHA'
    end
    object fdqryLISTA_LIB_SENHASEN_LIB_DATA_CADASTRO: TDateField
      FieldName = 'SEN_LIB_DATA_CADASTRO'
      Origin = 'SEN_LIB_DATA_CADASTRO'
    end
    object fdqryLISTA_LIB_SENHASEN_LIB_CONFIRMACAO_SENHA: TStringField
      FieldName = 'SEN_LIB_CONFIRMACAO_SENHA'
      Origin = 'SEN_LIB_CONFIRMACAO_SENHA'
    end
    object fdqryLISTA_LIB_SENHASEN_LIB_STATUS: TStringField
      FieldName = 'SEN_LIB_STATUS'
      Origin = 'SEN_LIB_STATUS'
      FixedChar = True
      Size = 1
    end
    object fdmtbLISTA_LIB_SENHAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio Respons'#225'vel'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dtsLISTA_LIB_SENHA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_LIB_SENHA
    Left = 56
    Top = 144
  end
  object dtsTB_LIB_SENHA: TDataSource
    DataSet = fdqryTB_LIB_SENHA
    Left = 208
    Top = 152
  end
  object fdqryPESQUISA_LIB_SENHA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = transSenhaLiberacao
    SQL.Strings = (
      'select '
      '    tb_senha_liberacao.sen_lib_empresa,'
      '    tb_senha_liberacao.sen_lib_id,'
      '    tb_senha_liberacao.sen_lib_nome_responsavel,'
      '    tb_senha_liberacao.sen_lib_senha,'
      '    tb_senha_liberacao.sen_lib_data_cadastro,'
      '    tb_senha_liberacao.sen_lib_confirmacao_senha,'
      '    tb_senha_liberacao.sen_lib_status'
      'from tb_senha_liberacao'
      'where '
      '   ('
      '      (tb_senha_liberacao.sen_lib_empresa = :sen_lib_empresa)'
      '   )'
      'order by tb_senha_liberacao.sen_lib_id desc')
    Left = 376
    Top = 88
    ParamData = <
      item
        Name = 'SEN_LIB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_LIB_SENHASEN_LIB_EMPRESA: TIntegerField
      FieldName = 'SEN_LIB_EMPRESA'
      Origin = 'SEN_LIB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_LIB_SENHASEN_LIB_ID: TIntegerField
      FieldName = 'SEN_LIB_ID'
      Origin = 'SEN_LIB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_LIB_SENHASEN_LIB_NOME_RESPONSAVEL: TStringField
      FieldName = 'SEN_LIB_NOME_RESPONSAVEL'
      Origin = 'SEN_LIB_NOME_RESPONSAVEL'
      Size = 40
    end
    object fdqryPESQUISA_LIB_SENHASEN_LIB_SENHA: TStringField
      FieldName = 'SEN_LIB_SENHA'
      Origin = 'SEN_LIB_SENHA'
    end
    object fdqryPESQUISA_LIB_SENHASEN_LIB_DATA_CADASTRO: TDateField
      FieldName = 'SEN_LIB_DATA_CADASTRO'
      Origin = 'SEN_LIB_DATA_CADASTRO'
    end
    object fdqryPESQUISA_LIB_SENHASEN_LIB_CONFIRMACAO_SENHA: TStringField
      FieldName = 'SEN_LIB_CONFIRMACAO_SENHA'
      Origin = 'SEN_LIB_CONFIRMACAO_SENHA'
    end
    object fdqryPESQUISA_LIB_SENHASEN_LIB_STATUS: TStringField
      FieldName = 'SEN_LIB_STATUS'
      Origin = 'SEN_LIB_STATUS'
      FixedChar = True
      Size = 1
    end
  end
  object dtsPESQUISA_LIB_SENHA: TDataSource
    DataSet = fdqryPESQUISA_LIB_SENHA
    Left = 376
    Top = 144
  end
  object fdqryTB_LIB_SENHA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = transSenhaLiberacao
    SQL.Strings = (
      'select '
      '    tb_senha_liberacao.sen_lib_empresa,'
      '    tb_senha_liberacao.sen_lib_id,'
      '    tb_senha_liberacao.sen_lib_usuario,'
      '    tb_senha_liberacao.sen_lib_nome_responsavel,'
      '    tb_senha_liberacao.sen_lib_senha,'
      '    tb_senha_liberacao.sen_lib_data_cadastro,'
      '    tb_senha_liberacao.sen_lib_confirmacao_senha,'
      '    tb_senha_liberacao.sen_lib_status'
      'from tb_senha_liberacao'
      'where '
      '   ('
      '      (tb_senha_liberacao.sen_lib_empresa = :sen_lib_empresa)'
      '   and '
      '      (tb_senha_liberacao.sen_lib_id = :sen_lib_id)'
      '   )')
    Left = 208
    Top = 88
    ParamData = <
      item
        Name = 'SEN_LIB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SEN_LIB_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_LIB_SENHASEN_LIB_EMPRESA: TIntegerField
      FieldName = 'SEN_LIB_EMPRESA'
      Origin = 'SEN_LIB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LIB_SENHASEN_LIB_ID: TIntegerField
      FieldName = 'SEN_LIB_ID'
      Origin = 'SEN_LIB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_LIB_SENHASEN_LIB_NOME_RESPONSAVEL: TStringField
      FieldName = 'SEN_LIB_NOME_RESPONSAVEL'
      Origin = 'SEN_LIB_NOME_RESPONSAVEL'
      Size = 40
    end
    object fdqryTB_LIB_SENHASEN_LIB_SENHA: TStringField
      FieldName = 'SEN_LIB_SENHA'
      Origin = 'SEN_LIB_SENHA'
    end
    object fdqryTB_LIB_SENHASEN_LIB_DATA_CADASTRO: TDateField
      FieldName = 'SEN_LIB_DATA_CADASTRO'
      Origin = 'SEN_LIB_DATA_CADASTRO'
    end
    object fdqryTB_LIB_SENHASEN_LIB_CONFIRMACAO_SENHA: TStringField
      FieldName = 'SEN_LIB_CONFIRMACAO_SENHA'
      Origin = 'SEN_LIB_CONFIRMACAO_SENHA'
    end
    object fdqryTB_LIB_SENHASEN_LIB_STATUS: TStringField
      FieldName = 'SEN_LIB_STATUS'
      Origin = 'SEN_LIB_STATUS'
      FixedChar = True
      Size = 1
    end
    object fdqryTB_LIB_SENHASEN_LIB_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'SEN_LIB_USUARIO'
      Origin = 'SEN_LIB_USUARIO'
    end
  end
end
