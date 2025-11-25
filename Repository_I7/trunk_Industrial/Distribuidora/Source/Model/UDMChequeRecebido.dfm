object DMChequeRecebido: TDMChequeRecebido
  OldCreateOrder = False
  Height = 423
  Width = 606
  object fdtrnsChequeRecebido: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 56
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeRecebido
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cheque_recebido.chr_fechamento,'
      '    tb_cheque_recebido.chr_cmc7,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cheque_recebido.chr_caixa, '
      '    tb_caixa.cax_descricao,'
      '    tb_cheque_emitente.emt_cnpj_cpf,'
      '    tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido   '
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and'
      
        '                                         (tb_cheque_recebido.chr' +
        '_numero_agencia = tb_cheque_emitente.emt_agencia) and'
      
        '                                         (tb_cheque_recebido.chr' +
        '_numero_conta = tb_cheque_emitente.emt_conta)'
      
        '   left outer join tb_caixa on (tb_cheque_recebido.chr_empresa =' +
        ' tb_caixa.cax_empresa) and (tb_cheque_recebido.chr_caixa = tb_ca' +
        'ixa.cax_id)   '
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '    and'
      '      (tb_cheque_recebido.chr_dt_emissao = :chr_dt_emissao)'
      '   )'
      'order by tb_cheque_recebido.chr_id desc')
    Left = 88
    Top = 136
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd.Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'N'#250'mero Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TITULAR: TStringField
      DisplayLabel = 'Titular'
      FieldName = 'CHR_TITULAR'
      Origin = 'CHR_TITULAR'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_USUARIO: TIntegerField
      FieldName = 'CHR_USUARIO'
      Origin = 'CHR_USUARIO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'CHR_DT_LANCAMENTO'
      Origin = 'CHR_DT_LANCAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ORIGEM: TStringField
      FieldName = 'CHR_ORIGEM'
      Origin = 'CHR_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID_ORIGEM: TIntegerField
      FieldName = 'CHR_ID_ORIGEM'
      Origin = 'CHR_ID_ORIGEM'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SELECIONADO: TStringField
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BORDERO_DEPOSITO: TIntegerField
      FieldName = 'CHR_BORDERO_DEPOSITO'
      Origin = 'CHR_BORDERO_DEPOSITO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BORDERO_PAGAMENTO: TIntegerField
      FieldName = 'CHR_BORDERO_PAGAMENTO'
      Origin = 'CHR_BORDERO_PAGAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_FECHAMENTO: TIntegerField
      DisplayLabel = 'Fechamento'
      FieldName = 'CHR_FECHAMENTO'
      Origin = 'CHR_FECHAMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_CMC7: TStringField
      FieldName = 'CHR_CMC7'
      Origin = 'CHR_CMC7'
      Size = 34
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_CNPJ_CPF'
      Origin = 'EMT_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryTB_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeRecebido
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_observacao,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cheque_recebido.chr_cmc7,'
      '    tb_cheque_recebido.chr_caixa,'
      '    tb_cheque_recebido.chr_conta_credito,'
      '    tb_cheque_recebido.chr_conta_debito,'
      '    tb_cheque_recebido.chr_sistema,'
      '    tb_cheque_recebido.chr_plano_contas'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_id = :chr_id)'
      '   )')
    Left = 264
    Top = 136
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_TITULAR: TStringField
      DisplayLabel = 'Titular'
      FieldName = 'CHR_TITULAR'
      Origin = 'CHR_TITULAR'
      Size = 30
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor Cheque'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Data Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Vencimento Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CHR_USUARIO'
      Origin = 'CHR_USUARIO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Lan'#231'amento'
      FieldName = 'CHR_DT_LANCAMENTO'
      Origin = 'CHR_DT_LANCAMENTO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'CHR_ORIGEM'
      Origin = 'CHR_ORIGEM'
      Size = 30
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_ID_ORIGEM: TIntegerField
      DisplayLabel = 'C'#243'digo Origem '
      FieldName = 'CHR_ID_ORIGEM'
      Origin = 'CHR_ID_ORIGEM'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_BORDERO_PAGAMENTO: TIntegerField
      DisplayLabel = 'Border'#244' Pagamento'
      FieldName = 'CHR_BORDERO_PAGAMENTO'
      Origin = 'CHR_BORDERO_PAGAMENTO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_SELECIONADO: TStringField
      DisplayLabel = 'Selecionado'
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      Visible = False
      Size = 1
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CHR_OBSERVACAO'
      Origin = 'CHR_OBSERVACAO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_BORDERO_DEPOSITO: TIntegerField
      DisplayLabel = 'Border'#244' Deposito'
      FieldName = 'CHR_BORDERO_DEPOSITO'
      Origin = 'CHR_BORDERO_DEPOSITO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_CMC7: TStringField
      DisplayLabel = 'CMC7'
      FieldName = 'CHR_CMC7'
      Origin = 'CHR_CMC7'
      Size = 34
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_CREDITO: TIntegerField
      DisplayLabel = 'Conta Cr'#233'dito'
      FieldName = 'CHR_CONTA_CREDITO'
      Origin = 'CHR_CONTA_CREDITO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_CONTA_DEBITO: TIntegerField
      DisplayLabel = 'Conta D'#233'bito'
      FieldName = 'CHR_CONTA_DEBITO'
      Origin = 'CHR_CONTA_DEBITO'
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_SISTEMA: TStringField
      FieldName = 'CHR_SISTEMA'
      Origin = 'CHR_SISTEMA'
      Size = 1
    end
    object fdqryTB_CHEQUE_RECEBIDOCHR_PLANO_CONTAS: TIntegerField
      FieldName = 'CHR_PLANO_CONTAS'
      Origin = 'CHR_PLANO_CONTAS'
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 89
    Top = 186
  end
  object dsTB_CHEQUE_RECEBIDO: TDataSource
    DataSet = fdqryTB_CHEQUE_RECEBIDO
    Left = 264
    Top = 186
  end
  object fdqryLISTA_CHEQUE_REC_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeRecebido
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido_item.chri_empresa,'
      '    tb_cheque_recebido_item.chri_cheque_recebido,'
      '    tb_cheque_recebido_item.chri_sequencial,'
      '    tb_cheque_recebido_item.chri_acao,'
      '    tb_cheque_recebido_item.chri_dt_acao,'
      '    tb_cheque_recebido_item.chri_historico,'
      '    tb_cheque_recebido_item.chri_dt_lancamento,'
      '    tb_cheque_recebido_item.chri_origem_movimento,'
      '    tb_cheque_recebido_item.chri_origem_numero,'
      '    tb_cheque_recebido_item.chri_usuario,'
      '    tb_usuario.usu_nome'
      'from tb_usuario'
      
        '   right outer join tb_cheque_recebido_item on (tb_usuario.usu_i' +
        'd = tb_cheque_recebido_item.chri_usuario)'
      'where '
      '   ('
      '      (tb_cheque_recebido_item.chri_empresa = :chri_empresa)'
      '   and '
      
        '      (tb_cheque_recebido_item.chri_cheque_recebido = :chri_cheq' +
        'ue_recebido)'
      '   )'
      'order by tb_cheque_recebido_item.chri_sequencial descending')
    Left = 88
    Top = 236
    ParamData = <
      item
        Name = 'CHRI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHRI_CHEQUE_RECEBIDO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_EMPRESA: TIntegerField
      FieldName = 'CHRI_EMPRESA'
      Origin = 'CHRI_EMPRESA'
      Required = True
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_CHEQUE_RECEBIDO: TIntegerField
      FieldName = 'CHRI_CHEQUE_RECEBIDO'
      Origin = 'CHRI_CHEQUE_RECEBIDO'
      Required = True
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CHRI_SEQUENCIAL'
      Origin = 'CHRI_SEQUENCIAL'
      Required = True
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_ACAO: TStringField
      DisplayLabel = 'A'#231#227'o'
      FieldName = 'CHRI_ACAO'
      Origin = 'CHRI_ACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_DT_ACAO: TDateField
      DisplayLabel = 'Data A'#231#227'o'
      FieldName = 'CHRI_DT_ACAO'
      Origin = 'CHRI_DT_ACAO'
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_HISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'CHRI_HISTORICO'
      Origin = 'CHRI_HISTORICO'
      Size = 80
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Lan'#231'amento'
      FieldName = 'CHRI_DT_LANCAMENTO'
      Origin = 'CHRI_DT_LANCAMENTO'
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_ORIGEM_MOVIMENTO: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'CHRI_ORIGEM_MOVIMENTO'
      Origin = 'CHRI_ORIGEM_MOVIMENTO'
      Required = True
      Size = 10
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_ORIGEM_NUMERO: TIntegerField
      DisplayLabel = 'C'#243'digo Origem'
      FieldName = 'CHRI_ORIGEM_NUMERO'
      Origin = 'CHRI_ORIGEM_NUMERO'
      Required = True
    end
    object fdqryLISTA_CHEQUE_REC_ITEMCHRI_USUARIO: TIntegerField
      DisplayLabel = 'C'#243'digo Usu'#225'rio'
      FieldName = 'CHRI_USUARIO'
      Origin = 'CHRI_USUARIO'
    end
    object fdqryLISTA_CHEQUE_REC_ITEMUSU_NOME: TStringField
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      Size = 80
    end
  end
  object dsLISTA_CHEQUE_REC_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_REC_ITEM
    Left = 88
    Top = 285
  end
  object fdqrySEL_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeRecebido
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_titular,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_usuario,'
      '    tb_cheque_recebido.chr_dt_lancamento,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_origem,'
      '    tb_cheque_recebido.chr_id_origem,'
      '    tb_cheque_recebido.chr_bordero_deposito,'
      '    tb_cheque_recebido.chr_bordero_pagamento,'
      '    tb_cheque_recebido.chr_selecionado,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_banco.bco_nome_banco'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      
        '   left outer join tb_banco on (tb_cheque_recebido.chr_banco = t' +
        'b_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '    and'
      '      (tb_cheque_recebido.chr_status = '#39'AB'#39')'
      '   )'
      'order by tb_cheque_recebido.chr_dt_vencimento')
    Left = 264
    Top = 236
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqrySEL_CHEQUE_RECEBIDOCHR_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'CHR_SELECIONADO'
      Origin = 'CHR_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor Cheque'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqrySEL_CHEQUE_RECEBIDOCHR_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqrySEL_CHEQUE_RECEBIDOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_CHEQUE_RECEBIDOBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsSEL_CHEQUE_RECEBIDO: TDataSource
    DataSet = fdqrySEL_CHEQUE_RECEBIDO
    Left = 265
    Top = 285
  end
  object fdqryRel_Cheque_Recebido: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeRecebido
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cliente,'
      '    case tb_cheque_recebido.chr_status when '#39'AB'#39' then '#39'ABERTO'#39
      '                                       when '#39'BX'#39' then '#39'BAIXADO'#39
      
        '                                       when '#39'CN'#39' then '#39'CANCELADO' +
        #39
      '                                       end as chr_status ,'
      
        '    case tb_cheque_recebido.chr_situacao when '#39'CR'#39' then '#39'RECEBID' +
        'O'#39
      
        '                                         when '#39'CD'#39' then '#39'DEPOSIT' +
        'ADO'#39
      
        '                                         when '#39'CP'#39' then '#39'PASSADO' +
        #39
      
        '                                         when '#39'C1'#39' then '#39'DEVOLVI' +
        'DO'#39
      
        '                                         when '#39'C2'#39' then '#39'2 DEVOL' +
        'UCAO'#39
      
        '                                         when '#39'CI'#39' then '#39'INADIPL' +
        'ENTE'#39
      
        '                                         when '#39'CN'#39' then '#39'CANCELA' +
        'DO'#39
      '                                         end as chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      
        '    (tb_cheque_recebido.chr_dt_vencimento - tb_cheque_recebido.c' +
        'hr_dt_emissao) AS PrazoCheque,'
      
        '    (select  first 1 tb_cheque_recebido_item.chri_dt_acao from t' +
        'b_cheque_recebido_item'
      
        '       where (tb_cheque_recebido_item.chri_empresa = :chr_empres' +
        'a) and'
      
        '             (tb_cheque_recebido_item.chri_cheque_recebido = tb_' +
        'cheque_recebido.chr_id) and'
      '             (tb_cheque_recebido_item.chri_acao = :chri_acao)'
      
        '             and (tb_cheque_recebido_item.chri_dt_acao between :' +
        'data_inicial and :data_final)'
      
        '       order by tb_cheque_recebido_item.chri_dt_acao desc) as Da' +
        'ta_Ultimo_Processamento,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    case :Tipo_Data when '#39'E'#39' then tb_cheque_recebido.chr_dt_emis' +
        'sao'
      
        '                    when '#39'V'#39' then tb_cheque_recebido.chr_dt_venc' +
        'imento'
      
        '                    else Cast((select  first 1 tb_cheque_recebid' +
        'o_item.chri_dt_acao from tb_cheque_recebido_item'
      
        '                          where (tb_cheque_recebido_item.chri_em' +
        'presa = :chr_empresa) and'
      
        '                                (tb_cheque_recebido_item.chri_ch' +
        'eque_recebido = tb_cheque_recebido.chr_id) and'
      
        '                                (tb_cheque_recebido_item.chri_ac' +
        'ao = :chri_acao)'
      '                                and'
      
        '                                (tb_cheque_recebido_item.chri_dt' +
        '_acao between :data_inicial and :data_final)'
      
        '                          order by tb_cheque_recebido_item.chri_' +
        'dt_acao desc) as date)'
      '                    end as chr_data_quebra,'
      '   tb_cheque_emitente.emt_cnpj_cpf,'
      '   tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and'
      
        '                                         (tb_cheque_recebido.chr' +
        '_numero_agencia = tb_cheque_emitente.emt_agencia) and'
      
        '                                         (tb_cheque_recebido.chr' +
        '_numero_conta = tb_cheque_emitente.emt_conta)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and'
      '      (tb_cheque_recebido.chr_id in (select  first 1'
      
        '                                        tb_cheque_recebido_item.' +
        'chri_cheque_recebido'
      '                                    from tb_cheque_recebido_item'
      '                                    where '
      '                                       ('
      
        '                                          (tb_cheque_recebido_it' +
        'em.chri_empresa = :chr_empresa)'
      '                                       and '
      
        '                                          (tb_cheque_recebido_it' +
        'em.chri_cheque_recebido = tb_cheque_recebido.chr_id)'
      
        '                                       and (tb_cheque_recebido_i' +
        'tem.chri_acao = :chri_acao)'
      
        '                                       and (tb_cheque_recebido_i' +
        'tem.chri_dt_acao between :data_inicial and :data_final)'
      '                                    '
      '                                       )'
      
        '                                    order by tb_cheque_recebido_' +
        'item.chri_dt_acao desc )'
      '      )'
      '   )')
    Left = 440
    Top = 24
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHRI_ACAO'
        DataType = ftString
        ParamType = ptInput
        Size = 2
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'TIPO_DATA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 2
      end>
    object fdqryRel_Cheque_RecebidoCHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRel_Cheque_RecebidoCHR_CLIENTE: TIntegerField
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryRel_Cheque_RecebidoCHR_NUMERO_CHEQUE: TStringField
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryRel_Cheque_RecebidoCHR_NUMERO_AGENCIA: TStringField
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryRel_Cheque_RecebidoCHR_NUMERO_CONTA: TStringField
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryRel_Cheque_RecebidoCHR_BANCO: TStringField
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryRel_Cheque_RecebidoCHR_VALOR_CHEQUE: TBCDField
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryRel_Cheque_RecebidoCHR_DT_EMISSAO: TDateField
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryRel_Cheque_RecebidoCHR_DT_VENCIMENTO: TDateField
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryRel_Cheque_RecebidoCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRel_Cheque_RecebidoCHR_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryRel_Cheque_RecebidoCHR_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 11
    end
    object fdqryRel_Cheque_RecebidoDATA_ULTIMO_PROCESSAMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'DATA_ULTIMO_PROCESSAMENTO'
      Origin = 'DATA_ULTIMO_PROCESSAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Cheque_RecebidoCHR_DATA_QUEBRA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_DATA_QUEBRA'
      Origin = 'CHR_DATA_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Cheque_RecebidoPRAZOCHEQUE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRAZOCHEQUE'
      Origin = 'PRAZOCHEQUE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRel_Cheque_RecebidoEMT_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_CNPJ_CPF'
      Origin = 'EMT_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryRel_Cheque_RecebidoEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object fdqryPESQUISA_CMC7: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsChequeRecebido
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_cmc7,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_cliente'
      'from tb_cheque_recebido'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_cmc7 = :chr_cmc7)'
      '   )')
    Left = 264
    Top = 21
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CHR_CMC7'
        DataType = ftString
        ParamType = ptInput
        Size = 34
      end>
    object fdqryPESQUISA_CMC7CHR_STATUS: TStringField
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryPESQUISA_CMC7CHR_SITUACAO: TStringField
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryPESQUISA_CMC7CHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CMC7CHR_CMC7: TStringField
      FieldName = 'CHR_CMC7'
      Origin = 'CHR_CMC7'
      Size = 34
    end
    object fdqryPESQUISA_CMC7CHR_BANCO: TStringField
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryPESQUISA_CMC7CHR_NUMERO_AGENCIA: TStringField
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryPESQUISA_CMC7CHR_NUMERO_CONTA: TStringField
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryPESQUISA_CMC7CHR_NUMERO_CHEQUE: TStringField
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryPESQUISA_CMC7CHR_VALOR_CHEQUE: TBCDField
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CMC7CHR_DT_EMISSAO: TDateField
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryPESQUISA_CMC7CHR_DT_VENCIMENTO: TDateField
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryPESQUISA_CMC7CHR_VENCIMENTO_ORIGINAL: TDateField
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryPESQUISA_CMC7CHR_CLIENTE: TIntegerField
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryPESQUISA_CMC7CHR_TIPO_CHEQUE: TStringField
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
  end
  object dsPESQUISA_CMC7: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CMC7
    Left = 264
    Top = 80
  end
  object frxdbdtstRel_Cheque_Recebido: TfrxDBDataset
    UserName = 'frxDBDatasetRel_Cheque_Recebido'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CHR_ID=CHR_ID'
      'CHR_CLIENTE=CHR_CLIENTE'
      'CHR_NUMERO_CHEQUE=CHR_NUMERO_CHEQUE'
      'CHR_NUMERO_AGENCIA=CHR_NUMERO_AGENCIA'
      'CHR_NUMERO_CONTA=CHR_NUMERO_CONTA'
      'CHR_BANCO=CHR_BANCO'
      'CHR_VALOR_CHEQUE=CHR_VALOR_CHEQUE'
      'CHR_DT_EMISSAO=CHR_DT_EMISSAO'
      'CHR_DT_VENCIMENTO=CHR_DT_VENCIMENTO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CHR_STATUS=CHR_STATUS'
      'CHR_SITUACAO=CHR_SITUACAO'
      'DATA_ULTIMO_PROCESSAMENTO=DATA_ULTIMO_PROCESSAMENTO'
      'CHR_DATA_QUEBRA=CHR_DATA_QUEBRA'
      'PRAZOCHEQUE=PRAZOCHEQUE'
      'EMT_CNPJ_CPF=EMT_CNPJ_CPF'
      'EMT_RSOCIAL_NOME=EMT_RSOCIAL_NOME')
    DataSet = fdqryRel_Cheque_Recebido
    BCDToCurrency = False
    Left = 440
    Top = 80
  end
  object frxrprtRel_Cheque_Recebido: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42487.688147997690000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      '  '
      'procedure vQualTituloOnBeforePrint(Sender: TfrxComponent);'
      'begin                                      '
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualTitulo.Text := '#39'Vencimento'#39 +
        ';'
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualTitulo.Text := '#39'Dt Emiss'#227'o'#39 +
        ';'
      
        '  if (<vQualQuebra> <> '#39'E'#39') and (<vQualQuebra> <> '#39'V'#39') then vQua' +
        'lTitulo.Text := '#39'Dt Vencimento'#39';                       '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualTituloQuebra.Text := '#39'Emiti' +
        'do em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Recebido."CHR_DATA_' +
        'QUEBRA">);'
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualTituloQuebra.Text := '#39'Venci' +
        'mento em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Recebido."CHR_DA' +
        'TA_QUEBRA">);'
      
        '  if (<vQualQuebra> = '#39'CD'#39') then vQualTituloQuebra.Text := '#39'Depo' +
        'sitando em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Recebido."CHR_' +
        'DATA_QUEBRA">);'
      
        '  if (<vQualQuebra> = '#39'CP'#39') then vQualTituloQuebra.Text := '#39'Pass' +
        'ado em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Recebido."CHR_DATA' +
        '_QUEBRA">);'
      
        '  if (<vQualQuebra> = '#39'C1'#39') then vQualTituloQuebra.Text := '#39'1 De' +
        'volvido em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Recebido."CHR_' +
        'DATA_QUEBRA">);'
      
        '  if (<vQualQuebra> = '#39'C2'#39') then vQualTituloQuebra.Text := '#39'2 De' +
        'volvido em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Recebido."CHR_' +
        'DATA_QUEBRA">);'
      
        '  if (<vQualQuebra> = '#39'CI'#39') then vQualTituloQuebra.Text := '#39'Inad' +
        'implente em: '#39' + DateToStr(<frxDBDatasetRel_Cheque_Recebido."CHR' +
        '_DATA_QUEBRA">);      '
      'end;'
      ''
      'procedure memoStatusOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetRel_Cheque_Recebido."CHR_DT_VENCIMENTO"> < Da' +
        'te) And ((<frxDBDatasetRel_Cheque_Recebido."CHR_STATUS"> = '#39'ABER' +
        'TO'#39')) then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      memoSituacao.Font.Color := clRed;'
      '      vQualData.Font.Color := clRed;  '
      '      memoNrCheque.Font.Color := clRed;  '
      '      memoVlrCheque.Font.Color := clRed;  '
      '      memoCliente.Font.Color := clRed;'
      '      memoPrazo.Font.Color := clRed;          '
      '    end              '
      '    else'
      '    begin'
      '      memoStatus.Font.Color := clBlack;'
      '      memoSituacao.Font.Color := clBlack;'
      '      vQualData.Font.Color := clBlack;  '
      '      memoNrCheque.Font.Color := clBlack;  '
      '      memoVlrCheque.Font.Color := clBlack;  '
      '      memoCliente.Font.Color := clBlack;'
      '      memoPrazo.Font.Color := clBlack;          '
      '    end              '
      'end;'
      ''
      'procedure vQualDataOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualData.Text := <frxDBDatasetR' +
        'el_Cheque_Recebido."CHR_DT_VENCIMENTO">;'
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualData.Text := <frxDBDatasetR' +
        'el_Cheque_Recebido."CHR_DT_EMISSAO">;            '
      
        '  if (<vQualQuebra> <> '#39'E'#39') and (<vQualQuebra> <> '#39'V'#39') then vQua' +
        'lData.Text := <frxDBDatasetRel_Cheque_Recebido."CHR_DT_VENCIMENT' +
        'O">;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 440
    Top = 136
    Datasets = <
      item
        DataSet = frxdbdtstRel_Cheque_Recebido
        DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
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
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end
      item
        Name = 'vEndEmpresa1'
        Value = Null
      end
      item
        Name = 'vEndEmpresa2'
        Value = Null
      end
      item
        Name = 'vQualQuebra'
        Value = Null
      end
      item
        Name = 'vQualTitulo'
        Value = Null
      end
      item
        Name = 'vQualData'
        Value = Null
      end
      item
        Name = 'vQualTituloQuebra'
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
    object RelChequeEmitido: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 3.000000000000000000
      BottomMargin = 3.000000000000000000
      OnBeforePrint = 'Page1OnBeforePrint'
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 396.850650000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 377.000000000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 971.339210000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cheque_Recebido
        DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataField = 'CHR_STATUS'
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Recebido."CHR_STATUS"]')
          ParentFont = False
        end
        object memoSituacao: TfrxMemoView
          Left = 76.370130000000000000
          Top = 2.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_SITUACAO'
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Recebido."CHR_SITUACAO"]')
          ParentFont = False
        end
        object memoNrCheque: TfrxMemoView
          Left = 291.685220000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_NUMERO_CHEQUE'
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Recebido."CHR_NUMERO_CHEQUE"]')
          ParentFont = False
        end
        object memoVlrCheque: TfrxMemoView
          Left = 355.055350000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_VALOR_CHEQUE'
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Recebido."CHR_VALOR_CHEQUE"]')
          ParentFont = False
        end
        object memoCliente: TfrxMemoView
          Left = 434.425480000000000000
          Top = 2.000000000000000000
          Width = 333.354330710000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDatasetRel_Cheque_Recebido."CHR_CLIENTE">] - [<frxDBDatas' +
              'etRel_Cheque_Recebido."CLI_RSOCIAL_NOME">]')
          ParentFont = False
        end
        object vQualData: TfrxMemoView
          Left = 172.858380000000000000
          Top = 2.000000000000000000
          Width = 83.149591650000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'vQualDataOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'MostraData')
          ParentFont = False
        end
        object memoPrazo: TfrxMemoView
          Left = 258.685220000000000000
          Top = 2.000000000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          DataField = 'PRAZOCHEQUE'
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Recebido."PRAZOCHEQUE"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'frxDBDatasetRel_Cheque_Recebido."CHR_DATA_QUEBRA"'
        object vQualTituloQuebra: TfrxMemoView
          Left = 1.559060000000000000
          Top = 2.559060000000000000
          Width = 457.323130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TitulodaQuebra')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 351.496290000000000000
        Width = 1046.929810000000000000
        object Memo8: TfrxMemoView
          Left = 230.567100000000000000
          Top = 3.779530000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Total:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 308.819110000000000000
          Top = 3.779530000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRel_Cheque_Recebido."CHR_VALOR_CHEQUE">,Master' +
              'Data1)]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 230.567100000000000000
          Top = 3.779530000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do dia:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 308.819110000000000000
          Top = 3.779530000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRel_Cheque_Recebido."CHR_VALOR_CHEQUE">,Master' +
              'Data1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Top = 81.047310000000000000
          Width = 1047.583180000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 709.629723540000000000
          Top = 31.236215590000000000
          Width = 336.378170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 709.629723540000000000
          Top = 60.472436060000000000
          Width = 336.378170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Width = 702.992580000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.559060000000000000
          Top = 32.236240000000000000
          Width = 702.992580000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordBreak = True
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          Left = 153.519790000000000000
          Top = 64.252053940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          Left = 66.590600000000000000
          Top = 64.252053940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 709.630167800000000000
          Top = 4.000000000000000000
          Width = 336.377938110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 194.315090000000000000
          Top = 64.252010000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo6: TfrxMemoView
          Left = 1.559060000000000000
          Top = 83.047310000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 76.370130000000000000
          Top = 83.047310000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Situa'#231#227'o')
          ParentFont = False
        end
        object vQualTitulo: TfrxMemoView
          Left = 172.858380000000000000
          Top = 83.047310000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'vQualTituloOnBeforePrint'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'MostraTitulo')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 291.685220000000000000
          Top = 82.826840000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Nro Cheque')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 355.055350000000000000
          Top = 82.826840000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Cheque')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 434.425480000000000000
          Top = 82.826840000000000000
          Width = 299.338560710000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Raz'#227'o Social do Cliente')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 258.685220000000000000
          Top = 82.826840000000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Prazo')
          ParentFont = False
        end
      end
    end
  end
  object frxRelCartaAnuencia: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 45582.645245196760000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      ''
      'begin'
      ''
      'end.')
    Left = 440
    Top = 236
    Datasets = <
      item
        DataSet = frxdbdtstCartaAnuencia
        DataSetName = 'frxDBDatasetRelCartaAnuencia'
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
        Name = 'vValorExtenso'
        Value = ''
      end
      item
        Name = 'vDataDcto'
        Value = ''
      end
      item
        Name = 'vResponsavel'
        Value = ''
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
    object RelCartaAnuencia: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 1028.032160000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo12: TfrxMemoView
          Align = baWidth
          Top = 214.795300000000000000
          Width = 755.906000000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -29
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold, fsUnderline]
          HAlign = haCenter
          Memo.UTF8W = (
            'C A R T A     D E     A N U '#202' N C I A')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo1: TfrxMemoView
          Left = 73.700835000000000000
          Top = 290.787570000000000000
          Width = 608.504330000000000000
          Height = 396.850650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            
              '     Declaro para os devidos fins e na melhor forma de direito q' +
              'ue recebi do cliente [frxDBDatasetRelCartaAnuencia."EMT_RSOCIAL_' +
              'NOME"] CPF/CNPJ [frxDBDatasetRelCartaAnuencia."EMT_CNPJ_CPF"] re' +
              'ferente ao pagamento do CHEQUE N'#186' [frxDBDatasetRelCartaAnuencia.' +
              '"CHR_NUMERO_CHEQUE"]  DA AG'#202'NCIA [frxDBDatasetRelCartaAnuencia."' +
              'CHR_NUMERO_AGENCIA"]  DA CONTA [frxDBDatasetRelCartaAnuencia."CH' +
              'R_NUMERO_CONTA"] no valor de R$ [FormatFloat('#39'###,##0.00'#39', <frxD' +
              'BDatasetRelCartaAnuencia."CHR_VALOR_CHEQUE">)] [vValorExtenso]. ' +
              '                                                                ' +
              '                                           '
            ' '
            'CMC: [frxDBDatasetRelCartaAnuencia."CHR_CMC7"]'
            ''
            'E que dou quita'#231#227'o nesta data.'
            ''
            
              'Sendo assim n'#227'o me oponho '#224' respectiva baixa junto a vossos cada' +
              'stros.'
            ''
            'Sem mais,')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object Memo2: TfrxMemoView
          Align = baWidth
          Top = 790.417750000000000000
          Width = 755.906000000000000000
          Height = 215.433210000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDataDcto]'
            ''
            ''
            ''
            ''
            '___________________________________________ '
            '[vResponsavel]'
            ''
            '[vNomeEmpresa]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Picture1: TfrxPictureView
          Left = 294.803340000000000000
          Top = 5.669295000000000000
          Width = 166.299320000000000000
          Height = 79.370130000000000000
          Picture.Data = {
            0D546478536D617274496D616765FFD8FFE000104A4649460001010100600060
            0000FFDB00430002010101010102010101020202020204030202020205040403
            04060506060605060606070908060709070606080B08090A0A0A0A0A06080B0C
            0B0A0C090A0A0AFFDB004301020202020202050303050A0706070A0A0A0A0A0A
            0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A0A
            0A0A0A0A0A0A0A0A0A0A0A0AFFC00011080044009C03012200021101031101FF
            C4001F0000010501010101010100000000000000000102030405060708090A0B
            FFC400B5100002010303020403050504040000017D0102030004110512213141
            0613516107227114328191A1082342B1C11552D1F02433627282090A16171819
            1A25262728292A3435363738393A434445464748494A535455565758595A6364
            65666768696A737475767778797A838485868788898A92939495969798999AA2
            A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7
            D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F0100030101
            010101010101010000000000000102030405060708090A0BFFC400B511000201
            0204040304070504040001027700010203110405213106124151076171132232
            8108144291A1B1C109233352F0156272D10A162434E125F11718191A26272829
            2A35363738393A434445464748494A535455565758595A636465666768696A73
            7475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7A8
            A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3E4
            E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00FDFCA2
            A2BDBEB3D36D24BFD46EE2B782152D2CD348151147724F007D6BE5EFDA3BFE0B
            4DFF0004CCFD971AE2C7E237ED5BE1DBED52DFEF68BE1598EAD745BFBBB6D43A
            A9F6665AE8C3E17158B9F2508393EC937F906E7D4D41271D2BF1B7F683FF0083
            BBFE15E92D71A67ECB7FB28EB9AEC8B916FAC78D3548F4F80FBF910896461EC5
            90D7C49F1E7FE0E50FF82A87C6833D9F86BE27687F0FF4F989DB6BE0DD063599
            17D05C5CF9B267DC115F4F83E07CFF0015ACA0A9AFEF3FD15DFE0572C8FE9975
            3D5F4BD12C64D4F5AD4ADECED625CCB717532C71A0F52CC4015E03F197FE0AC7
            FF0004DDF802F25B7C50FDB33C096B71083BACEC75A5BE9F23B7976BE6367DB1
            5FCAB7C5CFDA4FF68BF8FBA8C9AAFC71F8F7E32F174D23658F883C4973729F82
            33EC1F8015C4470C508C4512AFFBAB8AFA7C2F86F4D6B89C437E5156FC5DFF00
            22BD99FD1E7C54FF0083A97FE0999E08335AF80AD3E2078D2E23C88DB48F0C7D
            9A07FF00B697724471FF000135F3C7C46FF83C0EDBE78BE107EC3B70DFF3CEE3
            C4DE3045CFB948216C7FDF55F899457BD87E05E1EA3F14253F593FD2C57244FD
            4CF197FC1DA9FB7DEB3B93C1BF033E16E86A7EEB4B6B7D78E3F137080FE55E6D
            AFFF00C1CE7FF056BD69D8E9FF00127C17A429FBABA77816DDB1FF007FDA4AFC
            FCA2BD4A7C33C3F4BE1C343E6AFF009DC39627DBD73FF071AFFC163AE1F7C7FB
            5AC107FB30FC3ED071FF008F5931FD6A7D37FE0E41FF0082C3E9F2079FF6A1D3
            EF80FE0BCF87FA2E0FFDFAB543FAD7C35456CF21C936FAAD3FFC023FE43E547E
            8F783BFE0E9CFF0082A47872456F1127C37F10A2FDE5BEF09C9016FC60B84FE5
            5EE9F0A7FE0EFBF89D69711C5F1CBF62FD16FA1E92DC7847C4D2DBBFD4477092
            0FC378AFC6DAD4F05F823C6DF127C4D6FE0AF873E0DD5BC41AC5E36DB5D2743D
            3A5BAB894FB4712B31FAE315C788E15E1DA916E7422BCD5E3F9342E589FD1F7E
            CF3FF073BFFC131FE33CD6FA4FC40F12F893E1AEA136032F8C3452D68ADE9F69
            B632A01EEFB057DDDF0BBE317C28F8DDE178FC6DF073E24E87E29D26600C7A86
            81AA45770F2320168D8807D8E0D7F321F0A7FE0DEEFF0082B5FC5AD363D5ED3F
            65F3E1FB79172BFF000976BF6961263DE267320FA1506BD47E1E7FC10A3FE0BC
            7FB2178817E287ECE9651E8BAB5B7CE65F04FC48B78A5971FC2F13B224C0FF00
            75C303E95F099970CF0BCA4D6171B184BB4A4A4BEF5AAFC49E58F467F485457E
            40FECE9FF05E6FDB4BF63FD62C7E13FF00C1693F645F157872CA475861F8A5A6
            F86DE28D7B06B98A3060957D5E0707BF966BF567E117C61F85DF1EFE1F69BF15
            BE0C78FF004BF13787356844BA7EB1A3DDACD0CCA7B647461D0A9C329E080462
            BE2B30CA71996B4EAA4E2F6945F345FA35A7CB7F222D63A5A28A2BCD11FCCDFF
            00C1C77F1A7E32EA5FF054EF8A5F092FFE2D789A4F09E969A12E9BE193AE4E34
            FB70FA1D84CE16DC308FE692491CF1CB393DEBC23E077FC1237FE0A23FB447C3
            1D2FE307C06FD96F50F11785F588D9F4DD574DD5AC04728562AC0AB4E1918302
            0AB0047A57A8FF00C1C5DFF2990F8C1F4F0FFF00EA3DA6D7E847FC1B6BFB44F8
            4BF678FF008271AEA3E3C9CC5A77893F6885F0D4370D2054B5B8BDB5B75858E7
            B34A110F4FBF9ED5FB755CC31593F0A616BE12117271A6ACD3D6F15D9AD7EF36
            DA27E3E7C40FD81FF6BDF857FB41681FB2A7C42F82D75A5FC42F14084E83E17B
            8D4AD0CD75E7332C4372CA6342EC8C006604E3DC67D17C63FF000452FF0082A4
            FC3EF0A6A5E3AF1BFEC87AC697A3E8F6525E6A7A8DE6B5A72456D046A59DD8FD
            A7A000FBFA735FB8BFF050FF00D83BE0CE93FB73F843FE0AEDF162E2CE1F0AFC
            20F03DF6A1E2EB190E24D4751B221B492A31866DF3483FDE8A11DEBA1FF82F5E
            B736B3FF000462F8A9AE246D07F68683A4CAF086FBAB26A3664A13DFAE3DEBCA
            8F1B63311570B0A318FEF1A8CDB4F493959A5EF74567F344F36C7E0CFF00C13F
            FF00E08FDFB61FFC1497C13E27F889FB3DD9F87EDF47F0CCDF657BCF116A6D6C
            B7F7A5049F65836A3658295259B6A2EF5C9E78F9A7C4DE1AD7BC19E25D47C1DE
            29D2E5B1D5349BF9ACB52B2987CF6F711398E48DBDD5948FC2BF693FE0DB8F82
            3FB6F5D7ECB9E24F1BFECCBFB607C3FD27C27E20D7A68358F0DEB9E09BAD4AFB
            42D562455F3A33E741196684C4D8CBC6C36E46430AF90BFE09F5FF00049DD2FF
            00E0A9BFB437C5CF04F893F6BFBAD07C65E12F135EDD6B1F68F079BA6D5E06BC
            9237BE1289D115DA6CEE8B1F2EF5209078FA0A39FAA58FC67D66A47D952E5B5A
            32E657D1F369DFB7E45736E7C15457EB3FC2FF00F835C758D53F69AF117C1DF8
            D3FB61E93E19D12D6E1BFE107486DADDF5EF155AA448F25E4764D37EE6046668
            CB7CE4B46DC00327E56FF8296FFC126FC4DFF04F9FDB33C27FB2F5A7C493E26D
            2FC791D9CBE19D7E4D3C4136D9EEBECAC92C4AC46F47E7E5386565E8722BD0C2
            F1164F8CC4AA146ADE5CBCDB3B5AD77ADADA2DD7AF60E689F20D15FA71E19FF8
            23B7FC12BBC17FB4A5AFEC6BF1EFFE0ABB7D7DF136FB585D263D1FC1BE0EF2EC
            ED6F9DB6C76B2DD48268D662C42942CB863B4E0D796FFC1633FE08B1E23FF825
            B6ABE13F10785BE2AC9E36F0978CEEE6B2D36E2EB4E16F7D6B7B1AAB79122212
            8E195B2AEB824AB02A3824A1C4196623150C3C64D4A6AF1BC651525DD3695C39
            91F0CD15FA87E23FF82077ECFDFB1A7EC71A6FED69FF000544FDAAFC51E106D5
            6E2D6DC7873C01E195BE7B0B8B952D141248E1B7C8155B790A88A54A8663827E
            60FDBDBF621FD9B3F67DF859F0BFE387EC7DFB52DE7C58F0BFC4CBAD52DE0BBB
            CD116C66D36E6D3ECDFE892C618B2CDFE91F3060BD01030726B0B9F65B8CACA1
            464DDDB8A972CB95B4AED295ADB7FC01F35CD0FF00824C7FC1267E2DFF00C150
            FE2F4DA56977D3787BE1FF0087668CF8CBC61E486F277722D2D81E24B975E79F
            9517E66FE10DFD267EC75FB04FECA5FB0778061F87DFB357C2BD3F455F295750
            D6244136A5A93777B8B961BE424F38C851FC2A071599FF0004D7FD8FBC2BFB0D
            FEC61E07FD9FBC39A6C70DDD96931DDF892E95006BDD56740F75339EE779DA33
            D11147415F1B7FC1C57A50F0A47F0D7E23785F52D434DD5B509EFB4FBFBAD3F5
            29A1FB4411AC7246ACA8C14ED677C1C67E63ED5F8771D71962AB53AB5A377460
            F48A76BABDAEF4777D75D91F4BC19C37FEB971350C9D55F64EAF3252E5E649C6
            2E5AABC74766B7F91FA7E187F7852E6BF177E1C7EC83F0E3C4BFF049AD6FF6D3
            F16FC6CF1C69FE30B3FB635849FF000964CB6724915CF9515BF924FCC5FA641C
            E4E7A0C57AEFFC1BD1E37F8EDACFFC2C6D43C6FE2ED62FBC03A759DB9B79B58B
            D926820D401667113484E310F2E14E3EE679C57E7F85E219D6C651A13A36F6B1
            E64D4AF6566F556563ED73AF0AB0F976439866586CC154FA955F6338CA938734
            D4945A83E79737C5A689BB3D8FD19D63C53F04BE226B7A8FC0ED7FC41E17D735
            0FB2EED5BC2379716F732984FF00CF5B6624EDE9F7971C8AF98EEFFE098DA97E
            C95F106FBE3EFF00C12E3C456FE05BFD426F3FC55F08754B891BC25E28C7242C
            63736997479DB71082A0901A32B9AF95FF00666F82FF0004A4FF0082BFDAFC57
            F07FEDC3E17F1226A9E26D4354D234FD17ED736A57CF2C533B5A4CE23F251154
            B65BCC219500001381FA31FB507EDBDFB33FEC79A4DBEA3F1EBE24DBE9735F2B
            369FA5C10BDC5E5D28E0B243182DB41E371C2E7BD7AD94F1056587AD52AB5082
            938B4E49C6495ACDF4FD56E8F9CE26E0A96579A6130195BA9899D7A509F2FB29
            C64A4EFCD1516AF24ADBA5DD3D99BFF023E39691F1B7C3535DBF87350F0EF883
            4A916DBC51E11D69556F747BAC67CB7DA4AC91B0F9A3990B472A61949E40EE6B
            E3EF845FF0561FF8278FED0BF18747B0F0EF8F352D03C57348BA7E9B73AF68B2
            597DBD2471B6D1A4394656620AAB918620AE0939FB06BAA8E33078CBCF0D2525
            E4EF67D8F97CDB22CEB21AEA8E65879D193574A71716D77574AEBD0FE5D7FE0E
            2EFF0094C87C60FA787FFF0051ED36BB4F86B7FA8695FF0006D6F8CF55D26F24
            B7BBB5FDA534F9AD6E616DAF0C8915BB2BA9EC430047B8AE1FFE0E31BBB58FFE
            0B25F18524B98D580F0F7CACE3FE85ED36AAFC3EFF00828B7EC6DE1DFF008252
            EB1FF04E6F157C14F1E5D6ADAE6B87C4777E2FB1F1158AC30EB2A57C931C4C84
            FD9C2C68ACA7E7219C820918FDF2146B56C872F54E0E56F62DDADA251577AB47
            9FF651F4EFFC15CFFE0B2F63FB5B7FC1347E06FC1FF07788233E24F1F430EA5F
            15AD6D65F9AD5F4F9443E4381D04D748D3053FC1129EF5FA27FF0005D1FF0094
            22FC44C7FD0B5A1FFE97D957F33BF0AB5BF855A57C45D1B54F8BF6BAA5F786AD
            F508E5D6ACFC3B790C37B710A9C98E2794144248037303804F7C57EB0FEDA3FF
            00072AFEC9BFB65FEC89E2EFD927C41FB26F8E349D3FC4BA2A59DBEA167E2AB1
            2F672C4E92C1260A9DC1648A3DC3BAE47539AF1F34E1CAB85C560E181A4E50A7
            51CE4D5B4BCA2EDAB57B256F4484E3B58FA57FE0D26FF9313F1DFF00D94F9BFF
            0048AD6BC1FF00E0D961FF001B3DFDA5067FE61FA87FE9F0D78DFF00C124FF00
            E0BD1FB36FFC1307F66193E07CBFB3BF8C3C51ACEADAE4DABEBFAB45E21B286D
            CDC3A246A90215DC2311C69F78962C5BB62B9DFF00827DFF00C1633F634FD803
            F6A7F8BDFB4A783FF67DF881AB2FC49BB61A568F75E24B055D2AD649CDD4D1BB
            04CC8DE7B10A7802355072C49AC7159466B52AE67CB45FEFB97936D6D257EBA7
            70D753EA2F1AF8AF5DD7FF00E0EEED06DF52D424923D26DA3D3F4F4673886DFF
            00E11B9A531AFA02F23B11DCB135D17FC17E3E01FC61FDA67FE0AC7FB2FF00C1
            DF809AC43A5F8AAFF45B8B8D3359BA87CC8B4CFB35EFDA1EEDD70778896367DB
            FC4540EF5F245EFF00C166FF00622BCFF82AC5BFFC1529BF670F888BAB43A1F9
            27C2E3C4FA7FD9DB5016A6C85CEFD9BB67D98FDCFF009E837671C5751FB527FC
            1C4BF07BE2FF00ED79F07FF6DBF84DFB3B789346F17FC2E9AF2C6F34ED6BC456
            9258EAFA35DC6C97107EED37C538DC4A49CA8C9C83814472CCE29E3B0D5A9506
            BD9D0E4D796DCFCB2DF5D55DA0B33E8BF1FF00ECB9FF0004ECFF00824D7ED73F
            02FE03E91FB3C5FF00C6DF8EDF14BC69637B378E3C71AA3EDD2C3EA08B2EA490
            47FBB12F99E6C888149531966938E7B5FF0083AC6C7C4BAA7C19F813A67832DD
            26D62E3E2D2C7A4432305592E8DB91129270002FB47271CD78A7ED31FF00073F
            7EC73E34B9D0FE337C1BFD861B53F8B5E1FB57B7F0DF8A3C791D9EDD063948F3
            845244EF23E46E000D832724F507CA7FE0A5FF00F05FCFD95FFE0A29F093C3BE
            12BEFD99BC6BE1DF117833C556BE21F0AEB11F89ECA4862BB8986E8E64D99789
            D370F970C18291D083CB83CAF3E966385C557A136E1CCA4E524F577B5A37F762
            934ACBB315A57B9FA29FB357FC178BFE09E9FB52E851FECF3FB5F4B63E01F1DB
            4DFD8DE2CF057C42D3164D325D4637F2A5892E1D5A0743229C094A11D08C8C9F
            96FF00E0E1CFF825CFECABFB2DFC07F0EFEDAFFB33F8321F07CDA3F8F6C575AF
            0AE8F33AE95A889CEEFB4476D931C33030A02D1801D3823E506BE78F8B7FF052
            9FF820C7ED59F1A2E3F694FDA27FE09D3F10B4FF00175D5EADD6A96DE1BF1543
            F61D6A6523125CC69344A59B03790A3773B8B1C93E6DFF00057BFF0082E2F8AB
            FE0A6DA6689F087C17F0FE3F03FC35F0EDE8BCB5D1A6D412E2EF51BA58CC71CB
            3B28088B1A33048D7201724B31031D196E438DC366D46A6129D4A50DEA2935CB
            E91B36E57D52BABAD1DC12D743FA5BF841F133C2DF19FE15F873E2D7823518EE
            F48F126896BA969D710B8657866895D791DC0383E84115F9DDFF000725FF00C8
            85F0A47FD46B53FF00D130D7C1FF00F0436FF82FCE95FB11E8D6DFB27FED6F7F
            737BF0C5AE99BC3BE24B5067B8F0CB48DB9E278C65A5B42C4B614168C9620303
            81F747FC15DC789FFE0A2FE0BF86D7FF00B0CF83EE7E28F87F4FFB56A175E28F
            08DD5BDD588F3D51121DE24C894796C591802A0AE7938AFC9FC42E1FCC329CBE
            BD170728CADCAD26EEB993E9D6DBAFD0FD33C1DAD87C1F89181AF889C614E0E6
            DCA52518A5ECE6B572696ED23E2CF1E7C08FDA31BFE09DBE07F8F63E27EA3AB7
            C37FF848AFAD1BC268CC906857266655B82A0ED93CD60C37919462A3F8ABF4F7
            FE0873FB48F85BE35FEC8507C34B6D0F4DD2F5AF00DC0D3F54B3D3EDD625BA85
            C1686ECA8EAD200CAEDDDE3627AD713FB28FC11F8A7A7FFC1217C71FB31FC64F
            D9B3C5D6FE20B5B3D4A2B3D0E4B188CBA94B70E65B692DFF007983B242A5B246
            DD99E6BE7DFF0082577C1BFDBCBF620FDA4BFE133F1DFEC8DE3A93C29AEE96FA
            778892C6CE29248C643C5384F33E628E39039DAED8AFCE72DA35F29CC70D5A31
            93854A694F46F95EDAE9A2BF4E9AF43F68E2CCC32DE3AE13CE30156AD18D7C26
            2673C3B53A715562DB968934A72706D732BB93E56DB95EFC1FEC2F6D6F67FF00
            05AEB5B5B485638E3F885E2058E345C051B2F3803B563F8FF5E97F6A5FF82C88
            B0F8B65AFB4FBAF8B71E8FF61BA3B912C2DAEBCA8EDF07A2958F91DCB31EF5E9
            1FB32FECC9FB647C31FF008292587ED49E25FD907C751F8664F1B6A17D3B2D8C
            4D3436D766645729E672544A1881E8715DB7FC145BFE0995FB4C7C38FDACDBF6
            D2FD907C1B3789AD6F3C430EBF71A3E9E035DE9DA8A3AC8E7CA24196191D4B7C
            992A598118C1AE18E0B1B2CB5B54E4D46B734A367771B2B34ADAADF6EE7D354E
            20E1DA7C5F184B174A352B65CA8D3ABED22E30AA9CAF1734DA8C9DE2F56AF6B6
            EC9FFE0E2FF839E0BF0E37C33F8B1E1AD0AD74FD42EDAF748BC92C60588CB146
            B1CB0E7681CA65C03D406C7615F74FFC1363E28F8A3E337EC2BF0CFE2278D2ED
            EE354BCF0E2C37B7521CB4EF048F6FE631EE5844189EE4D7C03FB5D689FB7C7F
            C15C3C7DE04F02DAFEC7BE22F86DA0E80CE353D53C4CA5208279CA2CD7259D50
            B22227CB1A8676E7D463F503E02FC1EF0CFECFDF063C33F053C1C59B4DF0CE8F
            0D85BC920C34BB170D237FB4CDB98FBB1AFAACA29D4AD9F627174E2D52928A57
            4E379596A934B6B3D7CCFC4F8EB1587C0F863946478CA909E3A94EA49A8CE351
            D3A6DCED194A2E49735E2D2BED1F23F1B3FE0B03FF00057DB0FD973FE0A29F10
            BE054DFF0004EAF80BE3C6D0FF00B273E2AF1A785C5C6A77DE76916771FBE931
            F36CF37CB5F448D076AF9A3FE1FF00BA57FD2233F65DFF00C22C7FF135BFFF00
            05E8FD87FF006D0F8C3FF055EF8A9F117E137EC9BF113C4DE1FD40687FD9FAE6
            83E11BABAB5B9F2F42D3E27D92C6855B6C88E870786523A835F207FC3B4FFE0A
            2BFF004625F173FF00081BEFFE375FD3594E5BC3B532BA12ABCBCCE10BFBED6B
            CAAFA7369AF43F124A363F67BFE09C9FB43FC05FDB47FE09DBF18BF6C9F1CFFC
            138BE02E8FAE7C37FED6FECBD2349F02DB35A5DFD934C4BC4F34C91971B9D8A9
            DA47CBD39AF8023FF82FFE96F1AB9FF82467ECBA372E7FE44A1FFC4D7DB3FF00
            045AFD9A7F68BF859FF0469FDA4BE17FC4DF811E2EF0FF008975D3E20FEC4F0F
            EB3A0CF6F797FE66871451F9313A86937480A0C0396181CD7E42C3FF0004D2FF
            00828B08541FD847E2E7DD1FF320DF7FF1BAE1CAB0792D5CC7190ACD72C64946
            F369256D6DEF6BAFA82513F67FFE0975FB447C05FDBBFF00629F8C5FB4EFC42F
            F82717C05D1356F86DF6CFECBD3746F02DB35BDDF93A77DA97CD32465B97F94E
            D238F7AF8063FF0082FF00698F1AB9FF008246FECBBCAE7FE44A1FE15F6CFF00
            C1073F669FDA33E107FC1307F693F007C59F80FE2EF0CEB9AE8D4BFB1346D7B4
            09ED6EAFF7E8A635F263750D265FE518072DC57E42C3FF0004D3FF00828B0853
            FE3047E2E7DD1FF3215F7A7FD73A32AC1E4B5B33C653ACD72C65150BCDA56B6B
            6F7B5D4128DCFD9DF883FB467C06F07FFC113F40FF00829F597FC1387E024DE2
            CD5DAD7CEF0DCBE05B6FECE4F37516B53B488FCCE15770C9EBED5E7FFF00045E
            FDBABE107FC14CFF006A8D5FE027C54FF82667ECF5E1DD3B4EF05DC6B31DF787
            FC0D034CF2C7736F1043E6A15DA44CC7A672056CFC61FD99FF0068DD53FE0D7B
            F08FC00D3BE0378BAE3C776CD61F68F06C3A04EDAA45B759791B75B85F306108
            63C70BCD790FFC1B27FB20FED5FF00017F6F9F11F8C7E38FECD3E3AF07E9137C
            31BDB58754F12F866E6CEDE49DAF6C98441E5400B9556217AE14FA57931A396F
            F62E3AAF37EF2139A83E77749356B2E6D56F6D18BECB21F187FC1563E1F786FF
            00E0A397DFB175AFFC12CBF66F9343B5F8C5FF00087AEB1278223FB59B5FED11
            69E710176799B0EEE9B73DB15F4F7FC140BE387ECFDFB20FFC1493E087EC51E0
            CFF8273FC07D5B41F8A5269ABAB6B1AA7816D85E59FDA3526B46F2424610E117
            70DC0F3D78AFCF7F88FF00B0AFEDB17DFF0005A6D53E29D97EC8BF11E5F0CC9F
            B48FF69C7E218FC1F76D64D63FDB424FB489B66DF2BCBF9B7E71B79AFBABFE0B
            01FB397ED07F12FF00E0B63FB2DFC56F875F03FC57AF785FC3F368A75EF11691
            A1CD7165A76CD6DE47F3E6452B1ED43BCEE230A73D2B5C461F2C8E2B0F18495A
            5465297BEFE351BA6FDED1DFA7E01EEDCFD0F3FB067EC39DFF00638F85BFF840
            69DFFC66BE7AFDBBBF66EFD9CFE1AEBFF073C31F08FF00668F85DA34DE26F8C1
            A2E9FE21997E1AE9537DA34B925D93DB112407689037DE5C30D9C11CD7D25F10
            BE2BE85F063E22DD789BE285EEB56FA1DF6936F06937567A4DD5E5AC532C9299
            6375B747292B6E8CA9651B9570A7208AF07F8F5FB2AF8CFF0069CF0DFF00C2FF
            00F0CEA5F102C753D27C6DA3EBBE12F0AEA1E249EC64B9B2B1BB12CA3C9623EC
            B2CD1C973E4ABED68F316ED84B01F9B3C5E2BFE7E4BEF64A3D63C51FB1C7EC05
            E13D0AFF005DD47F644F853B74FB49A7962FF84174D0C4471195801E575DAA4F
            D39E950FECD51FEC81E0CF07F827C77E06F851E03F85BAE7C4CF0FDBEA1A5F87
            6CEDAC34FBDBB59218E66842C213ED0C8245DDB41C6474C8AF0DF8BFFB2BFC70
            F1F7C4AF1C5EE93F0C2E2E6C75DB9D72F74FD4350BA8C316BCF065BE9562ADB9
            F76E49A3B98E5CF2A5D5B90D9147C33FB32DF326B9693FC06D62C7FB57E05683
            E17F8730DC68ED9D1AFE19EEDEF90B7CDF646FB435ADC1918A875855813B00A5
            2C562271E594DB5EAC3A1EF9FF00050CF8D5F13FE0E7C0AD3F4CF823770D9F8C
            BC7DE35D23C1BE1AD66EADC4D0E9171A8DC884DF3C6787F262F324553C33AA29
            E09AADF0EBE2378C3E097ED1175FB347C47F891A8F893C3BA77C258BC53FF09C
            78A8431DC5B4905DB5B5D2DCCF1471C2559764C095529B24C92B8C767FB43E81
            69E26F0AE9DE17F1BFC3C9BC4DE199A75935E7D361964BFB09E1DB2DADDDB244
            449BD2740DBE3CBA10A547523E6EFDA213F6A7FDA5BC29E2FF00D9EFE11F857C
            4BAB7C3D9BC2B6B2EA5E23F881E1C7D36EEE6EE2D52D247D36D9196092F629AC
            92ED652D1A807CB512319180C047D7BE1BF8A1F0DBC5EBA6B784FC77A56A4BAC
            E9B26A1A5358DF24AB776B1B22BCC85490C8AD222961C02C075ACCD53E3D7C2C
            D3353D174B8FC4325F37882E6D60D26E347B19AF6198DC79DE53996057448CF9
            12E646211703246E19F9BBC55FB3CF897C69F18BE1CF8D47C2AD5BFB37C29F11
            8EB5A95E25A9B59678AECDF3B3470970C9047771D83340E4B08D55D81248ACBF
            853FB3BFED01E0AF03FC16D3BC73F0E6E34F4F86FE364B0BEB7D22E92E9AE34E
            B2D375682D350D901E6296E6EE17F2CFCC8B82E060E18CFABA0F8DFF00066EB4
            6F1078861F8ADE1E6D3FC27752DAF8A2FBFB621F27499A2FF591DC3EEDB0B2F7
            0C460820F20D74B637B65A959C5A869B771DC5BCF1AC904F0C81D24423219587
            0411D08EB5F007843F679B0FF8577F0DFC33E1CF0FEA9A86B9E01D6BC270FC73
            D3ACEE1658C4967A9CFA8CECF6EA0C9712BDEDC7DB5DC6E0F0A0C024E0FD85FB
            2E782B53F007C1D83C3DA9699258AC9E20D6EFB4FD3E68F6359D8DD6AD777569
            6E57F83CBB79A28F67F0ECDBDA9927A151451400514514005145140051451400
            514514005181E945140051451400600E828A28A0028C0F4A28A00E5BC17F05BE
            1A7C3DF19F887E21F84FC38D6FAD78A9E13AF6A335F4F3C970B0990C518F35D8
            471A19652B1A05406462064935D4D145007FFFD9}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo3: TfrxMemoView
          Align = baWidth
          Top = 96.063080000000000000
          Width = 755.906000000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'MINAS R COMERCIO E DISTRBUIDORA LTDA'
            
              'RODOVIA MGT 265, KM 84,5, RODOVIA, CEP.36.500-000, UB'#193', MINAS GE' +
              'RAIS'
            'CNPJ: 46.727.508/0001-97 INSC.ESTADUAL: 0043627170075')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstCartaAnuencia: TfrxDBDataset
    UserName = 'frxDBDatasetRelCartaAnuencia'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CHR_EMPRESA=CHR_EMPRESA'
      'CHR_ID=CHR_ID'
      'CHR_CLIENTE=CHR_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CHR_STATUS=CHR_STATUS'
      'CHR_SITUACAO=CHR_SITUACAO'
      'CHR_NUMERO_CHEQUE=CHR_NUMERO_CHEQUE'
      'CHR_NUMERO_AGENCIA=CHR_NUMERO_AGENCIA'
      'CHR_NUMERO_CONTA=CHR_NUMERO_CONTA'
      'CHR_TITULAR=CHR_TITULAR'
      'CHR_VALOR_CHEQUE=CHR_VALOR_CHEQUE'
      'CHR_DT_EMISSAO=CHR_DT_EMISSAO'
      'CHR_DT_VENCIMENTO=CHR_DT_VENCIMENTO'
      'CHR_VENCIMENTO_ORIGINAL=CHR_VENCIMENTO_ORIGINAL'
      'CHR_USUARIO=CHR_USUARIO'
      'CHR_DT_LANCAMENTO=CHR_DT_LANCAMENTO'
      'CHR_TIPO_CHEQUE=CHR_TIPO_CHEQUE'
      'CHR_ORIGEM=CHR_ORIGEM'
      'CHR_ID_ORIGEM=CHR_ID_ORIGEM'
      'CHR_SELECIONADO=CHR_SELECIONADO'
      'CHR_BANCO=CHR_BANCO'
      'CHR_BORDERO_DEPOSITO=CHR_BORDERO_DEPOSITO'
      'CHR_BORDERO_PAGAMENTO=CHR_BORDERO_PAGAMENTO'
      'CHR_FECHAMENTO=CHR_FECHAMENTO'
      'CHR_CAIXA=CHR_CAIXA'
      'CAX_DESCRICAO=CAX_DESCRICAO'
      'CHR_CMC7=CHR_CMC7'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'EMT_CNPJ_CPF=EMT_CNPJ_CPF'
      'EMT_RSOCIAL_NOME=EMT_RSOCIAL_NOME')
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    BCDToCurrency = False
    Left = 440
    Top = 186
  end
end
