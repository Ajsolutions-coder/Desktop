object DMBoleto: TDMBoleto
  Height = 472
  Width = 942
  object fdtrnsBoleto: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 82
    Top = 22
  end
  object fdqryLISTA_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'SELECT                                                     '
      '    tb_boleto.bol_empresa,'
      '    tb_boleto.bol_id,'
      '    tb_boleto.bol_boleto_conf,'
      '    tb_boleto.bol_remessa,'
      '    tb_boleto.bol_selecionado,'
      '    tb_boleto.bol_status,'
      '    tb_boleto.bol_carteira,'
      '    tb_boleto.bol_documento,'
      '    tb_boleto.bol_parcela,'
      '    tb_boleto.bol_dt_documento,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_especie_doc,'
      '    tb_boleto.bol_dt_lancamento,'
      '    tb_boleto.bol_nosso_numero,'
      '    tb_boleto.bol_valor_documento,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_sacado_cnpj_cpf,'
      '    tb_boleto.bol_sacado_endereco,'
      '    tb_boleto.bol_sacado_numero,'
      '    tb_boleto.bol_sacado_compl,'
      '    tb_boleto.bol_sacado_bairro,'
      '    tb_boleto.bol_sacado_cidade,'
      '    tb_boleto.bol_sacado_uf,'
      '    tb_boleto.bol_sacado_cep,'
      '    tb_boleto.bol_local_pag,'
      '    tb_boleto.bol_valor_abatimento,'
      '    tb_boleto.bol_codigo_mora,'
      '    tb_boleto.bol_valor_mora_juros,'
      '    tb_boleto.bol_valor_desconto,'
      '    tb_boleto.bol_percentual_multa,'
      '    tb_boleto.bol_dt_mora_juros,'
      '    tb_boleto.bol_dt_multa,'
      '    tb_boleto.bol_dt_desconto,'
      '    tb_boleto.bol_dt_baixa,'
      '    tb_boleto.bol_dt_abatimento,'
      '    tb_boleto.bol_dt_protesto,'
      '    tb_boleto.bol_dt_antecipacao,'
      '    tb_boleto.bol_dt_ret_desc,'
      '    tb_boleto.bol_tipo_protesto,'
      '    tb_boleto.bol_mensagem,'
      '    tb_boleto.bol_remessa_canc,'
      '    tb_boleto.bol_recebimento,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_cedente_nome,'
      
        '    (tb_boleto_conf.bolc_cedente_agencia||'#39'-'#39'||tb_boleto_conf.bo' +
        'lc_cedente_agencia_dig) as Agencia,'
      
        '    (tb_boleto_conf.bolc_cedente_conta||'#39'-'#39'||tb_boleto_conf.bolc' +
        '_cedente_conta_dig) as Conta,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_cobrar_juros,'
      '    tb_recebimento.rec_status,'
      '    tb_boleto.bol_avalista_nome,'
      '    tb_boleto.bol_avalista_cnpj_cpf,'
      '    tb_boleto.bol_avalista_endereco,'
      '    tb_boleto.bol_avalista_numero,'
      '    tb_boleto.bol_avalista_compl,'
      '    tb_boleto.bol_avalista_bairro,'
      '    tb_boleto.bol_avalista_cidade,'
      '    tb_boleto.bol_avalista_uf,'
      '    tb_boleto.bol_avalista_cep,'
      '    tb_boleto.bol_avalista_fone,'
      '    tb_boleto.bol_origem,'
      '    tb_boleto.bol_id_origem,'
      
        '    CASE WHEN tb_recebimento.rec_cobrar_juros = '#39'S'#39' THEN (SELECT' +
        ' COALESCE(valor_aberto, 0) FROM sp_recebimento_aberto(tb_boleto.' +
        'bol_empresa, tb_boleto.bol_recebimento, current_date))'
      '         ELSE tb_boleto.bol_valor_documento'
      '    END AS VALOR_ABERTO'
      'FROM tb_boleto'
      
        '   LEFT OUTER JOIN tb_boleto_conf ON (tb_boleto.bol_empresa = tb' +
        '_boleto_conf.bolc_empresa) '
      
        '                                 AND (tb_boleto.bol_boleto_conf ' +
        '= tb_boleto_conf.bolc_id)'
      
        '   LEFT OUTER JOIN tb_recebimento ON (tb_boleto.bol_empresa = tb' +
        '_recebimento.rec_empresa) '
      
        '                                 AND (tb_boleto.bol_recebimento ' +
        '= tb_recebimento.rec_id)'
      'WHERE '
      '   ('
      '      (tb_boleto.bol_empresa = :bol_empresa)'
      '   and'
      '      (tb_boleto.bol_status <> '#39'C'#39')'
      '   and'
      '      (cast(tb_boleto.bol_dt_lancamento as date) = current_date)'
      '   and'
      
        '      ((:bol_recebimento = 0) or (tb_boleto.bol_recebimento = :b' +
        'ol_recebimento)'
      '   or (tb_boleto.bol_recebimento = -0))'
      ''
      '   )'
      'ORDER BY tb_boleto.bol_recebimento DESC'
      ''
      ''
      '')
    Left = 82
    Top = 70
    ParamData = <
      item
        Name = 'BOL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BOL_RECEBIMENTO'
        ParamType = ptInput
      end>
    object fdqryLISTA_BOLETOBOL_EMPRESA: TIntegerField
      FieldName = 'BOL_EMPRESA'
      Origin = 'BOL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETOBOL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BOL_ID'
      Origin = 'BOL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETOBOL_REMESSA: TIntegerField
      DisplayLabel = 'Remessa'
      FieldName = 'BOL_REMESSA'
      Origin = 'BOL_REMESSA'
    end
    object fdqryLISTA_BOLETOBOL_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'BOL_SELECIONADO'
      Origin = 'BOL_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
    end
    object fdqryLISTA_BOLETOBOL_PARCELA: TIntegerField
      DisplayLabel = 'Parc'
      FieldName = 'BOL_PARCELA'
      Origin = 'BOL_PARCELA'
    end
    object fdqryLISTA_BOLETOBOL_DT_DOCUMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Documento'
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_VENCIMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt.Vencto'
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_ESPECIE_DOC: TStringField
      DisplayLabel = 'Esp'#233'cie Doc.'
      FieldName = 'BOL_ESPECIE_DOC'
      Origin = 'BOL_ESPECIE_DOC'
      Size = 4
    end
    object fdqryLISTA_BOLETOBOL_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Impress'#227'o'
      FieldName = 'BOL_DT_LANCAMENTO'
      Origin = 'BOL_DT_LANCAMENTO'
    end
    object fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_SACADO_NOME: TStringField
      DisplayLabel = 'Nome Sacado'
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETOBOL_SACADO_ENDERECO: TStringField
      FieldName = 'BOL_SACADO_ENDERECO'
      Origin = 'BOL_SACADO_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_SACADO_NUMERO: TStringField
      FieldName = 'BOL_SACADO_NUMERO'
      Origin = 'BOL_SACADO_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_SACADO_COMPL: TStringField
      FieldName = 'BOL_SACADO_COMPL'
      Origin = 'BOL_SACADO_COMPL'
    end
    object fdqryLISTA_BOLETOBOL_SACADO_BAIRRO: TStringField
      FieldName = 'BOL_SACADO_BAIRRO'
      Origin = 'BOL_SACADO_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CIDADE: TStringField
      FieldName = 'BOL_SACADO_CIDADE'
      Origin = 'BOL_SACADO_CIDADE'
      Size = 80
    end
    object fdqryLISTA_BOLETOBOL_SACADO_UF: TStringField
      FieldName = 'BOL_SACADO_UF'
      Origin = 'BOL_SACADO_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_SACADO_CEP: TStringField
      FieldName = 'BOL_SACADO_CEP'
      Origin = 'BOL_SACADO_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_LOCAL_PAG: TStringField
      FieldName = 'BOL_LOCAL_PAG'
      Origin = 'BOL_LOCAL_PAG'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_VALOR_ABATIMENTO: TBCDField
      DisplayLabel = 'Valor Abat.'
      FieldName = 'BOL_VALOR_ABATIMENTO'
      Origin = 'BOL_VALOR_ABATIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_VALOR_MORA_JUROS: TBCDField
      DisplayLabel = 'Valor Mora Juros'
      FieldName = 'BOL_VALOR_MORA_JUROS'
      Origin = 'BOL_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'BOL_VALOR_DESCONTO'
      Origin = 'BOL_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA: TBCDField
      FieldName = 'BOL_PERCENTUAL_MULTA'
      Origin = 'BOL_PERCENTUAL_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_DT_MORA_JUROS: TDateField
      FieldName = 'BOL_DT_MORA_JUROS'
      Origin = 'BOL_DT_MORA_JUROS'
    end
    object fdqryLISTA_BOLETOBOL_DT_DESCONTO: TDateField
      FieldName = 'BOL_DT_DESCONTO'
      Origin = 'BOL_DT_DESCONTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_ABATIMENTO: TDateField
      FieldName = 'BOL_DT_ABATIMENTO'
      Origin = 'BOL_DT_ABATIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_DT_PROTESTO: TDateField
      FieldName = 'BOL_DT_PROTESTO'
      Origin = 'BOL_DT_PROTESTO'
    end
    object fdqryLISTA_BOLETOBOL_MENSAGEM: TStringField
      DisplayWidth = 2000
      FieldName = 'BOL_MENSAGEM'
      Origin = 'BOL_MENSAGEM'
      Size = 2000
    end
    object fdqryLISTA_BOLETOBOLC_BANCO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BOLETOBOLC_BANCO_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BOLETOBOLC_CEDENTE_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cedente'
      FieldName = 'BOLC_CEDENTE_NOME'
      Origin = 'BOLC_CEDENTE_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BOLETOAGENCIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETOCONTA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETOBOL_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'BOL_RECEBIMENTO'
      Origin = 'BOL_RECEBIMENTO'
    end
    object fdqryLISTA_BOLETOBOL_NOSSO_NUMERO: TStringField
      DisplayLabel = 'Nosso N'#250'mero'
      FieldName = 'BOL_NOSSO_NUMERO'
      Origin = 'BOL_NOSSO_NUMERO'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BOL_STATUS'
      Origin = 'BOL_STATUS'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOL_CARTEIRA'
      Origin = 'BOL_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_REMESSA_CANC: TIntegerField
      DisplayLabel = 'Remessa Canc.'
      FieldName = 'BOL_REMESSA_CANC'
      Origin = 'BOL_REMESSA_CANC'
    end
    object fdqryLISTA_BOLETOBOL_CODIGO_MORA: TStringField
      DisplayLabel = 'C'#243'digo Mora'
      FieldName = 'BOL_CODIGO_MORA'
      Origin = 'BOL_CODIGO_MORA'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_TIPO_PROTESTO: TStringField
      DisplayLabel = 'Tipo Protesto'
      FieldName = 'BOL_TIPO_PROTESTO'
      Origin = 'BOL_TIPO_PROTESTO'
      Size = 1
    end
    object fdqryLISTA_BOLETOBOL_DT_BAIXA: TDateField
      DisplayLabel = 'Dt. Baixa'
      FieldName = 'BOL_DT_BAIXA'
      Origin = 'BOL_DT_BAIXA'
    end
    object fdqryLISTA_BOLETOBOL_BOLETO_CONF: TIntegerField
      DisplayLabel = 'Config.'
      FieldName = 'BOL_BOLETO_CONF'
      Origin = 'BOL_BOLETO_CONF'
    end
    object fdqryLISTA_BOLETOREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Sacado'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BOLETOBOL_DT_ANTECIPACAO: TDateField
      DisplayLabel = 'Dt. Antecipa'#231#227'o'
      FieldName = 'BOL_DT_ANTECIPACAO'
      Origin = 'BOL_DT_ANTECIPACAO'
    end
    object fdqryLISTA_BOLETOBOL_DT_RET_DESC: TDateField
      DisplayLabel = 'Dt. Retorno Desc.'
      FieldName = 'BOL_DT_RET_DESC'
      Origin = 'BOL_DT_RET_DESC'
    end
    object fdqryLISTA_BOLETOBOL_DT_MULTA: TDateField
      DisplayLabel = 'Data Multa'
      FieldName = 'BOL_DT_MULTA'
      Origin = 'BOL_DT_MULTA'
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_NOME: TStringField
      FieldName = 'BOL_AVALISTA_NOME'
      Origin = 'BOL_AVALISTA_NOME'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_CNPJ_CPF: TStringField
      FieldName = 'BOL_AVALISTA_CNPJ_CPF'
      Origin = 'BOL_AVALISTA_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_ENDERECO: TStringField
      FieldName = 'BOL_AVALISTA_ENDERECO'
      Origin = 'BOL_AVALISTA_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_NUMERO: TStringField
      FieldName = 'BOL_AVALISTA_NUMERO'
      Origin = 'BOL_AVALISTA_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_COMPL: TStringField
      FieldName = 'BOL_AVALISTA_COMPL'
      Origin = 'BOL_AVALISTA_COMPL'
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_BAIRRO: TStringField
      FieldName = 'BOL_AVALISTA_BAIRRO'
      Origin = 'BOL_AVALISTA_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_CIDADE: TStringField
      FieldName = 'BOL_AVALISTA_CIDADE'
      Origin = 'BOL_AVALISTA_CIDADE'
      Size = 50
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_UF: TStringField
      FieldName = 'BOL_AVALISTA_UF'
      Origin = 'BOL_AVALISTA_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_CEP: TStringField
      FieldName = 'BOL_AVALISTA_CEP'
      Origin = 'BOL_AVALISTA_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETOBOL_AVALISTA_FONE: TStringField
      FieldName = 'BOL_AVALISTA_FONE'
      Origin = 'BOL_AVALISTA_FONE'
    end
    object fdqryLISTA_BOLETOBOL_ORIGEM: TStringField
      FieldName = 'BOL_ORIGEM'
      Origin = 'BOL_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_BOLETOBOL_ID_ORIGEM: TIntegerField
      FieldName = 'BOL_ID_ORIGEM'
      Origin = 'BOL_ID_ORIGEM'
    end
    object fdqryLISTA_BOLETOREC_COBRAR_JUROS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_BOLETOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETOREC_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsLISTA_BOLETO: TDataSource
    DataSet = fdqryLISTA_BOLETO
    Left = 82
    Top = 119
  end
  object fdqryTB_BOLETO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select '
      '    tb_boleto_conf.*'
      'from tb_boleto_conf'
      'where '
      '   ('
      '      (tb_boleto_conf.bolc_empresa = :bolc_empresa)'
      '   and'
      '     (tb_boleto_conf.bolc_id = :bolc_id)'
      '   )')
    Left = 442
    Top = 266
    ParamData = <
      item
        Name = 'BOLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BOLC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BOLETO_CONFBOLC_EMPRESA: TIntegerField
      FieldName = 'BOLC_EMPRESA'
      Origin = 'BOLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BOLETO_CONFBOLC_ID: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'BOLC_ID'
      Origin = 'BOLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BOLETO_CONFBOLC_BANCO: TIntegerField
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      Required = True
    end
    object fdqryTB_BOLETO_CONFBOLC_BANCO_NOME: TStringField
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      Size = 80
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_NOME: TStringField
      FieldName = 'BOLC_CEDENTE_NOME'
      Origin = 'BOLC_CEDENTE_NOME'
      Size = 80
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_CNPJ_CPF: TStringField
      FieldName = 'BOLC_CEDENTE_CNPJ_CPF'
      Origin = 'BOLC_CEDENTE_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_COD: TStringField
      FieldName = 'BOLC_CEDENTE_COD'
      Origin = 'BOLC_CEDENTE_COD'
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONVENIO: TStringField
      FieldName = 'BOLC_CEDENTE_CONVENIO'
      Origin = 'BOLC_CEDENTE_CONVENIO'
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_ENDERECO: TStringField
      FieldName = 'BOLC_CEDENTE_ENDERECO'
      Origin = 'BOLC_CEDENTE_ENDERECO'
      Size = 100
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_NUMERO: TStringField
      FieldName = 'BOLC_CEDENTE_NUMERO'
      Origin = 'BOLC_CEDENTE_NUMERO'
      Size = 10
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_COMPL: TStringField
      FieldName = 'BOLC_CEDENTE_COMPL'
      Origin = 'BOLC_CEDENTE_COMPL'
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_BAIRRO: TStringField
      FieldName = 'BOLC_CEDENTE_BAIRRO'
      Origin = 'BOLC_CEDENTE_BAIRRO'
      Size = 50
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_CIDADE: TStringField
      FieldName = 'BOLC_CEDENTE_CIDADE'
      Origin = 'BOLC_CEDENTE_CIDADE'
      Size = 80
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_UF: TStringField
      FieldName = 'BOLC_CEDENTE_UF'
      Origin = 'BOLC_CEDENTE_UF'
      Size = 2
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_CEP: TStringField
      FieldName = 'BOLC_CEDENTE_CEP'
      Origin = 'BOLC_CEDENTE_CEP'
      Size = 10
    end
    object fdqryTB_BOLETO_CONFBOLC_CARTEIRA: TStringField
      FieldName = 'BOLC_CARTEIRA'
      Origin = 'BOLC_CARTEIRA'
      Size = 10
    end
    object fdqryTB_BOLETO_CONFBOLC_CAMINHO_REMESSA: TStringField
      FieldName = 'BOLC_CAMINHO_REMESSA'
      Origin = 'BOLC_CAMINHO_REMESSA'
      Size = 200
    end
    object fdqryTB_BOLETO_CONFBOLC_CAMINHO_RETORNO: TStringField
      FieldName = 'BOLC_CAMINHO_RETORNO'
      Origin = 'BOLC_CAMINHO_RETORNO'
      Size = 200
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_AGENCIA: TStringField
      FieldName = 'BOLC_CEDENTE_AGENCIA'
      Origin = 'BOLC_CEDENTE_AGENCIA'
      Required = True
      Size = 15
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_AGENCIA_DIG: TStringField
      FieldName = 'BOLC_CEDENTE_AGENCIA_DIG'
      Origin = 'BOLC_CEDENTE_AGENCIA_DIG'
      Size = 2
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONTA: TStringField
      FieldName = 'BOLC_CEDENTE_CONTA'
      Origin = 'BOLC_CEDENTE_CONTA'
      Required = True
      Size = 15
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_CONTA_DIG: TStringField
      FieldName = 'BOLC_CEDENTE_CONTA_DIG'
      Origin = 'BOLC_CEDENTE_CONTA_DIG'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_CAMINHO_LOGO: TStringField
      FieldName = 'BOLC_CAMINHO_LOGO'
      Origin = 'BOLC_CAMINHO_LOGO'
      Size = 200
    end
    object fdqryTB_BOLETO_CONFBOLC_VISUALIZAR: TStringField
      FieldName = 'BOLC_VISUALIZAR'
      Origin = 'BOLC_VISUALIZAR'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_ESPECIE_DOC: TStringField
      FieldName = 'BOLC_ESPECIE_DOC'
      Origin = 'BOLC_ESPECIE_DOC'
      Size = 4
    end
    object fdqryTB_BOLETO_CONFBOLC_TIPO: TStringField
      FieldName = 'BOLC_TIPO'
      Origin = 'BOLC_TIPO'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_VARIACAO: TStringField
      DisplayLabel = 'Varia'#231#227'o'
      FieldName = 'BOLC_VARIACAO'
      Origin = 'BOLC_VARIACAO'
      Size = 10
    end
    object fdqryTB_BOLETO_CONFBOLC_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'BOLC_MENSAGEM'
      Origin = 'BOLC_MENSAGEM'
      Size = 2000
    end
    object fdqryTB_BOLETO_CONFBOLC_LOCAL_PAG: TStringField
      DisplayLabel = 'Local Pagmento'
      FieldName = 'BOLC_LOCAL_PAG'
      Origin = 'BOLC_LOCAL_PAG'
      Size = 2000
    end
    object fdqryTB_BOLETO_CONFBOLC_PROTESTO_TIPO: TStringField
      DisplayLabel = 'Protesto Tipo'
      FieldName = 'BOLC_PROTESTO_TIPO'
      Origin = 'BOLC_PROTESTO_TIPO'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_PROTESTO_DIAS: TIntegerField
      DisplayLabel = 'Protesto Dias'
      FieldName = 'BOLC_PROTESTO_DIAS'
      Origin = 'BOLC_PROTESTO_DIAS'
    end
    object fdqryTB_BOLETO_CONFBOLC_JUROS_TIPO: TStringField
      DisplayLabel = 'Juros Tipo'
      FieldName = 'BOLC_JUROS_TIPO'
      Origin = 'BOLC_JUROS_TIPO'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_JUROS_VALOR: TBCDField
      DisplayLabel = 'Juros Valor'
      FieldName = 'BOLC_JUROS_VALOR'
      Origin = 'BOLC_JUROS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETO_CONFBOLC_JUROS_DIAS: TIntegerField
      DisplayLabel = 'Juros Dias'
      FieldName = 'BOLC_JUROS_DIAS'
      Origin = 'BOLC_JUROS_DIAS'
    end
    object fdqryTB_BOLETO_CONFBOLC_ABAT_VALOR: TBCDField
      DisplayLabel = 'Abatimento Valor'
      FieldName = 'BOLC_ABAT_VALOR'
      Origin = 'BOLC_ABAT_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETO_CONFBOLC_ABAT_DIAS: TIntegerField
      DisplayLabel = 'Abatimento Dias'
      FieldName = 'BOLC_ABAT_DIAS'
      Origin = 'BOLC_ABAT_DIAS'
    end
    object fdqryTB_BOLETO_CONFBOLC_DESC_VALOR: TBCDField
      DisplayLabel = 'Desconto Valor'
      FieldName = 'BOLC_DESC_VALOR'
      Origin = 'BOLC_DESC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETO_CONFBOLC_DESC_DIAS: TIntegerField
      DisplayLabel = 'Desconto Dias'
      FieldName = 'BOLC_DESC_DIAS'
      Origin = 'BOLC_DESC_DIAS'
    end
    object fdqryTB_BOLETO_CONFBOLC_MULTA_VALOR: TBCDField
      DisplayLabel = 'Multa Valor'
      FieldName = 'BOLC_MULTA_VALOR'
      Origin = 'BOLC_MULTA_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETO_CONFBOLC_MULTA_TIPO: TStringField
      FieldName = 'BOLC_MULTA_TIPO'
      Origin = 'BOLC_MULTA_TIPO'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_TIPO_CARTEIRA: TStringField
      DisplayLabel = 'Tipo Carteira'
      FieldName = 'BOLC_TIPO_CARTEIRA'
      Origin = 'BOLC_TIPO_CARTEIRA'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_LAYOUT_CONV: TStringField
      DisplayLabel = 'Layout '
      FieldName = 'BOLC_LAYOUT_CONV'
      Origin = 'BOLC_LAYOUT_CONV'
      Size = 3
    end
    object fdqryTB_BOLETO_CONFBOLC_PADRAO: TStringField
      FieldName = 'BOLC_PADRAO'
      Origin = 'BOLC_PADRAO'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_CONTA_NUMERO: TStringField
      DisplayLabel = 'Conta Movimentar'
      FieldName = 'BOLC_CONTA_NUMERO'
      Origin = 'BOLC_CONTA_NUMERO'
      Size = 15
    end
    object fdqryTB_BOLETO_CONFBOLC_CONTA_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_CONTA_BANCO'
      Origin = 'BOLC_CONTA_BANCO'
      Size = 10
    end
    object fdqryTB_BOLETO_CONFBOLC_CONTA_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BOLC_CONTA_AGENCIA'
      Origin = 'BOLC_CONTA_AGENCIA'
      Size = 15
    end
    object fdqryTB_BOLETO_CONFBOLC_HOST: TStringField
      FieldName = 'BOLC_HOST'
      Origin = 'BOLC_HOST'
      Size = 255
    end
    object fdqryTB_BOLETO_CONFBOLC_PORTA: TIntegerField
      FieldName = 'BOLC_PORTA'
      Origin = 'BOLC_PORTA'
    end
    object fdqryTB_BOLETO_CONFBOLC_EMAIL: TStringField
      FieldName = 'BOLC_EMAIL'
      Origin = 'BOLC_EMAIL'
      Size = 255
    end
    object fdqryTB_BOLETO_CONFBOLC_SENHA: TStringField
      FieldName = 'BOLC_SENHA'
      Origin = 'BOLC_SENHA'
    end
    object fdqryTB_BOLETO_CONFBOLC_ULT_REMESSA: TIntegerField
      DisplayLabel = #218'ltima Remessa'
      FieldName = 'BOLC_ULT_REMESSA'
      Origin = 'BOLC_ULT_REMESSA'
    end
    object fdqryTB_BOLETO_CONFBOLC_MODALIDADE: TStringField
      DisplayLabel = 'Modalidade'
      FieldName = 'BOLC_MODALIDADE'
      Origin = 'BOLC_MODALIDADE'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_RESPONSAVEL_EMISSAO: TStringField
      DisplayLabel = 'Respons'#225'vel Emiss'#227'o'
      FieldName = 'BOLC_RESPONSAVEL_EMISSAO'
      Origin = 'BOLC_RESPONSAVEL_EMISSAO'
      Size = 10
    end
    object fdqryTB_BOLETO_CONFBOLC_CEDENTE_TRANSMISSAO: TStringField
      DisplayLabel = 'Transmiss'#227'o'
      FieldName = 'BOLC_CEDENTE_TRANSMISSAO'
      Origin = 'BOLC_CEDENTE_TRANSMISSAO'
      Size = 30
    end
    object fdqryTB_BOLETO_CONFBOLC_MSG_EMAIL: TBlobField
      DisplayLabel = 'Msg E-mail'
      FieldName = 'BOLC_MSG_EMAIL'
      Origin = 'BOLC_MSG_EMAIL'
    end
    object fdqryTB_BOLETO_CONFBOLC_AG_CONTA_DIG: TStringField
      DisplayLabel = 'AG/CC Dig'
      FieldName = 'BOLC_AG_CONTA_DIG'
      Origin = 'BOLC_AG_CONTA_DIG'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_MULTA_DIAS: TIntegerField
      DisplayLabel = 'Multa Dias'
      FieldName = 'BOLC_MULTA_DIAS'
      Origin = 'BOLC_MULTA_DIAS'
    end
    object fdqryTB_BOLETO_CONFBOLC_BOLETO_CONTATO: TStringField
      FieldName = 'BOLC_BOLETO_CONTATO'
      Origin = 'BOLC_BOLETO_CONTATO'
      Size = 30
    end
    object fdqryTB_BOLETO_CONFBOLC_NOME_REMESSA: TStringField
      DisplayLabel = 'Nome Remessa'
      FieldName = 'BOLC_NOME_REMESSA'
      Origin = 'BOLC_NOME_REMESSA'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_EXT_REMESSA: TStringField
      DisplayLabel = 'Extens'#227'o Remessa'
      FieldName = 'BOLC_EXT_REMESSA'
      Origin = 'BOLC_EXT_REMESSA'
      Size = 10
    end
    object fdqryTB_BOLETO_CONFBOLC_PREFIXO_PAG_FACIL: TIntegerField
      FieldName = 'BOLC_PREFIXO_PAG_FACIL'
      Origin = 'BOLC_PREFIXO_PAG_FACIL'
    end
    object fdqryTB_BOLETO_CONFBOLC_PAG_FACIL: TStringField
      FieldName = 'BOLC_PAG_FACIL'
      Origin = 'BOLC_PAG_FACIL'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_EMAIL_SSL: TStringField
      FieldName = 'BOLC_EMAIL_SSL'
      Origin = 'BOLC_EMAIL_SSL'
      Size = 1
    end
    object fdqryTB_BOLETO_CONFBOLC_EMAIL_TSL: TStringField
      FieldName = 'BOLC_EMAIL_TSL'
      Origin = 'BOLC_EMAIL_TSL'
      Size = 1
    end
  end
  object dsTB_BOLETO_CONF: TDataSource
    DataSet = fdqryTB_BOLETO_CONF
    Left = 442
    Top = 315
  end
  object ACBrBoleto: TACBrBoleto
    MAIL = AcBrMail
    Banco.Numero = 1
    Banco.TamanhoMaximoNossoNum = 0
    Banco.TipoCobranca = cobBancoDoBrasil
    Banco.LayoutVersaoArquivo = 0
    Banco.LayoutVersaoLote = 0
    Banco.CasasDecimaisMoraJuros = 2
    Cedente.TipoInscricao = pJuridica
    Cedente.IdentDistribuicao = tbBancoDistribui
    Cedente.PIX.TipoChavePIX = tchNenhuma
    Cedente.IntegradoraBoleto = tibNenhum
    NumeroArquivo = 0
    LeCedenteRetorno = True
    ACBrBoletoFC = ACBrBoletoFCFR
    Configuracoes.Arquivos.LogNivel = logNenhum
    Configuracoes.WebService.SSLHttpLib = httpOpenSSL
    Configuracoes.WebService.StoreName = 'My'
    Configuracoes.WebService.Ambiente = tawsHomologacao
    Configuracoes.WebService.Operacao = tpInclui
    Configuracoes.WebService.VersaoDF = '1.2'
    Left = 615
    Top = 22
  end
  object ACBrBoletoFCFR: TACBrBoletoFCFR
    LayOut = lPadraoEntrega
    MostrarProgresso = False
    SoftwareHouse = 'PARMASOFT LTDA - ME'
    FastReportFile = 'E:\Repositorio\trunk\Boletos\Bin\Boletos\Report\BoletoFR.fr3'
    ModoThread = False
    IncorporarBackgroundPdf = False
    IncorporarFontesPdf = False
    Left = 615
    Top = 70
  end
  object fdmtbRETORNO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 615
    Top = 119
    object fdmtbRETORNORET_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RET_STATUS'
      Size = 2
    end
    object fdmtbRETORNORET_STATUS_REC: TStringField
      DisplayLabel = 'Status Recebimento'
      DisplayWidth = 2
      FieldName = 'RET_STATUS_REC'
      Size = 2
    end
    object fdmtbRETORNORET_ID: TIntegerField
      DisplayLabel = 'ID. Recebimento'
      FieldName = 'RET_ID'
    end
    object fdmtbRETORNORET_NOSSO_NUMERO: TStringField
      DisplayLabel = 'Nosso N'#250'mero'
      FieldName = 'RET_NOSSO_NUMERO'
      Size = 50
    end
    object fdmtbRETORNORET_DT_PROCESSAMENTO: TDateField
      DisplayLabel = 'Data Arquivo'
      FieldName = 'RET_DT_PROCESSAMENTO'
    end
    object fdmtbRETORNORET_VALOR_RECEBIDO: TCurrencyField
      DisplayLabel = 'Valor Recebido'
      FieldName = 'RET_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbRETORNORET_SITUACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Situa'#231#227'o'
      DisplayWidth = 100
      FieldName = 'RET_SITUACAO'
      Size = 100
    end
    object fdmtbRETORNORET_DT_BAIXA: TDateField
      DisplayLabel = 'Data Baixa'
      FieldName = 'RET_DT_BAIXA'
    end
    object fdmtbRETORNORET_DT_ARQUIVO: TDateField
      FieldName = 'RET_DT_ARQUIVO'
    end
    object fdmtbRETORNORET_VALOR_JUROS: TCurrencyField
      DisplayLabel = 'Valor Juros'
      FieldName = 'RET_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbRETORNORET_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'RET_DT_VENCIMENTO'
    end
    object fdmtbRETORNORET_VALOR_MULTA: TCurrencyField
      DisplayLabel = 'Valor Multa'
      FieldName = 'RET_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbRETORNORET_VALOR_ABERTO: TCurrencyField
      DisplayLabel = 'Valor Aberto'
      FieldName = 'RET_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbRETORNORET_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor total'
      FieldName = 'RET_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbRETORNORET_COBRAR_JUROS: TStringField
      DisplayLabel = 'Cobrar Mora/Juros'
      FieldName = 'RET_COBRAR_JUROS'
    end
    object fdmtbRETORNORET_VALOR_RESTANTE: TCurrencyField
      DisplayLabel = 'Restante'
      FieldName = 'RET_VALOR_RESTANTE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbRETORNORET_ANTECIPADO: TStringField
      DisplayLabel = 'Antecipado'
      FieldName = 'RET_ANTECIPADO'
      Size = 1
    end
    object fdmtbRETORNORET_TIPO_OCORRENCIA: TStringField
      DisplayLabel = 'Tipo Ocorr'#234'ncia'
      DisplayWidth = 50
      FieldName = 'RET_TIPO_OCORRENCIA'
      Size = 50
    end
    object fdmtbRETORNORET_MOTIVO_OCORRENCIA: TStringField
      DisplayLabel = 'Motivo Ocorr'#234'ncia'
      DisplayWidth = 50
      FieldName = 'RET_MOTIVO_OCORRENCIA'
      Size = 50
    end
    object fdmtbRETORNORET_CODIGO_OCORRENCIA: TStringField
      FieldName = 'RET_CODIGO_OCORRENCIA'
      Size = 2
    end
    object fdmtbRETORNORET_CODIGO_MOTIVO: TStringField
      FieldName = 'RET_CODIGO_MOTIVO'
      Size = 2
    end
    object fdmtbRETORNORET_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'RET_DOCUMENTO'
    end
    object fdmtbRETORNORET_DT_DOCUMENTO: TDateField
      DisplayLabel = 'Dt. Documento'
      FieldName = 'RET_DT_DOCUMENTO'
    end
    object fdmtbRETORNORET_CARTEIRA: TStringField
      DisplayLabel = 'Carteira'
      FieldName = 'RET_CARTEIRA'
      Size = 10
    end
    object fdmtbRETORNORET_SACADO_NOME: TStringField
      FieldName = 'RET_SACADO_NOME'
      Size = 100
    end
    object fdmtbRETORNORET_SACADO_CNPJ_CPF: TStringField
      FieldName = 'RET_SACADO_CNPJ_CPF'
      Size = 14
    end
    object fdmtbRETORNORET_NOME_CLIENTE: TStringField
      FieldName = 'RET_NOME_CLIENTE'
      Size = 255
    end
    object fdmtbRETORNORET_VALOR_DOCUMENTO: TCurrencyField
      DisplayLabel = 'Valor Doc.'
      FieldKind = fkInternalCalc
      FieldName = 'RET_VALOR_DOCUMENTO'
    end
  end
  object dsRETORNO: TDataSource
    AutoEdit = False
    DataSet = fdmtbRETORNO
    Left = 615
    Top = 167
  end
  object fdqryRELATORIO_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select'
      '    tb_boleto.bol_id,'
      '    tb_boleto.bol_documento,'
      '    tb_boleto.bol_dt_documento,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_nosso_numero,'
      '    tb_boleto.bol_valor_documento,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_recebimento,'
      '    tb_boleto.bol_id_origem,'
      '    tb_boleto.bol_parcela,'
      '    tb_boleto.bol_status,'
      '    Case tb_boleto.bol_status when '#39'A'#39' Then '#39'ABERTO'#39
      '                              when '#39'E'#39' Then '#39'ENVIADO'#39
      '                              when '#39'T'#39' Then '#39'DESCONTADO'#39
      '                              when '#39'B'#39' Then '#39'BAIXADO'#39
      '    end as bol_status_descricao,'
      '    case :tipo_quebra when '#39'E'#39' then tb_boleto.bol_dt_documento '
      '                      when '#39'V'#39' then tb_boleto.bol_dt_vencimento'
      '    end as bol_data_quebra,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_boleto'
      
        '   left outer join tb_pdv on (tb_boleto.bol_empresa = tb_pdv.pdv' +
        '_empresa) and (tb_boleto.bol_id_origem = tb_pdv.pdv_id)'
      
        '   left outer join tb_vendedor on (tb_pdv.pdv_empresa = tb_vende' +
        'dor.vdr_empresa) and (tb_pdv.pdv_vendedor = tb_vendedor.vdr_id)'
      'where '
      '   ('
      '     (tb_boleto.bol_empresa = :bol_empresa)'
      '   and'
      '     (case :tipo_quebra when '#39'E'#39' then tb_boleto.bol_dt_documento'
      
        '                        when '#39'V'#39' then tb_boleto.bol_dt_venciment' +
        'o'
      '     end between :data_inicial and :data_final)'
      '   )'
      'order by bol_data_quebra, tb_boleto.bol_id')
    Left = 258
    Top = 22
    ParamData = <
      item
        Name = 'TIPO_QUEBRA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'BOL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      end>
    object fdqryRELATORIO_BOLETOBOL_ID: TIntegerField
      FieldName = 'BOL_ID'
      Origin = 'BOL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRELATORIO_BOLETOBOL_DOCUMENTO: TStringField
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
    end
    object fdqryRELATORIO_BOLETOBOL_DT_DOCUMENTO: TDateField
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
    end
    object fdqryRELATORIO_BOLETOBOL_DT_VENCIMENTO: TDateField
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
    end
    object fdqryRELATORIO_BOLETOBOL_NOSSO_NUMERO: TStringField
      FieldName = 'BOL_NOSSO_NUMERO'
      Origin = 'BOL_NOSSO_NUMERO'
      Size = 100
    end
    object fdqryRELATORIO_BOLETOBOL_VALOR_DOCUMENTO: TBCDField
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryRELATORIO_BOLETOBOL_SACADO_NOME: TStringField
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      Size = 100
    end
    object fdqryRELATORIO_BOLETOBOL_RECEBIMENTO: TIntegerField
      FieldName = 'BOL_RECEBIMENTO'
      Origin = 'BOL_RECEBIMENTO'
    end
    object fdqryRELATORIO_BOLETOBOL_ID_ORIGEM: TIntegerField
      FieldName = 'BOL_ID_ORIGEM'
      Origin = 'BOL_ID_ORIGEM'
    end
    object fdqryRELATORIO_BOLETOBOL_PARCELA: TIntegerField
      FieldName = 'BOL_PARCELA'
      Origin = 'BOL_PARCELA'
    end
    object fdqryRELATORIO_BOLETOBOL_DATA_QUEBRA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_DATA_QUEBRA'
      Origin = 'BOL_DATA_QUEBRA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRELATORIO_BOLETOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRELATORIO_BOLETOBOL_STATUS_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BOL_STATUS_DESCRICAO'
      Origin = 'BOL_STATUS_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 7
    end
    object fdqryRELATORIO_BOLETOBOL_STATUS: TStringField
      FieldName = 'BOL_STATUS'
      Origin = 'BOL_STATUS'
      Size = 1
    end
  end
  object frxdbdtstRELATORIO_BOLETO: TfrxDBDataset
    UserName = 'frxDBDatasetRELATORIO_BOLETOS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BOL_ID=BOL_ID'
      'BOL_DOCUMENTO=BOL_DOCUMENTO'
      'BOL_DT_DOCUMENTO=BOL_DT_DOCUMENTO'
      'BOL_DT_VENCIMENTO=BOL_DT_VENCIMENTO'
      'BOL_NOSSO_NUMERO=BOL_NOSSO_NUMERO'
      'BOL_VALOR_DOCUMENTO=BOL_VALOR_DOCUMENTO'
      'BOL_SACADO_NOME=BOL_SACADO_NOME'
      'BOL_RECEBIMENTO=BOL_RECEBIMENTO'
      'BOL_ID_ORIGEM=BOL_ID_ORIGEM'
      'BOL_PARCELA=BOL_PARCELA'
      'BOL_DATA_QUEBRA=BOL_DATA_QUEBRA'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'BOL_STATUS_DESCRICAO=BOL_STATUS_DESCRICAO'
      'BOL_STATUS=BOL_STATUS')
    DataSet = fdqryRELATORIO_BOLETO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 258
    Top = 70
  end
  object frxrprtRELATORIO_BOLETO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42143.598462233790000000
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
      
        'procedure frxDBDatasetRELATORIO_BOLETOSBOL_DATA_QUEBRAOnBeforePr' +
        'int(Sender: TfrxComponent);'
      'begin'
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualTituloQuebra.Text := '#39'Emiti' +
        'do em: '#39' + DateToStr(<frxDBDatasetRELATORIO_BOLETOS."BOL_DATA_QU' +
        'EBRA">);'
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualTituloQuebra.Text := '#39'Venci' +
        'mento em: '#39' + DateToStr(<frxDBDatasetRELATORIO_BOLETOS."BOL_DATA' +
        '_QUEBRA">);'
      'end;'
      ''
      'procedure memoDataOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualData.Text := <frxDBDatasetR' +
        'ELATORIO_BOLETOS."BOL_DT_VENCIMENTO">;'
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualData.Text := <frxDBDatasetR' +
        'ELATORIO_BOLETOS."BOL_DT_DOCUMENTO">;'
      'end;'
      ''
      'procedure vQualTituloOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<vQualQuebra> = '#39'E'#39') then vQualTitulo.Text := '#39'Vencimento'#39 +
        ';'
      
        '  if (<vQualQuebra> = '#39'V'#39') then vQualTitulo.Text := '#39'Dt Emiss'#227'o'#39 +
        ';'
      'end;'
      ''
      'procedure memoStatusOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetRELATORIO_BOLETOS."BOL_DT_VENCIMENTO"> < Date' +
        ') And ((<frxDBDatasetRELATORIO_BOLETOS."BOL_STATUS"> = '#39'ABERTO'#39')' +
        ') then'
      '    begin                 '
      '      memoStatus.Font.Color := clRed;'
      '      vQualData.Font.Color := clRed;'
      '      memoCodBoleto.Font.Color := clRed;          '
      '      memoDctoBoleto.Font.Color := clRed;  '
      '      memoNossoNumero.Font.Color := clRed;  '
      '      memoCodRcbto.Font.Color := clRed;'
      '      memoCodVenda.Font.Color := clRed;            '
      '      memoSacado.Font.Color := clRed;'
      '      memoVendedor.Font.Color := clRed;          '
      '      memoValor.Font.Color := clRed;   '
      '    end              '
      '    else'
      '    begin'
      '      memoStatus.Font.Color := clBlack;'
      '      vQualData.Font.Color := clBlack;'
      '      memoCodBoleto.Font.Color := clBlack;          '
      '      memoDctoBoleto.Font.Color := clBlack;  '
      '      memoNossoNumero.Font.Color := clBlack;  '
      '      memoCodRcbto.Font.Color := clBlack;'
      '      memoCodVenda.Font.Color := clBlack;          '
      '      memoSacado.Font.Color := clBlack;'
      '      memoVendedor.Font.Color := clBlack;          '
      '      memoValor.Font.Color := clBlack;          '
      '    end              '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 258
    Top = 119
    Datasets = <
      item
        DataSet = frxdbdtstRELATORIO_BOLETO
        DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.787401574803100000
        Top = 238.110390000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRELATORIO_BOLETO
        DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 20.787401574803100000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object memoStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.779530000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoStatusOnBeforePrint'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."BOL_STATUS_DESCRICAO"]')
          ParentFont = False
        end
        object memoCodBoleto: TfrxMemoView
          AllowVectorExport = True
          Left = 142.472480000000000000
          Top = 2.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_ID'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."BOL_ID"]')
          ParentFont = False
        end
        object memoDctoBoleto: TfrxMemoView
          AllowVectorExport = True
          Left = 223.622140000000000000
          Top = 2.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_DOCUMENTO'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."BOL_DOCUMENTO"]')
          ParentFont = False
        end
        object memoNossoNumero: TfrxMemoView
          AllowVectorExport = True
          Left = 305.110390000000000000
          Top = 2.779530000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_NOSSO_NUMERO'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."BOL_NOSSO_NUMERO"]')
          ParentFont = False
        end
        object memoCodRcbto: TfrxMemoView
          AllowVectorExport = True
          Left = 409.393940000000000000
          Top = 2.779530000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_RECEBIMENTO'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."BOL_RECEBIMENTO"]')
          ParentFont = False
        end
        object memoCodVenda: TfrxMemoView
          AllowVectorExport = True
          Left = 478.543600000000000000
          Top = 2.779530000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_ID_ORIGEM'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."BOL_ID_ORIGEM"]')
          ParentFont = False
        end
        object memoSacado: TfrxMemoView
          AllowVectorExport = True
          Left = 549.354670000000000000
          Top = 2.779530000000000000
          Width = 302.362400000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_SACADO_NOME'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."BOL_SACADO_NOME"]')
          ParentFont = False
        end
        object vQualData: TfrxMemoView
          AllowVectorExport = True
          Left = 60.252010000000000000
          Top = 2.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'memoDataOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'MostraData')
          ParentFont = False
        end
        object memoValor: TfrxMemoView
          AllowVectorExport = True
          Left = 963.441560000000000000
          Top = 2.779530000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataField = 'BOL_VALOR_DOCUMENTO'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."BOL_VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object memoVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 854.551181100000000000
          Top = 2.779530000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          DataField = 'VDR_FANTASIA_APELIDO'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRELATORIO_BOLETOS."VDR_FANTASIA_APELIDO"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 23.677180000000000000
        Top = 411.968770000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Height = 22.677180000000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 971.339210000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 105.826771650000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 105.826771650000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 84.826840000000000000
          Width = 1046.929810000000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 685.653533540000000000
          Top = 35.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 685.653533540000000000
          Top = 64.251966060000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000000000
          Width = 676.535870000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 38.015770000000000000
          Width = 676.535870000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 685.653977800000000000
          Top = 7.779530000000000000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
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
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 87.708720000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 142.472480000000000000
          Top = 87.708720000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Boleto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 223.622140000000000000
          Top = 87.708720000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Dcto Boleto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 305.110390000000000000
          Top = 87.708720000000000000
          Width = 102.047310000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Nosso N'#250'mero')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 409.393940000000000000
          Top = 87.708720000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Rcbto')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 478.543600000000000000
          Top = 87.708720000000000000
          Width = 68.031540000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'd. Venda')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 549.354670000000000000
          Top = 87.708720000000000000
          Width = 302.362400000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Nome Sacado')
          ParentFont = False
        end
        object vQualTitulo: TfrxMemoView
          AllowVectorExport = True
          Left = 60.252010000000000000
          Top = 87.708720000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          OnBeforePrint = 'vQualTituloOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'TituloData')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 963.441560000000000000
          Top = 87.708720000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Valor Boleto')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 854.551181100000000000
          Top = 87.708720000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Vendedor')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 30.236240000000000000
        Top = 185.196970000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetRELATORIO_BOLETOS."BOL_DATA_QUEBRA"'
        object vQualTituloQuebra: TfrxMemoView
          AllowVectorExport = True
          Top = 7.559060000000000000
          Width = 404.409710000000000000
          Height = 18.897650000000000000
          OnBeforePrint = 'frxDBDatasetRELATORIO_BOLETOSBOL_DATA_QUEBRAOnBeforePrint'
          DataSet = frxdbdtstRELATORIO_BOLETO
          DataSetName = 'frxDBDatasetRELATORIO_BOLETOS'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'TituloQuebra')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 283.464750000000000000
        Width = 1046.929810000000000000
        object Memo27: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 847.921770000000000000
          Top = 4.000000000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total do dia:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 944.543973460000000000
          Top = 4.000000000000000000
          Width = 98.267716540000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_BOLETOS."BOL_VALOR_DOCUMENTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 366.614410000000000000
        Width = 1046.929810000000000000
        object Memo28: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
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
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 847.921770000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 944.543973460000000000
          Top = 3.779530000000000000
          Width = 98.267716540000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRELATORIO_BOLETOS."BOL_VALOR_DOCUMENTO">,Maste' +
              'rData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxrprt1: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 40401.475989294000000000
    ReportOptions.LastChange = 42702.613024814820000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MDOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Trim(<Banco."DirLogo">) <> '#39#39' then'
      '  begin              '
      
        '     Logo_1.Picture.LoadFromFile(<Banco."DirLogo"> + '#39'\'#39' + <Banc' +
        'o."Numero"> + '#39'.bmp'#39');'
      '     Logo_2.Picture.Assign(Logo_1.Picture);'
      '     Logo_3.Picture.Assign(Logo_1.Picture);'
      '  end;     '
      ''
      '  if <Banco."Numero"> = '#39'104'#39' then'
      '  begin              '
      '    CedenteAgencia.Text  := <Titulo."CodCedente">;'
      '    CedenteAgencia2.Text := <Titulo."CodCedente">;'
      '    CedenteAgencia3.Text := <Titulo."CodCedente">;          '
      '  end else '
      '  begin'
      
        '    CedenteAgencia.Text  := <Cedente."Agencia">+'#39'-'#39'+<Cedente."Ag' +
        'enciaDigito">+'#39'/'#39'+<Cedente."CodigoCedente">;'
      
        '    CedenteAgencia2.Text := <Cedente."Agencia">+'#39'-'#39'+<Cedente."Ag' +
        'enciaDigito">+'#39'/'#39'+<Cedente."CodigoCedente">;'
      
        '    CedenteAgencia3.Text := <Cedente."Agencia">+'#39'-'#39'+<Cedente."Ag' +
        'enciaDigito">+'#39'/'#39'+<Cedente."CodigoCedente">;'
      '  end;                  '
      'end;'
      ''
      'procedure Page1OnAfterPrint(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 615
    Top = 218
    Datasets = <
      item
        DataSetName = 'Banco'
      end
      item
        DataSetName = 'Cedente'
      end
      item
        DataSetName = 'Titulo'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      OnAfterPrint = 'Page1OnAfterPrint'
      object MD: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Height = 1028.032160000000000000
        ParentFont = False
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MDOnBeforePrint'
        DataSetName = 'Titulo'
        RowCount = 0
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 180.417440000000000000
          Width = 94.488250000000000000
          Height = 37.039370080000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Banco."Numero"]-[Banco."Digito"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Logo_1: TfrxPictureView
          Align = baLeft
          AllowVectorExport = True
          Top = 0.102350000000001300
          Width = 180.060606060000000000
          Height = 37.000000000000000000
          Frame.Typ = [ftRight, ftBottom]
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 274.994434550000000000
          Width = 442.895795450000000000
          Height = 37.039370080000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'MS sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 483.779840000000000000
          Top = 17.140074240000000000
          Width = 234.330860000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Comprovante de Entrega  ')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 37.795275590000000000
          Width = 274.771653540000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            'Benefici'#225'rio')
          ParentFont = False
        end
        object CedenteNome: TfrxMemoView
          AllowVectorExport = True
          Top = 49.398268480000000000
          Width = 274.771653540000000000
          Height = 18.897650000000000000
          DataField = 'Nome'
          DataSetName = 'Cedente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            '[Cedente."Nome"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 275.147936050000000000
          Top = 37.795275590000000000
          Width = 169.702457650000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Ag'#234'ncia / C'#243'digo Benefici'#225'rio')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Top = 68.223562130000000000
          Width = 275.223097120000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Pagador')
          ParentFont = False
        end
        object TituloSacado_NomeSacado: TfrxMemoView
          AllowVectorExport = True
          Top = 79.587198490000000000
          Width = 274.872604240000000000
          Height = 18.897650000000000000
          DataField = 'Sacado_NomeSacado'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            '[Titulo."Sacado_NomeSacado"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 444.454545450000000000
          Top = 37.795275590000000000
          Width = 273.109153030000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Motivo de n'#227'o entrega. (Para uso da empresa entregadora)')
          ParentFont = False
        end
        object CedenteAgencia: TfrxMemoView
          AllowVectorExport = True
          Left = 275.000000000000000000
          Top = 49.041743940000010000
          Width = 170.078740160000000000
          Height = 18.897650000000000000
          DataSetName = 'Cedente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[Cedente."Agencia"][IIF(<Cedente."AgenciaDigito">='#39'0'#39','#39#39','#39'-'#39'+<Ce' +
              'dente."AgenciaDigito">)]/[Cedente."CodigoCedente"]')
          ParentFont = False
          WordWrap = False
        end
        object TituloNossoNum: TfrxMemoView
          AllowVectorExport = True
          Left = 275.147936050000000000
          Top = 79.587198490000000000
          Width = 169.702457650000000000
          Height = 18.897650000000000000
          DataField = 'NossoNum'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[Titulo."NossoNum"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 275.147936050000000000
          Top = 68.028155570000000000
          Width = 169.702457650000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Nosso N'#250'mero')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 451.515151520000000000
          Top = 56.102349989999990000
          Width = 71.217609160000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) Mudou-se')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 451.757575760000000000
          Top = 86.209973760000000000
          Width = 71.217609160000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) Recusado')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 451.515151520000000000
          Top = 115.193259090000000000
          Width = 71.217609160000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) Desconhecido')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Top = 98.526592420000000000
          Width = 70.677642570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Vencimento')
          ParentFont = False
        end
        object TituloVencimento: TfrxMemoView
          AllowVectorExport = True
          Top = 109.647804540000000000
          Width = 70.677165350000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."Vencimento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 70.696969700000000000
          Top = 98.526592420000000000
          Width = 144.162491050000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' N'#250'mero do Documento')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 215.151515150000000000
          Top = 98.526592420000000000
          Width = 60.071581970000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Esp'#233'cie')
          ParentFont = False
        end
        object TituloNumeroDocumento: TfrxMemoView
          AllowVectorExport = True
          Left = 70.696969690000000000
          Top = 109.606299210000000000
          Width = 144.757575760000000000
          Height = 18.897650000000000000
          DataField = 'NumeroDocumento'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            '[Titulo."NumeroDocumento"]')
          ParentFont = False
          WordWrap = False
        end
        object TituloEspecieDoc: TfrxMemoView
          AllowVectorExport = True
          Left = 215.151515150000000000
          Top = 109.606299210000000000
          Width = 60.094488190000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            '[Titulo."EspecieMod"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 275.000000000000000000
          Top = 98.526592420000000000
          Width = 170.078740160000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Valor do Documento')
          ParentFont = False
        end
        object TituloValorDocumento: TfrxMemoView
          AllowVectorExport = True
          Left = 275.000000000000000000
          Top = 109.606299210000000000
          Width = 169.870130310000000000
          Height = 18.897650000000000000
          DataField = 'ValorDocumento'
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            '[Titulo."ValorDocumento"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Top = 128.829622730000000000
          Width = 156.283703170000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Recebemos o T'#237'tulo')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 156.060606060000000000
          Top = 128.829622730000000000
          Width = 78.253400150000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Data')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 234.090909090000000000
          Top = 128.072046970000000000
          Width = 210.897637800000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Assinatura')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 530.303030300000000000
          Top = 56.102350000000000000
          Width = 71.217609160000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) Ausente')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 530.545454540000000000
          Top = 86.209973770000000000
          Width = 71.217609160000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) N'#227'o procurado')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 530.303030300000000000
          Top = 115.193259100000000000
          Width = 71.217609160000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) Falecido')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 609.090909090000000000
          Top = 56.102350000000000000
          Width = 71.217609160000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) N'#227'o existe No indicado')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 609.333333330000000000
          Top = 86.209973770000000000
          Width = 93.187306130000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) Endere'#231'o insuficiente')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 609.090909090000000000
          Top = 115.193259100000000000
          Width = 103.035790980000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '(  ) Outros (anotar no verso)')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 444.472440940000000000
          Top = 128.503937010000000000
          Width = 78.253400150000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          Memo.UTF8W = (
            ' Data')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 522.727272730000000000
          Top = 128.503937010000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            ' Assinatura')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Top = 140.193259090000000000
          Width = 156.472440940000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            'com as caracteristicas acima')
          ParentFont = False
          WordWrap = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 156.818181820000000000
          Top = 140.193259090000000000
          Width = 77.713049100000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 234.090909090000000000
          Top = 140.193259090000000000
          Width = 210.897637800000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 444.472440940000000000
          Top = 140.193259090000000000
          Width = 78.236220470000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 522.727272730000000000
          Top = 140.193259090000000000
          Width = 195.170686680000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Top = 159.132653030000000000
          Width = 600.980672870000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Local de pagamento')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 600.757575760000000000
          Top = 159.132653030000000000
          Width = 117.647339540000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            ' Data do processamento')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Top = 170.496289390000000000
          Width = 601.169410640000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            '[Titulo."LocalPagamento"]')
          ParentFont = False
          WordWrap = False
        end
        object TituloDataProcessamento: TfrxMemoView
          AllowVectorExport = True
          Left = 601.757575760000000000
          Top = 170.496289390000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DataField = 'DataProcessamento'
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[Titulo."DataProcessamento"]')
          ParentFont = False
          WordWrap = False
        end
        object Line1: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 200.548546670000000000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 547.800000000000000000
          Top = 359.223562120000000000
          Width = 194.953461950000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Memo.UTF8W = (
            ' ( - ) Desconto / Abatimento')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 547.800000000000000000
          Top = 370.587198480000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 547.800000000000000000
          Top = 389.526592420000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Memo.UTF8W = (
            ' ( + ) Mora / Multa')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 547.800000000000000000
          Top = 400.890228780000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 547.800000000000000000
          Top = 419.829622730000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Memo.UTF8W = (
            ' ( = ) Valor Cobrado')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 547.800000000000000000
          Top = 431.193259090000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
        end
        object Line2: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 450.573593030000000000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 275.000000000000000000
          Top = 602.875683550000000000
          Width = 442.895795450000000000
          Height = 37.039370080000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '  [Titulo."LinhaDigitavel"]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Line3: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 593.284168180000000000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Left = 180.417440000000000000
          Top = 602.875683540000000000
          Width = 94.488250000000000000
          Height = 37.039370080000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Banco."Numero"]-[Banco."Digito"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Logo_3: TfrxPictureView
          Align = baLeft
          AllowVectorExport = True
          Top = 602.728200300000000000
          Width = 180.060606060000000000
          Height = 37.000000000000000000
          Frame.Typ = [ftRight, ftBottom]
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Top = 639.747062420000000000
          Width = 535.829157720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Local de pagamento')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Left = 535.606060610000000000
          Top = 639.747062420000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' Vencimento')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Top = 651.110698780000000000
          Width = 535.937007870000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftBottom]
          Memo.UTF8W = (
            '[Titulo."LocalPagamento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Left = 535.606060610000000000
          Top = 651.110698780000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."Vencimento"]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 535.606060610000000000
          Top = 670.050092720000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' Ag'#234'ncia / C'#243'digo Benefici'#225'rio')
          ParentFont = False
        end
        object CedenteAgencia3: TfrxMemoView
          AllowVectorExport = True
          Left = 535.606060610000000000
          Top = 681.413729080000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[Cedente."Agencia"][IIF(<Cedente."AgenciaDigito">='#39'0'#39','#39#39','#39'-'#39'+<Ce' +
              'dente."AgenciaDigito">)]/[Cedente."CodigoCedente"]')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo96: TfrxMemoView
          AllowVectorExport = True
          Top = 360.981137880000000000
          Width = 534.556191840000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Instru'#231#245'es de responsabilidade do BENEFICI'#193'RIO. Qualquer d'#250'vida ' +
              'sobre este boleto, contate o BENEFICI'#193'RIO.')
          ParentFont = False
        end
        object TituloInstrucao1: TfrxMemoView
          AllowVectorExport = True
          Top = 372.344774250000000000
          Width = 533.963513330000000000
          Height = 75.848484840000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Titulo."Mensagem"]')
          ParentFont = False
        end
        object Memo97: TfrxMemoView
          AllowVectorExport = True
          Top = 450.890228790000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Pagador:')
          ParentFont = False
        end
        object TituloSacado_NomeSacado1: TfrxMemoView
          AllowVectorExport = True
          Left = 95.454545450000000000
          Top = 450.890228790000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'Sacado_NomeSacado'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Titulo."Sacado_NomeSacado"]')
          ParentFont = False
        end
        object TituloSacado_Logradouro: TfrxMemoView
          AllowVectorExport = True
          Left = 95.454545450000000000
          Top = 469.829622720000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Titulo."Sacado_Logradouro"], [Titulo."Sacado_Numero"] - [Titulo' +
              '."Sacado_Complemento"]')
          ParentFont = False
          WordWrap = False
        end
        object TituloSacado_Bairro: TfrxMemoView
          AllowVectorExport = True
          Left = 95.454545460000000000
          Top = 488.769016670000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'Sacado_Bairro'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Titulo."Sacado_Bairro"]')
          ParentFont = False
        end
        object Line6: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 538.496289390000000000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo100: TfrxMemoView
          AllowVectorExport = True
          Top = 526.617501510000000000
          Width = 132.283464570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' Sacador/Avalista:')
          ParentFont = False
        end
        object Memo101: TfrxMemoView
          AllowVectorExport = True
          Top = 539.526592420000100000
          Width = 146.677403960000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' Recebemos atrav'#233's do cheque n'#250'mero')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          AllowVectorExport = True
          Left = 222.727272730000000000
          Top = 539.526592420000100000
          Width = 272.434979720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'do banco')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          AllowVectorExport = True
          Left = 495.454545450000000000
          Top = 539.526592420000100000
          Width = 204.403439720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Autentica'#231#227'o Mec'#226'nica')
          ParentFont = False
        end
        object Memo104: TfrxMemoView
          AllowVectorExport = True
          Top = 551.647804540000100000
          Width = 495.162252440000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' Esta quita'#231#227'o s'#243' ter'#225' validade ap'#243's o pagamento do cheque pelo')
          ParentFont = False
        end
        object Memo105: TfrxMemoView
          AllowVectorExport = True
          Top = 563.769016660000100000
          Width = 495.162252440000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' banco sacado.')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 535.606060610000000000
          Top = 700.041743940000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            ' Nosso N'#250'mero')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 535.606060610000000000
          Top = 710.647804540000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Titulo."NossoNum"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Left = 535.606060610000000000
          Top = 730.344774240000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          Memo.UTF8W = (
            ' ( = ) Valor do Documento')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 535.606060610000000000
          Top = 740.950834840000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Titulo."ValorDocumento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 536.363636370000000000
          Top = 759.890228780000000000
          Width = 194.953461950000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop]
          Memo.UTF8W = (
            ' ( - ) Desconto / Abatimento')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 536.363636370000000000
          Top = 771.253865140000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 536.363636370000000000
          Top = 790.193259080000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Memo.UTF8W = (
            ' ( + ) Mora / Multa')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 536.363636370000000000
          Top = 801.556895440000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftBottom]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 536.363636370000000000
          Top = 820.496289390000000000
          Width = 195.711037710000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          Memo.UTF8W = (
            ' ( = ) Valor Cobrado')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 536.363636370000000000
          Top = 831.859925750000000000
          Width = 167.923005760000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft]
          HAlign = haRight
          ParentFont = False
          WordWrap = False
        end
        object Line4: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 850.799319690000000000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo106: TfrxMemoView
          AllowVectorExport = True
          Top = 700.041743930000000000
          Width = 132.283464570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Data do Documento')
          ParentFont = False
        end
        object Memo107: TfrxMemoView
          AllowVectorExport = True
          Top = 711.162956050000000000
          Width = 132.283464570000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."DataDocumento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo108: TfrxMemoView
          AllowVectorExport = True
          Left = 132.909090910000000000
          Top = 700.041743930000000000
          Width = 132.283464570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' N'#250'mero do Documento')
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          AllowVectorExport = True
          Left = 132.909090910000000000
          Top = 711.162956050000000000
          Width = 132.283464570000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."NumeroDocumento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo110: TfrxMemoView
          AllowVectorExport = True
          Left = 265.121212120000000000
          Top = 700.041743930000000000
          Width = 66.141732280000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Esp'#233'cie Doc.')
          ParentFont = False
        end
        object Memo111: TfrxMemoView
          AllowVectorExport = True
          Left = 265.121212120000000000
          Top = 711.121450720000000000
          Width = 66.141732280000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."EspecieDoc"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo112: TfrxMemoView
          AllowVectorExport = True
          Left = 331.030303030000000000
          Top = 700.041743930000000000
          Width = 66.141732280000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Aceite')
          ParentFont = False
        end
        object Memo113: TfrxMemoView
          AllowVectorExport = True
          Left = 331.030303030000000000
          Top = 711.121450720000000000
          Width = 66.141732280000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[IIF(<Titulo."Aceite"> = 0, '#39'S'#39', '#39'N'#39')]')
          ParentFont = False
          WordWrap = False
        end
        object Memo114: TfrxMemoView
          AllowVectorExport = True
          Left = 396.969696960000000000
          Top = 700.041743930000000000
          Width = 138.859460760000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Data do Processamento')
          ParentFont = False
        end
        object Memo115: TfrxMemoView
          AllowVectorExport = True
          Left = 396.969696960000000000
          Top = 711.162956050000000000
          Width = 138.858983540000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."DataProcessamento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo116: TfrxMemoView
          AllowVectorExport = True
          Top = 730.344774240000000000
          Width = 132.283464570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Uso do Banco')
          ParentFont = False
        end
        object Memo117: TfrxMemoView
          AllowVectorExport = True
          Top = 741.465986360000000000
          Width = 132.283464570000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
        end
        object Memo118: TfrxMemoView
          AllowVectorExport = True
          Left = 132.575757580000000000
          Top = 730.344774240000000000
          Width = 66.141732280000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Carteira')
          ParentFont = False
        end
        object Memo119: TfrxMemoView
          AllowVectorExport = True
          Left = 132.575757580000000000
          Top = 741.424481030000000000
          Width = 66.141732280000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[Titulo."Carteira"][IIF(<Cedente."Modalidade">='#39#39','#39#39','#39'/'#39'+<Cedent' +
              'e."Modalidade">)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo120: TfrxMemoView
          AllowVectorExport = True
          Left = 198.636363640000000000
          Top = 730.344774240000000000
          Width = 66.141732280000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Esp'#233'cie')
          ParentFont = False
        end
        object Memo121: TfrxMemoView
          AllowVectorExport = True
          Left = 197.878787880000000000
          Top = 741.424481030000000000
          Width = 66.141732280000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."EspecieMod"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo122: TfrxMemoView
          AllowVectorExport = True
          Left = 265.151515150000000000
          Top = 730.344774240000000000
          Width = 132.283464570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Quantidade')
          ParentFont = False
        end
        object Memo123: TfrxMemoView
          AllowVectorExport = True
          Left = 265.151515150000000000
          Top = 741.465986360000000000
          Width = 132.283464570000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
        end
        object Memo124: TfrxMemoView
          AllowVectorExport = True
          Left = 396.969696970000000000
          Top = 730.344774240000000000
          Width = 138.859460760000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight]
          Memo.UTF8W = (
            ' Valor')
          ParentFont = False
        end
        object Memo125: TfrxMemoView
          AllowVectorExport = True
          Left = 396.969696970000000000
          Top = 741.465986360000000000
          Width = 138.858983540000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
        end
        object Memo126: TfrxMemoView
          AllowVectorExport = True
          Top = 760.647804540000000000
          Width = 534.556191840000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Instru'#231#245'es de responsabilidade do BENEFICI'#193'RIO. Qualquer d'#250'vida ' +
              'sobre este boleto, contate o BENEFICI'#193'RIO.')
          ParentFont = False
        end
        object Memo127: TfrxMemoView
          AllowVectorExport = True
          Top = 772.011440910000000000
          Width = 534.721089090000000000
          Height = 74.870439090000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Titulo."Mensagem"]')
          ParentFont = False
        end
        object Memo128: TfrxMemoView
          AllowVectorExport = True
          Top = 851.556895450000000000
          Width = 46.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Pagador:')
          ParentFont = False
        end
        object Memo129: TfrxMemoView
          AllowVectorExport = True
          Left = 47.454545450000000000
          Top = 851.556895450000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'Sacado_NomeSacado'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Titulo."Sacado_NomeSacado"]')
          ParentFont = False
        end
        object Memo132: TfrxMemoView
          AllowVectorExport = True
          Left = 47.454545450000000000
          Top = 870.496289380000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Titulo."Sacado_Logradouro"], [Titulo."Sacado_Numero"] - [Titulo' +
              '."Sacado_Complemento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo134: TfrxMemoView
          AllowVectorExport = True
          Left = 47.454545460000000000
          Top = 889.435683330000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'Sacado_Bairro'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Titulo."Sacado_Bairro"]')
          ParentFont = False
        end
        object Memo135: TfrxMemoView
          AllowVectorExport = True
          Left = 47.454545450000000000
          Top = 908.375077260000000000
          Width = 456.630180000000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Titulo."Sacado_CEP"] - [Titulo."Sacado_Cidade"] / [Titulo."Saca' +
              'do_UF"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo137: TfrxMemoView
          AllowVectorExport = True
          Top = 927.284168170000000000
          Width = 132.283464570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            ' Sacador/Avalista:')
          ParentFont = False
        end
        object Line5: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 939.435683330000000000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object BarCode1: TfrxBarCodeView
          AllowVectorExport = True
          Left = 5.303030310000000000
          Top = 941.708410610000000000
          Width = 409.200000000000000000
          Height = 48.000000000000000000
          BarType = bcCode_2_5_interleaved
          Expression = '<Titulo."CodBarras">'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '75691028460042664431623456720012150740000010000'
          WideBarRatio = 1.000000000000000000
          Zoom = 1.240000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ColorBar = clBlack
        end
        object Line7: TfrxLineView
          Align = baWidth
          AllowVectorExport = True
          Top = 996.283464566928900000
          Width = 718.110700000000000000
          Color = clBlack
          Frame.Style = fsDot
          Frame.Typ = [ftTop]
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 536.121212120000000000
          Top = 925.375077260000000000
          Width = 72.283464570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo de Baixa')
          ParentFont = False
        end
        object Memo138: TfrxMemoView
          AllowVectorExport = True
          Left = 463.454545450000000000
          Top = 939.193259090000000000
          Width = 92.403439720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Autentica'#231#227'o Mec'#226'nica /')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 556.000000000000000000
          Top = 939.000000000000000000
          Width = 112.403439720000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'FICHA DE COMPENSA'#199#195'O')
          ParentFont = False
        end
        object Memo140: TfrxMemoView
          AllowVectorExport = True
          Top = 871.000000000000000000
          Width = 46.488250000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo141: TfrxMemoView
          AllowVectorExport = True
          Left = 341.000000000000000000
          Top = 926.000000000000000000
          Width = 54.488250000000000000
          Height = 10.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CPF / CNPJ:')
          ParentFont = False
        end
        object Memo130: TfrxMemoView
          AllowVectorExport = True
          Left = 464.000000000000000000
          Top = 852.060606070000000000
          Width = 54.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CPF / CNPJ:')
          ParentFont = False
        end
        object Memo131: TfrxMemoView
          AllowVectorExport = True
          Left = 520.000000000000000000
          Top = 852.000000000000000000
          Width = 154.416203030000000000
          Height = 18.897650000000000000
          DataField = 'Sacado_CNPJCPF'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Titulo."Sacado_CNPJCPF"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Left = 536.121212120000000000
          Top = 524.375077260000000000
          Width = 72.283464570000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo de Baixa')
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          AllowVectorExport = True
          Top = 470.000000000000000000
          Width = 46.488250000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo136: TfrxMemoView
          AllowVectorExport = True
          Left = 341.000000000000000000
          Top = 525.000000000000000000
          Width = 54.488250000000000000
          Height = 10.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CPF / CNPJ:')
          ParentFont = False
        end
        object Memo142: TfrxMemoView
          AllowVectorExport = True
          Left = 464.000000000000000000
          Top = 451.060606070000000000
          Width = 54.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'CPF / CNPJ:')
          ParentFont = False
        end
        object Memo143: TfrxMemoView
          AllowVectorExport = True
          Left = 520.000000000000000000
          Top = 451.000000000000000000
          Width = 154.416203030000000000
          Height = 18.897650000000000000
          DataField = 'Sacado_CNPJCPF'
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Titulo."Sacado_CNPJCPF"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo144: TfrxMemoView
          AllowVectorExport = True
          Left = 95.450000000000000000
          Top = 507.000000000000000000
          Width = 456.630180000000000000
          Height = 18.897650000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Titulo."Sacado_CEP"] - [Titulo."Sacado_Cidade"] / [Titulo."Saca' +
              'do_UF"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Top = 670.000000000000000000
          Width = 418.000000000000000000
          Height = 30.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            ' Benefici'#225'rio')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 681.098268480000000000
          Width = 410.000000000000000000
          Height = 14.897650000000000000
          DataField = 'Nome'
          DataSetName = 'Cedente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Cedente."Nome"]')
          ParentFont = False
        end
        object Memo133: TfrxMemoView
          AllowVectorExport = True
          Left = 418.000000000000000000
          Top = 670.000000000000000000
          Width = 118.000000000000000000
          Height = 30.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' CNPJ / CPF')
          ParentFont = False
        end
        object Memo139: TfrxMemoView
          AllowVectorExport = True
          Left = 420.000000000000000000
          Top = 681.100000000000000000
          Width = 110.000000000000000000
          Height = 14.897650000000000000
          DataSetName = 'Cedente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Cedente."CNPJCPF"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 414.969696960000000000
          Top = 331.530000000000000000
          Width = 133.000000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' Data do Processamento')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 548.000000000000000000
          Top = 247.300000000000000000
          Width = 169.700000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
        object TituloVencimento2: TfrxMemoView
          AllowVectorExport = True
          Left = 550.000000000000000000
          Top = 258.400000000000000000
          Width = 165.700000000000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."Vencimento"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 180.417440000000000000
          Top = 210.000000000000000000
          Width = 94.488250000000000000
          Height = 37.039370080000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[Banco."Numero"]-[Banco."Digito"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaBottom
        end
        object Logo_2: TfrxPictureView
          Align = baLeft
          AllowVectorExport = True
          Top = 210.102350000000000000
          Width = 180.060606060000000000
          Height = 37.000000000000000000
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo39: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 483.779840000000000000
          Top = 227.140074240000000000
          Width = 234.330860000000000000
          Height = 18.897650000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Recibo do Pagador')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Top = 247.300000000000000000
          Width = 290.000000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            ' Benefici'#225'rio')
          ParentFont = False
        end
        object CedenteNome2: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 258.398268480000000000
          Width = 286.000000000000000000
          Height = 14.897650000000000000
          DataField = 'Nome'
          DataSetName = 'Cedente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Cedente."Nome"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 548.000000000000000000
          Top = 303.530000000000000000
          Width = 169.700000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8W = (
            ' Ag'#234'ncia / C'#243'digo do Benefici'#225'rio')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Top = 275.500000000000000000
          Width = 717.500000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8W = (
            ' Endere'#231'o Benefici'#225'rio / Sacador Avalista')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 286.587198490000000000
          Width = 714.000000000000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[Cedente."Logradouro"], [Cedente."NumeroRes"] [Cedente."Compleme' +
              'nto"] - [Cedente."Bairro"] - [Cedente."Cidade"]/[Cedente."UF"] [' +
              'Cedente."CEP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object CedenteAgencia2: TfrxMemoView
          AllowVectorExport = True
          Left = 550.000000000000000000
          Top = 314.790000000000000000
          Width = 166.000000000000000000
          Height = 14.900000000000000000
          DataSetName = 'Cedente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '')
          ParentFont = False
          WordWrap = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 290.000000000000000000
          Top = 303.526592420000000000
          Width = 125.000000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Quantidade')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 230.000000000000000000
          Top = 303.526592420000000000
          Width = 60.071581970000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' Esp'#233'cie')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 232.000000000000000000
          Top = 314.790000000000000000
          Width = 56.094488190000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."EspecieMod"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 548.000000000000000000
          Top = 331.530000000000000000
          Width = 169.700000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8W = (
            '( = ) Valor do Documento')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 550.000000000000000000
          Top = 342.000000000000000000
          Width = 165.870130310000000000
          Height = 14.900000000000000000
          DataField = 'ValorDocumento'
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Titulo."ValorDocumento"]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Top = 303.500000000000000000
          Width = 169.870000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Nosso N'#250'mero')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 415.000000010000000000
          Top = 303.530000000000000000
          Width = 133.000000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            '(x) Valor')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 290.000000000000000000
          Top = 247.300000000000000000
          Width = 110.000000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' CNPJ/CPF')
          ParentFont = False
        end
        object CNPJ: TfrxMemoView
          AllowVectorExport = True
          Left = 293.000000000000000000
          Top = 258.400000000000000000
          Width = 102.000000000000000000
          Height = 14.897650000000000000
          DataSetName = 'Cedente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Cedente."CNPJCPF"]')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 400.000000000000000000
          Top = 247.300000000000000000
          Width = 148.000000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Sacado / Avalista')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 2.147936050000000000
          Top = 314.791922900000000000
          Width = 165.702457650000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Titulo."NossoNum"]')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Left = 170.000000000000000000
          Top = 303.500000000000000000
          Width = 60.071581970000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            'Carteira')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 172.000000000000000000
          Top = 314.790000000000000000
          Width = 56.094488190000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '[Titulo."Carteira"][IIF(<Cedente."Modalidade">='#39#39','#39#39','#39'/'#39'+<Cedent' +
              'e."Modalidade">)]')
          ParentFont = False
          WordWrap = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Top = 331.530000000000000000
          Width = 132.283464570000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' Data do Documento')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 342.000000000000000000
          Width = 124.283464570000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."DataDocumento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Left = 132.500000000000000000
          Top = 331.530000000000000000
          Width = 157.500000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' N'#250'mero do Documento')
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          AllowVectorExport = True
          Left = 134.909090910000000000
          Top = 342.000000000000000000
          Width = 140.283464570000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."NumeroDocumento"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 290.000000000000000000
          Top = 331.530000000000000000
          Width = 78.141732280000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' Esp'#233'cie Documento')
          ParentFont = False
        end
        object Memo91: TfrxMemoView
          AllowVectorExport = True
          Left = 294.121212120000000000
          Top = 342.000000000000000000
          Width = 70.141732280000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."EspecieDoc"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo92: TfrxMemoView
          AllowVectorExport = True
          Left = 368.030303030000000000
          Top = 331.530000000000000000
          Width = 46.900000000000000000
          Height = 28.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8W = (
            ' Aceite')
          ParentFont = False
        end
        object Memo93: TfrxMemoView
          AllowVectorExport = True
          Left = 372.030303030000000000
          Top = 342.000000000000000000
          Width = 38.141732280000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[IIF(<Titulo."Aceite"> = 0, '#39'Sim'#39', '#39'N'#227'o'#39')]')
          ParentFont = False
          WordWrap = False
        end
        object Memo94: TfrxMemoView
          AllowVectorExport = True
          Left = 416.969696960000000000
          Top = 342.000000000000000000
          Width = 118.858983540000000000
          Height = 14.900000000000000000
          DataSetName = 'Titulo'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Titulo."DataProcessamento"]')
          ParentFont = False
          WordWrap = False
        end
      end
    end
  end
  object fdqryLISTA_RETORNO_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select '
      '    tb_boleto_retorno.bolr_empresa,'
      '    tb_boleto_retorno.bolr_id,'
      '    tb_boleto_retorno.bolr_dt_vencimento,'
      '    tb_boleto_retorno.bolr_dt_documento,'
      '    tb_boleto_retorno.bolr_dt_processamento,'
      '    tb_boleto_retorno.bolr_dt_ocorrencia,'
      '    tb_boleto_retorno.bolr_dt_credito,'
      '    tb_boleto_retorno.bolr_dt_baixa,'
      '    tb_boleto_retorno.bolr_numero_documento,'
      '    tb_boleto_retorno.bolr_nosso_numero,'
      '    tb_boleto_retorno.bolr_carteira,'
      '    tb_boleto_retorno.bolr_valor_documento,'
      '    tb_boleto_retorno.bolr_valor_despesa_cobranca,'
      '    tb_boleto_retorno.bolr_valor_abatimento,'
      '    tb_boleto_retorno.bolr_valor_desconto,'
      '    tb_boleto_retorno.bolr_valor_mora_juros,'
      '    tb_boleto_retorno.bolr_valor_iof,'
      '    tb_boleto_retorno.bolr_valor_outras_despesas,'
      '    tb_boleto_retorno.bolr_valor_outros_creditos,'
      '    tb_boleto_retorno.bolr_valor_recebido,'
      '    tb_boleto_retorno.bolr_valor_pago,'
      '    tb_boleto_retorno.bolr_id_recebimento,'
      '    tb_boleto_retorno.bolr_motivo_rejeicao,'
      '    tb_boleto_retorno.bolr_cnpj_sacado,'
      '    tb_boleto_retorno.bolr_nome_sacado,'
      '    tb_boleto_retorno.bolr_status_boleto,'
      '    tb_boleto_retorno.bolr_situacao,'
      '    tb_boleto_retorno.bolr_ocorrencia_banco,'
      '    tb_boleto_retorno.bolr_motivo_banco,'
      '    tb_boleto_retorno.bolr_nome_arquivo_retorno,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_sacado_cnpj_cpf,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_documento,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_documento'
      'from tb_boleto_retorno'
      
        '    left outer join tb_boleto on (tb_boleto_retorno.bolr_empresa' +
        ' = tb_boleto.bol_empresa) and (tb_boleto_retorno.bolr_id_recebim' +
        'ento = tb_boleto.bol_recebimento) and (tb_boleto.bol_status <> '#39 +
        'C'#39')'
      
        '    left outer join tb_recebimento on (tb_boleto.bol_empresa = t' +
        'b_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_r' +
        'ecebimento.rec_id) and (tb_recebimento.rec_status <> '#39'CN'#39')'
      'where '
      '   ('
      '      (tb_boleto_retorno.bolr_empresa = :bolr_empresa)'
      '   )'
      'Order by tb_boleto.bol_dt_vencimento desc')
    Left = 258
    Top = 167
    ParamData = <
      item
        Name = 'BOLR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_RETORNO_BOLETOBOLR_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'BOLR_EMPRESA'
      Origin = 'BOLR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_ID: TIntegerField
      DisplayLabel = 'C'#243'd. Retorno'
      FieldName = 'BOLR_ID'
      Origin = 'BOLR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_DT_DOCUMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Documento'
      FieldName = 'BOLR_DT_DOCUMENTO'
      Origin = 'BOLR_DT_DOCUMENTO'
    end
    object fdqryLISTA_RETORNO_BOLETOBOL_DT_VENCIMENTO: TDateField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vencimento'
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_DT_PROCESSAMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Processamento'
      FieldName = 'BOLR_DT_PROCESSAMENTO'
      Origin = 'BOLR_DT_PROCESSAMENTO'
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_DT_OCORRENCIA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Ocorr'#234'ncia'
      FieldName = 'BOLR_DT_OCORRENCIA'
      Origin = 'BOLR_DT_OCORRENCIA'
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_DT_CREDITO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Cr'#233'dito'
      FieldName = 'BOLR_DT_CREDITO'
      Origin = 'BOLR_DT_CREDITO'
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_DT_BAIXA: TDateField
      Alignment = taCenter
      DisplayLabel = 'Dt. Baixa'
      FieldName = 'BOLR_DT_BAIXA'
      Origin = 'BOLR_DT_BAIXA'
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_NUMERO_DOCUMENTO: TStringField
      Alignment = taRightJustify
      DisplayLabel = 'N'#250'mero Dcto'
      FieldName = 'BOLR_NUMERO_DOCUMENTO'
      Origin = 'BOLR_NUMERO_DOCUMENTO'
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_NOSSO_NUMERO: TStringField
      Alignment = taRightJustify
      DisplayLabel = 'Nosso N'#250'mero'
      DisplayWidth = 100
      FieldName = 'BOLR_NOSSO_NUMERO'
      Origin = 'BOLR_NOSSO_NUMERO'
      Size = 10
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOLR_CARTEIRA'
      Origin = 'BOLR_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO: TBCDField
      DisplayLabel = 'Vlr Dcto'
      FieldName = 'BOLR_VALOR_DOCUMENTO'
      Origin = 'BOLR_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Vlr Desconto'
      FieldName = 'BOLR_VALOR_DESCONTO'
      Origin = 'BOLR_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_VALOR_MORA_JUROS: TBCDField
      DisplayLabel = 'Vlr Juros'
      FieldName = 'BOLR_VALOR_MORA_JUROS'
      Origin = 'BOLR_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_VALOR_RECEBIDO: TBCDField
      DisplayLabel = 'Vlr Recebido'
      FieldName = 'BOLR_VALOR_RECEBIDO'
      Origin = 'BOLR_VALOR_RECEBIDO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_VALOR_PAGO: TBCDField
      DisplayLabel = 'Vlr Pago'
      FieldName = 'BOLR_VALOR_PAGO'
      Origin = 'BOLR_VALOR_PAGO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_STATUS_BOLETO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'BOLR_STATUS_BOLETO'
      Origin = 'BOLR_STATUS_BOLETO'
      Size = 2
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'BOLR_SITUACAO'
      Origin = 'BOLR_SITUACAO'
      Size = 100
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_NOME_ARQUIVO_RETORNO: TStringField
      DisplayLabel = 'Nome Arquivo Retorno'
      FieldName = 'BOLR_NOME_ARQUIVO_RETORNO'
      Origin = 'BOLR_NOME_ARQUIVO_RETORNO'
      Size = 100
    end
    object fdqryLISTA_RETORNO_BOLETOBOL_SACADO_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Sacado'
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RETORNO_BOLETOBOL_SACADO_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_RETORNO_BOLETOBOL_DOCUMENTO: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero Dcto'
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_ID_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'd. Recebimento'
      FieldName = 'BOLR_ID_RECEBIMENTO'
      Origin = 'BOLR_ID_RECEBIMENTO'
    end
    object fdqryLISTA_RETORNO_BOLETOREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Sacado'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RETORNO_BOLETOREC_DOCUMENTO: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#186' Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_DT_VENCIMENTO: TDateField
      FieldName = 'BOLR_DT_VENCIMENTO'
      Origin = 'BOLR_DT_VENCIMENTO'
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_CNPJ_SACADO: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'BOLR_CNPJ_SACADO'
      Origin = 'BOLR_MOTIVO_REJEICAO'
      Size = 14
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_NOME_SACADO: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'BOLR_NOME_SACADO'
      Origin = 'BOLR_NOME_SACADO'
      Size = 100
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_OCORRENCIA_BANCO: TStringField
      DisplayLabel = 'Ocorr'#234'ncia Banco'
      FieldName = 'BOLR_OCORRENCIA_BANCO'
      Origin = 'BOLR_OCORRENCIA_BANCO'
      Size = 100
    end
    object fdqryLISTA_RETORNO_BOLETOBOLR_MOTIVO_BANCO: TStringField
      DisplayLabel = 'Motivo Banco'
      FieldName = 'BOLR_MOTIVO_BANCO'
      Origin = 'BOLR_MOTIVO_BANCO'
      Size = 100
    end
  end
  object fdqryTB_RETORNO_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select '
      '    tb_boleto_retorno.bolr_empresa,'
      '    tb_boleto_retorno.bolr_id,'
      '    tb_boleto_retorno.bolr_dt_vencimento,'
      '    tb_boleto_retorno.bolr_dt_documento,'
      '    tb_boleto_retorno.bolr_dt_processamento,'
      '    tb_boleto_retorno.bolr_dt_ocorrencia,'
      '    tb_boleto_retorno.bolr_dt_credito,'
      '    tb_boleto_retorno.bolr_dt_baixa,'
      '    tb_boleto_retorno.bolr_dt_arquivo,'
      '    tb_boleto_retorno.bolr_numero_documento,'
      '    tb_boleto_retorno.bolr_nosso_numero,'
      '    tb_boleto_retorno.bolr_carteira,'
      '    tb_boleto_retorno.bolr_valor_documento,'
      '    tb_boleto_retorno.bolr_valor_despesa_cobranca,'
      '    tb_boleto_retorno.bolr_valor_abatimento,'
      '    tb_boleto_retorno.bolr_valor_desconto,'
      '    tb_boleto_retorno.bolr_valor_mora_juros,'
      '    tb_boleto_retorno.bolr_valor_iof,'
      '    tb_boleto_retorno.bolr_valor_outras_despesas,'
      '    tb_boleto_retorno.bolr_valor_outros_creditos,'
      '    tb_boleto_retorno.bolr_valor_recebido,'
      '    tb_boleto_retorno.bolr_valor_pago,'
      '    tb_boleto_retorno.bolr_id_recebimento,'
      '    tb_boleto_retorno.bolr_motivo_rejeicao,'
      '    tb_boleto_retorno.bolr_cnpj_sacado,'
      '    tb_boleto_retorno.bolr_nome_sacado,'
      '    tb_boleto_retorno.bolr_status_boleto,'
      '    tb_boleto_retorno.bolr_ocorrencia_banco,'
      '    tb_boleto_retorno.bolr_motivo_banco,'
      '    tb_boleto_retorno.bolr_situacao,'
      '    tb_boleto_retorno.bolr_nome_arquivo_retorno'
      'from tb_boleto_retorno'
      'where '
      '   ('
      '      (tb_boleto_retorno.bolr_empresa = :bolr_empresa)'
      '   )'
      '')
    Left = 82
    Top = 167
    ParamData = <
      item
        Name = 'BOLR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_RETORNO_BOLETOBOLR_EMPRESA: TIntegerField
      FieldName = 'BOLR_EMPRESA'
      Origin = 'BOLR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RETORNO_BOLETOBOLR_ID: TIntegerField
      FieldName = 'BOLR_ID'
      Origin = 'BOLR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RETORNO_BOLETOBOLR_DT_VENCIMENTO: TDateField
      FieldName = 'BOLR_DT_VENCIMENTO'
      Origin = 'BOLR_DT_VENCIMENTO'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_DT_DOCUMENTO: TDateField
      FieldName = 'BOLR_DT_DOCUMENTO'
      Origin = 'BOLR_DT_DOCUMENTO'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_DT_PROCESSAMENTO: TDateField
      FieldName = 'BOLR_DT_PROCESSAMENTO'
      Origin = 'BOLR_DT_PROCESSAMENTO'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_DT_OCORRENCIA: TDateField
      FieldName = 'BOLR_DT_OCORRENCIA'
      Origin = 'BOLR_DT_OCORRENCIA'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_DT_CREDITO: TDateField
      FieldName = 'BOLR_DT_CREDITO'
      Origin = 'BOLR_DT_CREDITO'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_DT_BAIXA: TDateField
      FieldName = 'BOLR_DT_BAIXA'
      Origin = 'BOLR_DT_BAIXA'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_DT_ARQUIVO: TDateField
      FieldName = 'BOLR_DT_ARQUIVO'
      Origin = 'BOLR_DT_ARQUIVO'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_NUMERO_DOCUMENTO: TStringField
      FieldName = 'BOLR_NUMERO_DOCUMENTO'
      Origin = 'BOLR_NUMERO_DOCUMENTO'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_NOSSO_NUMERO: TStringField
      DisplayWidth = 100
      FieldName = 'BOLR_NOSSO_NUMERO'
      Origin = 'BOLR_NOSSO_NUMERO'
      Size = 10
    end
    object fdqryTB_RETORNO_BOLETOBOLR_CARTEIRA: TStringField
      FieldName = 'BOLR_CARTEIRA'
      Origin = 'BOLR_CARTEIRA'
      Size = 10
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_DOCUMENTO: TBCDField
      FieldName = 'BOLR_VALOR_DOCUMENTO'
      Origin = 'BOLR_VALOR_DOCUMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_DESPESA_COBRANCA: TBCDField
      FieldName = 'BOLR_VALOR_DESPESA_COBRANCA'
      Origin = 'BOLR_VALOR_DESPESA_COBRANCA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_ABATIMENTO: TBCDField
      FieldName = 'BOLR_VALOR_ABATIMENTO'
      Origin = 'BOLR_VALOR_ABATIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_DESCONTO: TBCDField
      FieldName = 'BOLR_VALOR_DESCONTO'
      Origin = 'BOLR_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_MORA_JUROS: TBCDField
      FieldName = 'BOLR_VALOR_MORA_JUROS'
      Origin = 'BOLR_VALOR_MORA_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_IOF: TBCDField
      FieldName = 'BOLR_VALOR_IOF'
      Origin = 'BOLR_VALOR_IOF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_OUTRAS_DESPESAS: TBCDField
      FieldName = 'BOLR_VALOR_OUTRAS_DESPESAS'
      Origin = 'BOLR_VALOR_OUTRAS_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_OUTROS_CREDITOS: TBCDField
      FieldName = 'BOLR_VALOR_OUTROS_CREDITOS'
      Origin = 'BOLR_VALOR_OUTROS_CREDITOS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_RECEBIDO: TBCDField
      FieldName = 'BOLR_VALOR_RECEBIDO'
      Origin = 'BOLR_VALOR_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_VALOR_PAGO: TBCDField
      FieldName = 'BOLR_VALOR_PAGO'
      Origin = 'BOLR_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_MOTIVO_REJEICAO: TStringField
      FieldName = 'BOLR_MOTIVO_REJEICAO'
      Origin = 'BOLR_MOTIVO_REJEICAO'
      Size = 50
    end
    object fdqryTB_RETORNO_BOLETOBOLR_CNPJ_SACADO: TStringField
      FieldName = 'BOLR_CNPJ_SACADO'
      Origin = 'BOLR_CNPJ_SACADO'
      Size = 14
    end
    object fdqryTB_RETORNO_BOLETOBOLR_NOME_SACADO: TStringField
      FieldName = 'BOLR_NOME_SACADO'
      Origin = 'BOLR_NOME_SACADO'
      Size = 100
    end
    object fdqryTB_RETORNO_BOLETOBOLR_STATUS_BOLETO: TStringField
      FieldName = 'BOLR_STATUS_BOLETO'
      Origin = 'BOLR_STATUS_BOLETO'
      Size = 2
    end
    object fdqryTB_RETORNO_BOLETOBOLR_SITUACAO: TStringField
      FieldName = 'BOLR_SITUACAO'
      Origin = 'BOLR_SITUACAO'
      Size = 100
    end
    object fdqryTB_RETORNO_BOLETOBOLR_NOME_ARQUIVO_RETORNO: TStringField
      FieldName = 'BOLR_NOME_ARQUIVO_RETORNO'
      Origin = 'BOLR_NOME_ARQUIVO_RETORNO'
      Size = 100
    end
    object fdqryTB_RETORNO_BOLETOBOLR_ID_RECEBIMENTO: TIntegerField
      FieldName = 'BOLR_ID_RECEBIMENTO'
      Origin = 'BOLR_ID_RECEBIMENTO'
    end
    object fdqryTB_RETORNO_BOLETOBOLR_OCORRENCIA_BANCO: TStringField
      FieldName = 'BOLR_OCORRENCIA_BANCO'
      Origin = 'BOLR_OCORRENCIA_BANCO'
      Size = 100
    end
    object fdqryTB_RETORNO_BOLETOBOLR_MOTIVO_BANCO: TStringField
      FieldName = 'BOLR_MOTIVO_BANCO'
      Origin = 'BOLR_MOTIVO_BANCO'
      Size = 100
    end
  end
  object dsLISTA_RETORNO_BOLETO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RETORNO_BOLETO
    Left = 258
    Top = 218
  end
  object dsTB_RETORNO_BOLETO: TDataSource
    DataSet = fdqryTB_RETORNO_BOLETO
    Left = 82
    Top = 218
  end
  object frxdbdtstRETORNO_BOLETO: TfrxDBDataset
    UserName = 'frxDBDatasetRETORNO_BOLETO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RET_STATUS=RET_STATUS'
      'RET_ID=RET_ID'
      'RET_NOSSO_NUMERO=RET_NOSSO_NUMERO'
      'RET_DT_PROCESSAMENTO=RET_DT_PROCESSAMENTO'
      'RET_VALOR_DOCUMENTO=RET_VALOR_DOCUMENTO'
      'RET_VALOR_RECEBIDO=RET_VALOR_RECEBIDO'
      'RET_SITUACAO=RET_SITUACAO'
      'RET_DT_BAIXA=RET_DT_BAIXA')
    DataSet = fdmtbRETORNO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 442
    Top = 22
  end
  object frxrprtRETORNO_BOLETO: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 42142.386251134260000000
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
    Left = 442
    Top = 70
    Datasets = <
      item
        DataSet = frxdbdtstRETORNO_BOLETO
        DataSetName = 'frxDBDatasetRETORNO_BOLETO'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Times New Roman'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874015748030000
        Top = 302.362400000000000000
        Width = 755.906000000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 653.858690000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 680.315400000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRETORNO_BOLETO
        DataSetName = 'frxDBDatasetRETORNO_BOLETO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRETORNO_BOLETORET_STATUS: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataField = 'RET_STATUS'
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."RET_STATUS"]')
          ParentFont = False
        end
        object frxDBDatasetRETORNO_BOLETORET_ID: TfrxMemoView
          AllowVectorExport = True
          Left = 40.795300000000000000
          Top = 2.000000000000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'RET_ID'
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."RET_ID"]')
          ParentFont = False
        end
        object frxDBDatasetRETORNO_BOLETORET_DT_PROCESSAMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 114.944960000000000000
          Top = 2.000000000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataField = 'RET_DT_PROCESSAMENTO'
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."RET_DT_PROCESSAMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRETORNO_BOLETORET_VALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 195.874150000000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataField = 'RET_VALOR_DOCUMENTO'
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."RET_VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetRETORNO_BOLETORET_VALOR_RECEBIDO: TfrxMemoView
          AllowVectorExport = True
          Left = 272.614410000000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataField = 'RET_VALOR_RECEBIDO'
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."RET_VALOR_RECEBIDO"]')
          ParentFont = False
        end
        object frxDBDatasetRETORNO_BOLETORET_SITUACAO: TfrxMemoView
          AllowVectorExport = True
          Left = 349.764070000000000000
          Top = 2.000000000000000000
          Width = 404.409710000000000000
          Height = 15.118110240000000000
          DataField = 'RET_SITUACAO'
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."RET_SITUACAO"]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 102.803149606299200000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 83.826840000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 394.629723540000000000
          Top = 37.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 394.629723540000000000
          Top = 65.031540000000010000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 389.291590000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 38.015770000000010000
          Width = 389.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 65.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 65.031540000000010000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 66.590600000000000000
          Top = 65.031540000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 394.630167800000000000
          Top = 7.779530000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 65.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 85.929190000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 40.795300000000000000
          Top = 85.929190000000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Id. Rcbto')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 114.944960000000000000
          Top = 85.929190000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Arquivo')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 195.874150000000000000
          Top = 85.929190000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Dcto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 272.614410000000000000
          Top = 85.929190000000000000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Rcbto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 349.764070000000000000
          Top = 85.929190000000000000
          Width = 404.409710000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Situa'#231#227'o')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 260.787570000000000000
        Width = 755.906000000000000000
        object Memo22: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 59.559060000000000000
          Top = 1.779530000000022000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 195.874150000000000000
          Top = 1.779530000000022000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."RET_VALOR_DOCUMENTO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 272.614410000000000000
          Top = 1.779530000000022000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."RET_VALOR_RECEBIDO">,MasterDat' +
              'a1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 1.779530000000022000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Reg.:')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 138.063080000000000000
          Top = 2.000000000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Totais:')
          ParentFont = False
        end
      end
    end
  end
  object fdqryRETORNO_BOLETOS_LIDOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select distinct'
      '    tb_boleto_conf.bolc_id,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_cedente_convenio,'
      '    tb_boleto_conf.bolc_cedente_conta,'
      '    tb_boleto_conf.bolc_cedente_agencia,'
      '    tb_boleto_retorno.bolr_empresa,    '
      '    tb_boleto_retorno.bolr_dt_vencimento,'
      '    tb_boleto_retorno.bolr_dt_documento,'
      '    tb_boleto_retorno.bolr_dt_processamento,'
      '    tb_boleto_retorno.bolr_dt_ocorrencia,'
      '    tb_boleto_retorno.bolr_dt_credito,'
      '    tb_boleto_retorno.bolr_dt_baixa,'
      '    tb_boleto_retorno.bolr_numero_documento,'
      '    tb_boleto_retorno.bolr_nosso_numero,'
      '    tb_boleto_retorno.bolr_carteira,'
      '    tb_boleto_retorno.bolr_valor_documento,'
      '    tb_boleto_retorno.bolr_valor_despesa_cobranca,'
      '    tb_boleto_retorno.bolr_valor_abatimento,'
      '    tb_boleto_retorno.bolr_valor_desconto,'
      '    tb_boleto_retorno.bolr_valor_mora_juros,'
      '    tb_boleto_retorno.bolr_valor_iof,'
      '    tb_boleto_retorno.bolr_valor_outras_despesas,'
      '    tb_boleto_retorno.bolr_valor_outros_creditos,'
      '    tb_boleto_retorno.bolr_valor_recebido,'
      '    tb_boleto_retorno.bolr_valor_pago,'
      '    tb_boleto_retorno.bolr_id_recebimento,'
      '    tb_boleto_retorno.bolr_motivo_rejeicao,'
      '    tb_boleto_retorno.bolr_cnpj_sacado,'
      '    tb_boleto_retorno.bolr_nome_sacado,'
      '    tb_boleto_retorno.bolr_status_boleto,'
      '    tb_boleto_retorno.bolr_situacao,'
      '    tb_boleto_retorno.bolr_nome_arquivo_retorno,'
      
        '    substring(tb_boleto_retorno.bolr_nome_arquivo_retorno from 1' +
        ' for 2) as bolr_nome_arq_ret_reduzido,'
      '    tb_recebimento.rec_cliente,'
      '    tb_boleto.bol_sacado_nome,'
      '    tb_boleto.bol_sacado_cnpj_cpf,'
      '    tb_boleto.bol_dt_vencimento,'
      '    tb_boleto.bol_documento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_boleto_antecipado,'
      '    case :pTData when '#39'B'#39' then tb_boleto_retorno.bolr_dt_baixa'
      
        '                 when '#39'P'#39' then tb_boleto_retorno.bolr_dt_process' +
        'amento'
      
        '                 when '#39'V'#39' then tb_boleto_retorno.bolr_dt_vencime' +
        'nto'
      
        '                 when '#39'A'#39' then tb_boleto_retorno.bolr_dt_arquivo' +
        '  '
      '    end as bolr_quebra'
      'from tb_boleto_retorno'
      
        '    left outer join tb_boleto on (tb_boleto_retorno.bolr_empresa' +
        ' = tb_boleto.bol_empresa) and (tb_boleto_retorno.bolr_id_recebim' +
        'ento = tb_boleto.bol_recebimento) and (tb_boleto.bol_status <> '#39 +
        'C'#39')'
      
        '    left outer join tb_boleto_conf on (tb_boleto.bol_empresa = t' +
        'b_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_' +
        'boleto_conf.bolc_id)'
      
        '    left outer join tb_recebimento on (tb_boleto.bol_empresa = t' +
        'b_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_r' +
        'ecebimento.rec_id) and (tb_recebimento.rec_status <> '#39'CN'#39')'
      'where '
      '   ('
      '      (tb_boleto_retorno.bolr_empresa = :bolr_empresa)'
      '   and'
      
        '      (tb_boleto_retorno.bolr_dt_processamento between :data_ini' +
        'cial and :data_final)'
      '   and'
      '      (tb_boleto.bol_boleto_conf = :bolr_config)'
      '   )'
      
        'Order by tb_boleto_conf.bolc_banco_nome, bolr_quebra, tb_recebim' +
        'ento.rec_documento')
    Left = 442
    Top = 119
    ParamData = <
      item
        Name = 'PTDATA'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'BOLR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
        Name = 'BOLR_CONFIG'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryRETORNO_BOLETOS_LIDOSBOLC_ID: TIntegerField
      FieldName = 'BOLC_ID'
      Origin = 'BOLC_ID'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLC_BANCO: TIntegerField
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLC_BANCO_NOME: TStringField
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      Size = 80
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLC_CEDENTE_CONVENIO: TStringField
      FieldName = 'BOLC_CEDENTE_CONVENIO'
      Origin = 'BOLC_CEDENTE_CONVENIO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLC_CEDENTE_CONTA: TStringField
      FieldName = 'BOLC_CEDENTE_CONTA'
      Origin = 'BOLC_CEDENTE_CONTA'
      Size = 15
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLC_CEDENTE_AGENCIA: TStringField
      FieldName = 'BOLC_CEDENTE_AGENCIA'
      Origin = 'BOLC_CEDENTE_AGENCIA'
      Size = 15
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_EMPRESA: TIntegerField
      FieldName = 'BOLR_EMPRESA'
      Origin = 'BOLR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_DT_VENCIMENTO: TDateField
      FieldName = 'BOLR_DT_VENCIMENTO'
      Origin = 'BOLR_DT_VENCIMENTO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_DT_DOCUMENTO: TDateField
      FieldName = 'BOLR_DT_DOCUMENTO'
      Origin = 'BOLR_DT_DOCUMENTO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_DT_PROCESSAMENTO: TDateField
      FieldName = 'BOLR_DT_PROCESSAMENTO'
      Origin = 'BOLR_DT_PROCESSAMENTO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_DT_OCORRENCIA: TDateField
      FieldName = 'BOLR_DT_OCORRENCIA'
      Origin = 'BOLR_DT_OCORRENCIA'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_DT_CREDITO: TDateField
      FieldName = 'BOLR_DT_CREDITO'
      Origin = 'BOLR_DT_CREDITO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_DT_BAIXA: TDateField
      FieldName = 'BOLR_DT_BAIXA'
      Origin = 'BOLR_DT_BAIXA'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_NUMERO_DOCUMENTO: TStringField
      FieldName = 'BOLR_NUMERO_DOCUMENTO'
      Origin = 'BOLR_NUMERO_DOCUMENTO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_NOSSO_NUMERO: TStringField
      FieldName = 'BOLR_NOSSO_NUMERO'
      Origin = 'BOLR_NOSSO_NUMERO'
      Size = 100
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_CARTEIRA: TStringField
      FieldName = 'BOLR_CARTEIRA'
      Origin = 'BOLR_CARTEIRA'
      Size = 10
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_DOCUMENTO: TBCDField
      FieldName = 'BOLR_VALOR_DOCUMENTO'
      Origin = 'BOLR_VALOR_DOCUMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_DESPESA_COBRANCA: TBCDField
      FieldName = 'BOLR_VALOR_DESPESA_COBRANCA'
      Origin = 'BOLR_VALOR_DESPESA_COBRANCA'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_ABATIMENTO: TBCDField
      FieldName = 'BOLR_VALOR_ABATIMENTO'
      Origin = 'BOLR_VALOR_ABATIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_DESCONTO: TBCDField
      FieldName = 'BOLR_VALOR_DESCONTO'
      Origin = 'BOLR_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_MORA_JUROS: TBCDField
      FieldName = 'BOLR_VALOR_MORA_JUROS'
      Origin = 'BOLR_VALOR_MORA_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_IOF: TBCDField
      FieldName = 'BOLR_VALOR_IOF'
      Origin = 'BOLR_VALOR_IOF'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_OUTRAS_DESPESAS: TBCDField
      FieldName = 'BOLR_VALOR_OUTRAS_DESPESAS'
      Origin = 'BOLR_VALOR_OUTRAS_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_OUTROS_CREDITOS: TBCDField
      FieldName = 'BOLR_VALOR_OUTROS_CREDITOS'
      Origin = 'BOLR_VALOR_OUTROS_CREDITOS'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_RECEBIDO: TBCDField
      FieldName = 'BOLR_VALOR_RECEBIDO'
      Origin = 'BOLR_VALOR_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_VALOR_PAGO: TBCDField
      FieldName = 'BOLR_VALOR_PAGO'
      Origin = 'BOLR_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_ID_RECEBIMENTO: TIntegerField
      FieldName = 'BOLR_ID_RECEBIMENTO'
      Origin = 'BOLR_ID_RECEBIMENTO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_MOTIVO_REJEICAO: TStringField
      FieldName = 'BOLR_MOTIVO_REJEICAO'
      Origin = 'BOLR_MOTIVO_REJEICAO'
      Size = 50
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_CNPJ_SACADO: TStringField
      FieldName = 'BOLR_CNPJ_SACADO'
      Origin = 'BOLR_CNPJ_SACADO'
      Size = 14
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_NOME_SACADO: TStringField
      FieldName = 'BOLR_NOME_SACADO'
      Origin = 'BOLR_NOME_SACADO'
      Size = 100
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_STATUS_BOLETO: TStringField
      FieldName = 'BOLR_STATUS_BOLETO'
      Origin = 'BOLR_STATUS_BOLETO'
      Size = 2
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_SITUACAO: TStringField
      FieldName = 'BOLR_SITUACAO'
      Origin = 'BOLR_SITUACAO'
      Size = 100
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_NOME_ARQUIVO_RETORNO: TStringField
      FieldName = 'BOLR_NOME_ARQUIVO_RETORNO'
      Origin = 'BOLR_NOME_ARQUIVO_RETORNO'
      Size = 100
    end
    object fdqryRETORNO_BOLETOS_LIDOSREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOL_SACADO_NOME: TStringField
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      Size = 100
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOL_SACADO_CNPJ_CPF: TStringField
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      Size = 14
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOL_DT_VENCIMENTO: TDateField
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOL_DOCUMENTO: TStringField
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryRETORNO_BOLETOS_LIDOSBOLR_QUEBRA: TDateField
      FieldName = 'BOLR_QUEBRA'
      Origin = 'BOLR_QUEBRA'
    end
    object fdqryRETORNO_BOLETOS_LIDOSREC_BOLETO_ANTECIPADO: TStringField
      FieldName = 'REC_BOLETO_ANTECIPADO'
      Origin = 'REC_BOLETO_ANTECIPADO'
      Size = 1
    end
    object fdmmtRETORNO_BOLETOS_LIDOSBOLR_NOME_ARQ_RET_REDUZIDO: TStringField
      FieldName = 'BOLR_NOME_ARQ_RET_REDUZIDO'
      Origin = 'BOLR_NOME_ARQ_RET_REDUZIDO'
      Size = 100
    end
  end
  object frxdbdtstRETORNO_BOLETOS_LIDOS: TfrxDBDataset
    UserName = 'frxDBDatasetRETORNO_BOLETO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'BOLC_ID=BOLC_ID'
      'BOLC_BANCO=BOLC_BANCO'
      'BOLC_BANCO_NOME=BOLC_BANCO_NOME'
      'BOLC_CEDENTE_CONVENIO=BOLC_CEDENTE_CONVENIO'
      'BOLC_CEDENTE_CONTA=BOLC_CEDENTE_CONTA'
      'BOLC_CEDENTE_AGENCIA=BOLC_CEDENTE_AGENCIA'
      'BOLR_EMPRESA=BOLR_EMPRESA'
      'BOLR_DT_VENCIMENTO=BOLR_DT_VENCIMENTO'
      'BOLR_DT_DOCUMENTO=BOLR_DT_DOCUMENTO'
      'BOLR_DT_PROCESSAMENTO=BOLR_DT_PROCESSAMENTO'
      'BOLR_DT_OCORRENCIA=BOLR_DT_OCORRENCIA'
      'BOLR_DT_CREDITO=BOLR_DT_CREDITO'
      'BOLR_DT_BAIXA=BOLR_DT_BAIXA'
      'BOLR_NUMERO_DOCUMENTO=BOLR_NUMERO_DOCUMENTO'
      'BOLR_NOSSO_NUMERO=BOLR_NOSSO_NUMERO'
      'BOLR_CARTEIRA=BOLR_CARTEIRA'
      'BOLR_VALOR_DOCUMENTO=BOLR_VALOR_DOCUMENTO'
      'BOLR_VALOR_DESPESA_COBRANCA=BOLR_VALOR_DESPESA_COBRANCA'
      'BOLR_VALOR_ABATIMENTO=BOLR_VALOR_ABATIMENTO'
      'BOLR_VALOR_DESCONTO=BOLR_VALOR_DESCONTO'
      'BOLR_VALOR_MORA_JUROS=BOLR_VALOR_MORA_JUROS'
      'BOLR_VALOR_IOF=BOLR_VALOR_IOF'
      'BOLR_VALOR_OUTRAS_DESPESAS=BOLR_VALOR_OUTRAS_DESPESAS'
      'BOLR_VALOR_OUTROS_CREDITOS=BOLR_VALOR_OUTROS_CREDITOS'
      'BOLR_VALOR_RECEBIDO=BOLR_VALOR_RECEBIDO'
      'BOLR_VALOR_PAGO=BOLR_VALOR_PAGO'
      'BOLR_ID_RECEBIMENTO=BOLR_ID_RECEBIMENTO'
      'BOLR_MOTIVO_REJEICAO=BOLR_MOTIVO_REJEICAO'
      'BOLR_CNPJ_SACADO=BOLR_CNPJ_SACADO'
      'BOLR_NOME_SACADO=BOLR_NOME_SACADO'
      'BOLR_STATUS_BOLETO=BOLR_STATUS_BOLETO'
      'BOLR_SITUACAO=BOLR_SITUACAO'
      'BOLR_NOME_ARQUIVO_RETORNO=BOLR_NOME_ARQUIVO_RETORNO'
      'REC_CLIENTE=REC_CLIENTE'
      'BOL_SACADO_NOME=BOL_SACADO_NOME'
      'BOL_SACADO_CNPJ_CPF=BOL_SACADO_CNPJ_CPF'
      'BOL_DT_VENCIMENTO=BOL_DT_VENCIMENTO'
      'BOL_DOCUMENTO=BOL_DOCUMENTO'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'BOLR_QUEBRA=BOLR_QUEBRA'
      'REC_BOLETO_ANTECIPADO=REC_BOLETO_ANTECIPADO'
      'BOLR_NOME_ARQ_RET_REDUZIDO=BOLR_NOME_ARQ_RET_REDUZIDO')
    DataSet = fdqryRETORNO_BOLETOS_LIDOS
    BCDToCurrency = False
    DataSetOptions = []
    Left = 442
    Top = 167
  end
  object frxrprtRETORNO_BOLETOS_LIDOS: TfrxReport
    Version = '2022.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43048.725655011570000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Frac(<Line> / 2) = 0.5 then'
      '    mmoLinha.Color := $00EBEBEB'
      '  else'
      '    mmoLinha.Color := clWhite;'
      ''
      
        '  if (<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_MORA_JUROS"> > 0) ' +
        'then'
      '  begin              '
      '    mmoMoraJuros.Color :='#9'$FEC5E5;'
      
        '    mmoMoraJuros.Font.Style := fsBold;                          ' +
        '                            '
      '  end                '
      '  else'
      '  begin              '
      '    mmoMoraJuros.Color :='#9'mmoLinha.Color;'
      '    mmoMoraJuros.Font.Style := 0;        '
      '  end;              '
      'end;'
      ''
      'procedure mmStatusOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      
        '  if (<frxDBDatasetRETORNO_BOLETO."BOLR_STATUS_BOLETO"> = '#39'NE'#39') ' +
        'then'
      '    begin                 '
      '      mmStatus.Font.Color := clRed;'
      '      mmIdRcbto.Font.Color := clRed;'
      '      mmDtArquivo.Font.Color := clRed;'
      '      mmVlrDcto.Font.Color := clRed;'
      '      mmVlrRcbto.Font.Color := clRed;'
      '      mmSituacao.Font.Color := clRed;          '
      '    end              '
      '    else'
      '    begin                '
      '      mmStatus.Font.Color := clBlack;'
      '      mmIdRcbto.Font.Color := clBlack;'
      '      mmDtArquivo.Font.Color := clBlack;'
      '      mmVlrDcto.Font.Color := clBlack;'
      '      mmVlrRcbto.Font.Color := clBlack;'
      '      mmSituacao.Font.Color := clBlack;          '
      '    end              '
      'end;'
      ''
      ''
      'procedure mmoQuebraOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <vData> = '#39'P'#39' then'
      
        '    mmoQuebra.Text := '#39'DATA PROCESSAMENTO: '#39' + FormatDateTime('#39'd' +
        'd/mm/yyyy'#39', <frxDBDatasetRETORNO_BOLETO."BOLR_QUEBRA">)         ' +
        '        '
      '  else'
      '  if <vData> = '#39'A'#39' then      '
      
        '    mmoQuebra.Text := '#39'DATA ARQUIVO: '#39' + FormatDateTime('#39'dd/mm/y' +
        'yyy'#39', <frxDBDatasetRETORNO_BOLETO."BOLR_QUEBRA">)               ' +
        '  '
      '  else'
      '  if <vData> = '#39'B'#39' then      '
      
        '    mmoQuebra.Text := '#39'DATA BAIXA: '#39' + FormatDateTime('#39'dd/mm/yyy' +
        'y'#39', <frxDBDatasetRETORNO_BOLETO."BOLR_QUEBRA">)     '
      '  else'
      '  if <vData> = '#39'V'#39' then      '
      
        '    mmoQuebra.Text := '#39'DATA VENCIMENTO: '#39' + FormatDateTime('#39'dd/m' +
        'm/yyyy'#39', <frxDBDatasetRETORNO_BOLETO."BOLR_QUEBRA">);  '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 442
    Top = 218
    Datasets = <
      item
        DataSet = frxdbdtstRETORNO_BOLETOS_LIDOS
        DataSetName = 'frxDBDatasetRETORNO_BOLETO'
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
        Name = 'vData'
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
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Frame.Typ = []
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelatorioBoletoImportado: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Times New Roman'
      Font.Style = []
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 17.007874020000000000
        Top = 491.338900000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Top = 1.000000000000000000
          Width = 970.858690000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date] [Time]')
        end
        object Memo5: TfrxMemoView
          Align = baRight
          AllowVectorExport = True
          Left = 971.339210000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 20.031496062992100000
        Top = 275.905690000000000000
        Width = 1046.929810000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstRETORNO_BOLETOS_LIDOS
        DataSetName = 'frxDBDatasetRETORNO_BOLETO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 20.031496060000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object mmStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 2.000000000000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          OnBeforePrint = 'mmStatusOnBeforePrint'
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_STATUS_BOLETO"]')
          ParentFont = False
        end
        object mmIdRcbto: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 31.795300000000000000
          Top = 2.000000000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_ID_RECEBIMENTO"]')
          ParentFont = False
        end
        object mmDtArquivo: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 162.189032520000000000
          Top = 2.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_DT_PROCESSAMENTO"]')
          ParentFont = False
        end
        object mmVlrDcto: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 354.945062520000000000
          Top = 2.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_DOCUMENTO"]')
          ParentFont = False
        end
        object mmVlrRcbto: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 430.535662520000000000
          Top = 2.000000000000000000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_RECEBIDO"]')
          ParentFont = False
        end
        object mmSituacao: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 882.189188740000000000
          Top = 2.000000000000000000
          Width = 164.228510000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_SITUACAO"]')
          ParentFont = False
        end
        object frxDBDatasetRETORNO_BOLETOBOL_SACADO_NOME: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 672.425436060000000000
          Top = 2.000000000000000000
          Width = 209.763752680000000000
          Height = 15.118110240000000000
          DataField = 'BOL_SACADO_NOME'
          DataSet = frxdbdtstRETORNO_BOLETOS_LIDOS
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOL_SACADO_NOME"]')
        end
        object frxDBDatasetRETORNO_BOLETOREC_DOCUMENTO: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 92.267780000000000000
          Top = 2.000000000000000000
          Width = 69.921252520000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETOS_LIDOS
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<frxDBDatasetRETORNO_BOLETO."BOLR_NOME_ARQ_RET_REDUZIDO"> = '#39'DS'#39
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = clYellow
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 630.850606060000000000
          Top = 2.000000000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."REC_CLIENTE"]')
          ParentFont = False
        end
        object mmoMoraJuros: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 506.126213700000000000
          Top = 2.000000000000000000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_MORA_JUROS"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 566.598644880000000000
          Top = 2.000000000000000000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_DESCONTO"]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 290.693052520000000000
          Top = 2.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_DT_BAIXA"]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 226.441042520000000000
          Top = 2.000000000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetRETORNO_BOLETO."BOLR_DT_VENCIMENTO"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 104.314960630000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 83.826840000000000000
          Width = 1046.685530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 685.629723540000000000
          Top = 37.015745590000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 685.629723540000000000
          Top = 65.031540000000010000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vEndEmpresa2]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 680.291590000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 38.015770000000010000
          Width = 680.291590000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 65.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 153.519790000000000000
          Top = 65.031540000000010000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 66.590600000000000000
          Top = 65.031540000000010000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 685.630167800000000000
          Top = 7.779530000000001000
          Width = 359.055118110000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 194.315090000000000000
          Top = 65.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.559060000000000000
          Top = 85.929190000000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 31.795300000000000000
          Top = 85.929190000000000000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Id. Rcbto')
          ParentFont = False
        end
        object mmTituloArquivo: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 162.189032520000000000
          Top = 85.929190000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Arquivo')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 354.945062520000000000
          Top = 85.929190000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Docto')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 430.535662520000000000
          Top = 85.929190000000000000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Rcbto')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 884.078923230000000000
          Top = 85.929190000000000000
          Width = 164.228510000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Situa'#231#227'o')
          ParentFont = False
        end
        object mmRecebimento: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 92.267780000000000000
          Top = 86.102350000000000000
          Width = 69.921252520000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'N'#186' Documento')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 630.850606060000000000
          Top = 85.929190000000000000
          Width = 253.228317170000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            ' C'#243'digo / Nome do Sacado')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 506.126213700000000000
          Top = 86.149660000000000000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Mora/Juros')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 566.598644880000000000
          Top = 86.031540000000010000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr Desc')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 290.693052520000000000
          Top = 85.929190000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Dt. Baixa')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Align = baLeft
          AllowVectorExport = True
          Left = 226.441042520000000000
          Top = 85.929190000000000000
          Width = 64.252010000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimento')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.716450000000000000
        Top = 445.984540000000000000
        Width = 1046.929810000000000000
        object Memo43: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 21.716450000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 21.716450000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 59.559060000000000000
          Top = 2.913385826771673000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 354.945062520000000000
          Top = 2.913385829999981000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_DOCUMENTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 430.535662520000000000
          Top = 2.913385829999981000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_RECEBIDO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 2.559060000000000000
          Top = 2.913385829999981000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Reg.:')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 278.063080000000000000
          Top = 2.913385829999981000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 506.126213700000000000
          Top = 2.913385829999981000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_MORA_JUROS">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 566.598644880000000000
          Top = 2.913385829999981000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_DESCONTO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.921259840000000000
        Top = 185.196970000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetRETORNO_BOLETO."BOLC_BANCO_NOME"'
        object Memo41: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 21.921259840000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
        object frxDBDatasetRETORNO_BOLETOBOLC_BANCO: TfrxMemoView
          AllowVectorExport = True
          Width = 1046.551181100000000000
          Height = 20.787401570000000000
          DataSet = frxdbdtstRETORNO_BOLETOS_LIDOS
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            
              'BANCO: [<frxDBDatasetRETORNO_BOLETO."BOLC_BANCO">] - [<frxDBData' +
              'setRETORNO_BOLETO."BOLC_BANCO_NOME">] / CONV'#202'NIO: [<frxDBDataset' +
              'RETORNO_BOLETO."BOLC_CEDENTE_CONVENIO"> ] / AG'#202'NCIA: [<frxDBData' +
              'setRETORNO_BOLETO."BOLC_CEDENTE_AGENCIA">] / CONTA: [<frxDBDatas' +
              'etRETORNO_BOLETO."BOLC_CEDENTE_CONTA">]')
          ParentFont = False
          WordWrap = False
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
            end>
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677165350000000000
        Top = 362.834880000000000000
        Width = 1046.929810000000000000
        object Memo42: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677165350000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Left = 59.000000000000000000
          Top = 3.401574803149629000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Left = 354.945062520000000000
          Top = 3.401574799999992000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_DOCUMENTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Left = 430.535662520000000000
          Top = 3.401574799999992000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_RECEBIDO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 3.401574799999992000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Reg.:')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 296.960730000000000000
          Top = 3.401574799999992000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 506.126213700000000000
          Top = 3.401574799999992000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_MORA_JUROS">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 566.598644880000000000
          Top = 3.401574799999992000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_DESCONTO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 21.921259840000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDatasetRETORNO_BOLETO."BOLR_QUEBRA"'
        object mmoQuebra: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 21.921259840000000000
          OnBeforePrint = 'mmoQuebraOnBeforePrint'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'DATA')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 317.480520000000000000
        Width = 1046.929810000000000000
        object Memo52: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 1046.929810000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 59.000000000000000000
          Top = 3.508082860000002000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[COUNT(MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 354.945062520000000000
          Top = 3.508082860000002000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_DOCUMENTO">,MasterD' +
              'ata1)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 430.535662520000000000
          Top = 3.508082860000002000
          Width = 75.590551180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_RECEBIDO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 2.000000000000000000
          Top = 3.508082860000002000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde Reg.:')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Left = 296.960730000000000000
          Top = 3.508082860000002000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Left = 506.126213700000000000
          Top = 3.508082860000002000
          Width = 60.472431180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_MORA_JUROS">,Master' +
              'Data1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 566.598644880000000000
          Top = 3.508082860000002000
          Width = 64.251961180000000000
          Height = 15.118110240000000000
          DataSet = frxdbdtstRETORNO_BOLETO
          DataSetName = 'frxDBDatasetRETORNO_BOLETO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<frxDBDatasetRETORNO_BOLETO."BOLR_VALOR_DESCONTO">,MasterDa' +
              'ta1)]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryLISTA_BOLETO_SEM_REMESSA: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select'
      '    tb_boleto.*,'
      '    tb_recebimento.rec_juros,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_cedente_nome,'
      
        '    (tb_boleto_conf.bolc_cedente_agencia||'#39'-'#39'||tb_boleto_conf.bo' +
        'lc_cedente_agencia_dig) as agencia,'
      
        '    (tb_boleto_conf.bolc_cedente_conta||'#39'-'#39'||tb_boleto_conf.bolc' +
        '_cedente_conta_dig) as conta,'
      '    tb_recebimento.rec_cliente'
      'from tb_boleto'
      
        '   left outer join tb_boleto_conf on (tb_boleto.bol_empresa = tb' +
        '_boleto_conf.bolc_empresa) and (tb_boleto.bol_boleto_conf = tb_b' +
        'oleto_conf.bolc_id) '
      
        '   left outer join tb_recebimento on (tb_boleto.bol_empresa = tb' +
        '_recebimento.rec_empresa) and (tb_boleto.bol_recebimento = tb_re' +
        'cebimento.rec_id)'
      'where '
      '   ('
      '      (tb_boleto.bol_empresa = :bol_empresa)'
      '    and'
      '      (tb_boleto.bol_boleto_conf = :bol_boleto_conf)'
      '    and'
      '      (tb_boleto.bol_carteira = tb_boleto_conf.bolc_carteira)'
      '    and'
      
        '      ((case when :ptipo = '#39'E'#39' then tb_recebimento.rec_dt_emissa' +
        'o'
      
        '                               else tb_recebimento.rec_dt_vencim' +
        'ento'
      '       end) between :data_inicial and :data_final)'
      '    and'
      
        '      ((tb_boleto.bol_status  = '#39'A'#39') and (tb_boleto.bol_remessa ' +
        'is null))'
      '   )'
      'order by tb_boleto.bol_recebimento desc')
    Left = 82
    Top = 266
    ParamData = <
      item
        Name = 'BOL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BOL_BOLETO_CONF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PTIPO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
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
      end>
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_EMPRESA: TIntegerField
      FieldName = 'BOL_EMPRESA'
      Origin = 'BOL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BOL_ID'
      Origin = 'BOL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_REMESSA: TIntegerField
      FieldName = 'BOL_REMESSA'
      Origin = 'BOL_REMESSA'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SELECIONADO: TStringField
      DisplayLabel = 'Sel'
      FieldName = 'BOL_SELECIONADO'
      Origin = 'BOL_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BOL_STATUS'
      Origin = 'BOL_STATUS'
      Size = 1
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOL_CARTEIRA'
      Origin = 'BOL_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_PARCELA: TIntegerField
      FieldName = 'BOL_PARCELA'
      Origin = 'BOL_PARCELA'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_DOCUMENTO: TDateField
      DisplayLabel = 'Dt. Documento'
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencimento'
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_ESPECIE_DOC: TStringField
      FieldName = 'BOL_ESPECIE_DOC'
      Origin = 'BOL_ESPECIE_DOC'
      Size = 4
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BOL_DT_LANCAMENTO'
      Origin = 'BOL_DT_LANCAMENTO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_NOSSO_NUMERO: TStringField
      FieldName = 'BOL_NOSSO_NUMERO'
      Origin = 'BOL_NOSSO_NUMERO'
      Size = 100
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_DOCUMENTO: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_NOME: TStringField
      DisplayLabel = 'Nome Sacado'
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      Size = 100
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_ENDERECO: TStringField
      FieldName = 'BOL_SACADO_ENDERECO'
      Origin = 'BOL_SACADO_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_NUMERO: TStringField
      FieldName = 'BOL_SACADO_NUMERO'
      Origin = 'BOL_SACADO_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_COMPL: TStringField
      FieldName = 'BOL_SACADO_COMPL'
      Origin = 'BOL_SACADO_COMPL'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_BAIRRO: TStringField
      FieldName = 'BOL_SACADO_BAIRRO'
      Origin = 'BOL_SACADO_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_CIDADE: TStringField
      FieldName = 'BOL_SACADO_CIDADE'
      Origin = 'BOL_SACADO_CIDADE'
      Size = 80
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_UF: TStringField
      FieldName = 'BOL_SACADO_UF'
      Origin = 'BOL_SACADO_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_SACADO_CEP: TStringField
      FieldName = 'BOL_SACADO_CEP'
      Origin = 'BOL_SACADO_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_LOCAL_PAG: TStringField
      FieldName = 'BOL_LOCAL_PAG'
      Origin = 'BOL_LOCAL_PAG'
      Size = 100
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_ABATIMENTO: TBCDField
      FieldName = 'BOL_VALOR_ABATIMENTO'
      Origin = 'BOL_VALOR_ABATIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_MORA_JUROS: TBCDField
      FieldName = 'BOL_VALOR_MORA_JUROS'
      Origin = 'BOL_VALOR_MORA_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_VALOR_DESCONTO: TBCDField
      FieldName = 'BOL_VALOR_DESCONTO'
      Origin = 'BOL_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_PERCENTUAL_MULTA: TBCDField
      FieldName = 'BOL_PERCENTUAL_MULTA'
      Origin = 'BOL_PERCENTUAL_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_MORA_JUROS: TDateField
      FieldName = 'BOL_DT_MORA_JUROS'
      Origin = 'BOL_DT_MORA_JUROS'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_DESCONTO: TDateField
      FieldName = 'BOL_DT_DESCONTO'
      Origin = 'BOL_DT_DESCONTO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_ABATIMENTO: TDateField
      FieldName = 'BOL_DT_ABATIMENTO'
      Origin = 'BOL_DT_ABATIMENTO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_PROTESTO: TDateField
      FieldName = 'BOL_DT_PROTESTO'
      Origin = 'BOL_DT_PROTESTO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_MENSAGEM: TStringField
      DisplayWidth = 2000
      FieldName = 'BOL_MENSAGEM'
      Origin = 'BOL_MENSAGEM'
      Size = 2000
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_RECEBIMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Rec.'
      FieldName = 'BOL_RECEBIMENTO'
      Origin = 'BOL_RECEBIMENTO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOLC_BANCO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOLC_BANCO_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Banco Nome'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOLC_CEDENTE_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'BOLC_CEDENTE_NOME'
      Origin = 'BOLC_CEDENTE_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_BOLETO_SEM_REMESSAAGENCIA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETO_SEM_REMESSACONTA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_REMESSA_CANC: TIntegerField
      DisplayLabel = 'Remessa Canc.'
      FieldName = 'BOL_REMESSA_CANC'
      Origin = 'BOL_REMESSA_CANC'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_CODIGO_MORA: TStringField
      FieldName = 'BOL_CODIGO_MORA'
      Origin = 'BOL_CODIGO_MORA'
      Size = 1
    end
    object fdqryLISTA_BOLETO_SEM_REMESSAREC_CLIENTE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_BOLETO_SEM_REMESSAREC_JUROS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'REC_JUROS'
      Origin = 'REC_JUROS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_MULTA: TDateField
      FieldName = 'BOL_DT_MULTA'
      Origin = 'BOL_DT_MULTA'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_ORIGEM: TStringField
      FieldName = 'BOL_ORIGEM'
      Origin = 'BOL_ORIGEM'
      Size = 30
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_ID_ORIGEM: TIntegerField
      FieldName = 'BOL_ID_ORIGEM'
      Origin = 'BOL_ID_ORIGEM'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_BAIXA: TDateField
      FieldName = 'BOL_DT_BAIXA'
      Origin = 'BOL_DT_BAIXA'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_TIPO_PROTESTO: TStringField
      FieldName = 'BOL_TIPO_PROTESTO'
      Origin = 'BOL_TIPO_PROTESTO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_BOLETO_CONF: TIntegerField
      FieldName = 'BOL_BOLETO_CONF'
      Origin = 'BOL_BOLETO_CONF'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_ANTECIPACAO: TDateField
      FieldName = 'BOL_DT_ANTECIPACAO'
      Origin = 'BOL_DT_ANTECIPACAO'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_DT_RET_DESC: TDateField
      FieldName = 'BOL_DT_RET_DESC'
      Origin = 'BOL_DT_RET_DESC'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_NOME: TStringField
      FieldName = 'BOL_AVALISTA_NOME'
      Origin = 'BOL_AVALISTA_NOME'
      Size = 100
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_CNPJ_CPF: TStringField
      FieldName = 'BOL_AVALISTA_CNPJ_CPF'
      Origin = 'BOL_AVALISTA_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_ENDERECO: TStringField
      FieldName = 'BOL_AVALISTA_ENDERECO'
      Origin = 'BOL_AVALISTA_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_NUMERO: TStringField
      FieldName = 'BOL_AVALISTA_NUMERO'
      Origin = 'BOL_AVALISTA_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_COMPL: TStringField
      FieldName = 'BOL_AVALISTA_COMPL'
      Origin = 'BOL_AVALISTA_COMPL'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_BAIRRO: TStringField
      FieldName = 'BOL_AVALISTA_BAIRRO'
      Origin = 'BOL_AVALISTA_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_CIDADE: TStringField
      FieldName = 'BOL_AVALISTA_CIDADE'
      Origin = 'BOL_AVALISTA_CIDADE'
      Size = 50
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_UF: TStringField
      FieldName = 'BOL_AVALISTA_UF'
      Origin = 'BOL_AVALISTA_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_CEP: TStringField
      FieldName = 'BOL_AVALISTA_CEP'
      Origin = 'BOL_AVALISTA_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_AVALISTA_FONE: TStringField
      FieldName = 'BOL_AVALISTA_FONE'
      Origin = 'BOL_AVALISTA_FONE'
    end
    object fdqryLISTA_BOLETO_SEM_REMESSABOL_BORDERO_COBRANCA: TIntegerField
      FieldName = 'BOL_BORDERO_COBRANCA'
      Origin = 'BOL_BORDERO_COBRANCA'
    end
  end
  object dsLISTA_BOLETO_SEM_REMESSA: TDataSource
    DataSet = fdqryLISTA_BOLETO_SEM_REMESSA
    Left = 82
    Top = 315
  end
  object fdqryLISTA_REMESSA_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select '
      '    tb_usuario.usu_nome,'
      '    tb_boleto_remessa.bltr_empresa,'
      '    tb_boleto_remessa.bltr_id,'
      '    tb_boleto_remessa.bltr_nr_remessa,'
      '    tb_boleto_remessa.bltr_dt_emissao,'
      '    tb_boleto_remessa.bltr_dt_lancamento,'
      '    tb_boleto_remessa.bltr_usuario,'
      '    tb_boleto_remessa.bltr_arquivo,'
      '    tb_boleto_remessa.bltr_status,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_carteira,'
      '    tb_boleto_conf.bolc_cedente_convenio,'
      
        '    (tb_boleto_conf.bolc_cedente_agencia||'#39'-'#39'||tb_boleto_conf.bo' +
        'lc_cedente_agencia_dig) as bolc_cedente_agencia,'
      
        '    (tb_boleto_conf.bolc_cedente_conta||'#39'-'#39'||tb_boleto_conf.bolc' +
        '_cedente_conta_dig) as bolc_cedente_conta'
      'from tb_boleto_remessa'
      
        '   left outer join tb_usuario on (tb_boleto_remessa.bltr_usuario' +
        ' = tb_usuario.usu_id)'
      
        '   left outer join tb_boleto_conf on (tb_boleto_remessa.bltr_emp' +
        'resa = tb_boleto_conf.bolc_empresa) and (tb_boleto_remessa.bltr_' +
        'boleto_conf = tb_boleto_conf.bolc_id)'
      'where '
      '   ('
      '      (tb_boleto_remessa.bltr_empresa = :bltr_empresa)'
      '   )'
      'order by tb_boleto_remessa.bltr_id desc')
    Left = 258
    Top = 266
    ParamData = <
      item
        Name = 'BLTR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_REMESSA_BOLETOUSU_NOME: TStringField
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      Size = 80
    end
    object fdqryLISTA_REMESSA_BOLETOBLTR_EMPRESA: TIntegerField
      FieldName = 'BLTR_EMPRESA'
      Origin = 'BLTR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REMESSA_BOLETOBLTR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BLTR_ID'
      Origin = 'BLTR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REMESSA_BOLETOBLTR_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'BLTR_DT_EMISSAO'
      Origin = 'BLTR_DT_EMISSAO'
    end
    object fdqryLISTA_REMESSA_BOLETOBLTR_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'BLTR_DT_LANCAMENTO'
      Origin = 'BLTR_DT_LANCAMENTO'
    end
    object fdqryLISTA_REMESSA_BOLETOBLTR_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'BLTR_USUARIO'
      Origin = 'BLTR_USUARIO'
    end
    object fdqryLISTA_REMESSA_BOLETOBLTR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'BLTR_STATUS'
      Origin = 'BLTR_STATUS'
      Size = 1
    end
    object fdqryLISTA_REMESSA_BOLETOBLTR_ARQUIVO: TStringField
      DisplayLabel = 'Nome Arquivo'
      FieldName = 'BLTR_ARQUIVO'
      Origin = 'BLTR_ARQUIVO'
      Size = 200
    end
    object fdqryLISTA_REMESSA_BOLETOBOLC_BANCO: TIntegerField
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
    end
    object fdqryLISTA_REMESSA_BOLETOBOLC_BANCO_NOME: TStringField
      DisplayLabel = 'Nome Banco'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      Size = 80
    end
    object fdqryLISTA_REMESSA_BOLETOBOLC_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOLC_CARTEIRA'
      Origin = 'BOLC_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_REMESSA_BOLETOBOLC_CEDENTE_CONVENIO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'BOLC_CEDENTE_CONVENIO'
      Origin = 'BOLC_CEDENTE_CONVENIO'
    end
    object fdqryLISTA_REMESSA_BOLETOBOLC_CEDENTE_AGENCIA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BOLC_CEDENTE_AGENCIA'
      Origin = 'BOLC_CEDENTE_AGENCIA'
      Size = 15
    end
    object fdqryLISTA_REMESSA_BOLETOBOLC_CEDENTE_CONTA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Conta'
      FieldName = 'BOLC_CEDENTE_CONTA'
      Origin = 'BOLC_CEDENTE_CONTA'
      Size = 15
    end
    object fdqryLISTA_REMESSA_BOLETOBLTR_NR_REMESSA: TIntegerField
      DisplayLabel = 'Nr. Remessa'
      FieldName = 'BLTR_NR_REMESSA'
      Origin = 'BLTR_NR_REMESSA'
    end
  end
  object dsLISTA_REMESSA_BOLETO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_REMESSA_BOLETO
    Left = 258
    Top = 315
  end
  object fdqryLISTA_BOLETO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select '
      '    tb_boleto_conf.bolc_empresa,'
      '    tb_boleto_conf.bolc_id,'
      '    tb_boleto_conf.bolc_padrao,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_cedente_nome,'
      '    tb_boleto_conf.bolc_cedente_cnpj_cpf,'
      '    tb_boleto_conf.bolc_cedente_cod,'
      '    tb_boleto_conf.bolc_cedente_agencia,'
      '    tb_boleto_conf.bolc_cedente_agencia_dig,'
      '    tb_boleto_conf.bolc_cedente_conta,'
      '    tb_boleto_conf.bolc_cedente_conta_dig,'
      '    tb_boleto_conf.bolc_cedente_convenio,'
      '    tb_boleto_conf.bolc_cedente_endereco,'
      '    tb_boleto_conf.bolc_cedente_numero,'
      '    tb_boleto_conf.bolc_cedente_compl,'
      '    tb_boleto_conf.bolc_cedente_bairro,'
      '    tb_boleto_conf.bolc_cedente_cidade,'
      '    tb_boleto_conf.bolc_cedente_uf,'
      '    tb_boleto_conf.bolc_cedente_cep,'
      '    tb_boleto_conf.bolc_carteira,'
      '    tb_boleto_conf.bolc_tipo_carteira,'
      '    tb_boleto_conf.bolc_variacao,'
      '    tb_boleto_conf.bolc_caminho_remessa,'
      '    tb_boleto_conf.bolc_caminho_retorno,'
      '    tb_boleto_conf.bolc_caminho_logo,'
      '    tb_boleto_conf.bolc_tipo,'
      '    tb_boleto_conf.bolc_visualizar,'
      '    tb_boleto_conf.bolc_especie_doc,'
      '    tb_boleto_conf.bolc_mensagem,'
      '    tb_boleto_conf.bolc_msg_email,'
      '    tb_boleto_conf.bolc_local_pag,'
      '    tb_boleto_conf.bolc_protesto_tipo,'
      '    tb_boleto_conf.bolc_protesto_dias,'
      '    tb_boleto_conf.bolc_juros_tipo,'
      '    tb_boleto_conf.bolc_juros_valor,'
      '    tb_boleto_conf.bolc_juros_dias,'
      '    tb_boleto_conf.bolc_abat_valor,'
      '    tb_boleto_conf.bolc_abat_dias,'
      '    tb_boleto_conf.bolc_desc_valor,'
      '    tb_boleto_conf.bolc_desc_dias,'
      '    tb_boleto_conf.bolc_multa_tipo, '
      '    tb_boleto_conf.bolc_multa_valor,'
      '    tb_boleto_conf.bolc_layout_conv,'
      
        '    (tb_boleto_conf.bolc_cedente_agencia||'#39'-'#39'||tb_boleto_conf.bo' +
        'lc_cedente_agencia_dig) as agencia,'
      
        '    (tb_boleto_conf.bolc_cedente_conta||'#39'-'#39'||tb_boleto_conf.bolc' +
        '_cedente_conta_dig) as conta,'
      '    tb_boleto_conf.bolc_host,'
      '    tb_boleto_conf.bolc_porta,'
      '    tb_boleto_conf.bolc_email,'
      '    tb_boleto_conf.bolc_senha,'
      '    tb_boleto_conf.bolc_email_ssl,'
      '    tb_boleto_conf.bolc_email_tsl'
      'from tb_boleto_conf'
      'where '
      '   ('
      '      (tb_boleto_conf.bolc_empresa = :bolc_empresa)'
      '   )'
      'order by tb_boleto_conf.bolc_padrao desc, tb_boleto_conf.bolc_id')
    Left = 615
    Top = 266
    ParamData = <
      item
        Name = 'BOLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_BOLETO_CONFBOLC_EMPRESA: TIntegerField
      FieldName = 'BOLC_EMPRESA'
      Origin = 'BOLC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ID: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'BOLC_ID'
      Origin = 'BOLC_ID'
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_BANCO: TIntegerField
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      Required = True
    end
    object fdqryLISTA_BOLETO_CONFBOLC_BANCO_NOME: TStringField
      DisplayLabel = 'Nome do Banco'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_NOME: TStringField
      DisplayLabel = 'Nome Cedente'
      FieldName = 'BOLC_CEDENTE_NOME'
      Origin = 'BOLC_CEDENTE_NOME'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'BOLC_CEDENTE_CNPJ_CPF'
      Origin = 'BOLC_CEDENTE_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_COD: TStringField
      DisplayLabel = 'C'#243'd. Cedente'
      FieldName = 'BOLC_CEDENTE_COD'
      Origin = 'BOLC_CEDENTE_COD'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONVENIO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'BOLC_CEDENTE_CONVENIO'
      Origin = 'BOLC_CEDENTE_CONVENIO'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_ENDERECO: TStringField
      FieldName = 'BOLC_CEDENTE_ENDERECO'
      Origin = 'BOLC_CEDENTE_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_NUMERO: TStringField
      FieldName = 'BOLC_CEDENTE_NUMERO'
      Origin = 'BOLC_CEDENTE_NUMERO'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_COMPL: TStringField
      FieldName = 'BOLC_CEDENTE_COMPL'
      Origin = 'BOLC_CEDENTE_COMPL'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_BAIRRO: TStringField
      FieldName = 'BOLC_CEDENTE_BAIRRO'
      Origin = 'BOLC_CEDENTE_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CIDADE: TStringField
      FieldName = 'BOLC_CEDENTE_CIDADE'
      Origin = 'BOLC_CEDENTE_CIDADE'
      Size = 80
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_UF: TStringField
      FieldName = 'BOLC_CEDENTE_UF'
      Origin = 'BOLC_CEDENTE_UF'
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CEP: TStringField
      FieldName = 'BOLC_CEDENTE_CEP'
      Origin = 'BOLC_CEDENTE_CEP'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CARTEIRA: TStringField
      Alignment = taCenter
      DisplayLabel = 'Carteira'
      FieldName = 'BOLC_CARTEIRA'
      Origin = 'BOLC_CARTEIRA'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_REMESSA: TStringField
      FieldName = 'BOLC_CAMINHO_REMESSA'
      Origin = 'BOLC_CAMINHO_REMESSA'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_RETORNO: TStringField
      FieldName = 'BOLC_CAMINHO_RETORNO'
      Origin = 'BOLC_CAMINHO_RETORNO'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BOLC_CEDENTE_AGENCIA'
      Origin = 'BOLC_CEDENTE_AGENCIA'
      Required = True
      Size = 15
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_AGENCIA_DIG: TStringField
      DisplayLabel = 'Dig'
      DisplayWidth = 2
      FieldName = 'BOLC_CEDENTE_AGENCIA_DIG'
      Origin = 'BOLC_CEDENTE_AGENCIA_DIG'
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'BOLC_CEDENTE_CONTA'
      Origin = 'BOLC_CEDENTE_CONTA'
      Required = True
      Size = 15
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CEDENTE_CONTA_DIG: TStringField
      DisplayLabel = 'Dig'
      FieldName = 'BOLC_CEDENTE_CONTA_DIG'
      Origin = 'BOLC_CEDENTE_CONTA_DIG'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_CAMINHO_LOGO: TStringField
      FieldName = 'BOLC_CAMINHO_LOGO'
      Origin = 'BOLC_CAMINHO_LOGO'
      Size = 200
    end
    object fdqryLISTA_BOLETO_CONFBOLC_VISUALIZAR: TStringField
      FieldName = 'BOLC_VISUALIZAR'
      Origin = 'BOLC_VISUALIZAR'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ESPECIE_DOC: TStringField
      FieldName = 'BOLC_ESPECIE_DOC'
      Origin = 'BOLC_ESPECIE_DOC'
      Size = 4
    end
    object fdqryLISTA_BOLETO_CONFBOLC_TIPO: TStringField
      FieldName = 'BOLC_TIPO'
      Origin = 'BOLC_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_VARIACAO: TStringField
      DisplayLabel = 'Varia'#231#227'o'
      FieldName = 'BOLC_VARIACAO'
      Origin = 'BOLC_VARIACAO'
      Size = 10
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'BOLC_MENSAGEM'
      Origin = 'BOLC_MENSAGEM'
      Size = 2000
    end
    object fdqryLISTA_BOLETO_CONFBOLC_LOCAL_PAG: TStringField
      DisplayLabel = 'Local Pagmento'
      FieldName = 'BOLC_LOCAL_PAG'
      Origin = 'BOLC_LOCAL_PAG'
      Size = 2000
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PROTESTO_TIPO: TStringField
      DisplayLabel = 'Protesto Tipo'
      FieldName = 'BOLC_PROTESTO_TIPO'
      Origin = 'BOLC_PROTESTO_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PROTESTO_DIAS: TIntegerField
      DisplayLabel = 'Protesto Dias'
      FieldName = 'BOLC_PROTESTO_DIAS'
      Origin = 'BOLC_PROTESTO_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_TIPO: TStringField
      DisplayLabel = 'Juros Tipo'
      FieldName = 'BOLC_JUROS_TIPO'
      Origin = 'BOLC_JUROS_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_VALOR: TBCDField
      DisplayLabel = 'Juros Valor'
      FieldName = 'BOLC_JUROS_VALOR'
      Origin = 'BOLC_JUROS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_JUROS_DIAS: TIntegerField
      DisplayLabel = 'Juros Dias'
      FieldName = 'BOLC_JUROS_DIAS'
      Origin = 'BOLC_JUROS_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ABAT_VALOR: TBCDField
      DisplayLabel = 'Abatimento Valor'
      FieldName = 'BOLC_ABAT_VALOR'
      Origin = 'BOLC_ABAT_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_ABAT_DIAS: TIntegerField
      DisplayLabel = 'Abatimento Dias'
      FieldName = 'BOLC_ABAT_DIAS'
      Origin = 'BOLC_ABAT_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_DESC_VALOR: TBCDField
      DisplayLabel = 'Desconto Valor'
      FieldName = 'BOLC_DESC_VALOR'
      Origin = 'BOLC_DESC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_DESC_DIAS: TIntegerField
      DisplayLabel = 'Desconto Dias'
      FieldName = 'BOLC_DESC_DIAS'
      Origin = 'BOLC_DESC_DIAS'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MULTA_VALOR: TBCDField
      DisplayLabel = 'Multa Valor'
      FieldName = 'BOLC_MULTA_VALOR'
      Origin = 'BOLC_MULTA_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MULTA_TIPO: TStringField
      FieldName = 'BOLC_MULTA_TIPO'
      Origin = 'BOLC_MULTA_TIPO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_TIPO_CARTEIRA: TStringField
      DisplayLabel = 'Tipo Carteira'
      FieldName = 'BOLC_TIPO_CARTEIRA'
      Origin = 'BOLC_TIPO_CARTEIRA'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_LAYOUT_CONV: TStringField
      DisplayLabel = 'Layout '
      FieldName = 'BOLC_LAYOUT_CONV'
      Origin = 'BOLC_LAYOUT_CONV'
      Size = 3
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PADRAO: TStringField
      DisplayLabel = 'Padr'#227'o'
      FieldName = 'BOLC_PADRAO'
      Origin = 'BOLC_PADRAO'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFAGENCIA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'AGENCIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETO_CONFCONTA: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'CONTA'
      ProviderFlags = []
      ReadOnly = True
      Size = 17
    end
    object fdqryLISTA_BOLETO_CONFBOLC_HOST: TStringField
      FieldName = 'BOLC_HOST'
      Origin = 'BOLC_HOST'
      Size = 255
    end
    object fdqryLISTA_BOLETO_CONFBOLC_PORTA: TIntegerField
      FieldName = 'BOLC_PORTA'
      Origin = 'BOLC_PORTA'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_EMAIL: TStringField
      FieldName = 'BOLC_EMAIL'
      Origin = 'BOLC_EMAIL'
      Size = 255
    end
    object fdqryLISTA_BOLETO_CONFBOLC_SENHA: TStringField
      FieldName = 'BOLC_SENHA'
      Origin = 'BOLC_SENHA'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_MSG_EMAIL: TBlobField
      DisplayLabel = 'Msg E-mail'
      FieldName = 'BOLC_MSG_EMAIL'
      Origin = 'BOLC_MSG_EMAIL'
    end
    object fdqryLISTA_BOLETO_CONFBOLC_EMAIL_SSL: TStringField
      FieldName = 'BOLC_EMAIL_SSL'
      Origin = 'BOLC_EMAIL_SSL'
      Size = 1
    end
    object fdqryLISTA_BOLETO_CONFBOLC_EMAIL_TSL: TStringField
      FieldName = 'BOLC_EMAIL_TSL'
      Origin = 'BOLC_EMAIL_TSL'
      Size = 1
    end
  end
  object dsLISTA_BOLETO_CONF: TDataSource
    DataSet = fdqryLISTA_BOLETO_CONF
    Left = 615
    Top = 315
  end
  object AcBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 760
    Top = 22
  end
  object fdqryPESQUISA_BOL_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBoleto
    SQL.Strings = (
      'select'
      '    tb_boleto_conf.bolc_id,'
      '    tb_boleto_conf.bolc_banco,'
      '    tb_boleto_conf.bolc_banco_nome,'
      '    tb_boleto_conf.bolc_cedente_agencia,'
      '    tb_boleto_conf.bolc_cedente_conta,'
      '    tb_boleto_conf.bolc_cedente_convenio'
      'from tb_boleto_conf'
      'where '
      '   ('
      '      (tb_boleto_conf.bolc_empresa = :bolc_empresa)'
      '   )')
    Left = 760
    Top = 119
    ParamData = <
      item
        Name = 'BOLC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_BOL_CONFBOLC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BOLC_ID'
      Origin = 'BOLC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_BOL_CONFBOLC_BANCO: TIntegerField
      DisplayLabel = 'Banco'
      FieldName = 'BOLC_BANCO'
      Origin = 'BOLC_BANCO'
      Required = True
    end
    object fdqryPESQUISA_BOL_CONFBOLC_BANCO_NOME: TStringField
      DisplayLabel = 'Nome Banco'
      FieldName = 'BOLC_BANCO_NOME'
      Origin = 'BOLC_BANCO_NOME'
      Size = 80
    end
    object fdqryPESQUISA_BOL_CONFBOLC_CEDENTE_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'BOLC_CEDENTE_AGENCIA'
      Origin = 'BOLC_CEDENTE_AGENCIA'
      Required = True
      Size = 15
    end
    object fdqryPESQUISA_BOL_CONFBOLC_CEDENTE_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'BOLC_CEDENTE_CONTA'
      Origin = 'BOLC_CEDENTE_CONTA'
      Required = True
      Size = 15
    end
    object fdqryPESQUISA_BOL_CONFBOLC_CEDENTE_CONVENIO: TStringField
      DisplayLabel = 'Conv'#234'nio'
      FieldName = 'BOLC_CEDENTE_CONVENIO'
      Origin = 'BOLC_CEDENTE_CONVENIO'
    end
  end
  object dsPESQUISA_BOL_CONF: TDataSource
    DataSet = fdqryPESQUISA_BOL_CONF
    Left = 760
    Top = 167
  end
  object fdqryTB_BOLETO: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select'
      '    tb_boleto.*'
      'from tb_boleto'
      'where '
      '   ('
      '      (tb_boleto.bol_empresa = :bol_empresa)'
      '   and '
      '      (tb_boleto.bol_recebimento = :bol_recebimento)'
      '   )')
    Left = 792
    Top = 246
    ParamData = <
      item
        Name = 'BOL_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
      end
      item
        Name = 'BOL_RECEBIMENTO'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_BOLETOBOL_EMPRESA: TIntegerField
      FieldName = 'BOL_EMPRESA'
      Origin = 'BOL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BOLETOBOL_ID: TIntegerField
      FieldName = 'BOL_ID'
      Origin = 'BOL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BOLETOBOL_REMESSA: TIntegerField
      FieldName = 'BOL_REMESSA'
      Origin = 'BOL_REMESSA'
    end
    object fdqryTB_BOLETOBOL_SELECIONADO: TStringField
      FieldName = 'BOL_SELECIONADO'
      Origin = 'BOL_SELECIONADO'
      Size = 1
    end
    object fdqryTB_BOLETOBOL_DOCUMENTO: TStringField
      FieldName = 'BOL_DOCUMENTO'
      Origin = 'BOL_DOCUMENTO'
    end
    object fdqryTB_BOLETOBOL_DT_DOCUMENTO: TDateField
      FieldName = 'BOL_DT_DOCUMENTO'
      Origin = 'BOL_DT_DOCUMENTO'
    end
    object fdqryTB_BOLETOBOL_DT_VENCIMENTO: TDateField
      FieldName = 'BOL_DT_VENCIMENTO'
      Origin = 'BOL_DT_VENCIMENTO'
    end
    object fdqryTB_BOLETOBOL_ESPECIE_DOC: TStringField
      FieldName = 'BOL_ESPECIE_DOC'
      Origin = 'BOL_ESPECIE_DOC'
      Size = 4
    end
    object fdqryTB_BOLETOBOL_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BOL_DT_LANCAMENTO'
      Origin = 'BOL_DT_LANCAMENTO'
    end
    object fdqryTB_BOLETOBOL_NOSSO_NUMERO: TStringField
      FieldName = 'BOL_NOSSO_NUMERO'
      Origin = 'BOL_NOSSO_NUMERO'
      Size = 100
    end
    object fdqryTB_BOLETOBOL_VALOR_DOCUMENTO: TBCDField
      FieldName = 'BOL_VALOR_DOCUMENTO'
      Origin = 'BOL_VALOR_DOCUMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETOBOL_SACADO_NOME: TStringField
      FieldName = 'BOL_SACADO_NOME'
      Origin = 'BOL_SACADO_NOME'
      Size = 100
    end
    object fdqryTB_BOLETOBOL_SACADO_CNPJ_CPF: TStringField
      FieldName = 'BOL_SACADO_CNPJ_CPF'
      Origin = 'BOL_SACADO_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_BOLETOBOL_SACADO_ENDERECO: TStringField
      FieldName = 'BOL_SACADO_ENDERECO'
      Origin = 'BOL_SACADO_ENDERECO'
      Size = 100
    end
    object fdqryTB_BOLETOBOL_SACADO_NUMERO: TStringField
      FieldName = 'BOL_SACADO_NUMERO'
      Origin = 'BOL_SACADO_NUMERO'
      Size = 10
    end
    object fdqryTB_BOLETOBOL_SACADO_COMPL: TStringField
      FieldName = 'BOL_SACADO_COMPL'
      Origin = 'BOL_SACADO_COMPL'
    end
    object fdqryTB_BOLETOBOL_SACADO_BAIRRO: TStringField
      FieldName = 'BOL_SACADO_BAIRRO'
      Origin = 'BOL_SACADO_BAIRRO'
      Size = 50
    end
    object fdqryTB_BOLETOBOL_SACADO_CIDADE: TStringField
      FieldName = 'BOL_SACADO_CIDADE'
      Origin = 'BOL_SACADO_CIDADE'
      Size = 80
    end
    object fdqryTB_BOLETOBOL_SACADO_UF: TStringField
      FieldName = 'BOL_SACADO_UF'
      Origin = 'BOL_SACADO_UF'
      Size = 2
    end
    object fdqryTB_BOLETOBOL_SACADO_CEP: TStringField
      FieldName = 'BOL_SACADO_CEP'
      Origin = 'BOL_SACADO_CEP'
      Size = 10
    end
    object fdqryTB_BOLETOBOL_LOCAL_PAG: TStringField
      FieldName = 'BOL_LOCAL_PAG'
      Origin = 'BOL_LOCAL_PAG'
      Size = 100
    end
    object fdqryTB_BOLETOBOL_VALOR_ABATIMENTO: TBCDField
      FieldName = 'BOL_VALOR_ABATIMENTO'
      Origin = 'BOL_VALOR_ABATIMENTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETOBOL_VALOR_MORA_JUROS: TBCDField
      FieldName = 'BOL_VALOR_MORA_JUROS'
      Origin = 'BOL_VALOR_MORA_JUROS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETOBOL_VALOR_DESCONTO: TBCDField
      FieldName = 'BOL_VALOR_DESCONTO'
      Origin = 'BOL_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETOBOL_PERCENTUAL_MULTA: TBCDField
      FieldName = 'BOL_PERCENTUAL_MULTA'
      Origin = 'BOL_PERCENTUAL_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BOLETOBOL_DT_MORA_JUROS: TDateField
      FieldName = 'BOL_DT_MORA_JUROS'
      Origin = 'BOL_DT_MORA_JUROS'
    end
    object fdqryTB_BOLETOBOL_DT_DESCONTO: TDateField
      FieldName = 'BOL_DT_DESCONTO'
      Origin = 'BOL_DT_DESCONTO'
    end
    object fdqryTB_BOLETOBOL_DT_ABATIMENTO: TDateField
      FieldName = 'BOL_DT_ABATIMENTO'
      Origin = 'BOL_DT_ABATIMENTO'
    end
    object fdqryTB_BOLETOBOL_DT_PROTESTO: TDateField
      FieldName = 'BOL_DT_PROTESTO'
      Origin = 'BOL_DT_PROTESTO'
    end
    object fdqryTB_BOLETOBOL_MENSAGEM: TStringField
      FieldName = 'BOL_MENSAGEM'
      Origin = 'BOL_MENSAGEM'
      Size = 2000
    end
    object fdqryTB_BOLETOBOL_RECEBIMENTO: TIntegerField
      FieldName = 'BOL_RECEBIMENTO'
      Origin = 'BOL_RECEBIMENTO'
    end
    object fdqryTB_BOLETOBOL_ORIGEM: TStringField
      FieldName = 'BOL_ORIGEM'
      Origin = 'BOL_ORIGEM'
      Size = 30
    end
    object fdqryTB_BOLETOBOL_ID_ORIGEM: TIntegerField
      FieldName = 'BOL_ID_ORIGEM'
      Origin = 'BOL_ID_ORIGEM'
    end
    object fdqryTB_BOLETOBOL_STATUS: TStringField
      FieldName = 'BOL_STATUS'
      Origin = 'BOL_STATUS'
      Size = 1
    end
    object fdqryTB_BOLETOBOL_PARCELA: TIntegerField
      FieldName = 'BOL_PARCELA'
      Origin = 'BOL_PARCELA'
    end
    object fdqryTB_BOLETOBOL_DT_BAIXA: TDateField
      FieldName = 'BOL_DT_BAIXA'
      Origin = 'BOL_DT_BAIXA'
    end
    object fdqryTB_BOLETOBOL_CARTEIRA: TStringField
      FieldName = 'BOL_CARTEIRA'
      Origin = 'BOL_CARTEIRA'
      Size = 10
    end
    object fdqryTB_BOLETOBOL_REMESSA_CANC: TIntegerField
      FieldName = 'BOL_REMESSA_CANC'
      Origin = 'BOL_REMESSA_CANC'
    end
    object fdqryTB_BOLETOBOL_CODIGO_MORA: TStringField
      FieldName = 'BOL_CODIGO_MORA'
      Origin = 'BOL_CODIGO_MORA'
      Size = 1
    end
    object fdqryTB_BOLETOBOL_TIPO_PROTESTO: TStringField
      FieldName = 'BOL_TIPO_PROTESTO'
      Origin = 'BOL_TIPO_PROTESTO'
      Size = 1
    end
    object fdqryTB_BOLETOBOL_BOLETO_CONF: TIntegerField
      FieldName = 'BOL_BOLETO_CONF'
      Origin = 'BOL_BOLETO_CONF'
    end
    object fdqryTB_BOLETOBOL_DT_ANTECIPACAO: TDateField
      FieldName = 'BOL_DT_ANTECIPACAO'
      Origin = 'BOL_DT_ANTECIPACAO'
    end
    object fdqryTB_BOLETOBOL_DT_RET_DESC: TDateField
      FieldName = 'BOL_DT_RET_DESC'
      Origin = 'BOL_DT_RET_DESC'
    end
    object fdqryTB_BOLETOBOL_DT_MULTA: TDateField
      FieldName = 'BOL_DT_MULTA'
      Origin = 'BOL_DT_MULTA'
    end
    object fdqryTB_BOLETOBOL_AVALISTA_NOME: TStringField
      FieldName = 'BOL_AVALISTA_NOME'
      Origin = 'BOL_AVALISTA_NOME'
      Size = 100
    end
    object fdqryTB_BOLETOBOL_AVALISTA_CNPJ_CPF: TStringField
      FieldName = 'BOL_AVALISTA_CNPJ_CPF'
      Origin = 'BOL_AVALISTA_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_BOLETOBOL_AVALISTA_ENDERECO: TStringField
      FieldName = 'BOL_AVALISTA_ENDERECO'
      Origin = 'BOL_AVALISTA_ENDERECO'
      Size = 100
    end
    object fdqryTB_BOLETOBOL_AVALISTA_NUMERO: TStringField
      FieldName = 'BOL_AVALISTA_NUMERO'
      Origin = 'BOL_AVALISTA_NUMERO'
      Size = 10
    end
    object fdqryTB_BOLETOBOL_AVALISTA_COMPL: TStringField
      FieldName = 'BOL_AVALISTA_COMPL'
      Origin = 'BOL_AVALISTA_COMPL'
    end
    object fdqryTB_BOLETOBOL_AVALISTA_BAIRRO: TStringField
      FieldName = 'BOL_AVALISTA_BAIRRO'
      Origin = 'BOL_AVALISTA_BAIRRO'
      Size = 50
    end
    object fdqryTB_BOLETOBOL_AVALISTA_CIDADE: TStringField
      FieldName = 'BOL_AVALISTA_CIDADE'
      Origin = 'BOL_AVALISTA_CIDADE'
      Size = 50
    end
    object fdqryTB_BOLETOBOL_AVALISTA_UF: TStringField
      FieldName = 'BOL_AVALISTA_UF'
      Origin = 'BOL_AVALISTA_UF'
      Size = 2
    end
    object fdqryTB_BOLETOBOL_AVALISTA_CEP: TStringField
      FieldName = 'BOL_AVALISTA_CEP'
      Origin = 'BOL_AVALISTA_CEP'
      Size = 10
    end
    object fdqryTB_BOLETOBOL_AVALISTA_FONE: TStringField
      FieldName = 'BOL_AVALISTA_FONE'
      Origin = 'BOL_AVALISTA_FONE'
    end
    object fdqryTB_BOLETOBOL_BORDERO_COBRANCA: TIntegerField
      FieldName = 'BOL_BORDERO_COBRANCA'
      Origin = 'BOL_BORDERO_COBRANCA'
    end
  end
  object dsTB_BOLETO: TDataSource
    DataSet = fdqryTB_BOLETO
    Left = 792
    Top = 299
  end
end
