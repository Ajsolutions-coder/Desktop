object DMNFSe: TDMNFSe
  Height = 456
  Width = 752
  object fdqryTB_NOTA_FISCAL_SERVICO: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select tb_nota_servico.*,'
      '    tb_nota_servico_nfse.*'
      'from tb_nota_servico'
      
        '   left outer join tb_nota_servico_nfse on (tb_nota_servico.ns_e' +
        'mpresa = tb_nota_servico_nfse.nfse_empresa) and (tb_nota_servico' +
        '.ns_id = tb_nota_servico_nfse.nfse_notafiscal)'
      'where '
      '   ('
      '      (tb_nota_servico.ns_empresa = :ns_empresa)'
      '   and '
      '      (tb_nota_servico.ns_id = :ns_id)'
      '   )')
    Left = 136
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
    object fdqryTB_NOTA_FISCAL_SERVICONS_REGIME_TRIBUTACAO: TIntegerField
      DisplayLabel = 'Regime Tributa'#231#227'o'
      FieldName = 'NS_REGIME_TRIBUTACAO'
      Origin = 'NS_REGIME_TRIBUTACAO'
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
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_ISS: TBCDField
      DisplayLabel = 'Valor ISS'
      FieldName = 'NS_VALOR_ISS'
      Origin = 'NS_VALOR_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_ISS: TBCDField
      DisplayLabel = 'Aliq. ISS'
      FieldName = 'NS_ALIQ_ISS'
      Origin = 'NS_ALIQ_ISS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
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
      DisplayLabel = 'C'#243'digo Servi'#231'o Municipal'
      FieldName = 'NS_SERVICO_COD_MUNICIPAL'
      Origin = 'NS_SERVICO_COD_MUNICIPAL'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_SERVICO_COD_NACIONAL: TStringField
      DisplayLabel = 'C'#243'digo Servi'#231'o Nacional'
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
      FieldName = 'NS_ISS_RETIDO'
      Origin = 'NS_ISS_RETIDO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO_RPS: TIntegerField
      FieldName = 'NS_NUMERO_RPS'
      Origin = 'NS_NUMERO_RPS'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_INCENTIVADOR_CULTURAL: TStringField
      FieldName = 'NS_INCENTIVADOR_CULTURAL'
      Origin = 'NS_INCENTIVADOR_CULTURAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_PIS_RETIDO: TStringField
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
      FieldName = 'NS_CALCULAR_MANUAL'
      Origin = 'NS_CALCULAR_MANUAL'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_VALOR_RETENCAO: TBCDField
      FieldName = 'NS_VALOR_RETENCAO'
      Origin = 'NS_VALOR_RETENCAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_MONTAR_DESCRICAO: TStringField
      FieldName = 'NS_MONTAR_DESCRICAO'
      Origin = 'NS_MONTAR_DESCRICAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NS_NUMERO'
      Origin = 'NS_NUMERO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ENTE_GOV: TStringField
      DisplayLabel = 'Ente Governamental'
      FieldName = 'NS_ENTE_GOV'
      Origin = 'NS_ENTE_GOV'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_CAMINHO_XML'
      Origin = 'NFSE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_NBS: TStringField
      FieldName = 'NS_NBS'
      Origin = 'NS_NBS'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_INSC_MUNICIPAL: TStringField
      FieldName = 'NS_DEST_INSC_MUNICIPAL'
      Origin = 'NS_DEST_INSC_MUNICIPAL'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_DEST_DOC_EXTERIOR: TStringField
      FieldName = 'NS_DEST_DOC_EXTERIOR'
      Origin = 'NS_DEST_DOC_EXTERIOR'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ORDEM_SERVICO: TIntegerField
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
      FieldName = 'NS_BORDERO_COBRANCA'
      Origin = 'NS_BORDERO_COBRANCA'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_RECEBIMENTO: TIntegerField
      FieldName = 'NS_RECEBIMENTO'
      Origin = 'NS_RECEBIMENTO'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_FECHAMENTO_UP: TIntegerField
      FieldName = 'NS_FECHAMENTO_UP'
      Origin = 'NS_FECHAMENTO_UP'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_OUTRAS_INFORMACOES: TStringField
      FieldName = 'NS_OUTRAS_INFORMACOES'
      Origin = 'NS_OUTRAS_INFORMACOES'
      Size = 2000
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_HOSPEDAGEM: TIntegerField
      FieldName = 'NS_HOSPEDAGEM'
      Origin = 'NS_HOSPEDAGEM'
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_ALIQ_DEDUCAO: TBCDField
      FieldName = 'NS_ALIQ_DEDUCAO'
      Origin = 'NS_ALIQ_DEDUCAO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_SERVICONS_LOCAL_TRIB_NFSE: TStringField
      FieldName = 'NS_LOCAL_TRIB_NFSE'
      Origin = 'NS_LOCAL_TRIB_NFSE'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_EMPRESA'
      Origin = 'NFSE_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_NOTAFISCAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_NOTAFISCAL'
      Origin = 'NFSE_NOTAFISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_STATUS'
      Origin = 'NFSE_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_CHAVE_ACESSO'
      Origin = 'NFSE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_PROTOCOLO_AUT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_PROTOCOLO_AUT'
      Origin = 'NFSE_PROTOCOLO_AUT'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_DATA_HORA_TRANS: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_DATA_HORA_TRANS'
      Origin = 'NFSE_DATA_HORA_TRANS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_COD_RETORNO'
      Origin = 'NFSE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_MSG_RETORNO'
      Origin = 'NFSE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_CAMINHO_PDF'
      Origin = 'NFSE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_CAMINHO_XML_CANC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_CAMINHO_XML_CANC'
      Origin = 'NFSE_CAMINHO_XML_CANC'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_CAMINHO_XML_AUT: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_CAMINHO_XML_AUT'
      Origin = 'NFSE_CAMINHO_XML_AUT'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_DATA_HORA_CANC: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_DATA_HORA_CANC'
      Origin = 'NFSE_DATA_HORA_CANC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_PROTOCOLO_CANC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_PROTOCOLO_CANC'
      Origin = 'NFSE_PROTOCOLO_CANC'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_MOTIVO_CANCELAMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_MOTIVO_CANCELAMENTO'
      Origin = 'NFSE_MOTIVO_CANCELAMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_USUARIO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_USUARIO'
      Origin = 'NFSE_USUARIO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_USUARIO_CANCEL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_USUARIO_CANCEL'
      Origin = 'NFSE_USUARIO_CANCEL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_AMBIENTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_AMBIENTE'
      Origin = 'NFSE_AMBIENTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_FORMA_EMISSAO'
      Origin = 'NFSE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_VERSAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_VERSAO'
      Origin = 'NFSE_VERSAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_XML: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_XML'
      Origin = 'NFSE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_LOTE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_LOTE'
      Origin = 'NFSE_LOTE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_XML_CANC: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_XML_CANC'
      Origin = 'NFSE_XML_CANC'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_COD_VERIFICACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_COD_VERIFICACAO'
      Origin = 'NFSE_COD_VERIFICACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_COD_CANCELAMENTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_COD_CANCELAMENTO'
      Origin = 'NFSE_COD_CANCELAMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_XML_RPS: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_XML_RPS'
      Origin = 'NFSE_XML_RPS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_LINK: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_LINK'
      Origin = 'NFSE_LINK'
      ProviderFlags = []
      ReadOnly = True
      Size = 1000
    end
    object fdqryTB_NOTA_FISCAL_SERVICONFSE_ID: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFSE_ID'
      Origin = 'NFSE_ID'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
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
  end
  object dsTB_NOTA_FISCAL_SERVICO: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_SERVICO
    Left = 136
    Top = 152
  end
  object ACBrNFSe: TACBrNFSe
    MAIL = ACBrMail
    Configuracoes.Geral.SSLLib = libNone
    Configuracoes.Geral.SSLCryptLib = cryNone
    Configuracoes.Geral.SSLHttpLib = httpNone
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.CodigoMunicipio = 0
    Configuracoes.Geral.ConsultaLoteAposEnvio = True
    Configuracoes.Geral.Emitente.DadosSenhaParams = <>
    Configuracoes.Geral.Resposta = 0
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.Arquivos.TabServicosExt = True
    Configuracoes.WebServices.UF = 'SP'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.QuebradeLinha = '|'
    DANFSE = ACBrDANFSeFast
    Left = 56
    Top = 24
  end
  object ACBrDANFSeFast: TACBrNFSeDANFSeFR
    Sistema = 'C'#243'digo UP!'
    MargemInferior = 0.800000000000000000
    MargemSuperior = 0.800000000000000000
    MargemEsquerda = 0.600000000000000000
    MargemDireita = 0.510000000000000000
    ExpandeLogoMarcaConfig.Altura = 0
    ExpandeLogoMarcaConfig.Esquerda = 0
    ExpandeLogoMarcaConfig.Topo = 0
    ExpandeLogoMarcaConfig.Largura = 0
    ExpandeLogoMarcaConfig.Dimensionar = False
    ExpandeLogoMarcaConfig.Esticar = True
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 2
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00'
    CasasDecimais.MaskvUnCom = ',0.00'
    CasasDecimais.Aliquota = 2
    CasasDecimais.MaskAliquota = ',0.00'
    ACBrNFSe = ACBrNFSe
    Cancelada = True
    Provedor = proNenhum
    TamanhoFonte = 6
    FormatarNumeroDocumentoNFSe = True
    EspessuraBorda = 1
    Left = 152
    Top = 24
  end
  object ACBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 480
    Top = 40
  end
  object ACBrNFSeX: TACBrNFSeX
    MAIL = ACBrMail
    Configuracoes.Geral.SSLLib = libNone
    Configuracoes.Geral.SSLCryptLib = cryNone
    Configuracoes.Geral.SSLHttpLib = httpNone
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.CodigoMunicipio = 0
    Configuracoes.Geral.Provedor = proNenhum
    Configuracoes.Geral.Versao = ve100
    Configuracoes.Geral.MontarPathSchema = False
    Configuracoes.Geral.GerarTodasSecoes = False
    Configuracoes.Geral.Documentar = False
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.Arquivos.TabServicosExt = True
    Configuracoes.WebServices.UF = 'SP'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.QuebradeLinha = '|'
    DANFSE = ACBrNFSeXDANFSeFR
    Left = 360
    Top = 216
  end
  object ACBrNFSeXDANFSeFR: TACBrNFSeXDANFSeFR
    Sistema = 'Projeto ACBr - www.projetoacbr.com.br'
    MargemInferior = 8.000000000000000000
    MargemSuperior = 8.000000000000000000
    MargemEsquerda = 6.000000000000000000
    MargemDireita = 5.100000000000000000
    ExpandeLogoMarcaConfig.Altura = 0
    ExpandeLogoMarcaConfig.Esquerda = 0
    ExpandeLogoMarcaConfig.Topo = 0
    ExpandeLogoMarcaConfig.Largura = 0
    ExpandeLogoMarcaConfig.Dimensionar = False
    ExpandeLogoMarcaConfig.Esticar = True
    CasasDecimais.Formato = tdetInteger
    CasasDecimais.qCom = 2
    CasasDecimais.vUnCom = 2
    CasasDecimais.MaskqCom = ',0.00'
    CasasDecimais.MaskvUnCom = ',0.00'
    CasasDecimais.Aliquota = 2
    CasasDecimais.MaskAliquota = ',0.00'
    ACBrNFSe = ACBrNFSeX
    Cancelada = False
    TamanhoFonte = 6
    FormatarNumeroDocumentoNFSe = True
    Provedor = proNenhum
    Producao = snSim
    EspessuraBorda = 1
    IncorporarFontesPdf = False
    IncorporarBackgroundPdf = False
    Left = 584
    Top = 216
  end
  object frxReport1: TfrxReport
    Tag = 1
    Version = '2022.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41401.601407893500000000
    ReportOptions.LastChange = 44673.520140127320000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 408
    Top = 312
    Datasets = <
      item
        DataSetName = 'Identificacao'
      end
      item
        DataSetName = 'Parametros'
      end
      item
        DataSetName = 'Prestador'
      end
      item
        DataSetName = 'Servicos'
      end
      item
        DataSetName = 'Tomador'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 350.000000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 105.826840000000000000
        ParentFont = False
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        Child = frxReport1.TomadorPrestador
        object Shape2: TfrxShapeView
          AllowVectorExport = True
          Width = 718.110700000000000000
          Height = 79.370130000000000000
          Frame.Typ = []
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 115.842610000000000000
          Top = 4.338590000000000000
          Width = 419.527830000000000000
          Height = 71.811070000000000000
          DataField = 'Id'
          DataSetName = 'Identificacao'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Id"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 79.370130000000000000
          Width = 238.866141730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'COMPET'#202'NCIA')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 239.110390000000000000
          Top = 79.370130000000000000
          Width = 239.622047240000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'N'#218'MERO DO RPS')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 479.000310000000000000
          Top = 79.370130000000000000
          Width = 238.866141730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'N'#218'MERO DA NFS SUBSTITU'#205'DA')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 536.693260000000000000
          Width = 181.417440000000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'N'#218'MERO NOTA')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 536.693260000000000000
          Top = 26.456710000000000000
          Width = 181.417440000000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DATA E HORA DA EMISS'#195'O')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 536.693260000000000000
          Top = 52.913420000000000000
          Width = 181.417440000000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'C'#211'DIGO DE VERIFICA'#199#195'O')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 536.693260000000000000
          Top = 7.559060000000000000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."NumeroNFSe"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 540.472790000000000000
          Top = 34.015770000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."DataEmissao"]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 540.472790000000000000
          Top = 60.472480000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."CodigoVerificacao"]')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          AllowVectorExport = True
          Top = 86.929190000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Competencia"]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          AllowVectorExport = True
          Left = 240.110390000000000000
          Top = 86.929190000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."Numero"]')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          AllowVectorExport = True
          Left = 480.000310000000000000
          Top = 86.929190000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."NFSeSubstituida"]')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 1.779530000000000000
          Top = 1.000000000000000000
          Width = 113.385900000000000000
          Height = 75.590600000000000000
          DataField = 'LogoPrefCarregado'
          DataSetName = 'Parametros'
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 390.291590000000000000
        ParentFont = False
        Top = 767.244590000000000000
        Width = 718.110700000000000000
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Top = 328.819110000000000000
          Width = 718.110700000000000000
          Height = 60.472480000000000000
          DataSetName = 'Servicos'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'Recebi(emos) de [Prestador."RazaoSocial"]'
            
              'os servi'#231'os constantes da Nota Fiscal Eletr'#244'nica de Servi'#231'o (NFS' +
              'E) ao lado.')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          AllowVectorExport = True
          Top = 226.771800000000000000
          Width = 718.110700000000000000
          Height = 83.149660000000000000
          DataSetName = 'Servicos'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Parametros."OutrasInformacoes"]'
            '[Servicos."NumeroProcesso"]'
            '[Parametros."CodigoObra"] [Parametros."Art"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Top = 7.559060000000040000
          Width = 718.110700000000000000
          Height = 37.795285350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'C'#211'DIGO DE CLASSIFICA'#199#195'O DO SERVI'#199'O')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Top = 177.637910000000000000
          Width = 238.866141730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'TOTAL DO(S) SERVI'#199'O(S)')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 239.110390000000000000
          Top = 177.637910000000000000
          Width = 240.000000000000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'TOTAL L'#205'QUIDO')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          AllowVectorExport = True
          Left = 479.000310000000000000
          Top = 177.637910000000000000
          Width = 238.866141730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'TOTAL DA NOTA')
          ParentFont = False
        end
        object Memo97: TfrxMemoView
          AllowVectorExport = True
          Top = 185.196970000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorServicos"]')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          AllowVectorExport = True
          Left = 240.110390000000000000
          Top = 185.196970000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorLiquidoNfse"]')
          ParentFont = False
        end
        object Memo104: TfrxMemoView
          AllowVectorExport = True
          Left = 480.000310000000000000
          Top = 185.196970000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorServicos"]')
          ParentFont = False
        end
        object Memo105: TfrxMemoView
          AllowVectorExport = True
          Top = 158.740260000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Fill.BackColor = clGradientInactiveCaption
          Memo.UTF8W = (
            'TOTAIS')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Top = 207.874150000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Fill.BackColor = clGradientInactiveCaption
          Memo.UTF8W = (
            'OUTRAS INFORMA'#199#213'ES')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          AllowVectorExport = True
          Top = 107.826840000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Fill.BackColor = clGradientInactiveCaption
          Memo.UTF8W = (
            'RETEN'#199#213'ES FEDERAIS')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Top = 45.574830000000000000
          Width = 180.283464566929000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'VALOR DO(S) SERVI'#199'O(S)')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          AllowVectorExport = True
          Left = 180.417440000000000000
          Top = 45.574830000000000000
          Width = 179.527559060000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'VALOR DEDU'#199#195'O')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          AllowVectorExport = True
          Left = 360.055350000000000000
          Top = 45.574830000000000000
          Width = 178.393700790000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DESCONTO INCONDICIONADO')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          AllowVectorExport = True
          Left = 538.583140940000000000
          Top = 45.574830000000000000
          Width = 179.527559060000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'BASE DE C'#193'LCULO ISS')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          AllowVectorExport = True
          Top = 128.504020000000000000
          Width = 119.433070870000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'IMPOSTO DE RENDA')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 119.677319130000000000
          Top = 128.504020000000000000
          Width = 119.433070870000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'PIS')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 239.110390000000000000
          Top = 128.504020000000000000
          Width = 119.811023620000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'COFINS')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          AllowVectorExport = True
          Left = 359.189286380000000000
          Top = 128.504020000000000000
          Width = 119.811023620000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'CSLL')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          AllowVectorExport = True
          Left = 479.000310000000000000
          Top = 128.504020000000000000
          Width = 119.055118110236000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INSS')
          ParentFont = False
        end
        object Memo88: TfrxMemoView
          AllowVectorExport = True
          Left = 598.165740000000000000
          Top = 128.504020000000000000
          Width = 119.433070870000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'OUTRAS RENTEN'#199#213'ES')
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          AllowVectorExport = True
          Top = 136.063080000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorIr"]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          AllowVectorExport = True
          Left = 120.944960000000000000
          Top = 136.063080000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorPis"]')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          AllowVectorExport = True
          Left = 240.110390000000000000
          Top = 136.063080000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorCofins"]')
          ParentFont = False
        end
        object Memo107: TfrxMemoView
          AllowVectorExport = True
          Left = 361.834880000000000000
          Top = 136.063080000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorCsll"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          AllowVectorExport = True
          Left = 479.000310000000000000
          Top = 136.063080000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorInss"]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          AllowVectorExport = True
          Left = 600.945270000000000000
          Top = 136.063080000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."OutrasRetencoes"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          AllowVectorExport = True
          Top = 71.811070000000000000
          Width = 180.283464566929000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'AL'#205'QUOTA ISS (%)')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          AllowVectorExport = True
          Left = 180.417440000000000000
          Top = 71.811070000000200000
          Width = 179.527559060000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'VALOR DO ISS')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          AllowVectorExport = True
          Left = 360.055350000000000000
          Top = 71.811070000000000000
          Width = 178.393700790000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'VALOR DO ISS RETIRDO')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          AllowVectorExport = True
          Left = 538.583140940000000000
          Top = 71.811070000000000000
          Width = 179.527559060000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'DESCONTO CONDICIONADO')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          AllowVectorExport = True
          Top = 52.913420000000000000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorServicos"]')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          AllowVectorExport = True
          Left = 181.417440000000000000
          Top = 52.913420000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorDeducoes"]')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          AllowVectorExport = True
          Left = 362.834880000000000000
          Top = 52.913420000000000000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."DescontoIncondicionado"]')
          ParentFont = False
        end
        object Memo108: TfrxMemoView
          AllowVectorExport = True
          Left = 540.472790000000000000
          Top = 52.913420000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."BaseCalculo"]')
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          AllowVectorExport = True
          Left = 540.472790000000000000
          Top = 79.370130000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."DescontoCondicionado"]')
          ParentFont = False
        end
        object Memo110: TfrxMemoView
          AllowVectorExport = True
          Left = 362.834880000000000000
          Top = 79.370130000000000000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorIssRetido"]')
          ParentFont = False
        end
        object Memo111: TfrxMemoView
          AllowVectorExport = True
          Left = 181.417440000000000000
          Top = 79.370130000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."ValorIss"]')
          ParentFont = False
        end
        object Memo112: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 79.370130000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Servicos."Aliquota"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          AllowVectorExport = True
          Top = 312.921460000000000000
          Width = 309.921460000000000000
          Height = 11.338590000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'Data e Hora da Impress'#227'o: [Date #ddd/mm/yyyy]  [Time #dhh:mm:ss]' +
              ' - [Parametros."Usuario"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Top = 14.897650000000000000
          Width = 718.110700000000000000
          Height = 30.236240000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[Servicos."ItemListaServico"] - [Servicos."xItemListaServico"]')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          AllowVectorExport = True
          Left = 312.921460000000000000
          Top = 312.921460000000000000
          Width = 404.409710000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -8
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Parametros."Sistema"] - [Parametros."Site"]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          AllowVectorExport = True
          Left = 532.913730000000000000
          Top = 328.819110000000000000
          Width = 185.196970000000000000
          Height = 60.472465350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'N'#218'MERO NOTA')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          AllowVectorExport = True
          Left = 548.031850000000000000
          Top = 351.496290000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Identificacao."NumeroNFSe"]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          AllowVectorExport = True
          Left = 52.913420000000000000
          Top = 353.937230000000000000
          Width = 139.842610000000000000
          Height = 30.236240000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '       /                 /           '
            'DATA')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          AllowVectorExport = True
          Left = 300.582870000000000000
          Top = 354.039580000000000000
          Width = 226.771800000000000000
          Height = 30.236240000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '________________________________________'
            '      Identifica'#231#227'o e Assinatura do Recebedor')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 132.283464570000000000
        ParentFont = False
        Top = 574.488560000000000000
        Width = 718.110700000000000000
        DataSetName = 'Servicos'
        RowCount = 0
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 7.559060000000000000
          Top = 18.897650000000000000
          Width = 718.110700000000000000
          Height = 105.826771650000000000
          DataField = 'LinkNFSe'
          DataSetName = 'Identificacao'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Identificacao."LinkNFSe"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Top = 6.559060000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Fill.BackColor = clGradientInactiveCaption
          Memo.UTF8W = (
            'DISCRIMINA'#199#195'O DO(S) SERVI'#199'O(S)')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 105.826771653543000000
          Width = 710.551640000000000000
          Height = 22.677180000000000000
          DataField = 'Mensagem0'
          DataSetName = 'Parametros'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."Mensagem0"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object TomadorPrestador: TfrxChild
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Times New Roman'
        Font.Style = []
        Height = 365.480314960000000000
        ParentFont = False
        Top = 147.401670000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'TomadorPrestadorOnBeforePrint'
        ToNRows = 0
        ToNRowsMode = rmCount
        object Memo11: TfrxMemoView
          Align = baWidth
          AllowVectorExport = True
          Top = 7.559059999999990000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Fill.BackColor = clGradientInactiveCaption
          Memo.UTF8W = (
            'DADOS DO(S) SERVI'#199'O(S)')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Top = 26.456710000000000000
          Width = 238.866141730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'EXIGIBILIDADE DO ISS / NATUREZA DA OPERA'#199#195'O')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 239.110390000000000000
          Top = 26.456710000000000000
          Width = 239.622047240000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'LOCAL DA PRESTA'#199#195'O DO(S) SERVI'#199'O(S)')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 479.000310000000000000
          Top = 26.456710000000000000
          Width = 238.866141730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'LOCAL DA INCID'#202'NCIA DO(S) SERVI'#199'O(S)')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          AllowVectorExport = True
          Top = 34.015770000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."ExigibilidadeISS"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          AllowVectorExport = True
          Left = 240.110390000000000000
          Top = 34.015770000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."CodigoMunicipio"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          AllowVectorExport = True
          Left = 480.000310000000000000
          Top = 34.015770000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Parametros."MunicipioIncidencia"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 112.385900000000000000
          Top = 129.504020000000000000
          Width = 605.480551730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 112.385900000000000000
          Top = 76.590600000000000000
          Width = 605.480551730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'NOME / RAZ'#195'O SOCIAL')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 112.385900000000000000
          Top = 103.047310000000000000
          Width = 605.480551730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 112.440944880000000000
          Top = 182.307081730000000000
          Width = 171.968418500000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'CNPJ')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          AllowVectorExport = True
          Top = 259.126160000000000000
          Width = 718.110700000000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'ENDERE'#199'O')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          AllowVectorExport = True
          Top = 285.803340000000000000
          Width = 718.110700000000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'MUNIC'#205'PIO')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          AllowVectorExport = True
          Left = 186.511667010000000000
          Top = 338.754330710000000000
          Width = 184.440869210000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O MUNICIPAL')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          AllowVectorExport = True
          Top = 338.716535430000000000
          Width = 185.952607010000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'CNPJ')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 284.188893390000000000
          Top = 182.307081730000000000
          Width = 146.267616460000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'INSCRI'#199#195'O MUNICIPAL')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          AllowVectorExport = True
          Top = 56.692950000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Fill.BackColor = clGradientInactiveCaption
          Memo.UTF8W = (
            'PRESTADOR DO(S) SERVI'#199'O(S)')
          ParentFont = False
        end
        object Memo113: TfrxMemoView
          AllowVectorExport = True
          Top = 211.992270000000000000
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Fill.BackColor = clGradientInactiveCaption
          Memo.UTF8W = (
            'TOMADOR DO(S) SERVI'#199'O(S)')
          ParentFont = False
        end
        object imgPrestador: TfrxPictureView
          AllowVectorExport = True
          Left = 0.779530000000000000
          Top = 86.929190000000000000
          Width = 109.606370000000000000
          Height = 86.929190000000000000
          DataField = 'LogoCarregado'
          DataSetName = 'Parametros'
          Frame.Typ = []
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 113.385900000000000000
          Top = 83.149660000000000000
          Width = 600.945270000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Prestador."RazaoSocial"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 113.385900000000000000
          Top = 109.606370000000000000
          Width = 600.945270000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            
              '[Prestador."Endereco"], [Prestador."Numero"] [Prestador."Bairro"' +
              ']')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          AllowVectorExport = True
          Left = 113.385900000000000000
          Top = 136.063080000000000000
          Width = 600.945270000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Prestador."xMunicipio"]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          AllowVectorExport = True
          Left = 113.385900000000000000
          Top = 189.535560000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Prestador."Cnpj"]')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          AllowVectorExport = True
          Left = 287.023810000000000000
          Top = 189.535560000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Prestador."InscricaoMunicipal"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 266.685220000000000000
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."Endereco"], [Tomador."Numero"] [Tomador."Bairro"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 292.362400000000000000
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."xMunicipio"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 345.897632910000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."CpfCnpj"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          AllowVectorExport = True
          Left = 189.535560000000000000
          Top = 345.834880000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."InscricaoMunicipal"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 416.527830000000000000
          Top = 312.335433070000000000
          Width = 301.606299210000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'TELEFONE')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 419.307360000000000000
          Top = 319.480520000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."Telefone"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          AllowVectorExport = True
          Left = 112.062992130000000000
          Top = 155.960730000000000000
          Width = 304.629857800000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'COMPLEMENTO')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          AllowVectorExport = True
          Left = 113.385900000000000000
          Top = 162.519790000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Prestador."Complemento"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          AllowVectorExport = True
          Top = 232.889920000000000000
          Width = 718.110700000000000000
          Height = 26.456695350000000000
          DataField = 'URL'
          DataSetName = 'Identificacao'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Identificacao."URL"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Top = 312.259842520000000000
          Width = 416.504051730000000000
          Height = 26.456695350000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'COMPLEMENTO')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779527560000000000
          Top = 319.819105110000000000
          Width = 408.189240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."Complemento"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          AllowVectorExport = True
          Left = 416.692913390000000000
          Top = 155.960730000000000000
          Width = 301.228346460000000000
          Height = 26.456692910000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'TELEFONE')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          AllowVectorExport = True
          Left = 419.527830000000000000
          Top = 161.519790000000000000
          Width = 294.803340000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Prestador."Telefone"]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          AllowVectorExport = True
          Left = 430.866420000000000000
          Top = 182.286614170000000000
          Width = 287.055118110000000000
          Height = 26.532283464566900000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'E-MAIL')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          AllowVectorExport = True
          Left = 433.701336610000000000
          Top = 189.645918270000000000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Prestador."Email"]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          AllowVectorExport = True
          Left = 371.187401570000000000
          Top = 338.834645670000000000
          Width = 346.960659210000000000
          Height = 26.381102362204700000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -7
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            'E-MAIL')
          ParentFont = False
        end
        object Memo91: TfrxMemoView
          AllowVectorExport = True
          Left = 374.417832990000000000
          Top = 346.238249290000000000
          Width = 340.157700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Times New Roman'
          Font.Style = [fsBold]
          Frame.Typ = []
          Frame.Width = 0.500000000000000000
          Memo.UTF8W = (
            '[Tomador."Email"]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryTB_NOTA_SERVICO_TRIB: TFDQuery
    Connection = DMBase.fdconBase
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
    Left = 136
    Top = 232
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
end
