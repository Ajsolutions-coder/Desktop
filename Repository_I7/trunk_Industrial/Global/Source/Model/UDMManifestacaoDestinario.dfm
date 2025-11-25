object DMManifestacaoDestinatario: TDMManifestacaoDestinatario
  OldCreateOrder = False
  Height = 496
  Width = 780
  object fdtrnsManifestacaoDestinatario: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 96
    Top = 40
  end
  object fdqryLISTA_NOTA_DESTINADA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsManifestacaoDestinatario
    SQL.Strings = (
      'select'
      '    tb_nota_fiscal_destinada.nfd_id,'
      '    tb_nota_fiscal_destinada.nfd_empresa,'
      '    tb_nota_fiscal_destinada.nfd_chave_acesso,'
      '    tb_nota_fiscal_destinada.nfd_cnpj_cpf,'
      '    tb_nota_fiscal_destinada.nfd_ie,'
      '    tb_nota_fiscal_destinada.nfd_rsocial_nome,'
      '    tb_nota_fiscal_destinada.nfd_dt_emissao,'
      '    tb_nota_fiscal_destinada.nfd_tipo_nf,'
      '    tb_nota_fiscal_destinada.nfd_valor,'
      '    tb_nota_fiscal_destinada.nfd_dig_val,'
      '    tb_nota_fiscal_destinada.nfd_dh_recebimento,'
      '    tb_nota_fiscal_destinada.nfd_situacao_nf,'
      '    tb_nota_fiscal_destinada.nfd_confirmacao,'
      '    tb_nota_fiscal_destinada.nfd_ultimo_nsu,'
      '    tb_nota_fiscal_destinada.nfd_nsu,'
      '    tb_nota_fiscal_destinada.nfd_dh_resposta,'
      '    tb_nota_fiscal_destinada.nfd_protocolo_confirmacao,'
      '    tb_nota_fiscal_destinada.nfd_cod_retorno,'
      '    tb_nota_fiscal_destinada.nfd_msg_retorno,'
      '    tb_nota_fiscal_destinada.nfd_dh_confirmacao,'
      '    tb_nota_fiscal_destinada.nfd_justificativa,'
      
        '    cast((substring(tb_nota_fiscal_destinada.nfd_chave_acesso fr' +
        'om 21 for 2)) as integer) as modelo,'
      
        '    cast((substring(tb_nota_fiscal_destinada.nfd_chave_acesso fr' +
        'om 23 for 3)) as integer) as serie,'
      
        '    cast((substring(tb_nota_fiscal_destinada.nfd_chave_acesso fr' +
        'om 26 for 9)) as integer) as numero'
      'from tb_nota_fiscal_destinada'
      'where '
      '   ('
      '      (tb_nota_fiscal_destinada.nfd_empresa = :nfd_empresa)'
      '   and'
      
        '      trim(tb_nota_fiscal_destinada.nfd_chave_acesso) similar to' +
        ' '#39'[0-9]{44}'#39
      '   )'
      'order by tb_nota_fiscal_destinada.nfd_id desc')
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
      DisplayWidth = 47
      FieldName = 'NFD_CHAVE_ACESSO'
      Origin = 'NFD_CHAVE_ACESSO'
      EditMask = '#### #### #### #### #### #### #### #### #### #### ####;0'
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
    object fdqryLISTA_NOTA_DESTINADANUMERO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero NF-e'
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_NOTA_DESTINADA: TDataSource
    DataSet = fdqryLISTA_NOTA_DESTINADA
    Left = 96
    Top = 160
  end
end
