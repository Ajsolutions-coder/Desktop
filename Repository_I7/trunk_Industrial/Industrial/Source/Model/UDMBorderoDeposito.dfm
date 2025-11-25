object DMBorderoDeposito: TDMBorderoDeposito
  OldCreateOrder = False
  Height = 359
  Width = 678
  object fdtrnsBorderoDeposito: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 32
  end
  object fdqryLISTA_BORDERO_DEPOSITO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoDeposito
    SQL.Strings = (
      'select '
      '    tb_bordero_deposito.bdd_empresa,'
      '    tb_bordero_deposito.bdd_id,'
      '    tb_bordero_deposito.bdd_banco,'
      '    tb_bordero_deposito.bdd_banco_agencia,'
      '    tb_bordero_deposito.bdd_conta,'
      '    tb_bordero_deposito.bdd_dt_lancamento,'
      '    tb_bordero_deposito.bdd_dt_emissao,'
      '    tb_bordero_deposito.bdd_dt_deposito,'
      '    tb_bordero_deposito.bdd_quantidade_cheque,'
      '    tb_bordero_deposito.bdd_valor_cheque,'
      '    tb_bordero_deposito.bdd_usuario,'
      '    tb_bordero_deposito.bdd_status,    '
      '    tb_bordero_deposito.bdd_desconto,'
      '    tb_bordero_deposito.bdd_valor_desconto,'
      '    tb_bordero_deposito.bdd_valor_dinheiro,'
      '    tb_bordero_deposito.bdd_caixa,'
      '    tb_bordero_deposito.bdd_valor_deposito,'
      '    tb_bordero_deposito.bdd_valor_total,'
      '    tb_banco.bco_nome_banco,    '
      '    tb_bordero_deposito.bdd_plano_contas,'
      '    tb_bordero_deposito.bdd_taxa_mensal,'
      '    tb_bordero_deposito.bdd_dt_base_desconto,'
      '    tb_bordero_deposito.bdd_tipo,'
      '    tb_bordero_deposito.bdd_caixa_deposito,'
      '    tb_caixa.cax_descricao'
      'from tb_bordero_deposito'
      
        '   left outer join tb_banco on (tb_bordero_deposito.bdd_banco = ' +
        'tb_banco.bco_codigo_banco)'
      
        '   left outer join tb_caixa on (tb_bordero_deposito.bdd_caixa_de' +
        'posito = tb_caixa.cax_id)'
      'where '
      '   ('
      '      (tb_bordero_deposito.bdd_empresa = :bdd_empresa)'
      '   and '
      '      (tb_bordero_deposito.bdd_dt_emissao = :bdd_dt_emissao)'
      '   )'
      'order by tb_bordero_deposito.bdd_id desc')
    Left = 99
    Top = 97
    ParamData = <
      item
        Name = 'BDD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDD_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_DEPOSITOBDD_EMPRESA: TIntegerField
      FieldName = 'BDD_EMPRESA'
      Origin = 'BDD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDD_ID'
      Origin = 'BDD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'BDD_BANCO'
      Origin = 'BDD_BANCO'
      Size = 10
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BDD_BANCO_AGENCIA'
      Origin = 'BDD_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'BDD_CONTA'
      Origin = 'BDD_CONTA'
      Size = 15
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDD_DT_LANCAMENTO'
      Origin = 'BDD_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'BDD_DT_EMISSAO'
      Origin = 'BDD_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_QUANTIDADE_CHEQUE: TIntegerField
      DisplayLabel = 'Qtde Cheque'
      FieldName = 'BDD_QUANTIDADE_CHEQUE'
      Origin = 'BDD_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Total de Cheques'
      FieldName = 'BDD_VALOR_CHEQUE'
      Origin = 'BDD_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_USUARIO: TIntegerField
      FieldName = 'BDD_USUARIO'
      Origin = 'BDD_USUARIO'
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDD_STATUS'
      Origin = 'BDD_STATUS'
      Size = 1
    end
    object fdqryLISTA_BORDERO_DEPOSITOBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_DESCONTO: TBCDField
      DisplayLabel = 'Desconto (%)'
      FieldName = 'BDD_DESCONTO'
      Origin = 'BDD_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BDD_VALOR_DESCONTO'
      Origin = 'BDD_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Dinheiro'
      FieldName = 'BDD_VALOR_DINHEIRO'
      Origin = 'BDD_VALOR_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_CAIXA: TBCDField
      DisplayLabel = 'Caixa'
      FieldName = 'BDD_CAIXA'
      Origin = 'BDD_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_VALOR_DEPOSITO: TBCDField
      DisplayLabel = 'Valor Dep'#243'sito'
      FieldName = 'BDD_VALOR_DEPOSITO'
      Origin = 'BDD_VALOR_DEPOSITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'BDD_VALOR_TOTAL'
      Origin = 'BDD_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITOCAX_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o caixa'
      FieldName = 'CAX_DESCRICAO'
      Origin = 'CAX_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano de Contas'
      FieldName = 'BDD_PLANO_CONTAS'
      Origin = 'BDD_PLANO_CONTAS'
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_TAXA_MENSAL: TBCDField
      DisplayLabel = 'Tx. Mensal'
      FieldName = 'BDD_TAXA_MENSAL'
      Origin = 'BDD_TAXA_MENSAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_DT_BASE_DESCONTO: TDateField
      DisplayLabel = 'Dt. Base Desconto'
      FieldName = 'BDD_DT_BASE_DESCONTO'
      Origin = 'BDD_DT_BASE_DESCONTO'
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_TIPO: TStringField
      DisplayLabel = 'Tipo Movimenta'#231#227'o'
      FieldName = 'BDD_TIPO'
      Origin = 'BDD_TIPO'
      Size = 1
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO: TIntegerField
      DisplayLabel = 'Caixa Deposito'
      FieldName = 'BDD_CAIXA_DEPOSITO'
      Origin = 'BDD_CAIXA_DEPOSITO'
    end
    object fdqryLISTA_BORDERO_DEPOSITOBDD_DT_DEPOSITO: TDateField
      DisplayLabel = 'Dt. Dep'#243'sito'
      FieldName = 'BDD_DT_DEPOSITO'
      Origin = 'BDD_DT_DEPOSITO'
    end
  end
  object fdqryTB_BORDERO_DEPOSITO: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_DEPOSITOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoDeposito
    SQL.Strings = (
      'select '
      '    tb_bordero_deposito.bdd_empresa,'
      '    tb_bordero_deposito.bdd_id,'
      '    tb_bordero_deposito.bdd_plano_contas,'
      '    tb_bordero_deposito.bdd_banco,'
      '    tb_bordero_deposito.bdd_banco_agencia,'
      '    tb_bordero_deposito.bdd_conta,'
      '    tb_bordero_deposito.bdd_dt_lancamento,'
      '    tb_bordero_deposito.bdd_dt_emissao,'
      '    tb_bordero_deposito.bdd_dt_deposito,'
      '    tb_bordero_deposito.bdd_dt_base_desconto,'
      '    tb_bordero_deposito.bdd_taxa_mensal,'
      '    tb_bordero_deposito.bdd_quantidade_cheque,'
      '    tb_bordero_deposito.bdd_valor_cheque,'
      '    tb_bordero_deposito.bdd_usuario,'
      '    tb_bordero_deposito.bdd_status,'
      '    tb_bordero_deposito.bdd_tipo, '
      '    tb_bordero_deposito.bdd_desconto,'
      '    tb_bordero_deposito.bdd_valor_desconto,'
      '    tb_bordero_deposito.bdd_valor_dinheiro,'
      '    tb_bordero_deposito.bdd_caixa,'
      '    tb_bordero_deposito.bdd_caixa_deposito,'
      '    tb_bordero_deposito.bdd_valor_deposito,'
      '    tb_bordero_deposito.bdd_valor_total'
      'from tb_bordero_deposito'
      'where '
      '   ('
      '      (tb_bordero_deposito.bdd_empresa = :bdd_empresa)'
      '   and '
      '      (tb_bordero_deposito.bdd_id = :bdd_id)'
      '   )')
    Left = 299
    Top = 97
    ParamData = <
      item
        Name = 'BDD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDD_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_DEPOSITOBDD_EMPRESA: TIntegerField
      FieldName = 'BDD_EMPRESA'
      Origin = 'BDD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDD_ID'
      Origin = 'BDD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_BANCO: TStringField
      FieldName = 'BDD_BANCO'
      Origin = 'BDD_BANCO'
      Size = 10
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_BANCO_AGENCIA: TStringField
      FieldName = 'BDD_BANCO_AGENCIA'
      Origin = 'BDD_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_CONTA: TStringField
      FieldName = 'BDD_CONTA'
      Origin = 'BDD_CONTA'
      Size = 15
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDD_DT_LANCAMENTO'
      Origin = 'BDD_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_DT_EMISSAO: TDateField
      FieldName = 'BDD_DT_EMISSAO'
      Origin = 'BDD_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_QUANTIDADE_CHEQUE: TIntegerField
      FieldName = 'BDD_QUANTIDADE_CHEQUE'
      Origin = 'BDD_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_VALOR_CHEQUE: TBCDField
      FieldName = 'BDD_VALOR_CHEQUE'
      Origin = 'BDD_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_USUARIO: TIntegerField
      FieldName = 'BDD_USUARIO'
      Origin = 'BDD_USUARIO'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_DT_DEPOSITO: TDateField
      DisplayLabel = 'Dt. Dep'#243'sito'
      FieldName = 'BDD_DT_DEPOSITO'
      Origin = 'BDD_DT_DEPOSITO'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_STATUS: TStringField
      FieldName = 'BDD_STATUS'
      Origin = 'BDD_STATUS'
      Size = 1
    end
    object fdqryTB_BORDERO_DEPOSITOFC_QTDE_CHEQUE: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_DEPOSITOFC_TOTAL_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BDD_VALOR_DESCONTO'
      Origin = 'BDD_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_DESCONTO: TBCDField
      DisplayLabel = 'Desconto (%)'
      FieldName = 'BDD_DESCONTO'
      Origin = 'BDD_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO: TBCDField
      DisplayLabel = 'Valor Dinheiro'
      FieldName = 'BDD_VALOR_DINHEIRO'
      Origin = 'BDD_VALOR_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_CAIXA: TBCDField
      DisplayLabel = 'Caixa'
      FieldName = 'BDD_CAIXA'
      Origin = 'BDD_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_VALOR_DEPOSITO: TBCDField
      DisplayLabel = 'Valor Dep'#243'sito'
      FieldName = 'BDD_VALOR_DEPOSITO'
      Origin = 'BDD_VALOR_DEPOSITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'BDD_VALOR_TOTAL'
      Origin = 'BDD_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_DEPOSITOFC_TOTAL_DEPOSITO: TCurrencyField
      DisplayLabel = 'Total Dep'#243'sito'
      DisplayWidth = 10
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DEPOSITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_DEPOSITOFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_PLANO_CONTAS: TIntegerField
      DisplayLabel = 'Plano Contas'
      FieldName = 'BDD_PLANO_CONTAS'
      Origin = 'BDD_PLANO_CONTAS'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_DT_BASE_DESCONTO: TDateField
      DisplayLabel = 'Dt. Base Desconto'
      FieldName = 'BDD_DT_BASE_DESCONTO'
      Origin = 'BDD_DT_BASE_DESCONTO'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_TAXA_MENSAL: TBCDField
      DisplayLabel = 'Taxa Mensal Desconto'
      FieldName = 'BDD_TAXA_MENSAL'
      Origin = 'BDD_TAXA_MENSAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_DEPOSITOFC_VALOR_DESCONTO: TCurrencyField
      DisplayLabel = 'Valor Descontado'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_TIPO: TStringField
      DisplayLabel = 'Tipo Movimenta'#231#227'o'
      FieldName = 'BDD_TIPO'
      Origin = 'BDD_TIPO'
      Size = 1
    end
    object fdqryTB_BORDERO_DEPOSITOBDD_CAIXA_DEPOSITO: TIntegerField
      DisplayLabel = 'Caixa Dep'#243'sito'
      FieldName = 'BDD_CAIXA_DEPOSITO'
      Origin = 'BDD_CAIXA_DEPOSITO'
    end
  end
  object dsLISTA_BORDERO_DEPOSITO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_DEPOSITO
    Left = 99
    Top = 153
  end
  object dsTB_BORDERO_DEPOSITO: TDataSource
    DataSet = fdqryTB_BORDERO_DEPOSITO
    Left = 299
    Top = 161
  end
  object dsLISTA_BORDERO_DEPOSITO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_DEPOSITO_ITEM
    Left = 99
    Top = 265
  end
  object fdqryLISTA_BORDERO_DEPOSITO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoDeposito
    SQL.Strings = (
      'select '
      '    tb_bordero_deposito_cheque.bddc_empresa,'
      '    tb_bordero_deposito_cheque.bddc_bordero_deposito,'
      '    tb_bordero_deposito_cheque.bddc_sequencial,'
      '    tb_bordero_deposito_cheque.bddc_cheque_recebido,'
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_caixa,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_banco.bco_nome_banco,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      
        '    (tb_cheque_recebido.chr_dt_vencimento - tb_bordero_deposito.' +
        'bdd_dt_base_desconto) as dias_vencimento,'
      
        '    case when ((tb_cheque_recebido.chr_dt_vencimento > tb_border' +
        'o_deposito.bdd_dt_base_desconto) and (tb_bordero_deposito.bdd_ta' +
        'xa_mensal > 0))'
      
        '       then (tb_cheque_recebido.chr_valor_cheque * tb_bordero_de' +
        'posito.bdd_taxa_mensal / 30 *(tb_cheque_recebido.chr_dt_vencimen' +
        'to - tb_bordero_deposito.bdd_dt_base_desconto) / 100 ) '
      '       else 0'
      
        '    end as valor_descontado                                     ' +
        '                   '
      'from tb_bordero_deposito_cheque'
      
        '   left outer join tb_bordero_deposito on (tb_bordero_deposito_c' +
        'heque.bddc_empresa = tb_bordero_deposito.bdd_empresa) and (tb_bo' +
        'rdero_deposito_cheque.bddc_bordero_deposito = tb_bordero_deposit' +
        'o.bdd_id)'
      
        '   left outer join tb_cheque_recebido on (tb_bordero_deposito_ch' +
        'eque.bddc_empresa = tb_cheque_recebido.chr_empresa) and (tb_bord' +
        'ero_deposito_cheque.bddc_cheque_recebido = tb_cheque_recebido.ch' +
        'r_id)'
      
        '   left outer join tb_banco on (tb_cheque_recebido.chr_banco = t' +
        'b_banco.bco_codigo_banco)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_empresa' +
        ' = tb_cliente.cli_empresa) and (tb_cheque_recebido.chr_cliente =' +
        ' tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_deposito_cheque.bddc_empresa = :bddc_empresa)'
      '   and '
      
        '      (tb_bordero_deposito_cheque.bddc_bordero_deposito = :bddc_' +
        'bordero_deposito)'
      '   )'
      'order by tb_bordero_deposito_cheque.bddc_sequencial')
    Left = 99
    Top = 209
    ParamData = <
      item
        Name = 'BDDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDDC_BORDERO_DEPOSITO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMBDDC_EMPRESA: TIntegerField
      FieldName = 'BDDC_EMPRESA'
      Origin = 'BDDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMBDDC_BORDERO_DEPOSITO: TIntegerField
      FieldName = 'BDDC_BORDERO_DEPOSITO'
      Origin = 'BDDC_BORDERO_DEPOSITO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMBDDC_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'BDDC_SEQUENCIAL'
      Origin = 'BDDC_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMBDDC_CHEQUE_RECEBIDO: TIntegerField
      FieldName = 'BDDC_CHEQUE_RECEBIDO'
      Origin = 'BDDC_CHEQUE_RECEBIDO'
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo '
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_SITUACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_NUMERO_CHEQUE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      Size = 15
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_NUMERO_AGENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_NUMERO_CONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_VALOR_CHEQUE: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Cheque'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMCHR_CAIXA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'CHR_CAIXA'
      Origin = 'CHR_CAIXA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMDIAS_VENCIMENTO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Dias Vencto'
      FieldName = 'DIAS_VENCIMENTO'
      Origin = 'DIAS_VENCIMENTO'
    end
    object fdqryLISTA_BORDERO_DEPOSITO_ITEMVALOR_DESCONTADO: TBCDField
      DisplayLabel = 'Valor Descontado'
      FieldName = 'VALOR_DESCONTADO'
      Origin = 'VALOR_DESCONTADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object fdqryRELATORIO_BORDERO_DEPOSITO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoDeposito
    SQL.Strings = (
      'select '
      '    tb_bordero_deposito.bdd_id,'
      '    tb_bordero_deposito.bdd_dt_emissao,'
      '    tb_bordero_deposito.bdd_dt_deposito,'
      '    tb_bordero_deposito.bdd_status,'
      '    tb_bordero_deposito.bdd_conta,'
      '    tb_bordero_deposito.bdd_banco_agencia,'
      '    tb_bordero_deposito.bdd_desconto,'
      '    tb_bordero_deposito.bdd_valor_desconto,'
      '    tb_bordero_deposito.bdd_valor_dinheiro,'
      '    tb_bordero_deposito.bdd_caixa,'
      '    tb_bordero_deposito.bdd_valor_deposito,'
      '    tb_bordero_deposito.bdd_valor_total,'
      '    tb_bordero_deposito.bdd_dt_base_desconto,'
      '    tb_bordero_deposito.bdd_taxa_mensal,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    case  tb_cheque_recebido.chr_sistema'
      '       WHEN '#39'S'#39' THEN '#39'SIM'#39
      '       WHEN '#39'N'#39' THEN '#39'NAO'#39
      '    end as chr_sistema,'
      '    tb_cheque_recebido.chr_cliente,'
      '    tb_bordero_deposito_cheque.bddc_empresa,'
      '    tb_bordero_deposito_cheque.bddc_bordero_deposito,'
      '    tb_bordero_deposito_cheque.bddc_cheque_recebido,'
      
        '    case when ((tb_cheque_recebido.chr_dt_vencimento > tb_border' +
        'o_deposito.bdd_dt_base_desconto) and (tb_bordero_deposito.bdd_ta' +
        'xa_mensal > 0))'
      
        '       then (tb_cheque_recebido.chr_valor_cheque * tb_bordero_de' +
        'posito.bdd_taxa_mensal / 30 *(tb_cheque_recebido.chr_dt_vencimen' +
        'to - tb_bordero_deposito.bdd_dt_base_desconto) / 100 ) '
      '       else 0'
      '    end as valor_descontado,'
      '    tb_banco.bco_nome_banco,'
      '    tb_cheque_emitente.emt_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_banco1.bco_nome_banco'
      'from tb_bordero_deposito_cheque'
      
        '   left outer join tb_bordero_deposito on (tb_bordero_deposito_c' +
        'heque.bddc_empresa = tb_bordero_deposito.bdd_empresa) and (tb_bo' +
        'rdero_deposito_cheque.bddc_bordero_deposito = tb_bordero_deposit' +
        'o.bdd_id)'
      
        '   left outer join tb_banco tb_banco1 on (tb_bordero_deposito.bd' +
        'd_banco = tb_banco1.bco_codigo_banco)'
      
        '   left outer join tb_cheque_recebido on (tb_bordero_deposito_ch' +
        'eque.bddc_empresa = tb_cheque_recebido.chr_empresa) and (tb_bord' +
        'ero_deposito_cheque.bddc_cheque_recebido = tb_cheque_recebido.ch' +
        'r_id)'
      
        '   left outer join tb_banco on (tb_cheque_recebido.chr_banco = t' +
        'b_banco.bco_codigo_banco)'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and (tb_cheque_rec' +
        'ebido.chr_numero_agencia = tb_cheque_emitente.emt_agencia) and (' +
        'tb_cheque_recebido.chr_numero_conta = tb_cheque_emitente.emt_con' +
        'ta)'
      
        '   left outer join tb_cliente on (tb_cheque_recebido.chr_cliente' +
        ' = tb_cliente.cli_id)'
      'where '
      '   ('
      '      (tb_bordero_deposito_cheque.bddc_empresa = :bdd_empresa)'
      '   and '
      '      (tb_bordero_deposito.bdd_id = :bdd_id)'
      '   )'
      'order by tb_bordero_deposito_cheque.bddc_sequencial')
    Left = 504
    Top = 88
    ParamData = <
      item
        Name = 'BDD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDD_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_ID: TIntegerField
      FieldName = 'BDD_ID'
      Origin = 'BDD_ID'
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_DT_EMISSAO: TDateField
      FieldName = 'BDD_DT_EMISSAO'
      Origin = 'BDD_DT_EMISSAO'
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_STATUS: TStringField
      FieldName = 'BDD_STATUS'
      Origin = 'BDD_STATUS'
      Size = 1
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_CONTA: TStringField
      FieldName = 'BDD_CONTA'
      Origin = 'BDD_CONTA'
      Size = 15
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_BANCO_AGENCIA: TStringField
      FieldName = 'BDD_BANCO_AGENCIA'
      Origin = 'BDD_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_ID: TIntegerField
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_NUMERO_CHEQUE: TStringField
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_NUMERO_CONTA: TStringField
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_NUMERO_AGENCIA: TStringField
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_DT_EMISSAO: TDateField
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_DT_VENCIMENTO: TDateField
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_VALOR_CHEQUE: TBCDField
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_BANCO: TStringField
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_SISTEMA: TStringField
      FieldName = 'CHR_SISTEMA'
      Origin = 'CHR_SISTEMA'
      FixedChar = True
      Size = 3
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDDC_EMPRESA: TIntegerField
      FieldName = 'BDDC_EMPRESA'
      Origin = 'BDDC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDDC_BORDERO_DEPOSITO: TIntegerField
      FieldName = 'BDDC_BORDERO_DEPOSITO'
      Origin = 'BDDC_BORDERO_DEPOSITO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDDC_CHEQUE_RECEBIDO: TIntegerField
      FieldName = 'BDDC_CHEQUE_RECEBIDO'
      Origin = 'BDDC_CHEQUE_RECEBIDO'
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBCO_NOME_BANCO: TStringField
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      Size = 80
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOEMT_RSOCIAL_NOME: TStringField
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBCO_NOME_BANCO_1: TStringField
      FieldName = 'BCO_NOME_BANCO_1'
      Origin = 'BCO_NOME_BANCO'
      Size = 80
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_DESCONTO: TBCDField
      FieldName = 'BDD_DESCONTO'
      Origin = 'BDD_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_VALOR_DESCONTO: TBCDField
      FieldName = 'BDD_VALOR_DESCONTO'
      Origin = 'BDD_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_VALOR_DINHEIRO: TBCDField
      FieldName = 'BDD_VALOR_DINHEIRO'
      Origin = 'BDD_VALOR_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_CAIXA: TBCDField
      FieldName = 'BDD_CAIXA'
      Origin = 'BDD_CAIXA'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_VALOR_DEPOSITO: TBCDField
      FieldName = 'BDD_VALOR_DEPOSITO'
      Origin = 'BDD_VALOR_DEPOSITO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_VALOR_TOTAL: TBCDField
      FieldName = 'BDD_VALOR_TOTAL'
      Origin = 'BDD_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_DT_BASE_DESCONTO: TDateField
      FieldName = 'BDD_DT_BASE_DESCONTO'
      Origin = 'BDD_DT_BASE_DESCONTO'
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_TAXA_MENSAL: TBCDField
      FieldName = 'BDD_TAXA_MENSAL'
      Origin = 'BDD_TAXA_MENSAL'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOVALOR_DESCONTADO: TBCDField
      FieldName = 'VALOR_DESCONTADO'
      Origin = 'VALOR_DESCONTADO'
      Precision = 18
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCHR_CLIENTE: TIntegerField
      FieldName = 'CHR_CLIENTE'
      Origin = 'CHR_CLIENTE'
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryRELATORIO_BORDERO_DEPOSITOBDD_DT_DEPOSITO: TDateField
      DisplayLabel = 'Data Dep'#243'sito'
      FieldName = 'BDD_DT_DEPOSITO'
      Origin = 'BDD_DT_DEPOSITO'
    end
  end
  object frxdbdtstRELATORIO_BORDERO_DEPOSITO: TfrxDBDataset
    UserName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDD_ID=BDD_ID'
      'BDD_DT_EMISSAO=BDD_DT_EMISSAO'
      'BDD_STATUS=BDD_STATUS'
      'BDD_CONTA=BDD_CONTA'
      'BDD_BANCO_AGENCIA=BDD_BANCO_AGENCIA'
      'CHR_ID=CHR_ID'
      'CHR_NUMERO_CHEQUE=CHR_NUMERO_CHEQUE'
      'CHR_NUMERO_CONTA=CHR_NUMERO_CONTA'
      'CHR_NUMERO_AGENCIA=CHR_NUMERO_AGENCIA'
      'CHR_DT_EMISSAO=CHR_DT_EMISSAO'
      'CHR_DT_VENCIMENTO=CHR_DT_VENCIMENTO'
      'CHR_VALOR_CHEQUE=CHR_VALOR_CHEQUE'
      'CHR_BANCO=CHR_BANCO'
      'CHR_SISTEMA=CHR_SISTEMA'
      'BDDC_EMPRESA=BDDC_EMPRESA'
      'BDDC_BORDERO_DEPOSITO=BDDC_BORDERO_DEPOSITO'
      'BDDC_CHEQUE_RECEBIDO=BDDC_CHEQUE_RECEBIDO'
      'BCO_NOME_BANCO=BCO_NOME_BANCO'
      'EMT_RSOCIAL_NOME=EMT_RSOCIAL_NOME'
      'BCO_NOME_BANCO_1=BCO_NOME_BANCO_1'
      'BDD_DESCONTO=BDD_DESCONTO'
      'BDD_VALOR_DESCONTO=BDD_VALOR_DESCONTO'
      'BDD_VALOR_DINHEIRO=BDD_VALOR_DINHEIRO'
      'BDD_CAIXA=BDD_CAIXA'
      'BDD_VALOR_DEPOSITO=BDD_VALOR_DEPOSITO'
      'BDD_VALOR_TOTAL=BDD_VALOR_TOTAL'
      'BDD_DT_BASE_DESCONTO=BDD_DT_BASE_DESCONTO'
      'BDD_TAXA_MENSAL=BDD_TAXA_MENSAL'
      'VALOR_DESCONTADO=VALOR_DESCONTADO'
      'CHR_CLIENTE=CHR_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'BDD_DT_DEPOSITO=BDD_DT_DEPOSITO')
    DataSet = fdqryRELATORIO_BORDERO_DEPOSITO
    BCDToCurrency = False
    Left = 504
    Top = 152
  end
  object frxrprtRELATORIO_BORDERO_DEPOSITO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43496.419073368060000000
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
      ''
      'begin'
      ''
      'end.')
    Left = 504
    Top = 216
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
        DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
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
    object RelBorderoDeposito: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 1.000000000000000000
      RightMargin = 1.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 287.244280000000000000
        Width = 786.142240000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
        DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOCHR_ID: TfrxMemoView
          Top = 2.000000000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_ID'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_ID"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOCHR_NUMERO_CHEQUE: TfrxMemoView
          Left = 51.370130000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_NUMERO_CHEQUE'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_NUMERO_CHEQUE"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOCHR_NUMERO_CONTA: TfrxMemoView
          Left = 115.094620000000000000
          Top = 2.000000000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_NUMERO_CONTA'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_NUMERO_CONTA"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOCHR_NUMERO_AGENCIA: TfrxMemoView
          Left = 173.637910000000000000
          Top = 2.000000000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_NUMERO_AGENCIA'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_NUMERO_AGENCIA"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOCHR_DT_EMISSAO: TfrxMemoView
          Left = 225.008040000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_DT_EMISSAO'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOCHR_DT_VENCIMENTO: TfrxMemoView
          Left = 286.850650000000000000
          Top = 2.000000000000000000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          DataField = 'CHR_DT_VENCIMENTO'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOCHR_VALOR_CHEQUE: TfrxMemoView
          Left = 350.559370000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_VALOR_CHEQUE'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_VALOR_CHEQUE"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOBCO_NOME_BANCO: TfrxMemoView
          Left = 426.000310000000000000
          Top = 2.000000000000000000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          DataField = 'BCO_NOME_BANCO'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BCO_NOME_BANCO"]')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOEMT_RSOCIAL_NOME: TfrxMemoView
          Left = 544.520099999999900000
          Top = 2.000000000000000000
          Width = 211.653680000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_CLIENTE"] - [frxDBD' +
              'atasetRELATORIO_BORDERO_DEPOSITO."CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 758.000000000000000000
          Top = 2.000000000000000000
          Width = 28.133890000000000000
          Height = 15.118120000000000000
          DataField = 'CHR_SISTEMA'
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_SISTEMA"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 472.441250000000000000
        Width = 786.142240000000000000
        object Memo4: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 710.551640000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 87.708720000000000000
        Top = 18.897650000000000000
        Width = 786.142240000000000000
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 374.173470000000000000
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
          Top = 38.015770000000010000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              'Border'#244' n'#250'mero: [frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_ID"' +
              ']')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 68.031540000000010000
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
          Top = 68.031583940000000000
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
          Top = 68.031583940000000000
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
          Left = 392.653977800000000000
          Top = 5.000000000000000000
          Width = 359.055118110000000000
          Height = 78.897637800000000000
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
          Top = 68.031540000000010000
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
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 99.677216610000000000
        Top = 166.299320000000000000
        Width = 786.142240000000000000
        Condition = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_ID"'
        object Memo21: TfrxMemoView
          Align = baClient
          Width = 786.142240000000000000
          Height = 99.677216610000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 0.220470000000000000
          Top = 1.559059999999988000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt Dep'#243'sito:')
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_BORDERO_DEPOSITOBDD_DT_EMISSAO: TfrxMemoView
          Left = 83.929190000000000000
          Top = 1.559059999999988000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_DT_DEPOSITO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 183.393940000000000000
          Top = 1.559059999999988000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Conta:')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 233.527830000000000000
          Top = 1.559059999999988000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_CONTA"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 332.598640000000000000
          Top = 1.559059999999988000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Ag'#234'ncia:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 397.630180000000000000
          Top = 1.559059999999988000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_BANCO_AGENCIA"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 0.220470000000000000
          Top = 22.559059999999990000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Banco:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 48.591220000000000000
          Top = 22.559059999999990000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BCO_NOME_BANCO_1"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Top = 81.267779999999990000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 51.370130000000000000
          Top = 81.267779999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Cheque')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 115.094620000000000000
          Top = 81.267779999999990000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'N'#186' Conta')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 173.637910000000000000
          Top = 81.267779999999990000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Ag'#234'ncia')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 225.008040000000000000
          Top = 81.267779999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Emiss'#227'o')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 286.850650000000000000
          Top = 81.267779999999990000
          Width = 60.472440940000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt Vcto')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 348.559370000000000000
          Top = 81.267779999999990000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Cheque')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 426.000310000000000000
          Top = 81.267779999999990000
          Width = 117.165430000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Banco')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 544.520100000000000000
          Top = 81.267779999999990000
          Width = 211.653680000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 0.220470000000000000
          Top = 45.267779999999990000
          Width = 786.141566300000000000
          Height = 34.015748030000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'Cheques Dep'#243'sitados')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 266.465060000000000000
          Top = 22.559059999999990000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Taxa:')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 323.370750000000000000
          Top = 22.559059999999990000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_TAXA_MENSAL"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 386.189550000000000000
          Top = 22.559059999999990000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt Base:')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 455.780150000000000000
          Top = 22.559059999999990000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_DT_BASE_DESCONTO"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 758.000000000000000000
          Top = 81.700680000000000000
          Width = 28.133890000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BORDERO_DEPOSITO
          DataSetName = 'frxDBDatasetRELATORIO_BORDERO_DEPOSITO'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Tipo')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 83.677180000000010000
        Top = 366.614410000000000000
        Width = 786.142240000000000000
        object Memo31: TfrxMemoView
          Left = 591.630490000000000000
          Top = 1.000000000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Border'#244':')
          ParentFont = False
          WordWrap = False
        end
        object Memo32: TfrxMemoView
          Left = 671.236860000000000000
          Top = 1.000000000000000000
          Width = 94.488191420000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo33: TfrxMemoView
          Left = 20.338590000000000000
          Top = 1.000000000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde: ')
          ParentFont = False
          WordWrap = False
        end
        object Memo34: TfrxMemoView
          Left = 57.913420000000000000
          Top = 1.000000000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo35: TfrxMemoView
          Left = 113.196970000000000000
          Top = 1.000000000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Cheques:')
          ParentFont = False
          WordWrap = False
        end
        object Memo36: TfrxMemoView
          Left = 200.275820000000000000
          Top = 1.000000000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_BORDERO_DEPOSITO."CHR_VALOR_CHEQUE">' +
              ',MasterData1)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo37: TfrxMemoView
          Left = 292.661720000000000000
          Top = 1.000000000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dinheiro:')
          ParentFont = False
          WordWrap = False
        end
        object Memo38: TfrxMemoView
          Left = 349.268090000000000000
          Top = 1.000000000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_VALOR_DINHEIRO"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo39: TfrxMemoView
          Left = 442.079160000000000000
          Top = 1.000000000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Desconto:')
          ParentFont = False
          WordWrap = False
        end
        object Memo40: TfrxMemoView
          Left = 498.685530000000000000
          Top = 1.000000000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BORDERO_DEPOSITO."BDD_VALOR_DESCONTO"]')
          ParentFont = False
          WordWrap = False
        end
      end
    end
  end
end
