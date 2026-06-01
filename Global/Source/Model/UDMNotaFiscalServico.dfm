object DMNotaFiscalServico: TDMNotaFiscalServico
  Height = 601
  Width = 1060
  object fdtrnsNotaFiscalServico: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 64
    Top = 32
  end
  object fdqryTB_NOTA_FISCAL_SERVICO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalServico
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select *'
      'from tb_nota_servico'
      'where '
      '   ('
      '      (tb_nota_servico.ns_empresa = :ns_empresa)'
      '   and '
      '      (tb_nota_servico.ns_id = :ns_id)'
      '   )')
    Left = 144
    Top = 104
    ParamData = <
      item
        Name = 'NS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NS_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCAL_SERVICONS_EMPRESA: TIntegerField
      FieldName = 'NS_EMPRESA'
      Origin = 'NS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NS_ID'
      Origin = 'NS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NS_SERIE'
      Origin = 'NS_SERIE'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'NS_TIPO'
      Origin = 'NS_TIPO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DT_EMISSAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NS_DT_EMISSAO'
      Origin = 'NS_DT_EMISSAO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'NS_DT_LANCAMENTO'
      Origin = 'NS_DT_LANCAMENTO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NS_USUARIO'
      Origin = 'NS_USUARIO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NS_NATUREZA_OPERACAO'
      Origin = 'NS_NATUREZA_OPERACAO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NAT_OP_NFSE: TStringField
      FieldName = 'NS_NAT_OP_NFSE'
      Origin = 'NS_NAT_OP_NFSE'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS: TIntegerField
      DisplayLabel = 'Tributa'#231#227'o ISS'
      FieldName = 'NS_EXIGIBILIDADE_ISS'
      Origin = 'NS_EXIGIBILIDADE_ISS'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NR_PROCESSO: TStringField
      DisplayLabel = 'Nr. Processo'
      FieldName = 'NS_NR_PROCESSO'
      Origin = 'NS_NR_PROCESSO'
      Size = 30
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_RESP_RETENCAO: TIntegerField
      DisplayLabel = 'Respons'#225'vel Reten'#231#227'o'
      FieldName = 'NS_RESP_RETENCAO'
      Origin = 'NS_RESP_RETENCAO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_AMBIENTE_PRODUCAO: TIntegerField
      DisplayLabel = 'Ambiente Produ'#231#227'o'
      FieldName = 'NS_AMBIENTE_PRODUCAO'
      Origin = 'NS_AMBIENTE_PRODUCAO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO: TIntegerField
      DisplayLabel = 'Cidade Servi'#231'o'
      FieldName = 'NS_CIDADE_SERVICO'
      Origin = 'NS_CIDADE_SERVICO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_SERV_NOME: TStringField
      DisplayLabel = 'Nome Cidade Servi'#231'o'
      FieldName = 'NS_CIDADE_SERV_NOME'
      Origin = 'NS_CIDADE_SERV_NOME'
      Size = 80
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV: TIntegerField
      DisplayLabel = 'C'#243'd. Munic'#237'pio Servi'#231'o'
      FieldName = 'NS_COD_MUNICIPIO_SERV'
      Origin = 'NS_COD_MUNICIPIO_SERV'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA: TIntegerField
      DisplayLabel = 'Cidade Incid'#234'ncia'
      FieldName = 'NS_CIDADE_INCIDENCIA'
      Origin = 'NS_CIDADE_INCIDENCIA'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_CIDADE_INCID_NOME: TStringField
      DisplayLabel = 'Nome Cidade Incid'#234'ncia'
      FieldName = 'NS_CIDADE_INCID_NOME'
      Origin = 'NS_CIDADE_INCID_NOME'
      Size = 80
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID: TIntegerField
      DisplayLabel = 'C'#243'd. Munic'#237'pio Incid'#234'ncia'
      FieldName = 'NS_COD_MUNICIPIO_INCID'
      Origin = 'NS_COD_MUNICIPIO_INCID'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS: TBCDField
      DisplayLabel = 'Valor Servi'#231'os'
      FieldName = 'NS_VALOR_SERVICOS'
      Origin = 'NS_VALOR_SERVICOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES: TBCDField
      DisplayLabel = 'Valor Dedu'#231#245'es'
      FieldName = 'NS_VALOR_DEDUCOES'
      Origin = 'NS_VALOR_DEDUCOES'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_PIS: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'NS_VALOR_PIS'
      Origin = 'NS_VALOR_PIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_COFINS: TBCDField
      DisplayLabel = 'Valor Cofins'
      FieldName = 'NS_VALOR_COFINS'
      Origin = 'NS_VALOR_COFINS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_INSS: TBCDField
      DisplayLabel = 'Valor INSS'
      FieldName = 'NS_VALOR_INSS'
      Origin = 'NS_VALOR_INSS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_IR: TBCDField
      DisplayLabel = 'Valor IR'
      FieldName = 'NS_VALOR_IR'
      Origin = 'NS_VALOR_IR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_CSLL: TBCDField
      DisplayLabel = 'Valor CSLL'
      FieldName = 'NS_VALOR_CSLL'
      Origin = 'NS_VALOR_CSLL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_OUT_RETENCOES: TBCDField
      DisplayLabel = 'Valor Out. Reten'#231#245'es'
      FieldName = 'NS_VALOR_OUT_RETENCOES'
      Origin = 'NS_VALOR_OUT_RETENCOES'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO: TIntegerField
      DisplayLabel = 'Regime Tributa'#231#227'o'
      FieldName = 'NS_REGIME_TRIBUTACAO'
      Origin = 'NS_REGIME_TRIBUTACAO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS: TBCDField
      DisplayLabel = 'Valor ISS'
      FieldName = 'NS_VALOR_ISS'
      Origin = 'NS_VALOR_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC: TBCDField
      DisplayLabel = 'Valor Desconto Condicional'
      FieldName = 'NS_VALOR_DESC_CONDIC'
      Origin = 'NS_VALOR_DESC_CONDIC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND: TBCDField
      DisplayLabel = 'Valor Desconto Incondicional'
      FieldName = 'NS_VALOR_DESC_INCOND'
      Origin = 'NS_VALOR_DESC_INCOND'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'NS_SUB_TOTAL'
      Origin = 'NS_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NS_VALOR_TOTAL'
      Origin = 'NS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL: TStringField
      DisplayLabel = 'C'#243'digo Tributa'#231#227'o Municipal'
      FieldName = 'NS_SERVICO_COD_MUNICIPAL'
      Origin = 'NS_SERVICO_COD_MUNICIPAL'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL: TStringField
      DisplayLabel = 'LC116'
      FieldName = 'NS_SERVICO_COD_NACIONAL'
      Origin = 'NS_SERVICO_COD_NACIONAL'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_CNAE: TStringField
      DisplayLabel = 'CNAE'
      FieldName = 'NS_SERVICO_CNAE'
      Origin = 'NS_SERVICO_CNAE'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Servi'#231'o'
      FieldName = 'NS_SERVICO_DESCRICAO'
      Origin = 'NS_SERVICO_DESCRICAO'
      Size = 2000
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_PESSOA: TIntegerField
      DisplayLabel = 'Tomador Servi'#231'o'
      FieldName = 'NS_PESSOA'
      Origin = 'NS_PESSOA'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF Tomador Servi'#231'o'
      FieldName = 'NS_DEST_CNPJ_CPF'
      Origin = 'NS_DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_IE: TStringField
      DisplayLabel = 'I.E Tomador Servi'#231'o'
      FieldName = 'NS_DEST_IE'
      Origin = 'NS_DEST_IE'
      Size = 18
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NOME: TStringField
      DisplayLabel = 'Nome Tomador Servi'#231'o'
      FieldName = 'NS_DEST_NOME'
      Origin = 'NS_DEST_NOME'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NS_DEST_NUMERO'
      Origin = 'NS_DEST_NUMERO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'NS_DEST_COMPLEMENTO'
      Origin = 'NS_DEST_COMPLEMENTO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'NS_DEST_CIDADE'
      Origin = 'NS_DEST_CIDADE'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME: TStringField
      DisplayLabel = 'Nome Cidade'
      FieldName = 'NS_DEST_CIDADE_NOME'
      Origin = 'NS_DEST_CIDADE_NOME'
      Size = 80
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'NS_DEST_BAIRRO'
      Origin = 'NS_DEST_BAIRRO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO: TIntegerField
      DisplayLabel = 'C'#243'd. Municipio Tomador Servi'#231'o'
      FieldName = 'NS_DEST_COD_MUNICIPIO'
      Origin = 'NS_DEST_COD_MUNICIPIO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'NS_DEST_UF'
      Origin = 'NS_DEST_UF'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO: TStringField
      DisplayLabel = 'Logradouro'
      FieldName = 'NS_DEST_LOGRADOURO'
      Origin = 'NS_DEST_LOGRADOURO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'NS_DEST_CEP'
      Origin = 'NS_DEST_CEP'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_FONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'NS_DEST_FONE'
      Origin = 'NS_DEST_FONE'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_BC_ISS: TBCDField
      DisplayLabel = 'Base de C'#225'lculo ISS'
      FieldName = 'NS_VALOR_BC_ISS'
      Origin = 'NS_VALOR_BC_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_PIS: TBCDField
      DisplayLabel = 'Al'#237'quota PIS'
      FieldName = 'NS_ALIQ_PIS'
      Origin = 'NS_ALIQ_PIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_COFINS: TBCDField
      DisplayLabel = 'Al'#237'quota COFINS'
      FieldName = 'NS_ALIQ_COFINS'
      Origin = 'NS_ALIQ_COFINS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_INSS: TBCDField
      DisplayLabel = 'Al'#237'quota INSS'
      FieldName = 'NS_ALIQ_INSS'
      Origin = 'NS_ALIQ_INSS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_IR: TBCDField
      DisplayLabel = 'Al'#237'quota IR'
      FieldName = 'NS_ALIQ_IR'
      Origin = 'NS_ALIQ_IR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_CSLL: TBCDField
      DisplayLabel = 'Al'#237'quota CSLL'
      FieldName = 'NS_ALIQ_CSLL'
      Origin = 'NS_ALIQ_CSLL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_RPS: TStringField
      DisplayLabel = 'Status RPS'
      FieldName = 'NS_STATUS_RPS'
      Origin = 'NS_STATUS_RPS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_STATUS_NFSE: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NS_STATUS_NFSE'
      Origin = 'NS_STATUS_NFSE'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ISS_RETIDO: TStringField
      DisplayLabel = 'ISS Retido'
      FieldName = 'NS_ISS_RETIDO'
      Origin = 'NS_ISS_RETIDO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS: TIntegerField
      DisplayLabel = 'N'#250'mero RPS'
      FieldName = 'NS_NUMERO_RPS'
      Origin = 'NS_NUMERO_RPS'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO: TStringField
      DisplayLabel = 'PIS Retido'
      FieldName = 'NS_PIS_RETIDO'
      Origin = 'NS_PIS_RETIDO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_COFINS_RETIDO: TStringField
      FieldName = 'NS_COFINS_RETIDO'
      Origin = 'NS_COFINS_RETIDO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_INSS_RETIDO: TStringField
      FieldName = 'NS_INSS_RETIDO'
      Origin = 'NS_INSS_RETIDO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_IR_RETIDO: TStringField
      FieldName = 'NS_IR_RETIDO'
      Origin = 'NS_IR_RETIDO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_CSLL_RETIDO: TStringField
      FieldName = 'NS_CSLL_RETIDO'
      Origin = 'NS_CSLL_RETIDO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_CALCULAR_MANUAL: TStringField
      DisplayLabel = 'Calcular Manual'
      FieldName = 'NS_CALCULAR_MANUAL'
      Origin = 'NS_CALCULAR_MANUAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO: TBCDField
      DisplayLabel = 'Valor Reten'#231#227'o'
      FieldName = 'NS_VALOR_RETENCAO'
      Origin = 'NS_VALOR_RETENCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL: TStringField
      DisplayLabel = 'Incentivador Cultural'
      FieldName = 'NS_INCENTIVADOR_CULTURAL'
      Origin = 'NS_INCENTIVADOR_CULTURAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_MONTAR_DESCRICAO: TStringField
      DisplayLabel = 'Montar Descri'#231#227'o'
      FieldName = 'NS_MONTAR_DESCRICAO'
      Origin = 'NS_MONTAR_DESCRICAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICOFC_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NBS: TStringField
      DisplayLabel = 'NBS'
      FieldName = 'NS_NBS'
      Origin = 'NS_NBS'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ORDEM_SERVICO: TIntegerField
      DisplayLabel = 'Ordem Servi'#231'o'
      FieldName = 'NS_ORDEM_SERVICO'
      Origin = 'NS_ORDEM_SERVICO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_EMAIL_ENVIADO: TStringField
      FieldName = 'NS_EMAIL_ENVIADO'
      Origin = 'NS_EMAIL_ENVIADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_EMAIL_DEST: TStringField
      FieldName = 'NS_EMAIL_DEST'
      Origin = 'NS_EMAIL_DEST'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_BORDERO_COBRANCA: TIntegerField
      DisplayLabel = 'Border'#244' Cobran'#231'a'
      FieldName = 'NS_BORDERO_COBRANCA'
      Origin = 'NS_BORDERO_COBRANCA'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_RECEBIMENTO: TIntegerField
      DisplayLabel = 'Recebimento'
      FieldName = 'NS_RECEBIMENTO'
      Origin = 'NS_RECEBIMENTO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL: TStringField
      DisplayLabel = 'Insc. Municipal'
      FieldName = 'NS_DEST_INSC_MUNICIPAL'
      Origin = 'NS_DEST_INSC_MUNICIPAL'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR: TStringField
      DisplayLabel = 'Doc. Exterior'
      FieldName = 'NS_DEST_DOC_EXTERIOR'
      Origin = 'NS_DEST_DOC_EXTERIOR'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_FECHAMENTO_UP: TIntegerField
      FieldName = 'NS_FECHAMENTO_UP'
      Origin = 'NS_FECHAMENTO_UP'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NS_NUMERO'
      Origin = 'NS_NUMERO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_HOSPEDAGEM: TIntegerField
      DisplayLabel = 'Hospedagem'
      FieldName = 'NS_HOSPEDAGEM'
      Origin = 'NS_HOSPEDAGEM'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_DEDUCAO: TBCDField
      DisplayLabel = 'Aliq. Dedu'#231#227'o'
      FieldName = 'NS_ALIQ_DEDUCAO'
      Origin = 'NS_ALIQ_DEDUCAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_LOCAL_TRIB_NFSE: TStringField
      DisplayLabel = 'Local Tributa'#231#227'o'
      FieldName = 'NS_LOCAL_TRIB_NFSE'
      Origin = 'NS_LOCAL_TRIB_NFSE'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES: TStringField
      FieldName = 'NS_OUTRAS_INFORMACOES'
      Origin = 'NS_OUTRAS_INFORMACOES'
      Size = 2000
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS: TBCDField
      FieldName = 'NS_ALIQ_ISS'
      Origin = 'NS_ALIQ_ISS'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_NAT: TIntegerField
      DisplayLabel = 'Regra Natureza'
      FieldName = 'NS_REGRA_NAT'
      Origin = 'NS_REGRA_NAT'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_REGRA_APLICADA: TIntegerField
      DisplayLabel = 'Regra Aplicada'
      FieldName = 'NS_REGRA_APLICADA'
      Origin = 'NS_REGRA_APLICADA'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_PEDIDO_VENDA: TIntegerField
      FieldName = 'NS_PEDIDO_VENDA'
      Origin = 'NS_PEDIDO_VENDA'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CODIGO: TStringField
      FieldName = 'NS_OBRA_CODIGO'
      Origin = 'NS_OBRA_CODIGO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_ART: TStringField
      FieldName = 'NS_OBRA_ART'
      Origin = 'NS_OBRA_ART'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_INF: TStringField
      FieldName = 'NS_OBRA_END_INF'
      Origin = 'NS_OBRA_END_INF'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_TIPO_LOGRADOURO: TStringField
      FieldName = 'NS_OBRA_TIPO_LOGRADOURO'
      Origin = 'NS_OBRA_TIPO_LOGRADOURO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_ENDERECO: TStringField
      FieldName = 'NS_OBRA_END_ENDERECO'
      Origin = 'NS_OBRA_END_ENDERECO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_NUMERO: TStringField
      FieldName = 'NS_OBRA_END_NUMERO'
      Origin = 'NS_OBRA_END_NUMERO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_COMPLEMENTO: TStringField
      FieldName = 'NS_OBRA_END_COMPLEMENTO'
      Origin = 'NS_OBRA_END_COMPLEMENTO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_BAIRRO: TStringField
      FieldName = 'NS_OBRA_END_BAIRRO'
      Origin = 'NS_OBRA_END_BAIRRO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_TIPO_BAIRRO: TStringField
      FieldName = 'NS_OBRA_END_TIPO_BAIRRO'
      Origin = 'NS_OBRA_END_TIPO_BAIRRO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_UF: TStringField
      FieldName = 'NS_OBRA_END_UF'
      Origin = 'NS_OBRA_END_UF'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_MUNICIPIO: TStringField
      FieldName = 'NS_OBRA_END_MUNICIPIO'
      Origin = 'NS_OBRA_END_MUNICIPIO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_CODIGO_PAIS: TStringField
      FieldName = 'NS_OBRA_END_CODIGO_PAIS'
      Origin = 'NS_OBRA_END_CODIGO_PAIS'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_PAIS: TStringField
      FieldName = 'NS_OBRA_END_PAIS'
      Origin = 'NS_OBRA_END_PAIS'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_REFERENCIA: TStringField
      FieldName = 'NS_OBRA_END_REFERENCIA'
      Origin = 'NS_OBRA_END_REFERENCIA'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CEI: TStringField
      FieldName = 'NS_OBRA_CEI'
      Origin = 'NS_OBRA_CEI'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_PROJETO: TStringField
      FieldName = 'NS_OBRA_PROJETO'
      Origin = 'NS_OBRA_PROJETO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_MATRICULA: TStringField
      FieldName = 'NS_OBRA_MATRICULA'
      Origin = 'NS_OBRA_MATRICULA'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_TIPO: TIntegerField
      FieldName = 'NS_OBRA_TIPO'
      Origin = 'NS_OBRA_TIPO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_REFORMA_CIVIL: TStringField
      FieldName = 'NS_OBRA_REFORMA_CIVIL'
      Origin = 'NS_OBRA_REFORMA_CIVIL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_CIB: TIntegerField
      FieldName = 'NS_OBRA_CIB'
      Origin = 'NS_OBRA_CIB'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_DATA_INICIO: TDateField
      FieldName = 'NS_OBRA_DATA_INICIO'
      Origin = 'NS_OBRA_DATA_INICIO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_MUNICIPIO: TIntegerField
      FieldName = 'NS_OBRA_MUNICIPIO'
      Origin = 'NS_OBRA_MUNICIPIO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_COD_MUNICIPIO: TStringField
      FieldName = 'NS_OBRA_END_COD_MUNICIPIO'
      Origin = 'NS_OBRA_END_COD_MUNICIPIO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_NUMERO_ENCAP: TStringField
      FieldName = 'NS_OBRA_NUMERO_ENCAP'
      Origin = 'NS_OBRA_NUMERO_ENCAP'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_INSC_IMOB_FISC: TStringField
      FieldName = 'NS_OBRA_INSC_IMOB_FISC'
      Origin = 'NS_OBRA_INSC_IMOB_FISC'
      Size = 100
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_LOCAL_CONST: TStringField
      FieldName = 'NS_OBRA_LOCAL_CONST'
      Origin = 'NS_OBRA_LOCAL_CONST'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_CEP: TStringField
      FieldName = 'NS_OBRA_END_CEP'
      Origin = 'NS_OBRA_END_CEP'
      Size = 8
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_REFORMA_TRIBUTARIA: TStringField
      FieldName = 'NS_REFORMA_TRIBUTARIA'
      Origin = 'NS_REFORMA_TRIBUTARIA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OBRA_END_CODIGO_MUNICIPIO: TStringField
      FieldName = 'NS_OBRA_END_CODIGO_MUNICIPIO'
      Origin = 'NS_OBRA_END_CODIGO_MUNICIPIO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ENTE_GOV: TStringField
      DisplayLabel = 'Ente Governamental'
      FieldName = 'NS_ENTE_GOV'
      Origin = 'NS_ENTE_GOV'
      Size = 1
    end
  end
  object dsTB_NOTA_FISCAL_SERVICO: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_SERVICO
    Left = 136
    Top = 152
  end
  object fdqryLISTA_NOTA_FISCAL_SERVICO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalServico
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_natureza_operacao.nop_descricao,'
      '    tb_nota_servico_nfse.nfse_id,'
      '    tb_nota_servico.*'
      'from tb_nota_servico'
      
        '   left outer join tb_natureza_operacao on (tb_nota_servico.ns_n' +
        'atureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_servico_nfse on (tb_nota_servico.ns_e' +
        'mpresa = tb_nota_servico_nfse.nfse_empresa) and (tb_nota_servico' +
        '.ns_id = tb_nota_servico_nfse.nfse_notafiscal)'
      'where '
      '   ('
      '      (tb_nota_servico.ns_empresa = :ns_empresa)'
      '   )'
      'order by tb_nota_servico.ns_id desc')
    Left = 336
    Top = 104
    ParamData = <
      item
        Name = 'NS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_EMPRESA: TIntegerField
      FieldName = 'NS_EMPRESA'
      Origin = 'NS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NS_ID'
      Origin = 'NS_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NS_SERIE'
      Origin = 'NS_SERIE'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'NS_TIPO'
      Origin = 'NS_TIPO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DT_EMISSAO: TSQLTimeStampField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NS_DT_EMISSAO'
      Origin = 'NS_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'NS_DT_LANCAMENTO'
      Origin = 'NS_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NS_USUARIO'
      Origin = 'NS_USUARIO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NS_NATUREZA_OPERACAO'
      Origin = 'NS_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONOP_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO'
      Origin = 'NOP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NS_NUMERO'
      Origin = 'NS_NUMERO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_RPS: TStringField
      DisplayLabel = 'Status RPS'
      FieldName = 'NS_STATUS_RPS'
      Origin = 'NS_STATUS_RPS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_STATUS_NFSE: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NS_STATUS_NFSE'
      Origin = 'NS_STATUS_NFSE'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_NAT_OP_NFSE: TStringField
      FieldName = 'NS_NAT_OP_NFSE'
      Origin = 'NS_NAT_OP_NFSE'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_EXIGIBILIDADE_ISS: TIntegerField
      DisplayLabel = 'Tributa'#231#227'o ISS'
      FieldName = 'NS_EXIGIBILIDADE_ISS'
      Origin = 'NS_EXIGIBILIDADE_ISS'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_NR_PROCESSO: TStringField
      DisplayLabel = 'Nr. Processo'
      FieldName = 'NS_NR_PROCESSO'
      Origin = 'NS_NR_PROCESSO'
      Size = 30
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO: TIntegerField
      DisplayLabel = 'Regime Tributa'#231#227'o'
      FieldName = 'NS_REGIME_TRIBUTACAO'
      Origin = 'NS_REGIME_TRIBUTACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_RESP_RETENCAO: TIntegerField
      DisplayLabel = 'Respons'#225'vel Reten'#231#227'o'
      FieldName = 'NS_RESP_RETENCAO'
      Origin = 'NS_RESP_RETENCAO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_AMBIENTE_PRODUCAO: TIntegerField
      DisplayLabel = 'Ambiente Produ'#231#227'o'
      FieldName = 'NS_AMBIENTE_PRODUCAO'
      Origin = 'NS_AMBIENTE_PRODUCAO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_CIDADE_SERVICO: TIntegerField
      DisplayLabel = 'Cidade Servi'#231'o'
      FieldName = 'NS_CIDADE_SERVICO'
      Origin = 'NS_CIDADE_SERVICO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_CIDADE_SERV_NOME: TStringField
      DisplayLabel = 'Nome Cidade Servi'#231'o'
      FieldName = 'NS_CIDADE_SERV_NOME'
      Origin = 'NS_CIDADE_SERV_NOME'
      Size = 80
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_SERV: TIntegerField
      DisplayLabel = 'C'#243'd. Munic'#237'pio Servi'#231'o'
      FieldName = 'NS_COD_MUNICIPIO_SERV'
      Origin = 'NS_COD_MUNICIPIO_SERV'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_CIDADE_INCIDENCIA: TIntegerField
      DisplayLabel = 'Cidade Incid'#234'ncia'
      FieldName = 'NS_CIDADE_INCIDENCIA'
      Origin = 'NS_CIDADE_INCIDENCIA'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_CIDADE_INCID_NOME: TStringField
      DisplayLabel = 'Nome Cidade Incid'#234'ncia'
      FieldName = 'NS_CIDADE_INCID_NOME'
      Origin = 'NS_CIDADE_INCID_NOME'
      Size = 80
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_COD_MUNICIPIO_INCID: TIntegerField
      DisplayLabel = 'C'#243'd. Munic'#237'pio Incid'#234'ncia'
      FieldName = 'NS_COD_MUNICIPIO_INCID'
      Origin = 'NS_COD_MUNICIPIO_INCID'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_SERVICOS: TBCDField
      DisplayLabel = 'Valor Servi'#231'os'
      FieldName = 'NS_VALOR_SERVICOS'
      Origin = 'NS_VALOR_SERVICOS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_DEDUCOES: TBCDField
      DisplayLabel = 'Valor Dedu'#231#245'es'
      FieldName = 'NS_VALOR_DEDUCOES'
      Origin = 'NS_VALOR_DEDUCOES'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_PIS: TBCDField
      DisplayLabel = 'Valor PIS'
      FieldName = 'NS_VALOR_PIS'
      Origin = 'NS_VALOR_PIS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_COFINS: TBCDField
      DisplayLabel = 'Valor Cofins'
      FieldName = 'NS_VALOR_COFINS'
      Origin = 'NS_VALOR_COFINS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_INSS: TBCDField
      DisplayLabel = 'Valor INSS'
      FieldName = 'NS_VALOR_INSS'
      Origin = 'NS_VALOR_INSS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_IR: TBCDField
      DisplayLabel = 'Valor IR'
      FieldName = 'NS_VALOR_IR'
      Origin = 'NS_VALOR_IR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_CSLL: TBCDField
      DisplayLabel = 'Valor CSLL'
      FieldName = 'NS_VALOR_CSLL'
      Origin = 'NS_VALOR_CSLL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_OUT_RETENCOES: TBCDField
      DisplayLabel = 'Valor Out. Reten'#231#245'es'
      FieldName = 'NS_VALOR_OUT_RETENCOES'
      Origin = 'NS_VALOR_OUT_RETENCOES'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_ISS: TBCDField
      DisplayLabel = 'Valor ISS'
      FieldName = 'NS_VALOR_ISS'
      Origin = 'NS_VALOR_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_DESC_CONDIC: TBCDField
      DisplayLabel = 'Valor Desconto Condicional'
      FieldName = 'NS_VALOR_DESC_CONDIC'
      Origin = 'NS_VALOR_DESC_CONDIC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_DESC_INCOND: TBCDField
      DisplayLabel = 'Valor Desconto Incondicional'
      FieldName = 'NS_VALOR_DESC_INCOND'
      Origin = 'NS_VALOR_DESC_INCOND'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'NS_SUB_TOTAL'
      Origin = 'NS_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONFSE_ID: TStringField
      FieldName = 'NFSE_ID'
      Origin = 'NFSE_ID'
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NS_VALOR_TOTAL'
      Origin = 'NS_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_SERVICO_COD_MUNICIPAL: TStringField
      DisplayLabel = 'C'#243'digo Servi'#231'o Municipal'
      FieldName = 'NS_SERVICO_COD_MUNICIPAL'
      Origin = 'NS_SERVICO_COD_MUNICIPAL'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL: TStringField
      DisplayLabel = 'C'#243'digo Servi'#231'o Nacional'
      FieldName = 'NS_SERVICO_COD_NACIONAL'
      Origin = 'NS_SERVICO_COD_NACIONAL'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_SERVICO_CNAE: TStringField
      DisplayLabel = 'CNAE'
      FieldName = 'NS_SERVICO_CNAE'
      Origin = 'NS_SERVICO_CNAE'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_SERVICO_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o Servi'#231'o'
      FieldName = 'NS_SERVICO_DESCRICAO'
      Origin = 'NS_SERVICO_DESCRICAO'
      Size = 2000
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_PESSOA: TIntegerField
      DisplayLabel = 'Tomador Servi'#231'o'
      FieldName = 'NS_PESSOA'
      Origin = 'NS_PESSOA'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF Tomador Servi'#231'o'
      FieldName = 'NS_DEST_CNPJ_CPF'
      Origin = 'NS_DEST_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_IE: TStringField
      DisplayLabel = 'I.E Tomador Servi'#231'o'
      FieldName = 'NS_DEST_IE'
      Origin = 'NS_DEST_IE'
      Size = 18
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_NOME: TStringField
      DisplayLabel = 'Nome Tomador Servi'#231'o'
      FieldName = 'NS_DEST_NOME'
      Origin = 'NS_DEST_NOME'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NS_DEST_NUMERO'
      Origin = 'NS_DEST_NUMERO'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'NS_DEST_COMPLEMENTO'
      Origin = 'NS_DEST_COMPLEMENTO'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'NS_DEST_CIDADE'
      Origin = 'NS_DEST_CIDADE'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_CIDADE_NOME: TStringField
      DisplayLabel = 'Nome Cidade'
      FieldName = 'NS_DEST_CIDADE_NOME'
      Origin = 'NS_DEST_CIDADE_NOME'
      Size = 80
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_ENTE_GOV: TStringField
      DisplayLabel = 'Ente Governamental'
      FieldName = 'NS_ENTE_GOV'
      Origin = 'NS_ENTE_GOV'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'NS_DEST_BAIRRO'
      Origin = 'NS_DEST_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_COD_MUNICIPIO: TIntegerField
      DisplayLabel = 'C'#243'd. Municipio Tomador Servi'#231'o'
      FieldName = 'NS_DEST_COD_MUNICIPIO'
      Origin = 'NS_DEST_COD_MUNICIPIO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_LOGRADOURO: TStringField
      DisplayLabel = 'Logradouro'
      FieldName = 'NS_DEST_LOGRADOURO'
      Origin = 'NS_DEST_LOGRADOURO'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'NS_DEST_CEP'
      Origin = 'NS_DEST_CEP'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_FONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'NS_DEST_FONE'
      Origin = 'NS_DEST_FONE'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_DEST_UF: TStringField
      DisplayLabel = 'UF'
      FieldName = 'NS_DEST_UF'
      Origin = 'NS_DEST_UF'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_NUMERO_RPS: TIntegerField
      DisplayLabel = 'N'#250'mero RPS'
      FieldName = 'NS_NUMERO_RPS'
      Origin = 'NS_NUMERO_RPS'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL: TStringField
      FieldName = 'NS_INCENTIVADOR_CULTURAL'
      Origin = 'NS_INCENTIVADOR_CULTURAL'
      Size = 1
    end
    object intgrfldLISTA_NOTA_FISCAL_SERVICONS_ORDEM_SERVICO: TIntegerField
      DisplayLabel = 'Ordem Servi'#231'o'
      FieldName = 'NS_ORDEM_SERVICO'
      Origin = 'NS_ORDEM_SERVICO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_BORDERO_COBRANCA: TIntegerField
      DisplayLabel = 'Border'#244' Cobran'#231'a'
      FieldName = 'NS_BORDERO_COBRANCA'
      Origin = 'NS_BORDERO_COBRANCA'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_RECEBIMENTO: TIntegerField
      DisplayLabel = 'Recebimento'
      FieldName = 'NS_RECEBIMENTO'
      Origin = 'NS_RECEBIMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_HOSPEDAGEM: TIntegerField
      FieldName = 'NS_HOSPEDAGEM'
      Origin = 'NS_HOSPEDAGEM'
    end
    object fdqryLISTA_NOTA_FISCAL_SERVICONS_ALIQ_ISS: TBCDField
      DisplayLabel = 'Aliq. ISS'
      FieldName = 'NS_ALIQ_ISS'
      Origin = 'NS_ALIQ_ISS'
      Precision = 18
    end
  end
  object dsLISTA_NOTA_FISCAL_SERVICO: TDataSource
    DataSet = fdqryLISTA_NOTA_FISCAL_SERVICO
    Left = 336
    Top = 152
  end
  object fdqryTB_NOTA_SERVICO_NFSE: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalServico
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '   *'
      'from tb_nota_servico_nfse'
      'where '
      '   ('
      '      (tb_nota_servico_nfse.nfse_empresa = :nfse_empresa)'
      '   and '
      '      (tb_nota_servico_nfse.nfse_notafiscal = :nfse_notafiscal)'
      '   )')
    Left = 264
    Top = 224
    ParamData = <
      item
        Name = 'NFSE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFSE_NOTAFISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_SERVICO_NFSENFSE_EMPRESA: TIntegerField
      FieldName = 'NFSE_EMPRESA'
      Origin = 'NFSE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_NOTAFISCAL: TIntegerField
      FieldName = 'NFSE_NOTAFISCAL'
      Origin = 'NFSE_NOTAFISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NFSE_STATUS'
      Origin = 'NFSE_STATUS'
      Size = 1
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'NFSE_CHAVE_ACESSO'
      Origin = 'NFSE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_PROTOCOLO_AUT: TStringField
      DisplayLabel = 'Protocolo Autoriza'#231#227'o'
      FieldName = 'NFSE_PROTOCOLO_AUT'
      Origin = 'NFSE_PROTOCOLO_AUT'
      Size = 50
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_DATA_HORA_TRANS: TSQLTimeStampField
      DisplayLabel = 'Data e hora transmiss'#227'o'
      FieldName = 'NFSE_DATA_HORA_TRANS'
      Origin = 'NFSE_DATA_HORA_TRANS'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_COD_RETORNO: TIntegerField
      DisplayLabel = 'C'#243'digo Retorno'
      FieldName = 'NFSE_COD_RETORNO'
      Origin = 'NFSE_COD_RETORNO'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_MSG_RETORNO: TStringField
      DisplayLabel = 'Mensagem Retorno'
      FieldName = 'NFSE_MSG_RETORNO'
      Origin = 'NFSE_MSG_RETORNO'
      Size = 200
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_CAMINHO_PDF: TStringField
      DisplayLabel = 'Caminho PDF'
      FieldName = 'NFSE_CAMINHO_PDF'
      Origin = 'NFSE_CAMINHO_PDF'
      Size = 200
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_CAMINHO_XML: TStringField
      DisplayLabel = 'Caminho XML'
      FieldName = 'NFSE_CAMINHO_XML'
      Origin = 'NFSE_CAMINHO_XML'
      Size = 200
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_CAMINHO_XML_CANC: TStringField
      DisplayLabel = 'Caminho XML Canc'
      FieldName = 'NFSE_CAMINHO_XML_CANC'
      Origin = 'NFSE_CAMINHO_XML_CANC'
      Size = 200
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_CAMINHO_XML_AUT: TStringField
      DisplayLabel = 'Caminho XML Autorizado'
      FieldName = 'NFSE_CAMINHO_XML_AUT'
      Origin = 'NFSE_CAMINHO_XML_AUT'
      Size = 200
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_DATA_HORA_CANC: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Cancelamento'
      FieldName = 'NFSE_DATA_HORA_CANC'
      Origin = 'NFSE_DATA_HORA_CANC'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_PROTOCOLO_CANC: TStringField
      DisplayLabel = 'Protocolo Cancelamento'
      FieldName = 'NFSE_PROTOCOLO_CANC'
      Origin = 'NFSE_PROTOCOLO_CANC'
      Size = 50
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_MOTIVO_CANCELAMENTO: TStringField
      DisplayLabel = 'Motivo Cancelamento'
      FieldName = 'NFSE_MOTIVO_CANCELAMENTO'
      Origin = 'NFSE_MOTIVO_CANCELAMENTO'
      Size = 255
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NFSE_USUARIO'
      Origin = 'NFSE_USUARIO'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_USUARIO_CANCEL: TIntegerField
      DisplayLabel = 'Usu'#225'rio Cancelamento'
      FieldName = 'NFSE_USUARIO_CANCEL'
      Origin = 'NFSE_USUARIO_CANCEL'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'NFSE_AMBIENTE'
      Origin = 'NFSE_AMBIENTE'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_FORMA_EMISSAO: TIntegerField
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'NFSE_FORMA_EMISSAO'
      Origin = 'NFSE_FORMA_EMISSAO'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_VERSAO: TStringField
      DisplayLabel = 'Vers'#227'o'
      FieldName = 'NFSE_VERSAO'
      Origin = 'NFSE_VERSAO'
      Size = 10
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'NFSE_XML'
      Origin = 'NFSE_XML'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_LOTE: TIntegerField
      DisplayLabel = 'Lote'
      FieldName = 'NFSE_LOTE'
      Origin = 'NFSE_LOTE'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_XML_CANC: TBlobField
      DisplayLabel = 'XML Cancelamento'
      FieldName = 'NFSE_XML_CANC'
      Origin = 'NFSE_XML_CANC'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_XML_RPS: TBlobField
      FieldName = 'NFSE_XML_RPS'
      Origin = 'NFSE_XML_RPS'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_COD_VERIFICACAO: TStringField
      DisplayLabel = 'C'#243'digo Verifica'#231#227'o'
      FieldName = 'NFSE_COD_VERIFICACAO'
      Origin = 'NFSE_COD_VERIFICACAO'
      Size = 50
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_COD_CANCELAMENTO: TIntegerField
      DisplayLabel = 'C'#243'digo Cancelamento'
      FieldName = 'NFSE_COD_CANCELAMENTO'
      Origin = 'NFSE_COD_CANCELAMENTO'
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_LINK: TStringField
      DisplayLabel = 'Link NFS-e'
      FieldName = 'NFSE_LINK'
      Origin = 'NFSE_LINK'
      Size = 1000
    end
    object fdqryTB_NOTA_SERVICO_NFSENFSE_ID: TStringField
      FieldName = 'NFSE_ID'
      Origin = 'NFSE_ID'
      Size = 50
    end
  end
  object dsTB_NOTA_SERVICO_NFSE: TDataSource
    DataSet = fdqryTB_NOTA_SERVICO_NFSE
    Left = 264
    Top = 272
  end
  object fdqryLISTA_NOTA_SERVICO_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalServico
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_servico_item.*,'
      '    tb_produto.prd_codigo,'
      '    tb_produto_servico.*'
      'from tb_nota_servico_item'
      
        '   left outer join tb_produto on (tb_nota_servico_item.nsi_produ' +
        'to = tb_produto.prd_id)'
      
        '   left outer join tb_produto_servico on (tb_nota_servico_item.n' +
        'si_produto = tb_produto_servico.prds_produto and tb_produto_serv' +
        'ico.prds_empresa = tb_nota_servico_item.nsi_empresa)'
      'where '
      '   ('
      '      (tb_nota_servico_item.nsi_empresa = :nsi_empresa)'
      '   and '
      
        '      (tb_nota_servico_item.nsi_nota_servico = :nsi_nota_servico' +
        ')'
      '   )'
      'order by tb_nota_servico_item.nsi_sequencia')
    Left = 576
    Top = 104
    ParamData = <
      item
        Name = 'NSI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NSI_NOTA_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_EMPRESA: TIntegerField
      FieldName = 'NSI_EMPRESA'
      Origin = 'NSI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_NOTA_SERVICO: TIntegerField
      DisplayLabel = 'Nota Fiscal Servi'#231'o'
      FieldName = 'NSI_NOTA_SERVICO'
      Origin = 'NSI_NOTA_SERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NSI_SEQUENCIA'
      Origin = 'NSI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'NSI_PRODUTO'
      Origin = 'NSI_PRODUTO'
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NSI_QUANTIDADE'
      Origin = 'NSI_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NSI_VALOR_UNITARIO'
      Origin = 'NSI_VALOR_UNITARIO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NSI_VALOR_TOTAL'
      Origin = 'NSI_VALOR_TOTAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_NCM: TStringField
      DisplayLabel = 'NBS / LC116'
      DisplayWidth = 10
      FieldName = 'NSI_NCM'
      Origin = 'NSI_NCM'
      Size = 10
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'NSI_TIPO_PRODUTO'
      Origin = 'NSI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NSI_DESCRICAO'
      Origin = 'NSI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'NSI_SUB_TOTAL'
      Origin = 'NSI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'NSI_VALOR_DESCONTO'
      Origin = 'NSI_VALOR_DESCONTO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRD_CODIGO: TStringField
      Tag = 1
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_BC_VALOR: TBCDField
      DisplayLabel = 'Base de C'#225'lculo ISS'
      FieldName = 'NSI_BC_VALOR'
      Origin = 'NSI_BC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_ALIQ_ISS: TBCDField
      DisplayLabel = 'ISS (%)'
      FieldName = 'NSI_ALIQ_ISS'
      Origin = 'NSI_ALIQ_ISS'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_ISS: TBCDField
      DisplayLabel = 'Valor ISS'
      FieldName = 'NSI_VALOR_ISS'
      Origin = 'NSI_VALOR_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO: TBCDField
      DisplayLabel = 'Valor Dedu'#231#227'o'
      FieldName = 'NSI_VALOR_DEDUCAO'
      Origin = 'NSI_VALOR_DEDUCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMNSI_ALIQ_DEDUCAO: TBCDField
      DisplayLabel = 'Aliq. Dedu'#231#227'o'
      FieldName = 'NSI_ALIQ_DEDUCAO'
      Origin = 'NSI_ALIQ_DEDUCAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_PRODUTO'
      Origin = 'PRDS_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_EMPRESA'
      Origin = 'PRDS_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_NACIONAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_COD_NACIONAL'
      Origin = 'PRDS_COD_NACIONAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_MUNICIPAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_COD_MUNICIPAL'
      Origin = 'PRDS_COD_MUNICIPAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_NBS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_NBS'
      Origin = 'PRDS_NBS'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_CNAE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_CNAE'
      Origin = 'PRDS_CNAE'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_RESP_RETENCAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_RESP_RETENCAO'
      Origin = 'PRDS_RESP_RETENCAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_EXIGENCIA_ISS: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_EXIGENCIA_ISS'
      Origin = 'PRDS_EXIGENCIA_ISS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_NR_PROCESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_NR_PROCESSO'
      Origin = 'PRDS_NR_PROCESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_ISS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_ALIQ_ISS'
      Origin = 'PRDS_ALIQ_ISS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ISS_RETIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_ISS_RETIDO'
      Origin = 'PRDS_ISS_RETIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_PIS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_ALIQ_PIS'
      Origin = 'PRDS_ALIQ_PIS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_PIS_RETIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_PIS_RETIDO'
      Origin = 'PRDS_PIS_RETIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_COFINS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_ALIQ_COFINS'
      Origin = 'PRDS_ALIQ_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COFINS_RETIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_COFINS_RETIDO'
      Origin = 'PRDS_COFINS_RETIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_CSLL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_ALIQ_CSLL'
      Origin = 'PRDS_ALIQ_CSLL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_CSLL_RETIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_CSLL_RETIDO'
      Origin = 'PRDS_CSLL_RETIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_IR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_ALIQ_IR'
      Origin = 'PRDS_ALIQ_IR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_IR_RETIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_IR_RETIDO'
      Origin = 'PRDS_IR_RETIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_INSS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_ALIQ_INSS'
      Origin = 'PRDS_ALIQ_INSS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_INSS_RETIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_INSS_RETIDO'
      Origin = 'PRDS_INSS_RETIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_INCENTIVADOR_CULTURAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_INCENTIVADOR_CULTURAL'
      Origin = 'PRDS_INCENTIVADOR_CULTURAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_CST_PIS_COFINS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_CST_PIS_COFINS'
      Origin = 'PRDS_CST_PIS_COFINS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_COD_SIT_TRIB: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_COD_SIT_TRIB'
      Origin = 'PRDS_COD_SIT_TRIB'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_ALIQ_DEDUCAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_ALIQ_DEDUCAO'
      Origin = 'PRDS_ALIQ_DEDUCAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_TIPO_MARCADOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_TIPO_MARCADOR'
      Origin = 'PRDS_TIPO_MARCADOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_CALCULA_AUT_MARCADOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_CALCULA_AUT_MARCADOR'
      Origin = 'PRDS_CALCULA_AUT_MARCADOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_SERVICO_ITEMPRDS_OBRIGA_CODIGO_MARCADOR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDS_OBRIGA_CODIGO_MARCADOR'
      Origin = 'PRDS_OBRIGA_CODIGO_MARCADOR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object fdqryTB_NOTA_SERVICO_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalServico
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select *'
      'from tb_nota_servico_item'
      'where '
      '   ('
      '      (tb_nota_servico_item.nsi_empresa = :nsi_empresa)'
      '   and '
      
        '      (tb_nota_servico_item.nsi_nota_servico = :nsi_nota_servico' +
        ')'
      '   and '
      '      (tb_nota_servico_item.nsi_sequencia = :nsi_sequencia)'
      '   )')
    Left = 576
    Top = 216
    ParamData = <
      item
        Name = 'NSI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NSI_NOTA_SERVICO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NSI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_SERVICO_ITEMNSI_EMPRESA: TIntegerField
      FieldName = 'NSI_EMPRESA'
      Origin = 'NSI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_NOTA_SERVICO: TIntegerField
      DisplayLabel = 'Nota Fiscal Servi'#231'o'
      FieldName = 'NSI_NOTA_SERVICO'
      Origin = 'NSI_NOTA_SERVICO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NSI_SEQUENCIA'
      Origin = 'NSI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'NSI_PRODUTO'
      Origin = 'NSI_PRODUTO'
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'NSI_QUANTIDADE'
      Origin = 'NSI_QUANTIDADE'
      DisplayFormat = ',0.00####'
      EditFormat = ',0.00####'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'NSI_VALOR_UNITARIO'
      Origin = 'NSI_VALOR_UNITARIO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
      Size = 10
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NSI_VALOR_TOTAL'
      Origin = 'NSI_VALOR_TOTAL'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_NCM: TStringField
      DisplayLabel = 'NBS / LC116'
      DisplayWidth = 10
      FieldName = 'NSI_NCM'
      Origin = 'NSI_NCM'
      Size = 10
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_TIPO_PRODUTO: TStringField
      DisplayLabel = 'Tipo Produto'
      FieldName = 'NSI_TIPO_PRODUTO'
      Origin = 'NSI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NSI_DESCRICAO'
      Origin = 'NSI_DESCRICAO'
      Size = 100
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'NSI_SUB_TOTAL'
      Origin = 'NSI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_BC_VALOR: TBCDField
      DisplayLabel = 'Base de C'#225'lculo ISS'
      FieldName = 'NSI_BC_VALOR'
      Origin = 'NSI_BC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_ALIQ_ISS: TBCDField
      DisplayLabel = 'ISS (%)'
      FieldName = 'NSI_ALIQ_ISS'
      Origin = 'NSI_ALIQ_ISS'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_ISS: TBCDField
      DisplayLabel = 'Valor ISS'
      FieldName = 'NSI_VALOR_ISS'
      Origin = 'NSI_VALOR_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_DEDUCAO: TBCDField
      DisplayLabel = 'Valor Dedu'#231#227'o'
      FieldName = 'NSI_VALOR_DEDUCAO'
      Origin = 'NSI_VALOR_DEDUCAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_ALIQ_DEDUCAO: TBCDField
      DisplayLabel = 'Aliq. Dedu'#231#227'o'
      FieldName = 'NSI_ALIQ_DEDUCAO'
      Origin = 'NSI_ALIQ_DEDUCAO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'NSI_VALOR_DESCONTO'
      Origin = 'NSI_VALOR_DESCONTO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
  end
  object dsLISTA_NOTA_SERVICO_ITEM: TDataSource
    DataSet = fdqryLISTA_NOTA_SERVICO_ITEM
    Left = 576
    Top = 152
  end
  object dsTB_NOTA_SERVICO_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_SERVICO_ITEM
    Left = 576
    Top = 269
  end
  object fdqryLISTA_NFCe_SERVICO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalServico
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_iss_cod_municipio,'
      '    tb_nota_fiscal_item.nfi_iss_cod_serv_nacional,'
      '    tb_nota_fiscal_item.nfi_iss_cod_serv_municipal,'
      '    tb_nota_fiscal_item.nfi_iss_cod_mun_fg,'
      '    tb_nota_fiscal_item.nfi_iss_cod_sit_trib,'
      '    tb_nota_fiscal_item.nfi_iss_cod_pais,'
      '    tb_nota_fiscal_item.nfi_iss_ind_exigibilidade,'
      '    tb_nota_fiscal_item.nfi_iss_nr_processo,'
      '    tb_nota_fiscal_item.nfi_iss_ind_incentivo,'
      '    tb_nota_fiscal_item.nfi_iss_retido,'
      '    tb_nota_fiscal_item.nfi_cidade_fg,'
      '    tb_nota_fiscal_item.nfi_cidade_incidencia,'
      '    tb_produto.prd_descricao,    '
      '    tb_produto.prd_codigo,'
      '    case when tb_cliente.cli_regime = '#39'C'#39' then null'
      
        '                                          else tb_nota_fiscal.nf' +
        '_pessoa'
      '    end as nf_pessoa,'
      '    case when tb_cliente.cli_regime = '#39'C'#39' then null'
      
        '                                          else tb_pessoa.pes_rso' +
        'cial_nome'
      '    end as pes_rsocial_nome,'
      '    sum(tb_nota_fiscal_item.nfi_valor_total) as nfi_valor_total,'
      
        '    sum(tb_nota_fiscal_item.nfi_iss_valor_desc_incond) as nfi_is' +
        's_valor_desc_incond,'
      
        '    sum(tb_nota_fiscal_item.nfi_iss_valor_desc_condic) as nfi_is' +
        's_valor_desc_condic'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_produt' +
        'o = tb_produto.prd_id)'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_no' +
        'ta_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_pessoa on (tb_nota_fiscal.nf_pessoa = tb_p' +
        'essoa.pes_id)'
      
        '   left outer join tb_cliente on (tb_pessoa.pes_id = tb_cliente.' +
        'cli_pessoa)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      ((tb_nota_fiscal_item.nfi_nota_fiscal = 3692) or'
      '       (tb_nota_fiscal_item.nfi_nota_fiscal = 3584) or'
      '       (tb_nota_fiscal_item.nfi_nota_fiscal = 3582))'
      '   and '
      '      (tb_nota_fiscal_item.nfi_tipo_produto = '#39'S'#39')'
      '   )'
      'group by'
      '    tb_nota_fiscal_item.nfi_produto,'
      '    tb_nota_fiscal_item.nfi_descricao,'
      '    tb_nota_fiscal_item.nfi_iss_cod_municipio,'
      '    tb_nota_fiscal_item.nfi_iss_cod_serv_nacional,'
      '    tb_nota_fiscal_item.nfi_iss_cod_serv_municipal,'
      '    tb_nota_fiscal_item.nfi_iss_cod_mun_fg,'
      '    tb_nota_fiscal_item.nfi_iss_cod_sit_trib,'
      '    tb_nota_fiscal_item.nfi_iss_cod_pais,'
      '    tb_nota_fiscal_item.nfi_iss_ind_exigibilidade,'
      '    tb_nota_fiscal_item.nfi_iss_nr_processo,'
      '    tb_nota_fiscal_item.nfi_iss_ind_incentivo,'
      '    tb_nota_fiscal_item.nfi_iss_retido,'
      '    tb_nota_fiscal_item.nfi_cidade_fg,'
      '    tb_nota_fiscal_item.nfi_cidade_incidencia,'
      '    tb_produto.prd_descricao,    '
      '    tb_produto.prd_codigo,'
      '    case when tb_cliente.cli_regime = '#39'C'#39' then null'
      
        '                                          else tb_nota_fiscal.nf' +
        '_pessoa'
      '    end,'
      '    case when tb_cliente.cli_regime = '#39'C'#39' then null'
      
        '                                          else tb_pessoa.pes_rso' +
        'cial_nome'
      '    end'
      '')
    Left = 768
    Top = 104
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NFCe_SERVICONFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
    end
    object fdqryLISTA_NFCe_SERVICONFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_COD_MUNICIPIO: TStringField
      FieldName = 'NFI_ISS_COD_MUNICIPIO'
      Origin = 'NFI_ISS_COD_MUNICIPIO'
      Size = 10
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_COD_SERV_NACIONAL: TStringField
      FieldName = 'NFI_ISS_COD_SERV_NACIONAL'
      Origin = 'NFI_ISS_COD_SERV_NACIONAL'
      Size = 10
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_COD_SERV_MUNICIPAL: TStringField
      FieldName = 'NFI_ISS_COD_SERV_MUNICIPAL'
      Origin = 'NFI_ISS_COD_SERV_MUNICIPAL'
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_COD_MUN_FG: TStringField
      FieldName = 'NFI_ISS_COD_MUN_FG'
      Origin = 'NFI_ISS_COD_MUN_FG'
      Size = 10
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_COD_SIT_TRIB: TStringField
      FieldName = 'NFI_ISS_COD_SIT_TRIB'
      Origin = 'NFI_ISS_COD_SIT_TRIB'
      Size = 1
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_COD_PAIS: TIntegerField
      FieldName = 'NFI_ISS_COD_PAIS'
      Origin = 'NFI_ISS_COD_PAIS'
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_IND_EXIGIBILIDADE: TStringField
      FieldName = 'NFI_ISS_IND_EXIGIBILIDADE'
      Origin = 'NFI_ISS_IND_EXIGIBILIDADE'
      Size = 1
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_NR_PROCESSO: TStringField
      FieldName = 'NFI_ISS_NR_PROCESSO'
      Origin = 'NFI_ISS_NR_PROCESSO'
      Size = 30
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_IND_INCENTIVO: TStringField
      FieldName = 'NFI_ISS_IND_INCENTIVO'
      Origin = 'NFI_ISS_IND_INCENTIVO'
      Size = 1
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_RETIDO: TStringField
      FieldName = 'NFI_ISS_RETIDO'
      Origin = 'NFI_ISS_RETIDO'
      Size = 1
    end
    object fdqryLISTA_NFCe_SERVICONFI_CIDADE_INCIDENCIA: TIntegerField
      FieldName = 'NFI_CIDADE_INCIDENCIA'
      Origin = 'NFI_CIDADE_INCIDENCIA'
    end
    object fdqryLISTA_NFCe_SERVICOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NFCe_SERVICOPRD_CODIGO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_CODIGO'
      Origin = 'PRD_CODIGO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCe_SERVICONF_PESSOA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_PESSOA'
      Origin = 'NF_PESSOA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NFCe_SERVICONFI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_VALOR_DESC_INCOND: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ISS_VALOR_DESC_INCOND'
      Origin = 'NFI_ISS_VALOR_DESC_INCOND'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCe_SERVICONFI_ISS_VALOR_DESC_CONDIC: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'NFI_ISS_VALOR_DESC_CONDIC'
      Origin = 'NFI_ISS_VALOR_DESC_CONDIC'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NFCe_SERVICONFI_CIDADE_FG: TIntegerField
      FieldName = 'NFI_CIDADE_FG'
      Origin = 'NFI_CIDADE_FG'
    end
    object fdqryLISTA_NFCe_SERVICOPES_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_NFCe_SERVICO: TDataSource
    DataSet = fdqryLISTA_NFCe_SERVICO
    Left = 768
    Top = 160
  end
  object fdqryMONTAR_OBS_SERVICO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalServico
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    case when tb_cliente.cli_regime = '#39'C'#39' then null'
      
        '                                          else tb_pessoa.pes_rso' +
        'cial_nome'
      '    end as pes_rsocial_nome,'
      '    tb_nota_fiscal.nf_numero'
      'from tb_nota_fiscal_item'
      
        '   left outer join tb_produto on (tb_nota_fiscal_item.nfi_produt' +
        'o = tb_produto.prd_id)'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_no' +
        'ta_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_pessoa on (tb_nota_fiscal.nf_pessoa = tb_p' +
        'essoa.pes_id)'
      
        '   left outer join tb_cliente on (tb_pessoa.pes_id = tb_cliente.' +
        'cli_pessoa)'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      ((tb_nota_fiscal_item.nfi_nota_fiscal = 3692) or'
      '       (tb_nota_fiscal_item.nfi_nota_fiscal = 3584) or'
      '       (tb_nota_fiscal_item.nfi_nota_fiscal = 3582))'
      '   and'
      '      (tb_cliente.cli_regime = '#39'C'#39')'
      ''
      '   and '
      '      (tb_nota_fiscal_item.nfi_tipo_produto = '#39'S'#39')'
      '   )'
      'group by'
      '    case when tb_cliente.cli_regime = '#39'C'#39' then null'
      
        '                                          else tb_pessoa.pes_rso' +
        'cial_nome'
      '    end,'
      '    tb_nota_fiscal.nf_numero'
      '')
    Left = 768
    Top = 216
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryMONTAR_OBS_SERVICOPES_RSOCIAL_NOME: TStringField
      FieldName = 'PES_RSOCIAL_NOME'
      Origin = 'PES_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryMONTAR_OBS_SERVICONF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
  end
  object dsMONTAR_OBS_SERVICO: TDataSource
    DataSet = fdqryMONTAR_OBS_SERVICO
    Left = 768
    Top = 269
  end
  object fdqryTB_NOTA_SERVICO_TRIB: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscalServico
    SQL.Strings = (
      'select *'
      'from tb_nota_servico_trib'
      'where '
      '   ('
      '      (tb_nota_servico_trib.nst_empresa = :nst_empresa)'
      '   and '
      
        '      (tb_nota_servico_trib.nst_nota_servico = :nst_nota_servico' +
        ')'
      '   )')
    Left = 264
    Top = 336
    ParamData = <
      item
        Name = 'NST_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NST_NOTA_SERVICO'
        DataType = ftLargeint
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_SERVICO_TRIBNST_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'NST_EMPRESA'
      Origin = 'NST_EMPRESA'
      Required = True
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_NOTA_SERVICO: TIntegerField
      DisplayLabel = 'nota Servi'#231'o'
      FieldName = 'NST_NOTA_SERVICO'
      Origin = 'NST_NOTA_SERVICO'
      Required = True
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CST: TStringField
      DisplayLabel = 'IBS CBS CST'
      FieldName = 'NST_IBS_CBS_CST'
      Origin = 'NST_IBS_CBS_CST'
      Size = 3
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_CLASS_TRIB: TStringField
      DisplayLabel = 'IBS CBS cClassTrib'
      FieldName = 'NST_IBS_CBS_CLASS_TRIB'
      Origin = 'NST_IBS_CBS_CLASS_TRIB'
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CBS_BC: TBCDField
      DisplayLabel = 'IBS CBS BC'
      FieldName = 'NST_IBS_CBS_BC'
      Origin = 'NST_IBS_CBS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'IBS UF (%)'
      FieldName = 'NST_IBS_UF_ALIQ'
      Origin = 'NST_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_VALOR: TBCDField
      DisplayLabel = 'IBS UF Valor'
      FieldName = 'NST_IBS_UF_VALOR'
      Origin = 'NST_IBS_UF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_DIF_ALIQ: TBCDField
      DisplayLabel = 'IBS UF Dif (%)'
      FieldName = 'NST_IBS_UF_DIF_ALIQ'
      Origin = 'NST_IBS_UF_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_DIF_VALOR: TBCDField
      DisplayLabel = 'IBS UF Dif Valor'
      FieldName = 'NST_IBS_UF_DIF_VALOR'
      Origin = 'NST_IBS_UF_DIF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_RED: TBCDField
      DisplayLabel = 'IBS UF Red (%)'
      FieldName = 'NST_IBS_UF_RED'
      Origin = 'NST_IBS_UF_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_EFET_ALIQ: TBCDField
      DisplayLabel = 'IBS UF Efet (%)'
      FieldName = 'NST_IBS_UF_EFET_ALIQ'
      Origin = 'NST_IBS_UF_EFET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_UF_VALOR_DEV: TBCDField
      DisplayLabel = 'IBS UF Valor Devolvido'
      FieldName = 'NST_IBS_UF_VALOR_DEV'
      Origin = 'NST_IBS_UF_VALOR_DEV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'IBS Mun (%)'
      FieldName = 'NST_IBS_MUN_ALIQ'
      Origin = 'NST_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_VALOR: TBCDField
      DisplayLabel = 'IBS Mun Valor'
      FieldName = 'NST_IBS_MUN_VALOR'
      Origin = 'NST_IBS_MUN_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_DIF_ALIQ: TBCDField
      DisplayLabel = 'IBS Mun Dif (%)'
      FieldName = 'NST_IBS_MUN_DIF_ALIQ'
      Origin = 'NST_IBS_MUN_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_DIF_VALOR: TBCDField
      DisplayLabel = 'IBS Mun Dif Valor'
      FieldName = 'NST_IBS_MUN_DIF_VALOR'
      Origin = 'NST_IBS_MUN_DIF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_RED: TBCDField
      DisplayLabel = 'IBS Mun Red (%)'
      FieldName = 'NST_IBS_MUN_RED'
      Origin = 'NST_IBS_MUN_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_EFET_ALIQ: TBCDField
      DisplayLabel = 'IBS Mun Efet (%)'
      FieldName = 'NST_IBS_MUN_EFET_ALIQ'
      Origin = 'NST_IBS_MUN_EFET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_MUN_VALOR_DEV: TBCDField
      DisplayLabel = 'IBS Mun Valor Devolvido'
      FieldName = 'NST_IBS_MUN_VALOR_DEV'
      Origin = 'NST_IBS_MUN_VALOR_DEV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_VALOR: TBCDField
      DisplayLabel = 'IBS Valor'
      FieldName = 'NST_IBS_VALOR'
      Origin = 'NST_IBS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS (%)'
      FieldName = 'NST_CBS_ALIQ'
      Origin = 'NST_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_VALOR: TBCDField
      DisplayLabel = 'CBS Valor'
      FieldName = 'NST_CBS_VALOR'
      Origin = 'NST_CBS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_DIF_ALIQ: TBCDField
      DisplayLabel = 'CBS Dif (%)'
      FieldName = 'NST_CBS_DIF_ALIQ'
      Origin = 'NST_CBS_DIF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_DIF_VALOR: TBCDField
      DisplayLabel = 'CBS Dif Valor'
      FieldName = 'NST_CBS_DIF_VALOR'
      Origin = 'NST_CBS_DIF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_RED: TBCDField
      DisplayLabel = 'CBS Red (%)'
      FieldName = 'NST_CBS_RED'
      Origin = 'NST_CBS_RED'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_EFET_ALIQ: TBCDField
      DisplayLabel = 'CBS Efet (%)'
      FieldName = 'NST_CBS_EFET_ALIQ'
      Origin = 'NST_CBS_EFET_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_VALOR_DEV: TBCDField
      DisplayLabel = 'CBS Valor Devolvido'
      FieldName = 'NST_CBS_VALOR_DEV'
      Origin = 'NST_CBS_VALOR_DEV'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_REG_CST: TStringField
      DisplayLabel = 'IBS CBS Regular CST'
      FieldName = 'NST_REG_CST'
      Origin = 'NST_REG_CST'
      Size = 3
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_REG_CLASS_TRIB: TStringField
      DisplayLabel = 'cClassTrib Regular CST'
      FieldName = 'NST_REG_CLASS_TRIB'
      Origin = 'NST_REG_CLASS_TRIB'
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'IBS UF Reg (%)'
      FieldName = 'NST_REG_IBS_UF_ALIQ'
      Origin = 'NST_REG_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_UF_VALOR: TBCDField
      DisplayLabel = 'IBS UF Reg Valor'
      FieldName = 'NST_REG_IBS_UF_VALOR'
      Origin = 'NST_REG_IBS_UF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'IBS Mun Reg (%)'
      FieldName = 'NST_REG_IBS_MUN_ALIQ'
      Origin = 'NST_REG_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_REG_IBS_MUN_VALOR: TBCDField
      DisplayLabel = 'IBS UF Mun Valor'
      FieldName = 'NST_REG_IBS_MUN_VALOR'
      Origin = 'NST_REG_IBS_MUN_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_REG_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS Reg (%)'
      FieldName = 'NST_REG_CBS_ALIQ'
      Origin = 'NST_REG_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_REG_CBS_VALOR: TBCDField
      DisplayLabel = 'CBS Reg Valor'
      FieldName = 'NST_REG_CBS_VALOR'
      Origin = 'NST_REG_CBS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_UF_ALIQ: TBCDField
      DisplayLabel = 'IBS UF Gov (%)'
      FieldName = 'NST_GOV_IBS_UF_ALIQ'
      Origin = 'NST_GOV_IBS_UF_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_UF_VALOR: TBCDField
      DisplayLabel = 'IBS UF Gov Valor'
      FieldName = 'NST_GOV_IBS_UF_VALOR'
      Origin = 'NST_GOV_IBS_UF_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_MUN_ALIQ: TBCDField
      DisplayLabel = 'IBS Mun Gov (%)'
      FieldName = 'NST_GOV_IBS_MUN_ALIQ'
      Origin = 'NST_GOV_IBS_MUN_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_GOV_IBS_MUN_VALOR: TBCDField
      DisplayLabel = 'IBS Mun Gov Valor'
      FieldName = 'NST_GOV_IBS_MUN_VALOR'
      Origin = 'NST_GOV_IBS_MUN_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_GOV_CBS_ALIQ: TBCDField
      DisplayLabel = 'CBS Gov (%)'
      FieldName = 'NST_GOV_CBS_ALIQ'
      Origin = 'NST_GOV_CBS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_GOV_CBS_VALOR: TBCDField
      DisplayLabel = 'CBS Gov Valor'
      FieldName = 'NST_GOV_CBS_VALOR'
      Origin = 'NST_GOV_CBS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_ENTE_GOV: TStringField
      DisplayLabel = 'Entidade Governamental'
      FieldName = 'NST_ENTE_GOV'
      Origin = 'NST_ENTE_GOV'
      Size = 1
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_GOV_REDUTOR: TBCDField
      DisplayLabel = 'Redutor (%)'
      FieldName = 'NST_GOV_REDUTOR'
      Origin = 'NST_GOV_REDUTOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CPRES_ALIQ: TBCDField
      DisplayLabel = 'IBS Pres (%)'
      FieldName = 'NST_IBS_CPRES_ALIQ'
      Origin = 'NST_IBS_CPRES_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IBS_CPRES_VALOR: TBCDField
      DisplayLabel = 'IBS Pres Valor'
      FieldName = 'NST_IBS_CPRES_VALOR'
      Origin = 'NST_IBS_CPRES_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_CPRES_ALIQ: TBCDField
      DisplayLabel = 'CBS Pres (%)'
      FieldName = 'NST_CBS_CPRES_ALIQ'
      Origin = 'NST_CBS_CPRES_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CBS_CPRES_VALOR: TBCDField
      DisplayLabel = 'CBS Pres Valor'
      FieldName = 'NST_CBS_CPRES_VALOR'
      Origin = 'NST_CBS_CPRES_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_CPRES_COD: TIntegerField
      DisplayLabel = 'C'#243'digo Cr'#233'dito Presumido'
      FieldName = 'NST_CPRES_COD'
      Origin = 'NST_CPRES_COD'
    end
    object fdqryTB_NOTA_SERVICO_TRIBNST_IND_OPERACAO: TStringField
      DisplayLabel = 'Indicdor Opera'#231#227'o'
      FieldName = 'NST_IND_OPERACAO'
      Origin = 'NST_IND_OPERACAO'
      Size = 6
    end
  end
  object dsTB_NOTA_SERVICO_TRIB: TDataSource
    DataSet = fdqryTB_NOTA_SERVICO_TRIB
    Left = 264
    Top = 400
  end
end
