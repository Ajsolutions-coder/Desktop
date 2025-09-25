object DMCartaoCredito: TDMCartaoCredito
  Height = 733
  Width = 826
  object fdqryTB_CARTAO_CREDITO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCartaoCredito
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    *'
      'from tb_cartao_credito'
      'where '
      '   ('
      '      (tb_cartao_credito.cc_id = :cc_id)'
      '   )')
    Left = 264
    Top = 64
    ParamData = <
      item
        Name = 'CC_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CARTAO_CREDITOCC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CC_ID'
      Origin = 'CC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARTAO_CREDITOCC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CC_EMPRESA'
      Origin = 'CC_EMPRESA'
    end
    object fdqryTB_CARTAO_CREDITOCC_INTEGRACAO: TIntegerField
      DisplayLabel = 'Integra'#231#227'o'
      FieldName = 'CC_INTEGRACAO'
      Origin = 'CC_INTEGRACAO'
    end
    object fdqryTB_CARTAO_CREDITOCC_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'CC_CNPJ'
      Origin = 'CC_CNPJ'
      Size = 14
    end
    object fdqryTB_CARTAO_CREDITOCC_BANDEIRA: TStringField
      DisplayLabel = 'Bandeira'
      FieldName = 'CC_BANDEIRA'
      Origin = 'CC_BANDEIRA'
      Size = 2
    end
    object fdqryTB_CARTAO_CREDITOCC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CC_STATUS'
      Origin = 'CC_STATUS'
      Size = 1
    end
    object fdqryTB_CARTAO_CREDITOCC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CC_DESCRICAO'
      Origin = 'CC_DESCRICAO'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITOCC_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'CC_PLANO_CONTAS'
      Origin = 'CC_PLANO_CONTAS'
    end
    object fdqryTB_CARTAO_CREDITOCC_CONTA_DESPESA: TIntegerField
      DisplayLabel = 'Plano de Conta Despesas'
      FieldName = 'CC_CONTA_DESPESA'
      Origin = 'CC_CONTA_DESPESA'
    end
    object fdqryTB_CARTAO_CREDITOCC_PESSOA: TIntegerField
      DisplayLabel = 'Adm. Cart'#227'o'
      FieldName = 'CC_PESSOA'
      Origin = 'CC_PESSOA'
    end
  end
  object fdtrnsCartaoCredito: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 88
    Top = 8
  end
  object dsTB_CARTAO_CREDITO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CARTAO_CREDITO
    Left = 264
    Top = 112
  end
  object fdqryPESQUISA_CARTAO_CREDITO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCartaoCredito
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_cartao_credito.*,'
      '   case tb_cartao_credito.cc_bandeira when '#39'01'#39' then '#39'01=Visa'#39
      
        '                                      when '#39'02'#39' then '#39'02=Masterc' +
        'ard'#39
      
        '                                      when '#39'03'#39' then '#39'03=America' +
        'n Express'#39
      
        '                                      when '#39'04'#39' then '#39'04=Sorocre' +
        'd'#39
      
        '                                      when '#39'05'#39' then '#39'05=Diners ' +
        'Club'#39
      '                                      when '#39'06'#39' then '#39'06=Elo'#39
      
        '                                      when '#39'07'#39' then '#39'07=Hiperca' +
        'rd'#39
      '                                      when '#39'08'#39' then '#39'08=Aura'#39
      '    end as bandeira,'
      '    case tb_cartao_credito.cc_integracao when 1 then '#39'1-TEF'#39
      '                                         when 2 then '#39'2-POS'#39
      '    end as integracao'
      'from tb_cartao_credito'
      'where (tb_cartao_credito.cc_status <> '#39'I'#39')'
      'order by tb_cartao_credito.cc_descricao')
    Left = 432
    Top = 64
    object fdqryPESQUISA_CARTAO_CREDITOCC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CC_ID'
      Origin = 'CC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CARTAO_CREDITOCC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CC_DESCRICAO'
      Origin = 'CC_DESCRICAO'
      Size = 50
    end
    object fdqryPESQUISA_CARTAO_CREDITOCC_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'CC_CNPJ'
      Origin = 'CC_CNPJ'
      Size = 14
    end
    object fdqryPESQUISA_CARTAO_CREDITOCC_BANDEIRA: TStringField
      DisplayLabel = 'Bandeira'
      FieldName = 'CC_BANDEIRA'
      Origin = 'CC_BANDEIRA'
      Visible = False
      Size = 2
    end
    object fdqryPESQUISA_CARTAO_CREDITOCC_INTEGRACAO: TIntegerField
      DisplayLabel = 'Integra'#231#227'o'
      FieldName = 'CC_INTEGRACAO'
      Origin = 'CC_INTEGRACAO'
      Visible = False
    end
    object fdqryPESQUISA_CARTAO_CREDITOCC_EMPRESA: TIntegerField
      FieldName = 'CC_EMPRESA'
      Origin = 'CC_EMPRESA'
      Visible = False
    end
    object fdqryPESQUISA_CARTAO_CREDITOCC_STATUS: TStringField
      FieldName = 'CC_STATUS'
      Origin = 'CC_STATUS'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_CARTAO_CREDITOBANDEIRA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bandeira'
      DisplayWidth = 20
      FieldName = 'BANDEIRA'
      Origin = 'BANDEIRA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 19
    end
    object fdqryPESQUISA_CARTAO_CREDITOINTEGRACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Integra'#231#227'o'
      DisplayWidth = 10
      FieldName = 'INTEGRACAO'
      Origin = 'INTEGRACAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 5
    end
  end
  object dsPESQUISA_CARTAO_CREDITO: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CARTAO_CREDITO
    Left = 432
    Top = 112
  end
  object fdqryLISTA_CARTAO_CREDITO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCartaoCredito
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_cartao_credito.*,'
      '    tb_plano_conta.plc_codigo,'
      '    tb_plano_conta.plc_descricao,'
      '    tb_bandeira_cartao.ban_descricao,'
      '    tb_pessoa.pes_rsocial_nome'
      'from tb_cartao_credito'
      
        '   left outer join tb_pessoa on (tb_cartao_credito.cc_pessoa = t' +
        'b_pessoa.pes_id)'
      
        '   left outer join tb_plano_conta on (tb_cartao_credito.cc_plano' +
        '_contas = tb_plano_conta.plc_id)'
      
        '   left outer join tb_bandeira_cartao on (tb_cartao_credito.cc_b' +
        'andeira = tb_bandeira_cartao.ban_codigo)'
      'order by tb_cartao_credito.cc_descricao')
    Left = 96
    Top = 63
    object fdqryLISTA_CARTAO_CREDITOCC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CC_ID'
      Origin = 'CC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARTAO_CREDITOCC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CC_EMPRESA'
      Origin = 'CC_EMPRESA'
    end
    object fdqryLISTA_CARTAO_CREDITOCC_INTEGRACAO: TIntegerField
      DisplayLabel = 'Integra'#231#227'o'
      FieldName = 'CC_INTEGRACAO'
      Origin = 'CC_INTEGRACAO'
    end
    object fdqryLISTA_CARTAO_CREDITOCC_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'CC_CNPJ'
      Origin = 'CC_CNPJ'
      Size = 14
    end
    object fdqryLISTA_CARTAO_CREDITOCC_BANDEIRA: TStringField
      DisplayLabel = 'Bandeira'
      FieldName = 'CC_BANDEIRA'
      Origin = 'CC_BANDEIRA'
      Size = 2
    end
    object fdqryLISTA_CARTAO_CREDITOCC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CC_STATUS'
      Origin = 'CC_STATUS'
      Size = 1
    end
    object fdqryLISTA_CARTAO_CREDITOCC_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'CC_PLANO_CONTAS'
      Origin = 'CC_PLANO_CONTAS'
    end
    object fdqryLISTA_CARTAO_CREDITOCC_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CC_DESCRICAO'
      Origin = 'CC_DESCRICAO'
      Size = 50
    end
    object fdqryLISTA_CARTAO_CREDITOPLC_CODIGO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Plano Contas'
      FieldName = 'PLC_CODIGO'
      Origin = 'PLC_CODIGO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_CARTAO_CREDITOPLC_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Plano de Contas'
      FieldName = 'PLC_DESCRICAO'
      Origin = 'PLC_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_CARTAO_CREDITOCC_PESSOA: TIntegerField
      DisplayLabel = 'Adm. Cart'#227'o'
      FieldName = 'CC_PESSOA'
      Origin = 'CC_PESSOA'
    end
    object fdqryLISTA_CARTAO_CREDITOCC_CONTA_DESPESA: TIntegerField
      DisplayLabel = 'Conta Despesas'
      FieldName = 'CC_CONTA_DESPESA'
      Origin = 'CC_CONTA_DESPESA'
    end
    object fdqryLISTA_CARTAO_CREDITOPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Adm. Cart'#227'o'
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CARTAO_CREDITOBAN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bandeira'
      FieldName = 'BAN_DESCRICAO'
      Origin = 'BAN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CARTAO_CREDITO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CARTAO_CREDITO
    Left = 96
    Top = 111
  end
  object fdmtbRECEBIMENTO: TFDMemTable
    Active = True
    FieldOptions.UpdatePersistent = True
    IndexFieldNames = 'REC_SEQ'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 96
    Top = 170
    object fdmtbRECEBIMENTOREC_SEQ: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'REC_SEQ'
    end
    object fdmtbRECEBIMENTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vecimento'
      FieldName = 'REC_DT_VENCIMENTO'
    end
    object fdmtbRECEBIMENTOREC_VALOR: TCurrencyField
      DisplayLabel = 'Valor'
      FieldName = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbRECEBIMENTOREC_DIAS: TIntegerField
      DisplayLabel = 'Dias'
      FieldName = 'REC_DIAS'
    end
    object fdmtbRECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
    end
  end
  object dsRECEBIMENTO: TDataSource
    DataSet = fdmtbRECEBIMENTO
    Left = 98
    Top = 218
  end
  object fdqryTB_CARTAO_CREDITO_TX: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCartaoCredito
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_cartao_credito_tx.ctx_cartao,'
      '    tb_cartao_credito_tx.ctx_seq,'
      '    tb_cartao_credito_tx.ctx_parcela_ini,'
      '    tb_cartao_credito_tx.ctx_parcela_fim,'
      '    tb_cartao_credito_tx.ctx_tx_debito,'
      '    tb_cartao_credito_tx.ctx_tx_credito,'
      '   tb_cartao_credito_tx.ctx_bandeira'
      'from tb_cartao_credito_tx'
      'where '
      '   ('
      '      (tb_cartao_credito_tx.ctx_cartao = :ctx_cartao)'
      '    and'
      '      (tb_cartao_credito_tx.ctx_seq = :ctx_seq)'
      '   )'
      
        'order by tb_cartao_credito_tx.ctx_parcela_ini, tb_cartao_credito' +
        '_tx.ctx_seq')
    Left = 256
    Top = 168
    ParamData = <
      item
        Name = 'CTX_CARTAO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTX_SEQ'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CARTAO_CREDITO_TXCTX_CARTAO: TIntegerField
      DisplayLabel = 'Cart'#227'o'
      FieldName = 'CTX_CARTAO'
      Origin = 'CTX_CARTAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARTAO_CREDITO_TXCTX_SEQ: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTX_SEQ'
      Origin = 'CTX_SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARTAO_CREDITO_TXCTX_PARCELA_INI: TIntegerField
      DisplayLabel = 'Parcela Inicial'
      FieldName = 'CTX_PARCELA_INI'
      Origin = 'CTX_PARCELA_INI'
    end
    object fdqryTB_CARTAO_CREDITO_TXCTX_PARCELA_FIM: TIntegerField
      DisplayLabel = 'Parcela Final'
      FieldName = 'CTX_PARCELA_FIM'
      Origin = 'CTX_PARCELA_FIM'
    end
    object fdqryTB_CARTAO_CREDITO_TXCTX_TX_DEBITO: TBCDField
      DisplayLabel = 'Taxa D'#233'bito'
      FieldName = 'CTX_TX_DEBITO'
      Origin = 'CTX_TX_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARTAO_CREDITO_TXCTX_TX_CREDITO: TBCDField
      DisplayLabel = 'Taxa Cr'#233'dito'
      FieldName = 'CTX_TX_CREDITO'
      Origin = 'CTX_TX_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CARTAO_CREDITO_TXCTX_BANDEIRA: TStringField
      FieldName = 'CTX_BANDEIRA'
      Origin = 'CTX_BANDEIRA'
      Size = 2
    end
  end
  object dsTB_CARTAO_CREDITO_TX: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CARTAO_CREDITO_TX
    Left = 256
    Top = 216
  end
  object fdqryLISTA_CARTAO_CREDITO_TX: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCartaoCredito
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_cartao_credito_tx.ctx_cartao,'
      '    tb_cartao_credito_tx.ctx_seq,'
      '    tb_cartao_credito_tx.ctx_parcela_ini,'
      '    tb_cartao_credito_tx.ctx_parcela_fim,'
      '    tb_cartao_credito_tx.ctx_tx_debito,   '
      '    tb_cartao_credito_tx.ctx_tx_credito,'
      '    tb_bandeira_cartao.ban_descricao,'
      '    tb_cartao_credito_tx.ctx_bandeira'
      'from tb_cartao_credito_tx'
      
        'left outer join tb_bandeira_cartao on (tb_cartao_credito_tx.ctx_' +
        'bandeira = tb_bandeira_cartao.ban_codigo)'
      'where '
      '   ('
      '      (tb_cartao_credito_tx.ctx_cartao = :ctx_cartao)'
      '   )'
      
        'order by tb_cartao_credito_tx.ctx_parcela_ini, tb_cartao_credito' +
        '_tx.ctx_seq')
    Left = 440
    Top = 168
    ParamData = <
      item
        Name = 'CTX_CARTAO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CARTAO_CREDITO_TXCTX_CARTAO: TIntegerField
      DisplayLabel = 'Cart'#227'o'
      FieldName = 'CTX_CARTAO'
      Origin = 'CTX_CARTAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARTAO_CREDITO_TXCTX_SEQ: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTX_SEQ'
      Origin = 'CTX_SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARTAO_CREDITO_TXCTX_PARCELA_INI: TIntegerField
      DisplayLabel = 'Parcela Inicial'
      FieldName = 'CTX_PARCELA_INI'
      Origin = 'CTX_PARCELA_INI'
    end
    object fdqryLISTA_CARTAO_CREDITO_TXCTX_PARCELA_FIM: TIntegerField
      DisplayLabel = 'Parcela Final'
      FieldName = 'CTX_PARCELA_FIM'
      Origin = 'CTX_PARCELA_FIM'
    end
    object fdqryLISTA_CARTAO_CREDITO_TXCTX_TX_DEBITO: TBCDField
      DisplayLabel = 'Taxa D'#233'bito'
      FieldName = 'CTX_TX_DEBITO'
      Origin = 'CTX_TX_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARTAO_CREDITO_TXCTX_TX_CREDITO: TBCDField
      DisplayLabel = 'Taxa Cr'#233'dito'
      FieldName = 'CTX_TX_CREDITO'
      Origin = 'CTX_TX_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CARTAO_CREDITO_TXCTX_BANDEIRA: TStringField
      FieldName = 'CTX_BANDEIRA'
      Origin = 'CTX_BANDEIRA'
      Size = 2
    end
    object fdqryLISTA_CARTAO_CREDITO_TXBAN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bandeira'
      FieldName = 'BAN_DESCRICAO'
      Origin = 'BAN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CARTAO_CREDITO_TX: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CARTAO_CREDITO_TX
    Left = 440
    Top = 216
  end
  object fdqryTB_CARTAO_CREDITO_PLANILHA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCartaoCredito
    SQL.Strings = (
      'select tb_cartao_credito_planilha.*'
      'from tb_cartao_credito_planilha'
      'where'
      'tb_cartao_credito_planilha.ccp_id = :ccp_id')
    Left = 96
    Top = 296
    ParamData = <
      item
        Name = 'CCP_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CCP_ID'
      Origin = 'CCP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_TAB: TIntegerField
      DisplayLabel = #205'ndice Planilha'
      FieldName = 'CCP_TAB'
      Origin = 'CCP_TAB'
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_LINHA_TITULO: TIntegerField
      DisplayLabel = 'Linha T'#237'tulo'
      FieldName = 'CCP_LINHA_TITULO'
      Origin = 'CCP_LINHA_TITULO'
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_STATUS_BAIXA: TStringField
      DisplayLabel = 'Status Baixa'
      FieldName = 'CCP_STATUS_BAIXA'
      Origin = 'CCP_STATUS_BAIXA'
      Size = 200
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_STATUS: TStringField
      DisplayLabel = 'Coluna Status'
      FieldName = 'CCP_COL_STATUS'
      Origin = 'CCP_COL_STATUS'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_NSU: TStringField
      DisplayLabel = 'Coluna NSU'
      FieldName = 'CCP_COL_NSU'
      Origin = 'CCP_COL_NSU'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_VALOR_TOTAL: TStringField
      DisplayLabel = 'Coluna Valor Total'
      FieldName = 'CCP_COL_VALOR_TOTAL'
      Origin = 'CCP_COL_VALOR_TOTAL'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_VALOR_LIQUIDO: TStringField
      DisplayLabel = 'Coluna Valor L'#237'quido'
      FieldName = 'CCP_COL_VALOR_LIQUIDO'
      Origin = 'CCP_COL_VALOR_LIQUIDO'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_TAXA: TStringField
      FieldName = 'CCP_COL_TAXA'
      Origin = 'CCP_COL_TAXA'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_VALOR_TAXA: TStringField
      FieldName = 'CCP_COL_VALOR_TAXA'
      Origin = 'CCP_COL_VALOR_TAXA'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_AGENCIA: TStringField
      FieldName = 'CCP_COL_AGENCIA'
      Origin = 'CCP_COL_AGENCIA'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_CONTA: TStringField
      FieldName = 'CCP_COL_CONTA'
      Origin = 'CCP_COL_CONTA'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_BANCO: TStringField
      FieldName = 'CCP_COL_BANCO'
      Origin = 'CCP_COL_BANCO'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_ESTABELECIMENTO: TStringField
      FieldName = 'CCP_COL_ESTABELECIMENTO'
      Origin = 'CCP_COL_ESTABELECIMENTO'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_DT_VENDA: TStringField
      DisplayLabel = 'Coluna Dt Venda'
      FieldName = 'CCP_COL_DT_VENDA'
      Origin = 'CCP_COL_DT_VENDA'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_DT_PAGTO: TStringField
      DisplayLabel = 'Coluna Dt Pagto'
      FieldName = 'CCP_COL_DT_PAGTO'
      Origin = 'CCP_COL_DT_PAGTO'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_BANDEIRA: TStringField
      DisplayLabel = 'Coluna Bandeira'
      FieldName = 'CCP_COL_BANDEIRA'
      Origin = 'CCP_COL_BANDEIRA'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_FORMAPAGTO: TStringField
      DisplayLabel = 'Coluna Forma Pagto'
      FieldName = 'CCP_COL_FORMAPAGTO'
      Origin = 'CCP_COL_FORMAPAGTO'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_PARCELA: TStringField
      DisplayLabel = 'Coluna Parcela'
      FieldName = 'CCP_COL_PARCELA'
      Origin = 'CCP_COL_PARCELA'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_COL_QTDE_PARCELAS: TStringField
      DisplayLabel = 'Coluna Qtde Parcelas'
      FieldName = 'CCP_COL_QTDE_PARCELAS'
      Origin = 'CCP_COL_QTDE_PARCELAS'
      Size = 50
    end
    object fdqryTB_CARTAO_CREDITO_PLANILHACCP_CAMPO_ID: TStringField
      DisplayLabel = 'Campo Identificador'
      FieldName = 'CCP_CAMPO_ID'
      Origin = 'CCP_CAMPO_ID'
      Size = 30
    end
  end
  object dsTB_CARTAO_CREDITO_PLANILHA: TDataSource
    DataSet = fdqryTB_CARTAO_CREDITO_PLANILHA
    Left = 96
    Top = 344
  end
  object fdqryTB_CARTAO_CRED_ESTABELECIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCartaoCredito
    SQL.Strings = (
      'select '
      '      tb_cartao_cred_estabelecimento.*'
      'from tb_cartao_cred_estabelecimento'
      'where '
      'tb_cartao_cred_estabelecimento.cce_id = :cce_id'
      'and'
      'tb_cartao_cred_estabelecimento.cce_empresa = :cce_empresa'
      '')
    Left = 328
    Top = 400
    ParamData = <
      item
        Name = 'CCE_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CCE_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_CARTAO_CRED_ESTABELECIMENTOCCE_ID: TIntegerField
      FieldName = 'CCE_ID'
      Origin = 'CCE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARTAO_CRED_ESTABELECIMENTOCCE_EMPRESA: TIntegerField
      FieldName = 'CCE_EMPRESA'
      Origin = 'CCE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CARTAO_CRED_ESTABELECIMENTOCCE_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo Estabelecimento'
      FieldName = 'CCE_CODIGO'
      Origin = 'CCE_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 50
    end
  end
  object dsTB_CARTAO_CRED_ESTABELECIMENTO: TDataSource
    DataSet = fdqryTB_CARTAO_CRED_ESTABELECIMENTO
    Left = 328
    Top = 448
  end
  object fdqryLISTA_CARTAO_CRED_ESTABELECIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCartaoCredito
    SQL.Strings = (
      'select '
      '      tb_cartao_cred_estabelecimento.*,'
      '    tb_empresa.emp_fantasia'
      'from tb_cartao_cred_estabelecimento'
      
        '   inner join tb_empresa on (tb_cartao_cred_estabelecimento.cce_' +
        'empresa = tb_empresa.emp_id)'
      'where '
      'tb_cartao_cred_estabelecimento.cce_id = :cce_id')
    Left = 328
    Top = 296
    ParamData = <
      item
        Name = 'CCE_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CARTAO_CRED_ESTABELECIMENTOCCE_ID: TIntegerField
      FieldName = 'CCE_ID'
      Origin = 'CCE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARTAO_CRED_ESTABELECIMENTOCCE_EMPRESA: TIntegerField
      FieldName = 'CCE_EMPRESA'
      Origin = 'CCE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CARTAO_CRED_ESTABELECIMENTOCCE_CODIGO: TStringField
      DisplayLabel = 'C'#243'digo Estabelecimento'
      FieldName = 'CCE_CODIGO'
      Origin = 'CCE_CODIGO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 50
    end
    object fdqryLISTA_CARTAO_CRED_ESTABELECIMENTOEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Empresa'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_CARTAO_CRED_ESTABELECIMENTO: TDataSource
    DataSet = fdqryLISTA_CARTAO_CRED_ESTABELECIMENTO
    Left = 328
    Top = 344
  end
  object fdmtbPLANILHA: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 528
    Top = 311
    object fdmtbPLANILHASTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 50
    end
    object fdmtbPLANILHANSU: TStringField
      FieldName = 'NSU'
      Size = 50
    end
    object fdmtbPLANILHAVALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPLANILHAVALOR_LIQUIDO: TCurrencyField
      DisplayLabel = 'Valor L'#237'quido'
      FieldName = 'VALOR_LIQUIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPLANILHATAXA: TCurrencyField
      DisplayLabel = 'Taxa(%)'
      FieldName = 'TAXA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPLANILHAVALOR_TAXA: TCurrencyField
      DisplayLabel = 'Valor Taxa'
      FieldName = 'VALOR_TAXA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbPLANILHAAGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Size = 10
    end
    object fdmtbPLANILHACONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Size = 10
    end
    object fdmtbPLANILHABANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'BANCO'
      Size = 50
    end
    object fdmtbPLANILHAESTABELECIMENTO: TStringField
      DisplayLabel = 'Estabelecimento'
      FieldName = 'ESTABELECIMENTO'
      Size = 50
    end
    object fdmtbPLANILHADT_VENDA: TDateField
      DisplayLabel = 'Data Venda'
      FieldName = 'DT_VENDA'
    end
    object fdmtbPLANILHADT_PAGTO: TDateField
      DisplayLabel = 'Data Pagto'
      FieldName = 'DT_PAGTO'
    end
    object fdmtbPLANILHABANDEIRA: TStringField
      DisplayLabel = 'Bandeira'
      FieldName = 'BANDEIRA'
      Size = 50
    end
    object fdmtbPLANILHAFORMA_PAGTO: TStringField
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'FORMA_PAGTO'
      Size = 50
    end
    object fdmtbPLANILHAPARCELA: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'PARCELA'
    end
    object fdmtbPLANILHANR_PARCELAS: TIntegerField
      DisplayLabel = 'Nr. Parcelas'
      FieldName = 'NR_PARCELAS'
    end
    object fdmtbPLANILHAEMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'EMPRESA'
    end
    object fdmtbPLANILHARECEBIMENTO: TIntegerField
      DisplayLabel = 'Recebimento'
      FieldName = 'RECEBIMENTO'
    end
    object fdmtbPLANILHADOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'DOCUMENTO'
      Size = 50
    end
    object fdmtbPLANILHACLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIENTE'
    end
    object fdmtbPLANILHANOME_CLIENTE: TStringField
      DisplayLabel = 'Nome / Raz'#227'o Social'
      FieldName = 'NOME_CLIENTE'
      Size = 100
    end
    object fdmtbPLANILHANOME_EMPRESA: TStringField
      DisplayLabel = 'Nome Empresa'
      FieldName = 'NOME_EMPRESA'
      Size = 100
    end
    object fdmtbPLANILHAVINCULO: TStringField
      DisplayLabel = 'V'#237'nculo'
      FieldName = 'VINCULO'
    end
    object fdmtbPLANILHASTATUS_REC: TStringField
      DisplayLabel = 'Status Rec.'
      FieldName = 'STATUS_REC'
    end
    object fdmtbPLANILHATIPO_REC: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO_REC'
    end
    object fdmtbPLANILHABAIXAR: TStringField
      DisplayLabel = 'Baixar'
      FieldName = 'BAIXAR'
    end
    object fdmtbPLANILHAVALOR_REC: TCurrencyField
      FieldName = 'VALOR_REC'
    end
  end
  object dsPLANILHA: TDataSource
    DataSet = fdmtbPLANILHA
    Left = 528
    Top = 360
  end
end
