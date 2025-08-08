object DMPermissoesECF: TDMPermissoesECF
  OldCreateOrder = False
  Height = 361
  Width = 398
  object fdtrnsPermissoesECF: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryLISTA_PERMISSOES_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPermissoesECF
    SQL.Strings = (
      'select '
      '    tb_ecf_permissoes.per_empresa,'
      '    tb_ecf_permissoes.per_id,'
      '    tb_ecf_permissoes.per_status,'
      '    tb_ecf_permissoes.per_data_cadastro,'
      '    tb_ecf_permissoes.per_abrir_gaveta,'
      '    tb_ecf_permissoes.per_cancelar_item,'
      '    tb_ecf_permissoes.per_cancelar_cupom,'
      '    tb_ecf_permissoes.per_desconto_item,'
      '    tb_ecf_permissoes.per_desconto_cupom,'
      '    tb_ecf_permissoes.per_fechamento_caixa,'
      '    tb_ecf_permissoes.per_leitura_x,'
      '    tb_ecf_permissoes.per_memoria_fiscal,'
      '    tb_ecf_permissoes.per_reducao_z,'
      '    tb_ecf_permissoes.per_sangria,'
      '    tb_ecf_permissoes.per_suprimento,'
      '    tb_ecf_permissoes.per_sair_sistema,'
      '    tb_usuario.usu_nome'
      'from tb_ecf_permissoes'
      
        '   left outer join tb_usuario on (tb_ecf_permissoes.per_id = tb_' +
        'usuario.usu_id)'
      'where '
      '   ('
      '      (tb_ecf_permissoes.per_empresa = :per_empresa)'
      '   )'
      'order by tb_usuario.usu_nome')
    Left = 80
    Top = 88
    ParamData = <
      item
        Name = 'PER_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PERMISSOES_ECFPER_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PER_STATUS'
      Origin = 'PER_STATUS'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PER_ID'
      Origin = 'PER_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PERMISSOES_ECFUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PERMISSOES_ECFPER_DATA_CADASTRO: TDateField
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'PER_DATA_CADASTRO'
      Origin = 'PER_DATA_CADASTRO'
    end
    object fdqryLISTA_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField
      DisplayLabel = 'Abrir Gaveta'
      FieldName = 'PER_ABRIR_GAVETA'
      Origin = 'PER_ABRIR_GAVETA'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField
      DisplayLabel = 'Cancelar Cupom'
      FieldName = 'PER_CANCELAR_CUPOM'
      Origin = 'PER_CANCELAR_CUPOM'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField
      DisplayLabel = 'Cancelar Item'
      FieldName = 'PER_CANCELAR_ITEM'
      Origin = 'PER_CANCELAR_ITEM'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField
      DisplayLabel = 'Desconto Item'
      FieldName = 'PER_DESCONTO_ITEM'
      Origin = 'PER_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField
      DisplayLabel = 'Cancelar Cupom'
      FieldName = 'PER_DESCONTO_CUPOM'
      Origin = 'PER_DESCONTO_CUPOM'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField
      DisplayLabel = 'Fechamento Caixa'
      FieldName = 'PER_FECHAMENTO_CAIXA'
      Origin = 'PER_FECHAMENTO_CAIXA'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_LEITURA_X: TStringField
      DisplayLabel = 'Leitura X'
      FieldName = 'PER_LEITURA_X'
      Origin = 'PER_LEITURA_X'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField
      DisplayLabel = 'Mem'#243'ria Fiscal'
      FieldName = 'PER_MEMORIA_FISCAL'
      Origin = 'PER_MEMORIA_FISCAL'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_REDUCAO_Z: TStringField
      DisplayLabel = 'Redu'#231#227'o Z'
      FieldName = 'PER_REDUCAO_Z'
      Origin = 'PER_REDUCAO_Z'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_SANGRIA: TStringField
      DisplayLabel = 'Sangria'
      FieldName = 'PER_SANGRIA'
      Origin = 'PER_SANGRIA'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_SUPRIMENTO: TStringField
      DisplayLabel = 'Suprimento'
      FieldName = 'PER_SUPRIMENTO'
      Origin = 'PER_SUPRIMENTO'
      Size = 1
    end
    object fdqryLISTA_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField
      DisplayLabel = 'Sair'
      FieldName = 'PER_SAIR_SISTEMA'
      Origin = 'PER_SAIR_SISTEMA'
      Size = 1
    end
  end
  object dsLISTA__PERMISSOES_ECF: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PERMISSOES_ECF
    Left = 80
    Top = 144
  end
  object dsTB_PERMISSOES_ECF: TDataSource
    DataSet = fdqryTB_PERMISSOES_ECF
    Left = 240
    Top = 144
  end
  object fdqryTB_PERMISSOES_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPermissoesECF
    SQL.Strings = (
      'select '
      '    tb_ecf_permissoes.per_empresa,'
      '    tb_ecf_permissoes.per_id,'
      '    tb_ecf_permissoes.per_status,'
      '    tb_ecf_permissoes.per_data_cadastro,'
      '    tb_ecf_permissoes.per_abrir_gaveta,'
      '    tb_ecf_permissoes.per_cancelar_item,'
      '    tb_ecf_permissoes.per_cancelar_cupom,'
      '    tb_ecf_permissoes.per_desconto_item,'
      '    tb_ecf_permissoes.per_desconto_cupom,'
      '    tb_ecf_permissoes.per_fechamento_caixa,'
      '    tb_ecf_permissoes.per_leitura_x,'
      '    tb_ecf_permissoes.per_memoria_fiscal,'
      '    tb_ecf_permissoes.per_reducao_z,'
      '    tb_ecf_permissoes.per_sangria,'
      '    tb_ecf_permissoes.per_suprimento,'
      '    tb_ecf_permissoes.per_sair_sistema,'
      '    tb_ecf_permissoes.per_senha'
      'from tb_ecf_permissoes'
      'where '
      '   ('
      '      (tb_ecf_permissoes.per_empresa = :per_empresa)'
      '   and '
      '      (tb_ecf_permissoes.per_id = :per_id)'
      '   )')
    Left = 240
    Top = 88
    ParamData = <
      item
        Name = 'PER_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PER_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PERMISSOES_ECFPER_EMPRESA: TIntegerField
      FieldName = 'PER_EMPRESA'
      Origin = 'PER_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_ID: TIntegerField
      FieldName = 'PER_ID'
      Origin = 'PER_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_STATUS: TStringField
      FieldName = 'PER_STATUS'
      Origin = 'PER_STATUS'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DATA_CADASTRO: TDateField
      FieldName = 'PER_DATA_CADASTRO'
      Origin = 'PER_DATA_CADASTRO'
    end
    object fdqryTB_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField
      FieldName = 'PER_ABRIR_GAVETA'
      Origin = 'PER_ABRIR_GAVETA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField
      FieldName = 'PER_CANCELAR_ITEM'
      Origin = 'PER_CANCELAR_ITEM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField
      FieldName = 'PER_CANCELAR_CUPOM'
      Origin = 'PER_CANCELAR_CUPOM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField
      FieldName = 'PER_DESCONTO_ITEM'
      Origin = 'PER_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField
      FieldName = 'PER_DESCONTO_CUPOM'
      Origin = 'PER_DESCONTO_CUPOM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField
      FieldName = 'PER_FECHAMENTO_CAIXA'
      Origin = 'PER_FECHAMENTO_CAIXA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_LEITURA_X: TStringField
      FieldName = 'PER_LEITURA_X'
      Origin = 'PER_LEITURA_X'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField
      FieldName = 'PER_MEMORIA_FISCAL'
      Origin = 'PER_MEMORIA_FISCAL'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_REDUCAO_Z: TStringField
      FieldName = 'PER_REDUCAO_Z'
      Origin = 'PER_REDUCAO_Z'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SANGRIA: TStringField
      FieldName = 'PER_SANGRIA'
      Origin = 'PER_SANGRIA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SUPRIMENTO: TStringField
      FieldName = 'PER_SUPRIMENTO'
      Origin = 'PER_SUPRIMENTO'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SENHA: TStringField
      FieldName = 'PER_SENHA'
      Origin = 'PER_SENHA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField
      FieldName = 'PER_SAIR_SISTEMA'
      Origin = 'PER_SAIR_SISTEMA'
      Size = 1
    end
  end
end
