object DMTecnico: TDMTecnico
  OldCreateOrder = False
  Height = 382
  Width = 470
  object fdtrnsTecnico: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
  object fdqryLISTA_TECNICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTecnico
    SQL.Strings = (
      'select '
      '    tb_tecnico.tec_empresa,'
      '    tb_tecnico.tec_id,'
      '    tb_tecnico.tec_nome,'
      '    tb_tecnico.tec_apelido,'
      '    tb_tecnico.tec_cpf,'
      '    tb_tecnico.tec_rg,'
      '    tb_tecnico.tec_endereco,'
      '    tb_tecnico.tec_complemento,'
      '    tb_tecnico.tec_numero,'
      '    tb_tecnico.tec_bairro,'
      '    tb_tecnico.tec_cidade,'
      '    tb_tecnico.tec_cep,'
      '    tb_tecnico.tec_telefone,'
      '    tb_tecnico.tec_fax,'
      '    tb_tecnico.tec_celular,'
      '    tb_tecnico.tec_email,'
      '    tb_tecnico.tec_contato,'
      '    tb_tecnico.tec_observacao,'
      '    tb_tecnico.tec_dt_cadastro,'
      '    tb_tecnico.tec_dt_nascimento,'
      '    tb_tecnico.tec_status'
      'from tb_tecnico'
      'where '
      '   ('
      '      (tb_tecnico.tec_empresa = :tec_empresa)'
      '   )'
      'order by tb_tecnico.tec_id desc')
    Left = 56
    Top = 104
    ParamData = <
      item
        Name = 'TEC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_TECNICOTEC_EMPRESA: TIntegerField
      FieldName = 'TEC_EMPRESA'
      Origin = 'TEC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TECNICOTEC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TEC_ID'
      Origin = 'TEC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TECNICOTEC_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      Size = 100
    end
    object fdqryLISTA_TECNICOTEC_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'TEC_APELIDO'
      Origin = 'TEC_APELIDO'
      Size = 100
    end
    object fdqryLISTA_TECNICOTEC_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'TEC_CPF'
      Origin = 'TEC_CPF'
      Size = 14
    end
    object fdqryLISTA_TECNICOTEC_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'TEC_RG'
      Origin = 'TEC_RG'
      Size = 18
    end
    object fdqryLISTA_TECNICOTEC_ENDERECO: TStringField
      FieldName = 'TEC_ENDERECO'
      Origin = 'TEC_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_TECNICOTEC_COMPLEMENTO: TStringField
      FieldName = 'TEC_COMPLEMENTO'
      Origin = 'TEC_COMPLEMENTO'
    end
    object fdqryLISTA_TECNICOTEC_NUMERO: TStringField
      FieldName = 'TEC_NUMERO'
      Origin = 'TEC_NUMERO'
      Size = 10
    end
    object fdqryLISTA_TECNICOTEC_BAIRRO: TStringField
      FieldName = 'TEC_BAIRRO'
      Origin = 'TEC_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_TECNICOTEC_CIDADE: TIntegerField
      FieldName = 'TEC_CIDADE'
      Origin = 'TEC_CIDADE'
    end
    object fdqryLISTA_TECNICOTEC_CEP: TStringField
      FieldName = 'TEC_CEP'
      Origin = 'TEC_CEP'
      Size = 10
    end
    object fdqryLISTA_TECNICOTEC_TELEFONE: TStringField
      FieldName = 'TEC_TELEFONE'
      Origin = 'TEC_TELEFONE'
    end
    object fdqryLISTA_TECNICOTEC_FAX: TStringField
      FieldName = 'TEC_FAX'
      Origin = 'TEC_FAX'
    end
    object fdqryLISTA_TECNICOTEC_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'TEC_CELULAR'
      Origin = 'TEC_CELULAR'
    end
    object fdqryLISTA_TECNICOTEC_EMAIL: TStringField
      FieldName = 'TEC_EMAIL'
      Origin = 'TEC_EMAIL'
      Size = 50
    end
    object fdqryLISTA_TECNICOTEC_CONTATO: TStringField
      FieldName = 'TEC_CONTATO'
      Origin = 'TEC_CONTATO'
      Size = 50
    end
    object fdqryLISTA_TECNICOTEC_OBSERVACAO: TStringField
      FieldName = 'TEC_OBSERVACAO'
      Origin = 'TEC_OBSERVACAO'
      Size = 100
    end
    object fdqryLISTA_TECNICOTEC_DT_CADASTRO: TDateField
      FieldName = 'TEC_DT_CADASTRO'
      Origin = 'TEC_DT_CADASTRO'
    end
    object fdqryLISTA_TECNICOTEC_DT_NASCIMENTO: TDateField
      FieldName = 'TEC_DT_NASCIMENTO'
      Origin = 'TEC_DT_NASCIMENTO'
    end
    object fdqryLISTA_TECNICOTEC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TEC_STATUS'
      Origin = 'TEC_STATUS'
      Size = 1
    end
  end
  object fdqryTB_TECNICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTecnico
    SQL.Strings = (
      'select '
      '    tb_tecnico.tec_empresa,'
      '    tb_tecnico.tec_id,'
      '    tb_tecnico.tec_nome,'
      '    tb_tecnico.tec_apelido,'
      '    tb_tecnico.tec_cpf,'
      '    tb_tecnico.tec_rg,'
      '    tb_tecnico.tec_endereco,'
      '    tb_tecnico.tec_complemento,'
      '    tb_tecnico.tec_numero,'
      '    tb_tecnico.tec_bairro,'
      '    tb_tecnico.tec_cidade,'
      '    tb_tecnico.tec_cep,'
      '    tb_tecnico.tec_telefone,'
      '    tb_tecnico.tec_fax,'
      '    tb_tecnico.tec_celular,'
      '    tb_tecnico.tec_email,'
      '    tb_tecnico.tec_contato,'
      '    tb_tecnico.tec_observacao,'
      '    tb_tecnico.tec_dt_cadastro,'
      '    tb_tecnico.tec_dt_nascimento,'
      '    tb_tecnico.tec_status,'
      '    tb_tecnico.tec_comissao_perc'
      'from tb_tecnico'
      'where '
      '   ('
      '      (tb_tecnico.tec_empresa = :tec_empresa)'
      '   and '
      '      (tb_tecnico.tec_id = :tec_id)'
      '   )')
    Left = 184
    Top = 104
    ParamData = <
      item
        Name = 'TEC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'TEC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_TECNICOTEC_EMPRESA: TIntegerField
      FieldName = 'TEC_EMPRESA'
      Origin = 'TEC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TECNICOTEC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TEC_ID'
      Origin = 'TEC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_TECNICOTEC_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      Size = 100
    end
    object fdqryTB_TECNICOTEC_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'TEC_APELIDO'
      Origin = 'TEC_APELIDO'
      Size = 100
    end
    object fdqryTB_TECNICOTEC_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'TEC_CPF'
      Origin = 'TEC_CPF'
      Size = 14
    end
    object fdqryTB_TECNICOTEC_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'TEC_RG'
      Origin = 'TEC_RG'
      Size = 18
    end
    object fdqryTB_TECNICOTEC_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'TEC_ENDERECO'
      Origin = 'TEC_ENDERECO'
      Size = 100
    end
    object fdqryTB_TECNICOTEC_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'TEC_COMPLEMENTO'
      Origin = 'TEC_COMPLEMENTO'
    end
    object fdqryTB_TECNICOTEC_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'TEC_NUMERO'
      Origin = 'TEC_NUMERO'
      Size = 10
    end
    object fdqryTB_TECNICOTEC_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'TEC_BAIRRO'
      Origin = 'TEC_BAIRRO'
      Size = 50
    end
    object fdqryTB_TECNICOTEC_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'TEC_CIDADE'
      Origin = 'TEC_CIDADE'
    end
    object fdqryTB_TECNICOTEC_CEP: TStringField
      DisplayLabel = 'CEP'
      DisplayWidth = 8
      FieldName = 'TEC_CEP'
      Origin = 'TEC_CEP'
      Size = 10
    end
    object fdqryTB_TECNICOTEC_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TEC_TELEFONE'
      Origin = 'TEC_TELEFONE'
    end
    object fdqryTB_TECNICOTEC_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'TEC_FAX'
      Origin = 'TEC_FAX'
    end
    object fdqryTB_TECNICOTEC_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'TEC_CELULAR'
      Origin = 'TEC_CELULAR'
    end
    object fdqryTB_TECNICOTEC_EMAIL: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'TEC_EMAIL'
      Origin = 'TEC_EMAIL'
      Size = 50
    end
    object fdqryTB_TECNICOTEC_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'TEC_CONTATO'
      Origin = 'TEC_CONTATO'
      Size = 50
    end
    object fdqryTB_TECNICOTEC_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'TEC_OBSERVACAO'
      Origin = 'TEC_OBSERVACAO'
      Size = 100
    end
    object fdqryTB_TECNICOTEC_DT_CADASTRO: TDateField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'TEC_DT_CADASTRO'
      Origin = 'TEC_DT_CADASTRO'
    end
    object fdqryTB_TECNICOTEC_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data Nascimento'
      FieldName = 'TEC_DT_NASCIMENTO'
      Origin = 'TEC_DT_NASCIMENTO'
    end
    object fdqryTB_TECNICOTEC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'TEC_STATUS'
      Origin = 'TEC_STATUS'
      Size = 1
    end
    object fdqryTB_TECNICOTEC_COMISSAO_PERC: TBCDField
      DisplayLabel = 'Comiss'#227'o (%)'
      FieldName = 'TEC_COMISSAO_PERC'
      Origin = 'TEC_COMISSAO_PERC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_TECNICO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TECNICO
    Left = 56
    Top = 176
  end
  object dsTB_TECNICO: TDataSource
    DataSet = fdqryTB_TECNICO
    Left = 184
    Top = 176
  end
  object fdqryPESQUISA_TECNICO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTecnico
    SQL.Strings = (
      'select '
      '    tb_tecnico.tec_empresa,'
      '    tb_tecnico.tec_id,'
      '    tb_tecnico.tec_nome,'
      '    tb_tecnico.tec_apelido,'
      '    tb_tecnico.tec_cpf,'
      '    tb_tecnico.tec_comissao_perc'
      'from tb_tecnico'
      'where '
      '   ('
      '      (tb_tecnico.tec_empresa = :tec_empresa)'
      '    and'
      '      (tb_tecnico.tec_status = '#39'A'#39')'
      '   )'
      'order by tb_tecnico.tec_id desc')
    Left = 320
    Top = 104
    ParamData = <
      item
        Name = 'TEC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_TECNICOTEC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'TEC_ID'
      Origin = 'TEC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_TECNICOTEC_NOME: TStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 40
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      Size = 100
    end
    object fdqryPESQUISA_TECNICOTEC_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      DisplayWidth = 40
      FieldName = 'TEC_APELIDO'
      Origin = 'TEC_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_TECNICOTEC_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'TEC_CPF'
      Origin = 'TEC_CPF'
      Size = 14
    end
    object fdqryPESQUISA_TECNICOTEC_COMISSAO_PERC: TBCDField
      DisplayLabel = 'Comiss'#227'o(%)'
      DisplayWidth = 12
      FieldName = 'TEC_COMISSAO_PERC'
      Origin = 'TEC_COMISSAO_PERC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_TECNICOTEC_EMPRESA: TIntegerField
      FieldName = 'TEC_EMPRESA'
      Origin = 'TEC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
  end
  object dsPESQUISA_TECNICO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_TECNICO
    Left = 320
    Top = 176
  end
  object fdqryRel_Comissao_Tecnico: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTecnico
    SQL.Strings = (
      'select'
      '    tb_ordem_servico.os_tecnico,'
      '    tb_tecnico.tec_nome,'
      '    tb_tecnico.tec_comissao_perc,'
      
        '    sum(coalesce(tb_ordem_servico.os_valor_total,0)) as valor_os' +
        ','
      
        '    sum(coalesce(tb_ordem_servico.os_valor_comissao,0)) as valor' +
        '_comissao,'
      '    count(coalesce(tb_ordem_servico.os_id,0)) as qtde_os'
      'from tb_ordem_servico'
      
        '  left outer join tb_tecnico on (tb_ordem_servico.os_empresa = t' +
        'b_tecnico.tec_empresa) and (tb_ordem_servico.os_tecnico = tb_tec' +
        'nico.tec_id)'
      'where '
      '   ('
      '     (tb_ordem_servico.os_empresa = :os_empresa)'
      '    and'
      '     (tb_ordem_servico.os_status = '#39'E'#39')'
      '   )'
      
        '   group by tb_ordem_servico.os_tecnico, tb_tecnico.tec_nome, tb' +
        '_tecnico.tec_comissao_perc'
      '   order by valor_comissao desc')
    Left = 64
    Top = 264
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryRel_Comissao_TecnicoOS_TECNICO: TIntegerField
      FieldName = 'OS_TECNICO'
      Origin = 'OS_TECNICO'
    end
    object fdqryRel_Comissao_TecnicoTEC_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Comissao_TecnicoTEC_COMISSAO_PERC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_COMISSAO_PERC'
      Origin = 'TEC_COMISSAO_PERC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRel_Comissao_TecnicoVALOR_OS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_OS'
      Origin = 'VALOR_OS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Comissao_TecnicoVALOR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_COMISSAO'
      Origin = 'VALOR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Comissao_TecnicoQTDE_OS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_OS'
      Origin = 'QTDE_OS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object fdqryRel_Comissao_Tecnico_OS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsTecnico
    SQL.Strings = (
      'select '
      '    tb_ordem_servico.os_id,'
      '    tb_ordem_servico.os_dt_emissao,'
      '    tb_ordem_servico.os_dt_prevista,'
      '    tb_ordem_servico.os_hr_prevista,'
      '    tb_ordem_servico.os_dt_entrega,'
      '    tb_ordem_servico.os_hr_entrega,'
      '    tb_ordem_servico.os_valor_total,'
      '    tb_ordem_servico.os_valor_comissao'
      'from tb_ordem_servico'
      'where '
      '   ('
      '      (tb_ordem_servico.os_empresa = :os_empresa)'
      '   and '
      '      (tb_ordem_servico.os_tecnico = :os_tecnico)'
      '   and'
      '     (tb_ordem_servico.os_status = '#39'E'#39')'
      '   )'
      ' order by tb_ordem_servico.os_id')
    Left = 232
    Top = 264
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OS_TECNICO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRel_Comissao_Tecnico_OSOS_ID: TIntegerField
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Comissao_Tecnico_OSOS_DT_EMISSAO: TDateField
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object fdqryRel_Comissao_Tecnico_OSOS_DT_PREVISTA: TDateField
      FieldName = 'OS_DT_PREVISTA'
      Origin = 'OS_DT_PREVISTA'
    end
    object fdqryRel_Comissao_Tecnico_OSOS_HR_PREVISTA: TTimeField
      FieldName = 'OS_HR_PREVISTA'
      Origin = 'OS_HR_PREVISTA'
    end
    object fdqryRel_Comissao_Tecnico_OSOS_DT_ENTREGA: TDateField
      FieldName = 'OS_DT_ENTREGA'
      Origin = 'OS_DT_ENTREGA'
    end
    object fdqryRel_Comissao_Tecnico_OSOS_HR_ENTREGA: TTimeField
      FieldName = 'OS_HR_ENTREGA'
      Origin = 'OS_HR_ENTREGA'
    end
    object fdqryRel_Comissao_Tecnico_OSOS_VALOR_TOTAL: TBCDField
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Comissao_Tecnico_OSOS_VALOR_COMISSAO: TBCDField
      FieldName = 'OS_VALOR_COMISSAO'
      Origin = 'OS_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
  end
end
