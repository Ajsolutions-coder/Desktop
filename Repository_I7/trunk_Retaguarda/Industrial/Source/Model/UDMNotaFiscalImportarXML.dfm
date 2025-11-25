object DMNotaFiscalImportarXML: TDMNotaFiscalImportarXML
  OldCreateOrder = False
  Height = 768
  Width = 912
  object fdmtbLISTAR_XMLS: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 152
    Top = 104
    object fdmtbLISTAR_XMLSXML_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'XML_SELECIONADO'
      Size = 1
    end
    object fdmtbLISTAR_XMLSXML_MODELO: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Modelo'
      FieldName = 'XML_MODELO'
    end
    object fdmtbLISTAR_XMLSXML_SERIE: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'S'#233'rie'
      FieldName = 'XML_SERIE'
    end
    object fdmtbLISTAR_XMLSXML_VALOR_TOTAL: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldName = 'XML_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdmtbLISTAR_XMLSXML_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'XML_CHAVE_ACESSO'
      Size = 44
    end
    object fdmtbLISTAR_XMLSXML_CAMINHO_XML: TStringField
      DisplayLabel = 'Caminho XML'
      FieldName = 'XML_CAMINHO_XML'
      Size = 200
    end
    object fdmtbLISTAR_XMLSXML_DT_SAIDA: TDateField
      DisplayLabel = 'Data Sa'#237'da'
      FieldName = 'XML_DT_SAIDA'
    end
    object fdmtbLISTAR_XMLSXML_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'XML_NUMERO'
    end
    object fdmtbLISTAR_XMLSXML_PESO_BRUTO: TCurrencyField
      FieldName = 'XML_PESO_BRUTO'
    end
    object fdmtbLISTAR_XMLSXML_VOLUME: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'XML_VOLUME'
    end
    object fdmtbLISTAR_XMLSXML_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'XML_XML'
    end
    object fdmtbLISTAR_XMLSXML_TIPO_FRETE: TStringField
      FieldName = 'XML_TIPO_FRETE'
    end
    object fdmtbLISTAR_XMLSEMI_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social '
      FieldName = 'EMI_NOME'
      Size = 100
    end
    object fdmtbLISTAR_XMLSEMI_UF: TStringField
      DisplayLabel = 'MG'
      FieldName = 'EMI_UF'
    end
    object fdmtbLISTAR_XMLSEMI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'EMI_CNPJ_CPF'
    end
    object fdmtbLISTAR_XMLSEMI_FANTASIA: TStringField
      FieldName = 'EMI_FANTASIA'
      Size = 100
    end
    object fdmtbLISTAR_XMLSEMI_IE: TStringField
      FieldName = 'EMI_IE'
      Size = 30
    end
    object fdmtbLISTAR_XMLSEMI_ENDERECO: TStringField
      FieldName = 'EMI_ENDERECO'
      Size = 100
    end
    object fdmtbLISTAR_XMLSEMI_NUMERO: TStringField
      FieldName = 'EMI_NUMERO'
    end
    object fdmtbLISTAR_XMLSEMI_COMPLEMENTO: TStringField
      FieldName = 'EMI_COMPLEMENTO'
      Size = 100
    end
    object fdmtbLISTAR_XMLSEMI_BAIRRO: TStringField
      FieldName = 'EMI_BAIRRO'
      Size = 80
    end
    object fdmtbLISTAR_XMLSEMI_CID_COD_MUNICIPIO: TStringField
      FieldName = 'EMI_CID_COD_MUNICIPIO'
      Size = 10
    end
    object fdmtbLISTAR_XMLSEMI_CEP: TStringField
      FieldName = 'EMI_CEP'
      Size = 8
    end
    object fdmtbLISTAR_XMLSEMI_EMAIL: TStringField
      FieldName = 'EMI_EMAIL'
      Size = 50
    end
    object fdmtbLISTAR_XMLSEMI_TELEFONE: TStringField
      FieldName = 'EMI_TELEFONE'
    end
    object fdmtbLISTAR_XMLSEMI_CID_NOME: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'EMI_CID_NOME'
      Size = 80
    end
    object fdmtbLISTAR_XMLSEMI_CIDADE: TIntegerField
      FieldName = 'EMI_CIDADE'
    end
    object fdmtbLISTAR_XMLSDEST_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'DEST_CNPJ_CPF'
      Size = 14
    end
    object fdmtbLISTAR_XMLSDEST_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social / Nome Destinat'#225'rio'
      FieldName = 'DEST_NOME'
      Size = 100
    end
    object fdmtbLISTAR_XMLSDEST_FANTASIA: TStringField
      FieldName = 'DEST_FANTASIA'
      Size = 100
    end
    object fdmtbLISTAR_XMLSDEST_IE_RG: TStringField
      FieldName = 'DEST_IE_RG'
      Size = 30
    end
    object fdmtbLISTAR_XMLSDEST_ENDERECO: TStringField
      FieldName = 'DEST_ENDERECO'
      Size = 100
    end
    object fdmtbLISTAR_XMLSDEST_NUMERO: TStringField
      FieldName = 'DEST_NUMERO'
    end
    object fdmtbLISTAR_XMLSDEST_COMPLEMENTO: TStringField
      FieldName = 'DEST_COMPLEMENTO'
      Size = 80
    end
    object fdmtbLISTAR_XMLSDEST_BAIRRO: TStringField
      FieldName = 'DEST_BAIRRO'
      Size = 80
    end
    object fdmtbLISTAR_XMLSDEST_CID_COD_MUNICIPIO: TStringField
      DisplayWidth = 10
      FieldName = 'DEST_CID_COD_MUNICIPIO'
      Size = 10
    end
    object fdmtbLISTAR_XMLSDEST_CEP: TStringField
      FieldName = 'DEST_CEP'
      Size = 8
    end
    object fdmtbLISTAR_XMLSDEST_UF: TStringField
      FieldName = 'DEST_UF'
      Size = 2
    end
    object fdmtbLISTAR_XMLSDEST_EMAIL: TStringField
      FieldName = 'DEST_EMAIL'
      Size = 100
    end
    object fdmtbLISTAR_XMLSDEST_TELEFONE: TStringField
      FieldName = 'DEST_TELEFONE'
    end
    object fdmtbLISTAR_XMLSDEST_CIDADE: TIntegerField
      FieldName = 'DEST_CIDADE'
    end
    object fdmtbLISTAR_XMLSDEST_CID_NOME: TStringField
      FieldName = 'DEST_CID_NOME'
      Size = 80
    end
    object fdmtbLISTAR_XMLSPROD_PREDOMINANTE: TStringField
      FieldName = 'PROD_PREDOMINANTE'
      Size = 120
    end
    object fdmtbLISTAR_XMLSXML_NAT_OP: TStringField
      DisplayLabel = 'Natureza Opera'#231#227'o XML'
      FieldName = 'XML_NAT_OP'
      Size = 100
    end
    object fdmtbLISTAR_XMLSNAT_OP: TIntegerField
      DisplayLabel = 'Nat Op'
      FieldName = 'NAT_OP'
    end
    object fdmtbLISTAR_XMLSXML_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'XML_AMBIENTE'
    end
    object fdmtbLISTAR_XMLSXML_PESO_LIQUIDO: TCurrencyField
      FieldName = 'XML_PESO_LIQUIDO'
    end
  end
  object dsLISTAR_XMLS: TDataSource
    DataSet = fdmtbLISTAR_XMLS
    Left = 152
    Top = 168
  end
  object ACBrNFeNota: TACBrNFe
    Configuracoes.Geral.SSLLib = libNone
    Configuracoes.Geral.SSLCryptLib = cryNone
    Configuracoes.Geral.SSLHttpLib = httpNone
    Configuracoes.Geral.SSLXmlSignLib = xsNone
    Configuracoes.Geral.FormatoAlerta = 'TAG:%TAGNIVEL% ID:%ID%/%TAG%(%DESCRICAO%) - %MSG%.'
    Configuracoes.Geral.VersaoQRCode = veqr000
    Configuracoes.Arquivos.OrdenacaoPath = <>
    Configuracoes.WebServices.UF = 'SP'
    Configuracoes.WebServices.AguardarConsultaRet = 0
    Configuracoes.WebServices.QuebradeLinha = '|'
    Configuracoes.RespTec.IdCSRT = 0
    Left = 440
    Top = 24
  end
end
