object DMTecnico: TDMTecnico
  OldCreateOrder = False
  Height = 468
  Width = 804
  object fdtrnsTecnico: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 57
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
    Left = 65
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
    Left = 193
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
    Left = 65
    Top = 154
  end
  object dsTB_TECNICO: TDataSource
    DataSet = fdqryTB_TECNICO
    Left = 193
    Top = 154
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
    Left = 329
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
    Left = 329
    Top = 154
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
    Left = 65
    Top = 207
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
    Left = 65
    Top = 259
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
  object frxdbREL_COMISSAO_SINTETICO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_TECNICO_SINTETICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_ID=PEV_ID'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_SUB_TOTAL=PEV_SUB_TOTAL'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'PEV_VALOR_COMISSAO=PEV_VALOR_COMISSAO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'PEV_FORMA_PAGAMENTO=PEV_FORMA_PAGAMENTO'
      'PEV_DT_FATURAMENTO=PEV_DT_FATURAMENTO'
      'PEV_STATUS=PEV_STATUS'
      'NOP_DESCRICAO=NOP_DESCRICAO'
      'PEV_VALOR_DESCONTO=PEV_VALOR_DESCONTO'
      'PEV_VALOR_ACRESCIMO=PEV_VALOR_ACRESCIMO'
      'CLIG_DESCRICAO=CLIG_DESCRICAO'
      'PEV_NATUREZA_OPERACAO=PEV_NATUREZA_OPERACAO'
      'PEV_QUEBRA=PEV_QUEBRA'
      'PEV_TIT_QUEBRA=PEV_TIT_QUEBRA'
      'PEV_EMPRESA=PEV_EMPRESA'
      'PEV_SALDO_FLEX=PEV_SALDO_FLEX'
      'TBP_DESCRICAO=TBP_DESCRICAO')
    DataSet = fdqryRel_Comissao_Sintetico
    BCDToCurrency = False
    Left = 545
    Top = 154
  end
  object frxdbREL_COMISSAO_ANALITICO: TfrxDBDataset
    UserName = 'frxDBDatasetREL_TECNICO_ANALITICO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PEV_ID=PEV_ID'
      'PEV_DT_EMISSAO=PEV_DT_EMISSAO'
      'PEV_SUB_TOTAL=PEV_SUB_TOTAL'
      'PEV_VALOR_TOTAL=PEV_VALOR_TOTAL'
      'PEV_VALOR_COMISSAO=PEV_VALOR_COMISSAO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'VDR_RSOCIAL_NOME=VDR_RSOCIAL_NOME'
      'FPG_DESCRICAO=FPG_DESCRICAO'
      'PEV_CLIENTE=PEV_CLIENTE'
      'PEV_VENDEDOR=PEV_VENDEDOR'
      'PEV_FORMA_PAGAMENTO=PEV_FORMA_PAGAMENTO'
      'PEV_DT_FATURAMENTO=PEV_DT_FATURAMENTO'
      'PEV_STATUS=PEV_STATUS'
      'NOP_DESCRICAO=NOP_DESCRICAO'
      'PEV_VALOR_DESCONTO=PEV_VALOR_DESCONTO'
      'PEV_VALOR_ACRESCIMO=PEV_VALOR_ACRESCIMO'
      'CLIG_DESCRICAO=CLIG_DESCRICAO'
      'PEV_NATUREZA_OPERACAO=PEV_NATUREZA_OPERACAO'
      'PEV_QUEBRA=PEV_QUEBRA'
      'PEV_TIT_QUEBRA=PEV_TIT_QUEBRA'
      'PEV_EMPRESA=PEV_EMPRESA'
      'PEV_SALDO_FLEX=PEV_SALDO_FLEX'
      'TBP_DESCRICAO=TBP_DESCRICAO')
    DataSet = fdqryRel_Comissao_Tecnico_OS
    BCDToCurrency = False
    Left = 545
    Top = 258
  end
  object frxREL_COMISSAO_TEC: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45169.545272453700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    Left = 545
    Top = 310
    Datasets = <
      item
        DataSet = frxdbREL_COMISSAO_ANALITICO
        DataSetName = 'frxDBDatasetREL_TECNICO_ANALITICO'
      end
      item
        DataSet = frxdbREL_COMISSAO_SINTETICO
        DataSetName = 'frxDBDatasetREL_TECNICO_SINTETICO'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vTipo'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelComissaoTecnicoSintetico: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintIfEmpty = False
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 20.787401570000000000
        Top = 366.614410000000000000
        Width = 755.906000000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Top = 1.889763779999953000
          Width = 446.179344760000000000
          Height = 17.007874015748000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 680.315400000000000000
          Top = 1.889763779999953000
          Width = 75.590600000000000000
          Height = 17.007874015748000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 60.472431180000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo8: TfrxMemoView
          Top = 1.889763779999999000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Comiss'#227'o por Recebimento Parmasoft')
          ParentFont = False
        end
        object vDescFiltro: TfrxMemoView
          Top = 28.724409450000000000
          Width = 374.173470000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 393.512060000000000000
          Top = 1.889763779999999000
          Width = 359.055350000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Sintetico: TfrxMasterData
        FillType = ftBrush
        Height = 22.677165350000000000
        Top = 238.110390000000000000
        Width = 755.906000000000000000
        DataSetName = 'frxDBDatasetComissaoParmasoft'
        PrintIfDetailEmpty = True
        RowCount = 0
        object mmoLinhaRec: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 206.763713620000000000
          Top = 2.889778430000007000
          Width = 396.850418110000000000
          Height = 17.007874020000000000
          DataField = 'CLI_RSOCIAL_NOME'
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."CLI_RSOCIAL_NOME"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 681.866564020000000000
          Top = 2.889778430000007000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'VALOR_COMISSAO'
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."VALOR_COMISSAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 606.761904760000000000
          Top = 2.889778430000007000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataField = 'RIT_VALOR'
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."RIT_VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 0.761904760000000000
          Top = 2.889775979999996000
          Width = 79.370130000000000000
          Height = 17.007874020000000000
          DataField = 'REC_ID'
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."REC_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 144.196970000000000000
          Top = 3.099566669999973000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'CLI_ID'
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."CLI_ID"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 81.857142860000000000
          Top = 2.889775979999996000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          DataField = 'RIT_DT_ACAO'
          DataSetName = 'frxDBDatasetComissaoParmasoft'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."RIT_DT_ACAO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Cabeçalho: TfrxGroupHeader
        FillType = ftBrush
        Height = 76.724409448818910000
        Top = 139.842610000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBDatasetComissaoParmasoft."VDR_FANTASIA_APELIDO"'
        StartNewPage = True
        object Memo33: TfrxMemoView
          Top = 31.149660000000010000
          Width = 755.906000000000000000
          Height = 45.354333150000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Fill.BackColor = clMoneyGreen
          GapY = 3.000000000000000000
          Memo.UTF8W = (
            'Listagem de Recebimentos')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Top = 55.716589129999990000
          Width = 755.906000000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 206.763713620000000000
          Top = 55.716589129999990000
          Width = 396.850418110000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 681.866564020000000000
          Top = 55.716589129999990000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Comiss'#227'o')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 606.761904760000000000
          Top = 55.716589129999990000
          Width = 73.700787400000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Recebido')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 0.761904760000000000
          Top = 55.716589129999990000
          Width = 79.370130000000000000
          Height = 20.787404020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Rec.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 81.857142860000000000
          Top = 55.716589129999990000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Rcbto')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 144.196970000000000000
          Top = 55.716589129999990000
          Width = 60.472480000000000000
          Height = 20.787404020000000000
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Align = baWidth
          Width = 755.906000000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          Fill.BackColor = clInfoBk
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetComissaoParmasoft."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
      end
      object Rodape_Recebimentos: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 283.464750000000000000
        Width = 755.906000000000000000
        object Memo7: TfrxMemoView
          Left = 0.761904760000000000
          Top = 2.779530000000022000
          Width = 75.590568270000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Qtde: [COUNT(Sintetico)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo9: TfrxMemoView
          Left = 681.866564020000000000
          Top = 2.779530000000022000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetComissaoParmasoft."VALOR_COMISSAO">,Sintetico)' +
              ']')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 606.761904760000000000
          Top = 2.779530000000022000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSetName = 'frxDBDatasetComissaoRecLista'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetComissaoParmasoft."RIT_VALOR">,Sintetico)]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 534.165740000000000000
          Top = 2.779530000000022000
          Width = 73.700787400000000000
          Height = 17.007874020000000000
          DataSetName = 'frxDBDatasetComissaoRecLista'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdqryRel_Comissao_Sintetico: TFDQuery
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
    Left = 545
    Top = 104
    ParamData = <
      item
        Name = 'OS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object IntegerField1: TIntegerField
      FieldName = 'OS_TECNICO'
      Origin = 'OS_TECNICO'
    end
    object StringField1: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_NOME'
      Origin = 'TEC_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object BCDField1: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'TEC_COMISSAO_PERC'
      Origin = 'TEC_COMISSAO_PERC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object BCDField2: TBCDField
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
    object BCDField3: TBCDField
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
    object IntegerField2: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_OS'
      Origin = 'QTDE_OS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
  end
  object fdqryRel_Comissao_Analitico: TFDQuery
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
    Left = 545
    Top = 207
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
    object IntegerField3: TIntegerField
      FieldName = 'OS_ID'
      Origin = 'OS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object DateField1: TDateField
      FieldName = 'OS_DT_EMISSAO'
      Origin = 'OS_DT_EMISSAO'
    end
    object DateField2: TDateField
      FieldName = 'OS_DT_PREVISTA'
      Origin = 'OS_DT_PREVISTA'
    end
    object TimeField1: TTimeField
      FieldName = 'OS_HR_PREVISTA'
      Origin = 'OS_HR_PREVISTA'
    end
    object DateField3: TDateField
      FieldName = 'OS_DT_ENTREGA'
      Origin = 'OS_DT_ENTREGA'
    end
    object TimeField2: TTimeField
      FieldName = 'OS_HR_ENTREGA'
      Origin = 'OS_HR_ENTREGA'
    end
    object BCDField4: TBCDField
      FieldName = 'OS_VALOR_TOTAL'
      Origin = 'OS_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object BCDField5: TBCDField
      FieldName = 'OS_VALOR_COMISSAO'
      Origin = 'OS_VALOR_COMISSAO'
      Precision = 18
      Size = 2
    end
  end
end
