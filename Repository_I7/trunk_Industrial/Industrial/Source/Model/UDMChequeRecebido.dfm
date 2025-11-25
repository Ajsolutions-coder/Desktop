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
      '    tb_cheque_recebido.chr_sistema,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_grupo,'
      '    tb_cliente_grupo.clig_descricao,'
      '    tb_cheque_recebido.chr_caixa, '
      '    tb_caixa.cax_descricao'
      'from tb_cheque_recebido'
      
        '   left outer join tb_caixa on (tb_cheque_recebido.chr_caixa = t' +
        'b_caixa.cax_id)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_cliente' +
        ' = tb_cliente.cli_id)'
      
        '   left outer join tb_cliente_grupo on (tb_cliente.cli_grupo = t' +
        'b_cliente_grupo.clig_id)'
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
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'CHR_SISTEMA'
      Origin = 'CHR_SISTEMA'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCLI_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Grupo'
      FieldName = 'CLI_GRUPO'
      Origin = 'CLI_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCLIG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Grupo Cliente'
      FieldName = 'CLIG_DESCRICAO'
      Origin = 'CLIG_DESCRICAO'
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
      '    tb_cheque_recebido.chr_sistema'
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
      DisplayLabel = 'Sistema'
      FieldName = 'CHR_SISTEMA'
      Origin = 'CHR_SISTEMA'
      Size = 1
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 89
    Top = 200
  end
  object dsTB_CHEQUE_RECEBIDO: TDataSource
    DataSet = fdqryTB_CHEQUE_RECEBIDO
    Left = 264
    Top = 200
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
    Top = 264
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
    Top = 320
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
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_cliente' +
        ' = tb_cliente.cli_id)'
      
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
    Top = 264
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
    Top = 320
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
      '    end as chr_status ,'
      '    case tb_cheque_recebido.chr_sistema when '#39'S'#39' then '#39'SIM'#39
      '                                                 else '#39'NAO'#39
      '    end as chr_sistema,'
      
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
      '    end as chr_situacao,'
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
      '                    end as chr_data_quebra'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_cliente' +
        ' = tb_cliente.cli_id)'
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
    object fdqryRel_Cheque_RecebidoCHR_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_SISTEMA'
      Origin = 'CHR_SISTEMA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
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
      'CHR_SISTEMA=CHR_SISTEMA')
    DataSet = fdqryRel_Cheque_Recebido
    BCDToCurrency = False
    Left = 440
    Top = 88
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
    ReportOptions.LastChange = 43595.577682233790000000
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
    Top = 144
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
    object RelChequeRecebidos: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 3.000000000000000000
      RightMargin = 3.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnBeforePrint = 'Page1OnBeforePrint'
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 396.850650000000000000
        Width = 771.024120000000000000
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
          Left = 695.433520000000000000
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
        Width = 771.024120000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRel_Cheque_Recebido
        DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 771.024120000000000000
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
          Left = 73.370130000000000000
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
          Left = 280.685220000000000000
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
          Left = 341.055350000000000000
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
          Left = 417.425480000000000000
          Top = 2.000000000000000000
          Width = 322.015740710000000000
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
          Left = 167.858380000000000000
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
          Left = 250.685220000000000000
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
        object Memo3: TfrxMemoView
          Left = 739.000000000000000000
          Top = 2.228199999999987000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_SISTEMA'
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial Narrow'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Recebido."CHR_SISTEMA"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 771.024120000000000000
        Condition = 'frxDBDatasetRel_Cheque_Recebido."CHR_DATA_QUEBRA"'
        object vQualTituloQuebra: TfrxMemoView
          Left = 1.559060000000000000
          Top = 1.559060000000000000
          Width = 457.323130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetRel_Cheque_Recebido."CHR_DATA_QUEBRA"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 351.496290000000000000
        Width = 771.024120000000000000
        object Memo8: TfrxMemoView
          Left = 230.567100000000000000
          Top = 3.779530000000022000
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
          Top = 3.779530000000022000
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
        object Memo26: TfrxMemoView
          Left = 3.000000000000000000
          Top = 3.779530000000022000
          Width = 136.590600000000000000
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
            'Qtde de cheque(s) recebido(s):')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 140.252010000000000000
          Top = 3.779530000000022000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 268.346630000000000000
        Width = 771.024120000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 771.024120000000000000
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
          Top = 3.779530000000022000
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
          Top = 3.779530000000022000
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
        object Memo10: TfrxMemoView
          Left = 3.000000000000000000
          Top = 3.653369999999996000
          Width = 136.590600000000000000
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
            'Qtde de cheque(s) recebido(s):')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 140.252010000000000000
          Top = 3.653369999999996000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRel_Cheque_Recebido
          DataSetName = 'frxDBDatasetRel_Cheque_Recebido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 99.944960000000000000
        Top = 18.897650000000000000
        Width = 771.024120000000000000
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
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Width = 525.354669999999700000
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
          Width = 525.354669999999700000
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
          Left = 531.630167800000000000
          Top = 1.000000000000000000
          Width = 238.110158109999600000
          Height = 75.590587800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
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
          Left = 73.370130000000000000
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
          Left = 167.858380000000000000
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
          Left = 280.685220000000000000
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
          Left = 341.055350000000000000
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
          Left = 417.425480000000000000
          Top = 82.826840000000000000
          Width = 322.015740710000000000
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
          Left = 250.685220000000000000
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
        object Memo2: TfrxMemoView
          Left = 739.000000000000000000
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
            'Tipo'
            '')
          ParentFont = False
        end
      end
    end
  end
end
