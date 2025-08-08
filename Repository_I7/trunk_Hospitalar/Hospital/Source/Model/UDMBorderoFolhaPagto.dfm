object DMBorderoFolhaPagto: TDMBorderoFolhaPagto
  OldCreateOrder = False
  Height = 453
  Width = 873
  object fdtrnsBorderoFolhaPagto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryTB_BORDERO_FOLHA_PGTO: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_FOLHA_PGTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoFolhaPagto
    SQL.Strings = (
      'select '
      '    tb_bordero_folha_pgto.bfp_empresa,'
      '    tb_bordero_folha_pgto.bfp_id,'
      '    tb_bordero_folha_pgto.bfp_dt_lancamento,'
      '    tb_bordero_folha_pgto.bfp_dt_emissao,'
      '    tb_bordero_folha_pgto.bfp_dt_pagamento,'
      '    tb_bordero_folha_pgto.bfp_usuario,'
      '    tb_bordero_folha_pgto.bfp_status,'
      '    tb_bordero_folha_pgto.bfp_valor,'
      '    tb_bordero_folha_pgto.bfp_mes,'
      '    tb_bordero_folha_pgto.bfp_ano,'
      '    tb_bordero_folha_pgto.bfp_conf_folha_pagto,'
      '    tb_bordero_folha_pgto.bfp_lote'
      'from tb_bordero_folha_pgto'
      'where '
      '   ('
      '      (tb_bordero_folha_pgto.bfp_empresa = :bfp_empresa)'
      '   and '
      '      (tb_bordero_folha_pgto.bfp_id = :bfp_id)'
      '   )')
    Left = 136
    Top = 104
    ParamData = <
      item
        Name = 'BFP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BFP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_EMPRESA: TIntegerField
      FieldName = 'BFP_EMPRESA'
      Origin = 'BFP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BFP_STATUS'
      Origin = 'BFP_STATUS'
      Required = True
      Size = 2
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BFP_ID'
      Origin = 'BFP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'BFP_DT_LANCAMENTO'
      Origin = 'BFP_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BFP_DT_EMISSAO'
      Origin = 'BFP_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_PAGAMENTO: TDateField
      DisplayLabel = 'Dt. Pagamento'
      FieldName = 'BFP_DT_PAGAMENTO'
      Origin = 'BFP_DT_PAGAMENTO'
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'BFP_USUARIO'
      Origin = 'BFP_USUARIO'
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'BFP_VALOR'
      Origin = 'BFP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'BFP_MES'
      Origin = 'BFP_MES'
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'BFP_ANO'
      Origin = 'BFP_ANO'
    end
    object fdqryTB_BORDERO_FOLHA_PGTOFC_VALOR: TCurrencyField
      DisplayLabel = 'Valor '
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO: TIntegerField
      DisplayLabel = 'Configura'#231#227'o Folha Pagto'
      FieldName = 'BFP_CONF_FOLHA_PAGTO'
      Origin = 'BFP_CONF_FOLHA_PAGTO'
    end
    object fdqryTB_BORDERO_FOLHA_PGTOBFP_LOTE: TIntegerField
      DisplayLabel = 'Lote'
      FieldName = 'BFP_LOTE'
      Origin = 'BFP_LOTE'
    end
  end
  object dsTB_BORDERO_FOLHA_PGTO: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_BORDERO_FOLHA_PGTO
    Left = 136
    Top = 160
  end
  object fdqryLISTA_BORDERO_FOLHA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoFolhaPagto
    SQL.Strings = (
      'select '
      '    tb_bordero_folha_pgto.bfp_empresa,'
      '    tb_bordero_folha_pgto.bfp_id,'
      '    tb_bordero_folha_pgto.bfp_dt_lancamento,'
      '    tb_bordero_folha_pgto.bfp_dt_emissao,'
      '    tb_bordero_folha_pgto.bfp_dt_pagamento,'
      '    tb_bordero_folha_pgto.bfp_usuario,'
      '    tb_bordero_folha_pgto.bfp_status,'
      '    tb_bordero_folha_pgto.bfp_valor,'
      '    tb_bordero_folha_pgto.bfp_mes,'
      '    tb_bordero_folha_pgto.bfp_ano,'
      '    tb_usuario.usu_nome'
      'from tb_bordero_folha_pgto'
      
        'left outer join tb_usuario on(tb_bordero_folha_pgto.bfp_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_bordero_folha_pgto.bfp_empresa = :bfp_empresa)'
      '   and '
      '      (tb_bordero_folha_pgto.bfp_status = '#39'A'#39')'
      '   )'
      'order by tb_bordero_folha_pgto.bfp_id desc')
    Left = 336
    Top = 104
    ParamData = <
      item
        Name = 'BFP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_EMPRESA: TIntegerField
      FieldName = 'BFP_EMPRESA'
      Origin = 'BFP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BFP_STATUS'
      Origin = 'BFP_STATUS'
      Required = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BFP_ID'
      Origin = 'BFP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'BFP_DT_LANCAMENTO'
      Origin = 'BFP_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BFP_DT_EMISSAO'
      Origin = 'BFP_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_DT_PAGAMENTO: TDateField
      DisplayLabel = 'Dt. Pagamento'
      FieldName = 'BFP_DT_PAGAMENTO'
      Origin = 'BFP_DT_PAGAMENTO'
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'BFP_USUARIO'
      Origin = 'BFP_USUARIO'
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'BFP_VALOR'
      Origin = 'BFP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'BFP_MES'
      Origin = 'BFP_MES'
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOBFP_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'BFP_ANO'
      Origin = 'BFP_ANO'
    end
    object fdqryLISTA_BORDERO_FOLHA_PGTOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_BORDERO_FOLHA_PGTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_FOLHA_PGTO
    Left = 336
    Top = 160
  end
  object fdqryLISTA_FOLHA_PAG: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoFolhaPagto
    SQL.Strings = (
      'select '
      '    tb_folha_pagamento.flp_empresa,'
      '    tb_folha_pagamento.flp_bordero,'
      '    tb_folha_pagamento.flp_id,'
      '    tb_folha_pagamento.flp_status,'
      '    tb_folha_pagamento.flp_dt_emissao,'
      '    tb_folha_pagamento.flp_dt_pagamento,'
      '    tb_folha_pagamento.flp_colaborador,'
      '    tb_folha_pagamento.flp_usuario,'
      '    tb_folha_pagamento.flp_valor_total,'
      '    tb_folha_pagamento.flp_valor_debito,'
      '    tb_folha_pagamento.flp_valor_credito,'
      '    tb_folha_pagamento.flp_salario_base,'
      '    tb_folha_pagamento.flp_mes,'
      '    tb_folha_pagamento.flp_ano,'
      '    tb_colaborador.col_apelido,'
      '    tb_colaborador.col_nome,'
      '    tb_colaborador.col_cpf,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_colaborador.col_endereco,'
      '    tb_colaborador.col_bairro,'
      '    tb_colaborador.col_numero,'
      '    tb_colaborador.col_complemento,'
      '    tb_colaborador.col_cep,'
      '    tb_colaborador.col_agencia,'
      '    tb_colaborador.col_agencia_dig,'
      '    tb_colaborador.col_conta,'
      '    tb_colaborador.col_conta_dig,'
      '    tb_colaborador.col_banco,'
      '    tb_colaborador.col_cc_ag_dig'
      'from tb_folha_pagamento'
      
        '   left outer join tb_colaborador on (tb_folha_pagamento.flp_emp' +
        'resa = tb_colaborador.col_empresa) and (tb_folha_pagamento.flp_c' +
        'olaborador = tb_colaborador.col_id)'
      
        '   left outer join tb_cidade on (tb_colaborador.col_cidade = tb_' +
        'cidade.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_folha_pagamento.flp_empresa = :flp_empresa)'
      '   and '
      '      (tb_folha_pagamento.flp_bordero = :flp_bordero)'
      '   )')
    Left = 128
    Top = 240
    ParamData = <
      item
        Name = 'FLP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'FLP_BORDERO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FOLHA_PAGFLP_EMPRESA: TIntegerField
      FieldName = 'FLP_EMPRESA'
      Origin = 'FLP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAGFLP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FLP_ID'
      Origin = 'FLP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FOLHA_PAGFLP_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FLP_STATUS'
      Origin = 'FLP_STATUS'
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAGFLP_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'FLP_DT_EMISSAO'
      Origin = 'FLP_DT_EMISSAO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_COLABORADOR: TIntegerField
      DisplayLabel = 'Colaborador'
      FieldName = 'FLP_COLABORADOR'
      Origin = 'FLP_COLABORADOR'
    end
    object fdqryLISTA_FOLHA_PAGFLP_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FLP_USUARIO'
      Origin = 'FLP_USUARIO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor total'
      FieldName = 'FLP_VALOR_TOTAL'
      Origin = 'FLP_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_DEBITO: TBCDField
      DisplayLabel = 'Descontos'
      FieldName = 'FLP_VALOR_DEBITO'
      Origin = 'FLP_VALOR_DEBITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_VALOR_CREDITO: TBCDField
      DisplayLabel = 'Vencimentos'
      FieldName = 'FLP_VALOR_CREDITO'
      Origin = 'FLP_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGFLP_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'FLP_MES'
      Origin = 'FLP_MES'
    end
    object fdqryLISTA_FOLHA_PAGFLP_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'FLP_ANO'
      Origin = 'FLP_ANO'
    end
    object fdqryLISTA_FOLHA_PAGCOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Apelido'
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_FOLHA_PAGCOL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_FOLHA_PAGCOL_CPF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CPF'
      FieldName = 'COL_CPF'
      Origin = 'COL_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryLISTA_FOLHA_PAGCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_FOLHA_PAGFLP_DT_PAGAMENTO: TDateField
      DisplayLabel = 'Dt. Pagamento'
      FieldName = 'FLP_DT_PAGAMENTO'
      Origin = 'FLP_DT_PAGAMENTO'
    end
    object fdqryLISTA_FOLHA_PAGFLP_BORDERO: TIntegerField
      FieldName = 'FLP_BORDERO'
      Origin = 'FLP_BORDERO'
    end
    object fdqryLISTA_FOLHA_PAGEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGCOL_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_ENDERECO'
      Origin = 'COL_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_FOLHA_PAGCOL_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_BAIRRO'
      Origin = 'COL_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_FOLHA_PAGCOL_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_NUMERO'
      Origin = 'COL_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_FOLHA_PAGCOL_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_COMPLEMENTO'
      Origin = 'COL_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_FOLHA_PAGCOL_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_CEP'
      Origin = 'COL_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_FOLHA_PAGFLP_SALARIO_BASE: TBCDField
      DisplayLabel = 'Sal'#225'rio Base'
      FieldName = 'FLP_SALARIO_BASE'
      Origin = 'FLP_SALARIO_BASE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FOLHA_PAGCOL_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'COL_AGENCIA'
      Origin = 'COL_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryLISTA_FOLHA_PAGCOL_AGENCIA_DIG: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dig. AG'
      FieldName = 'COL_AGENCIA_DIG'
      Origin = 'COL_AGENCIA_DIG'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAGCOL_CONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'COL_CONTA'
      Origin = 'COL_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryLISTA_FOLHA_PAGCOL_CONTA_DIG: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dig. Conta'
      FieldName = 'COL_CONTA_DIG'
      Origin = 'COL_CONTA_DIG'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_FOLHA_PAGCOL_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco'
      FieldName = 'COL_BANCO'
      Origin = 'COL_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_FOLHA_PAGCOL_CC_AG_DIG: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CC AG Dig'
      FieldName = 'COL_CC_AG_DIG'
      Origin = 'COL_CC_AG_DIG'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_FOLHA_PAG: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FOLHA_PAG
    Left = 128
    Top = 296
  end
  object fdqryLISTA_COLABORADOR: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoFolhaPagto
    SQL.Strings = (
      'select '
      '    tb_colaborador.col_empresa,'
      '    tb_colaborador.col_id,'
      '    tb_colaborador.col_nome,'
      '    tb_colaborador.col_apelido,'
      '    tb_colaborador.col_dt_nascimento,'
      '    tb_colaborador.col_endereco,'
      '    tb_colaborador.col_bairro,'
      '    tb_colaborador.col_numero,'
      '    tb_colaborador.col_complemento,'
      '    tb_colaborador.col_cidade,'
      '    tb_colaborador.col_cep,'
      '    tb_colaborador.col_funcao,    '
      '    tb_colaborador.col_status,'
      '    tb_colaborador.col_profissao,'
      '    tb_colaborador.col_cpf,'
      '    tb_colaborador.col_rg,'
      '    tb_colaborador.col_estado_civil,'
      '    tb_colaborador.col_dt_cadastro,'
      '    tb_colaborador.col_editado,'
      '    tb_colaborador.col_carteira_trabalho,'
      '    tb_colaborador.col_serie,'
      '    tb_colaborador.col_titulo_eleitor,'
      '    tb_colaborador.col_titulo_zona,'
      '    tb_colaborador.col_titulo_secao,'
      '    tb_colaborador.col_pis,'
      '    tb_colaborador.col_data_admissao,'
      '    tb_colaborador.col_data_afastamento,'
      '    tb_colaborador.col_horario_entrada,'
      '    tb_colaborador.col_intervalo_inciail,'
      '    tb_colaborador.col_intervalo_final,'
      '    tb_colaborador.col_horario_saida,'
      '    tb_colaborador.col_razao_social_registrada,'
      '    tb_colaborador.col_cartao_ponto,'
      '    tb_colaborador.col_salario,'
      '    tb_colaborador.col_salario_valor,'
      '    tb_colaborador.col_selecionado'
      'from tb_colaborador'
      'where '
      '   ('
      '      (tb_colaborador.col_empresa = :col_empresa)'
      '    and'
      '      (tb_colaborador.col_status = '#39'A'#39')'
      '    and not exists(select tb_folha_pagamento.flp_id'
      '                    from tb_folha_pagamento'
      '                    where'
      '                       ('
      
        '                          (tb_folha_pagamento.flp_empresa = :col' +
        '_empresa)'
      '                        and'
      
        '                          (tb_folha_pagamento.flp_bordero = :flp' +
        '_bordero)'
      '                        and'
      
        '                          (tb_folha_pagamento.flp_colaborador = ' +
        'tb_colaborador.col_id)'
      '                       )'
      '                    )'
      '   )'
      'order by tb_colaborador.col_id desc'
      '')
    Left = 328
    Top = 240
    ParamData = <
      item
        Name = 'COL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FLP_BORDERO'
        ParamType = ptInput
      end>
    object fdqryLISTA_COLABORADORCOL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'COL_EMPRESA'
      Origin = 'COL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COLABORADORCOL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'COL_SELECIONADO'
      Origin = 'COL_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_COLABORADORCOL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'COL_ID'
      Origin = 'COL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_COLABORADORCOL_NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'COL_NOME'
      Origin = 'COL_NOME'
      Size = 100
    end
    object fdqryLISTA_COLABORADORCOL_APELIDO: TStringField
      DisplayLabel = 'Apelido'
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      Size = 80
    end
    object fdqryLISTA_COLABORADORCOL_DT_NASCIMENTO: TDateField
      DisplayLabel = 'Data de Nascimento'
      FieldName = 'COL_DT_NASCIMENTO'
      Origin = 'COL_DT_NASCIMENTO'
    end
    object fdqryLISTA_COLABORADORCOL_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'COL_ENDERECO'
      Origin = 'COL_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_COLABORADORCOL_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'COL_BAIRRO'
      Origin = 'COL_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORCOL_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'COL_NUMERO'
      Origin = 'COL_NUMERO'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'COL_COMPLEMENTO'
      Origin = 'COL_COMPLEMENTO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORCOL_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'COL_CIDADE'
      Origin = 'COL_CIDADE'
    end
    object fdqryLISTA_COLABORADORCOL_CEP: TStringField
      DisplayLabel = 'Cep'
      FieldName = 'COL_CEP'
      Origin = 'COL_CEP'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_SALARIO: TBCDField
      DisplayLabel = 'Sal'#225'rio'
      FieldName = 'COL_SALARIO'
      Origin = 'COL_SALARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_COLABORADORCOL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'COL_STATUS'
      Origin = 'COL_STATUS'
      Size = 1
    end
    object fdqryLISTA_COLABORADORCOL_PROFISSAO: TStringField
      DisplayLabel = 'Profiss'#227'o'
      FieldName = 'COL_PROFISSAO'
      Origin = 'COL_PROFISSAO'
      Size = 50
    end
    object fdqryLISTA_COLABORADORCOL_CPF: TStringField
      DisplayLabel = 'CPF'
      FieldName = 'COL_CPF'
      Origin = 'COL_CPF'
      Size = 11
    end
    object fdqryLISTA_COLABORADORCOL_RG: TStringField
      DisplayLabel = 'RG'
      FieldName = 'COL_RG'
      Origin = 'COL_RG'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_ESTADO_CIVIL: TStringField
      DisplayLabel = 'Estado Civil'
      FieldName = 'COL_ESTADO_CIVIL'
      Origin = 'COL_ESTADO_CIVIL'
    end
    object fdqryLISTA_COLABORADORCOL_DT_CADASTRO: TDateField
      DisplayLabel = 'Data de Cadastro'
      FieldName = 'COL_DT_CADASTRO'
      Origin = 'COL_DT_CADASTRO'
    end
    object fdqryLISTA_COLABORADORCOL_EDITADO: TStringField
      DisplayLabel = 'Editado'
      FieldName = 'COL_EDITADO'
      Origin = 'COL_EDITADO'
      Size = 1
    end
    object fdqryLISTA_COLABORADORCOL_FUNCAO: TStringField
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'COL_FUNCAO'
      Origin = 'COL_FUNCAO'
      Size = 1
    end
    object fdqryLISTA_COLABORADORCOL_SERIE: TStringField
      FieldName = 'COL_SERIE'
      Origin = 'COL_SERIE'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_TITULO_ELEITOR: TStringField
      FieldName = 'COL_TITULO_ELEITOR'
      Origin = 'COL_TITULO_ELEITOR'
      Size = 15
    end
    object fdqryLISTA_COLABORADORCOL_TITULO_ZONA: TStringField
      FieldName = 'COL_TITULO_ZONA'
      Origin = 'COL_TITULO_ZONA'
      Size = 5
    end
    object fdqryLISTA_COLABORADORCOL_TITULO_SECAO: TStringField
      FieldName = 'COL_TITULO_SECAO'
      Origin = 'COL_TITULO_SECAO'
    end
    object fdqryLISTA_COLABORADORCOL_PIS: TStringField
      FieldName = 'COL_PIS'
      Origin = 'COL_PIS'
      Size = 15
    end
    object fdqryLISTA_COLABORADORCOL_DATA_ADMISSAO: TDateField
      FieldName = 'COL_DATA_ADMISSAO'
      Origin = 'COL_DATA_ADMISSAO'
    end
    object fdqryLISTA_COLABORADORCOL_DATA_AFASTAMENTO: TDateField
      FieldName = 'COL_DATA_AFASTAMENTO'
      Origin = 'COL_DATA_AFASTAMENTO'
    end
    object fdqryLISTA_COLABORADORCOL_HORARIO_ENTRADA: TTimeField
      FieldName = 'COL_HORARIO_ENTRADA'
      Origin = 'COL_HORARIO_ENTRADA'
    end
    object fdqryLISTA_COLABORADORCOL_INTERVALO_INCIAIL: TTimeField
      FieldName = 'COL_INTERVALO_INCIAIL'
      Origin = 'COL_INTERVALO_INCIAIL'
    end
    object fdqryLISTA_COLABORADORCOL_INTERVALO_FINAL: TTimeField
      FieldName = 'COL_INTERVALO_FINAL'
      Origin = 'COL_INTERVALO_FINAL'
    end
    object fdqryLISTA_COLABORADORCOL_HORARIO_SAIDA: TTimeField
      FieldName = 'COL_HORARIO_SAIDA'
      Origin = 'COL_HORARIO_SAIDA'
    end
    object fdqryLISTA_COLABORADORCOL_RAZAO_SOCIAL_REGISTRADA: TStringField
      FieldName = 'COL_RAZAO_SOCIAL_REGISTRADA'
      Origin = 'COL_RAZAO_SOCIAL_REGISTRADA'
      Size = 80
    end
    object fdqryLISTA_COLABORADORCOL_CARTAO_PONTO: TStringField
      FieldName = 'COL_CARTAO_PONTO'
      Origin = 'COL_CARTAO_PONTO'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_CARTEIRA_TRABALHO: TStringField
      FieldName = 'COL_CARTEIRA_TRABALHO'
      Origin = 'COL_CARTEIRA_TRABALHO'
      Size = 10
    end
    object fdqryLISTA_COLABORADORCOL_SALARIO_VALOR: TBCDField
      DisplayLabel = 'Valor Sal'#225'rio '
      FieldName = 'COL_SALARIO_VALOR'
      Origin = 'COL_SALARIO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dtsLISTA_COLABORADOR: TDataSource
    DataSet = fdqryLISTA_COLABORADOR
    Left = 328
    Top = 288
  end
  object fdqryTB_FOLHA_PAG_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoFolhaPagto
    SQL.Strings = (
      'select '
      '    tb_folha_pag_conf.flc_empresa,'
      '    tb_folha_pag_conf.flc_id,'
      '    tb_folha_pag_conf.flc_banco,'
      '    tb_folha_pag_conf.flc_conta,'
      '    tb_folha_pag_conf.flc_conta_dig,'
      '    tb_folha_pag_conf.flc_agencia,'
      '    tb_folha_pag_conf.flc_agencia_dig,'
      '    tb_folha_pag_conf.flc_ag_conta_dig,'
      '    tb_folha_pag_conf.flc_convenio,'
      '    tb_folha_pag_conf.flc_tipo_servico,'
      '    tb_folha_pag_conf.flc_forma_lancamento,'
      '    tb_folha_pag_conf.flc_camara,'
      '    tb_folha_pag_conf.flc_layout,'
      '    tb_folha_pag_conf.flc_emp_nome,'
      '    tb_folha_pag_conf.flc_emp_tipo_insc,'
      '    tb_folha_pag_conf.flc_emp_numero_inc,'
      '    tb_folha_pag_conf.flc_endereco,'
      '    tb_folha_pag_conf.flc_numero,'
      '    tb_folha_pag_conf.flc_bairro,'
      '    tb_folha_pag_conf.flc_complemento,'
      '    tb_folha_pag_conf.flc_cidade,'
      '    tb_folha_pag_conf.flc_cep,'
      '    tb_folha_pag_conf.flc_caminho_arquivos,'
      '    tb_folha_pag_conf.flc_lote,'
      '    tb_folha_pag_conf.flc_padrao,'
      '    tb_folha_pag_conf.flc_conta_numero,'
      '    tb_folha_pag_conf.flc_conta_banco,'
      '    tb_folha_pag_conf.flc_conta_agencia,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_banco.bco_nome_banco'
      'from tb_folha_pag_conf'
      
        '   left outer join tb_cidade on (tb_folha_pag_conf.flc_cidade = ' +
        'tb_cidade.cid_id)'
      
        '   inner join tb_estado on (tb_cidade.cid_estado = tb_estado.est' +
        '_id)'
      
        '   left outer join tb_banco on (tb_folha_pag_conf.flc_banco = tb' +
        '_banco.bco_codigo_banco)'
      'where '
      '   ('
      '      (tb_folha_pag_conf.flc_empresa = :flc_empresa)'
      '   and '
      '      (tb_folha_pag_conf.flc_id = :flc_id)'
      '   )')
    Left = 520
    Top = 103
    ParamData = <
      item
        Name = 'FLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FLC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FOLHA_PAG_CONFFLC_EMPRESA: TIntegerField
      FieldName = 'FLC_EMPRESA'
      Origin = 'FLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FLC_ID'
      Origin = 'FLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'FLC_BANCO'
      Origin = 'FLC_BANCO'
      Size = 10
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'FLC_CONTA'
      Origin = 'FLC_CONTA'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA_DIG: TStringField
      DisplayLabel = 'Conta Dig'
      FieldName = 'FLC_CONTA_DIG'
      Origin = 'FLC_CONTA_DIG'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'FLC_AGENCIA'
      Origin = 'FLC_AGENCIA'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA_DIG: TStringField
      DisplayLabel = 'Ag'#234'ncia Dig'
      FieldName = 'FLC_AGENCIA_DIG'
      Origin = 'FLC_AGENCIA_DIG'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_AG_CONTA_DIG: TStringField
      DisplayLabel = 'Ag / CC Dig'
      FieldName = 'FLC_AG_CONTA_DIG'
      Origin = 'FLC_AG_CONTA_DIG'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_TIPO_SERVICO: TStringField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'FLC_TIPO_SERVICO'
      Origin = 'FLC_TIPO_SERVICO'
      Size = 2
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_FORMA_LANCAMENTO: TStringField
      DisplayLabel = 'Fomra Lan'#231'amento'
      FieldName = 'FLC_FORMA_LANCAMENTO'
      Origin = 'FLC_FORMA_LANCAMENTO'
      Size = 2
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONVENIO: TStringField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'FLC_CONVENIO'
      Origin = 'FLC_CONVENIO'
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_LAYOUT: TStringField
      DisplayLabel = 'Layout'
      FieldName = 'FLC_LAYOUT'
      Origin = 'FLC_LAYOUT'
      Size = 3
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_EMP_NOME: TStringField
      DisplayLabel = 'Nome da Empresa'
      FieldName = 'FLC_EMP_NOME'
      Origin = 'FLC_EMP_NOME'
      Size = 30
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_EMP_TIPO_INSC: TStringField
      DisplayLabel = 'Tipo Inscri'#231#227'o'
      FieldName = 'FLC_EMP_TIPO_INSC'
      Origin = 'FLC_EMP_TIPO_INSC'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_EMP_NUMERO_INC: TStringField
      DisplayLabel = 'N'#250'mero Inscri'#231#227'o'
      FieldName = 'FLC_EMP_NUMERO_INC'
      Origin = 'FLC_EMP_NUMERO_INC'
      Size = 14
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'FLC_ENDERECO'
      Origin = 'FLC_ENDERECO'
      Size = 30
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'FLC_NUMERO'
      Origin = 'FLC_NUMERO'
      Size = 5
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'FLC_COMPLEMENTO'
      Origin = 'FLC_COMPLEMENTO'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'FLC_CIDADE'
      Origin = 'FLC_CIDADE'
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'FLC_CEP'
      Origin = 'FLC_CEP'
      Size = 8
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CAMINHO_ARQUIVOS: TStringField
      DisplayLabel = 'Caminho Arquivos'
      FieldName = 'FLC_CAMINHO_ARQUIVOS'
      Origin = 'FLC_CAMINHO_ARQUIVOS'
      Size = 200
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_LOTE: TIntegerField
      DisplayLabel = 'Lote'
      FieldName = 'FLC_LOTE'
      Origin = 'FLC_LOTE'
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CAMARA: TStringField
      DisplayLabel = 'C'#226'mara'
      FieldName = 'FLC_CAMARA'
      Origin = 'FLC_CAMARA'
      Size = 3
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'FLC_BAIRRO'
      Origin = 'FLC_BAIRRO'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'FLC_PADRAO'
      Origin = 'FLC_PADRAO'
      Size = 1
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA_NUMERO: TStringField
      DisplayLabel = 'Conta Movimentar'
      FieldName = 'FLC_CONTA_NUMERO'
      Origin = 'FLC_CONTA_NUMERO'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA_BANCO: TStringField
      DisplayLabel = 'Banco Conta'
      FieldName = 'FLC_CONTA_BANCO'
      Origin = 'FLC_CONTA_BANCO'
      Size = 10
    end
    object fdqryTB_FOLHA_PAG_CONFFLC_CONTA_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia Conta'
      FieldName = 'FLC_CONTA_AGENCIA'
      Origin = 'FLC_CONTA_AGENCIA'
      Size = 15
    end
    object fdqryTB_FOLHA_PAG_CONFCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_FOLHA_PAG_CONFEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryTB_FOLHA_PAG_CONFBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsTB_FOLHA_PAG_CONF: TDataSource
    DataSet = fdqryTB_FOLHA_PAG_CONF
    Left = 520
    Top = 159
  end
end
