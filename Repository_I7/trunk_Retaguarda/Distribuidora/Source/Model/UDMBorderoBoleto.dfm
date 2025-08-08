object DMBorderoBoleto: TDMBorderoBoleto
  OldCreateOrder = False
  Height = 412
  Width = 966
  object fdtrnsBorderoBoleto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 24
  end
  object fdqryLISTA_BORDERO_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoBoleto
    SQL.Strings = (
      'select '
      '    tb_bordero_boleto.bdb_empresa,'
      '    tb_bordero_boleto.bdb_id,'
      '    tb_bordero_boleto.bdb_banco,'
      '    tb_bordero_boleto.bdb_banco_agencia,'
      '    tb_bordero_boleto.bdb_conta,'
      '    tb_bordero_boleto.bdb_dt_lancamento,'
      '    tb_bordero_boleto.bdb_dt_emissao,'
      '    tb_bordero_boleto.bdb_usuario,'
      '    tb_bordero_boleto.bdb_status,'
      '    tb_bordero_boleto.bdb_qtde_boletos,'
      '    tb_bordero_boleto.bdb_valor_boletos,'
      '    tb_bordero_boleto.bdb_valor_desconto,'
      '    tb_bordero_boleto.bdb_desconto,'
      '    tb_bordero_boleto.bdb_valor_total,'
      '    tb_banco.bco_nome_banco,'
      '    tb_usuario.usu_nome'
      'from tb_bordero_boleto'
      
        '   left outer join tb_banco on (tb_bordero_boleto.bdb_banco = tb' +
        '_banco.bco_codigo_banco)'
      
        '   left outer join tb_usuario on (tb_bordero_boleto.bdb_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_bordero_boleto.bdb_empresa = :bdb_empresa)'
      '     and'
      '      (tb_bordero_boleto.bdb_dt_emissao = :bdb_dt_emissao)'
      '   )'
      'order by tb_bordero_boleto.bdb_id desc')
    Left = 95
    Top = 80
    ParamData = <
      item
        Name = 'BDB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDB_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_BOLETOBDB_EMPRESA: TIntegerField
      FieldName = 'BDB_EMPRESA'
      Origin = 'BDB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDB_ID'
      Origin = 'BDB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'BDB_BANCO'
      Origin = 'BDB_BANCO'
      Size = 10
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BDB_BANCO_AGENCIA'
      Origin = 'BDB_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'BDB_CONTA'
      Origin = 'BDB_CONTA'
      Size = 15
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Date e hora lan'#231'amento'
      FieldName = 'BDB_DT_LANCAMENTO'
      Origin = 'BDB_DT_LANCAMENTO'
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDB_DT_EMISSAO'
      Origin = 'BDB_DT_EMISSAO'
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'BDB_USUARIO'
      Origin = 'BDB_USUARIO'
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDB_STATUS'
      Origin = 'BDB_STATUS'
      Size = 1
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_QTDE_BOLETOS: TIntegerField
      DisplayLabel = 'Qtde Boletos'
      FieldName = 'BDB_QTDE_BOLETOS'
      Origin = 'BDB_QTDE_BOLETOS'
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_VALOR_BOLETOS: TBCDField
      DisplayLabel = 'Valor Boletos'
      FieldName = 'BDB_VALOR_BOLETOS'
      Origin = 'BDB_VALOR_BOLETOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BDB_VALOR_DESCONTO'
      Origin = 'BDB_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_DESCONTO: TBCDField
      DisplayLabel = 'Desconto (%)'
      FieldName = 'BDB_DESCONTO'
      Origin = 'BDB_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_BOLETOBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BORDERO_BOLETOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BORDERO_BOLETOBDB_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'BDB_VALOR_TOTAL'
      Origin = 'BDB_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object fdqryTB_BORDERO_BOLETO: TFDQuery
    OnCalcFields = fdqryTB_BORDERO_BOLETOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoBoleto
    SQL.Strings = (
      'select '
      '    tb_bordero_boleto.bdb_empresa,'
      '    tb_bordero_boleto.bdb_id,'
      '    tb_bordero_boleto.bdb_banco,'
      '    tb_bordero_boleto.bdb_banco_agencia,'
      '    tb_bordero_boleto.bdb_conta,'
      '    tb_bordero_boleto.bdb_dt_lancamento,'
      '    tb_bordero_boleto.bdb_dt_emissao,'
      '    tb_bordero_boleto.bdb_usuario,'
      '    tb_bordero_boleto.bdb_status,'
      '    tb_bordero_boleto.bdb_qtde_boletos,'
      '    tb_bordero_boleto.bdb_valor_boletos,'
      '    tb_bordero_boleto.bdb_valor_desconto,'
      '    tb_bordero_boleto.bdb_desconto,'
      '    tb_bordero_boleto.bdb_valor_total'
      'from tb_bordero_boleto'
      'where '
      '   ('
      '      (tb_bordero_boleto.bdb_empresa = :bdb_empresa)'
      '   and '
      '      (tb_bordero_boleto.bdb_id = :bdb_id)'
      '   )')
    Left = 279
    Top = 80
    ParamData = <
      item
        Name = 'BDB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDB_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_BOLETOBDB_EMPRESA: TIntegerField
      FieldName = 'BDB_EMPRESA'
      Origin = 'BDB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_BOLETOBDB_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BDB_ID'
      Origin = 'BDB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_BOLETOBDB_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'BDB_BANCO'
      Origin = 'BDB_BANCO'
      Size = 10
    end
    object fdqryTB_BORDERO_BOLETOBDB_BANCO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BDB_BANCO_AGENCIA'
      Origin = 'BDB_BANCO_AGENCIA'
      Size = 15
    end
    object fdqryTB_BORDERO_BOLETOBDB_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'BDB_CONTA'
      Origin = 'BDB_CONTA'
      Size = 15
    end
    object fdqryTB_BORDERO_BOLETOBDB_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'BDB_DT_LANCAMENTO'
      Origin = 'BDB_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_BOLETOBDB_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BDB_DT_EMISSAO'
      Origin = 'BDB_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_BOLETOBDB_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'BDB_USUARIO'
      Origin = 'BDB_USUARIO'
    end
    object fdqryTB_BORDERO_BOLETOBDB_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BDB_STATUS'
      Origin = 'BDB_STATUS'
      Size = 1
    end
    object fdqryTB_BORDERO_BOLETOBDB_QTDE_BOLETOS: TIntegerField
      DisplayLabel = 'Qtde Boletos'
      FieldName = 'BDB_QTDE_BOLETOS'
      Origin = 'BDB_QTDE_BOLETOS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_BOLETOBDB_VALOR_BOLETOS: TBCDField
      DisplayLabel = 'Valor Boletos'
      FieldName = 'BDB_VALOR_BOLETOS'
      Origin = 'BDB_VALOR_BOLETOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_BOLETOBDB_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BDB_VALOR_DESCONTO'
      Origin = 'BDB_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_BOLETOBDB_DESCONTO: TBCDField
      DisplayLabel = 'Desconto (%)'
      FieldName = 'BDB_DESCONTO'
      Origin = 'BDB_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_BOLETOFC_QTDE_BOLETO: TIntegerField
      DisplayLabel = 'Qtde Boletos'
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_BOLETO'
    end
    object fdqryTB_BORDERO_BOLETOFC_VALOR_BOLETOS: TCurrencyField
      DisplayLabel = 'Valor Boletos'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_BOLETOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_BOLETOBDB_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'BDB_VALOR_TOTAL'
      Origin = 'BDB_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_BORDERO_BOLETO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_BOLETO
    Left = 95
    Top = 136
  end
  object dsTB_BORDERO_BOLETO: TDataSource
    DataSet = fdqryTB_BORDERO_BOLETO
    Left = 279
    Top = 136
  end
  object fdqryLISTA_BORDERO_BOLETO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoBoleto
    SQL.Strings = (
      'select '
      '    tb_bordero_boleto_item.bdbb_empresa,'
      '    tb_bordero_boleto_item.bdbb_bordero_boleto,'
      '    tb_bordero_boleto_item.bdbb_sequencial,'
      '    tb_bordero_boleto_item.bdbb_boleto,'
      '    tb_boleto.bol_documento,'
      '    tb_boleto.bol_status,'
      '    tb_boleto.bol_dt_documento,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_valor_documento,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_sacado_cnpj_cpf,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_cliente'
      'from tb_bordero_boleto_item'
      
        '   left outer join tb_boleto on (tb_bordero_boleto_item.bdbb_emp' +
        'resa = tb_boleto.bol_empresa) and (tb_bordero_boleto_item.bdbb_b' +
        'oleto = tb_boleto.bol_id)'
      
        '   left outer join tb_recebimento on (tb_boleto.bol_empresa = tb' +
        '_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_re' +
        'cebimento.rec_id)'
      'where '
      '   ('
      '      (tb_bordero_boleto_item.bdbb_empresa = :bdbb_empresa)'
      '    and'
      
        '      (tb_bordero_boleto_item.bdbb_bordero_boleto = :bdbb_border' +
        'o_boleto)'
      '   )'
      'order by tb_bordero_boleto_item.bdbb_sequencial')
    Left = 95
    Top = 200
    ParamData = <
      item
        Name = 'BDBB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDBB_BORDERO_BOLETO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_BORDERO_BOLETO_ITEMBDBB_EMPRESA: TIntegerField
      FieldName = 'BDBB_EMPRESA'
      Origin = 'BDBB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBDBB_BORDERO_BOLETO: TIntegerField
      FieldName = 'BDBB_BORDERO_BOLETO'
      Origin = 'BDBB_BORDERO_BOLETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBDBB_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'BDBB_SEQUENCIAL'
      Origin = 'BDBB_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBDBB_BOLETO: TIntegerField
      DisplayLabel = 'C'#243'digo Boleto'
      FieldName = 'BDBB_BOLETO'
      Origin = 'BDBB_BOLETO'
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBOL_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Documento'
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBOL_DT_DOCUMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Documento'
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBOL_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Vencimento'
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBOL_VALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBOL_SACADO_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sacado Nome'
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBOL_SACADO_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sacado CNPJ/CPF'
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMREC_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Recebimento'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BORDERO_BOLETO_ITEMBOL_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'BOL_STATUS'
      Origin = 'BOL_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_BORDERO_BOLETO_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BORDERO_BOLETO_ITEM
    Left = 96
    Top = 256
  end
  object fdqrySEL_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoBoleto
    SQL.Strings = (
      'select '
      '    tb_boleto.bol_empresa,'
      '    tb_boleto.bol_id,'
      '    tb_boleto.bol_selecionado,'
      '    tb_boleto.bol_documento,'
      '    tb_boleto.bol_recebimento,'
      '    tb_boleto.bol_dt_documento,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_valor_documento,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_sacado_cnpj_cpf,'
      '    tb_recebimento.rec_cliente'
      'from tb_boleto'
      
        '   left outer join tb_recebimento on (tb_boleto.bol_empresa = tb' +
        '_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_re' +
        'cebimento.rec_id)'
      'where'
      '  ('
      '   (tb_boleto.bol_empresa = :bol_empresa)'
      '  and '
      '   (tb_boleto.bol_status = '#39'E'#39')'
      '  and'
      '   (tb_boleto.bol_dt_vencimento >= current_date) '
      '  and'
      '      not(tb_boleto.bol_id in'
      
        '           (select tb_bordero_boleto_item.bdbb_boleto from tb_bo' +
        'rdero_boleto_item'
      
        '            where (tb_bordero_boleto_item.bdbb_empresa = tb_bole' +
        'to.bol_empresa) and'
      
        '                  (tb_bordero_boleto_item.bdbb_bordero_boleto = ' +
        ':bdbb_bordero_boleto)) '
      '       )'
      '   )'
      'order by tb_boleto.bol_dt_vencimento')
    Left = 280
    Top = 200
    ParamData = <
      item
        Name = 'BOL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDBB_BORDERO_BOLETO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqrySEL_BOLETOBOL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'BOL_EMPRESA'
      Origin = 'BOL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_BOLETOBOL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BOL_ID'
      Origin = 'BOL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_BOLETOBOL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'BOL_SELECIONADO'
      Origin = 'BOL_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_BOLETOBOL_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
    end
    object fdqrySEL_BOLETOBOL_DT_DOCUMENTO: TDateField
      DisplayLabel = 'Dt. Docto'
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
    end
    object fdqrySEL_BOLETOBOL_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
    end
    object fdqrySEL_BOLETOBOL_VALOR_DOCUMENTO: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_BOLETOBOL_SACADO_NOME: TStringField
      DisplayLabel = 'Nome Sacado'
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      Size = 100
    end
    object fdqrySEL_BOLETOBOL_SACADO_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF Sacado'
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      Size = 14
    end
    object fdqrySEL_BOLETOREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_BOLETOBOL_RECEBIMENTO: TIntegerField
      DisplayLabel = 'Recebimento'
      FieldName = 'BOL_RECEBIMENTO'
      Origin = 'BOL_RECEBIMENTO'
    end
  end
  object dsSEL_BOLETO: TDataSource
    DataSet = fdqrySEL_BOLETO
    Left = 280
    Top = 256
  end
  object fdqryREL_BORDERO_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoBoleto
    SQL.Strings = (
      'select '
      '    tb_bordero_boleto.bdb_empresa,'
      '    tb_bordero_boleto.bdb_id,'
      '    tb_bordero_boleto.bdb_banco,'
      '    tb_bordero_boleto.bdb_banco_agencia,'
      '    tb_bordero_boleto.bdb_conta,'
      '    tb_bordero_boleto.bdb_dt_lancamento,'
      '    tb_bordero_boleto.bdb_dt_emissao,'
      '    tb_bordero_boleto.bdb_usuario,'
      '    tb_bordero_boleto.bdb_status,'
      '    tb_bordero_boleto.bdb_qtde_boletos,'
      '    tb_bordero_boleto.bdb_valor_boletos,'
      '    tb_bordero_boleto.bdb_valor_desconto,'
      '    tb_bordero_boleto.bdb_desconto,'
      '    tb_bordero_boleto.bdb_valor_total,'
      '    tb_banco.bco_nome_banco,'
      '    tb_usuario.usu_nome'
      'from tb_bordero_boleto'
      
        '   left outer join tb_banco on (tb_bordero_boleto.bdb_banco = tb' +
        '_banco.bco_codigo_banco)'
      
        '   left outer join tb_usuario on (tb_bordero_boleto.bdb_usuario ' +
        '= tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_bordero_boleto.bdb_empresa = :bdb_empresa)'
      '     and'
      '      (tb_bordero_boleto.bdb_id = :bdb_id)'
      '   )'
      'order by tb_bordero_boleto.bdb_id desc')
    Left = 472
    Top = 80
    ParamData = <
      item
        Name = 'BDB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDB_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_BOLETOBDB_EMPRESA: TIntegerField
      FieldName = 'BDB_EMPRESA'
      Origin = 'BDB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_BOLETOBDB_ID: TIntegerField
      FieldName = 'BDB_ID'
      Origin = 'BDB_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdmtbREL_BORDERO_BOLETOBDB_BANCO: TStringField
      FieldName = 'BDB_BANCO'
      Origin = 'BDB_BANCO'
      Size = 10
    end
    object fdmtbREL_BORDERO_BOLETOBDB_BANCO_AGENCIA: TStringField
      FieldName = 'BDB_BANCO_AGENCIA'
      Origin = 'BDB_BANCO_AGENCIA'
      Size = 15
    end
    object fdmtbREL_BORDERO_BOLETOBDB_CONTA: TStringField
      FieldName = 'BDB_CONTA'
      Origin = 'BDB_CONTA'
      Size = 15
    end
    object fdqryREL_BORDERO_BOLETOBDB_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDB_DT_LANCAMENTO'
      Origin = 'BDB_DT_LANCAMENTO'
    end
    object fdqryREL_BORDERO_BOLETOBDB_DT_EMISSAO: TDateField
      FieldName = 'BDB_DT_EMISSAO'
      Origin = 'BDB_DT_EMISSAO'
    end
    object fdqryREL_BORDERO_BOLETOBDB_USUARIO: TIntegerField
      FieldName = 'BDB_USUARIO'
      Origin = 'BDB_USUARIO'
    end
    object fdmtbREL_BORDERO_BOLETOBDB_STATUS: TStringField
      FieldName = 'BDB_STATUS'
      Origin = 'BDB_STATUS'
      Size = 1
    end
    object fdqryREL_BORDERO_BOLETOBDB_QTDE_BOLETOS: TIntegerField
      FieldName = 'BDB_QTDE_BOLETOS'
      Origin = 'BDB_QTDE_BOLETOS'
    end
    object fdqryREL_BORDERO_BOLETOBDB_VALOR_BOLETOS: TBCDField
      FieldName = 'BDB_VALOR_BOLETOS'
      Origin = 'BDB_VALOR_BOLETOS'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_BOLETOBDB_VALOR_DESCONTO: TBCDField
      FieldName = 'BDB_VALOR_DESCONTO'
      Origin = 'BDB_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_BOLETOBDB_DESCONTO: TBCDField
      FieldName = 'BDB_DESCONTO'
      Origin = 'BDB_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryREL_BORDERO_BOLETOBDB_VALOR_TOTAL: TBCDField
      FieldName = 'BDB_VALOR_TOTAL'
      Origin = 'BDB_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdmtbREL_BORDERO_BOLETOBCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdmtbREL_BORDERO_BOLETOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryREL_BORDERO_BOLETO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBorderoBoleto
    SQL.Strings = (
      'select '
      '    tb_bordero_boleto_item.bdbb_empresa,'
      '    tb_bordero_boleto_item.bdbb_bordero_boleto,'
      '    tb_bordero_boleto_item.bdbb_sequencial,'
      '    tb_bordero_boleto_item.bdbb_boleto,'
      '    tb_boleto.bol_documento,'
      '    tb_boleto.bol_status,'
      '    tb_boleto.bol_nosso_numero,'
      '    tb_boleto.bol_dt_documento,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_valor_documento,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_sacado_cnpj_cpf,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_cliente'
      'from tb_bordero_boleto_item'
      
        '   left outer join tb_boleto on (tb_bordero_boleto_item.bdbb_emp' +
        'resa = tb_boleto.bol_empresa) and (tb_bordero_boleto_item.bdbb_b' +
        'oleto = tb_boleto.bol_id)'
      
        '   left outer join tb_recebimento on (tb_boleto.bol_empresa = tb' +
        '_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_re' +
        'cebimento.rec_id)'
      'where '
      '   ('
      '      (tb_bordero_boleto_item.bdbb_empresa = :bdbb_empresa)'
      '    and'
      
        '      (tb_bordero_boleto_item.bdbb_bordero_boleto = :bdbb_border' +
        'o_boleto)'
      '   )'
      'order by tb_bordero_boleto_item.bdbb_sequencial')
    Left = 472
    Top = 136
    ParamData = <
      item
        Name = 'BDBB_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDBB_BORDERO_BOLETO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_BORDERO_BOLETO_ITEMBDBB_EMPRESA: TIntegerField
      FieldName = 'BDBB_EMPRESA'
      Origin = 'BDBB_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_BOLETO_ITEMBDBB_BORDERO_BOLETO: TIntegerField
      FieldName = 'BDBB_BORDERO_BOLETO'
      Origin = 'BDBB_BORDERO_BOLETO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_BOLETO_ITEMBDBB_SEQUENCIAL: TIntegerField
      FieldName = 'BDBB_SEQUENCIAL'
      Origin = 'BDBB_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_BORDERO_BOLETO_ITEMBDBB_BOLETO: TIntegerField
      FieldName = 'BDBB_BOLETO'
      Origin = 'BDBB_BOLETO'
    end
    object fdmtbREL_BORDERO_BOLETO_ITEMBOL_DOCUMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdmtbREL_BORDERO_BOLETO_ITEMBOL_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_STATUS'
      Origin = 'BOL_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryREL_BORDERO_BOLETO_ITEMBOL_DT_DOCUMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_BOLETO_ITEMBOL_DT_VENCIMENTO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_BOLETO_ITEMBOL_VALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdmtbREL_BORDERO_BOLETO_ITEMBOL_SACADO_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdmtbREL_BORDERO_BOLETO_ITEMBOL_SACADO_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryREL_BORDERO_BOLETO_ITEMREC_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_BORDERO_BOLETO_ITEMREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdmtbREL_BORDERO_BOLETO_ITEMBOL_NOSSO_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_NOSSO_NUMERO'
      Origin = 'BOL_NOSSO_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxdbdtstREL_BORDERO_BOLETO: TfrxDBDataset
    UserName = 'frxDBREL_BORDERO_BOLETO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDB_EMPRESA=BDB_EMPRESA'
      'BDB_ID=BDB_ID'
      'BDB_BANCO=BDB_BANCO'
      'BDB_BANCO_AGENCIA=BDB_BANCO_AGENCIA'
      'BDB_CONTA=BDB_CONTA'
      'BDB_DT_LANCAMENTO=BDB_DT_LANCAMENTO'
      'BDB_DT_EMISSAO=BDB_DT_EMISSAO'
      'BDB_USUARIO=BDB_USUARIO'
      'BDB_STATUS=BDB_STATUS'
      'BDB_QTDE_BOLETOS=BDB_QTDE_BOLETOS'
      'BDB_VALOR_BOLETOS=BDB_VALOR_BOLETOS'
      'BDB_VALOR_DESCONTO=BDB_VALOR_DESCONTO'
      'BDB_DESCONTO=BDB_DESCONTO'
      'BDB_VALOR_TOTAL=BDB_VALOR_TOTAL'
      'BCO_NOME_BANCO=BCO_NOME_BANCO'
      'USU_NOME=USU_NOME')
    DataSet = fdqryREL_BORDERO_BOLETO
    BCDToCurrency = False
    Left = 472
    Top = 192
  end
  object frxdbdtstREL_BORDERO_BOLETO_ITEM: TfrxDBDataset
    UserName = 'frxDBREL_BORDERO_ITEM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BDBB_EMPRESA=BDBB_EMPRESA'
      'BDBB_BORDERO_BOLETO=BDBB_BORDERO_BOLETO'
      'BDBB_SEQUENCIAL=BDBB_SEQUENCIAL'
      'BDBB_BOLETO=BDBB_BOLETO'
      'BOL_DOCUMENTO=BOL_DOCUMENTO'
      'BOL_STATUS=BOL_STATUS'
      'BOL_DT_DOCUMENTO=BOL_DT_DOCUMENTO'
      'BOL_DT_VENCIMENTO=BOL_DT_VENCIMENTO'
      'BOL_VALOR_DOCUMENTO=BOL_VALOR_DOCUMENTO'
      'BOL_SACADO_NOME=BOL_SACADO_NOME'
      'BOL_SACADO_CNPJ_CPF=BOL_SACADO_CNPJ_CPF'
      'REC_ID=REC_ID'
      'REC_CLIENTE=REC_CLIENTE'
      'BOL_NOSSO_NUMERO=BOL_NOSSO_NUMERO')
    DataSet = fdqryREL_BORDERO_BOLETO_ITEM
    BCDToCurrency = False
    Left = 472
    Top = 256
  end
  object frxrprtBorderoBoleto: TfrxReport
    Version = '5.3.16'
    ParentReport = 'RelatorioPadraoRetrato.fr3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.375306759300000000
    ReportOptions.LastChange = 42426.569707060180000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      '                                                '
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;  '
      'end;'
      ''
      'procedure Page1OnBeforePrint_inherited(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'begin'
      ''
      'end.'
      '  ')
    Left = 664
    Top = 200
    Datasets = <
      item
        DataSet = frxdbdtstREL_BORDERO_BOLETO
        DataSetName = 'frxDBREL_BORDERO_BOLETO'
      end
      item
        DataSet = frxdbdtstREL_BORDERO_BOLETO_ITEM
        DataSetName = 'frxDBREL_BORDERO_ITEM'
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
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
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
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnBeforePrint = 'Page1OnBeforePrint_inherited'
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 234.330860000000000000
        Width = 740.409927000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstREL_BORDERO_BOLETO_ITEM
        DataSetName = 'frxDBREL_BORDERO_ITEM'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 740.409927000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDataset1BOL_DOCUMENTO: TfrxMemoView
          Left = 2.559060000000000000
          Top = 3.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_BORDERO_BOLETO
          DataSetName = 'frxDBREL_BORDERO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_ITEM."BOL_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDataset1BOL_NOSSO_NUMERO: TfrxMemoView
          Left = 75.590600000000000000
          Top = 3.000000000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_NOSSO_NUMERO'
          DataSet = frxdbdtstREL_BORDERO_BOLETO_ITEM
          DataSetName = 'frxDBREL_BORDERO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_ITEM."BOL_NOSSO_NUMERO"]')
          ParentFont = False
        end
        object frxDBDataset1BOL_DT_DOCUMENTO: TfrxMemoView
          Left = 177.637910000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_DT_DOCUMENTO'
          DataSet = frxdbdtstREL_BORDERO_BOLETO_ITEM
          DataSetName = 'frxDBREL_BORDERO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_ITEM."BOL_DT_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDataset1BOL_DT_VENCIMENTO: TfrxMemoView
          Left = 257.008040000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_DT_VENCIMENTO'
          DataSet = frxdbdtstREL_BORDERO_BOLETO_ITEM
          DataSetName = 'frxDBREL_BORDERO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_ITEM."BOL_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDataset1REC_CLIENTE: TfrxMemoView
          Align = baLeft
          Left = 336.378170000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'REC_CLIENTE'
          DataSet = frxdbdtstREL_BORDERO_BOLETO_ITEM
          DataSetName = 'frxDBREL_BORDERO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          GapX = 6.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_ITEM."REC_CLIENTE"]')
          ParentFont = False
        end
        object frxDBDataset1BOL_SACADO_NOME: TfrxMemoView
          Left = 400.630180000000000000
          Top = 2.000000000000000000
          Width = 253.228510000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_SACADO_NOME'
          DataSet = frxdbdtstREL_BORDERO_BOLETO_ITEM
          DataSetName = 'frxDBREL_BORDERO_ITEM'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_ITEM."BOL_SACADO_NOME"]')
          ParentFont = False
        end
        object frxDBDataset1BOL_VALOR_DOCUMENTO: TfrxMemoView
          Align = baLeft
          Left = 653.858690000000000000
          Top = 2.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstREL_BORDERO_BOLETO_ITEM
          DataSetName = 'frxDBREL_BORDERO_ITEM'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_ITEM."BOL_VALOR_DOCUMENTO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 359.055350000000000000
        Width = 740.409927000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          Width = 740.409927000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 664.819327000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 154.960730000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          Top = 105.826840000000000000
          Width = 740.409927000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 498.629723540000000000
          Top = 35.015745590000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 498.629723540000000000
          Top = 64.251966060000000000
          Width = 253.228510000000000000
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
          Top = 3.779530000000000000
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
          Top = 38.015770000000000000
          Width = 491.338900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 68.031540000000000000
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
          Left = 498.630167800000000000
          Top = 7.779530000000000000
          Width = 253.228278110000000000
          Height = 18.897637800000000000
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          Left = 194.315090000000000000
          Top = 68.031540000000000000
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
        object Memo26: TfrxMemoView
          Align = baLeft
          Left = 75.590600000000000000
          Top = 136.000000000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataSet = DMBoleto.frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Nosso N'#250'mero')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Align = baLeft
          Left = 653.858690000000000000
          Top = 136.000000000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataSet = DMBoleto.frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Boleto')
          ParentFont = False
        end
        object vQualTitulo: TfrxMemoView
          Align = baLeft
          Left = 177.637910000000000000
          Top = 136.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'vQualTituloOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Docto')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Align = baLeft
          Left = 400.630180000000000000
          Top = 136.000000000000000000
          Width = 253.228510000000000000
          Height = 15.118120000000000000
          DataSet = DMBoleto.frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome Sacado')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Align = baLeft
          Top = 136.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = DMBoleto.frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Documento')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 2.559060000000000000
          Top = 109.606370000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Dt Emiss'#227'o:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 186.732530000000000000
          Top = 109.606370000000000000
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
        object Memo8: TfrxMemoView
          Left = 335.937230000000000000
          Top = 109.606370000000000000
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
        object Memo19: TfrxMemoView
          Left = 500.803650000000000000
          Top = 109.606370000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Banco:')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Align = baLeft
          Left = 257.008040000000000000
          Top = 136.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'vQualTituloOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Vencto')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Align = baLeft
          Left = 336.378170000000000000
          Top = 136.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'vQualTituloOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          GapX = 6.000000000000000000
          HAlign = haRight
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object frxDBDataset1BDB_DT_EMISSAO: TfrxMemoView
          Left = 88.929190000000000000
          Top = 109.606370000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'BDB_DT_EMISSAO'
          DataSet = frxdbdtstREL_BORDERO_BOLETO
          DataSetName = 'frxDBREL_BORDERO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_BOLETO."BDB_DT_EMISSAO"]')
          ParentFont = False
        end
        object frxDBDataset1BDB_CONTA: TfrxMemoView
          Left = 238.110390000000000000
          Top = 109.606370000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'BDB_CONTA'
          DataSet = frxdbdtstREL_BORDERO_BOLETO
          DataSetName = 'frxDBREL_BORDERO_BOLETO'
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_BOLETO."BDB_CONTA"]')
        end
        object frxDBDataset1BDB_BANCO_AGENCIA: TfrxMemoView
          Left = 404.409710000000000000
          Top = 109.606370000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'BDB_BANCO_AGENCIA'
          DataSet = frxdbdtstREL_BORDERO_BOLETO
          DataSetName = 'frxDBREL_BORDERO_BOLETO'
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_BOLETO."BDB_BANCO_AGENCIA"]')
        end
        object frxDBDataset1BCO_NOME_BANCO: TfrxMemoView
          Left = 555.590910000000000000
          Top = 109.606370000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          DataField = 'BCO_NOME_BANCO'
          DataSet = frxdbdtstREL_BORDERO_BOLETO
          DataSetName = 'frxDBREL_BORDERO_BOLETO'
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_BOLETO."BCO_NOME_BANCO"]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 313.700990000000000000
        Width = 740.409927000000000000
        object Memo31: TfrxMemoView
          Left = 337.409710000000000000
          Top = 1.102350000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total Border'#244':')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 438.016080000000000000
          Top = 1.102350000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstREL_BORDERO_BOLETO
          DataSetName = 'frxDBREL_BORDERO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_BOLETO."BDB_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 4.795300000000000000
          Top = 1.102350000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Boletos(s): ')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 116.370130000000000000
          Top = 1.102350000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'BDB_QTDE_BOLETOS'
          DataSet = frxdbdtstREL_BORDERO_BOLETO
          DataSetName = 'frxDBREL_BORDERO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBREL_BORDERO_BOLETO."BDB_QTDE_BOLETOS"]')
          ParentFont = False
        end
      end
    end
  end
end
