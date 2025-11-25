object DMNotaFiscalDuplicar: TDMNotaFiscalDuplicar
  OldCreateOrder = True
  Height = 538
  Width = 1045
  object fdtrnsNotaFiscal: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 85
    Top = 40
  end
  object fdqryTB_NOTA_FISCAL: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscal
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    ResourceOptions.AssignedValues = [rvDirectExecute]
    UpdateOptions.AssignedValues = [uvUpdateChngFields, uvLockMode, uvRefreshMode, uvCheckRequired, uvCheckReadOnly]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.LockMode = lmOptimistic
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    SQL.Strings = (
      'select *'
      'from tb_nota_fiscal'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   and '
      '      (tb_nota_fiscal.nf_id = :nf_id)'
      '   )')
    Left = 85
    Top = 107
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCALNF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_MODELO: TStringField
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryTB_NOTA_FISCALNF_SUBSERIE: TStringField
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryTB_NOTA_FISCALNF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryTB_NOTA_FISCALNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryTB_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryTB_NOTA_FISCALNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryTB_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryTB_NOTA_FISCALNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryTB_NOTA_FISCALNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryTB_NOTA_FISCALNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCALNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryTB_NOTA_FISCALNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryTB_NOTA_FISCALNF_UF_PLACA: TStringField
      FieldName = 'NF_UF_PLACA'
      Origin = 'NF_UF_PLACA'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryTB_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryTB_NOTA_FISCALNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_ICMS_FRETE: TBCDField
      FieldName = 'NF_ALIQ_ICMS_FRETE'
      Origin = 'NF_ALIQ_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_USUARIO: TIntegerField
      FieldName = 'NF_USUARIO'
      Origin = 'NF_USUARIO'
    end
    object fdqryTB_NOTA_FISCALNF_STATUS: TStringField
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_AVISTA: TBCDField
      FieldName = 'NF_VALOR_RECEBER_AVISTA'
      Origin = 'NF_VALOR_RECEBER_AVISTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBER_APRAZO: TBCDField
      FieldName = 'NF_VALOR_RECEBER_APRAZO'
      Origin = 'NF_VALOR_RECEBER_APRAZO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'NF_VALOR_RECEBIDO_DINHEIRO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_CARTAO'
      Origin = 'NF_VALOR_RECEBIDO_CARTAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE: TBCDField
      FieldName = 'NF_VALOR_RECEBIDO_CHEQUE'
      Origin = 'NF_VALOR_RECEBIDO_CHEQUE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBIDO: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBIDO'
      Origin = 'NF_VALOR_TOTAL_RECEBIDO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'NF_VALOR_TOTAL_RECEBER'
      Origin = 'NF_VALOR_TOTAL_RECEBER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_PIS: TBCDField
      FieldName = 'NF_VALOR_PIS'
      Origin = 'NF_VALOR_PIS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_COFINS: TBCDField
      FieldName = 'NF_VALOR_COFINS'
      Origin = 'NF_VALOR_COFINS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryTB_NOTA_FISCALNF_NFE_REFERENCIADA: TStringField
      FieldName = 'NF_NFE_REFERENCIADA'
      Origin = 'NF_NFE_REFERENCIADA'
      Size = 44
    end
    object fdqryTB_NOTA_FISCALNF_NOTA_FISCAL_IMPORTADA: TIntegerField
      FieldName = 'NF_NOTA_FISCAL_IMPORTADA'
      Origin = 'NF_NOTA_FISCAL_IMPORTADA'
    end
    object fdqryTB_NOTA_FISCALNF_CUSTO_ADICIONAL: TBCDField
      FieldName = 'NF_CUSTO_ADICIONAL'
      Origin = 'NF_CUSTO_ADICIONAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_TOTAL_CUSTO: TBCDField
      FieldName = 'NF_TOTAL_CUSTO'
      Origin = 'NF_TOTAL_CUSTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_CARGA: TIntegerField
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryTB_NOTA_FISCALNF_SELECIONADO: TStringField
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_DADOS_FISCAIS: TBlobField
      FieldName = 'NF_DADOS_FISCAIS'
      Origin = 'NF_DADOS_FISCAIS'
    end
    object fdqryTB_NOTA_FISCALNF_PEDIDO_COMPRA: TIntegerField
      FieldName = 'NF_PEDIDO_COMPRA'
      Origin = 'NF_PEDIDO_COMPRA'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP: TBCDField
      FieldName = 'NF_VALOR_FCP'
      Origin = 'NF_VALOR_FCP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_ORIGEM: TBCDField
      FieldName = 'NF_VALOR_ICMS_UF_ORIGEM'
      Origin = 'NF_VALOR_ICMS_UF_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_UF_DEST: TBCDField
      FieldName = 'NF_VALOR_ICMS_UF_DEST'
      Origin = 'NF_VALOR_ICMS_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_CONTA_DEBITO: TIntegerField
      FieldName = 'NF_CONTA_DEBITO'
      Origin = 'NF_CONTA_DEBITO'
    end
    object fdqryTB_NOTA_FISCALNF_CONTA_CREDITO: TIntegerField
      FieldName = 'NF_CONTA_CREDITO'
      Origin = 'NF_CONTA_CREDITO'
    end
    object fdqryTB_NOTA_FISCALNF_RNTRC: TStringField
      FieldName = 'NF_RNTRC'
      Origin = 'NF_RNTRC'
    end
    object fdqryTB_NOTA_FISCALNF_ALTERAR_DADOS_VOLUME: TStringField
      FieldName = 'NF_ALTERAR_DADOS_VOLUME'
      Origin = 'NF_ALTERAR_DADOS_VOLUME'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_II: TBCDField
      FieldName = 'NF_VALOR_BC_II'
      Origin = 'NF_VALOR_BC_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_II: TBCDField
      FieldName = 'NF_VALOR_II'
      Origin = 'NF_VALOR_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_IMPORTACAO: TStringField
      FieldName = 'NF_IMPORTACAO'
      Origin = 'NF_IMPORTACAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_CARGA_ORDEM: TIntegerField
      FieldName = 'NF_CARGA_ORDEM'
      Origin = 'NF_CARGA_ORDEM'
    end
    object fdqryTB_NOTA_FISCALNF_ALIQ_CRED_ICMS: TBCDField
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_CRED_ICMS: TBCDField
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_ICMS: TBCDField
      FieldName = 'NF_VALOR_FCP_ICMS'
      Origin = 'NF_VALOR_FCP_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST: TBCDField
      FieldName = 'NF_VALOR_FCP_ST'
      Origin = 'NF_VALOR_FCP_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_FCP_ST_RET: TBCDField
      FieldName = 'NF_VALOR_FCP_ST_RET'
      Origin = 'NF_VALOR_FCP_ST_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_REDESPACHO: TIntegerField
      FieldName = 'NF_REDESPACHO'
      Origin = 'NF_REDESPACHO'
    end
    object fdqryTB_NOTA_FISCALNF_TIPO_FRETE_RED: TIntegerField
      FieldName = 'NF_TIPO_FRETE_RED'
      Origin = 'NF_TIPO_FRETE_RED'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IPI_DEVOLV: TBCDField
      FieldName = 'NF_VALOR_IPI_DEVOLV'
      Origin = 'NF_VALOR_IPI_DEVOLV'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_PERC_IPI_DEVOLVIDO: TCurrencyField
      FieldName = 'NF_PERC_IPI_DEVOLVIDO'
      Origin = 'NF_PERC_IPI_DEVOLVIDO'
    end
    object fdqryTB_NOTA_FISCALNF_GRUPO_REPASSE_ICMS: TStringField
      FieldName = 'NF_GRUPO_REPASSE_ICMS'
      Origin = 'NF_GRUPO_REPASSE_ICMS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_ICMS_DESON: TBCDField
      FieldName = 'NF_VALOR_ICMS_DESON'
      Origin = 'NF_VALOR_ICMS_DESON'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_NUMERO_LOTE: TIntegerField
      FieldName = 'NF_NUMERO_LOTE'
      Origin = 'NF_NUMERO_LOTE'
    end
    object fdqryTB_NOTA_FISCALNF_PRE_VENDA: TIntegerField
      FieldName = 'NF_PRE_VENDA'
      Origin = 'NF_PRE_VENDA'
    end
    object fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO: TStringField
      FieldName = 'NF_CLIENTE_AVULSO'
      Origin = 'NF_CLIENTE_AVULSO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO: TStringField
      FieldName = 'NF_AVULSO_RAZAO'
      Origin = 'NF_AVULSO_RAZAO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF: TStringField
      FieldName = 'NF_AVULSO_CNPJ_CPF'
      Origin = 'NF_AVULSO_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_IE_CI: TStringField
      FieldName = 'NF_AVULSO_IE_CI'
      Origin = 'NF_AVULSO_IE_CI'
      Size = 18
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO: TStringField
      FieldName = 'NF_AVULSO_ENDERECO'
      Origin = 'NF_AVULSO_ENDERECO'
      Size = 100
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_COMPLEMENTO: TStringField
      FieldName = 'NF_AVULSO_COMPLEMENTO'
      Origin = 'NF_AVULSO_COMPLEMENTO'
      Size = 80
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO: TStringField
      FieldName = 'NF_AVULSO_NUMERO'
      Origin = 'NF_AVULSO_NUMERO'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO: TStringField
      FieldName = 'NF_AVULSO_BAIRRO'
      Origin = 'NF_AVULSO_BAIRRO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE: TIntegerField
      FieldName = 'NF_AVULSO_COD_CIDADE'
      Origin = 'NF_AVULSO_COD_CIDADE'
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO: TStringField
      FieldName = 'NF_AVULSO_ESTADO'
      Origin = 'NF_AVULSO_ESTADO'
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_CEP: TStringField
      FieldName = 'NF_AVULSO_CEP'
      Origin = 'NF_AVULSO_CEP'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_AVULSO_TELEFONE: TStringField
      FieldName = 'NF_AVULSO_TELEFONE'
      Origin = 'NF_AVULSO_TELEFONE'
    end
    object fdqryTB_NOTA_FISCALNF_VENDEDOR: TIntegerField
      FieldName = 'NF_VENDEDOR'
      Origin = 'NF_VENDEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_REMETENTE: TIntegerField
      FieldName = 'NF_REMETENTE'
      Origin = 'NF_REMETENTE'
    end
    object fdqryTB_NOTA_FISCALNF_DESTINATARIO: TIntegerField
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
    end
    object fdqryTB_NOTA_FISCALNF_EXPEDIDOR: TIntegerField
      FieldName = 'NF_EXPEDIDOR'
      Origin = 'NF_EXPEDIDOR'
    end
    object fdqryTB_NOTA_FISCALNF_RECEBEDOR: TIntegerField
      FieldName = 'NF_RECEBEDOR'
      Origin = 'NF_RECEBEDOR'
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_TROCO: TBCDField
      FieldName = 'NF_VALOR_TROCO'
      Origin = 'NF_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_ORIGEM: TStringField
      FieldName = 'NF_ORIGEM'
      Origin = 'NF_ORIGEM'
      Size = 10
    end
    object fdqryTB_NOTA_FISCALNF_TABELA_PRECO: TIntegerField
      FieldName = 'NF_TABELA_PRECO'
      Origin = 'NF_TABELA_PRECO'
    end
    object fdqryTB_NOTA_FISCALNF_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'NF_FECHAMENTO_CAIXA'
      Origin = 'NF_FECHAMENTO_CAIXA'
    end
    object fdqryTB_NOTA_FISCALNF_ECF: TIntegerField
      FieldName = 'NF_ECF'
      Origin = 'NF_ECF'
    end
    object fdqryTB_NOTA_FISCALNF_SUBSTITUICAO: TIntegerField
      FieldName = 'NF_SUBSTITUICAO'
      Origin = 'NF_SUBSTITUICAO'
    end
    object fdqryTB_NOTA_FISCALNF_XPED: TStringField
      FieldName = 'NF_XPED'
      Origin = 'NF_XPED'
      Size = 60
    end
    object fdqryTB_NOTA_FISCALNF_INTERMEDIADOR: TIntegerField
      FieldName = 'NF_INTERMEDIADOR'
      Origin = 'NF_INTERMEDIADOR'
    end
    object fdqryTB_NOTA_FISCALNF_LOCAL_EMBARQUE: TIntegerField
      FieldName = 'NF_LOCAL_EMBARQUE'
      Origin = 'NF_LOCAL_EMBARQUE'
    end
    object fdqryTB_NOTA_FISCALNF_GERADO: TStringField
      FieldName = 'NF_GERADO'
      Origin = 'NF_GERADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_BC_IRRF: TBCDField
      FieldName = 'NF_VALOR_BC_IRRF'
      Origin = 'NF_VALOR_BC_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_VALOR_IRRF: TBCDField
      FieldName = 'NF_VALOR_IRRF'
      Origin = 'NF_VALOR_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCALNF_NFCE_NAO_EXPORTAR: TStringField
      FieldName = 'NF_NFCE_NAO_EXPORTAR'
      Origin = 'NF_NFCE_NAO_EXPORTAR'
      Size = 1
    end
  end
  object dsTB_NOTA_FISCAL: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL
    Left = 85
    Top = 158
  end
  object fdqryTB_NOTA_FISCAL_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscal
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select *'
      'from tb_nota_fiscal_item'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_sequencia = :nfi_sequencia)'
      '   )')
    Left = 271
    Top = 214
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCAL_ITEMNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_SEQUENCIA: TIntegerField
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_NCM: TStringField
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE: TStringField
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 4
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN: TStringField
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC: TBCDField
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR: TBCDField
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_VALOR: TBCDField
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_CST: TStringField
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_BC: TBCDField
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_ALIQ: TBCDField
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_VALOR: TBCDField
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_CST: TStringField
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_BC: TBCDField
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ: TBCDField
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR: TBCDField
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO: TStringField
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO: TBCDField
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE: TBCDField
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO: TBCDField
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC: TBCDField
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_MVA: TBCDField
      FieldName = 'NFI_ICMS_MVA'
      Origin = 'NFI_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO: TStringField
      FieldName = 'NFI_CALCULA_IMPOSTO'
      Origin = 'NFI_CALCULA_IMPOSTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_BRUTO: TBCDField
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO: TBCDField
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA: TBCDField
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CEST: TStringField
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA: TBCDField
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ALIQ: TBCDField
      FieldName = 'NFI_FCP_ALIQ'
      Origin = 'NFI_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_VALOR: TBCDField
      FieldName = 'NFI_FCP_VALOR'
      Origin = 'NFI_FCP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONFINS_NAT_REC: TStringField
      FieldName = 'NFI_CONFINS_NAT_REC'
      Origin = 'NFI_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PIS_NAT_REC: TStringField
      FieldName = 'NFI_PIS_NAT_REC'
      Origin = 'NFI_PIS_NAT_REC'
      Size = 3
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_IPI_BC: TBCDField
      FieldName = 'NFI_IPI_BC'
      Origin = 'NFI_IPI_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_BC_II: TBCDField
      FieldName = 'NFI_BC_II'
      Origin = 'NFI_BC_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_II: TBCDField
      FieldName = 'NFI_ALIQ_II'
      Origin = 'NFI_ALIQ_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_II: TBCDField
      FieldName = 'NFI_VALOR_II'
      Origin = 'NFI_VALOR_II'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS: TBCDField
      FieldName = 'NFI_DESP_ADUANEIRAS'
      Origin = 'NFI_DESP_ADUANEIRAS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IOF: TBCDField
      FieldName = 'NFI_VALOR_IOF'
      Origin = 'NFI_VALOR_IOF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_SELECIONADO: TStringField
      FieldName = 'NFI_SELECIONADO'
      Origin = 'NFI_SELECIONADO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_FCI: TStringField
      FieldName = 'NFI_CODIGO_FCI'
      Origin = 'NFI_CODIGO_FCI'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'NFI_CONTEUDO_IMPORTACAO'
      Origin = 'NFI_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PEDIDO: TStringField
      FieldName = 'NFI_PEDIDO'
      Origin = 'NFI_PEDIDO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM: TIntegerField
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_BC: TBCDField
      FieldName = 'NFI_FCP_BC'
      Origin = 'NFI_FCP_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC: TBCDField
      FieldName = 'NFI_FCP_ICMS_BC'
      Origin = 'NFI_FCP_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_FCP_ICMS_ALIQ'
      Origin = 'NFI_FCP_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR: TBCDField
      FieldName = 'NFI_FCP_ICMS_VALOR'
      Origin = 'NFI_FCP_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_BC: TBCDField
      FieldName = 'NFI_FCP_ST_BC'
      Origin = 'NFI_FCP_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ: TBCDField
      FieldName = 'NFI_FCP_ST_ALIQ'
      Origin = 'NFI_FCP_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR: TBCDField
      FieldName = 'NFI_FCP_ST_VALOR'
      Origin = 'NFI_FCP_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC: TBCDField
      FieldName = 'NFI_FCP_ST_RET_BC'
      Origin = 'NFI_FCP_ST_RET_BC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField
      FieldName = 'NFI_FCP_ST_RET_ALIQ'
      Origin = 'NFI_FCP_ST_RET_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR: TBCDField
      FieldName = 'NFI_FCP_ST_RET_VALOR'
      Origin = 'NFI_FCP_ST_RET_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PERC_ST: TBCDField
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_TOTAL: TBCDField
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_PERC: TBCDField
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI: TBCDField
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_INF_ADICIONAIS: TStringField
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO: TBCDField
      FieldName = 'NFI_ICMS_SUBSTITUO'
      Origin = 'NFI_ICMS_SUBSTITUO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET: TBCDField
      FieldName = 'NFI_ICMS_ST_BC_RET'
      Origin = 'NFI_ICMS_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR_RET'
      Origin = 'NFI_ICMS_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DESON_VALOR'
      Origin = 'NFI_ICMS_DESON_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_COD_BENEF: TStringField
      FieldName = 'NFI_COD_BENEF'
      Origin = 'NFI_COD_BENEF'
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_MOT_DESON: TIntegerField
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_DIF_ALIQ'
      Origin = 'NFI_ICMS_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP: TBCDField
      FieldName = 'NFI_ICMS_VALOR_OP'
      Origin = 'NFI_ICMS_VALOR_OP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DIF_VALOR'
      Origin = 'NFI_ICMS_DIF_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_STATUS: TStringField
      FieldName = 'NFI_STATUS'
      Origin = 'NFI_STATUS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO: TStringField
      FieldName = 'NFI_PRODUTO_DIGITADO'
      Origin = 'NFI_PRODUTO_DIGITADO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS_RATEADO'
      Origin = 'NFI_VALOR_DESPESAS_RATEADO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO_RATEADO'
      Origin = 'NFI_VALOR_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CUSTO: TBCDField
      FieldName = 'NFI_CUSTO'
      Origin = 'NFI_CUSTO'
      Precision = 18
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_MEDICAMENTO: TStringField
      FieldName = 'NFI_MEDICAMENTO'
      Origin = 'NFI_MEDICAMENTO'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'NFI_PRECO_MAX_CONSUMIDOR'
      Origin = 'NFI_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_CODIGO_ANVISA: TStringField
      FieldName = 'NFI_CODIGO_ANVISA'
      Origin = 'NFI_CODIGO_ANVISA'
      Size = 15
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_NUMERO_LOTE: TStringField
      FieldName = 'NFI_NUMERO_LOTE'
      Origin = 'NFI_NUMERO_LOTE'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DT_FABRICACAO: TDateField
      FieldName = 'NFI_DT_FABRICACAO'
      Origin = 'NFI_DT_FABRICACAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_DT_VALIDADE: TDateField
      FieldName = 'NFI_DT_VALIDADE'
      Origin = 'NFI_DT_VALIDADE'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_COD_AGREGACAO: TIntegerField
      FieldName = 'NFI_COD_AGREGACAO'
      Origin = 'NFI_COD_AGREGACAO'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QUANTIDADE_LOTE: TBCDField
      FieldName = 'NFI_QUANTIDADE_LOTE'
      Origin = 'NFI_QUANTIDADE_LOTE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_FRETE_RAT: TBCDField
      FieldName = 'NFI_VALOR_FRETE_RAT'
      Origin = 'NFI_VALOR_FRETE_RAT'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF: TBCDField
      FieldName = 'NFI_VALOR_BC_IRRF'
      Origin = 'NFI_VALOR_BC_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF: TBCDField
      FieldName = 'NFI_ALIQ_IRRF'
      Origin = 'NFI_ALIQ_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_IRRF: TBCDField
      FieldName = 'NFI_VALOR_IRRF'
      Origin = 'NFI_VALOR_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'NFI_ICMS_ST_MOD_BC'
      Origin = 'NFI_ICMS_ST_MOD_BC'
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_FIXO: TBCDField
      FieldName = 'NFI_ICMS_ST_BC_FIXO'
      Origin = 'NFI_ICMS_ST_BC_FIXO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_RET: TStringField
      FieldName = 'NFI_RET'
      Origin = 'NFI_RET'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_TRIB: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB'
      Origin = 'NFI_QTDE_TRIB'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_QTDE_TRIB_UN: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB_UN'
      Origin = 'NFI_QTDE_TRIB_UN'
      Precision = 18
      Size = 6
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_VALOR_UNIT_TRIB: TFMTBCDField
      FieldName = 'NFI_VALOR_UNIT_TRIB'
      Origin = 'NFI_VALOR_UNIT_TRIB'
      Precision = 18
      Size = 10
    end
    object fdqryTB_NOTA_FISCAL_ITEMNFI_UNIDADE_TRIB: TStringField
      FieldName = 'NFI_UNIDADE_TRIB'
      Origin = 'NFI_UNIDADE_TRIB'
      Size = 6
    end
  end
  object dsTB_NOTA_FISCAL_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_ITEM
    Left = 271
    Top = 265
  end
  object fdqryLISTA_NOTA_FISCAL_ITEM: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscal
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item.*'
      'from tb_nota_fiscal_item'
      'where '
      '   ('
      '      (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)'
      '   and '
      '      (tb_nota_fiscal_item.nfi_nota_fiscal = :nfi_nota_fiscal)'
      '   )')
    Left = 85
    Top = 214
    ParamData = <
      item
        Name = 'NFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_EMPRESA: TIntegerField
      FieldName = 'NFI_EMPRESA'
      Origin = 'NFI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFI_NOTA_FISCAL'
      Origin = 'NFI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA: TIntegerField
      FieldName = 'NFI_SEQUENCIA'
      Origin = 'NFI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO: TIntegerField
      FieldName = 'NFI_PRODUTO'
      Origin = 'NFI_PRODUTO'
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESCRICAO: TStringField
      FieldName = 'NFI_DESCRICAO'
      Origin = 'NFI_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE: TFMTBCDField
      FieldName = 'NFI_QUANTIDADE'
      Origin = 'NFI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNITARIO: TFMTBCDField
      FieldName = 'NFI_VALOR_UNITARIO'
      Origin = 'NFI_VALOR_UNITARIO'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SUB_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_SUB_TOTAL'
      Origin = 'NFI_VALOR_SUB_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO'
      Origin = 'NFI_VALOR_DESCONTO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS'
      Origin = 'NFI_VALOR_DESPESAS'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_TOTAL: TBCDField
      FieldName = 'NFI_VALOR_TOTAL'
      Origin = 'NFI_VALOR_TOTAL'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CFOP: TStringField
      FieldName = 'NFI_CFOP'
      Origin = 'NFI_CFOP'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NCM: TStringField
      FieldName = 'NFI_NCM'
      Origin = 'NFI_NCM'
      Size = 8
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE: TStringField
      FieldName = 'NFI_UNIDADE'
      Origin = 'NFI_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IMPOSTOS: TBCDField
      FieldName = 'NFI_VALOR_IMPOSTOS'
      Origin = 'NFI_VALOR_IMPOSTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_TIPO_PRODUTO: TStringField
      FieldName = 'NFI_TIPO_PRODUTO'
      Origin = 'NFI_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ORIGEM: TStringField
      FieldName = 'NFI_ICMS_ORIGEM'
      Origin = 'NFI_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CSOSN: TStringField
      FieldName = 'NFI_ICMS_CSOSN'
      Origin = 'NFI_ICMS_CSOSN'
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CST: TStringField
      FieldName = 'NFI_ICMS_CST'
      Origin = 'NFI_ICMS_CST'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC: TBCDField
      FieldName = 'NFI_ICMS_BC'
      Origin = 'NFI_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR: TBCDField
      FieldName = 'NFI_ICMS_VALOR'
      Origin = 'NFI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ALIQ'
      Origin = 'NFI_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_CRED_ALIQ'
      Origin = 'NFI_ICMS_CRED_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_CRED_VALOR: TBCDField
      FieldName = 'NFI_ICMS_CRED_VALOR'
      Origin = 'NFI_ICMS_CRED_VALOR'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_BC'
      Origin = 'NFI_ICMS_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR'
      Origin = 'NFI_ICMS_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_ST_ALIQ'
      Origin = 'NFI_ICMS_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_CST: TStringField
      FieldName = 'NFI_IPI_CST'
      Origin = 'NFI_IPI_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_VALOR: TBCDField
      FieldName = 'NFI_IPI_VALOR'
      Origin = 'NFI_IPI_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_ALIQ: TBCDField
      FieldName = 'NFI_IPI_ALIQ'
      Origin = 'NFI_IPI_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_CST: TStringField
      FieldName = 'NFI_PIS_CST'
      Origin = 'NFI_PIS_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_BC: TBCDField
      FieldName = 'NFI_PIS_BC'
      Origin = 'NFI_PIS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_ALIQ: TBCDField
      FieldName = 'NFI_PIS_ALIQ'
      Origin = 'NFI_PIS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_VALOR: TBCDField
      FieldName = 'NFI_PIS_VALOR'
      Origin = 'NFI_PIS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_CST: TStringField
      FieldName = 'NFI_CONFINS_CST'
      Origin = 'NFI_CONFINS_CST'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_BC: TBCDField
      FieldName = 'NFI_CONFINS_BC'
      Origin = 'NFI_CONFINS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_ALIQ: TBCDField
      FieldName = 'NFI_CONFINS_ALIQ'
      Origin = 'NFI_CONFINS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_VALOR: TBCDField
      FieldName = 'NFI_CONFINS_VALOR'
      Origin = 'NFI_CONFINS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_ESTOQUE: TFMTBCDField
      FieldName = 'NFI_QTDE_ESTOQUE'
      Origin = 'NFI_QTDE_ESTOQUE'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FATOR_CONVERSAO: TStringField
      FieldName = 'NFI_FATOR_CONVERSAO'
      Origin = 'NFI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_CONVERSAO: TBCDField
      FieldName = 'NFI_QTDE_CONVERSAO'
      Origin = 'NFI_QTDE_CONVERSAO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE: TBCDField
      FieldName = 'NFI_VALOR_FRETE'
      Origin = 'NFI_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_SEGURO: TBCDField
      FieldName = 'NFI_VALOR_SEGURO'
      Origin = 'NFI_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_RED_BC: TBCDField
      FieldName = 'NFI_ICMS_RED_BC'
      Origin = 'NFI_ICMS_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_MVA: TBCDField
      FieldName = 'NFI_ICMS_MVA'
      Origin = 'NFI_ICMS_MVA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CALCULA_IMPOSTO: TStringField
      FieldName = 'NFI_CALCULA_IMPOSTO'
      Origin = 'NFI_CALCULA_IMPOSTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_RED_BC: TBCDField
      FieldName = 'NFI_ICMS_ST_RED_BC'
      Origin = 'NFI_ICMS_ST_RED_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_BRUTO: TBCDField
      FieldName = 'NFI_PESO_BRUTO'
      Origin = 'NFI_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PESO_LIQUIDO: TBCDField
      FieldName = 'NFI_PESO_LIQUIDO'
      Origin = 'NFI_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_METRAGEM_CUBICA: TBCDField
      FieldName = 'NFI_METRAGEM_CUBICA'
      Origin = 'NFI_METRAGEM_CUBICA'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CEST: TStringField
      FieldName = 'NFI_CEST'
      Origin = 'NFI_CEST'
      Size = 7
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_UF_DEST'
      Origin = 'NFI_ICMS_ALIQ_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_PARTILHA: TBCDField
      FieldName = 'NFI_ICMS_PARTILHA'
      Origin = 'NFI_ICMS_PARTILHA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_DIFAL: TBCDField
      FieldName = 'NFI_ICMS_VALOR_DIFAL'
      Origin = 'NFI_ICMS_VALOR_DIFAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_VALOR_UF_DEST'
      Origin = 'NFI_ICMS_VALOR_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_UF_ORIGEM: TBCDField
      FieldName = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Origin = 'NFI_ICMS_VALOR_UF_ORIGEM'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ALIQ: TBCDField
      FieldName = 'NFI_FCP_ALIQ'
      Origin = 'NFI_FCP_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_VALOR: TBCDField
      FieldName = 'NFI_FCP_VALOR'
      Origin = 'NFI_FCP_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_BC_UF_DEST: TBCDField
      FieldName = 'NFI_ICMS_BC_UF_DEST'
      Origin = 'NFI_ICMS_BC_UF_DEST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ALIQ_INTER: TBCDField
      FieldName = 'NFI_ICMS_ALIQ_INTER'
      Origin = 'NFI_ICMS_ALIQ_INTER'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONFINS_NAT_REC: TStringField
      FieldName = 'NFI_CONFINS_NAT_REC'
      Origin = 'NFI_CONFINS_NAT_REC'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PIS_NAT_REC: TStringField
      FieldName = 'NFI_PIS_NAT_REC'
      Origin = 'NFI_PIS_NAT_REC'
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_IPI_BC: TBCDField
      FieldName = 'NFI_IPI_BC'
      Origin = 'NFI_IPI_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_BC_II: TBCDField
      FieldName = 'NFI_BC_II'
      Origin = 'NFI_BC_II'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ALIQ_II: TBCDField
      FieldName = 'NFI_ALIQ_II'
      Origin = 'NFI_ALIQ_II'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_II: TBCDField
      FieldName = 'NFI_VALOR_II'
      Origin = 'NFI_VALOR_II'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DESP_ADUANEIRAS: TBCDField
      FieldName = 'NFI_DESP_ADUANEIRAS'
      Origin = 'NFI_DESP_ADUANEIRAS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IOF: TBCDField
      FieldName = 'NFI_VALOR_IOF'
      Origin = 'NFI_VALOR_IOF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_SELECIONADO: TStringField
      FieldName = 'NFI_SELECIONADO'
      Origin = 'NFI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_FCI: TStringField
      FieldName = 'NFI_CODIGO_FCI'
      Origin = 'NFI_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CONTEUDO_IMPORTACAO: TBCDField
      FieldName = 'NFI_CONTEUDO_IMPORTACAO'
      Origin = 'NFI_CONTEUDO_IMPORTACAO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO: TStringField
      FieldName = 'NFI_PEDIDO'
      Origin = 'NFI_PEDIDO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PEDIDO_ITEM: TIntegerField
      FieldName = 'NFI_PEDIDO_ITEM'
      Origin = 'NFI_PEDIDO_ITEM'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_BC: TBCDField
      FieldName = 'NFI_FCP_BC'
      Origin = 'NFI_FCP_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_BC: TBCDField
      FieldName = 'NFI_FCP_ICMS_BC'
      Origin = 'NFI_FCP_ICMS_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_ALIQ: TBCDField
      FieldName = 'NFI_FCP_ICMS_ALIQ'
      Origin = 'NFI_FCP_ICMS_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ICMS_VALOR: TBCDField
      FieldName = 'NFI_FCP_ICMS_VALOR'
      Origin = 'NFI_FCP_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_BC: TBCDField
      FieldName = 'NFI_FCP_ST_BC'
      Origin = 'NFI_FCP_ST_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_ALIQ: TBCDField
      FieldName = 'NFI_FCP_ST_ALIQ'
      Origin = 'NFI_FCP_ST_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_VALOR: TBCDField
      FieldName = 'NFI_FCP_ST_VALOR'
      Origin = 'NFI_FCP_ST_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_BC: TBCDField
      FieldName = 'NFI_FCP_ST_RET_BC'
      Origin = 'NFI_FCP_ST_RET_BC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_ALIQ: TBCDField
      FieldName = 'NFI_FCP_ST_RET_ALIQ'
      Origin = 'NFI_FCP_ST_RET_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_FCP_ST_RET_VALOR: TBCDField
      FieldName = 'NFI_FCP_ST_RET_VALOR'
      Origin = 'NFI_FCP_ST_RET_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PERC_ST: TBCDField
      FieldName = 'NFI_PERC_ST'
      Origin = 'NFI_PERC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_TOTAL: TBCDField
      FieldName = 'NFI_DEV_TOTAL'
      Origin = 'NFI_DEV_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_PERC: TBCDField
      FieldName = 'NFI_DEV_PERC'
      Origin = 'NFI_DEV_PERC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DEV_VALOR_IPI: TBCDField
      FieldName = 'NFI_DEV_VALOR_IPI'
      Origin = 'NFI_DEV_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_INF_ADICIONAIS: TStringField
      FieldName = 'NFI_INF_ADICIONAIS'
      Origin = 'NFI_INF_ADICIONAIS'
      Size = 500
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_SUBSTITUO: TBCDField
      FieldName = 'NFI_ICMS_SUBSTITUO'
      Origin = 'NFI_ICMS_SUBSTITUO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_RET: TBCDField
      FieldName = 'NFI_ICMS_ST_BC_RET'
      Origin = 'NFI_ICMS_ST_BC_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_VALOR_RET: TBCDField
      FieldName = 'NFI_ICMS_ST_VALOR_RET'
      Origin = 'NFI_ICMS_ST_VALOR_RET'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DESON_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DESON_VALOR'
      Origin = 'NFI_ICMS_DESON_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_BENEF: TStringField
      FieldName = 'NFI_COD_BENEF'
      Origin = 'NFI_COD_BENEF'
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_MOT_DESON: TIntegerField
      FieldName = 'NFI_MOT_DESON'
      Origin = 'NFI_MOT_DESON'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_ALIQ: TBCDField
      FieldName = 'NFI_ICMS_DIF_ALIQ'
      Origin = 'NFI_ICMS_DIF_ALIQ'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_VALOR_OP: TBCDField
      FieldName = 'NFI_ICMS_VALOR_OP'
      Origin = 'NFI_ICMS_VALOR_OP'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_DIF_VALOR: TBCDField
      FieldName = 'NFI_ICMS_DIF_VALOR'
      Origin = 'NFI_ICMS_DIF_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_STATUS: TStringField
      FieldName = 'NFI_STATUS'
      Origin = 'NFI_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRODUTO_DIGITADO: TStringField
      FieldName = 'NFI_PRODUTO_DIGITADO'
      Origin = 'NFI_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESPESAS_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESPESAS_RATEADO'
      Origin = 'NFI_VALOR_DESPESAS_RATEADO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_DESCONTO_RATEADO: TBCDField
      FieldName = 'NFI_VALOR_DESCONTO_RATEADO'
      Origin = 'NFI_VALOR_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CUSTO: TBCDField
      FieldName = 'NFI_CUSTO'
      Origin = 'NFI_CUSTO'
      Precision = 18
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_MEDICAMENTO: TStringField
      FieldName = 'NFI_MEDICAMENTO'
      Origin = 'NFI_MEDICAMENTO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_PRECO_MAX_CONSUMIDOR: TBCDField
      FieldName = 'NFI_PRECO_MAX_CONSUMIDOR'
      Origin = 'NFI_PRECO_MAX_CONSUMIDOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_CODIGO_ANVISA: TStringField
      FieldName = 'NFI_CODIGO_ANVISA'
      Origin = 'NFI_CODIGO_ANVISA'
      Size = 15
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_NUMERO_LOTE: TStringField
      FieldName = 'NFI_NUMERO_LOTE'
      Origin = 'NFI_NUMERO_LOTE'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DT_FABRICACAO: TDateField
      FieldName = 'NFI_DT_FABRICACAO'
      Origin = 'NFI_DT_FABRICACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_DT_VALIDADE: TDateField
      FieldName = 'NFI_DT_VALIDADE'
      Origin = 'NFI_DT_VALIDADE'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_COD_AGREGACAO: TIntegerField
      FieldName = 'NFI_COD_AGREGACAO'
      Origin = 'NFI_COD_AGREGACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QUANTIDADE_LOTE: TBCDField
      FieldName = 'NFI_QUANTIDADE_LOTE'
      Origin = 'NFI_QUANTIDADE_LOTE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_FRETE_RAT: TBCDField
      FieldName = 'NFI_VALOR_FRETE_RAT'
      Origin = 'NFI_VALOR_FRETE_RAT'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_BC_IRRF: TBCDField
      FieldName = 'NFI_VALOR_BC_IRRF'
      Origin = 'NFI_VALOR_BC_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ALIQ_IRRF: TBCDField
      FieldName = 'NFI_ALIQ_IRRF'
      Origin = 'NFI_ALIQ_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_IRRF: TBCDField
      FieldName = 'NFI_VALOR_IRRF'
      Origin = 'NFI_VALOR_IRRF'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_MOD_BC: TIntegerField
      FieldName = 'NFI_ICMS_ST_MOD_BC'
      Origin = 'NFI_ICMS_ST_MOD_BC'
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_ICMS_ST_BC_FIXO: TBCDField
      FieldName = 'NFI_ICMS_ST_BC_FIXO'
      Origin = 'NFI_ICMS_ST_BC_FIXO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_RET: TStringField
      FieldName = 'NFI_RET'
      Origin = 'NFI_RET'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_TRIB: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB'
      Origin = 'NFI_QTDE_TRIB'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_QTDE_TRIB_UN: TFMTBCDField
      FieldName = 'NFI_QTDE_TRIB_UN'
      Origin = 'NFI_QTDE_TRIB_UN'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_VALOR_UNIT_TRIB: TFMTBCDField
      FieldName = 'NFI_VALOR_UNIT_TRIB'
      Origin = 'NFI_VALOR_UNIT_TRIB'
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_NOTA_FISCAL_ITEMNFI_UNIDADE_TRIB: TStringField
      FieldName = 'NFI_UNIDADE_TRIB'
      Origin = 'NFI_UNIDADE_TRIB'
      Size = 6
    end
  end
  object dsLISTA_NOTA_FISCAL_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_ITEM
    Left = 85
    Top = 265
  end
  object fdqryTB_NOTA_FISCAL_NFE: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscal
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select *'
      'from tb_nota_fiscal_nfe'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe.nfe_empresa = :nfe_empresa)'
      '   and '
      '      (tb_nota_fiscal_nfe.nfe_notafiscal = :nfe_nota_fiscal)'
      '   )')
    Left = 271
    Top = 107
    ParamData = <
      item
        Name = 'NFE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFE_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_FISCAL_NFENFE_EMPRESA: TIntegerField
      FieldName = 'NFE_EMPRESA'
      Origin = 'NFE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_NOTAFISCAL: TIntegerField
      FieldName = 'NFE_NOTAFISCAL'
      Origin = 'NFE_NOTAFISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_STATUS: TStringField
      FieldName = 'NFE_STATUS'
      Origin = 'NFE_STATUS'
      Size = 1
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CHAVE_ACESSO: TStringField
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_AUT: TStringField
      FieldName = 'NFE_PROTOCOLO_AUT'
      Origin = 'NFE_PROTOCOLO_AUT'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_RECIBO: TStringField
      FieldName = 'NFE_RECIBO'
      Origin = 'NFE_RECIBO'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_TRANS: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_TRANS'
      Origin = 'NFE_DATA_HORA_TRANS'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_COD_RETORNO: TIntegerField
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_MSG_RETORNO: TStringField
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_PDF: TStringField
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML: TStringField
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CANC: TStringField
      FieldName = 'NFE_CAMINHO_XML_CANC'
      Origin = 'NFE_CAMINHO_XML_CANC'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_AUT: TStringField
      FieldName = 'NFE_CAMINHO_XML_AUT'
      Origin = 'NFE_CAMINHO_XML_AUT'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CANC: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CANC'
      Origin = 'NFE_DATA_HORA_CANC'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CANC: TStringField
      FieldName = 'NFE_PROTOCOLO_CANC'
      Origin = 'NFE_PROTOCOLO_CANC'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_MOTIVO_CANCELAMENTO: TStringField
      FieldName = 'NFE_MOTIVO_CANCELAMENTO'
      Origin = 'NFE_MOTIVO_CANCELAMENTO'
      Size = 255
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_USUARIO: TIntegerField
      FieldName = 'NFE_USUARIO'
      Origin = 'NFE_USUARIO'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_USUARIO_CANCEL: TIntegerField
      FieldName = 'NFE_USUARIO_CANCEL'
      Origin = 'NFE_USUARIO_CANCEL'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_AMBIENTE: TIntegerField
      FieldName = 'NFE_AMBIENTE'
      Origin = 'NFE_AMBIENTE'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_FORMA_EMISSAO: TIntegerField
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CAMINHO_XML_CCE: TStringField
      FieldName = 'NFE_CAMINHO_XML_CCE'
      Origin = 'NFE_CAMINHO_XML_CCE'
      Size = 200
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_DATA_HORA_CCE: TSQLTimeStampField
      FieldName = 'NFE_DATA_HORA_CCE'
      Origin = 'NFE_DATA_HORA_CCE'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_PROTOCOLO_CCE: TStringField
      FieldName = 'NFE_PROTOCOLO_CCE'
      Origin = 'NFE_PROTOCOLO_CCE'
      Size = 50
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_SEQUENCIA_CCE: TIntegerField
      FieldName = 'NFE_SEQUENCIA_CCE'
      Origin = 'NFE_SEQUENCIA_CCE'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_XML: TBlobField
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_XML_CANC: TBlobField
      FieldName = 'NFE_XML_CANC'
      Origin = 'NFE_XML_CANC'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_XML_CCE: TBlobField
      FieldName = 'NFE_XML_CCE'
      Origin = 'NFE_XML_CCE'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_CNF: TIntegerField
      FieldName = 'NFE_CNF'
      Origin = 'NFE_CNF'
    end
    object fdqryTB_NOTA_FISCAL_NFENFE_LOG: TBlobField
      FieldName = 'NFE_LOG'
      Origin = 'NFE_LOG'
    end
  end
  object dsTB_NOTA_FISCAL_NFE: TDataSource
    DataSet = fdqryTB_NOTA_FISCAL_NFE
    Left = 271
    Top = 158
  end
  object fdqryTB_NF_ITEM_DI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscal
    SQL.Strings = (
      'select *    '
      'from tb_nota_fiscal_item_di'
      'where '
      '   ('
      '      (tb_nota_fiscal_item_di.nfdi_empresa = :nfdi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal_item_di.nfdi_nota_fiscal = :nfdi_nota_fisc' +
        'al)'
      '   and '
      '      (tb_nota_fiscal_item_di.nfdi_item = :nfdi_item)'
      '   )')
    Left = 413
    Top = 108
    ParamData = <
      item
        Name = 'NFDI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'NFDI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end
      item
        Name = 'NFDI_ITEM'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
    object fdqryTB_NF_ITEM_DINFDI_EMPRESA: TIntegerField
      FieldName = 'NFDI_EMPRESA'
      Origin = 'NFDI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NF_ITEM_DINFDI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFDI_NOTA_FISCAL'
      Origin = 'NFDI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NF_ITEM_DINFDI_ITEM: TIntegerField
      FieldName = 'NFDI_ITEM'
      Origin = 'NFDI_ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NF_ITEM_DINFDI_NUMERO: TStringField
      FieldName = 'NFDI_NUMERO'
      Origin = 'NFDI_NUMERO'
      Size = 10
    end
    object fdqryTB_NF_ITEM_DINFDI_DT_DI: TDateField
      FieldName = 'NFDI_DT_DI'
      Origin = 'NFDI_DT_DI'
    end
    object fdqryTB_NF_ITEM_DINFDI_LOCAL_DESEMB: TStringField
      FieldName = 'NFDI_LOCAL_DESEMB'
      Origin = 'NFDI_LOCAL_DESEMB'
      Size = 60
    end
    object fdqryTB_NF_ITEM_DINFDI_UF_DESEMB: TStringField
      FieldName = 'NFDI_UF_DESEMB'
      Origin = 'NFDI_UF_DESEMB'
      Size = 2
    end
    object fdqryTB_NF_ITEM_DINFDI_DT_DESEMB: TDateField
      FieldName = 'NFDI_DT_DESEMB'
      Origin = 'NFDI_DT_DESEMB'
    end
    object fdqryTB_NF_ITEM_DINFDI_VIA_TRANSP: TIntegerField
      FieldName = 'NFDI_VIA_TRANSP'
      Origin = 'NFDI_VIA_TRANSP'
    end
    object fdqryTB_NF_ITEM_DINFDI_VALOR_AFRMM: TBCDField
      FieldName = 'NFDI_VALOR_AFRMM'
      Origin = 'NFDI_VALOR_AFRMM'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NF_ITEM_DINFDI_INTERMEDIO: TIntegerField
      FieldName = 'NFDI_INTERMEDIO'
      Origin = 'NFDI_INTERMEDIO'
    end
    object fdqryTB_NF_ITEM_DINFDI_CNPJ_ADQ: TStringField
      FieldName = 'NFDI_CNPJ_ADQ'
      Origin = 'NFDI_CNPJ_ADQ'
      Size = 14
    end
    object fdqryTB_NF_ITEM_DINFDI_UF_ADQ: TStringField
      FieldName = 'NFDI_UF_ADQ'
      Origin = 'NFDI_UF_ADQ'
      Size = 2
    end
    object fdqryTB_NF_ITEM_DINFDI_EXPORTADOR: TStringField
      FieldName = 'NFDI_EXPORTADOR'
      Origin = 'NFDI_EXPORTADOR'
      Size = 60
    end
    object fdqryTB_NF_ITEM_DINFDI_ADICAO: TIntegerField
      FieldName = 'NFDI_ADICAO'
      Origin = 'NFDI_ADICAO'
    end
    object fdqryTB_NF_ITEM_DINFDI_COD_FABRICANTE: TStringField
      FieldName = 'NFDI_COD_FABRICANTE'
      Origin = 'NFDI_COD_FABRICANTE'
      Size = 60
    end
    object fdqryTB_NF_ITEM_DINFDI_VALOR_DESC: TBCDField
      FieldName = 'NFDI_VALOR_DESC'
      Origin = 'NFDI_VALOR_DESC'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NF_ITEM_DINFDI_DRAWBACK: TStringField
      FieldName = 'NFDI_DRAWBACK'
      Origin = 'NFDI_DRAWBACK'
      Size = 11
    end
  end
  object dsTB_NF_ITEM_DI: TDataSource
    DataSet = fdqryTB_NF_ITEM_DI
    Left = 413
    Top = 159
  end
  object fdqryLISTA_NF_ITEM_DI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscal
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_item_di.nfdi_empresa,'
      '    tb_nota_fiscal_item_di.nfdi_nota_fiscal,'
      '    tb_nota_fiscal_item_di.nfdi_item,'
      '    tb_nota_fiscal_item_di.nfdi_numero,'
      '    tb_nota_fiscal_item_di.nfdi_dt_di,'
      '    tb_nota_fiscal_item_di.nfdi_local_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_uf_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_dt_desemb,'
      '    tb_nota_fiscal_item_di.nfdi_via_transp,'
      '    tb_nota_fiscal_item_di.nfdi_valor_afrmm,'
      '    tb_nota_fiscal_item_di.nfdi_intermedio,'
      '    tb_nota_fiscal_item_di.nfdi_cnpj_adq,'
      '    tb_nota_fiscal_item_di.nfdi_uf_adq,'
      '    tb_nota_fiscal_item_di.nfdi_exportador,'
      '    tb_nota_fiscal_item_di.nfdi_adicao,'
      '    tb_nota_fiscal_item_di.nfdi_cod_fabricante,'
      '    tb_nota_fiscal_item_di.nfdi_valor_desc,'
      '    tb_nota_fiscal_item_di.nfdi_drawback'
      'from tb_nota_fiscal_item_di'
      'where '
      '   ('
      '      (tb_nota_fiscal_item_di.nfdi_empresa = :nfdi_empresa)'
      '   and '
      
        '      (tb_nota_fiscal_item_di.nfdi_nota_fiscal = :nfdi_nota_fisc' +
        'al)'
      '   )')
    Left = 413
    Top = 215
    ParamData = <
      item
        Name = 'NFDI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end
      item
        Name = 'NFDI_NOTA_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
        Value = 10
      end>
    object fdqryLISTA_NF_ITEM_DINFDI_EMPRESA: TIntegerField
      FieldName = 'NFDI_EMPRESA'
      Origin = 'NFDI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NF_ITEM_DINFDI_NOTA_FISCAL: TIntegerField
      FieldName = 'NFDI_NOTA_FISCAL'
      Origin = 'NFDI_NOTA_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NF_ITEM_DINFDI_ITEM: TIntegerField
      FieldName = 'NFDI_ITEM'
      Origin = 'NFDI_ITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NF_ITEM_DINFDI_NUMERO: TStringField
      FieldName = 'NFDI_NUMERO'
      Origin = 'NFDI_NUMERO'
      Size = 10
    end
    object fdqryLISTA_NF_ITEM_DINFDI_DT_DI: TDateField
      FieldName = 'NFDI_DT_DI'
      Origin = 'NFDI_DT_DI'
    end
    object fdqryLISTA_NF_ITEM_DINFDI_LOCAL_DESEMB: TStringField
      FieldName = 'NFDI_LOCAL_DESEMB'
      Origin = 'NFDI_LOCAL_DESEMB'
      Size = 60
    end
    object fdqryLISTA_NF_ITEM_DINFDI_UF_DESEMB: TStringField
      FieldName = 'NFDI_UF_DESEMB'
      Origin = 'NFDI_UF_DESEMB'
      Size = 2
    end
    object fdqryLISTA_NF_ITEM_DINFDI_DT_DESEMB: TDateField
      FieldName = 'NFDI_DT_DESEMB'
      Origin = 'NFDI_DT_DESEMB'
    end
    object fdqryLISTA_NF_ITEM_DINFDI_VIA_TRANSP: TIntegerField
      FieldName = 'NFDI_VIA_TRANSP'
      Origin = 'NFDI_VIA_TRANSP'
    end
    object fdqryLISTA_NF_ITEM_DINFDI_VALOR_AFRMM: TBCDField
      FieldName = 'NFDI_VALOR_AFRMM'
      Origin = 'NFDI_VALOR_AFRMM'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITEM_DINFDI_INTERMEDIO: TIntegerField
      FieldName = 'NFDI_INTERMEDIO'
      Origin = 'NFDI_INTERMEDIO'
    end
    object fdqryLISTA_NF_ITEM_DINFDI_CNPJ_ADQ: TStringField
      FieldName = 'NFDI_CNPJ_ADQ'
      Origin = 'NFDI_CNPJ_ADQ'
      Size = 14
    end
    object fdqryLISTA_NF_ITEM_DINFDI_UF_ADQ: TStringField
      FieldName = 'NFDI_UF_ADQ'
      Origin = 'NFDI_UF_ADQ'
      Size = 2
    end
    object fdqryLISTA_NF_ITEM_DINFDI_EXPORTADOR: TStringField
      FieldName = 'NFDI_EXPORTADOR'
      Origin = 'NFDI_EXPORTADOR'
      Size = 60
    end
    object fdqryLISTA_NF_ITEM_DINFDI_ADICAO: TIntegerField
      FieldName = 'NFDI_ADICAO'
      Origin = 'NFDI_ADICAO'
    end
    object fdqryLISTA_NF_ITEM_DINFDI_COD_FABRICANTE: TStringField
      FieldName = 'NFDI_COD_FABRICANTE'
      Origin = 'NFDI_COD_FABRICANTE'
      Size = 60
    end
    object fdqryLISTA_NF_ITEM_DINFDI_VALOR_DESC: TBCDField
      FieldName = 'NFDI_VALOR_DESC'
      Origin = 'NFDI_VALOR_DESC'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NF_ITEM_DINFDI_DRAWBACK: TStringField
      FieldName = 'NFDI_DRAWBACK'
      Origin = 'NFDI_DRAWBACK'
      Size = 11
    end
  end
  object dsLISTA_NF_ITEM_DI: TDataSource
    DataSet = fdqryLISTA_NF_ITEM_DI
    Left = 413
    Top = 266
  end
  object fdqryLISTA_NOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsNotaFiscal
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_selecionado, '
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_finalidade,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_subserie,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_pedido_venda,'
      '    tb_nota_fiscal.nf_pre_venda,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_cliente,'
      '    tb_nota_fiscal.nf_fornecedor,'
      '    tb_nota_fiscal.nf_volume,'
      '    tb_nota_fiscal.nf_especie,'
      '    tb_nota_fiscal.nf_marca,'
      '    tb_nota_fiscal.nf_numeracao,'
      '    tb_nota_fiscal.nf_peso_liquido,'
      '    tb_nota_fiscal.nf_peso_bruto,'
      '    tb_nota_fiscal.nf_transportador,'
      '    tb_nota_fiscal.nf_placa,'
      '    tb_nota_fiscal.nf_tipo_frete,'
      '    tb_nota_fiscal.nf_forma_pagto,'
      '    tb_nota_fiscal.nf_dados_adicionais,'
      '    tb_nota_fiscal.nf_valor_bc_icms_frete,'
      '    tb_nota_fiscal.nf_valor_icms_frete,'
      '    tb_nota_fiscal.nf_valor_produtos,'
      '    tb_nota_fiscal.nf_valor_bc_icms,'
      '    tb_nota_fiscal.nf_valor_icms,'
      '    tb_nota_fiscal.nf_valor_bc_st,'
      '    tb_nota_fiscal.nf_valor_st,'
      '    tb_nota_fiscal.nf_valor_bc_ipi,'
      '    tb_nota_fiscal.nf_valor_ipi,'
      '    tb_nota_fiscal.nf_valor_despesas,'
      '    tb_nota_fiscal.nf_valor_desconto,'
      '    tb_nota_fiscal.nf_valor_frete,'
      '    tb_nota_fiscal.nf_valor_seguro,'
      '    tb_nota_fiscal.nf_valor_total,'
      '    tb_nota_fiscal.nf_aliq_cred_icms,'
      '    tb_nota_fiscal.nf_valor_cred_icms,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal_nfe.nfe_cod_retorno,'
      '    tb_nota_fiscal_nfe.nfe_caminho_pdf,'
      '    tb_nota_fiscal_nfe.nfe_caminho_xml,'
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,'
      
        '    coalesce(tb_cliente.cli_id, tb_fornecedor.for_id) as nf_cod_' +
        'dest,'
      
        '    case when coalesce(tb_nota_fiscal.nf_cliente_avulso, '#39'N'#39') <>' +
        ' '#39'S'#39' then coalesce('#39'CLI: '#39'||tb_cliente.cli_rsocial_nome, '#39'FOR: '#39 +
        '||tb_fornecedor.for_rsocial_nome)'
      
        '                                                                ' +
        '     else '#39'CLI: '#39' || tb_nota_fiscal.nf_avulso_razao'
      '    end as nf_destinatario,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_estado_cli.est_sigla'
      
        '                                                         when '#39'F' +
        #39' then tb_estado_for.est_sigla'
      
        '                                                         end as ' +
        'nf_uf_estado_destinatario,'
      '    tb_fornecedor.for_rsocial_nome,'
      '    tb_cliente.cli_rsocial_nome,'
      
        '    case tb_natureza_operacao.nop_destinatario_remetente when '#39'C' +
        #39' then tb_cliente.cli_email'
      
        '                                                         when '#39'F' +
        #39' then tb_fornecedor.for_email'
      
        '                                                         end as ' +
        'nf_email_dest,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_natureza_operacao.nop_cfop,'
      '    tb_nota_fiscal.nf_carga,'
      '    tb_natureza_operacao.nop_gera_financeiro'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)   '
      
        '   left outer join tb_cidade tb_cidade_for on (tb_cliente.cli_ci' +
        'dade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      '   '
      '   and'
      '      ('
      '        (tb_natureza_operacao.nop_emitir_receber <> '#39'R'#39')'
      '        or'
      '        (tb_natureza_operacao.nop_emitir_receber is null)'
      '      )'
      '   and '
      '      (tb_nota_fiscal.nf_dt_emissao = :nf_dt_emissao)'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 567
    Top = 110
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NF_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_NOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo '
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_SUBSERIE: TStringField
      DisplayLabel = 'Sub S'#233'rie'
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryLISTA_NOTA_FISCALNF_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryLISTA_NOTA_FISCALNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'C'#243'd.Nat.Op'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_NOTA_FISCALNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqryLISTA_NOTA_FISCALNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqryLISTA_NOTA_FISCALNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqryLISTA_NOTA_FISCALNF_VOLUME: TIntegerField
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqryLISTA_NOTA_FISCALNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCALNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCALNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqryLISTA_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_NOTA_FISCALNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqryLISTA_NOTA_FISCALNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqryLISTA_NOTA_FISCALNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqryLISTA_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqryLISTA_NOTA_FISCALNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      DisplayLabel = 'Valor Mercadorias'
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'NF_DESTINATARIO'
      Origin = 'NF_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALNF_COD_DEST: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Destinat'#225'rio'
      FieldName = 'NF_COD_DEST'
      Origin = 'NF_COD_DEST'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALFOR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FOR_RSOCIAL_NOME'
      Origin = 'FOR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCALNF_UF_ESTADO_DESTINATARIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'NF_UF_ESTADO_DESTINATARIO'
      Origin = 'NF_UF_ESTADO_DESTINATARIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryLISTA_NOTA_FISCALNF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNFE_CAMINHO_PDF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CAMINHO_PDF'
      Origin = 'NFE_CAMINHO_PDF'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caminho XML'
      FieldName = 'NFE_CAMINHO_XML'
      Origin = 'NFE_CAMINHO_XML'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALNF_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNF_EMAIL_DEST: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'e-Mail Destinat'#225'rio'
      FieldName = 'NF_EMAIL_DEST'
      Origin = 'NF_EMAIL_DEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_NOTA_FISCALNOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_NOTA_FISCALNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqryLISTA_NOTA_FISCALNF_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqryLISTA_NOTA_FISCALNFE_XML: TBlobField
      AutoGenerateValue = arDefault
      DisplayLabel = 'XML'
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_ALIQ_CRED_ICMS: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'd. ICMS'
      FieldName = 'NF_ALIQ_CRED_ICMS'
      Origin = 'NF_ALIQ_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNF_VALOR_CRED_ICMS: TBCDField
      DisplayLabel = 'Valor Cr'#233'd. ICMS'
      FieldName = 'NF_VALOR_CRED_ICMS'
      Origin = 'NF_VALOR_CRED_ICMS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCALNFE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_COD_RETORNO'
      Origin = 'NFE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_NOTA_FISCALNF_PRE_VENDA: TIntegerField
      DisplayLabel = 'Pr'#233'-Venda'
      FieldName = 'NF_PRE_VENDA'
      Origin = 'NF_PRE_VENDA'
    end
    object fdqryLISTA_NOTA_FISCALNFE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
  end
  object dsLISTA_NOTA_FISCAL: TDataSource
    DataSet = fdqryLISTA_NOTA_FISCAL
    Left = 567
    Top = 158
  end
end
