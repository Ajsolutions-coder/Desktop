object DMConhecimentoTransp: TDMConhecimentoTransp
  OldCreateOrder = False
  Height = 456
  Width = 981
  object fdtrnsConhecimentoTransp: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 101
    Top = 24
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp.cte_empresa,'
      '    tb_conhecimento_transp.cte_id,'
      '    tb_conhecimento_transp.cte_status,'
      '    tb_conhecimento_transp.cte_modelo,'
      '    tb_conhecimento_transp.cte_serie,'
      '    tb_conhecimento_transp.cte_numero,'
      '    tb_conhecimento_transp.cte_natureza_operacao,'
      '    tb_conhecimento_transp.cte_desc_nat_op,'
      '    tb_conhecimento_transp.cte_cfop,'
      '    tb_conhecimento_transp.cte_dt_emissao,'
      '    tb_conhecimento_transp.cte_dt_lancamento,'
      '    tb_conhecimento_transp.cte_tipo,'
      '    tb_conhecimento_transp.cte_modalidade,'
      '    tb_conhecimento_transp.cte_remetente,'
      '    tb_conhecimento_transp.cte_destinatario,'
      '    tb_conhecimento_transp.cte_expedidor,'
      '    tb_conhecimento_transp.cte_recebedor,'
      '    tb_conhecimento_transp.cte_ind_tomador,'
      '    tb_conhecimento_transp.cte_tomardor,'
      '    tb_conhecimento_transp.cte_ind_lotacao,'
      '    tb_conhecimento_transp.cte_tipo_serv,'
      '    tb_conhecimento_transp.cte_cidade_emit,'
      '    tb_conhecimento_transp.cte_cod_mun_emit,'
      '    tb_conhecimento_transp.cte_desc_cidade_emit,'
      '    tb_conhecimento_transp.cte_uf_emit,'
      '    tb_conhecimento_transp.cte_cidade_orig,'
      '    tb_conhecimento_transp.cte_cod_mun_orig,'
      '    tb_conhecimento_transp.cte_desc_cidade_orig,'
      '    tb_conhecimento_transp.cte_uf_orig,'
      '    tb_conhecimento_transp.cte_cidade_dest,'
      '    tb_conhecimento_transp.cte_cod_mun_dest,'
      '    tb_conhecimento_transp.cte_desc_cidade_dest,'
      '    tb_conhecimento_transp.cte_uf_dest,'
      '    tb_conhecimento_transp.cte_retira,'
      '    tb_conhecimento_transp.cte_emitir_receber,'
      '    tb_conhecimento_transp.cte_veiculo,'
      '    tb_conhecimento_transp.cte_rntrc,'
      '    tb_conhecimento_transp.cte_observacao,'
      '    tb_conhecimento_transp.cte_valor_carga,'
      '    tb_conhecimento_transp.cte_valor_total,'
      '    tb_conhecimento_transp.cte_valor_receber,'
      '    tb_conhecimento_transp.cte_icms_cst,'
      '    tb_conhecimento_transp.cte_icms_bc,'
      '    tb_conhecimento_transp.cte_icms_aliq,'
      '    tb_conhecimento_transp.cte_icms_valor,'
      '    tb_conhecimento_transp.cte_icms_red_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_valor,'
      '    tb_conhecimento_transp.cte_icms_bc_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_inter,'
      '    tb_conhecimento_transp.cte_icms_partilha,'
      '    tb_conhecimento_transp.cte_icms_valor_dest,'
      '    tb_conhecimento_transp.cte_icms_valor_origem,'
      '    tb_conhecimento_transp.cte_icms_valor_difal,'
      '    tb_conhecimento_transp.cte_fcp_aliq,'
      '    tb_conhecimento_transp.cte_fcp_valor,'
      '    tb_conhecimento_transp.cte_prod_pred,'
      '    tb_conhecimento_transp.cte_out_cat,'
      '    tb_conhecimento_transp_cte.cte_xml,'
      '    tb_conhecimento_transp_cte.cte_chave_acesso,'
      '    tb_conhecimento_transp_cte.cte_cod_retorno,'
      '    tb_conhecimento_transp_cte.cte_msg_retorno,'
      '    tb_conhecimento_transp_cte.cte_forma_emissao,'
      '    tb_conhecimento_transp.cte_selecionado,'
      '    tb_conhecimento_transp.cte_carga,'
      '    tb_conhecimento_transp.cte_carga_ordem,'
      '    tb_cliente.cli_rsocial_nome,'
      '    remetente.ctp_nome as rem_nome,'
      '    destinatario.ctp_nome as dest_nome'
      'from tb_conhecimento_transp'
      
        '   left outer join tb_conhecimento_transp_cte on (tb_conheciment' +
        'o_transp.cte_empresa = tb_conhecimento_transp_cte.cte_empresa) a' +
        'nd (tb_conhecimento_transp.cte_id = tb_conhecimento_transp_cte.c' +
        'te_conhec_transp)'
      
        '   left outer join tb_cliente on (tb_conhecimento_transp.cte_emp' +
        'resa = tb_cliente.cli_empresa) and (tb_conhecimento_transp.cte_t' +
        'omardor = tb_cliente.cli_id)'
      
        '   left outer join tb_conhecimento_transp_pessoas remetente on (' +
        'tb_conhecimento_transp.cte_remetente = remetente.ctp_id)'
      
        '   left outer join tb_conhecimento_transp_pessoas destinatario o' +
        'n (tb_conhecimento_transp.cte_destinatario = destinatario.ctp_id' +
        ')'
      'where '
      '   ('
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '    and'
      '      (tb_conhecimento_transp.cte_dt_emissao = :cte_dt_emissao)'
      '   )'
      'order by tb_conhecimento_transp.cte_id desc')
    Left = 101
    Top = 96
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTE_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_EMPRESA: TIntegerField
      FieldName = 'CTE_EMPRESA'
      Origin = 'CTE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTE_ID'
      Origin = 'CTE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CTE_DT_EMISSAO'
      Origin = 'CTE_DT_EMISSAO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'CTE_DT_LANCAMENTO'
      Origin = 'CTE_DT_LANCAMENTO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'CTE_TIPO'
      Origin = 'CTE_TIPO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_MODALIDADE: TIntegerField
      DisplayLabel = 'Modalidade'
      FieldName = 'CTE_MODALIDADE'
      Origin = 'CTE_MODALIDADE'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_REMETENTE: TIntegerField
      DisplayLabel = 'Remetente'
      FieldName = 'CTE_REMETENTE'
      Origin = 'CTE_REMETENTE'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_DESTINATARIO: TIntegerField
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'CTE_DESTINATARIO'
      Origin = 'CTE_DESTINATARIO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_IND_TOMADOR: TIntegerField
      DisplayLabel = 'Ind. Tomador'
      FieldName = 'CTE_IND_TOMADOR'
      Origin = 'CTE_IND_TOMADOR'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_TOMARDOR: TIntegerField
      DisplayLabel = 'Tomador'
      FieldName = 'CTE_TOMARDOR'
      Origin = 'CTE_TOMARDOR'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_IND_LOTACAO: TIntegerField
      DisplayLabel = 'Ind. Lota'#231#227'o'
      FieldName = 'CTE_IND_LOTACAO'
      Origin = 'CTE_IND_LOTACAO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_TIPO_SERV: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'CTE_TIPO_SERV'
      Origin = 'CTE_TIPO_SERV'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT: TIntegerField
      DisplayLabel = 'Cidade Emitente'
      FieldName = 'CTE_CIDADE_EMIT'
      Origin = 'CTE_CIDADE_EMIT'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_COD_MUN_EMIT: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Emitente'
      FieldName = 'CTE_COD_MUN_EMIT'
      Origin = 'CTE_COD_MUN_EMIT'
      Size = 10
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_EMIT: TStringField
      DisplayLabel = 'Nome Cidade Emitente'
      FieldName = 'CTE_DESC_CIDADE_EMIT'
      Origin = 'CTE_DESC_CIDADE_EMIT'
      Size = 60
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_UF_EMIT: TStringField
      DisplayLabel = 'UF Emitente'
      FieldName = 'CTE_UF_EMIT'
      Origin = 'CTE_UF_EMIT'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG: TIntegerField
      DisplayLabel = 'Cidade Inicio '
      FieldName = 'CTE_CIDADE_ORIG'
      Origin = 'CTE_CIDADE_ORIG'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_COD_MUN_ORIG: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Inicio'
      FieldName = 'CTE_COD_MUN_ORIG'
      Origin = 'CTE_COD_MUN_ORIG'
      Size = 10
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_ORIG: TStringField
      DisplayLabel = 'Nome Cidade Inicio '
      FieldName = 'CTE_DESC_CIDADE_ORIG'
      Origin = 'CTE_DESC_CIDADE_ORIG'
      Size = 60
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_UF_ORIG: TStringField
      DisplayLabel = 'UF Inicio '
      FieldName = 'CTE_UF_ORIG'
      Origin = 'CTE_UF_ORIG'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CIDADE_DEST: TIntegerField
      DisplayLabel = 'Cidade Destino'
      FieldName = 'CTE_CIDADE_DEST'
      Origin = 'CTE_CIDADE_DEST'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_COD_MUN_DEST: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Destino'
      FieldName = 'CTE_COD_MUN_DEST'
      Origin = 'CTE_COD_MUN_DEST'
      Size = 10
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_DEST: TStringField
      DisplayLabel = 'Nome Cidade Destino'
      FieldName = 'CTE_DESC_CIDADE_DEST'
      Origin = 'CTE_DESC_CIDADE_DEST'
      Size = 60
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_UF_DEST: TStringField
      DisplayLabel = 'UF Destino'
      FieldName = 'CTE_UF_DEST'
      Origin = 'CTE_UF_DEST'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_RETIRA: TIntegerField
      DisplayLabel = 'Retira'
      FieldName = 'CTE_RETIRA'
      Origin = 'CTE_RETIRA'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza de Opera'#231#227'o'
      FieldName = 'CTE_NATUREZA_OPERACAO'
      Origin = 'CTE_NATUREZA_OPERACAO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'CTE_CFOP'
      Origin = 'CTE_CFOP'
      Size = 4
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_DESC_NAT_OP: TStringField
      DisplayLabel = 'Descric'#227'o Natureza Opera'#231#227'o'
      FieldName = 'CTE_DESC_NAT_OP'
      Origin = 'CTE_DESC_NAT_OP'
      Size = 100
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_EXPEDIDOR: TIntegerField
      DisplayLabel = 'Expedidor'
      FieldName = 'CTE_EXPEDIDOR'
      Origin = 'CTE_EXPEDIDOR'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_RECEBEDOR: TIntegerField
      DisplayLabel = 'Recebedor'
      FieldName = 'CTE_RECEBEDOR'
      Origin = 'CTE_RECEBEDOR'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'CTE_EMITIR_RECEBER'
      Origin = 'CTE_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_VEICULO: TIntegerField
      DisplayLabel = 'Ve'#237'culo'
      FieldName = 'CTE_VEICULO'
      Origin = 'CTE_VEICULO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'CTE_RNTRC'
      Origin = 'CTE_RNTRC'
      Size = 8
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CTE_OBSERVACAO'
      Origin = 'CTE_OBSERVACAO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_VALOR_CARGA: TBCDField
      DisplayLabel = 'Valor Carga'
      FieldName = 'CTE_VALOR_CARGA'
      Origin = 'CTE_VALOR_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CTE_VALOR_TOTAL'
      Origin = 'CTE_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_VALOR_RECEBER: TBCDField
      DisplayLabel = 'Valor Receber'
      FieldName = 'CTE_VALOR_RECEBER'
      Origin = 'CTE_VALOR_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_CST: TStringField
      DisplayLabel = 'ICMS CST'
      FieldName = 'CTE_ICMS_CST'
      Origin = 'CTE_ICMS_CST'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_BC: TBCDField
      DisplayLabel = 'BC ICMS'
      FieldName = 'CTE_ICMS_BC'
      Origin = 'CTE_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'CTE_ICMS_ALIQ'
      Origin = 'CTE_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'CTE_ICMS_VALOR'
      Origin = 'CTE_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_RED_ALIQ: TBCDField
      DisplayLabel = 'Red. ICMS'
      FieldName = 'CTE_ICMS_RED_ALIQ'
      Origin = 'CTE_ICMS_RED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'd. ICMS'
      FieldName = 'CTE_ICMS_CRED_ALIQ'
      Origin = 'CTE_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'd. ICMS'
      FieldName = 'CTE_ICMS_CRED_VALOR'
      Origin = 'CTE_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_BC_DEST: TBCDField
      DisplayLabel = 'BC UF Dest.'
      FieldName = 'CTE_ICMS_BC_DEST'
      Origin = 'CTE_ICMS_BC_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_DEST: TBCDField
      DisplayLabel = 'Aliq. UF Dest.'
      FieldName = 'CTE_ICMS_ALIQ_DEST'
      Origin = 'CTE_ICMS_ALIQ_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. InterEstadual'
      FieldName = 'CTE_ICMS_ALIQ_INTER'
      Origin = 'CTE_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'Part. ICMS'
      FieldName = 'CTE_ICMS_PARTILHA'
      Origin = 'CTE_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Dest'
      FieldName = 'CTE_ICMS_VALOR_DEST'
      Origin = 'CTE_ICMS_VALOR_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'CTE_ICMS_VALOR_ORIGEM'
      Origin = 'CTE_ICMS_VALOR_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'CTE_ICMS_VALOR_DIFAL'
      Origin = 'CTE_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_FCP_ALIQ: TBCDField
      DisplayLabel = 'Aliq. FCP'
      FieldName = 'CTE_FCP_ALIQ'
      Origin = 'CTE_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'CTE_FCP_VALOR'
      Origin = 'CTE_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_PROD_PRED: TStringField
      DisplayLabel = 'Produto Predominante'
      FieldName = 'CTE_PROD_PRED'
      Origin = 'CTE_PROD_PRED'
      Size = 60
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_OUT_CAT: TStringField
      DisplayLabel = 'Outras Caracter'#237'sticas'
      FieldName = 'CTE_OUT_CAT'
      Origin = 'CTE_OUT_CAT'
      Size = 30
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'CTE_CHAVE_ACESSO'
      Origin = 'CTE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_COD_RETORNO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cod. Retorno'
      FieldName = 'CTE_COD_RETORNO'
      Origin = 'CTE_COD_RETORNO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Msg. Retorno'
      FieldName = 'CTE_MSG_RETORNO'
      Origin = 'CTE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'CTE_FORMA_EMISSAO'
      Origin = 'CTE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Tomador Servi'#231'o'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPREM_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Remetente'
      FieldName = 'REM_NOME'
      Origin = 'CTP_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPDEST_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Destinat'#225'rio'
      FieldName = 'DEST_NOME'
      Origin = 'CTP_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'CTE_SELECIONADO'
      Origin = 'CTE_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_XML: TBlobField
      AutoGenerateValue = arDefault
      DisplayLabel = 'XML'
      FieldName = 'CTE_XML'
      Origin = 'CTE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'CTE_CARGA'
      Origin = 'CTE_CARGA'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSPCTE_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'CTE_CARGA_ORDEM'
      Origin = 'CTE_CARGA_ORDEM'
    end
  end
  object dsLISTA_CONHECIMENTO_TRANSPORTE: TDataSource
    DataSet = fdqryLISTA_CONHECIMENTO_TRANSP
    Left = 101
    Top = 144
  end
  object fdqryTB_CONHECIMENTO_TRANSP: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp.cte_empresa,'
      '    tb_conhecimento_transp.cte_id,'
      '    tb_conhecimento_transp.cte_status,'
      '    tb_conhecimento_transp.cte_emitir_receber,'
      '    tb_conhecimento_transp.cte_modelo,'
      '    tb_conhecimento_transp.cte_serie,'
      '    tb_conhecimento_transp.cte_numero,'
      '    tb_conhecimento_transp.cte_natureza_operacao,'
      '    tb_conhecimento_transp.cte_desc_nat_op,'
      '    tb_conhecimento_transp.cte_cfop,'
      '    tb_conhecimento_transp.cte_dt_emissao,'
      '    tb_conhecimento_transp.cte_dt_lancamento,'
      '    tb_conhecimento_transp.cte_tipo,'
      '    tb_conhecimento_transp.cte_modalidade,'
      '    tb_conhecimento_transp.cte_remetente,'
      '    tb_conhecimento_transp.cte_destinatario,'
      '    tb_conhecimento_transp.cte_expedidor,'
      '    tb_conhecimento_transp.cte_recebedor,'
      '    tb_conhecimento_transp.cte_ind_tomador,'
      '    tb_conhecimento_transp.cte_tomardor,'
      '    tb_conhecimento_transp.cte_ind_lotacao,'
      '    tb_conhecimento_transp.cte_tipo_serv,'
      '    tb_conhecimento_transp.cte_cidade_emit,'
      '    tb_conhecimento_transp.cte_cod_mun_emit,'
      '    tb_conhecimento_transp.cte_desc_cidade_emit,'
      '    tb_conhecimento_transp.cte_uf_emit,'
      '    tb_conhecimento_transp.cte_cidade_orig,'
      '    tb_conhecimento_transp.cte_cod_mun_orig,'
      '    tb_conhecimento_transp.cte_desc_cidade_orig,'
      '    tb_conhecimento_transp.cte_uf_orig,'
      '    tb_conhecimento_transp.cte_cidade_dest,'
      '    tb_conhecimento_transp.cte_cod_mun_dest,'
      '    tb_conhecimento_transp.cte_desc_cidade_dest,'
      '    tb_conhecimento_transp.cte_uf_dest,'
      '    tb_conhecimento_transp.cte_retira,'
      '    tb_conhecimento_transp.cte_detalhe_retira,'
      '    tb_conhecimento_transp.cte_observacao,'
      '    tb_conhecimento_transp.cte_valor_carga,'
      '    tb_conhecimento_transp.cte_valor_total,'
      '    tb_conhecimento_transp.cte_valor_receber,'
      '    tb_conhecimento_transp.cte_icms_cst,'
      '    tb_conhecimento_transp.cte_icms_bc,'
      '    tb_conhecimento_transp.cte_icms_aliq,'
      '    tb_conhecimento_transp.cte_icms_valor,'
      '    tb_conhecimento_transp.cte_icms_red_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_aliq,'
      '    tb_conhecimento_transp.cte_icms_cred_valor,'
      '    tb_conhecimento_transp.cte_icms_bc_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_dest,'
      '    tb_conhecimento_transp.cte_icms_aliq_inter,'
      '    tb_conhecimento_transp.cte_icms_partilha,'
      '    tb_conhecimento_transp.cte_icms_valor_difal,'
      '    tb_conhecimento_transp.cte_icms_valor_dest,'
      '    tb_conhecimento_transp.cte_icms_valor_origem,'
      '    tb_conhecimento_transp.cte_fcp_aliq,'
      '    tb_conhecimento_transp.cte_fcp_valor,'
      '    tb_conhecimento_transp.cte_rntrc,'
      '    tb_conhecimento_transp.cte_veiculo,'
      '    tb_conhecimento_transp.cte_prod_pred,'
      '    tb_conhecimento_transp.cte_out_cat,'
      '    tb_conhecimento_transp.cte_carga,'
      '    tb_conhecimento_transp.cte_carga_ordem,'
      '    tb_conhecimento_transp.cte_seguradora,'
      '    tb_conhecimento_transp.cte_seg_nome,'
      '    tb_conhecimento_transp.cte_seg_cnpj,'
      '    tb_conhecimento_transp.cte_seg_apolice,'
      '    tb_conhecimento_transp.cte_seg_averbacao,'
      '    tb_conhecimento_transp.cte_seg_resp'
      'from tb_conhecimento_transp'
      'where '
      '   ('
      '      (tb_conhecimento_transp.cte_empresa = :cte_empresa)'
      '   and '
      '      (tb_conhecimento_transp.cte_id = :cte_id)'
      '   )')
    Left = 317
    Top = 96
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONHECIMENTO_TRANSPCTE_EMPRESA: TIntegerField
      FieldName = 'CTE_EMPRESA'
      Origin = 'CTE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CTE_ID'
      Origin = 'CTE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'CTE_MODELO'
      Origin = 'CTE_MODELO'
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTE_SERIE'
      Origin = 'CTE_SERIE'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTE_NUMERO'
      Origin = 'CTE_NUMERO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'CTE_DT_EMISSAO'
      Origin = 'CTE_DT_EMISSAO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'CTE_DT_LANCAMENTO'
      Origin = 'CTE_DT_LANCAMENTO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_TIPO: TIntegerField
      DisplayLabel = 'Tipo'
      FieldName = 'CTE_TIPO'
      Origin = 'CTE_TIPO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_MODALIDADE: TIntegerField
      DisplayLabel = 'Modalidade'
      FieldName = 'CTE_MODALIDADE'
      Origin = 'CTE_MODALIDADE'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_REMETENTE: TIntegerField
      DisplayLabel = 'Remetente'
      FieldName = 'CTE_REMETENTE'
      Origin = 'CTE_REMETENTE'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_DESTINATARIO: TIntegerField
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'CTE_DESTINATARIO'
      Origin = 'CTE_DESTINATARIO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_IND_TOMADOR: TIntegerField
      DisplayLabel = 'Ind. Tomador'
      FieldName = 'CTE_IND_TOMADOR'
      Origin = 'CTE_IND_TOMADOR'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_TOMARDOR: TIntegerField
      DisplayLabel = 'Tomador'
      FieldName = 'CTE_TOMARDOR'
      Origin = 'CTE_TOMARDOR'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_IND_LOTACAO: TIntegerField
      DisplayLabel = 'Ind. Lota'#231#227'o'
      FieldName = 'CTE_IND_LOTACAO'
      Origin = 'CTE_IND_LOTACAO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_TIPO_SERV: TIntegerField
      DisplayLabel = 'Tipo Servi'#231'o'
      FieldName = 'CTE_TIPO_SERV'
      Origin = 'CTE_TIPO_SERV'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_EMIT: TIntegerField
      DisplayLabel = 'Cidade Emitente'
      FieldName = 'CTE_CIDADE_EMIT'
      Origin = 'CTE_CIDADE_EMIT'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_EMIT: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Emitente'
      FieldName = 'CTE_COD_MUN_EMIT'
      Origin = 'CTE_COD_MUN_EMIT'
      Size = 10
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_EMIT: TStringField
      DisplayLabel = 'Nome Cidade Emitente'
      FieldName = 'CTE_DESC_CIDADE_EMIT'
      Origin = 'CTE_DESC_CIDADE_EMIT'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_UF_EMIT: TStringField
      DisplayLabel = 'UF Emitente'
      FieldName = 'CTE_UF_EMIT'
      Origin = 'CTE_UF_EMIT'
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_ORIG: TIntegerField
      DisplayLabel = 'Cidade Inicio '
      FieldName = 'CTE_CIDADE_ORIG'
      Origin = 'CTE_CIDADE_ORIG'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_ORIG: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Inicio'
      FieldName = 'CTE_COD_MUN_ORIG'
      Origin = 'CTE_COD_MUN_ORIG'
      Size = 10
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_ORIG: TStringField
      DisplayLabel = 'Nome Cidade Inicio '
      FieldName = 'CTE_DESC_CIDADE_ORIG'
      Origin = 'CTE_DESC_CIDADE_ORIG'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_UF_ORIG: TStringField
      DisplayLabel = 'UF Inicio '
      FieldName = 'CTE_UF_ORIG'
      Origin = 'CTE_UF_ORIG'
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_CIDADE_DEST: TIntegerField
      DisplayLabel = 'Cidade Destino'
      FieldName = 'CTE_CIDADE_DEST'
      Origin = 'CTE_CIDADE_DEST'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_COD_MUN_DEST: TStringField
      DisplayLabel = 'C'#243'digo Munic'#237'pio Destino'
      FieldName = 'CTE_COD_MUN_DEST'
      Origin = 'CTE_COD_MUN_DEST'
      Size = 10
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_CIDADE_DEST: TStringField
      DisplayLabel = 'Nome Cidade Destino'
      FieldName = 'CTE_DESC_CIDADE_DEST'
      Origin = 'CTE_DESC_CIDADE_DEST'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_UF_DEST: TStringField
      DisplayLabel = 'UF Destino'
      FieldName = 'CTE_UF_DEST'
      Origin = 'CTE_UF_DEST'
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_RETIRA: TIntegerField
      DisplayLabel = 'Retira'
      FieldName = 'CTE_RETIRA'
      Origin = 'CTE_RETIRA'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Natureza de Opera'#231#227'o'
      FieldName = 'CTE_NATUREZA_OPERACAO'
      Origin = 'CTE_NATUREZA_OPERACAO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'CTE_CFOP'
      Origin = 'CTE_CFOP'
      Size = 4
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_DESC_NAT_OP: TStringField
      DisplayLabel = 'Descric'#227'o Natureza Opera'#231#227'o'
      FieldName = 'CTE_DESC_NAT_OP'
      Origin = 'CTE_DESC_NAT_OP'
      Size = 100
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_EXPEDIDOR: TIntegerField
      DisplayLabel = 'Expedidor'
      FieldName = 'CTE_EXPEDIDOR'
      Origin = 'CTE_EXPEDIDOR'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_RECEBEDOR: TIntegerField
      DisplayLabel = 'Recebedor'
      FieldName = 'CTE_RECEBEDOR'
      Origin = 'CTE_RECEBEDOR'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CTE_VALOR_TOTAL'
      Origin = 'CTE_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_VALOR_RECEBER: TBCDField
      DisplayLabel = 'Valor '#224' Receber'
      FieldName = 'CTE_VALOR_RECEBER'
      Origin = 'CTE_VALOR_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CST: TStringField
      DisplayLabel = 'CST'
      FieldName = 'CTE_ICMS_CST'
      Origin = 'CTE_ICMS_CST'
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC: TBCDField
      DisplayLabel = 'Base C'#225'lculo ICMS'
      FieldName = 'CTE_ICMS_BC'
      Origin = 'CTE_ICMS_BC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ: TBCDField
      DisplayLabel = 'Aliq. ICMS'
      FieldName = 'CTE_ICMS_ALIQ'
      Origin = 'CTE_ICMS_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR: TBCDField
      DisplayLabel = 'Valor ICMS'
      FieldName = 'CTE_ICMS_VALOR'
      Origin = 'CTE_ICMS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_RED_ALIQ: TBCDField
      DisplayLabel = 'Aliq Red. BC'
      FieldName = 'CTE_ICMS_RED_ALIQ'
      Origin = 'CTE_ICMS_RED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CRED_ALIQ: TBCDField
      DisplayLabel = 'Aliq. Cr'#233'dito ICMS'
      FieldName = 'CTE_ICMS_CRED_ALIQ'
      Origin = 'CTE_ICMS_CRED_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_CRED_VALOR: TBCDField
      DisplayLabel = 'Valor Cr'#233'dito ICMS'
      FieldName = 'CTE_ICMS_CRED_VALOR'
      Origin = 'CTE_ICMS_CRED_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_BC_DEST: TBCDField
      DisplayLabel = 'Base C'#225'lculo ICMS Destinat'#225'rio'
      FieldName = 'CTE_ICMS_BC_DEST'
      Origin = 'CTE_ICMS_BC_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_DEST: TBCDField
      DisplayLabel = 'Aliq. ICMS Destinat'#225'rio'
      FieldName = 'CTE_ICMS_ALIQ_DEST'
      Origin = 'CTE_ICMS_ALIQ_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_ALIQ_INTER: TBCDField
      DisplayLabel = 'Aliq. ICMS Interestadual'
      FieldName = 'CTE_ICMS_ALIQ_INTER'
      Origin = 'CTE_ICMS_ALIQ_INTER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_PARTILHA: TBCDField
      DisplayLabel = 'ICMS UF Destino(%)'
      FieldName = 'CTE_ICMS_PARTILHA'
      Origin = 'CTE_ICMS_PARTILHA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DIFAL: TBCDField
      DisplayLabel = 'Valor Difal'
      FieldName = 'CTE_ICMS_VALOR_DIFAL'
      Origin = 'CTE_ICMS_VALOR_DIFAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_DEST: TBCDField
      DisplayLabel = 'Valor ICMS UF Destino'
      FieldName = 'CTE_ICMS_VALOR_DEST'
      Origin = 'CTE_ICMS_VALOR_DEST'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_ICMS_VALOR_ORIGEM: TBCDField
      DisplayLabel = 'Valor ICMS UF Origem'
      FieldName = 'CTE_ICMS_VALOR_ORIGEM'
      Origin = 'CTE_ICMS_VALOR_ORIGEM'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_FCP_ALIQ: TBCDField
      DisplayLabel = 'Aliq FCP'
      FieldName = 'CTE_FCP_ALIQ'
      Origin = 'CTE_FCP_ALIQ'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_FCP_VALOR: TBCDField
      DisplayLabel = 'Valor FCP'
      FieldName = 'CTE_FCP_VALOR'
      Origin = 'CTE_FCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_OBSERVACAO: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CTE_OBSERVACAO'
      Origin = 'CTE_OBSERVACAO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_RNTRC: TStringField
      DisplayLabel = 'RNTRC'
      FieldName = 'CTE_RNTRC'
      Origin = 'CTE_RNTRC'
      Size = 8
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_VEICULO: TIntegerField
      DisplayLabel = 'Ve'#237'culo'
      FieldName = 'CTE_VEICULO'
      Origin = 'CTE_VEICULO'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_PROD_PRED: TStringField
      DisplayLabel = 'Produto Predominante'
      FieldName = 'CTE_PROD_PRED'
      Origin = 'CTE_PROD_PRED'
      Size = 60
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_OUT_CAT: TStringField
      DisplayLabel = 'Outras Caracteristicas'
      FieldName = 'CTE_OUT_CAT'
      Origin = 'CTE_OUT_CAT'
      Size = 30
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_VALOR_CARGA: TBCDField
      DisplayLabel = 'Valor Carga'
      FieldName = 'CTE_VALOR_CARGA'
      Origin = 'CTE_VALOR_CARGA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_DETALHE_RETIRA: TStringField
      DisplayLabel = 'Detalhe Retira'
      FieldName = 'CTE_DETALHE_RETIRA'
      Origin = 'CTE_DETALHE_RETIRA'
      Size = 160
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'CTE_CARGA'
      Origin = 'CTE_CARGA'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem Carga'
      FieldName = 'CTE_CARGA_ORDEM'
      Origin = 'CTE_CARGA_ORDEM'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_EMITIR_RECEBER: TStringField
      DisplayLabel = 'Emitir / Receber'
      FieldName = 'CTE_EMITIR_RECEBER'
      Origin = 'CTE_EMITIR_RECEBER'
      Size = 1
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_SEGURADORA: TIntegerField
      FieldName = 'CTE_SEGURADORA'
      Origin = 'CTE_SEGURADORA'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_NOME: TStringField
      FieldName = 'CTE_SEG_NOME'
      Origin = 'CTE_SEG_NOME'
      Size = 100
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_CNPJ: TStringField
      FieldName = 'CTE_SEG_CNPJ'
      Origin = 'CTE_SEG_CNPJ'
      Size = 14
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_APOLICE: TStringField
      FieldName = 'CTE_SEG_APOLICE'
      Origin = 'CTE_SEG_APOLICE'
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_AVERBACAO: TStringField
      FieldName = 'CTE_SEG_AVERBACAO'
      Origin = 'CTE_SEG_AVERBACAO'
      Size = 10
    end
    object fdqryTB_CONHECIMENTO_TRANSPCTE_SEG_RESP: TIntegerField
      FieldName = 'CTE_SEG_RESP'
      Origin = 'CTE_SEG_RESP'
    end
  end
  object dsTB_CONHECIMENTO_TRANSPORTE: TDataSource
    DataSet = fdqryTB_CONHECIMENTO_TRANSP
    Left = 317
    Top = 144
  end
  object fdqryTB_CONHECIMENTO_TRANSP_CTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_cte.cte_empresa,'
      '    tb_conhecimento_transp_cte.cte_conhec_transp,'
      '    tb_conhecimento_transp_cte.cte_status,'
      '    tb_conhecimento_transp_cte.cte_chave_acesso,'
      '    tb_conhecimento_transp_cte.cte_protocolo_aut,'
      '    tb_conhecimento_transp_cte.cte_recibo,'
      '    tb_conhecimento_transp_cte.cte_data_hora_trans,'
      '    tb_conhecimento_transp_cte.cte_cod_retorno,'
      '    tb_conhecimento_transp_cte.cte_msg_retorno,'
      '    tb_conhecimento_transp_cte.cte_caminho_pdf,'
      '    tb_conhecimento_transp_cte.cte_caminho_xml,'
      '    tb_conhecimento_transp_cte.cte_caminho_xml_canc,'
      '    tb_conhecimento_transp_cte.cte_caminho_xml_aut,'
      '    tb_conhecimento_transp_cte.cte_data_hora_canc,'
      '    tb_conhecimento_transp_cte.cte_protocolo_canc,'
      '    tb_conhecimento_transp_cte.cte_motivo_cancelamento,'
      '    tb_conhecimento_transp_cte.cte_usuario,'
      '    tb_conhecimento_transp_cte.cte_usuario_cancel,'
      '    tb_conhecimento_transp_cte.cte_ambiente,'
      '    tb_conhecimento_transp_cte.cte_forma_emissao,'
      '    tb_conhecimento_transp_cte.cte_caminho_xml_cce,'
      '    tb_conhecimento_transp_cte.cte_data_hora_cce,'
      '    tb_conhecimento_transp_cte.cte_protocolo_cce,'
      '    tb_conhecimento_transp_cte.cte_sequencia_cce,'
      '    tb_conhecimento_transp_cte.cte_xml,'
      '    tb_conhecimento_transp_cte.cte_xml_canc,'
      '    tb_conhecimento_transp_cte.cte_xml_cce'
      'from tb_conhecimento_transp_cte'
      'where '
      '   ('
      '      (tb_conhecimento_transp_cte.cte_empresa = :cte_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_cte.cte_conhec_transp = :cte_conhe' +
        'c_transp)'
      '   )')
    Left = 576
    Top = 96
    ParamData = <
      item
        Name = 'CTE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTE_CONHEC_TRANSP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_EMPRESA: TIntegerField
      FieldName = 'CTE_EMPRESA'
      Origin = 'CTE_EMPRESA'
      Required = True
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CONHEC_TRANSP: TIntegerField
      FieldName = 'CTE_CONHEC_TRANSP'
      Origin = 'CTE_CONHEC_TRANSP'
      Required = True
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTE_STATUS'
      Origin = 'CTE_STATUS'
      Size = 1
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave de Acesso'
      FieldName = 'CTE_CHAVE_ACESSO'
      Origin = 'CTE_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_PROTOCOLO_AUT: TStringField
      DisplayLabel = 'Protocolo Autoriza'#231#227'o'
      FieldName = 'CTE_PROTOCOLO_AUT'
      Origin = 'CTE_PROTOCOLO_AUT'
      Size = 50
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_RECIBO: TStringField
      DisplayLabel = 'Recibo'
      FieldName = 'CTE_RECIBO'
      Origin = 'CTE_RECIBO'
      Size = 50
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_DATA_HORA_TRANS: TSQLTimeStampField
      DisplayLabel = 'Data hora Transmiss'#227'o'
      FieldName = 'CTE_DATA_HORA_TRANS'
      Origin = 'CTE_DATA_HORA_TRANS'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_COD_RETORNO: TIntegerField
      DisplayLabel = 'C'#243'digo Retorno'
      FieldName = 'CTE_COD_RETORNO'
      Origin = 'CTE_COD_RETORNO'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_MSG_RETORNO: TStringField
      DisplayLabel = 'Menssagem Retorno'
      FieldName = 'CTE_MSG_RETORNO'
      Origin = 'CTE_MSG_RETORNO'
      Size = 200
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_PDF: TStringField
      DisplayLabel = 'Caminho PDF'
      FieldName = 'CTE_CAMINHO_PDF'
      Origin = 'CTE_CAMINHO_PDF'
      Size = 200
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML: TStringField
      DisplayLabel = 'Caminho XML'
      FieldName = 'CTE_CAMINHO_XML'
      Origin = 'CTE_CAMINHO_XML'
      Size = 200
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_CANC: TStringField
      DisplayLabel = 'Caminho XML Cancelamento'
      FieldName = 'CTE_CAMINHO_XML_CANC'
      Origin = 'CTE_CAMINHO_XML_CANC'
      Size = 200
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_AUT: TStringField
      DisplayLabel = 'Caminho XML Autorizado'
      FieldName = 'CTE_CAMINHO_XML_AUT'
      Origin = 'CTE_CAMINHO_XML_AUT'
      Size = 200
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_DATA_HORA_CANC: TSQLTimeStampField
      DisplayLabel = 'Data e hora Cancelamento'
      FieldName = 'CTE_DATA_HORA_CANC'
      Origin = 'CTE_DATA_HORA_CANC'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_PROTOCOLO_CANC: TStringField
      DisplayLabel = 'Protocolo Cancelamento'
      FieldName = 'CTE_PROTOCOLO_CANC'
      Origin = 'CTE_PROTOCOLO_CANC'
      Size = 50
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_MOTIVO_CANCELAMENTO: TStringField
      DisplayLabel = 'Motivo Cancelamento'
      FieldName = 'CTE_MOTIVO_CANCELAMENTO'
      Origin = 'CTE_MOTIVO_CANCELAMENTO'
      Size = 255
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CTE_USUARIO'
      Origin = 'CTE_USUARIO'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_USUARIO_CANCEL: TIntegerField
      DisplayLabel = 'Usu'#225'rio Cancelamento'
      FieldName = 'CTE_USUARIO_CANCEL'
      Origin = 'CTE_USUARIO_CANCEL'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'CTE_AMBIENTE'
      Origin = 'CTE_AMBIENTE'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_FORMA_EMISSAO: TIntegerField
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'CTE_FORMA_EMISSAO'
      Origin = 'CTE_FORMA_EMISSAO'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_CAMINHO_XML_CCE: TStringField
      DisplayLabel = 'Caminho XML CCE'
      FieldName = 'CTE_CAMINHO_XML_CCE'
      Origin = 'CTE_CAMINHO_XML_CCE'
      Size = 200
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_DATA_HORA_CCE: TSQLTimeStampField
      DisplayLabel = 'Data e hora CCE'
      FieldName = 'CTE_DATA_HORA_CCE'
      Origin = 'CTE_DATA_HORA_CCE'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_PROTOCOLO_CCE: TStringField
      DisplayLabel = 'Protocolo CCE'
      FieldName = 'CTE_PROTOCOLO_CCE'
      Origin = 'CTE_PROTOCOLO_CCE'
      Size = 50
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_SEQUENCIA_CCE: TIntegerField
      DisplayLabel = 'Seq. CCE'
      FieldName = 'CTE_SEQUENCIA_CCE'
      Origin = 'CTE_SEQUENCIA_CCE'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'CTE_XML'
      Origin = 'CTE_XML'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML_CANC: TBlobField
      DisplayLabel = 'XML Cancelamento'
      FieldName = 'CTE_XML_CANC'
      Origin = 'CTE_XML_CANC'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_CTECTE_XML_CCE: TBlobField
      DisplayLabel = 'XML CCe'
      FieldName = 'CTE_XML_CCE'
      Origin = 'CTE_XML_CCE'
    end
  end
  object dsTB_CONHECIMENTO_TRANSP_CTE: TDataSource
    DataSet = fdqryTB_CONHECIMENTO_TRANSP_CTE
    Left = 576
    Top = 144
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_DOCS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_docs.ctd_empresa,'
      '    tb_conhecimento_transp_docs.ctd_conhec_transp,'
      '    tb_conhecimento_transp_docs.ctd_sequencia,'
      '    tb_conhecimento_transp_docs.ctd_tipo,'
      '    tb_conhecimento_transp_docs.ctd_nota_fiscal,'
      '    tb_conhecimento_transp_docs.ctd_chave_acesso,'
      '    tb_conhecimento_transp_docs.ctd_valor_total,'
      '    tb_conhecimento_transp_docs.ctd_peso,'
      '    tb_conhecimento_transp_docs.ctd_numero,'
      '    tb_conhecimento_transp_docs.ctd_modelo,'
      '    tb_conhecimento_transp_docs.ctd_serie,'
      '    tb_conhecimento_transp_docs.ctd_pin'
      'from tb_conhecimento_transp_docs'
      'where '
      '   ('
      '      (tb_conhecimento_transp_docs.ctd_empresa = :ctd_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_docs.ctd_conhec_transp = :ctd_conh' +
        'ec_transp)'
      '   )'
      'order by tb_conhecimento_transp_docs.ctd_sequencia')
    Left = 104
    Top = 208
    ParamData = <
      item
        Name = 'CTD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTD_CONHEC_TRANSP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_EMPRESA: TIntegerField
      FieldName = 'CTD_EMPRESA'
      Origin = 'CTD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CONHEC_TRANSP: TIntegerField
      FieldName = 'CTD_CONHEC_TRANSP'
      Origin = 'CTD_CONHEC_TRANSP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTD_SEQUENCIA'
      Origin = 'CTD_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CTD_TIPO'
      Origin = 'CTD_TIPO'
      Size = 3
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'CTD_NOTA_FISCAL'
      Origin = 'CTD_NOTA_FISCAL'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'CTD_CHAVE_ACESSO'
      Origin = 'CTD_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CTD_VALOR_TOTAL'
      Origin = 'CTD_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PESO: TBCDField
      DisplayLabel = 'Peso'
      FieldName = 'CTD_PESO'
      Origin = 'CTD_PESO'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PIN: TStringField
      DisplayLabel = 'PIN'
      FieldName = 'CTD_PIN'
      Origin = 'CTD_PIN'
      Size = 10
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTD_NUMERO'
      Origin = 'CTD_NUMERO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_MODELO: TIntegerField
      DisplayLabel = 'Modelo'
      FieldName = 'CTD_MODELO'
      Origin = 'CTD_MODELO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTD_SERIE'
      Origin = 'CTD_SERIE'
    end
  end
  object dsLISTA_CONHECIMENTO_TRANSP_DOCS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONHECIMENTO_TRANSP_DOCS
    Left = 104
    Top = 256
  end
  object fdqryTB_CONHECIMENTO_TRANSP_DOCS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_docs.ctd_empresa,'
      '    tb_conhecimento_transp_docs.ctd_conhec_transp,'
      '    tb_conhecimento_transp_docs.ctd_sequencia,'
      '    tb_conhecimento_transp_docs.ctd_tipo,'
      '    tb_conhecimento_transp_docs.ctd_nota_fiscal,'
      '    tb_conhecimento_transp_docs.ctd_chave_acesso,'
      '    tb_conhecimento_transp_docs.ctd_valor_total,'
      '    tb_conhecimento_transp_docs.ctd_peso,'
      '    tb_conhecimento_transp_docs.ctd_pin,'
      '    tb_conhecimento_transp_docs.ctd_numero,'
      '    tb_conhecimento_transp_docs.ctd_modelo,'
      '    tb_conhecimento_transp_docs.ctd_serie,'
      '    tb_conhecimento_transp_docs.ctd_xml'
      'from tb_conhecimento_transp_docs'
      'where '
      '   ('
      '      (tb_conhecimento_transp_docs.ctd_empresa = :ctd_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_docs.ctd_conhec_transp = :ctd_conh' +
        'ec_transp)'
      '   and '
      
        '      (tb_conhecimento_transp_docs.ctd_sequencia = :ctd_sequenci' +
        'a)'
      '   )')
    Left = 344
    Top = 208
    ParamData = <
      item
        Name = 'CTD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTD_CONHEC_TRANSP'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CTD_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_EMPRESA: TIntegerField
      FieldName = 'CTD_EMPRESA'
      Origin = 'CTD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_CONHEC_TRANSP: TIntegerField
      DisplayLabel = 'Conhecimento Transporte'
      FieldName = 'CTD_CONHEC_TRANSP'
      Origin = 'CTD_CONHEC_TRANSP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTD_SEQUENCIA'
      Origin = 'CTD_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'CTD_TIPO'
      Origin = 'CTD_TIPO'
      Size = 3
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_NOTA_FISCAL: TIntegerField
      DisplayLabel = 'Nota Fiscal'
      FieldName = 'CTD_NOTA_FISCAL'
      Origin = 'CTD_NOTA_FISCAL'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_CHAVE_ACESSO: TStringField
      DisplayLabel = 'Chave Acesso'
      FieldName = 'CTD_CHAVE_ACESSO'
      Origin = 'CTD_CHAVE_ACESSO'
      Size = 44
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'CTD_VALOR_TOTAL'
      Origin = 'CTD_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_PESO: TBCDField
      DisplayLabel = 'Peso'
      FieldName = 'CTD_PESO'
      Origin = 'CTD_PESO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_PIN: TStringField
      DisplayLabel = 'PIN'
      FieldName = 'CTD_PIN'
      Origin = 'CTD_PIN'
      Size = 10
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CTD_NUMERO'
      Origin = 'CTD_NUMERO'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_MODELO: TIntegerField
      DisplayLabel = 'Modelo'
      FieldName = 'CTD_MODELO'
      Origin = 'CTD_MODELO'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTD_SERIE'
      Origin = 'CTD_SERIE'
    end
    object fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'CTD_XML'
      Origin = 'CTD_XML'
    end
  end
  object dsTB_CONHECIMENTO_TRANSP_DOCS: TDataSource
    DataSet = fdqryTB_CONHECIMENTO_TRANSP_DOCS
    Left = 344
    Top = 256
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_SERV: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_serv.cts_empresa,'
      '    tb_conhecimento_transp_serv.cts_conhec_transp,'
      '    tb_conhecimento_transp_serv.cts_sequencia,'
      '    tb_conhecimento_transp_serv.cts_descricao,'
      '    tb_conhecimento_transp_serv.cts_valor'
      'from tb_conhecimento_transp_serv'
      'where '
      '   ('
      '      (tb_conhecimento_transp_serv.cts_empresa = :cts_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_serv.cts_conhec_transp = :cts_conh' +
        'ec_transp)'
      '   )')
    Left = 578
    Top = 208
    ParamData = <
      item
        Name = 'CTS_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTS_CONHEC_TRANSP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_EMPRESA: TIntegerField
      FieldName = 'CTS_EMPRESA'
      Origin = 'CTS_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_CONHEC_TRANSP: TIntegerField
      FieldName = 'CTS_CONHEC_TRANSP'
      Origin = 'CTS_CONHEC_TRANSP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTS_SEQUENCIA'
      Origin = 'CTS_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'CTS_DESCRICAO'
      Origin = 'CTS_DESCRICAO'
      Size = 15
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CTS_VALOR'
      Origin = 'CTS_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
  end
  object dsLISTA_CONHECIMENTO_TRANSP_SERV: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONHECIMENTO_TRANSP_SERV
    Left = 579
    Top = 256
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_QTDES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_qtdes.ctq_empresa,'
      '    tb_conhecimento_transp_qtdes.ctq_conhec_transp,'
      '    tb_conhecimento_transp_qtdes.ctq_sequencia,'
      '    tb_conhecimento_transp_qtdes.ctq_unidade,'
      '    tb_conhecimento_transp_qtdes.ctq_desc_medida,'
      '    tb_conhecimento_transp_qtdes.ctq_quantidade'
      'from tb_conhecimento_transp_qtdes'
      'where '
      '   ('
      '      (tb_conhecimento_transp_qtdes.ctq_empresa = :ctq_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_qtdes.ctq_conhec_transp = :ctq_con' +
        'hec_transp)'
      '   )')
    Left = 816
    Top = 96
    ParamData = <
      item
        Name = 'CTQ_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTQ_CONHEC_TRANSP'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_EMPRESA: TIntegerField
      FieldName = 'CTQ_EMPRESA'
      Origin = 'CTQ_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_CONHEC_TRANSP: TIntegerField
      FieldName = 'CTQ_CONHEC_TRANSP'
      Origin = 'CTQ_CONHEC_TRANSP'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'CTQ_SEQUENCIA'
      Origin = 'CTQ_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_UNIDADE: TStringField
      DisplayLabel = 'Unid.'
      FieldName = 'CTQ_UNIDADE'
      Origin = 'CTQ_UNIDADE'
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_DESC_MEDIDA: TStringField
      DisplayLabel = 'Descri'#231#227'o de Medidas'
      FieldName = 'CTQ_DESC_MEDIDA'
      Origin = 'CTQ_DESC_MEDIDA'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'CTQ_QUANTIDADE'
      Origin = 'CTQ_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
  end
  object dsLISTA_CONHECIMENTO_TRANSP_QTDES: TDataSource
    DataSet = fdqryLISTA_CONHECIMENTO_TRANSP_QTDES
    Left = 816
    Top = 144
  end
  object fdqrySEL_NOTA_FISCAL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal.nf_selecionado,'
      '    tb_nota_fiscal.nf_empresa,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_finalidade,'
      '    tb_nota_fiscal.nf_entrada_saida,'
      '    tb_nota_fiscal.nf_modelo,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_nota_fiscal.nf_subserie,'
      '    tb_nota_fiscal.nf_carga,'
      '    tb_nota_fiscal.nf_carga_ordem,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_dt_lancamento,'
      '    tb_nota_fiscal.nf_natureza_operacao,'
      '    tb_nota_fiscal.nf_pedido_venda,'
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
      '    tb_nota_fiscal.nf_rntrc,'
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
      '    tb_nota_fiscal_nfe.nfe_xml,'
      '    tb_nota_fiscal_nfe.nfe_chave_acesso,'
      '    tb_nota_fiscal.nf_status,'
      
        '    coalesce(tb_nota_fiscal.nf_cliente, tb_nota_fiscal.nf_fornec' +
        'edor) as dest_id,'
      
        '    coalesce(tb_cliente.cli_rsocial_nome, tb_fornecedor.for_rsoc' +
        'ial_nome) as dest_nome,'
      
        '    coalesce(tb_cliente.cli_fantasia_apelido, tb_fornecedor.for_' +
        'fantasia_apelido) as dest_fantasia,'
      
        '    coalesce(tb_cliente.cli_cnpj_cpf, tb_fornecedor.for_cnpj_cpf' +
        ') as dest_cnpj_cpf,'
      
        '    coalesce(tb_cliente.cli_ie_rg, tb_fornecedor.for_ie_rg) as d' +
        'est_ie_rg,'
      
        '    coalesce(tb_cliente.cli_endereco, tb_fornecedor.for_endereco' +
        ') as dest_endereco,'
      
        '    coalesce(tb_cliente.cli_complemento, tb_fornecedor.for_compl' +
        'emento) as dest_complemento,'
      
        '    coalesce(tb_cliente.cli_numero, tb_fornecedor.for_numero) as' +
        ' dest_numero,'
      
        '    coalesce(tb_cliente.cli_bairro, tb_fornecedor.for_bairro) as' +
        ' dest_bairro,'
      
        '    coalesce(tb_cliente.cli_cidade, tb_fornecedor.for_cidade) as' +
        ' dest_cidade,'
      
        '    coalesce(tb_cidade_cli.cid_nome, tb_cidade_for.cid_nome) as ' +
        'dest_cid_nome,'
      
        '    coalesce(tb_cidade_cli.cid_codigo_municipio, tb_cidade_for.c' +
        'id_codigo_municipio) as dest_cid_cod_municipio,'
      
        '    coalesce(tb_estado_cli.est_sigla, tb_estado_for.est_sigla) a' +
        's dest_est_sigla,'
      
        '    coalesce(tb_cliente.cli_cep, tb_fornecedor.for_cep) as dest_' +
        'cep,'
      
        '    coalesce(tb_cliente.cli_telefone, tb_fornecedor.for_telefone' +
        ') as dest_telefone,'
      
        '    coalesce(tb_cliente.cli_email, tb_fornecedor.for_email) as d' +
        'est_email,'
      '    tb_natureza_operacao.nop_descricao_nf,'
      '    tb_natureza_operacao.nop_cfop,'
      '    tb_natureza_operacao.nop_gera_financeiro,'
      '    tb_empresa.emp_fantasia,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_empresa.emp_endereco,'
      '    tb_empresa.emp_complemento,'
      '    tb_empresa.emp_numero,'
      '    tb_empresa.emp_bairro,'
      '    tb_empresa.emp_cidade,'
      '    tb_cidade.cid_nome,'
      '    tb_cidade.cid_codigo_municipio,'
      '    tb_estado.est_sigla,'
      '    tb_empresa.emp_cep,'
      '    tb_empresa.emp_telefone,'
      '    tb_empresa.emp_email'
      'from tb_nota_fiscal'
      
        '   left outer join tb_cliente on (tb_nota_fiscal.nf_empresa = tb' +
        '_cliente.cli_empresa) and (tb_nota_fiscal.nf_cliente = tb_client' +
        'e.cli_id)'
      
        '   left outer join tb_cidade tb_cidade_cli on (tb_cliente.cli_ci' +
        'dade = tb_cidade_cli.cid_id)'
      
        '   left outer join tb_estado tb_estado_cli on (tb_cidade_cli.cid' +
        '_estado = tb_estado_cli.est_id)'
      
        '   left outer join tb_fornecedor on (tb_nota_fiscal.nf_empresa =' +
        ' tb_fornecedor.for_empresa) and (tb_nota_fiscal.nf_fornecedor = ' +
        'tb_fornecedor.for_id)'
      
        '   left outer join tb_cidade tb_cidade_for on (tb_fornecedor.for' +
        '_cidade = tb_cidade_for.cid_id)'
      
        '   left outer join tb_estado tb_estado_for on (tb_cidade_for.cid' +
        '_estado = tb_estado_for.est_id)'
      
        '   left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_em' +
        'presa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf' +
        '_natureza_operacao = tb_natureza_operacao.nop_id)'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      
        '   inner join tb_empresa on (tb_nota_fiscal.nf_empresa = tb_empr' +
        'esa.emp_id)'
      
        '   inner join tb_cidade on (tb_empresa.emp_cidade = tb_cidade.ci' +
        'd_id)'
      
        '   inner join tb_estado on (tb_cidade.cid_estado = tb_estado.est' +
        '_id)'
      'where '
      '   ('
      '      (tb_nota_fiscal.nf_status in ('#39'T'#39', '#39'E'#39'))'
      '   and '
      '      ('
      '         (tb_natureza_operacao.nop_emitir_receber = '#39'E'#39')'
      '      or '
      '         (tb_natureza_operacao.nop_emitir_receber is null )'
      '      )'
      '   )'
      'order by tb_nota_fiscal.nf_id desc')
    Left = 103
    Top = 320
    object fdqrySEL_NOTA_FISCALNF_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'NF_SELECIONADO'
      Origin = 'NF_SELECIONADO'
      Size = 1
    end
    object fdqrySEL_NOTA_FISCALNF_EMPRESA: TIntegerField
      FieldName = 'NF_EMPRESA'
      Origin = 'NF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_NOTA_FISCALNF_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqrySEL_NOTA_FISCALNF_FINALIDADE: TIntegerField
      FieldName = 'NF_FINALIDADE'
      Origin = 'NF_FINALIDADE'
    end
    object fdqrySEL_NOTA_FISCALNF_ENTRADA_SAIDA: TStringField
      FieldName = 'NF_ENTRADA_SAIDA'
      Origin = 'NF_ENTRADA_SAIDA'
      Size = 1
    end
    object fdqrySEL_NOTA_FISCALNF_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqrySEL_NOTA_FISCALNF_SUBSERIE: TStringField
      DisplayLabel = 'Sub S'#233'rie'
      FieldName = 'NF_SUBSERIE'
      Origin = 'NF_SUBSERIE'
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqrySEL_NOTA_FISCALNF_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqrySEL_NOTA_FISCALNF_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'NF_DT_LANCAMENTO'
      Origin = 'NF_DT_LANCAMENTO'
    end
    object fdqrySEL_NOTA_FISCALNF_NATUREZA_OPERACAO: TIntegerField
      DisplayLabel = 'Nat. Opera'#231#227'o'
      FieldName = 'NF_NATUREZA_OPERACAO'
      Origin = 'NF_NATUREZA_OPERACAO'
    end
    object fdqrySEL_NOTA_FISCALNF_PEDIDO_VENDA: TIntegerField
      DisplayLabel = 'Pedido Venda'
      FieldName = 'NF_PEDIDO_VENDA'
      Origin = 'NF_PEDIDO_VENDA'
    end
    object fdqrySEL_NOTA_FISCALNF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqrySEL_NOTA_FISCALNF_HORA_SAIDA: TTimeField
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
    end
    object fdqrySEL_NOTA_FISCALNF_CLIENTE: TIntegerField
      FieldName = 'NF_CLIENTE'
      Origin = 'NF_CLIENTE'
    end
    object fdqrySEL_NOTA_FISCALNF_FORNECEDOR: TIntegerField
      FieldName = 'NF_FORNECEDOR'
      Origin = 'NF_FORNECEDOR'
    end
    object fdqrySEL_NOTA_FISCALNF_VOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'NF_VOLUME'
      Origin = 'NF_VOLUME'
    end
    object fdqrySEL_NOTA_FISCALNF_ESPECIE: TStringField
      FieldName = 'NF_ESPECIE'
      Origin = 'NF_ESPECIE'
      Size = 60
    end
    object fdqrySEL_NOTA_FISCALNF_MARCA: TStringField
      FieldName = 'NF_MARCA'
      Origin = 'NF_MARCA'
      Size = 60
    end
    object fdqrySEL_NOTA_FISCALNF_NUMERACAO: TStringField
      FieldName = 'NF_NUMERACAO'
      Origin = 'NF_NUMERACAO'
      Size = 60
    end
    object fdqrySEL_NOTA_FISCALNF_PESO_LIQUIDO: TBCDField
      FieldName = 'NF_PESO_LIQUIDO'
      Origin = 'NF_PESO_LIQUIDO'
      Precision = 18
      Size = 3
    end
    object fdqrySEL_NOTA_FISCALNF_PESO_BRUTO: TBCDField
      FieldName = 'NF_PESO_BRUTO'
      Origin = 'NF_PESO_BRUTO'
      Precision = 18
      Size = 3
    end
    object fdqrySEL_NOTA_FISCALNF_TRANSPORTADOR: TIntegerField
      FieldName = 'NF_TRANSPORTADOR'
      Origin = 'NF_TRANSPORTADOR'
    end
    object fdqrySEL_NOTA_FISCALNF_PLACA: TStringField
      FieldName = 'NF_PLACA'
      Origin = 'NF_PLACA'
      Size = 8
    end
    object fdqrySEL_NOTA_FISCALNF_TIPO_FRETE: TIntegerField
      FieldName = 'NF_TIPO_FRETE'
      Origin = 'NF_TIPO_FRETE'
    end
    object fdqrySEL_NOTA_FISCALNF_FORMA_PAGTO: TIntegerField
      FieldName = 'NF_FORMA_PAGTO'
      Origin = 'NF_FORMA_PAGTO'
    end
    object fdqrySEL_NOTA_FISCALNF_DADOS_ADICIONAIS: TBlobField
      FieldName = 'NF_DADOS_ADICIONAIS'
      Origin = 'NF_DADOS_ADICIONAIS'
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_BC_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS_FRETE'
      Origin = 'NF_VALOR_BC_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_ICMS_FRETE: TBCDField
      FieldName = 'NF_VALOR_ICMS_FRETE'
      Origin = 'NF_VALOR_ICMS_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_PRODUTOS: TBCDField
      FieldName = 'NF_VALOR_PRODUTOS'
      Origin = 'NF_VALOR_PRODUTOS'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_BC_ICMS: TBCDField
      FieldName = 'NF_VALOR_BC_ICMS'
      Origin = 'NF_VALOR_BC_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_ICMS: TBCDField
      FieldName = 'NF_VALOR_ICMS'
      Origin = 'NF_VALOR_ICMS'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_BC_ST: TBCDField
      FieldName = 'NF_VALOR_BC_ST'
      Origin = 'NF_VALOR_BC_ST'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_ST: TBCDField
      FieldName = 'NF_VALOR_ST'
      Origin = 'NF_VALOR_ST'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_BC_IPI: TBCDField
      FieldName = 'NF_VALOR_BC_IPI'
      Origin = 'NF_VALOR_BC_IPI'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_IPI: TBCDField
      FieldName = 'NF_VALOR_IPI'
      Origin = 'NF_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_DESPESAS: TBCDField
      FieldName = 'NF_VALOR_DESPESAS'
      Origin = 'NF_VALOR_DESPESAS'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_DESCONTO: TBCDField
      FieldName = 'NF_VALOR_DESCONTO'
      Origin = 'NF_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_FRETE: TBCDField
      FieldName = 'NF_VALOR_FRETE'
      Origin = 'NF_VALOR_FRETE'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_SEGURO: TBCDField
      FieldName = 'NF_VALOR_SEGURO'
      Origin = 'NF_VALOR_SEGURO'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'NF_VALOR_TOTAL'
      Origin = 'NF_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALNF_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      Size = 1
    end
    object fdqrySEL_NOTA_FISCALNOP_DESCRICAO_NF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Natureza Opera'#231#227'o'
      FieldName = 'NOP_DESCRICAO_NF'
      Origin = 'NOP_DESCRICAO_NF'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_NOTA_FISCALNOP_CFOP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CFOP'
      FieldName = 'NOP_CFOP'
      Origin = 'NOP_CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqrySEL_NOTA_FISCALNOP_GERA_FINANCEIRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NOP_GERA_FINANCEIRO'
      Origin = 'NOP_GERA_FINANCEIRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqrySEL_NOTA_FISCALEMP_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'nome Fantasia Emitente'
      FieldName = 'EMP_FANTASIA'
      Origin = 'EMP_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALEMP_RAZAO_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social Emitente'
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALEMP_CNPJ: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CNPJ Emitente'
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqrySEL_NOTA_FISCALEMP_IE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqrySEL_NOTA_FISCALEMP_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_ENDERECO'
      Origin = 'EMP_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALEMP_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_COMPLEMENTO'
      Origin = 'EMP_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALEMP_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_NUMERO'
      Origin = 'EMP_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALEMP_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_BAIRRO'
      Origin = 'EMP_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySEL_NOTA_FISCALEMP_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CIDADE'
      Origin = 'EMP_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALEMP_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CEP'
      Origin = 'EMP_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALEMP_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_TELEFONE'
      Origin = 'EMP_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALEMP_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_EMAIL'
      Origin = 'EMP_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySEL_NOTA_FISCALDEST_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Destinat'#225'rio'
      FieldName = 'DEST_NOME'
      Origin = 'DEST_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_NOTA_FISCALDEST_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_FANTASIA'
      Origin = 'DEST_FANTASIA'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_NOTA_FISCALDEST_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CNPJ_CPF'
      Origin = 'DEST_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqrySEL_NOTA_FISCALDEST_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_IE_RG'
      Origin = 'DEST_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqrySEL_NOTA_FISCALDEST_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_ENDERECO'
      Origin = 'DEST_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqrySEL_NOTA_FISCALDEST_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_COMPLEMENTO'
      Origin = 'DEST_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALDEST_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_NUMERO'
      Origin = 'DEST_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALDEST_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_BAIRRO'
      Origin = 'DEST_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySEL_NOTA_FISCALDEST_CIDADE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CIDADE'
      Origin = 'DEST_CIDADE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALDEST_CID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade Destinat'#225'rio'
      FieldName = 'DEST_CID_NOME'
      Origin = 'DEST_CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqrySEL_NOTA_FISCALDEST_CID_COD_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'cod Municipio'
      FieldName = 'DEST_CID_COD_MUNICIPIO'
      Origin = 'DEST_CID_COD_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALDEST_EST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'DEST_EST_SIGLA'
      Origin = 'DEST_EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqrySEL_NOTA_FISCALDEST_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_CEP'
      Origin = 'DEST_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALDEST_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_TELEFONE'
      Origin = 'DEST_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALDEST_EMAIL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'DEST_EMAIL'
      Origin = 'DEST_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqrySEL_NOTA_FISCALCID_CODIGO_MUNICIPIO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_CODIGO_MUNICIPIO'
      Origin = 'CID_CODIGO_MUNICIPIO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqrySEL_NOTA_FISCALDEST_ID: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'digo Destinat'#225'rio'
      FieldName = 'DEST_ID'
      Origin = 'DEST_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALNF_RNTRC: TStringField
      FieldName = 'NF_RNTRC'
      Origin = 'NF_RNTRC'
    end
    object fdqrySEL_NOTA_FISCALNFE_XML: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_XML'
      Origin = 'NFE_XML'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqrySEL_NOTA_FISCALNFE_CHAVE_ACESSO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_CHAVE_ACESSO'
      Origin = 'NFE_CHAVE_ACESSO'
      ProviderFlags = []
      ReadOnly = True
      Size = 44
    end
    object fdqrySEL_NOTA_FISCALNF_CARGA: TIntegerField
      DisplayLabel = 'Carga'
      FieldName = 'NF_CARGA'
      Origin = 'NF_CARGA'
    end
    object fdqrySEL_NOTA_FISCALNF_CARGA_ORDEM: TIntegerField
      DisplayLabel = 'Ordem'
      FieldName = 'NF_CARGA_ORDEM'
      Origin = 'NF_CARGA_ORDEM'
    end
  end
  object dsSEL_NOTA_FISCAL: TDataSource
    DataSet = fdqrySEL_NOTA_FISCAL
    Left = 104
    Top = 376
  end
  object fdmtbCTE_CAMPOS_PADRAO: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 344
    Top = 320
    object fdmtbCTE_CAMPOS_PADRAOCTE_NAT_OP: TIntegerField
      FieldName = 'CTE_NAT_OP'
    end
    object fdmtbCTE_CAMPOS_PADRAOCTE_CFOP: TStringField
      FieldName = 'CTE_CFOP'
    end
    object fdmtbCTE_CAMPOS_PADRAOCTE_VEICULO: TIntegerField
      FieldName = 'CTE_VEICULO'
    end
    object fdmtbCTE_CAMPOS_PADRAOCTE_RNTRC: TStringField
      FieldName = 'CTE_RNTRC'
    end
    object fdmtbCTE_CAMPOS_PADRAOCTE_VALOR_PERC: TCurrencyField
      FieldName = 'CTE_VALOR_PERC'
    end
    object fdmtbCTE_CAMPOS_PADRAOCTE_IND_TOMADOR: TIntegerField
      FieldName = 'CTE_IND_TOMADOR'
    end
  end
  object dsCTE_CAMPO_PADRAO: TDataSource
    DataSet = fdmtbCTE_CAMPOS_PADRAO
    Left = 344
    Top = 368
  end
  object fdqryLISTA_CONHECIMENTO_TRANSP_INUT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsConhecimentoTransp
    SQL.Strings = (
      'select '
      '    tb_conhecimento_transp_inut.ctin_empresa,'
      '    tb_conhecimento_transp_inut.ctin_modelo,'
      '    tb_conhecimento_transp_inut.ctin_serie,'
      '    tb_conhecimento_transp_inut.ctin_nr_inicial,'
      '    tb_conhecimento_transp_inut.ctin_nr_final,'
      '    tb_conhecimento_transp_inut.ctin_dt_inutilizacao,'
      '    tb_conhecimento_transp_inut.ctin_dt_lancamento,'
      '    tb_conhecimento_transp_inut.ctin_justificativa,'
      '    tb_conhecimento_transp_inut.ctin_usuario,'
      '    tb_conhecimento_transp_inut.ctin_ano,'
      '    tb_conhecimento_transp_inut.ctin_ambiente,'
      '    tb_conhecimento_transp_inut.ctin_protocolo,'
      '    tb_conhecimento_transp_inut.ctin_data_hora_inut,'
      '    tb_conhecimento_transp_inut.ctin_xml,'
      '    tb_conhecimento_transp_inut.ctin_status,'
      '    tb_conhecimento_transp_inut.ctin_cod_retorno,'
      '    tb_conhecimento_transp_inut.ctin_msg_retorno,'
      '    tb_usuario.usu_nome'
      'from tb_conhecimento_transp_inut'
      
        '   left outer join tb_usuario on (tb_conhecimento_transp_inut.ct' +
        'in_usuario = tb_usuario.usu_id)'
      'where  '
      '   ('
      '      (tb_conhecimento_transp_inut.ctin_empresa = :ctin_empresa)'
      '   and '
      
        '      (tb_conhecimento_transp_inut.ctin_ambiente = :ctin_ambient' +
        'e)'
      '   )'
      'order by tb_conhecimento_transp_inut.ctin_dt_lancamento desc')
    Left = 576
    Top = 319
    ParamData = <
      item
        Name = 'CTIN_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CTIN_AMBIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_EMPRESA: TIntegerField
      FieldName = 'CTIN_EMPRESA'
      Origin = 'CTIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'CTIN_MODELO'
      Origin = 'CTIN_MODELO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 2
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'CTIN_SERIE'
      Origin = 'CTIN_SERIE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_NR_INICIAL: TIntegerField
      DisplayLabel = 'Nr. Inicial'
      FieldName = 'CTIN_NR_INICIAL'
      Origin = 'CTIN_NR_INICIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_NR_FINAL: TIntegerField
      DisplayLabel = 'Nr. Final'
      FieldName = 'CTIN_NR_FINAL'
      Origin = 'CTIN_NR_FINAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_DT_INUTILIZACAO: TDateField
      DisplayLabel = 'Dt. Inutiliza'#231#227'o'
      FieldName = 'CTIN_DT_INUTILIZACAO'
      Origin = 'CTIN_DT_INUTILIZACAO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Lan'#231'amento'
      FieldName = 'CTIN_DT_LANCAMENTO'
      Origin = 'CTIN_DT_LANCAMENTO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_JUSTIFICATIVA: TStringField
      DisplayLabel = 'Justificativa'
      FieldName = 'CTIN_JUSTIFICATIVA'
      Origin = 'CTIN_JUSTIFICATIVA'
      Size = 100
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CTIN_USUARIO'
      Origin = 'CTIN_USUARIO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'CTIN_ANO'
      Origin = 'CTIN_ANO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_AMBIENTE: TIntegerField
      DisplayLabel = 'Ambiente'
      FieldName = 'CTIN_AMBIENTE'
      Origin = 'CTIN_AMBIENTE'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_PROTOCOLO: TStringField
      DisplayLabel = 'Protocolo'
      FieldName = 'CTIN_PROTOCOLO'
      Origin = 'CTIN_PROTOCOLO'
      Size = 50
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_DATA_HORA_INUT: TSQLTimeStampField
      DisplayLabel = 'Data e hora inutiliza'#231#227'o'
      FieldName = 'CTIN_DATA_HORA_INUT'
      Origin = 'CTIN_DATA_HORA_INUT'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_XML: TBlobField
      DisplayLabel = 'XML'
      FieldName = 'CTIN_XML'
      Origin = 'CTIN_XML'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CTIN_STATUS'
      Origin = 'CTIN_STATUS'
      Size = 1
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_COD_RETORNO: TIntegerField
      DisplayLabel = 'C'#243'd Retorno'
      FieldName = 'CTIN_COD_RETORNO'
      Origin = 'CTIN_COD_RETORNO'
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTCTIN_MSG_RETORNO: TStringField
      DisplayLabel = 'Msg Retorno'
      FieldName = 'CTIN_MSG_RETORNO'
      Origin = 'CTIN_MSG_RETORNO'
      Size = 200
    end
    object fdqryLISTA_CONHECIMENTO_TRANSP_INUTUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_CONHECIMENTO_TRANSP_INUT: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CONHECIMENTO_TRANSP_INUT
    Left = 577
    Top = 367
  end
end
