object DMRepresentada: TDMRepresentada
  Height = 542
  Width = 726
  object fdtrnsRepresentada: TFDTransaction
    Options.AutoStop = False
    Connection = DMBase.fdconBase
    Left = 96
    Top = 16
  end
  object fdqryLISTA_REPRESENTADA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRepresentada
    SQL.Strings = (
      'SELECT tb_representada.*,'
      '       tb_cidade.cid_nome,'
      '       tb_estado.est_sigla'
      'FROM tb_representada'
      
        '  LEFT OUTER JOIN tb_cidade ON tb_cidade.cid_id = tb_representad' +
        'a.rep_cidade'
      
        '  LEFT OUTER JOIN tb_estado ON tb_cidade.cid_estado = tb_estado.' +
        'est_id'
      'WHERE tb_representada.rep_empresa = :rep_empresa'
      'ORDER BY tb_representada.rep_rsocial_nome;')
    Left = 96
    Top = 64
    ParamData = <
      item
        Name = 'REP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_REPRESENTADAREP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'REP_EMPRESA'
      Origin = 'REP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REPRESENTADAREP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REP_ID'
      Origin = 'REP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REPRESENTADAREP_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'REP_TIPO_PESSOA'
      Origin = 'REP_TIPO_PESSOA'
      Size = 1
    end
    object fdqryLISTA_REPRESENTADAREP_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'REP_RSOCIAL_NOME'
      Origin = 'REP_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_REPRESENTADAREP_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'REP_FANTASIA_APELIDO'
      Origin = 'REP_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryLISTA_REPRESENTADAREP_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'REP_CNPJ_CPF'
      Origin = 'REP_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_REPRESENTADAREP_IE_RG: TStringField
      DisplayLabel = 'Insc. Estadual'
      FieldName = 'REP_IE_RG'
      Origin = 'REP_IE_RG'
      Size = 18
    end
    object fdqryLISTA_REPRESENTADAREP_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'REP_ENDERECO'
      Origin = 'REP_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_REPRESENTADAREP_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'REP_COMPLEMENTO'
      Origin = 'REP_COMPLEMENTO'
    end
    object fdqryLISTA_REPRESENTADAREP_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'REP_NUMERO'
      Origin = 'REP_NUMERO'
      Size = 10
    end
    object fdqryLISTA_REPRESENTADAREP_BAIRRO: TStringField
      FieldName = 'REP_BAIRRO'
      Origin = 'REP_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_REPRESENTADAREP_CIDADE: TIntegerField
      DisplayLabel = 'Cod. Cidade'
      FieldName = 'REP_CIDADE'
      Origin = 'REP_CIDADE'
    end
    object fdqryLISTA_REPRESENTADAREP_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'REP_CEP'
      Origin = 'REP_CEP'
      Size = 10
    end
    object fdqryLISTA_REPRESENTADAREP_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'REP_TELEFONE'
      Origin = 'REP_TELEFONE'
    end
    object fdqryLISTA_REPRESENTADAREP_FAX: TStringField
      DisplayLabel = 'Fax'
      FieldName = 'REP_FAX'
      Origin = 'REP_FAX'
    end
    object fdqryLISTA_REPRESENTADAREP_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'REP_CELULAR'
      Origin = 'REP_CELULAR'
    end
    object fdqryLISTA_REPRESENTADAREP_EMAIL: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'REP_EMAIL'
      Origin = 'REP_EMAIL'
      Size = 50
    end
    object fdqryLISTA_REPRESENTADAREP_CONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'REP_CONTATO'
      Origin = 'REP_CONTATO'
      Size = 50
    end
    object fdqryLISTA_REPRESENTADAREP_DT_CADASTRO: TDateField
      DisplayLabel = 'Dt. Cadastro'
      FieldName = 'REP_DT_CADASTRO'
      Origin = 'REP_DT_CADASTRO'
    end
    object fdqryLISTA_REPRESENTADAREP_DT_INSTITUICAO: TDateField
      DisplayLabel = 'Dt. Institui'#231#227'o'
      FieldName = 'REP_DT_INSTITUICAO'
      Origin = 'REP_DT_INSTITUICAO'
    end
    object fdqryLISTA_REPRESENTADAREP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REP_STATUS'
      Origin = 'REP_STATUS'
      Size = 1
    end
    object fdqryLISTA_REPRESENTADACID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_REPRESENTADAEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Estado'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object fdqryTB_REPRESENTADA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRepresentada
    SQL.Strings = (
      'select *'
      'from tb_representada'
      'where '
      '   ('
      '      (tb_representada.rep_empresa = :rep_empresa)'
      '   and '
      '      (tb_representada.rep_id = :rep_id)'
      '   )')
    Left = 282
    Top = 64
    ParamData = <
      item
        Name = 'REP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_REPRESENTADAREP_EMPRESA: TIntegerField
      FieldName = 'REP_EMPRESA'
      Origin = 'REP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REPRESENTADAREP_ID: TIntegerField
      FieldName = 'REP_ID'
      Origin = 'REP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_REPRESENTADAREP_TIPO_PESSOA: TStringField
      FieldName = 'REP_TIPO_PESSOA'
      Origin = 'REP_TIPO_PESSOA'
      Size = 1
    end
    object fdqryTB_REPRESENTADAREP_RSOCIAL_NOME: TStringField
      FieldName = 'REP_RSOCIAL_NOME'
      Origin = 'REP_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryTB_REPRESENTADAREP_FANTASIA_APELIDO: TStringField
      FieldName = 'REP_FANTASIA_APELIDO'
      Origin = 'REP_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryTB_REPRESENTADAREP_CNPJ_CPF: TStringField
      FieldName = 'REP_CNPJ_CPF'
      Origin = 'REP_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_REPRESENTADAREP_IE_RG: TStringField
      FieldName = 'REP_IE_RG'
      Origin = 'REP_IE_RG'
      Size = 18
    end
    object fdqryTB_REPRESENTADAREP_ENDERECO: TStringField
      FieldName = 'REP_ENDERECO'
      Origin = 'REP_ENDERECO'
      Size = 100
    end
    object fdqryTB_REPRESENTADAREP_COMPLEMENTO: TStringField
      FieldName = 'REP_COMPLEMENTO'
      Origin = 'REP_COMPLEMENTO'
    end
    object fdqryTB_REPRESENTADAREP_NUMERO: TStringField
      FieldName = 'REP_NUMERO'
      Origin = 'REP_NUMERO'
      Size = 10
    end
    object fdqryTB_REPRESENTADAREP_BAIRRO: TStringField
      FieldName = 'REP_BAIRRO'
      Origin = 'REP_BAIRRO'
      Size = 50
    end
    object fdqryTB_REPRESENTADAREP_CIDADE: TIntegerField
      FieldName = 'REP_CIDADE'
      Origin = 'REP_CIDADE'
    end
    object fdqryTB_REPRESENTADAREP_CEP: TStringField
      FieldName = 'REP_CEP'
      Origin = 'REP_CEP'
      Size = 10
    end
    object fdqryTB_REPRESENTADAREP_TELEFONE: TStringField
      FieldName = 'REP_TELEFONE'
      Origin = 'REP_TELEFONE'
    end
    object fdqryTB_REPRESENTADAREP_FAX: TStringField
      FieldName = 'REP_FAX'
      Origin = 'REP_FAX'
    end
    object fdqryTB_REPRESENTADAREP_CELULAR: TStringField
      FieldName = 'REP_CELULAR'
      Origin = 'REP_CELULAR'
    end
    object fdqryTB_REPRESENTADAREP_EMAIL: TStringField
      FieldName = 'REP_EMAIL'
      Origin = 'REP_EMAIL'
      Size = 50
    end
    object fdqryTB_REPRESENTADAREP_CONTATO: TStringField
      FieldName = 'REP_CONTATO'
      Origin = 'REP_CONTATO'
      Size = 50
    end
    object fdqryTB_REPRESENTADAREP_OBSERVACAO: TStringField
      FieldName = 'REP_OBSERVACAO'
      Origin = 'REP_OBSERVACAO'
      Size = 2000
    end
    object fdqryTB_REPRESENTADAREP_DT_CADASTRO: TDateField
      FieldName = 'REP_DT_CADASTRO'
      Origin = 'REP_DT_CADASTRO'
    end
    object fdqryTB_REPRESENTADAREP_DT_INSTITUICAO: TDateField
      FieldName = 'REP_DT_INSTITUICAO'
      Origin = 'REP_DT_INSTITUICAO'
    end
    object fdqryTB_REPRESENTADAREP_STATUS: TStringField
      FieldName = 'REP_STATUS'
      Origin = 'REP_STATUS'
      Size = 1
    end
    object fdqryTB_REPRESENTADAREP_COMISSAO_FATURAMENTO: TBCDField
      FieldName = 'REP_COMISSAO_FATURAMENTO'
      Origin = 'REP_COMISSAO_FATURAMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REPRESENTADAREP_COMISSAO_RECEBIMENTO: TBCDField
      FieldName = 'REP_COMISSAO_RECEBIMENTO'
      Origin = 'REP_COMISSAO_RECEBIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_REPRESENTADAREP_COMISSAO_IPI: TStringField
      FieldName = 'REP_COMISSAO_IPI'
      Origin = 'REP_COMISSAO_IPI'
      Size = 1
    end
    object fdqryTB_REPRESENTADAREP_PRAZO_ENTREGA: TIntegerField
      FieldName = 'REP_PRAZO_ENTREGA'
      Origin = 'REP_PRAZO_ENTREGA'
    end
    object fdqryTB_REPRESENTADAREP_BANCO: TStringField
      FieldName = 'REP_BANCO'
      Origin = 'REP_BANCO'
      Size = 10
    end
    object fdqryTB_REPRESENTADAREP_AGENCIA: TStringField
      FieldName = 'REP_AGENCIA'
      Origin = 'REP_AGENCIA'
      Size = 10
    end
    object fdqryTB_REPRESENTADAREP_NUMERO_CONTA: TStringField
      FieldName = 'REP_NUMERO_CONTA'
      Origin = 'REP_NUMERO_CONTA'
      Size = 15
    end
    object fdqryTB_REPRESENTADAREP_TITULAR_CONTA: TStringField
      FieldName = 'REP_TITULAR_CONTA'
      Origin = 'REP_TITULAR_CONTA'
      Size = 255
    end
    object fdqryTB_REPRESENTADAREP_INSC_MUNICIPAL: TStringField
      FieldName = 'REP_INSC_MUNICIPAL'
      Origin = 'REP_INSC_MUNICIPAL'
      Size = 18
    end
    object fdqryTB_REPRESENTADAREP_TELEFONE2: TStringField
      FieldName = 'REP_TELEFONE2'
      Origin = 'REP_TELEFONE2'
    end
    object fdqryTB_REPRESENTADAREP_COMERCIALIZACAO: TStringField
      FieldName = 'REP_COMERCIALIZACAO'
      Origin = 'REP_COMERCIALIZACAO'
      Size = 2000
    end
    object fdqryTB_REPRESENTADAREP_PLANO_CONTAS: TIntegerField
      FieldName = 'REP_PLANO_CONTAS'
      Origin = 'REP_PLANO_CONTAS'
    end
  end
  object fdqryPESQUISA_REPRESENTADA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRepresentada
    SQL.Strings = (
      'select '
      '    tb_representada.rep_id,'
      '    tb_representada.rep_rsocial_nome,'
      
        '    coalesce (tb_representada.rep_fantasia_apelido, tb_represent' +
        'ada.rep_rsocial_nome) as rep_fantasia_apelido,'
      '    tb_representada.rep_cnpj_cpf,'
      '    tb_representada.rep_ie_rg'
      'from tb_representada'
      'where '
      '   ('
      '      (tb_representada.rep_empresa = :rep_empresa)'
      '   and'
      '      (tb_representada.rep_status = '#39'A'#39' )'
      '   )'
      'order by tb_representada.rep_rsocial_nome')
    Left = 440
    Top = 78
    ParamData = <
      item
        Name = 'REP_EMPRESA'
        ParamType = ptInput
      end>
    object fdqryPESQUISA_REPRESENTADAREP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REP_ID'
      Origin = 'REP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_REPRESENTADAREP_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      DisplayWidth = 40
      FieldName = 'REP_RSOCIAL_NOME'
      Origin = 'REP_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_REPRESENTADAREP_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia'
      DisplayWidth = 40
      FieldName = 'REP_FANTASIA_APELIDO'
      Origin = 'REP_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_REPRESENTADAREP_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'REP_CNPJ_CPF'
      Origin = 'REP_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_REPRESENTADAREP_IE_RG: TStringField
      DisplayLabel = 'Insc. Est.'
      DisplayWidth = 20
      FieldName = 'REP_IE_RG'
      Origin = 'REP_IE_RG'
      Size = 18
    end
  end
  object dsLISTA_REPRESENTADA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REPRESENTADA
    Left = 96
    Top = 115
  end
  object dsTB_REPRESENTADA: TDataSource
    DataSet = fdqryTB_REPRESENTADA
    Left = 282
    Top = 115
  end
  object dsPESQUISA_REPRESENTADA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_REPRESENTADA
    Left = 440
    Top = 129
  end
  object dsTB_BORDERO_REC: TDataSource
    DataSet = fdqryTB_BORDERO_REC
    Left = 99
    Top = 351
  end
  object fdqryTB_BORDERO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRepresentada
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento.bdr_empresa,'
      '    tb_bordero_recebimento.bdr_id,'
      '    tb_bordero_recebimento.bdr_cliente,'
      '    tb_bordero_recebimento.bdr_dt_lancamento,'
      '    tb_bordero_recebimento.bdr_dt_emissao,'
      '    tb_bordero_recebimento.bdr_quantidade_cheque,'
      '    tb_bordero_recebimento.bdr_valor_cheque,'
      '    tb_bordero_recebimento.bdr_quantidade_recebimento,'
      '    tb_bordero_recebimento.bdr_valor_recebimento,'
      '    tb_bordero_recebimento.bdr_quantidade_credito,'
      '    tb_bordero_recebimento.bdr_valor_credito,'
      '    tb_bordero_recebimento.bdr_quantidade_juros,'
      '    tb_bordero_recebimento.bdr_valor_juros,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_gera_credito,'
      '    tb_bordero_recebimento.bdr_status,'
      '    tb_bordero_recebimento.bdr_caixa,'
      '    tb_bordero_recebimento.bdr_conta,'
      '    tb_bordero_recebimento.bdr_ecf'
      'from tb_bordero_recebimento'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and'
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )')
    Left = 99
    Top = 303
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_RECBDR_EMPRESA: TIntegerField
      FieldName = 'BDR_EMPRESA'
      Origin = 'BDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RECBDR_ID: TIntegerField
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RECBDR_CLIENTE: TIntegerField
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_RECBDR_DT_EMISSAO: TDateField
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CHEQUE'
      Origin = 'BDR_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField
      FieldName = 'BDR_VALOR_CHEQUE'
      Origin = 'BDR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDR_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIMENTO'
      Origin = 'BDR_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CREDITO'
      Origin = 'BDR_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_CREDITO: TBCDField
      FieldName = 'BDR_VALOR_CREDITO'
      Origin = 'BDR_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDR_QUANTIDADE_JUROS'
      Origin = 'BDR_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_JUROS: TBCDField
      FieldName = 'BDR_VALOR_JUROS'
      Origin = 'BDR_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_USUARIO: TIntegerField
      FieldName = 'BDR_USUARIO'
      Origin = 'BDR_USUARIO'
    end
    object fdqryTB_BORDERO_RECBDR_STATUS: TStringField
      FieldName = 'BDR_STATUS'
      Origin = 'BDR_STATUS'
      Required = True
      Size = 1
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_CREDITO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_CREDITO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_JUROS: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_JUROS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_CHEQUE: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_RECEBER: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBER'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECBDR_GERA_CREDITO: TStringField
      DisplayLabel = 'Gera Cr'#233'dito'
      FieldName = 'BDR_GERA_CREDITO'
      Origin = 'BDR_GERA_CREDITO'
      Size = 1
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField
      FieldName = 'BDR_VALOR_MOV_BANCARIA'
      Origin = 'BDR_VALOR_MOV_BANCARIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA: TCurrencyField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECBDR_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'BDR_CAIXA'
      Origin = 'BDR_CAIXA'
    end
    object fdqryTB_BORDERO_RECBDR_CONTA: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'BDR_CONTA'
      Origin = 'BDR_CONTA'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC: TCurrencyField
      DisplayLabel = 'Multa Recebida'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MULTA_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS: TCurrencyField
      DisplayLabel = 'Mora Juros'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO: TCurrencyField
      DisplayLabel = 'Valor Desconto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC: TCurrencyField
      DisplayLabel = 'Valor Juros REce'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_JUROS_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO: TCurrencyField
      DisplayLabel = 'Desconto Concedido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO_CONCEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECBDR_ECF: TIntegerField
      FieldName = 'BDR_ECF'
      Origin = 'BDR_ECF'
    end
  end
  object fdqryLISTA_REC_BAIXADO: TFDQuery
    OnCalcFields = fdqryLISTA_REC_BAIXADOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRepresentada
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_aberto,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      '    tb_recebimento.rec_valor_juros,'
      '    tb_recebimento.rec_cobrar_juros,'
      '    tb_recebimento.rec_dias_atraso,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_va' +
        'lor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, ' +
        '0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) as VALOR_DOCU' +
        'MENTO,'
      
        '     ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_receb' +
        'imento.rec_valor_desc_cartao, 0) - coalesce(tb_recebimento.rec_v' +
        'alor_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo,' +
        ' 0) + coalesce(tb_recebimento.rec_valor_juros, 0) ) -'
      
        '    (select coalesce(valor_aberto, 0) from sp_rec_aberto(tb_rece' +
        'bimento.rec_empresa, tb_recebimento.rec_id, current_date)) as VA' +
        'LOR_PAGO,'
      
        '    ((select coalesce(valor_juros, 0) from sp_rec_juros_aberto(t' +
        'b_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))' +
        ') as VALOR_JUROS,'
      '    (select first 1 tb_recebimento_item.rit_dt_acao'
      '    from tb_recebimento_item'
      '    where '
      
        '          (tb_recebimento_item.rit_empresa = tb_recebimento.rec_' +
        'empresa)'
      '       and '
      
        '          (tb_recebimento_item.rit_recebimento = tb_recebimento.' +
        'rec_id)'
      '       and'
      '          (tb_recebimento_item.rit_acao = '#39'RC'#39')'
      
        '     order by tb_recebimento_item.rit_sequencial desc) as Data_U' +
        'lt_Rec   '
      'from tb_recebimento'
      '   where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      
        '      ((tb_recebimento.rec_status = '#39'BX'#39') or (tb_recebimento.rec' +
        '_status = '#39'PB'#39'))'
      '   and '
      '      (tb_recebimento.rec_representada = :rec_representada)'
      '   )'
      'order by tb_recebimento.rec_id desc')
    Left = 259
    Top = 188
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_REPRESENTADA'
        ParamType = ptInput
      end>
    object fdqryLISTA_REC_BAIXADOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_BAIXADOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_BAIXADOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_REC_BAIXADOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_REC_BAIXADOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_REC_BAIXADOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOVALOR_PAGO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Recebido'
      FieldName = 'VALOR_PAGO'
      Origin = 'VALOR_PAGO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOVALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'VALOR_JUROS'
      Origin = 'VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOREC_VALOR_JUROS: TBCDField
      DisplayLabel = 'Valor Juros'
      FieldName = 'REC_VALOR_JUROS'
      Origin = 'REC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_BAIXADOFC_VALOR_PAGO: TCurrencyField
      DisplayLabel = 'Valor Pago'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_BAIXADOFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_BAIXADOREC_DIAS_ATRASO: TIntegerField
      DisplayLabel = 'Atraso'
      FieldName = 'REC_DIAS_ATRASO'
      Origin = 'REC_DIAS_ATRASO'
    end
    object fdqryLISTA_REC_BAIXADODATA_ULT_REC: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Pag'
      FieldName = 'DATA_ULT_REC'
      Origin = 'DATA_ULT_REC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REC_BAIXADOREC_COBRAR_JUROS: TStringField
      DisplayLabel = 'C. Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_REC_BAIXADOFC_DIAS_ATRASO: TIntegerField
      DisplayLabel = 'Atraso'
      FieldKind = fkInternalCalc
      FieldName = 'FC_DIAS_ATRASO'
    end
    object fdqryLISTA_REC_BAIXADOREC_ABERTO: TStringField
      DisplayLabel = 'Aberto'
      FieldName = 'REC_ABERTO'
      Origin = 'REC_ABERTO'
      Size = 1
    end
    object fdqryLISTA_REC_BAIXADOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_REC_BAIXADO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REC_BAIXADO
    Left = 259
    Top = 237
  end
  object fdqryLISTA_REC_ABERTO: TFDQuery
    OnCalcFields = fdqryLISTA_REC_ABERTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRepresentada
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_selecionado,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      
        '    coalesce(tb_recebimento.rec_cobrar_juros, '#39'N'#39') as rec_cobrar' +
        '_juros,'
      '    tb_recebimento.rec_multa,'
      '    tb_recebimento.rec_valor_multa,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_acrescimo,'
      '    tb_recebimento.rec_dias_carencia,'
      
        '    cast(tb_recebimento.rec_observacao as varchar(1000)) as rec_' +
        'observacao,'
      '    (coalesce(tb_recebimento.rec_valor, 0) - '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0)'
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0)'
      '     /* + coalesce(tb_recebimento.rec_valor_juros, 0) */'
      '    ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      
        '    ((select coalesce(valor_juros, 0) from sp_rec_juros_aberto(t' +
        'b_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))' +
        ') as VALOR_JUROS,'
      
        '    (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_re' +
        'cebimento.rec_dt_vencimento))) as DIAS_ATRASO,    '
      '    (coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0)'
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento,'
      '                    tb_recebimento.rec_valor_multa +'
      
        '                    (select coalesce(valor_juros, 0) from sp_rec' +
        '_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id,' +
        ' current_date)), 0), 0)'
      '    ) as VALOR_TOTAL,'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO,'
      ''
      
        '    ((select coalesce(valor_aberto, 0) from sp_recebimento_abert' +
        'o(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_dat' +
        'e)) -'
      
        '    coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and curre' +
        'nt_date > tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor_multa +'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)),' +
        ' 0), 0)) as VALOR_DOC_ABERTO,'
      
        '    ((select coalesce(valor_aberto, 0) from sp_recebimento_abert' +
        'o(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_dat' +
        'e))'
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0)'
      '    ) VALOR_DOC_TOTAL'
      'from tb_recebimento'
      '   where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      
        '      ((tb_recebimento.rec_status = '#39'AB'#39') or (tb_recebimento.rec' +
        '_status = '#39'PB'#39') or (tb_recebimento.rec_status = '#39'PC'#39') or (tb_rec' +
        'ebimento.rec_status = '#39'BL'#39'))'
      '   and '
      '      (tb_recebimento.rec_representada = :rec_representada)'
      '   )'
      'order by tb_recebimento.rec_dt_vencimento ')
    Left = 104
    Top = 188
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_REPRESENTADA'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryLISTA_REC_ABERTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ABERTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ABERTOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_REC_ABERTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_REC_ABERTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_REC_ABERTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'VALOR_JUROS'
      Origin = 'VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS: TStringField
      DisplayLabel = 'C. Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_REC_ABERTODIAS_ATRASO: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO: TCurrencyField
      DisplayLabel = 'Valor Aberto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOFC_REC_VALOR: TCurrencyField
      DisplayLabel = 'Valor Doc.'
      FieldKind = fkInternalCalc
      FieldName = 'FC_REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_ABERTOREC_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_REC_ABERTOREC_MULTA: TBCDField
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_MULTA: TBCDField
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_ACRESCIMO: TBCDField
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_DIAS_CARENCIA: TIntegerField
      FieldName = 'REC_DIAS_CARENCIA'
      Origin = 'REC_DIAS_CARENCIA'
    end
    object fdqryLISTA_REC_ABERTOREC_OBSERVACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1000
    end
    object fdqryLISTA_REC_ABERTOVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOC_ABERTO'
      Origin = 'VALOR_DOC_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_DOC_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOC_TOTAL'
      Origin = 'VALOR_DOC_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_REC_ABERTO: TDataSource
    DataSet = fdqryLISTA_REC_ABERTO
    Left = 104
    Top = 237
  end
  object fdqryCLIENTE_CONFIG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRepresentada
    SQL.Strings = (
      'select *'
      'from tb_cliente_config'
      'where '
      '   ('
      '      (tb_cliente_config.clic_empresa = :clic_empresa)'
      '   )')
    Left = 438
    Top = 195
    ParamData = <
      item
        Name = 'CLIC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryCLIENTE_CONFIGCLIC_EMPRESA: TIntegerField
      FieldName = 'CLIC_EMPRESA'
      Origin = 'CLIC_EMPRESA'
    end
    object fdqryCLIENTE_CONFIGCLIC_TIPO_IMPRESSAO: TStringField
      FieldName = 'CLIC_TIPO_IMPRESSAO'
      Origin = 'CLIC_TIPO_IMPRESSAO'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'CLIC_ARQUIVO_IMPRESSAO'
      Origin = 'CLIC_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryCLIENTE_CONFIGCLIC_MOSTRAR_PREVIEW: TStringField
      FieldName = 'CLIC_MOSTRAR_PREVIEW'
      Origin = 'CLIC_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_MOSTRAR_IMP: TStringField
      FieldName = 'CLIC_MOSTRAR_IMP'
      Origin = 'CLIC_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_IMP_CUPOM: TStringField
      FieldName = 'CLIC_IMP_CUPOM'
      Origin = 'CLIC_IMP_CUPOM'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_IMP_ORCAMENTO: TStringField
      FieldName = 'CLIC_IMP_ORCAMENTO'
      Origin = 'CLIC_IMP_ORCAMENTO'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_IMP_PEDIDO_VENDA: TStringField
      FieldName = 'CLIC_IMP_PEDIDO_VENDA'
      Origin = 'CLIC_IMP_PEDIDO_VENDA'
      Size = 1
    end
    object fdqryCLIENTE_CONFIGCLIC_VALIDAR_CAMPOS: TStringField
      FieldName = 'CLIC_VALIDAR_CAMPOS'
      Origin = 'CLIC_VALIDAR_CAMPOS'
      Size = 1
    end
  end
  object dsCLIENTE_CONFIG: TDataSource
    AutoEdit = False
    DataSet = fdqryCLIENTE_CONFIG
    Left = 438
    Top = 245
  end
end
