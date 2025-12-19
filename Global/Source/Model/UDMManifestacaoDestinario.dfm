object DMManifestacaoDestinatario: TDMManifestacaoDestinatario
  Height = 496
  Width = 780
  object fdtrnsManifestacaoDestinatario: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 96
    Top = 40
  end
  object fdqryLISTA_NOTA_DESTINADA: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifestacaoDestinatario
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'SELECT'
      '    nfd.*,'
      '    nf.nf_id AS id_nf_sql'
      'FROM'
      '('
      '    SELECT '
      '        nfd.*,'
      
        '        CAST(SUBSTRING(nfd.nfd_chave_acesso FROM 21 FOR 2) AS IN' +
        'TEGER) AS modelo,'
      
        '        CAST(SUBSTRING(nfd.nfd_chave_acesso FROM 23 FOR 3) AS IN' +
        'TEGER) AS serie,'
      
        '        CAST(SUBSTRING(nfd.nfd_chave_acesso FROM 26 FOR 9) AS IN' +
        'TEGER) AS numero'
      '    FROM tb_nota_fiscal_destinada nfd'
      '    WHERE '
      '        nfd.nfd_empresa = :nfd_empresa'
      '        AND nfd.nfd_confirmacao = '#39'0'#39
      '        AND nfd.nfd_xml_completo = '#39'S'#39
      ') nfd'
      'LEFT JOIN tb_nota_fiscal nf'
      '    ON nf.nf_empresa = nfd.nfd_empresa'
      '    AND nf.nf_entrada_saida = '#39'E'#39
      '    AND nf.nf_dest_cnpj_cpf = nfd.nfd_cnpj_cpf'
      '    AND nf.nf_modelo = nfd.modelo'
      '    AND nf.nf_serie  = nfd.serie'
      '    AND nf.nf_numero = nfd.numero'
      'ORDER BY nfd.nfd_id DESC;'
      '')
    Left = 96
    Top = 104
    ParamData = <
      item
        Name = 'NFD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_NOTA_DESTINADANFD_EMPRESA: TIntegerField
      FieldName = 'NFD_EMPRESA'
      Origin = 'NFD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_DESTINADANFD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NFD_ID'
      Origin = 'NFD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'NFD_CHAVE_ACESSO'
      Origin = 'NFD_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryLISTA_NOTA_DESTINADANFD_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'NFD_CNPJ_CPF'
      Origin = 'NFD_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_NOTA_DESTINADANFD_IE: TStringField
      DisplayLabel = 'Insc. Estadual'
      FieldName = 'NFD_IE'
      Origin = 'NFD_IE'
      Size = 18
    end
    object fdqryLISTA_NOTA_DESTINADANFD_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'NFD_RSOCIAL_NOME'
      Origin = 'NFD_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NFD_DT_EMISSAO'
      Origin = 'NFD_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_TIPO_NF: TStringField
      DisplayLabel = 'Tipo Nota Fiscal'
      FieldName = 'NFD_TIPO_NF'
      Origin = 'NFD_TIPO_NF'
      Size = 1
    end
    object fdqryLISTA_NOTA_DESTINADANFD_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'NFD_VALOR'
      Origin = 'NFD_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DIG_VAL: TStringField
      DisplayLabel = 'Dig. Val'
      FieldName = 'NFD_DIG_VAL'
      Origin = 'NFD_DIG_VAL'
      Size = 50
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DH_RECEBIMENTO: TSQLTimeStampField
      DisplayLabel = 'Data Hora Recebimento'
      FieldName = 'NFD_DH_RECEBIMENTO'
      Origin = 'NFD_DH_RECEBIMENTO'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_SITUACAO_NF: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'NFD_SITUACAO_NF'
      Origin = 'NFD_SITUACAO_NF'
      Size = 1
    end
    object fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO: TStringField
      DisplayLabel = 'Manifesta'#231#227'o'
      FieldName = 'NFD_CONFIRMACAO'
      Origin = 'NFD_CONFIRMACAO'
      Size = 1
    end
    object fdqryLISTA_NOTA_DESTINADANFD_ULTIMO_NSU: TStringField
      DisplayLabel = 'Ultimo NSU'
      FieldName = 'NFD_ULTIMO_NSU'
      Origin = 'NFD_ULTIMO_NSU'
      Size = 40
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DH_RESPOSTA: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Resposta'
      FieldName = 'NFD_DH_RESPOSTA'
      Origin = 'NFD_DH_RESPOSTA'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_PROTOCOLO_CONFIRMACAO: TStringField
      DisplayLabel = 'Protocolo Confirma'#231#227'o'
      FieldName = 'NFD_PROTOCOLO_CONFIRMACAO'
      Origin = 'NFD_PROTOCOLO_CONFIRMACAO'
      Size = 50
    end
    object fdqryLISTA_NOTA_DESTINADANFD_COD_RETORNO: TIntegerField
      DisplayLabel = 'C'#243'd. Retorno'
      FieldName = 'NFD_COD_RETORNO'
      Origin = 'NFD_COD_RETORNO'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_MSG_RETORNO: TStringField
      DisplayLabel = 'Mensagem Retorno'
      FieldName = 'NFD_MSG_RETORNO'
      Origin = 'NFD_MSG_RETORNO'
      Size = 200
    end
    object fdqryLISTA_NOTA_DESTINADANFD_DH_CONFIRMACAO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Confirma'#231#227'o'
      FieldName = 'NFD_DH_CONFIRMACAO'
      Origin = 'NFD_DH_CONFIRMACAO'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_NSU: TStringField
      DisplayLabel = 'NSU'
      FieldName = 'NFD_NSU'
      Origin = 'NFD_NSU'
      Size = 40
    end
    object fdqryLISTA_NOTA_DESTINADANFD_JUSTIFICATIVA: TStringField
      DisplayLabel = 'Justificativa'
      FieldName = 'NFD_JUSTIFICATIVA'
      Origin = 'NFD_JUSTIFICATIVA'
      Size = 255
    end
    object fdqryLISTA_NOTA_DESTINADANFD_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'NFD_XML'
      Origin = 'NFD_XML'
    end
    object fdqryLISTA_NOTA_DESTINADANFD_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'd. NF Entrada'
      FieldName = 'NFD_NOTA_FISCAL'
      Origin = 'NFD_NOTA_FISCAL'
    end
    object fdqryLISTA_NOTA_DESTINADANUMERO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryLISTA_NOTA_DESTINADAMODELO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Modelo'
      FieldName = 'MODELO'
      Origin = 'MODELO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_DESTINADASERIE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      Origin = 'SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_DESTINADANFD_XML_COMPLETO: TStringField
      DisplayLabel = 'XML Completo'
      FieldName = 'NFD_XML_COMPLETO'
      Origin = 'NFD_XML_COMPLETO'
      Size = 1
    end
    object fdqryLISTA_NOTA_DESTINADAID_NF_SQL: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'ID NF Entrada Manual'
      FieldName = 'ID_NF_SQL'
      Origin = 'NF_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_DESTINADANFD_SELECIONADO: TStringField
      FieldName = 'NFD_SELECIONADO'
      Origin = 'NFD_SELECIONADO'
      Size = 1
    end
  end
  object dsLISTA_NOTA_DESTINADA: TDataSource
    DataSet = fdqryLISTA_NOTA_DESTINADA
    Left = 96
    Top = 160
  end
  object ACBrNFeNota: TACBrNFe
    Configuracoes.Geral.SSLLib = libNone
    Configuracoes.Geral.SSLCryptLib = cryNone
    Configuracoes.Geral.SSLHttpLib = httpNone
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.VersaoDF = ve200
    Configuracoes.Geral.VersaoQRCode = veqr000
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'MG'
    Configuracoes.WebServices.AguardarConsultaRet = 15000
    Configuracoes.WebServices.AjustaAguardaConsultaRet = True
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    Left = 264
    Top = 32
  end
end
