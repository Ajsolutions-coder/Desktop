object DMOrcamento: TDMOrcamento
  Height = 889
  Width = 1471
  object fdtrnsOrcamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 19
  end
  object fdqryLISTA_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_selecionar_nfce,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_nf,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_nota_fiscal.nf_status,    '
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_orcamento.orc_desconto_valor,'
      '    tb_orcamento.orc_indicador_desconto,'
      '    tb_orcamento.orc_acrescimo_valor,'
      '    tb_orcamento.orc_indicador_acrescimo,'
      '    tb_orcamento.orc_valor_parcelado,'
      '    tb_orcamento.orc_nr_parcelas,'
      '    tb_orcamento.orc_valor_parcela,'
      '    tb_orcamento.orc_observacao,'
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_dt_faturamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_valor_troco,'
      '    tb_orcamento.orc_valor_pago,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_ecf,'
      '    tb_orcamento.orc_fechamento_caixa,    '
      '    tb_orcamento.orc_valor_comissao,   '
      '    tb_orcamento.orc_perc_comissao,   '
      '    tb_orcamento.orc_tipo_movimento,'
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_nome'
      
        '                                                  else tb_client' +
        'e.cli_rsocial_nome'
      '    end as cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_complemento,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_ecf.ecf_descricao,'
      '    tb_usuario.usu_nome,'
      '    tb_comissionado.com_id,'
      '    tb_comissionado.com_nome_desc,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_fantasia_apelido,'
      '    tb_orcamento.orc_mesa,'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_status_delivery,'
      '    tb_colaborador.col_apelido,'
      '    case tb_orcamento.orc_tipo_entrega when '#39'E'#39' then '#39'ENTREGA'#39
      '                                       when '#39'R'#39' then '#39'RETIRADA'#39
      '                                       else '#39'INDEFINIDO'#39
      '    end as orc_tipo_entrega,'
      '    case tb_orcamento.orc_tipo_venda when '#39'D'#39' then '#39'DELIVERY'#39
      '                                     else '#39'NORMAL'#39
      '    end as orc_tipo_venda,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_modelo, '
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      
        '    case when tb_nota_fiscal_nfe.nfe_forma_emissao = 1 then '#39'NOR' +
        'MAL'#39
      
        '         when tb_nota_fiscal_nfe.nfe_forma_emissao = 9 then '#39'OFF' +
        '-LINE'#39
      '    end as nfe_forma_desc_emissao,'
      '    tb_orcamento.orc_nota_fiscal,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,'
      '    tb_cliente.cli_trabalho_endereco,'
      '    tb_cliente.cli_trabalho_numero,'
      '    tb_cliente.cli_trabalho_complemento,'
      '    tb_cliente.cli_trabalho_bairro,'
      '    tb_cliente.cli_trabalho_cep,'
      '    tb_cliente.cli_trabalho_razao,'
      '    tb_cliente.cli_trabalho_telefone,'
      '    tb_cliente.cli_trabalho_cidade,'
      '    tb_cliente.cli_trabalho_uf,'
      '    tb_orcamento.orc_usu_cancelou,'
      '    tb_orcamento.orc_usu_dt_cancelado,'
      
        '    (select vforma_pgto from sp_lista_pgto_pre_venda(tb_orcament' +
        'o.orc_empresa, tb_orcamento.orc_id)) as orc_lista_pgto,'
      '    case when tb_orcamento.orc_tipo_venda = '#39'N'#39' then '#39'NAO'#39
      '         when tb_orcamento.orc_tipo_venda = '#39'D'#39' then '#39'NAO'#39
      '         else '#39'SIM'#39
      '    end as orc_devolvido'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_usuario on (tb_orcamento.orc_usuario = tb_' +
        'usuario.usu_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      
        '   left outer join tb_comissionado on (tb_orcamento.orc_empresa ' +
        '= tb_comissionado.com_empresa) and (tb_orcamento.orc_comissionad' +
        'o = tb_comissionado.com_id)'
      
        '   left outer join tb_colaborador on (tb_orcamento.orc_empresa =' +
        ' tb_colaborador.col_empresa) and (tb_orcamento.orc_entregador = ' +
        'tb_colaborador.col_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_orcamento.orc_empresa) and (tb_nota_fiscal.nf_id = tb_orcam' +
        'ento.orc_nota_fiscal) and (tb_nota_fiscal.nf_status <> '#39'C'#39')'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_dt_emissao = :orc_dt_emissao)'
      '   and '
      '      (tb_orcamento.orc_ecf = :orc_ecf)'
      '   and'
      '      ((tb_nota_fiscal.nf_status <> '#39'C'#39')'
      '   and'
      '      (tb_nota_fiscal.nf_status <> '#39'T'#39')'
      '   and'
      '      (tb_nota_fiscal.nf_status <> '#39'E'#39'))'
      '   )'
      'order by tb_orcamento.orc_id desc'
      ''
      '')
    Left = 379
    Top = 73
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'ORC_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTOORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTOORC_SELECIONAR_NFCE: TStringField
      FieldName = 'ORC_SELECIONAR_NFCE'
      Origin = 'ORC_SELECIONAR_NFCE'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTOORC_NR_ITENS: TBCDField
      DisplayLabel = 'Qtde itens'
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      DisplayLabel = 'Indicador Desconto'
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_PARCELADO: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_ORCAMENTOORC_NR_PARCELAS: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_PARCELA: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryLISTA_ORCAMENTOORC_OBSERVACAO: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOORC_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryLISTA_ORCAMENTOORC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryLISTA_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORCAMENTOORC_DT_FATURAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'ORC_DT_FATURAMENTO'
      Origin = 'ORC_DT_FATURAMENTO'
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_TROCO: TBCDField
      DisplayLabel = 'Valor Troco'
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_PAGO: TBCDField
      DisplayLabel = 'Valor Pago'
      DisplayWidth = 19
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryLISTA_ORCAMENTOORC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryLISTA_ORCAMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOORC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_ECF: TIntegerField
      DisplayLabel = 'ECF'
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryLISTA_ORCAMENTOECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ORCAMENTOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOCOM_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTOCOM_NOME_DESC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryLISTA_ORCAMENTOORC_FECHAMENTO_CAIXA: TIntegerField
      DisplayLabel = 'C'#243'd. Fechamento de Caixa.'
      FieldName = 'ORC_FECHAMENTO_CAIXA'
      Origin = 'ORC_FECHAMENTO_CAIXA'
    end
    object fdqryLISTA_ORCAMENTOORC_TIPO_MOVIMENTO: TStringField
      DisplayLabel = 'Tipo de Movimento'
      FieldName = 'ORC_TIPO_MOVIMENTO'
      Origin = 'ORC_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'ORC_VALOR_COMISSAO'
      Origin = 'ORC_VALOR_COMISSAO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTOORC_PERC_COMISSAO: TBCDField
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'ORC_PERC_COMISSAO'
      Origin = 'ORC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_NR_NF: TIntegerField
      DisplayLabel = 'NF Consumidor'
      FieldName = 'ORC_NR_NF'
      Origin = 'ORC_NR_NF'
    end
    object fdqryLISTA_ORCAMENTOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryLISTA_ORCAMENTOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ORCAMENTOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTOORC_MESA: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryLISTA_ORCAMENTOORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryLISTA_ORCAMENTOCOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Entregador'
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTOORC_TIPO_ENTREGA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Entrega'
      DisplayWidth = 10
      FieldName = 'ORC_TIPO_ENTREGA'
      Origin = 'ORC_TIPO_ENTREGA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTOORC_STATUS_DELIVERY: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status Delivery'
      FieldName = 'ORC_STATUS_DELIVERY'
      Origin = 'ORC_STATUS_DELIVERY'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTOORC_TIPO_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Venda'
      FieldName = 'ORC_TIPO_VENDA'
      Origin = 'ORC_TIPO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryLISTA_ORCAMENTONF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTONF_DATA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTONFE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTONFE_FORMA_DESC_EMISSAO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'NFE_FORMA_DESC_EMISSAO'
      Origin = 'NFE_FORMA_DESC_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryLISTA_ORCAMENTOORC_NOTA_FISCAL: TIntegerField
      FieldName = 'ORC_NOTA_FISCAL'
      Origin = 'ORC_NOTA_FISCAL'
    end
    object fdqryLISTA_ORCAMENTONF_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTONF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryNFE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryLISTA_ORCAMENTONF_HORA_SAIDA: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTONF_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_ORCAMENTONF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTOCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_ENDERECO'
      Origin = 'CLI_TRABALHO_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_NUMERO'
      Origin = 'CLI_TRABALHO_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_COMPLEMENTO'
      Origin = 'CLI_TRABALHO_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_BAIRRO'
      Origin = 'CLI_TRABALHO_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_CEP'
      Origin = 'CLI_TRABALHO_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_RAZAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_RAZAO'
      Origin = 'CLI_TRABALHO_RAZAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_TELEFONE'
      Origin = 'CLI_TRABALHO_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_CIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_CIDADE'
      Origin = 'CLI_TRABALHO_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ORCAMENTOCLI_TRABALHO_UF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_UF'
      Origin = 'CLI_TRABALHO_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryLISTA_ORCAMENTOORC_USU_CANCELOU: TStringField
      DisplayLabel = 'Cancelado por'
      FieldName = 'ORC_USU_CANCELOU'
      Origin = 'ORC_USU_CANCELOU'
      Size = 100
    end
    object fdqryLISTA_ORCAMENTOORC_USU_DT_CANCELADO: TSQLTimeStampField
      DisplayLabel = 'Dt. Cancelado'
      FieldName = 'ORC_USU_DT_CANCELADO'
      Origin = 'ORC_USU_DT_CANCELADO'
    end
    object fdqryLISTA_ORCAMENTOORC_LISTA_PGTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Lista Pagamento(s)'
      DisplayWidth = 100
      FieldName = 'ORC_LISTA_PGTO'
      Origin = 'ORC_LISTA_PGTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryLISTA_ORCAMENTOORC_DEVOLVIDO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Devolu'#231#227'o'
      FieldName = 'ORC_DEVOLVIDO'
      Origin = 'ORC_DEVOLVIDO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_ORCAMENTONF_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object fdqryTB_ORCAMENTO: TFDQuery
    OnCalcFields = fdqryTB_ORCAMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.*,'
      '    tb_vendedor.vdr_comissao      '
      'from tb_orcamento'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_id = :orc_id)'
      '   )')
    Left = 379
    Top = 167
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ORCAMENTOORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORCAMENTOORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ORCAMENTOORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_VALOR_PARCELADO: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_ORCAMENTOORC_NR_PARCELAS: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object fdqryTB_ORCAMENTOORC_VALOR_PARCELA: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryTB_ORCAMENTOORC_OBSERVACAO: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object fdqryTB_ORCAMENTOORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryTB_ORCAMENTOORC_COMISSIONADO: TIntegerField
      FieldName = 'ORC_COMISSIONADO'
      Origin = 'ORC_COMISSIONADO'
    end
    object fdqryTB_ORCAMENTOORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryTB_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryTB_ORCAMENTOORC_DT_FATURAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_FATURAMENTO'
      Origin = 'ORC_DT_FATURAMENTO'
    end
    object fdqryTB_ORCAMENTOORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_VALOR_TROCO: TBCDField
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_VALOR_PAGO: TBCDField
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE: TIntegerField
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryTB_ORCAMENTOORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryTB_ORCAMENTOFC_NR_ITENS: TIntegerField
      DisplayLabel = 'Qtde Itens'
      FieldKind = fkInternalCalc
      FieldName = 'FC_NR_ITENS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_PAGO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_TROCO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TROCO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_FALTA: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_FALTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Size = 0
    end
    object fdqryTB_ORCAMENTOORC_ECF: TIntegerField
      DisplayLabel = 'ECF'
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_EXPORTADO: TCurrencyField
      Alignment = taCenter
      DisplayLabel = 'Total Exportado'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_EXPORTADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_QTDE_ITENS_EXPORTAR: TIntegerField
      Alignment = taCenter
      FieldKind = fkInternalCalc
      FieldName = 'FC_QTDE_ITENS_EXPORTAR'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_ORCAMENTOFC_SUB_TOTAL: TCurrencyField
      DisplayLabel = 'Sub Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_DESC_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESC_RAT'
    end
    object fdqryTB_ORCAMENTOFC_VALOR_ACRES_RAT: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ACRES_RAT'
    end
    object fdqryTB_ORCAMENTOORC_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'ORC_FECHAMENTO_CAIXA'
      Origin = 'ORC_FECHAMENTO_CAIXA'
    end
    object fdqryTB_ORCAMENTOORC_TIPO_MOVIMENTO: TStringField
      FieldName = 'ORC_TIPO_MOVIMENTO'
      Origin = 'ORC_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOVDR_COMISSAO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_COMISSAO'
      Origin = 'VDR_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_PERC_COMISSAO: TBCDField
      FieldName = 'ORC_PERC_COMISSAO'
      Origin = 'ORC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_ACRESC: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_ACRESC'
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
    end
    object fdqryTB_ORCAMENTOORC_NR_NF: TIntegerField
      FieldName = 'ORC_NR_NF'
      Origin = 'ORC_NR_NF'
    end
    object fdqryTB_ORCAMENTOORC_NF_DATA: TDateField
      FieldName = 'ORC_NF_DATA'
      Origin = 'ORC_NF_DATA'
    end
    object fdqryTB_ORCAMENTOORC_TABELA_PRECO: TIntegerField
      FieldName = 'ORC_TABELA_PRECO'
      Origin = 'ORC_TABELA_PRECO'
    end
    object fdqryTB_ORCAMENTOORC_TABELA_PRECO_VALOR: TCurrencyField
      FieldName = 'ORC_TABELA_PRECO_VALOR'
      Origin = 'ORC_TABELA_PRECO_VALOR'
    end
    object fdqryTB_ORCAMENTOORC_TABELA_PRECO_TIPO: TStringField
      FieldName = 'ORC_TABELA_PRECO_TIPO'
      Origin = 'ORC_TABELA_PRECO_TIPO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO: TStringField
      FieldName = 'ORC_CLIENTE_AVULSO'
      Origin = 'ORC_CLIENTE_AVULSO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_NOME: TStringField
      FieldName = 'ORC_CLIENTE_NOME'
      Origin = 'ORC_CLIENTE_NOME'
      Size = 100
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_ENDERECO: TStringField
      FieldName = 'ORC_CLIENTE_ENDERECO'
      Origin = 'ORC_CLIENTE_ENDERECO'
      Size = 100
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_BAIRRO: TStringField
      FieldName = 'ORC_CLIENTE_BAIRRO'
      Origin = 'ORC_CLIENTE_BAIRRO'
      Size = 30
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE: TStringField
      FieldName = 'ORC_CLIENTE_CIDADE'
      Origin = 'ORC_CLIENTE_CIDADE'
      Size = 30
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_TEL: TStringField
      FieldName = 'ORC_CLIENTE_TEL'
      Origin = 'ORC_CLIENTE_TEL'
      Size = 13
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF: TStringField
      FieldName = 'ORC_CLIENTE_CNPJ_CPF'
      Origin = 'ORC_CLIENTE_CNPJ_CPF'
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_IE_CI: TStringField
      FieldName = 'ORC_CLIENTE_IE_CI'
      Origin = 'ORC_CLIENTE_IE_CI'
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO: TStringField
      FieldName = 'ORC_CLIENTE_ESTADO'
      Origin = 'ORC_CLIENTE_ESTADO'
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_CEP: TStringField
      FieldName = 'ORC_CLIENTE_CEP'
      Origin = 'ORC_CLIENTE_CEP'
      Size = 10
    end
    object fdqryTB_ORCAMENTOORC_MESA: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryTB_ORCAMENTOORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryTB_ORCAMENTOORC_VALOR_COMISSAO: TBCDField
      FieldName = 'ORC_VALOR_COMISSAO'
      Origin = 'ORC_VALOR_COMISSAO'
      Precision = 18
    end
    object fdqryTB_ORCAMENTOORC_ENTREGADOR: TIntegerField
      FieldName = 'ORC_ENTREGADOR'
      Origin = 'ORC_ENTREGADOR'
    end
    object fdqryTB_ORCAMENTOORC_STATUS_DELIVERY: TStringField
      FieldName = 'ORC_STATUS_DELIVERY'
      Origin = 'ORC_STATUS_DELIVERY'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_TAXA_ENTREGA: TIntegerField
      FieldName = 'ORC_TAXA_ENTREGA'
      Origin = 'ORC_TAXA_ENTREGA'
    end
    object fdqryTB_ORCAMENTOORC_VLR_TAXA_ENTRGA: TBCDField
      FieldName = 'ORC_VLR_TAXA_ENTRGA'
      Origin = 'ORC_VLR_TAXA_ENTRGA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_TIPO_ENTREGA: TStringField
      FieldName = 'ORC_TIPO_ENTREGA'
      Origin = 'ORC_TIPO_ENTREGA'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_TIPO_VENDA: TStringField
      FieldName = 'ORC_TIPO_VENDA'
      Origin = 'ORC_TIPO_VENDA'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_PGTO_DELIVERY: TStringField
      FieldName = 'ORC_PGTO_DELIVERY'
      Origin = 'ORC_PGTO_DELIVERY'
      Size = 30
    end
    object fdqryTB_ORCAMENTOORC_ORDEM_DELIVERY: TIntegerField
      FieldName = 'ORC_ORDEM_DELIVERY'
      Origin = 'ORC_ORDEM_DELIVERY'
    end
    object fdqryTB_ORCAMENTOORC_PEDIDO_VENDA: TIntegerField
      FieldName = 'ORC_PEDIDO_VENDA'
      Origin = 'ORC_PEDIDO_VENDA'
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_NUMERO: TStringField
      FieldName = 'ORC_CLIENTE_NUMERO'
      Origin = 'ORC_CLIENTE_NUMERO'
      Size = 10
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_COMPLEMENTO: TStringField
      FieldName = 'ORC_CLIENTE_COMPLEMENTO'
      Origin = 'ORC_CLIENTE_COMPLEMENTO'
      Size = 80
    end
    object fdqryTB_ORCAMENTOORC_CLIENTE_COD_CIDADE: TIntegerField
      FieldName = 'ORC_CLIENTE_COD_CIDADE'
      Origin = 'ORC_CLIENTE_COD_CIDADE'
    end
    object fdqryTB_ORCAMENTOORC_NOTA_FISCAL: TIntegerField
      FieldName = 'ORC_NOTA_FISCAL'
      Origin = 'ORC_NOTA_FISCAL'
    end
    object fdqryTB_ORCAMENTOORC_VALOR_COMISSAO_SUP: TBCDField
      FieldName = 'ORC_VALOR_COMISSAO_SUP'
      Origin = 'ORC_VALOR_COMISSAO_SUP'
      Precision = 18
    end
    object fdqryTB_ORCAMENTOORC_PERC_COMISSAO_SUP: TBCDField
      FieldName = 'ORC_PERC_COMISSAO_SUP'
      Origin = 'ORC_PERC_COMISSAO_SUP'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOORC_SUPERVISOR: TIntegerField
      FieldName = 'ORC_SUPERVISOR'
      Origin = 'ORC_SUPERVISOR'
    end
    object fdqryTB_ORCAMENTOORC_USU_CANCELOU: TStringField
      FieldName = 'ORC_USU_CANCELOU'
      Origin = 'ORC_USU_CANCELOU'
      Size = 100
    end
    object fdqryTB_ORCAMENTOORC_USU_DT_CANCELADO: TSQLTimeStampField
      FieldName = 'ORC_USU_DT_CANCELADO'
      Origin = 'ORC_USU_DT_CANCELADO'
    end
    object fdqryTB_ORCAMENTOORC_PLATAFORMA: TIntegerField
      FieldName = 'ORC_PLATAFORMA'
      Origin = 'ORC_PLATAFORMA'
    end
    object fdqryTB_ORCAMENTOORC_PEDIDO_DIA: TIntegerField
      FieldName = 'ORC_PEDIDO_DIA'
      Origin = 'ORC_PEDIDO_DIA'
    end
    object fdqryTB_ORCAMENTOORC_GARCON: TIntegerField
      FieldName = 'ORC_GARCON'
      Origin = 'ORC_GARCON'
    end
    object fdqryTB_ORCAMENTOORC_FECHAMENTO: TSQLTimeStampField
      FieldName = 'ORC_FECHAMENTO'
      Origin = 'ORC_FECHAMENTO'
    end
    object fdqryTB_ORCAMENTOORC_INICIO_MOVIMENTACAO: TSQLTimeStampField
      FieldName = 'ORC_INICIO_MOVIMENTACAO'
      Origin = 'ORC_INICIO_MOVIMENTACAO'
    end
    object fdqryTB_ORCAMENTOORC_TERMINO_MOVIMENTACAO: TSQLTimeStampField
      FieldName = 'ORC_TERMINO_MOVIMENTACAO'
      Origin = 'ORC_TERMINO_MOVIMENTACAO'
    end
    object fdqryTB_ORCAMENTOORC_REL_GERENCIAL: TStringField
      FieldName = 'ORC_REL_GERENCIAL'
      Origin = 'ORC_REL_GERENCIAL'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_REL_GERENCIAL_COO: TIntegerField
      FieldName = 'ORC_REL_GERENCIAL_COO'
      Origin = 'ORC_REL_GERENCIAL_COO'
    end
    object fdqryTB_ORCAMENTOORC_REL_GERENCIAL_CER: TIntegerField
      FieldName = 'ORC_REL_GERENCIAL_CER'
      Origin = 'ORC_REL_GERENCIAL_CER'
    end
    object fdqryTB_ORCAMENTOORC_SELECIONADO: TStringField
      FieldName = 'ORC_SELECIONADO'
      Origin = 'ORC_SELECIONADO'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_SUBSTITUIR: TStringField
      FieldName = 'ORC_SUBSTITUIR'
      Origin = 'ORC_SUBSTITUIR'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_SUBSTITUIR_PEDIDO: TIntegerField
      FieldName = 'ORC_SUBSTITUIR_PEDIDO'
      Origin = 'ORC_SUBSTITUIR_PEDIDO'
    end
    object fdqryTB_ORCAMENTOORC_SUBSTITUIR_NFCE: TIntegerField
      FieldName = 'ORC_SUBSTITUIR_NFCE'
      Origin = 'ORC_SUBSTITUIR_NFCE'
    end
    object fdqryTB_ORCAMENTOORC_NUMERO_PESSOAS: TIntegerField
      FieldName = 'ORC_NUMERO_PESSOAS'
      Origin = 'ORC_NUMERO_PESSOAS'
    end
    object fdqryTB_ORCAMENTOORC_SELECIONAR_NFCE: TStringField
      FieldName = 'ORC_SELECIONAR_NFCE'
      Origin = 'ORC_SELECIONAR_NFCE'
      Size = 1
    end
    object fdqryTB_ORCAMENTOORC_FECHAMENTO_HOTEL: TIntegerField
      FieldName = 'ORC_FECHAMENTO_HOTEL'
      Origin = 'ORC_FECHAMENTO_HOTEL'
    end
    object fdqryTB_ORCAMENTOORC_MOTIVO_CANCELOU: TStringField
      FieldName = 'ORC_MOTIVO_CANCELOU'
      Origin = 'ORC_MOTIVO_CANCELOU'
      Size = 100
    end
    object fdqryTB_ORCAMENTOORC_PLACA: TStringField
      FieldName = 'ORC_PLACA'
      Origin = 'ORC_PLACA'
      Size = 8
    end
  end
  object dsLISTA_ORCAMENTO: TDataSource
    DataSet = fdqryLISTA_ORCAMENTO
    Left = 379
    Top = 120
  end
  object dsTB_ORCAMENTO: TDataSource
    DataSet = fdqryTB_ORCAMENTO
    Left = 379
    Top = 217
  end
  object dsLISTA_ORCAMENTO_ITEM: TDataSource
    DataSet = fdqryLISTA_ORCAMENTO_ITEM
    Left = 379
    Top = 312
  end
  object fdqryLISTA_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    UpdateOptions.KeyFields = 'ORCI_EMPRESA;ORCI_ORCAMENTO;ORCI_SEQUENCIAL'
    SQL.Strings = (
      'select'
      '    row_number() over ('
      '        partition by oi.orci_orcamento'
      '        order by oi.orci_sequencial'
      '    ) as orci_linha,'
      ''
      '    oi.orci_empresa,'
      '    oi.orci_orcamento,'
      '    oi.orci_sequencial,'
      '    oi.orci_produto,'
      '    oi.orci_obs_item,'
      '    oi.orci_unidade,'
      '    oi.orci_quantidade,'
      '    oi.orci_volumes,'
      '    oi.orci_valor_unitario,'
      '    oi.orci_valor_unitario_produto,'
      '    oi.orci_status,'
      '    oi.orci_sub_total,'
      '    oi.orci_valor_total,'
      '    oi.orci_indicador_desconto,'
      '    oi.orci_indicador_acrescimo,'
      '    oi.orci_valor_desconto,'
      '    oi.orci_valor_acrescimo,'
      '    pt.prdt_icms_cst as orci_tributacao,'
      '    pt.prdt_icms_aliq as orci_aliquota,'
      '    oi.orci_produto_digitado,'
      '    oi.orci_grade,'
      '    oi.orci_importar,'
      '    oi.orci_desconto_rateado,'
      '    oi.orci_acrescimo_rateado,'
      '    oi.orci_comissao,'
      '    oi.orci_fator_conversao,'
      '    oi.orci_qtde_conversao,'
      '    oi.orci_impresso,'
      '    oi.orci_vendedor,'
      '    oi.orci_status_controle,'
      
        '    coalesce(oi.orci_qtde_estoque, oi.orci_quantidade) as orci_q' +
        'tde_estoque,'
      ''
      '    case'
      '        when oi.orci_identificacao > 0'
      '        then (p.prd_descricao || '#39' '#39' || ppl.prpl_identificacao)'
      '        else p.prd_descricao'
      '    end as prd_descricao,'
      ''
      '    p.prd_comissao_perc,'
      ''
      '    case p.prd_calcula_comissao'
      '        when '#39'S'#39' then '#39'SIM'#39
      '        when '#39'N'#39' then '#39'N'#195'O'#39
      '    end as prd_calcula_comissao,'
      ''
      '    p.prd_aplica_desconto,'
      '    p.prd_foto,'
      '    p.prd_tipo_produto,'
      '    p.prd_utilizar_grade,'
      '    pt.prdt_icms_csosn,'
      '    g.gra_descricao,'
      '    pgi.prdgi_descricao,'
      '    mp.mdp_descricao,'
      '    n.ncm_status,'
      ''
      '    ('
      '        select first 1 pcb.prdc_cod_barras'
      '        from tb_prod_codigo_barras pcb'
      '        where pcb.prdc_empresa = :orci_empresa'
      '          and pcb.prdc_produto = oi.orci_produto'
      '          and pcb.prdc_principal = '#39'S'#39
      '    ) as prd_cod_barras'
      ''
      'from tb_orcamento_item oi'
      ''
      'left join tb_orcamento o'
      '       on o.orc_empresa = oi.orci_empresa'
      '      and o.orc_id      = oi.orci_orcamento'
      ''
      'left join tb_produto p'
      '       on p.prd_empresa = oi.orci_empresa'
      '      and p.prd_id      = oi.orci_produto'
      ''
      'left join tb_produto_tributo pt'
      '       on pt.prdt_empresa = p.prd_empresa'
      '      and pt.prdt_produto = p.prd_id'
      ''
      'left join tb_grade g'
      '       on g.gra_empresa = oi.orci_empresa'
      '      and g.gra_id      = oi.orci_grade'
      ''
      'left join tb_produto_grade_identificacao pgi'
      '       on pgi.prdgi_empresa   = oi.orci_empresa'
      '      and pgi.prdgi_produto   = oi.orci_produto'
      '      and pgi.prdgi_grade     = oi.orci_grade'
      '      and pgi.prdgi_sequencia = oi.orci_grade_ident'
      ''
      'left join tb_produto_modo_preparo pmp'
      '       on pmp.prmp_empresa      = oi.orci_empresa'
      '      and pmp.prmp_produto      = oi.orci_produto'
      '      and pmp.prmp_modo_preparo = oi.orci_modo_preparo'
      ''
      'left join tb_modo_preparado mp'
      '       on mp.mdp_empresa = oi.orci_empresa'
      '      and mp.mdp_id      = pmp.prmp_modo_preparo'
      ''
      'left join tb_ncm n'
      '       on n.ncm_codigo = p.prd_ncm'
      ''
      'left join tb_prod_preco_licitacao ppl'
      '       on ppl.prpl_empresa = oi.orci_empresa'
      '      and ppl.prpl_cliente = o.orc_cliente'
      '      and ppl.prpl_produto = oi.orci_produto'
      '      and ppl.prpl_id      = oi.orci_identificacao'
      ''
      'where'
      '    oi.orci_empresa   = :orci_empresa'
      'and oi.orci_orcamento = :orci_orcamento'
      ''
      'order by'
      '    oi.orci_sequencial desc;')
    Left = 379
    Top = 264
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTO_ITEMORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Seq'
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 4
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VOLUMES: TIntegerField
      FieldName = 'ORCI_VOLUMES'
      Origin = 'ORCI_VOLUMES'
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Valor Un'
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORCI_INDICADOR_DESCONTO'
      Origin = 'ORCI_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORCI_INDICADOR_ACRESCIMO'
      Origin = 'ORCI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desc.'
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'sc.'
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_TRIBUTACAO: TStringField
      Alignment = taCenter
      DisplayLabel = 'Trib.'
      FieldName = 'ORCI_TRIBUTACAO'
      Origin = 'ORCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_ALIQUOTA: TBCDField
      DisplayLabel = 'Aliquota (%)'
      FieldName = 'ORCI_ALIQUOTA'
      Origin = 'ORCI_ALIQUOTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_PRODUTO_DIGITADO: TStringField
      DisplayLabel = 'Codigo Digitado'
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_GRADE: TIntegerField
      FieldName = 'ORCI_GRADE'
      Origin = 'ORCI_GRADE'
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_IMPORTAR: TStringField
      DisplayLabel = 'Exportar'
      FieldName = 'ORCI_IMPORTAR'
      Origin = 'ORCI_IMPORTAR'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField
      DisplayLabel = 'Observa'#231#227'o Item'
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 100
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_APLICA_DESCONTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Aplica Desconto'
      FieldName = 'PRD_APLICA_DESCONTO'
      Origin = 'PRD_APLICA_DESCONTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO: TBCDField
      DisplayLabel = 'Desconto Rateado'
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO: TBCDField
      DisplayLabel = 'Acr'#233'scimo Rateado'
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_COMISSAO_PERC: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'PRD_COMISSAO_PERC'
      Origin = 'PRD_COMISSAO_PERC'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'ORCI_COMISSAO'
      Origin = 'ORCI_COMISSAO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_CALCULA_COMISSAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Calcula Comiss'#227'o'
      DisplayWidth = 3
      FieldName = 'PRD_CALCULA_COMISSAO'
      Origin = 'PRD_CALCULA_COMISSAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Conv.'
      FieldName = 'ORCI_FATOR_CONVERSAO'
      Origin = 'ORCI_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_CONVERSAO: TBCDField
      DisplayLabel = 'Qtde Conv.'
      FieldName = 'ORCI_QTDE_CONVERSAO'
      Origin = 'ORCI_QTDE_CONVERSAO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_QTDE_ESTOQUE: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Qtde Estoque'
      FieldName = 'ORCI_QTDE_ESTOQUE'
      Origin = 'ORCI_QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_FOTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 500
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_UNITARIO_PRODUTO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO_PRODUTO'
      Origin = 'ORCI_VALOR_UNITARIO_PRODUTO'
      Precision = 18
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_IMPRESSO: TStringField
      FieldName = 'ORCI_IMPRESSO'
      Origin = 'ORCI_IMPRESSO'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_VENDEDOR: TIntegerField
      FieldName = 'ORCI_VENDEDOR'
      Origin = 'ORCI_VENDEDOR'
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRDGI_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDGI_DESCRICAO'
      Origin = 'PRDGI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_UTILIZAR_GRADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMMDP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'MDP_DESCRICAO'
      Origin = 'MDP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_STATUS_CONTROLE: TStringField
      FieldName = 'ORCI_STATUS_CONTROLE'
      Origin = 'ORCI_STATUS_CONTROLE'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRDT_ICMS_CSOSN: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CSOSN'
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_ORCAMENTO_ITEMNCM_STATUS: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status NCM'
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_ITEMPRD_COD_BARRAS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_ORCAMENTO_ITEMORCI_LINHA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_LINHA'
      Origin = 'ORCI_LINHA'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object fdqryPESQUISA_CUPOM_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_cupom_fiscal_item.cfii_empresa,'
      '    tb_cupom_fiscal_item.cfii_ecf, '
      '    tb_cupom_fiscal_item.cfii_cupom_fiscal,'
      '    tb_cupom_fiscal_item.cfii_sequencial,'
      '    tb_cupom_fiscal_item.cfii_produto,'
      '    tb_cupom_fiscal_item.cfii_unidade,'
      '    tb_cupom_fiscal_item.cfii_quantidade,'
      '    tb_cupom_fiscal_item.cfii_volumes,'
      '    tb_cupom_fiscal_item.cfii_valor_unitario,'
      '    tb_cupom_fiscal_item.cfii_situacao,'
      '    tb_cupom_fiscal_item.cfii_sub_total,'
      '    tb_cupom_fiscal_item.cfii_valor_total,'
      '    tb_cupom_fiscal_item.cfii_indicador_desconto,'
      '    tb_cupom_fiscal_item.cfii_indicador_acrescimo,'
      '    tb_cupom_fiscal_item.cfii_valor_desconto,'
      '    tb_cupom_fiscal_item.cfii_valor_acrescimo,'
      '    tb_cupom_fiscal_item.cfii_tributacao,'
      '    tb_cupom_fiscal_item.cfii_aliquota,'
      '    tb_cupom_fiscal_item.cfii_produto_digitado,'
      '    tb_produto.prd_descricao'
      'from tb_cupom_fiscal_item'
      
        '   left outer join tb_produto on (tb_cupom_fiscal_item.cfii_empr' +
        'esa = tb_produto.prd_empresa) and (tb_cupom_fiscal_item.cfii_pro' +
        'duto = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)'
      '   and '
      '      (tb_cupom_fiscal_item.cfii_ecf = :cfii_ecf)'
      '   and '
      
        '      (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_cupom_fisc' +
        'al)'
      '   and '
      '      (tb_cupom_fiscal_item.cfii_produto = :cfii_produto) '
      '   and'
      '      (tb_cupom_fiscal_item.cfii_situacao = '#39'A'#39') '
      '   )')
    Left = 529
    Top = 73
    ParamData = <
      item
        Name = 'CFII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CFII_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFII_CUPOM_FISCAL'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CFII_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CUPOM_ITEMCFII_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CFII_EMPRESA'
      Origin = 'CFII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_ECF: TIntegerField
      DisplayLabel = 'C'#243'd. ECF'
      FieldName = 'CFII_ECF'
      Origin = 'CFII_ECF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_CUPOM_FISCAL: TIntegerField
      DisplayLabel = 'C'#243'd. Cupom'
      FieldName = 'CFII_CUPOM_FISCAL'
      Origin = 'CFII_CUPOM_FISCAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_SEQUENCIAL: TIntegerField
      DisplayLabel = 'Sequencial'
      FieldName = 'CFII_SEQUENCIAL'
      Origin = 'CFII_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CFII_PRODUTO'
      Origin = 'CFII_PRODUTO'
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_UNIDADE: TStringField
      DisplayLabel = 'Unid.'
      DisplayWidth = 4
      FieldName = 'CFII_UNIDADE'
      Origin = 'CFII_UNIDADE'
      Size = 4
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_QUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'CFII_QUANTIDADE'
      Origin = 'CFII_QUANTIDADE'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VOLUMES: TIntegerField
      DisplayLabel = 'Volumes'
      FieldName = 'CFII_VOLUMES'
      Origin = 'CFII_VOLUMES'
      EditFormat = ',0.0000'
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_UNITARIO: TBCDField
      DisplayLabel = 'Unit'#225'rio'
      FieldName = 'CFII_VALOR_UNITARIO'
      Origin = 'CFII_VALOR_UNITARIO'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CFII_SITUACAO'
      Origin = 'CFII_SITUACAO'
      Size = 1
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_SUB_TOTAL: TBCDField
      DisplayLabel = 'SubTotal'
      FieldName = 'CFII_SUB_TOTAL'
      Origin = 'CFII_SUB_TOTAL'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Total Item'
      FieldName = 'CFII_VALOR_TOTAL'
      Origin = 'CFII_VALOR_TOTAL'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_INDICADOR_DESCONTO: TStringField
      FieldName = 'CFII_INDICADOR_DESCONTO'
      Origin = 'CFII_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'CFII_INDICADOR_ACRESCIMO'
      Origin = 'CFII_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_DESCONTO: TBCDField
      FieldName = 'CFII_VALOR_DESCONTO'
      Origin = 'CFII_VALOR_DESCONTO'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_VALOR_ACRESCIMO: TBCDField
      DisplayLabel = 'Acr'#233'simo'
      FieldName = 'CFII_VALOR_ACRESCIMO'
      Origin = 'CFII_VALOR_ACRESCIMO'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_TRIBUTACAO: TStringField
      DisplayLabel = 'Trib.'
      FieldName = 'CFII_TRIBUTACAO'
      Origin = 'CFII_TRIBUTACAO'
      Size = 5
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_ALIQUOTA: TBCDField
      DisplayLabel = 'Al'#237'quota'
      FieldName = 'CFII_ALIQUOTA'
      Origin = 'CFII_ALIQUOTA'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CUPOM_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CUPOM_ITEMCFII_PRODUTO_DIGITADO: TStringField
      DisplayLabel = 'C'#243'digo Digitado'
      FieldName = 'CFII_PRODUTO_DIGITADO'
      Origin = 'CFII_PRODUTO_DIGITADO'
    end
  end
  object fdqryPESQUISA_PRODUTO: TFDQuery
    FilterOptions = [foCaseInsensitive]
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    FetchOptions.AssignedValues = [evRowsetSize, evRecordCountMode]
    SQL.Strings = (
      'SELECT FIRST 1000'
      '    p.prd_empresa,'
      '    p.prd_status,'
      '    p.prd_id,'
      '    p.prd_grupo,'
      '    p.prd_utilizar_grade,'
      '    p.prd_descricao,'
      '    p.prd_referencia,'
      '    p.prd_un_venda,'
      '    p.prd_preco_venda_shopping,'
      ''
      '    CASE'
      '      WHEN :Tabela_preco = '#39'A'#39' THEN'
      
        '        CAST(ROUND(p.prd_preco_venda + (p.prd_preco_venda * CAST' +
        '(:Tabela_Valor AS NUMERIC(15,2)) / 100), 4) AS NUMERIC(15,4))'
      '      WHEN :Tabela_preco = '#39'D'#39' THEN'
      
        '        CAST(ROUND(p.prd_preco_venda - (p.prd_preco_venda * CAST' +
        '(:Tabela_Valor AS NUMERIC(15,2)) / 100), 4) AS NUMERIC(15,4))'
      
        '      WHEN (:Tabela_preco IN ('#39'A'#39','#39'D'#39')) AND (p.prd_especial = '#39'S' +
        #39') THEN'
      '        p.prd_preco_venda_varejo'
      '      ELSE'
      '        CAST(p.prd_preco_venda AS NUMERIC(15,4))'
      '    END AS prd_preco_venda,'
      ''
      '    CASE p.prd_controla_estoque'
      '      WHEN '#39'N'#39' THEN 0'
      '      ELSE COALESCE(p.prd_estoque, 0)'
      '    END AS estoque_produto,'
      ''
      '    CASE p.prd_controla_estoque'
      '      WHEN '#39'N'#39' THEN 0'
      '      ELSE COALESCE(p.prd_estoque_nf, 0)'
      '    END AS estoque_produto_nf,'
      ''
      '    cb.prdc_cod_barras AS prd_cod_barras'
      ''
      'FROM tb_produto p'
      'LEFT JOIN tb_prod_codigo_barras cb'
      '       ON cb.prdc_empresa  = p.prd_empresa'
      '      AND cb.prdc_produto  = p.prd_id'
      '      AND cb.prdc_principal = '#39'S'#39
      ''
      'WHERE'
      '      p.prd_empresa = :prd_empresa'
      '  AND p.prd_status <> '#39'I'#39
      ''
      'ORDER BY'
      '    p.prd_descricao;'
      '')
    Left = 529
    Top = 167
    ParamData = <
      item
        Name = 'TABELA_PRECO'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
        Value = Null
      end
      item
        Name = 'TABELA_VALOR'
        DataType = ftBCD
        Precision = 18
        NumericScale = 2
        ParamType = ptInput
      end
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PRODUTOPRD_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'PRD_STATUS'
      Origin = 'PRD_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PRODUTOPRD_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'digo Barras'
      FieldName = 'PRD_COD_BARRAS'
      Origin = 'PRD_COD_BARRAS'
    end
    object fdqryPESQUISA_PRODUTOPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPESQUISA_PRODUTOPRD_UN_VENDA: TStringField
      DisplayLabel = 'Und.'
      DisplayWidth = 4
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dep'#243'sito'
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOESTOQUE_PRODUTO_NF: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Loja'
      FieldName = 'ESTOQUE_PRODUTO_NF'
      Origin = 'ESTOQUE_PRODUTO_NF'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_GRUPO: TIntegerField
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      Visible = False
    end
    object fdqryPESQUISA_PRODUTOPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Visible = False
      Size = 1
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_CUSTO: TBCDField
      DisplayLabel = 'Pre'#231'o Custo'
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_PRECO_VENDA_SHOPPING: TBCDField
      DisplayLabel = 'Pre'#231'o Prazo'
      FieldName = 'PRD_PRECO_VENDA_SHOPPING'
      Origin = 'PRD_PRECO_VENDA_SHOPPING'
      DisplayFormat = ',0.00##'
      EditFormat = ',0.00##'
      Precision = 18
    end
    object fdqryPESQUISA_PRODUTOPRD_REFERENCIA: TStringField
      DisplayLabel = 'Refer'#234'ncia'
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
      Size = 50
    end
  end
  object dsPESQUISA_PRODUTO: TDataSource
    DataSet = fdqryPESQUISA_PRODUTO
    Left = 529
    Top = 217
  end
  object dsPESQUISA_CUPOM_ITEM: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CUPOM_ITEM
    Left = 529
    Top = 120
  end
  object fdqryPESQUISA_CLIENTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select'
      '    c.cli_empresa,'
      '    c.cli_id,'
      '    c.cli_tipo_pessoa,'
      '    c.cli_rsocial_nome,'
      '    c.cli_fantasia_apelido,'
      '    c.cli_cnpj_cpf,'
      '    c.cli_ie_rg,'
      '    c.cli_endereco,'
      '    c.cli_complemento,'
      '    c.cli_numero,'
      '    c.cli_bairro,'
      '    c.cli_cidade,'
      '    cid.cid_nome,'
      '    c.cli_cep,'
      '    est.est_sigla,'
      '    c.cli_telefone,'
      '    c.cli_celular,'
      '    c.cli_observacao,'
      '    c.cli_comprador_autorizado_1,'
      '    c.cli_comprador_autorizado_2,'
      '    c.cli_tel_comp_autorizado_1,'
      '    c.cli_tel_comp_autorizado_2,'
      '    c.cli_limite_credito,'
      '    c.cli_status,'
      '    c.cli_vendedor,'
      '    c.cli_supervisor,'
      '    c.cli_tabela_preco,'
      ''
      '    ('
      '      select first 1'
      '          v.vei_placa'
      '      from tb_cliente_veiculo cv'
      '      join tb_veiculo v'
      '        on v.vei_empresa = cv.cliv_empresa'
      '       and v.vei_id = cv.cliv_veiculo'
      '      where cv.cliv_empresa = c.cli_empresa'
      '        and cv.cliv_cliente = c.cli_id'
      '      order by v.vei_id'
      '    ) as vei_placa,'
      ''
      '    vd.vdr_fantasia_apelido,'
      ''
      '    coalesce(r.valor_vencido, 0) as valor_vencido,'
      '    coalesce(r.debito_cliente, 0) as debito_cliente'
      ''
      'from tb_cliente c'
      ''
      'left join tb_vendedor vd'
      '  on vd.vdr_empresa = c.cli_empresa'
      ' and vd.vdr_id = c.cli_vendedor'
      ''
      'left join tb_cidade cid'
      '  on cid.cid_id = c.cli_cidade'
      ''
      'left join tb_estado est'
      '  on est.est_id = cid.cid_estado'
      ''
      'left join ('
      '    select'
      '        rec.rec_empresa,'
      '        rec.rec_cliente,'
      ''
      '        sum('
      '            case'
      
        '              when rec.rec_dt_vencimento < current_date then rec' +
        '.rec_valor'
      '              else 0'
      '            end'
      '        ) as valor_vencido,'
      ''
      '        sum(rec.rec_valor) as debito_cliente'
      ''
      '    from tb_recebimento rec'
      '    where rec.rec_status in ('#39'AB'#39', '#39'PB'#39', '#39'BL'#39')'
      '      and rec.rec_tipo <> '#39'CR'#39
      '    group by'
      '        rec.rec_empresa,'
      '        rec.rec_cliente'
      ') r'
      '  on r.rec_empresa = c.cli_empresa'
      ' and r.rec_cliente = c.cli_id'
      ''
      'where c.cli_empresa = :cli_empresa'
      '  and c.cli_status = '#39'A'#39
      '  and ('
      '        (:pode_consultar = '#39'S'#39')'
      '        or'
      '        (:pode_consultar = '#39'N'#39' and c.cli_id = -1)'
      '      )'
      ''
      'order by c.cli_rsocial_nome')
    Left = 529
    Top = 264
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PODE_CONSULTAR'
        DataType = ftFixedChar
        ParamType = ptInput
        Size = 1
      end>
    object fdqryPESQUISA_CLIENTECLI_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLIENTECLI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CLIENTECLI_TIPO_PESSOA: TStringField
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      Size = 1
    end
    object fdqryPESQUISA_CLIENTECLI_RSOCIAL_NOME: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_FANTASIA_APELIDO: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      Size = 14
    end
    object fdqryPESQUISA_CLIENTECLI_IE_RG: TStringField
      DisplayLabel = 'I.E./RG'
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      Size = 18
    end
    object fdqryPESQUISA_CLIENTECLI_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECLI_COMPLEMENTO: TStringField
      DisplayLabel = 'Complento'
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
    end
    object fdqryPESQUISA_CLIENTECLI_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_CLIENTECLI_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_CLIENTECLI_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryPESQUISA_CLIENTECLI_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryPESQUISA_CLIENTEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_CLIENTECLI_TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryPESQUISA_CLIENTECLI_CELULAR: TStringField
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryPESQUISA_CLIENTECLI_OBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'CLI_OBSERVACAO'
      Origin = 'CLI_OBSERVACAO'
      Size = 2000
    end
    object fdqryPESQUISA_CLIENTECLI_COMPRADOR_AUTORIZADO_1: TStringField
      DisplayLabel = 'Pessoa Autorizada 1'
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_1'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_1'
      Size = 200
    end
    object fdqryPESQUISA_CLIENTECLI_COMPRADOR_AUTORIZADO_2: TStringField
      DisplayLabel = 'Pessoa Autorizada 2'
      FieldName = 'CLI_COMPRADOR_AUTORIZADO_2'
      Origin = 'CLI_COMPRADOR_AUTORIZADO_2'
      Size = 200
    end
    object fdqryPESQUISA_CLIENTECLI_LIMITE_CREDITO: TBCDField
      DisplayLabel = 'Limite de Cr'#233'dito'
      FieldName = 'CLI_LIMITE_CREDITO'
      Origin = 'CLI_LIMITE_CREDITO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLIENTECLI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_CLIENTECLI_VENDEDOR: TIntegerField
      DisplayLabel = 'C'#243'd. Vendedor'
      FieldName = 'CLI_VENDEDOR'
      Origin = 'CLI_VENDEDOR'
    end
    object fdqryPESQUISA_CLIENTEVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CLIENTECID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_CLIENTEVALOR_VENCIDO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_VENCIDO'
      Origin = 'VALOR_VENCIDO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLIENTEDEBITO_CLIENTE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'DEBITO_CLIENTE'
      Origin = 'DEBITO_CLIENTE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_CLIENTECLI_TEL_COMP_AUTORIZADO_1: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_1'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_1'
      Size = 12
    end
    object fdqryPESQUISA_CLIENTECLI_TEL_COMP_AUTORIZADO_2: TStringField
      FieldName = 'CLI_TEL_COMP_AUTORIZADO_2'
      Origin = 'CLI_TEL_COMP_AUTORIZADO_2'
      Size = 12
    end
    object fdqryPESQUISA_CLIENTECLI_SUPERVISOR: TIntegerField
      FieldName = 'CLI_SUPERVISOR'
      Origin = 'CLI_SUPERVISOR'
    end
    object fdqryPESQUISA_CLIENTECLI_TABELA_PRECO: TIntegerField
      FieldName = 'CLI_TABELA_PRECO'
      Origin = 'CLI_TABELA_PRECO'
    end
    object fdqryPESQUISA_CLIENTEVEI_PLACA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Placa'
      FieldName = 'VEI_PLACA'
      Origin = 'VEI_PLACA'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
  end
  object dsPESQUISA_CLIENTE: TDataSource
    DataSet = fdqryPESQUISA_CLIENTE
    Left = 529
    Top = 312
  end
  object fdmtbFormasPagto_1: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 687
    Top = 73
    object fdqryFormasPagto_1DESCRICAO: TStringField
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'DESCRICAO'
    end
    object fdqryFormasPagto_1ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Especie'
      FieldName = 'ESPECIE_MOEDA'
      Size = 2
    end
  end
  object dsFORMA_PAGTO: TDataSource
    AutoEdit = False
    DataSet = fdmtbFormasPagto_1
    Left = 687
    Top = 120
  end
  object fdqryLISTA_RECEBIMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_editado,'
      '    (tb_recebimento.rec_valor_editado) as rec_valor_original'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 687
    Top = 167
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField
      Alignment = taCenter
      DisplayLabel = 'Vencimento'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Documento'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Rec.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField
      DisplayLabel = 'Boleto'
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RECEBIMENTOREC_EDITADO: TStringField
      Alignment = taCenter
      FieldName = 'REC_EDITADO'
      Origin = 'REC_EDITADO'
      Size = 1
    end
    object fdqryLISTA_RECEBIMENTOREC_VALOR_ORIGINAL: TBCDField
      FieldName = 'REC_VALOR_ORIGINAL'
      Origin = 'REC_VALOR_EDITADO'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_RECEBIMENTO: TDataSource
    DataSet = fdqryLISTA_RECEBIMENTO
    Left = 687
    Top = 217
  end
  object fdqryTB_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select *'
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   and '
      '      (tb_ecf.ecf_id = :ecf_id)'
      '   )')
    Left = 64
    Top = 73
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_ECFECF_EMPRESA: TIntegerField
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECFECF_ID: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ECFECF_DESCRICAO: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryTB_ECFECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryTB_ECFECF_MODELO: TIntegerField
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
    end
    object fdqryTB_ECFECF_PORTA: TStringField
      FieldName = 'ECF_PORTA'
      Origin = 'ECF_PORTA'
    end
    object fdqryTB_ECFECF_VELOCIDADE: TIntegerField
      FieldName = 'ECF_VELOCIDADE'
      Origin = 'ECF_VELOCIDADE'
    end
    object fdqryTB_ECFECF_TIME_OUT: TIntegerField
      FieldName = 'ECF_TIME_OUT'
      Origin = 'ECF_TIME_OUT'
    end
    object fdqryTB_ECFECF_MD5: TStringField
      FieldName = 'ECF_MD5'
      Origin = 'ECF_MD5'
      Size = 50
    end
    object fdqryTB_ECFECF_MODELO_COMERCIAL: TStringField
      FieldName = 'ECF_MODELO_COMERCIAL'
      Origin = 'ECF_MODELO_COMERCIAL'
      Size = 30
    end
    object fdqryTB_ECFECF_MARCA: TStringField
      FieldName = 'ECF_MARCA'
      Origin = 'ECF_MARCA'
      Size = 30
    end
    object fdqryTB_ECFECF_NUMERO_CX: TStringField
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryTB_ECFECF_STATUS: TStringField
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object fdqryTB_ECFECF_DATA_CADASTRO: TDateField
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
    object fdqryTB_ECFECF_INTERVALO: TIntegerField
      FieldName = 'ECF_INTERVALO'
      Origin = 'ECF_INTERVALO'
    end
    object fdqryTB_ECFECF_SOFT_HOUSE: TIntegerField
      FieldName = 'ECF_SOFT_HOUSE'
      Origin = 'ECF_SOFT_HOUSE'
    end
    object fdqryTB_ECFECF_CODIGO_CONSUMIDOR: TIntegerField
      FieldName = 'ECF_CODIGO_CONSUMIDOR'
      Origin = 'ECF_CODIGO_CONSUMIDOR'
    end
    object fdqryTB_ECFECF_BAL_MODELO: TIntegerField
      FieldName = 'ECF_BAL_MODELO'
      Origin = 'ECF_BAL_MODELO'
    end
    object fdqryTB_ECFECF_BAL_PORTA: TStringField
      FieldName = 'ECF_BAL_PORTA'
      Origin = 'ECF_BAL_PORTA'
    end
    object fdqryTB_ECFECF_BAL_VELOCIDADE: TStringField
      FieldName = 'ECF_BAL_VELOCIDADE'
      Origin = 'ECF_BAL_VELOCIDADE'
      Size = 10
    end
    object fdqryTB_ECFECF_BAL_DATA: TStringField
      FieldName = 'ECF_BAL_DATA'
      Origin = 'ECF_BAL_DATA'
      Size = 10
    end
    object fdqryTB_ECFECF_BAL_PARITY: TIntegerField
      FieldName = 'ECF_BAL_PARITY'
      Origin = 'ECF_BAL_PARITY'
    end
    object fdqryTB_ECFECF_BAL_STOP: TIntegerField
      FieldName = 'ECF_BAL_STOP'
      Origin = 'ECF_BAL_STOP'
    end
    object fdqryTB_ECFECF_BAL_HANDSHAKE: TIntegerField
      FieldName = 'ECF_BAL_HANDSHAKE'
      Origin = 'ECF_BAL_HANDSHAKE'
    end
    object fdqryTB_ECFECF_BAL_TIME_OUT: TIntegerField
      FieldName = 'ECF_BAL_TIME_OUT'
      Origin = 'ECF_BAL_TIME_OUT'
    end
    object fdqryTB_ECFECF_BAL_MONITORAR: TStringField
      FieldName = 'ECF_BAL_MONITORAR'
      Origin = 'ECF_BAL_MONITORAR'
      Size = 1
    end
    object fdqryTB_ECFECF_BAL_CODIGO: TIntegerField
      FieldName = 'ECF_BAL_CODIGO'
      Origin = 'ECF_BAL_CODIGO'
    end
    object fdqryTB_ECFECF_BAL_INICIO: TIntegerField
      FieldName = 'ECF_BAL_INICIO'
      Origin = 'ECF_BAL_INICIO'
    end
    object fdqryTB_ECFECF_BAL_TAMANHO: TIntegerField
      FieldName = 'ECF_BAL_TAMANHO'
      Origin = 'ECF_BAL_TAMANHO'
    end
    object fdqryTB_ECFECF_MENSAGEM_CUPOM: TStringField
      FieldName = 'ECF_MENSAGEM_CUPOM'
      Origin = 'ECF_MENSAGEM_CUPOM'
      Size = 96
    end
    object fdqryTB_ECFECF_QTDE_MAX_INTEIRO: TIntegerField
      FieldName = 'ECF_QTDE_MAX_INTEIRO'
      Origin = 'ECF_QTDE_MAX_INTEIRO'
    end
    object fdqryTB_ECFECF_QTDE_MAX_FRACIONADO: TBCDField
      FieldName = 'ECF_QTDE_MAX_FRACIONADO'
      Origin = 'ECF_QTDE_MAX_FRACIONADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_ECFECF_IMPRIMIR_VENDEDOR: TStringField
      FieldName = 'ECF_IMPRIMIR_VENDEDOR'
      Origin = 'ECF_IMPRIMIR_VENDEDOR'
      Size = 1
    end
    object fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Origin = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_DEBITO: TStringField
      FieldName = 'ECF_IMPRIMIR_DEBITO'
      Origin = 'ECF_IMPRIMIR_DEBITO'
      Size = 1
    end
    object fdqryTB_ECFECF_PEDIR_LIBERACAO: TStringField
      FieldName = 'ECF_PEDIR_LIBERACAO'
      Origin = 'ECF_PEDIR_LIBERACAO'
      Size = 1
    end
    object fdqryTB_ECFECF_LANCAR_CHEQUE: TStringField
      FieldName = 'ECF_LANCAR_CHEQUE'
      Origin = 'ECF_LANCAR_CHEQUE'
      Size = 1
    end
    object fdqryTB_ECFECF_LIBERAR_PARCELA: TStringField
      FieldName = 'ECF_LIBERAR_PARCELA'
      Origin = 'ECF_LIBERAR_PARCELA'
      Size = 10
    end
    object fdqryTB_ECFECF_MODELO_IMPRESSAO: TStringField
      FieldName = 'ECF_MODELO_IMPRESSAO'
      Origin = 'ECF_MODELO_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_MODELO: TStringField
      FieldName = 'ECF_ORCAMENTO_MODELO'
      Origin = 'ECF_ORCAMENTO_MODELO'
    end
    object fdqryTB_ECFECF_ORCAMENTO_IMP_BOBINA: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_BOBINA'
      Origin = 'ECF_ORCAMENTO_IMP_BOBINA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_PORTA: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA'
      Origin = 'ECF_ORCAMENTO_PORTA'
    end
    object fdqryTB_ECFECF_ORCAMENTO_BAUD: TStringField
      FieldName = 'ECF_ORCAMENTO_BAUD'
      Origin = 'ECF_ORCAMENTO_BAUD'
    end
    object fdqryTB_ECFECF_ORCAMENTO_PORTA_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA_REDE'
      Origin = 'ECF_ORCAMENTO_PORTA_REDE'
      Size = 50
    end
    object fdqryTB_ECFECF_ORCAMENTO_IMP_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_REDE'
      Origin = 'ECF_ORCAMENTO_IMP_REDE'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryTB_ECFECF_SOLICITA_TIPO_MOVIMENTO: TStringField
      FieldName = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Origin = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_ALTERAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PRECO'
      Origin = 'ECF_PERMITIR_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_ECFECF_INFORMAR_COMISSIONADO: TStringField
      FieldName = 'ECF_INFORMAR_COMISSIONADO'
      Origin = 'ECF_INFORMAR_COMISSIONADO'
      Size = 1
    end
    object fdqryTB_ECFECF_ORDEM_IMPRESSAO: TStringField
      FieldName = 'ECF_ORDEM_IMPRESSAO'
      Origin = 'ECF_ORDEM_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_ECFECF_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO'
      Origin = 'ECF_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_ECFECF_ORCAMENTO_MOSTRAR_IMP: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryTB_ECFECF_ARQUIVO_PROMISSORIA: TStringField
      FieldName = 'ECF_ARQUIVO_PROMISSORIA'
      Origin = 'ECF_ARQUIVO_PROMISSORIA'
      Size = 255
    end
    object fdqryTB_ECFECF_IMPRIMIR_AO_GRAVAR: TStringField
      FieldName = 'ECF_IMPRIMIR_AO_GRAVAR'
      Origin = 'ECF_IMPRIMIR_AO_GRAVAR'
      Size = 1
    end
    object fdqryTB_ECFECF_ARQUIVO_SAN_SUP: TStringField
      FieldName = 'ECF_ARQUIVO_SAN_SUP'
      Origin = 'ECF_ARQUIVO_SAN_SUP'
      Size = 255
    end
    object fdqryTB_ECFECF_IMPRIMIR_NOME_EMPRESA: TStringField
      FieldName = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Origin = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA: TStringField
      FieldName = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Origin = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_TIPO_FOLHA: TIntegerField
      FieldName = 'ECF_ORCAMENTO_TIPO_FOLHA'
      Origin = 'ECF_ORCAMENTO_TIPO_FOLHA'
    end
    object fdqryTB_ECFECF_TIPO_PROMISSORIA: TStringField
      FieldName = 'ECF_TIPO_PROMISSORIA'
      Origin = 'ECF_TIPO_PROMISSORIA'
      Size = 1
    end
    object fdqryTB_ECFECF_TEM_TEF: TStringField
      FieldName = 'ECF_TEM_TEF'
      Origin = 'ECF_TEM_TEF'
      Size = 1
    end
    object fdqryTB_ECFECF_QTDE_VIAS_PRAZO: TIntegerField
      FieldName = 'ECF_QTDE_VIAS_PRAZO'
      Origin = 'ECF_QTDE_VIAS_PRAZO'
    end
    object fdqryTB_ECFECF_TIPO_CONSULTA: TStringField
      FieldName = 'ECF_TIPO_CONSULTA'
      Origin = 'ECF_TIPO_CONSULTA'
      Size = 1
    end
    object fdqryTB_ECFECF_DESC_PADRAO_TIPO: TStringField
      FieldName = 'ECF_DESC_PADRAO_TIPO'
      Origin = 'ECF_DESC_PADRAO_TIPO'
      Size = 1
    end
    object fdqryTB_ECFECF_DESC_PADRAO_VALOR: TBCDField
      FieldName = 'ECF_DESC_PADRAO_VALOR'
      Origin = 'ECF_DESC_PADRAO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ECFECF_ALTERAR_DESCONTO: TStringField
      FieldName = 'ECF_ALTERAR_DESCONTO'
      Origin = 'ECF_ALTERAR_DESCONTO'
      Size = 1
    end
    object fdqryTB_ECFECF_ORCAMENTO_QTDE_LINHAS: TIntegerField
      FieldName = 'ECF_ORCAMENTO_QTDE_LINHAS'
      Origin = 'ECF_ORCAMENTO_QTDE_LINHAS'
    end
    object fdqryTB_ECFECF_QUAL_ESTOQUE_BAIXAR: TStringField
      FieldName = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Origin = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Size = 1
    end
    object fdqryTB_ECFECF_RESTAURANTE: TStringField
      FieldName = 'ECF_RESTAURANTE'
      Origin = 'ECF_RESTAURANTE'
      Size = 1
    end
    object fdqryTB_ECFECF_TEMPO_ATUALIZACAO: TIntegerField
      FieldName = 'ECF_TEMPO_ATUALIZACAO'
      Origin = 'ECF_TEMPO_ATUALIZACAO'
    end
    object fdqryTB_ECFECF_DESCRICAO_GRANDE: TStringField
      FieldName = 'ECF_DESCRICAO_GRANDE'
      Origin = 'ECF_DESCRICAO_GRANDE'
      Size = 1
    end
    object fdqryTB_ECFECF_TRUNCAR_BALANCA: TStringField
      FieldName = 'ECF_TRUNCAR_BALANCA'
      Origin = 'ECF_TRUNCAR_BALANCA'
      Size = 1
    end
    object fdqryTB_ECFECF_INDICE_CONF_MESAS: TStringField
      FieldName = 'ECF_INDICE_CONF_MESAS'
      Origin = 'ECF_INDICE_CONF_MESAS'
      Size = 2
    end
    object fdqryTB_ECFECF_INDICE_MESAS_ABERTAS: TStringField
      FieldName = 'ECF_INDICE_MESAS_ABERTAS'
      Origin = 'ECF_INDICE_MESAS_ABERTAS'
      Size = 2
    end
    object fdqryTB_ECFECF_FECHAR_FORMA_CLIENTE: TStringField
      FieldName = 'ECF_FECHAR_FORMA_CLIENTE'
      Origin = 'ECF_FECHAR_FORMA_CLIENTE'
      Size = 1
    end
    object fdqryTB_ECFECF_GERAR_MOVIMENTACAO_ITEM: TStringField
      FieldName = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Origin = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Size = 1
    end
    object fdqryTB_ECFECF_BAL_BUSCA_PESO: TStringField
      FieldName = 'ECF_BAL_BUSCA_PESO'
      Origin = 'ECF_BAL_BUSCA_PESO'
      Size = 1
    end
    object fdqryTB_ECFECF_CONTROLAR_CARTAO_CREDITO: TStringField
      FieldName = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Origin = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Size = 1
    end
    object fdqryTB_ECFECF_TEMPO_CONSUMINDO: TIntegerField
      FieldName = 'ECF_TEMPO_CONSUMINDO'
      Origin = 'ECF_TEMPO_CONSUMINDO'
    end
    object fdqryTB_ECFECF_TEMPO_OCIOSA: TIntegerField
      FieldName = 'ECF_TEMPO_OCIOSA'
      Origin = 'ECF_TEMPO_OCIOSA'
    end
    object fdqryTB_ECFECF_TEMPO_PERDIDA: TIntegerField
      FieldName = 'ECF_TEMPO_PERDIDA'
      Origin = 'ECF_TEMPO_PERDIDA'
    end
    object fdqryTB_ECFECF_CONTROLA_COMANDA: TStringField
      FieldName = 'ECF_CONTROLA_COMANDA'
      Origin = 'ECF_CONTROLA_COMANDA'
      Size = 1
    end
    object fdqryTB_ECFECF_PRECO_PADRAO: TStringField
      FieldName = 'ECF_PRECO_PADRAO'
      Origin = 'ECF_PRECO_PADRAO'
      Size = 1
    end
    object fdqryTB_ECFECF_CAMINHO_IMAGENS: TStringField
      FieldName = 'ECF_CAMINHO_IMAGENS'
      Origin = 'ECF_CAMINHO_IMAGENS'
      Size = 2000
    end
    object fdqryTB_ECFECF_COMIDA_KG: TIntegerField
      FieldName = 'ECF_COMIDA_KG'
      Origin = 'ECF_COMIDA_KG'
    end
    object fdqryTB_ECFECF_LIBERAR_PENDENCIA_FIN: TStringField
      FieldName = 'ECF_LIBERAR_PENDENCIA_FIN'
      Origin = 'ECF_LIBERAR_PENDENCIA_FIN'
      Size = 1
    end
    object fdqryTB_ECFECF_DELIVERY: TStringField
      FieldName = 'ECF_DELIVERY'
      Origin = 'ECF_DELIVERY'
      Size = 1
    end
    object fdqryTB_ECFECF_BINA: TStringField
      FieldName = 'ECF_BINA'
      Origin = 'ECF_BINA'
      Size = 1
    end
    object fdqryTB_ECFECF_CAMINHO_BINA: TStringField
      FieldName = 'ECF_CAMINHO_BINA'
      Origin = 'ECF_CAMINHO_BINA'
      Size = 2000
    end
    object fdqryTB_ECFECF_CODIGO_ENTREGADOR: TIntegerField
      FieldName = 'ECF_CODIGO_ENTREGADOR'
      Origin = 'ECF_CODIGO_ENTREGADOR'
    end
    object fdqryTB_ECFECF_CODIGO_TX_ENTREGA: TIntegerField
      FieldName = 'ECF_CODIGO_TX_ENTREGA'
      Origin = 'ECF_CODIGO_TX_ENTREGA'
    end
    object fdqryTB_ECFECF_TP_ENTREGA: TStringField
      FieldName = 'ECF_TP_ENTREGA'
      Origin = 'ECF_TP_ENTREGA'
      Size = 1
    end
    object fdqryTB_ECFECF_CONTROLA_MESA: TStringField
      FieldName = 'ECF_CONTROLA_MESA'
      Origin = 'ECF_CONTROLA_MESA'
      Size = 1
    end
    object fdqryTB_ECFECF_PRE_VENDA: TStringField
      FieldName = 'ECF_PRE_VENDA'
      Origin = 'ECF_PRE_VENDA'
      Size = 1
    end
    object fdqryTB_ECFECF_NFCE_SERIE: TIntegerField
      FieldName = 'ECF_NFCE_SERIE'
      Origin = 'ECF_NFCE_SERIE'
    end
    object fdqryTB_ECFECF_NFCE_EMITIR_CARTAO: TStringField
      FieldName = 'ECF_NFCE_EMITIR_CARTAO'
      Origin = 'ECF_NFCE_EMITIR_CARTAO'
      Size = 1
    end
    object fdqryTB_ECFECF_HOTEL: TStringField
      FieldName = 'ECF_HOTEL'
      Origin = 'ECF_HOTEL'
      Size = 1
    end
    object fdqryTB_ECFECF_HOTEL_GRUPO: TIntegerField
      FieldName = 'ECF_HOTEL_GRUPO'
      Origin = 'ECF_HOTEL_GRUPO'
    end
    object fdqryTB_ECFECF_INFORMAR_PESSOAS: TStringField
      FieldName = 'ECF_INFORMAR_PESSOAS'
      Origin = 'ECF_INFORMAR_PESSOAS'
      Size = 1
    end
    object fdqryTB_ECFECF_HORARIO_INICIAL: TTimeField
      FieldName = 'ECF_HORARIO_INICIAL'
      Origin = 'ECF_HORARIO_INICIAL'
    end
    object fdqryTB_ECFECF_HORARIO_FINAL: TTimeField
      FieldName = 'ECF_HORARIO_FINAL'
      Origin = 'ECF_HORARIO_FINAL'
    end
    object fdqryTB_ECFECF_PERMITIR_DESCONTO_PROMOCAO: TStringField
      FieldName = 'ECF_PERMITIR_DESCONTO_PROMOCAO'
      Origin = 'ECF_PERMITIR_DESCONTO_PROMOCAO'
      Size = 1
    end
    object fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE: TStringField
      FieldName = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Origin = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Size = 1
    end
    object fdqryTB_ECFECF_FC_CX_IMPORTADO: TStringField
      FieldName = 'ECF_FC_CX_IMPORTADO'
      Origin = 'ECF_FC_CX_IMPORTADO'
      Size = 1
    end
    object fdqryTB_ECFECF_FC_CX_POR_DATA: TStringField
      FieldName = 'ECF_FC_CX_POR_DATA'
      Origin = 'ECF_FC_CX_POR_DATA'
      Size = 1
    end
    object fdqryTB_ECFECF_NFCE: TStringField
      FieldName = 'ECF_NFCE'
      Origin = 'ECF_NFCE'
      Size = 1
    end
    object fdqryTB_ECFECF_CAIXA: TIntegerField
      FieldName = 'ECF_CAIXA'
      Origin = 'ECF_CAIXA'
    end
    object fdqryTB_ECFECF_MOSTRAR_VENDAS: TStringField
      FieldName = 'ECF_MOSTRAR_VENDAS'
      Origin = 'ECF_MOSTRAR_VENDAS'
      Size = 1
    end
    object fdqryTB_ECFECF_DESCONTO_NFCE: TStringField
      FieldName = 'ECF_DESCONTO_NFCE'
      Origin = 'ECF_DESCONTO_NFCE'
      Size = 1
    end
    object fdqryTB_ECFECF_CANCELAR_SEM_ITEM: TStringField
      FieldName = 'ECF_CANCELAR_SEM_ITEM'
      Origin = 'ECF_CANCELAR_SEM_ITEM'
      Size = 1
    end
    object fdqryTB_ECFECF_TIPO_CALC_COMISSAO: TStringField
      FieldName = 'ECF_TIPO_CALC_COMISSAO'
      Origin = 'ECF_TIPO_CALC_COMISSAO'
      Size = 1
    end
    object fdqryTB_ECFECF_INFORMAR_SUPERVISOR: TStringField
      FieldName = 'ECF_INFORMAR_SUPERVISOR'
      Origin = 'ECF_INFORMAR_SUPERVISOR'
      Size = 1
    end
    object fdqryTB_ECFECF_TABELA_PRECO: TIntegerField
      FieldName = 'ECF_TABELA_PRECO'
      Origin = 'ECF_TABELA_PRECO'
    end
    object fdqryTB_ECFECF_HABILITAR_DESCONTO_UNITARIO: TStringField
      FieldName = 'ECF_HABILITAR_DESCONTO_UNITARIO'
      Origin = 'ECF_HABILITAR_DESCONTO_UNITARIO'
      Size = 1
    end
    object fdqryTB_ECFECF_HABILITAR_CANCELAR_FAT: TStringField
      FieldName = 'ECF_HABILITAR_CANCELAR_FAT'
      Origin = 'ECF_HABILITAR_CANCELAR_FAT'
      Size = 1
    end
    object fdqryTB_ECFECF_HABILITAR_CAIXA_RECEBER: TStringField
      FieldName = 'ECF_HABILITAR_CAIXA_RECEBER'
      Origin = 'ECF_HABILITAR_CAIXA_RECEBER'
      Size = 1
    end
    object fdqryTB_ECFECF_TROCA_EMISSAO_AUTOMATICA: TStringField
      FieldName = 'ECF_TROCA_EMISSAO_AUTOMATICA'
      Origin = 'ECF_TROCA_EMISSAO_AUTOMATICA'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_PRINT_MODE: TStringField
      FieldName = 'ECF_IMPRIMIR_PRINT_MODE'
      Origin = 'ECF_IMPRIMIR_PRINT_MODE'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_SEM_PAGAMENTO: TStringField
      FieldName = 'ECF_IMPRIMIR_SEM_PAGAMENTO'
      Origin = 'ECF_IMPRIMIR_SEM_PAGAMENTO'
      Size = 1
    end
    object fdqryTB_ECFECF_IMPRIMIR_COZINHA_VALORES: TStringField
      FieldName = 'ECF_IMPRIMIR_COZINHA_VALORES'
      Origin = 'ECF_IMPRIMIR_COZINHA_VALORES'
      Size = 1
    end
    object fdqryTB_ECFECF_VAREJO_SHOPPING: TIntegerField
      FieldName = 'ECF_VAREJO_SHOPPING'
      Origin = 'ECF_VAREJO_SHOPPING'
    end
    object fdqryTB_ECFECF_MOSTRAR_DEB_VCTO: TStringField
      FieldName = 'ECF_MOSTRAR_DEB_VCTO'
      Origin = 'ECF_MOSTRAR_DEB_VCTO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_DESCONTO_TABELA: TStringField
      FieldName = 'ECF_PERMITIR_DESCONTO_TABELA'
      Origin = 'ECF_PERMITIR_DESCONTO_TABELA'
      Size = 1
    end
    object fdqryTB_ECFECF_DESCONTO_MAXIMO: TCurrencyField
      FieldName = 'ECF_DESCONTO_MAXIMO'
      Origin = 'ECF_DESCONTO_MAXIMO'
    end
    object fdqryTB_ECFECF_IMPRIMIR_COZINHA: TStringField
      FieldName = 'ECF_IMPRIMIR_COZINHA'
      Origin = 'ECF_IMPRIMIR_COZINHA'
      Size = 1
    end
    object fdqryTB_ECFECF_MOSTRAR_ESTOQUE_POSITIVO: TStringField
      FieldName = 'ECF_MOSTRAR_ESTOQUE_POSITIVO'
      Origin = 'ECF_MOSTRAR_ESTOQUE_POSITIVO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_MUDAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_MUDAR_PRECO'
      Origin = 'ECF_PERMITIR_MUDAR_PRECO'
      Size = 1
    end
    object fdqryTB_ECFECF_MOSTRAR_ERRO: TStringField
      FieldName = 'ECF_MOSTRAR_ERRO'
      Origin = 'ECF_MOSTRAR_ERRO'
      Size = 1
    end
    object fdqryTB_ECFECF_PERMITIR_ALTERAR_PARCELAS: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PARCELAS'
      Origin = 'ECF_PERMITIR_ALTERAR_PARCELAS'
      Size = 1
    end
    object fdqryTB_ECFECF_HABILITAR_VENDA_AGRUPADA: TStringField
      FieldName = 'ECF_HABILITAR_VENDA_AGRUPADA'
      Origin = 'ECF_HABILITAR_VENDA_AGRUPADA'
      Size = 1
    end
    object fdqryTB_ECFECF_CODIGO_NFCE_VENDA_AGRUPADA: TIntegerField
      FieldName = 'ECF_CODIGO_NFCE_VENDA_AGRUPADA'
      Origin = 'ECF_CODIGO_NFCE_VENDA_AGRUPADA'
    end
    object fdqryTB_ECFECF_ARQUIVO_IMPRESSAO_COZINHA: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO_COZINHA'
      Origin = 'ECF_ARQUIVO_IMPRESSAO_COZINHA'
      Size = 255
    end
    object fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA: TStringField
      FieldName = 'ECF_PERGUNTAR_LOCAL_VENDA'
      Origin = 'ECF_PERGUNTAR_LOCAL_VENDA'
      Size = 1
    end
    object fdqryTB_ECFECF_BAIXAR_COMPOSICAO: TStringField
      FieldName = 'ECF_BAIXAR_COMPOSICAO'
      Origin = 'ECF_BAIXAR_COMPOSICAO'
      Size = 1
    end
    object fdqryTB_ECFECF_BUSCAR_VEND_CADASTRO: TStringField
      FieldName = 'ECF_BUSCAR_VEND_CADASTRO'
      Origin = 'ECF_BUSCAR_VEND_CADASTRO'
      Size = 1
    end
    object fdqryTB_ECFECF_ITEM_KG: TIntegerField
      FieldName = 'ECF_ITEM_KG'
      Origin = 'ECF_ITEM_KG'
    end
    object fdqryTB_ECFECF_COPIAS_COZINHA: TIntegerField
      FieldName = 'ECF_COPIAS_COZINHA'
      Origin = 'ECF_COPIAS_COZINHA'
    end
    object fdqryTB_ECFECF_ARQUIVO_PAINEL_SENHA: TStringField
      FieldName = 'ECF_ARQUIVO_PAINEL_SENHA'
      Origin = 'ECF_ARQUIVO_PAINEL_SENHA'
      Size = 255
    end
    object fdqryTB_ECFECF_MOSTRAR_ABAIXO_MINIMO: TStringField
      FieldName = 'ECF_MOSTRAR_ABAIXO_MINIMO'
      Origin = 'ECF_MOSTRAR_ABAIXO_MINIMO'
      Size = 1
    end
    object fdqryTB_ECFECF_PDV_NOVO: TStringField
      FieldName = 'ECF_PDV_NOVO'
      Origin = 'ECF_PDV_NOVO'
      Size = 1
    end
    object fdqryTB_ECFECF_PGTO_TOUCH_LINHA: TIntegerField
      FieldName = 'ECF_PGTO_TOUCH_LINHA'
      Origin = 'ECF_PGTO_TOUCH_LINHA'
    end
    object fdqryTB_ECFECF_PGTO_TOUCH_COLUNA: TIntegerField
      FieldName = 'ECF_PGTO_TOUCH_COLUNA'
      Origin = 'ECF_PGTO_TOUCH_COLUNA'
    end
  end
  object fdqryLISTA_ORCAMENTO_PARCELA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_parcela.orcp_empresa,'
      '    tb_orcamento_parcela.orcp_orcamento,'
      '    tb_orcamento_parcela.orcp_parcela,'
      '    tb_orcamento_parcela.orcp_forma_pagto,'
      '    tb_orcamento_parcela.orcp_valor,'
      '    tb_orcamento_parcela.orcp_status,'
      '    tb_orcamento_parcela.orcp_especie_moeda,'
      '    tb_orcamento_parcela.orcp_forma_pagto_nfe,'
      '    tb_orcamento_parcela.orcp_descricao,'
      '    tb_orcamento_parcela.orcp_plano_contas,'
      '    tb_forma_pagto.fpg_imagem'
      'from tb_orcamento_parcela'
      
        '  left outer join tb_forma_pagto on (tb_orcamento_parcela.orcp_e' +
        'mpresa = tb_forma_pagto.fpg_empresa) and (tb_orcamento_parcela.o' +
        'rcp_forma_pagto = tb_forma_pagto.fpg_id)'
      'where '
      '   ('
      '      (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)'
      '   and '
      '      (tb_orcamento_parcela.orcp_orcamento = :orcp_orcamento)'
      '   )'
      'order by tb_orcamento_parcela.orcp_parcela')
    Left = 687
    Top = 264
    ParamData = <
      item
        Name = 'ORCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCP_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_EMPRESA: TIntegerField
      FieldName = 'ORCP_EMPRESA'
      Origin = 'ORCP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_ORCAMENTO: TIntegerField
      DisplayLabel = 'Or'#231'amento'
      FieldName = 'ORCP_ORCAMENTO'
      Origin = 'ORCP_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_PARCELA: TIntegerField
      DisplayLabel = 'Parcela'
      FieldName = 'ORCP_PARCELA'
      Origin = 'ORCP_PARCELA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_FORMA_PAGTO: TIntegerField
      FieldName = 'ORCP_FORMA_PAGTO'
      Origin = 'ORCP_FORMA_PAGTO'
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdmtbLISTA_ORCAMENTO_PARCELAORCP_STATUS: TStringField
      FieldName = 'ORCP_STATUS'
      Origin = 'ORCP_STATUS'
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_ESPECIE_MOEDA: TStringField
      DisplayLabel = 'Forma Pagto'
      FieldName = 'ORCP_ESPECIE_MOEDA'
      Origin = 'ORCP_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_FORMA_PAGTO_NFE: TStringField
      FieldName = 'ORCP_FORMA_PAGTO_NFE'
      Origin = 'ORCP_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_DESCRICAO: TStringField
      DisplayLabel = 'Forma Pagamento'
      FieldName = 'ORCP_DESCRICAO'
      Origin = 'ORCP_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_ORCAMENTO_PARCELAORCP_PLANO_CONTAS: TIntegerField
      FieldName = 'ORCP_PLANO_CONTAS'
      Origin = 'ORCP_PLANO_CONTAS'
    end
    object fdqryLISTA_ORCAMENTO_PARCELAFPG_IMAGEM: TBlobField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_IMAGEM'
      Origin = 'FPG_IMAGEM'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_ORCAMENTO_PARCELA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_PARCELA
    Left = 687
    Top = 312
  end
  object ECFBuscaPeso: TACBrBAL
    Modelo = balToledo
    Porta = 'COM4'
    Left = 552
    Top = 17
  end
  object ECFImpressora: TACBrECF
    QuebraLinhaRodape = False
    Porta = 'COM1'
    MsgAguarde = 'Aguardando a resposta da Impressora: %d segundos'
    MsgTrabalhando = 'Impressora est'#225' trabalhando'
    ExibeMensagem = False
    BloqueiaMouseTeclado = False
    MsgPoucoPapel = 0
    MsgRelatorio = 'Imprimindo %s  %d'#170' Via '
    MsgPausaRelatorio = 'Destaque a %d'#170' via, <ENTER> proxima, %d seg.'
    PaginaDeCodigo = 0
    MemoParams.Strings = (
      '[Cabecalho]'
      'LIN000=<center><b>Nome da Empresa</b></center>'
      'LIN001=<center>Nome da Rua , 1234  -  Bairro</center>'
      'LIN002=<center>Cidade  -  UF  -  99999-999</center>'
      
        'LIN003=<center>CNPJ: 01.234.567/0001-22    IE: 012.345.678.90</c' +
        'enter>'
      
        'LIN004=<table width=100%><tr><td align=left><code>Data</code> <c' +
        'ode>Hora</code></td><td align=right>COO: <b><code>NumCupom</code' +
        '></b></td></tr></table>'
      'LIN005=<hr>'
      ' '
      '[Cabecalho_Item]'
      'LIN000=ITEM   CODIGO      DESCRICAO'
      'LIN001=QTD         x UNITARIO       Aliq     VALOR (R$)'
      'LIN002=<hr>'
      
        'MascaraItem=III CCCCCCCCCCCCCC DDDDDDDDDDDDDDDDDDDDDDDDDDDDDQQQQ' +
        'QQQQ UU x VVVVVVVVVVVVV AAAAAA TTTTTTTTTTTTT'
      ' '
      '[Rodape]'
      'LIN000=<hr>'
      
        'LIN001=<table width=100%><tr><td align=left><code>Data</code> <c' +
        'ode>Hora</code></td><td align=right>Projeto ACBr: <b><code>ACBR<' +
        '/code></b></td></tr></table>'
      'LIN002=<center>Obrigado Volte Sempre</center>'
      'LIN003=<hr>'
      ' '
      '[Formato]'
      'Colunas=48'
      'HTML=1'
      'HTML_Title_Size=2'
      'HTML_Font=<font size="2" face="Lucida Console">')
    ConfigBarras.MostrarCodigo = True
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    InfoRodapeCupom.Imposto.ModoCompacto = False
    Left = 464
    Top = 17
  end
  object fdqryIMP_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    lpad(tb_orcamento.orc_id, 6, '#39'0'#39') as orc_numero,'
      '    lpad(tb_orcamento.orc_comanda, 6, '#39'0'#39') as orc_comanda,'
      '    lpad(tb_orcamento.orc_mesa, 6, '#39'0'#39') as orc_mesa,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_desconto_valor,'
      '    tb_orcamento.orc_indicador_desconto,'
      '    tb_orcamento.orc_acrescimo_valor,'
      '    tb_orcamento.orc_indicador_acrescimo,'
      '    tb_orcamento.orc_valor_parcelado,'
      '    tb_orcamento.orc_nr_parcelas,'
      '    tb_orcamento.orc_valor_parcela,'
      '    tb_orcamento.orc_observacao,'
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_valor_troco,'
      '    tb_orcamento.orc_valor_pago,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_tipo_venda,'
      '    tb_orcamento.orc_vlr_taxa_entrga,'
      '    tb_orcamento.orc_pgto_delivery,'
      '    tb_orcamento.orc_ordem_delivery,'
      '    tb_orcamento.orc_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_fantasia_apelido,'
      '    tb_cliente.cli_tipo_pessoa,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_ie_rg,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,    '
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_orcamento.orc_cliente_avulso,'
      '    tb_orcamento.orc_cliente_nome,'
      '    tb_orcamento.orc_cliente_endereco,'
      '    tb_orcamento.orc_cliente_bairro,'
      '    tb_orcamento.orc_cliente_cidade,'
      '    tb_orcamento.orc_cliente_cep,'
      '    tb_orcamento.orc_cliente_estado,'
      '    tb_orcamento.orc_cliente_tel,'
      '    tb_orcamento.orc_cliente_ie_ci,'
      '    tb_orcamento.orc_cliente_cnpj_cpf,'
      '    tb_orcamento.orc_cliente_numero,'
      '    tb_orcamento.orc_pedido_dia,'
      '    case when tb_orcamento.orc_status = '#39'F'#39' then '#39'FATURADO'#39
      '         when tb_orcamento.orc_status = '#39'D'#39' then '#39'DIGITADO'#39
      '         when tb_orcamento.orc_status = '#39'C'#39' then '#39'CANCELADO'#39
      '         when tb_orcamento.orc_status = '#39'I'#39' then '#39'FATURADO'#39
      '         when tb_orcamento.orc_status = '#39'O'#39' then '#39'ORCAMENTO'#39
      '    end as orc_status_desc,    '
      '    (select'
      
        '       sum ((select coalesce(valor_aberto, 0) from sp_recebiment' +
        'o_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curr' +
        'ent_date))) as VALOR_ABERTO'
      '     from tb_recebimento'
      '     where'
      '        ('
      '           (tb_recebimento.rec_empresa = :orc_empresa)'
      '        and'
      
        '           (tb_recebimento.rec_cliente = tb_orcamento.orc_client' +
        'e)'
      '        and'
      '           (tb_recebimento.rec_aberto = '#39'S'#39')'
      '        and'
      '           (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '        )'
      '    ) as orc_valor_aberto,'
      '    (select'
      
        '       sum ((select coalesce(valor_aberto, 0) from sp_recebiment' +
        'o_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, curr' +
        'ent_date))) as VALOR_ABERTO'
      '     from tb_recebimento'
      '     where'
      '        ('
      '           (tb_recebimento.rec_empresa = :orc_empresa)'
      '        and'
      
        '           (tb_recebimento.rec_cliente = tb_orcamento.orc_client' +
        'e)'
      '        and'
      '           (tb_recebimento.rec_aberto = '#39'S'#39')'
      '        and'
      '           (tb_recebimento.rec_tipo = '#39'CR'#39')'
      '        )'
      '    ) as orc_valor_credito'
      'from tb_orcamento'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.v' +
        'dr_empresa)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_id = :orc_id)'
      '   )')
    Left = 206
    Top = 73
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_ORCAMENTOORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTOORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTOORC_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_NUMERO'
      Origin = 'ORC_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryIMP_ORCAMENTOORC_COMANDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryIMP_ORCAMENTOORC_MESA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
      ProviderFlags = []
      ReadOnly = True
      Size = 6
    end
    object fdqryIMP_ORCAMENTOORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_PARCELADO: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryIMP_ORCAMENTOORC_NR_PARCELAS: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_PARCELA: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryIMP_ORCAMENTOORC_OBSERVACAO: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object fdqryIMP_ORCAMENTOORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryIMP_ORCAMENTOORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryIMP_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_TROCO: TBCDField
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_PAGO: TBCDField
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryIMP_ORCAMENTOORC_TIPO_VENDA: TStringField
      FieldName = 'ORC_TIPO_VENDA'
      Origin = 'ORC_TIPO_VENDA'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_VLR_TAXA_ENTRGA: TBCDField
      FieldName = 'ORC_VLR_TAXA_ENTRGA'
      Origin = 'ORC_VLR_TAXA_ENTRGA'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_PGTO_DELIVERY: TStringField
      FieldName = 'ORC_PGTO_DELIVERY'
      Origin = 'ORC_PGTO_DELIVERY'
      Size = 30
    end
    object fdqryIMP_ORCAMENTOORC_ORDEM_DELIVERY: TIntegerField
      FieldName = 'ORC_ORDEM_DELIVERY'
      Origin = 'ORC_ORDEM_DELIVERY'
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE: TIntegerField
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryIMP_ORCAMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTOCLI_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_FANTASIA_APELIDO'
      Origin = 'CLI_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTOCLI_TIPO_PESSOA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TIPO_PESSOA'
      Origin = 'CLI_TIPO_PESSOA'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMP_ORCAMENTOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryIMP_ORCAMENTOCLI_IE_RG: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_IE_RG'
      Origin = 'CLI_IE_RG'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryIMP_ORCAMENTOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTOCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_ORCAMENTOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_ORCAMENTOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMP_ORCAMENTOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_ORCAMENTOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_ORCAMENTOCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_ORCAMENTOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_ORCAMENTOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryIMP_ORCAMENTOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_AVULSO: TStringField
      FieldName = 'ORC_CLIENTE_AVULSO'
      Origin = 'ORC_CLIENTE_AVULSO'
      Size = 1
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_NOME: TStringField
      FieldName = 'ORC_CLIENTE_NOME'
      Origin = 'ORC_CLIENTE_NOME'
      Size = 100
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_ENDERECO: TStringField
      FieldName = 'ORC_CLIENTE_ENDERECO'
      Origin = 'ORC_CLIENTE_ENDERECO'
      Size = 100
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_BAIRRO: TStringField
      FieldName = 'ORC_CLIENTE_BAIRRO'
      Origin = 'ORC_CLIENTE_BAIRRO'
      Size = 30
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_CIDADE: TStringField
      FieldName = 'ORC_CLIENTE_CIDADE'
      Origin = 'ORC_CLIENTE_CIDADE'
      Size = 30
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_CEP: TStringField
      FieldName = 'ORC_CLIENTE_CEP'
      Origin = 'ORC_CLIENTE_CEP'
      Size = 10
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_ESTADO: TStringField
      FieldName = 'ORC_CLIENTE_ESTADO'
      Origin = 'ORC_CLIENTE_ESTADO'
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_TEL: TStringField
      FieldName = 'ORC_CLIENTE_TEL'
      Origin = 'ORC_CLIENTE_TEL'
      Size = 13
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_IE_CI: TStringField
      FieldName = 'ORC_CLIENTE_IE_CI'
      Origin = 'ORC_CLIENTE_IE_CI'
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_CNPJ_CPF: TStringField
      FieldName = 'ORC_CLIENTE_CNPJ_CPF'
      Origin = 'ORC_CLIENTE_CNPJ_CPF'
    end
    object fdqryIMP_ORCAMENTOORC_CLIENTE_NUMERO: TStringField
      FieldName = 'ORC_CLIENTE_NUMERO'
      Origin = 'ORC_CLIENTE_NUMERO'
      Size = 10
    end
    object fdqryIMP_ORCAMENTOORC_PEDIDO_DIA: TIntegerField
      FieldName = 'ORC_PEDIDO_DIA'
      Origin = 'ORC_PEDIDO_DIA'
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_VALOR_ABERTO'
      Origin = 'ORC_VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_VALOR_CREDITO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_VALOR_CREDITO'
      Origin = 'ORC_VALOR_CREDITO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTOORC_STATUS_DESC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_STATUS_DESC'
      Origin = 'ORC_STATUS_DESC'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
  end
  object fdqryIMP_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_orcamento,'
      
        '    lpad(tb_orcamento_item.orci_sequencial, 3, '#39'0'#39') as orci_sequ' +
        'encial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,    '
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_unitario_produto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_utilizar_grade,'
      '    tb_grade.gra_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      '    tb_produto_grade_identificacao.prdgi_descricao,'
      '    sum(tb_orcamento_item.orci_quantidade) as orci_quantidade,'
      '    sum(tb_orcamento_item.orci_sub_total) as orci_sub_total,'
      '    sum(tb_orcamento_item.orci_valor_total) as orci_valor_total,'
      
        '    CASE tb_orcamento_item.orci_local_venda WHEN '#39'B'#39' THEN '#39'TIPO ' +
        'ENTREGA: BALCAO'#39
      
        '                                            WHEN '#39'V'#39' THEN '#39'TIPO ' +
        'ENTREGA: VIAGEM'#39' '
      '    END AS orci_local_venda'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_grade on (tb_orcamento_item.orci_empresa =' +
        ' tb_grade.gra_empresa) and (tb_orcamento_item.orci_grade = tb_gr' +
        'ade.gra_id)'
      
        '   left outer join tb_produto_grade_identificacao on (tb_orcamen' +
        'to_item.orci_empresa = tb_produto_grade_identificacao.prdgi_empr' +
        'esa) and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_produto = tb_produto_grade_identificacao.prdgi_prod' +
        'uto) and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_grade = tb_produto_grade_identificacao.prdgi_grade)' +
        ' and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_grade_ident = tb_produto_grade_identificacao.prdgi_' +
        'sequencia)'
      
        '   left outer join tb_prod_grupo on (tb_prod_grupo.pgru_empresa ' +
        '= tb_produto.prd_empresa) and (tb_prod_grupo.pgru_id = tb_produt' +
        'o.prd_grupo)'
      
        '   left outer join tb_prod_marca on (tb_prod_marca.pmar_empresa ' +
        '= tb_produto.prd_empresa) and (tb_prod_marca.pmar_id = tb_produt' +
        'o.prd_marca)'
      
        '   left outer join tb_prod_sub_grupo on (tb_prod_sub_grupo.psgr_' +
        'empresa = tb_produto.prd_empresa) and (tb_prod_sub_grupo.psgr_id' +
        ' = tb_produto.prd_subgrupo)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   )'
      'group by '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,    '
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_unitario_produto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_utilizar_grade,'
      '    tb_grade.gra_descricao,'
      '    tb_produto_grade_identificacao.prdgi_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      '    tb_orcamento_item.orci_local_venda'
      'order by tb_produto.prd_descricao'
      ''
      '')
    Left = 206
    Top = 120
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_ORCAMENTO_ITEMORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_UNIDADE: TStringField
      DisplayWidth = 4
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 4
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_DESCONTO: TBCDField
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_SUB_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_STATUS: TStringField
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO: TBCDField
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_VALOR_UNITARIO_PRODUTO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO_PRODUTO'
      Origin = 'ORCI_VALOR_UNITARIO_PRODUTO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEMPRD_UTILIZAR_GRADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryIMP_ORCAMENTO_ITEMGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_ORCAMENTO_ITEMPRDGI_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDGI_DESCRICAO'
      Origin = 'PRDGI_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_ORCAMENTO_ITEMPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEMPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEMPSGR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_LOCAL_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 50
      FieldName = 'ORCI_LOCAL_VENDA'
      Origin = 'ORCI_LOCAL_VENDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 50
    end
    object fdqryIMP_ORCAMENTO_ITEMORCI_SEQUENCIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInKey]
      ReadOnly = True
      Size = 3
    end
  end
  object fdqryTB_PERMISSOES_ECF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      
        'select tb_ecf_permissoes.*,                                     ' +
        '                                   '
      '    tb_usuario.usu_nome'
      'from tb_ecf_permissoes'
      
        '   left outer join tb_usuario on (tb_ecf_permissoes.per_id = tb_' +
        'usuario.usu_id)                                                 ' +
        '        '
      
        'where                                                           ' +
        '                '
      
        '   (                                                            ' +
        '                '
      
        '      (tb_ecf_permissoes.per_empresa = :per_empresa)            ' +
        '                '
      '   and                                       '
      '      (tb_ecf_permissoes.per_senha = :per_senha)   '
      '   )')
    Left = 64
    Top = 120
    ParamData = <
      item
        Name = 'PER_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PER_SENHA'
        DataType = ftString
        ParamType = ptInput
        Size = 20
      end>
    object fdqryTB_PERMISSOES_ECFPER_EMPRESA: TIntegerField
      FieldName = 'PER_EMPRESA'
      Origin = 'PER_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_ID: TIntegerField
      FieldName = 'PER_ID'
      Origin = 'PER_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_STATUS: TStringField
      FieldName = 'PER_STATUS'
      Origin = 'PER_STATUS'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField
      FieldName = 'PER_ABRIR_GAVETA'
      Origin = 'PER_ABRIR_GAVETA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField
      FieldName = 'PER_CANCELAR_ITEM'
      Origin = 'PER_CANCELAR_ITEM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField
      FieldName = 'PER_CANCELAR_CUPOM'
      Origin = 'PER_CANCELAR_CUPOM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField
      FieldName = 'PER_DESCONTO_ITEM'
      Origin = 'PER_DESCONTO_ITEM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField
      FieldName = 'PER_DESCONTO_CUPOM'
      Origin = 'PER_DESCONTO_CUPOM'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField
      FieldName = 'PER_FECHAMENTO_CAIXA'
      Origin = 'PER_FECHAMENTO_CAIXA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_LEITURA_X: TStringField
      FieldName = 'PER_LEITURA_X'
      Origin = 'PER_LEITURA_X'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField
      FieldName = 'PER_MEMORIA_FISCAL'
      Origin = 'PER_MEMORIA_FISCAL'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_REDUCAO_Z: TStringField
      FieldName = 'PER_REDUCAO_Z'
      Origin = 'PER_REDUCAO_Z'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SANGRIA: TStringField
      FieldName = 'PER_SANGRIA'
      Origin = 'PER_SANGRIA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SUPRIMENTO: TStringField
      FieldName = 'PER_SUPRIMENTO'
      Origin = 'PER_SUPRIMENTO'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField
      FieldName = 'PER_SAIR_SISTEMA'
      Origin = 'PER_SAIR_SISTEMA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA: TStringField
      FieldName = 'PER_LIBERAR_VENDA'
      Origin = 'PER_LIBERAR_VENDA'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_LIBERAR_LIMITE: TStringField
      FieldName = 'PER_LIBERAR_LIMITE'
      Origin = 'PER_LIBERAR_LIMITE'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_DATA_CADASTRO: TDateField
      FieldName = 'PER_DATA_CADASTRO'
      Origin = 'PER_DATA_CADASTRO'
    end
    object fdqryTB_PERMISSOES_ECFPER_SENHA: TStringField
      FieldName = 'PER_SENHA'
      Origin = 'PER_SENHA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PERMISSOES_ECFPER_ALTERAR_PRECO: TStringField
      FieldName = 'PER_ALTERAR_PRECO'
      Origin = 'PER_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_PERMISSOES_ECFPER_FILTRAR_VENDA: TStringField
      FieldName = 'PER_FILTRAR_VENDA'
      Origin = 'PER_FILTRAR_VENDA'
      Size = 1
    end
  end
  object ACBrGAV: TACBrGAV
    Modelo = gavSerialMenno
    Porta = 'COM1'
    AberturaIntervalo = 5000
    Left = 776
    Top = 17
  end
  object fdqryIMP_PROMISSORIAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem,'
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido'
      'from tb_recebimento'
      
        '   left outer join tb_cliente on (tb_recebimento.rec_empresa = t' +
        'b_cliente.cli_empresa) and (tb_recebimento.rec_cliente = tb_clie' +
        'nte.cli_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_orcamento on (tb_recebimento.rec_empresa =' +
        ' tb_orcamento.orc_empresa) and (tb_recebimento.rec_id_origem = t' +
        'b_orcamento.orc_id) and (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39 +
        ')'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.v' +
        'dr_empresa)'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and'
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '     and '
      '      (tb_recebimento.rec_status = '#39'AB'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 206
    Top = 167
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_PROMISSORIASREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIASREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIASREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PROMISSORIASREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PROMISSORIASREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PROMISSORIASVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIASCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_PROMISSORIASCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_PROMISSORIASCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_PROMISSORIASCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryIMP_PROMISSORIASCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryIMP_PROMISSORIASCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_PROMISSORIASCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryIMP_PROMISSORIASEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryIMP_PROMISSORIASREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PROMISSORIASREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
    object fdqryIMP_PROMISSORIASORC_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryIMP_PROMISSORIASVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsEXPORTAR_ORCAMENTO_ITEM: TDataSource
    DataSet = fdqryEXPORTAR_ORCAMENTO_ITEM
    Left = 860
    Top = 120
  end
  object fdqryEXPORTAR_ORCAMENTO_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_volumes,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_indicador_desconto,'
      '    tb_orcamento_item.orci_indicador_acrescimo,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_tributacao,'
      '    tb_orcamento_item.orci_aliquota,'
      '    tb_orcamento_item.orci_produto_digitado,'
      '    tb_orcamento_item.orci_grade,'
      '    tb_orcamento_item.orci_importar,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_tipo_produto,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e (tb_orcamento_item.orci_empresa, tb_orcamento_item.orci_produt' +
        'o, current_date) ) as estoque_produto,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_estoqu' +
        'e_nf (tb_orcamento_item.orci_empresa, tb_orcamento_item.orci_pro' +
        'duto, current_date)) as estoque_nf,'
      '    coalesce(tb_prod_grupo.pgru_exportar, '#39'S'#39') as pgru_exportar'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_empresa = tb' +
        '_prod_grupo.pgru_empresa) and (tb_produto.prd_grupo = tb_prod_gr' +
        'upo.pgru_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   )'
      'order by tb_orcamento_item.orci_sequencial desc')
    Left = 860
    Top = 73
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_OBS_ITEM: TStringField
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 500
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
      Size = 6
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VOLUMES: TIntegerField
      FieldName = 'ORCI_VOLUMES'
      Origin = 'ORCI_VOLUMES'
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_STATUS: TStringField
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_SUB_TOTAL: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField
      Alignment = taCenter
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORCI_INDICADOR_DESCONTO'
      Origin = 'ORCI_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORCI_INDICADOR_ACRESCIMO'
      Origin = 'ORCI_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_DESCONTO: TBCDField
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_TRIBUTACAO: TStringField
      FieldName = 'ORCI_TRIBUTACAO'
      Origin = 'ORCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_ALIQUOTA: TBCDField
      FieldName = 'ORCI_ALIQUOTA'
      Origin = 'ORCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_PRODUTO_DIGITADO: TStringField
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_GRADE: TIntegerField
      FieldName = 'ORCI_GRADE'
      Origin = 'ORCI_GRADE'
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_IMPORTAR: TStringField
      FieldName = 'ORCI_IMPORTAR'
      Origin = 'ORCI_IMPORTAR'
      Size = 1
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_PRODUTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_PRODUTO'
      Origin = 'ESTOQUE_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMESTOQUE_NF: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_NF'
      Origin = 'ESTOQUE_NF'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_DESCONTO_RATEADO: TBCDField
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMORCI_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryEXPORTAR_ORCAMENTO_ITEMPGRU_EXPORTAR: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_EXPORTAR'
      Origin = 'PGRU_EXPORTAR'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_cheque_recebido.chr_empresa,'
      '    tb_cheque_recebido.chr_id,'
      '    tb_cheque_recebido.chr_status,'
      '    tb_cheque_recebido.chr_situacao,'
      '    tb_cheque_recebido.chr_numero_cheque,'
      '    tb_cheque_recebido.chr_banco,'
      '    tb_cheque_recebido.chr_numero_agencia,'
      '    tb_cheque_recebido.chr_numero_conta,'
      '    tb_cheque_recebido.chr_valor_cheque,'
      '    tb_cheque_recebido.chr_dt_emissao,'
      '    tb_cheque_recebido.chr_dt_vencimento,'
      '    tb_cheque_recebido.chr_vencimento_original,'
      '    tb_cheque_recebido.chr_tipo_cheque,'
      '    tb_cheque_emitente.emt_rsocial_nome'
      'from tb_cheque_recebido'
      
        '   left outer join tb_cheque_emitente on (tb_cheque_recebido.chr' +
        '_banco = tb_cheque_emitente.emt_banco_codigo) and (tb_cheque_rec' +
        'ebido.chr_numero_agencia = tb_cheque_emitente.emt_agencia) and (' +
        'tb_cheque_recebido.chr_numero_conta = tb_cheque_emitente.emt_con' +
        'ta)'
      'where '
      '   ('
      '      (tb_cheque_recebido.chr_empresa = :chr_empresa)'
      '   and '
      '      (tb_cheque_recebido.chr_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_cheque_recebido.chr_id_origem = :orcamento)'
      '   )'
      'order by tb_cheque_recebido.chr_id')
    Left = 860
    Top = 167
    ParamData = <
      item
        Name = 'CHR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField
      FieldName = 'CHR_EMPRESA'
      Origin = 'CHR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'CHR_STATUS'
      Origin = 'CHR_STATUS'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'CHR_SITUACAO'
      Origin = 'CHR_SITUACAO'
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CHR_ID'
      Origin = 'CHR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField
      DisplayLabel = 'Banco'
      FieldName = 'CHR_BANCO'
      Origin = 'CHR_BANCO'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'CHR_NUMERO_AGENCIA'
      Origin = 'CHR_NUMERO_AGENCIA'
      Size = 10
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField
      DisplayLabel = 'Conta'
      FieldName = 'CHR_NUMERO_CONTA'
      Origin = 'CHR_NUMERO_CONTA'
      Size = 14
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField
      DisplayLabel = 'N'#250'mero Cheque'
      FieldName = 'CHR_NUMERO_CHEQUE'
      Origin = 'CHR_NUMERO_CHEQUE'
      Size = 15
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'CHR_DT_EMISSAO'
      Origin = 'CHR_DT_EMISSAO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Vencimento'
      FieldName = 'CHR_DT_VENCIMENTO'
      Origin = 'CHR_DT_VENCIMENTO'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField
      DisplayLabel = 'Venc.Original'
      FieldName = 'CHR_VENCIMENTO_ORIGINAL'
      Origin = 'CHR_VENCIMENTO_ORIGINAL'
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'CHR_VALOR_CHEQUE'
      Origin = 'CHR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField
      DisplayLabel = 'Tipo Cheque'
      FieldName = 'CHR_TIPO_CHEQUE'
      Origin = 'CHR_TIPO_CHEQUE'
      Size = 1
    end
    object fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Emitente'
      FieldName = 'EMT_RSOCIAL_NOME'
      Origin = 'EMT_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_CHEQUE_RECEBIDO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CHEQUE_RECEBIDO
    Left = 860
    Top = 217
  end
  object fdqryValorAbertoCliente: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      
        '  sum ((select coalesce(valor_aberto, 0) from sp_recebimento_abe' +
        'rto(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_d' +
        'ate))) as VALOR_ABERTO'
      'from tb_recebimento'
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)'
      '   and'
      '      (tb_recebimento.rec_aberto = '#39'S'#39')'
      '   and'
      '      (tb_recebimento.rec_tipo <> '#39'CR'#39')'
      '   )'
      '')
    Left = 379
    Top = 601
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryValorAbertoClienteVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object fdqryIMP_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_parcela.orcp_empresa,'
      '    tb_orcamento_parcela.orcp_orcamento,'
      '    tb_orcamento_parcela.orcp_valor,'
      
        '    case tb_orcamento_parcela.orcp_especie_moeda when '#39'DN'#39' then ' +
        #39'DINHEIRO'#39
      
        '                                                 when '#39'CC'#39' then ' +
        #39'CARTAO CREDITO'#39
      
        '                                                 when '#39'CH'#39' then ' +
        #39'CHEQUE'#39
      
        '                                                 when '#39'PZ'#39' then ' +
        #39'PRAZO'#39
      
        '                                                 when '#39'CD'#39' then ' +
        #39'CARTAO DEBITO'#39
      
        '                                                 when '#39'BG'#39' then ' +
        #39'BIGOU'#39
      
        '                                                 when '#39'SD'#39' then ' +
        #39'SOLUCAO DELIVERY'#39
      
        '                                                 when '#39'PX'#39' then ' +
        #39'PIX'#39
      '    end as orcp_forma_pagto'
      'from tb_orcamento_parcela'
      'where '
      '   ('
      '      (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)'
      '   and '
      '      (tb_orcamento_parcela.orcp_orcamento = :orcp_orcamento)'
      '   )'
      'order by tb_orcamento_parcela.orcp_parcela')
    Left = 206
    Top = 217
    ParamData = <
      item
        Name = 'ORCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCP_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_FORMA_PGTOORCP_EMPRESA: TIntegerField
      FieldName = 'ORCP_EMPRESA'
      Origin = 'ORCP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_FORMA_PGTOORCP_ORCAMENTO: TIntegerField
      FieldName = 'ORCP_ORCAMENTO'
      Origin = 'ORCP_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_FORMA_PGTOORCP_VALOR: TBCDField
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_FORMA_PGTOORCP_FORMA_PAGTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_FORMA_PAGTO'
      Origin = 'ORCP_FORMA_PAGTO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 14
    end
  end
  object fdqryIMP_PARCELAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and '
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 206
    Top = 264
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID_ORIGEM'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_PARCELASREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PARCELASREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PARCELASREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PARCELASREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PARCELASREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PARCELASREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryIMP_PARCELASREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PARCELASVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PARCELASVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PARCELASREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PARCELASREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PARCELASREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryIMP_PARCELASREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PARCELASREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object fdqryRelCupomFormaPgto: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento_parcela.orcp_parcela,'
      '    tb_orcamento_parcela.orcp_valor,'
      '    tb_orcamento_parcela.orcp_status,'
      '    tb_orcamento_parcela.orcp_especie_moeda,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_vendedor.vdr_rsocial_nome'
      'from tb_orcamento'
      
        '   left outer join tb_orcamento_parcela on (tb_orcamento.orc_emp' +
        'resa = tb_orcamento_parcela.orcp_empresa) and (tb_orcamento.orc_' +
        'id = tb_orcamento_parcela.orcp_orcamento)'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      not(tb_orcamento.orc_status in ('#39'C'#39', '#39'D'#39'))'
      '   and'
      
        '      (tb_orcamento.orc_dt_emissao between :data_inicial and :da' +
        'ta_final)'
      '   and '
      '      (tb_orcamento.orc_vendedor = :orc_vendedor)'
      '   and '
      
        '      (tb_orcamento_parcela.orcp_especie_moeda = :orcp_especie_m' +
        'oeda)'
      '   )'
      
        'order by tb_orcamento_parcela.orcp_especie_moeda, tb_orcamento.o' +
        'rc_id')
    Left = 860
    Top = 312
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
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
        Name = 'ORC_VENDEDOR'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCP_ESPECIE_MOEDA'
        DataType = ftString
        ParamType = ptInput
        Size = 2
      end>
    object fdqryRelCupomFormaPgtoORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRelCupomFormaPgtoORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryRelCupomFormaPgtoORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryRelCupomFormaPgtoORCP_PARCELA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_PARCELA'
      Origin = 'ORCP_PARCELA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRelCupomFormaPgtoORCP_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRelCupomFormaPgtoORCP_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_STATUS'
      Origin = 'ORCP_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRelCupomFormaPgtoORCP_ESPECIE_MOEDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORCP_ESPECIE_MOEDA'
      Origin = 'ORCP_ESPECIE_MOEDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryRelCupomFormaPgtoCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRelCupomFormaPgtoVDR_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_RSOCIAL_NOME'
      Origin = 'VDR_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object frxCupom: TfrxReport
    Tag = 1
    Version = '2023.1'
    DotMatrixReport = False
    EngineOptions.PrintIfEmpty = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 45170.680914097200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure ReportTitle1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  //Se tiver vendedor imprime'
      '  if <vMostraDados> = '#39'N'#39' then'
      '  begin              '
      '    mmDadosEmpresa.Visible := False;  '
      
        '    ReportTitle1.Height := 30;                                  ' +
        '    '
      '  end;'
      ''
      '  //Se for consumidor final n'#227'o imprime a parte de clientes'
      '  if <frxDBDtsCupom."ORC_CLIENTE_AVULSO"> = '#39'S'#39' then'
      '  begin              '
      
        '    mmCliente.Text := '#39'NOME: '#39' + <frxDBDtsCupom."ORC_CLIENTE_NOM' +
        'E">;'
      
        '    mmDocumentacao.Text := '#39'CNPJ/CPF: '#39' + <frxDBDtsCupom."ORC_CL' +
        'IENTE_CNPJ_CPF"> + '#39'   '#39' + '#39'I.E/C.I: '#39' + <frxDBDtsCupom."ORC_CLI' +
        'ENTE_IE_CI">;        '
      '    mmEndereco.Text := <frxDBDtsCupom."ORC_CLIENTE_ENDERECO">;'
      
        '    mmEndNumero.Text := '#39'N.:'#39' + <frxDBDtsCupom."ORC_CLIENTE_NUME' +
        'RO">;        '
      
        '    mmEndBaiCid.Text := <frxDBDtsCupom."ORC_CLIENTE_BAIRRO"> + '#39 +
        ' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_CIDADE">;'
      
        '    mmEstCepTel.Text := <frxDBDtsCupom."ORC_CLIENTE_ESTADO"> + '#39 +
        ' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_CEP"> + '#39' - '#39' +  <frxDBDtsCup' +
        'om."ORC_CLIENTE_TEL">;                                          ' +
        '             '
      '  end            '
      '  else //Se for consumidor final n'#227'o imprime a parte de clientes'
      '  begin              '
      '    if <frxDBDtsCupom."CLI_TIPO_PESSOA"> = '#39'C'#39' then'
      '      ColumnHeader1.Visible := False'
      '    else'
      '    begin'
      
        '      mmCliente.Text := '#39'CLIENTE: '#39' + IntToStr(<frxDBDtsCupom."O' +
        'RC_CLIENTE">) + '#39' - '#39' + <frxDBDtsCupom."CLI_RSOCIAL_NOME">;'
      
        '      mmDocumentacao.Text := '#39'CNPJ/CPF: '#39' + <frxDBDtsCupom."CLI_' +
        'CNPJ_CPF"> + '#39'   '#39' + '#39'I.E/C.I: '#39' + <frxDBDtsCupom."CLI_IE_RG">; ' +
        '         '
      '      mmEndereco.Text := <frxDBDtsCupom."CLI_ENDERECO">;'
      
        '      mmEndNumero.Text := '#39'N.:'#39' + <frxDBDtsCupom."CLI_NUMERO">; ' +
        '           '
      
        '      mmEndBaiCid.Text := <frxDBDtsCupom."CLI_BAIRRO"> + '#39' - '#39' +' +
        ' <frxDBDtsCupom."CID_NOME">;'
      
        '      mmEstCepTel.Text := <frxDBDtsCupom."EST_SIGLA"> + '#39' - '#39' + ' +
        '<frxDBDtsCupom."CLI_CEP"> + '#39' - '#39' + <frxDBDtsCupom."CLI_TELEFONE' +
        '">;'
      '    end;              '
      '  end;                '
      '      '
      '  //Se tiver vendedor imprime'
      '  if <vMostraVendedor> = '#39'N'#39' then'
      '  begin              '
      '    mmVendedor.Visible := False;  '
      
        '    PageHeader1.Height := 60;                                   ' +
        '   '
      '  end;'
      '    '
      '  //Restante na conta for maior que zero aparece'
      '  if <vMostraRestante> = '#39'N'#39' then'
      '  begin              '
      '    mmTituloRestante.Visible := False;'
      '    mmValorRestante.Visible := False;        '
      '    Footer2.Height := 14;        '
      '  end;  '
      ''
      '  if <Page#> = 1 then'
      '  begin'
      '    PageFooter1.Visible := True;                 '
      '    ReportSummary1.Visible := False;'
      '  end'
      '  else'
      '  begin'
      '    PageFooter1.Visible := False;                 '
      '    ReportSummary1.Visible := True;'
      '  end;            '
      'end;      '
      ''
      ''
      'begin'
      '  if (not(<frxDBDtsCupom."ORC_CLIENTE_AVULSO"> = '#39'S'#39') and'
      
        '     not(<frxDBDtsCupom."CLI_TIPO_PESSOA"> = '#39'C'#39'))              ' +
        '                       '
      '  then'
      '   ImpressaoTicketOrcamento.PageCount := 2;         '
      '          '
      'end.')
    ShowProgress = False
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 64
    Top = 167
    Datasets = <
      item
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
      end
      item
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
      end
      item
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vMostraRestante'
        Value = Null
      end
      item
        Name = 'vValorRestante'
        Value = Null
      end
      item
        Name = 'vMostraVendedor'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketOrcamento: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -8
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 72.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 31.529228940000000000
        Top = 328.819110000000000000
        Width = 260.787570000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 31.529228940000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.000699470000000000
          Width = 26.738551050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'SEQ.')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 17.737541580000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 29.364705900000000000
          Top = 2.000699470000000000
          Width = 227.527590790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 73.921259840000000000
          Top = 17.737541580000000000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 114.631578950000000000
          Top = 17.737541580000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'UN.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 139.526315790000000000
          Top = 17.737541580000000000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 17.737541580000000000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 31.370078740000000000
        Top = 381.732530000000000000
        Width = 260.787570000000000000
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
        RowCount = 0
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.934006840000000000
          Width = 26.738551050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_SEQUENCIAL"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 17.763779530000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 29.364705900000000000
          Top = 0.934006840000000000
          Width = 227.527590790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 73.921259840000000000
          Top = 17.763779530000000000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 114.631578950000000000
          Top = 17.763779530000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_UNIDADE"] X')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 139.526315790000000000
          Top = 17.763779530000000000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 17.763779530000000000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 49.133858270000000000
        Top = 117.165430000000000000
        Width = 260.787570000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 49.133858270000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 16.564978700000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDtsCupom."ORC_NUMERO"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.517359650000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA: [frxDBDtsCupom."ORC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 32.746443810000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'VENDEDOR: [frxDBDtsCupom."ORC_VENDEDOR"] - [frxDBDtsCupom."VDR_F' +
              'ANTASIA_APELIDO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 62.362204720000000000
        Top = 434.645950000000000000
        Width = 260.787570000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 62.362204720000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 181.270156690000000000
          Top = 2.161002630000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_SUB_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.161002629999980000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'SUB-TOTAL (+):')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 181.270156690000000000
          Top = 16.842494740000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_DESCONTO_VALOR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 16.842494740000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DESCONTO (-):')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 181.270156690000000000
          Top = 31.526705260000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_ACRESCIMO_VALOR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 31.526705260000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'ACR'#201'SCIMO (+):')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 181.270156690000000000
          Top = 46.474073680000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 46.474073680000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.874015750000000000
        Top = 521.575140000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'PagamentosOnBeforePrint'
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
        RowCount = 0
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 181.270156690000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_FORMA_PAGTO"]:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 31.748031496063000000
        Top = 559.370440000000000000
        Width = 260.787570000000000000
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 181.270156690000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TROCO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTituloRestante: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 15.094928100000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'D'#201'BITO DO CLIENTE:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmValorRestante: TfrxMemoView
          AllowVectorExport = True
          Left = 181.270156690000000000
          Top = 15.094928100000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vValorRestante]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 111.248608570000000000
        Top = 782.362710000000000000
        Width = 260.787570000000000000
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 0.755905510000000000
          Width = 266.456690470000000000
          Height = 106.166634210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            ''
            'OBRIGADO PELA PREFERENCIA'
            'VOLTE SEMPRE!'
            '*** SEM VALOR FISCAL ***'
            '[Page#]'
            '.')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 77.781777270000000000
        Top = 188.976500000000000000
        Width = 260.787570000000000000
        object mmCliente: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.619665710000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDtsCupom."ORC_CLIENTE"] - [frxDBDtsCupom."CLI_RSO' +
              'CIAL_NOME"]')
          ParentFont = False
        end
        object mmEndereco: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 30.823666230000000000
          Width = 209.763740470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_ENDERECO"]')
          ParentFont = False
        end
        object mmEndBaiCid: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 45.613139920000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_BAIRRO"] - [frxDBDtsCupom."CID_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object mmEstCepTel: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 60.455245180000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDtsCupom."EST_SIGLA"] - [frxDBDtsCupom."CLI_CEP"] - TEL: [' +
              'frxDBDtsCupom."CLI_TELEFONE"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object mmDocumentacao: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 15.737785710000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CNPJ/CPF: [frxDBDtsCupom."CLI_CNPJ_CPF"]   I.E/C.I: [frxDBDtsCup' +
              'om."CLI_IE_RG"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmEndNumero: TfrxMemoView
          AllowVectorExport = True
          Left = 210.653680000000000000
          Top = 30.823666230000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_NUMERO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 111.118110240000000000
        Top = 650.079160000000000000
        Visible = False
        Width = 260.787570000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 266.456690470000000000
          Height = 106.166634210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            ''
            ''
            ''
            'Ass: ___________________________________'
            '[Page#]'
            '.')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDtsCupom: TfrxDBDataset
    UserName = 'frxDBDtsCupom'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORC_EMPRESA=ORC_EMPRESA'
      'ORC_ID=ORC_ID'
      'ORC_NUMERO=ORC_NUMERO'
      'ORC_COMANDA=ORC_COMANDA'
      'ORC_MESA=ORC_MESA'
      'ORC_NR_ITENS=ORC_NR_ITENS'
      'ORC_STATUS=ORC_STATUS'
      'ORC_DESCONTO_VALOR=ORC_DESCONTO_VALOR'
      'ORC_INDICADOR_DESCONTO=ORC_INDICADOR_DESCONTO'
      'ORC_ACRESCIMO_VALOR=ORC_ACRESCIMO_VALOR'
      'ORC_INDICADOR_ACRESCIMO=ORC_INDICADOR_ACRESCIMO'
      'ORC_VALOR_PARCELADO=ORC_VALOR_PARCELADO'
      'ORC_NR_PARCELAS=ORC_NR_PARCELAS'
      'ORC_VALOR_PARCELA=ORC_VALOR_PARCELA'
      'ORC_OBSERVACAO=ORC_OBSERVACAO'
      'ORC_SUB_TOTAL=ORC_SUB_TOTAL'
      'ORC_VENDEDOR=ORC_VENDEDOR'
      'ORC_DT_EMISSAO=ORC_DT_EMISSAO'
      'ORC_DT_LANCAMENTO=ORC_DT_LANCAMENTO'
      'ORC_VALOR_TOTAL=ORC_VALOR_TOTAL'
      'ORC_VALOR_TROCO=ORC_VALOR_TROCO'
      'ORC_VALOR_PAGO=ORC_VALOR_PAGO'
      'ORC_USUARIO=ORC_USUARIO'
      'ORC_TIPO_VENDA=ORC_TIPO_VENDA'
      'ORC_VLR_TAXA_ENTRGA=ORC_VLR_TAXA_ENTRGA'
      'ORC_PGTO_DELIVERY=ORC_PGTO_DELIVERY'
      'ORC_ORDEM_DELIVERY=ORC_ORDEM_DELIVERY'
      'ORC_CLIENTE=ORC_CLIENTE'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_FANTASIA_APELIDO=CLI_FANTASIA_APELIDO'
      'CLI_TIPO_PESSOA=CLI_TIPO_PESSOA'
      'CLI_CNPJ_CPF=CLI_CNPJ_CPF'
      'CLI_IE_RG=CLI_IE_RG'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_COMPLEMENTO=CLI_COMPLEMENTO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CLI_CELULAR=CLI_CELULAR'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA'
      'VDR_FANTASIA_APELIDO=VDR_FANTASIA_APELIDO'
      'ORC_CLIENTE_AVULSO=ORC_CLIENTE_AVULSO'
      'ORC_CLIENTE_NOME=ORC_CLIENTE_NOME'
      'ORC_CLIENTE_ENDERECO=ORC_CLIENTE_ENDERECO'
      'ORC_CLIENTE_BAIRRO=ORC_CLIENTE_BAIRRO'
      'ORC_CLIENTE_CIDADE=ORC_CLIENTE_CIDADE'
      'ORC_CLIENTE_CEP=ORC_CLIENTE_CEP'
      'ORC_CLIENTE_ESTADO=ORC_CLIENTE_ESTADO'
      'ORC_CLIENTE_TEL=ORC_CLIENTE_TEL'
      'ORC_CLIENTE_IE_CI=ORC_CLIENTE_IE_CI'
      'ORC_CLIENTE_CNPJ_CPF=ORC_CLIENTE_CNPJ_CPF'
      'ORC_CLIENTE_NUMERO=ORC_CLIENTE_NUMERO'
      'ORC_PEDIDO_DIA=ORC_PEDIDO_DIA'
      'ORC_VALOR_ABERTO=ORC_VALOR_ABERTO'
      'ORC_VALOR_CREDITO=ORC_VALOR_CREDITO'
      'ORC_STATUS_DESC=ORC_STATUS_DESC')
    DataSet = fdqryIMP_ORCAMENTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 64
    Top = 406
  end
  object frxDBDtsItens: TfrxDBDataset
    UserName = 'frxDBDtsItens'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORCI_EMPRESA=ORCI_EMPRESA'
      'ORCI_STATUS=ORCI_STATUS'
      'ORCI_ORCAMENTO=ORCI_ORCAMENTO'
      'ORCI_PRODUTO=ORCI_PRODUTO'
      'ORCI_PRODUTO_DIGITADO=ORCI_PRODUTO_DIGITADO'
      'ORCI_OBS_ITEM=ORCI_OBS_ITEM'
      'ORCI_UNIDADE=ORCI_UNIDADE'
      'ORCI_VALOR_UNITARIO=ORCI_VALOR_UNITARIO'
      'ORCI_VALOR_ACRESCIMO=ORCI_VALOR_ACRESCIMO'
      'ORCI_ACRESCIMO_RATEADO=ORCI_ACRESCIMO_RATEADO'
      'ORCI_VALOR_DESCONTO=ORCI_VALOR_DESCONTO'
      'ORCI_DESCONTO_RATEADO=ORCI_DESCONTO_RATEADO'
      'ORCI_QUANTIDADE=ORCI_QUANTIDADE'
      'ORCI_SUB_TOTAL=ORCI_SUB_TOTAL'
      'ORCI_VALOR_TOTAL=ORCI_VALOR_TOTAL'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'ORCI_SEQUENCIAL=ORCI_SEQUENCIAL'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'PMAR_DESCRICAO=PMAR_DESCRICAO'
      'PSGR_DESCRICAO=PSGR_DESCRICAO'
      'ORCI_VALOR_UNITARIO_PRODUTO=ORCI_VALOR_UNITARIO_PRODUTO'
      'ORCI_LOCAL_VENDA=ORCI_LOCAL_VENDA')
    DataSet = fdqryIMP_ORCAMENTO_ITEM_FAST
    BCDToCurrency = False
    DataSetOptions = []
    Left = 64
    Top = 504
  end
  object fdqryTB_NOTA_SERIE_D: TFDQuery
    OnCalcFields = fdqryTB_NOTA_SERIE_DCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor.nfc_empresa,'
      '    tb_nota_fiscal_consumidor.nfc_id,'
      '    tb_nota_fiscal_consumidor.nfc_dt_venda,'
      '    tb_nota_fiscal_consumidor.nfc_sub_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_total,'
      '    tb_nota_fiscal_consumidor.nfc_valor_desconto,'
      '    tb_nota_fiscal_consumidor.nfc_situacao'
      'from tb_nota_fiscal_consumidor'
      'where '
      '   ('
      '      (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)'
      '   and '
      '      (tb_nota_fiscal_consumidor.nfc_id = :nfc_id)'
      '   and '
      '      (tb_nota_fiscal_consumidor.nfc_dt_venda = :nfc_data)'
      '   )')
    Left = 529
    Top = 358
    ParamData = <
      item
        Name = 'NFC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFC_DATA'
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_SERIE_DNFC_EMPRESA: TIntegerField
      FieldName = 'NFC_EMPRESA'
      Origin = 'NFC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_DNFC_ID: TIntegerField
      FieldName = 'NFC_ID'
      Origin = 'NFC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_DNFC_DT_VENDA: TDateField
      FieldName = 'NFC_DT_VENDA'
      Origin = 'NFC_DT_VENDA'
    end
    object fdqryTB_NOTA_SERIE_DNFC_SUB_TOTAL: TBCDField
      FieldName = 'NFC_SUB_TOTAL'
      Origin = 'NFC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_DNFC_VALOR_TOTAL: TBCDField
      FieldName = 'NFC_VALOR_TOTAL'
      Origin = 'NFC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_DNFC_VALOR_DESCONTO: TBCDField
      FieldName = 'NFC_VALOR_DESCONTO'
      Origin = 'NFC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_DNFC_SITUACAO: TStringField
      FieldName = 'NFC_SITUACAO'
      Origin = 'NFC_SITUACAO'
      Size = 1
    end
    object fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TOTAL'
    end
    object fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_SUB_TOTAL'
    end
    object fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO'
    end
  end
  object dsTB_NOTA_SERIE_D: TDataSource
    DataSet = fdqryTB_NOTA_SERIE_D
    Left = 529
    Top = 406
  end
  object dsTB_NOTA_SERIE_D_ITEM: TDataSource
    DataSet = fdqryTB_NOTA_SERIE_D_ITEM
    Left = 687
    Top = 406
  end
  object fdqryTB_NOTA_SERIE_D_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor_item.nfci_empresa,'
      '    tb_nota_fiscal_consumidor_item.nfci_numero_nota,'
      '    tb_nota_fiscal_consumidor_item.nfci_sequencia,'
      '    tb_nota_fiscal_consumidor_item.nfci_produto,'
      '    tb_nota_fiscal_consumidor_item.nfci_unidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_quantidade,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_unitario,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_total,'
      '    tb_nota_fiscal_consumidor_item.nfci_valor_desconto,'
      '    tb_nota_fiscal_consumidor_item.nfci_situacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_sub_total,'
      '    tb_nota_fiscal_consumidor_item.nfci_tributacao,'
      '    tb_nota_fiscal_consumidor_item.nfci_aliquota,'
      '    tb_nota_fiscal_consumidor_item.nfci_icms_valor'
      'from tb_nota_fiscal_consumidor_item'
      'where '
      '   ('
      
        '      (tb_nota_fiscal_consumidor_item.nfci_empresa = :nfci_empre' +
        'sa)'
      '   and '
      
        '      (tb_nota_fiscal_consumidor_item.nfci_numero_nota = :nfci_i' +
        'd)'
      '   )')
    Left = 687
    Top = 358
    ParamData = <
      item
        Name = 'NFCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField
      FieldName = 'NFCI_EMPRESA'
      Origin = 'NFCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField
      FieldName = 'NFCI_NUMERO_NOTA'
      Origin = 'NFCI_NUMERO_NOTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField
      FieldName = 'NFCI_SEQUENCIA'
      Origin = 'NFCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_PRODUTO: TIntegerField
      FieldName = 'NFCI_PRODUTO'
      Origin = 'NFCI_PRODUTO'
      Required = True
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_UNIDADE: TStringField
      DisplayWidth = 4
      FieldName = 'NFCI_UNIDADE'
      Origin = 'NFCI_UNIDADE'
      Size = 4
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_QUANTIDADE: TBCDField
      FieldName = 'NFCI_QUANTIDADE'
      Origin = 'NFCI_QUANTIDADE'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_UNITARIO: TBCDField
      FieldName = 'NFCI_VALOR_UNITARIO'
      Origin = 'NFCI_VALOR_UNITARIO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_TOTAL: TBCDField
      FieldName = 'NFCI_VALOR_TOTAL'
      Origin = 'NFCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_DESCONTO: TBCDField
      FieldName = 'NFCI_VALOR_DESCONTO'
      Origin = 'NFCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_SITUACAO: TStringField
      FieldName = 'NFCI_SITUACAO'
      Origin = 'NFCI_SITUACAO'
      Size = 1
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_SUB_TOTAL: TBCDField
      FieldName = 'NFCI_SUB_TOTAL'
      Origin = 'NFCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_TRIBUTACAO: TStringField
      FieldName = 'NFCI_TRIBUTACAO'
      Origin = 'NFCI_TRIBUTACAO'
      Size = 5
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_ALIQUOTA: TBCDField
      FieldName = 'NFCI_ALIQUOTA'
      Origin = 'NFCI_ALIQUOTA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NOTA_SERIE_D_ITEMNFCI_ICMS_VALOR: TBCDField
      FieldName = 'NFCI_ICMS_VALOR'
      Origin = 'NFCI_ICMS_VALOR'
      Precision = 18
      Size = 2
    end
  end
  object fdqryPESQUISA_SERIE_D_ITEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_consumidor_item.nfci_empresa,'
      '    tb_nota_fiscal_consumidor_item.nfci_numero_nota,'
      '    tb_nota_fiscal_consumidor_item.nfci_sequencia,'
      '    tb_nota_fiscal_consumidor_item.nfci_situacao'
      'from tb_nota_fiscal_consumidor_item'
      'where '
      '   ('
      
        '      (tb_nota_fiscal_consumidor_item.nfci_empresa = :ncfi_empre' +
        'sa)'
      '   and '
      
        '      (tb_nota_fiscal_consumidor_item.nfci_numero_nota = :nfci_i' +
        'd)'
      '   and '
      
        '      (tb_nota_fiscal_consumidor_item.nfci_sequencia = :nfci_seq' +
        'uencia)'
      '   )')
    Left = 860
    Top = 358
    ParamData = <
      item
        Name = 'NCFI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NFCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'NFCI_SEQUENCIA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField
      FieldName = 'NFCI_EMPRESA'
      Origin = 'NFCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField
      FieldName = 'NFCI_NUMERO_NOTA'
      Origin = 'NFCI_NUMERO_NOTA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField
      FieldName = 'NFCI_SEQUENCIA'
      Origin = 'NFCI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SERIE_D_ITEMNFCI_SITUACAO: TStringField
      FieldName = 'NFCI_SITUACAO'
      Origin = 'NFCI_SITUACAO'
      Size = 1
    end
  end
  object fdqryIMP_ORCAMENTO_ITEM_FAST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_item.orci_empresa,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_orcamento,'
      
        '    lpad(tb_orcamento_item.orci_sequencial, 3, '#39'0'#39') as orci_sequ' +
        'encial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_produto_digitado,'
      '    tb_orcamento_item.orci_obs_item,'
      '    tb_orcamento_item.orci_unidade,    '
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_unitario_produto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_produto.prd_descricao,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_marca.pmar_descricao,'
      '    tb_prod_sub_grupo.psgr_descricao,'
      
        '    CASE tb_orcamento_item.orci_local_venda WHEN '#39'B'#39' THEN '#39'TIPO ' +
        'ENTREGA: BALCAO'#39
      
        '                                            WHEN '#39'V'#39' THEN '#39'TIPO ' +
        'ENTREGA: VIAGEM'#39' '
      '     END AS orci_local_venda'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_prod_grupo.pgru_empresa ' +
        '= tb_produto.prd_empresa) and (tb_prod_grupo.pgru_id = tb_produt' +
        'o.prd_grupo)'
      
        '   left outer join tb_prod_marca on (tb_prod_marca.pmar_empresa ' +
        '= tb_produto.prd_empresa) and (tb_prod_marca.pmar_id = tb_produt' +
        'o.prd_marca)'
      
        '   left outer join tb_prod_sub_grupo on (tb_prod_sub_grupo.psgr_' +
        'empresa = tb_produto.prd_empresa) and (tb_prod_sub_grupo.psgr_id' +
        ' = tb_produto.prd_subgrupo)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   )'
      'order by tb_produto.prd_descricao')
    Left = 206
    Top = 312
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_EMPRESA: TIntegerField
      FieldName = 'ORCI_EMPRESA'
      Origin = 'ORCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_STATUS: TStringField
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_PRODUTO_DIGITADO: TStringField
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_OBS_ITEM: TStringField
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_UNIDADE: TStringField
      DisplayWidth = 4
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 4
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_ACRESCIMO: TBCDField
      FieldName = 'ORCI_VALOR_ACRESCIMO'
      Origin = 'ORCI_VALOR_ACRESCIMO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_ACRESCIMO_RATEADO: TBCDField
      FieldName = 'ORCI_ACRESCIMO_RATEADO'
      Origin = 'ORCI_ACRESCIMO_RATEADO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_DESCONTO: TBCDField
      FieldName = 'ORCI_VALOR_DESCONTO'
      Origin = 'ORCI_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_DESCONTO_RATEADO: TBCDField
      FieldName = 'ORCI_DESCONTO_RATEADO'
      Origin = 'ORCI_DESCONTO_RATEADO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_SUB_TOTAL: TBCDField
      FieldName = 'ORCI_SUB_TOTAL'
      Origin = 'ORCI_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_SEQUENCIAL: TStringField
      Alignment = taRightJustify
      AutoGenerateValue = arDefault
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInKey]
      ReadOnly = True
      Size = 3
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTPMAR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PMAR_DESCRICAO'
      Origin = 'PMAR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTPSGR_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PSGR_DESCRICAO'
      Origin = 'PSGR_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_VALOR_UNITARIO_PRODUTO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO_PRODUTO'
      Origin = 'ORCI_VALOR_UNITARIO_PRODUTO'
      Precision = 18
    end
    object fdqryIMP_ORCAMENTO_ITEM_FASTORCI_LOCAL_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 30
      FieldName = 'ORCI_LOCAL_VENDA'
      Origin = 'ORCI_LOCAL_VENDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 30
    end
  end
  object frxdbdtstPgto: TfrxDBDataset
    UserName = 'frxDBDatasetPgto'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ORCP_EMPRESA=ORCP_EMPRESA'
      'ORCP_ORCAMENTO=ORCP_ORCAMENTO'
      'ORCP_VALOR=ORCP_VALOR'
      'ORCP_FORMA_PAGTO=ORCP_FORMA_PAGTO')
    DataSet = fdqryIMP_FORMA_PGTO
    BCDToCurrency = False
    DataSetOptions = []
    Left = 64
    Top = 457
  end
  object frxdbdtstParcelas: TfrxDBDataset
    UserName = 'frxDBDatasetParcelas'
    CloseDataSource = False
    FieldAliases.Strings = (
      'REC_ID=REC_ID'
      'REC_EMPRESA=REC_EMPRESA'
      'REC_STATUS=REC_STATUS'
      'REC_CLIENTE=REC_CLIENTE'
      'REC_DT_VENCIMENTO=REC_DT_VENCIMENTO'
      'REC_ORIGEM=REC_ORIGEM'
      'REC_ID_ORIGEM=REC_ID_ORIGEM'
      'REC_DOCUMENTO=REC_DOCUMENTO'
      'VALOR_DOCUMENTO=VALOR_DOCUMENTO'
      'CLI_RSOCIAL_NOME=CLI_RSOCIAL_NOME'
      'CLI_ENDERECO=CLI_ENDERECO'
      'CLI_NUMERO=CLI_NUMERO'
      'CLI_BAIRRO=CLI_BAIRRO'
      'CLI_CEP=CLI_CEP'
      'CLI_TELEFONE=CLI_TELEFONE'
      'CID_NOME=CID_NOME'
      'EST_SIGLA=EST_SIGLA')
    DataSet = fdqryIMP_PROMISSORIAS_FAST
    BCDToCurrency = False
    DataSetOptions = []
    Left = 379
    Top = 457
  end
  object frxPromissorias: TfrxReport
    Tag = 1
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 46097.439610509260000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 64
    Top = 217
    Datasets = <
      item
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end
      item
        Name = 'vRazaoSocial'
        Value = Null
      end
      item
        Name = 'vCNPJ'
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
    object RelPromissorias: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 542.362204720000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
        RowCount = 0
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 3.039270000000000000
          Width = 451.653660470000000000
          Height = 26.456710000000000000
          DataField = 'PRO_EMPRESA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 29.544682410000000000
          Width = 451.653660470000000000
          Height = 45.354360000000000000
          DataField = 'PRO_EMPRESA_DADOS'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_DADOS"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 520.000000000000000000
          Top = 3.039270000000000000
          Width = 177.637910000000000000
          Height = 34.015770000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 520.000000000000000000
          Top = 40.883294380000000000
          Width = 177.637910000000000000
          Height = 34.015748030000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'R$[frxDBDatasetPromissorias."PRO_VALOR"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 72.119512410000000000
          Width = 718.110700000000000000
          Height = 3.779530000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 79.102350000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Documento:')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO1: TfrxMemoView
          AllowVectorExport = True
          Left = 77.000000000000000000
          Top = 79.102350000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DOCUMENTO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 293.157700000000000000
          Top = 78.779530000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Venda:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 339.480520000000000000
          Top = 78.779530000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_NUMERO_VENDA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_NUMERO_VENDA"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 561.000000000000000000
          Top = 79.102350000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 621.000000000000000000
          Top = 79.102350000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DT_EMISSAO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 57.000000000000000000
          Top = 130.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'No dia')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasPRO_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 102.000000000000000000
          Top = 130.102350000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 178.000000000000000000
          Top = 130.102350000000000000
          Width = 468.661720000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'pagarei por esta '#250'nica via de NOTA PROMISS'#211'RIA emitida por compu' +
              'tador a')
          ParentFont = False
        end
        object vRazaoSocial: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 151.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_RAZAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 189.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ou a sua ordem, a quantia de')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 208.102350000000000000
          Width = 680.315075350000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EXTENSO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 269.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sacado:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 288.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cnpj/Cpf:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 307.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 345.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 364.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 515.000000000000000000
          Top = 363.834880000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Ven:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 22.000000000000000000
          Top = 422.102350000000000000
          Width = 166.299320000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '_____/_____/__________'
            'Data do Aceite')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 191.000000000000000000
          Top = 422.102350000000000000
          Width = 506.457020000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '____'
            'Assinatura do Sacado')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 269.102350000000000000
          Width = 631.181510000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_SACADO"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 288.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CNPJ_CPF_SACADO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 307.102350000000000000
          Width = 439.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_END_SACADO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 515.000000000000000000
          Top = 307.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 560.000000000000000000
          Top = 307.102350000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_BAI_SACADO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 345.102350000000000000
          Width = 233.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CID_SACADO"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 307.000000000000000000
          Top = 345.102350000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 333.000000000000000000
          Top = 345.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EST_SACADO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 373.000000000000000000
          Top = 345.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 407.000000000000000000
          Top = 345.102350000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEP_SACADO"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 364.102350000000000000
          Width = 105.826771650000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TEL_SACADO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 556.559370000000000000
          Top = 363.834880000000000000
          Width = 144.448670000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_VENDEDOR"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 170.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CNPJ: [frxDBDatasetPromissorias."PRO_EMPRESA_CNPJ"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 186.346630000000000000
          Top = 363.834880000000000000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cel:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 232.346630000000000000
          Top = 363.834880000000000000
          Width = 98.267711650000000000
          Height = 18.897650000000000000
          DataField = 'PRO_CEL_SACADO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEL_SACADO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 357.575140000000000000
          Top = 363.834880000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cel 2:')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          AllowVectorExport = True
          Left = 403.102418350000000000
          Top = 363.834880000000000000
          Width = 105.826771650000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_FAX_SACADO"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 326.362400000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Compl:')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 326.362400000000000000
          Width = 438.425480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_COM_SACADO"]')
          ParentFont = False
        end
      end
    end
  end
  object fdqryIMP_PROMISSORIAS_FAST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_cliente,'
      '    tb_recebimento.rec_dt_vencimento,   '
      '    tb_recebimento.rec_dt_emissao,  '
      '    tb_recebimento.rec_documento,'
      
        '    ( coalesce(tb_recebimento.rec_valor, 0) - coalesce(tb_recebi' +
        'mento.rec_valor_desc_cartao, 0)- coalesce(tb_recebimento.rec_val' +
        'or_desconto, 0) + coalesce(tb_recebimento.rec_valor_acrescimo, 0' +
        ') ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      '    tb_recebimento.rec_valor, '
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_boleto,   '
      '    tb_recebimento.rec_origem,'
      '    tb_recebimento.rec_id_origem'
      'from tb_recebimento'
      ' '
      'where '
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      (tb_recebimento.rec_id = :rec_id)'
      '   and'
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '   and '
      '      (tb_recebimento.rec_status = '#39'AB'#39')'
      '   )'
      'order by tb_recebimento.rec_id')
    Left = 206
    Top = 358
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_PROMISSORIAS_FASTREC_ID: TIntegerField
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_STATUS: TStringField
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_CLIENTE: TIntegerField
      FieldName = 'REC_CLIENTE'
      Origin = 'REC_CLIENTE'
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_DT_VENCIMENTO: TDateField
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_DT_EMISSAO: TDateField
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_DOCUMENTO: TStringField
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryIMP_PROMISSORIAS_FASTVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_VALOR: TBCDField
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_BOLETO: TStringField
      FieldName = 'REC_BOLETO'
      Origin = 'REC_BOLETO'
      Size = 1
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_ORIGEM: TStringField
      FieldName = 'REC_ORIGEM'
      Origin = 'REC_ORIGEM'
      Required = True
      Size = 30
    end
    object fdqryIMP_PROMISSORIAS_FASTREC_ID_ORIGEM: TIntegerField
      FieldName = 'REC_ID_ORIGEM'
      Origin = 'REC_ID_ORIGEM'
    end
  end
  object frxSangriaSuprimento: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Daruma DR800'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42915.617896377300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 64
    Top = 264
    Datasets = <
      item
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vTitulo'
        Value = Null
      end
      item
        Name = 'vCaixa'
        Value = Null
      end
      item
        Name = 'vUsuario'
        Value = Null
      end
      item
        Name = 'vEspecie'
        Value = Null
      end
      item
        Name = 'vValor'
        Value = Null
      end
      item
        Name = 'vDestino'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketSangriaSuprimentoEpson: TfrxReportPage
      PaperWidth = 79.000000000000000000
      PaperHeight = 1000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Bin = 257
      BinOtherPages = 257
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object Memo6: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 75.428571430000000000
        Width = 255.118110240000000000
        Height = 5.295838020000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Times New Roman'
        Font.Style = []
        Frame.Typ = [ftBottom]
        ParentFont = False
      end
      object Memo2: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 4.000000000000000000
        Width = 255.118110240000000000
        Height = 26.456710000000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = [fsBold]
        Frame.Typ = [ftBottom]
        HAlign = haCenter
        Memo.UTF8W = (
          '[vTitulo]')
        ParentFont = False
        VAlign = vaCenter
      end
      object Memo3: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 47.016122990000000000
        Width = 255.118110240000000000
        Height = 15.118120000000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'CAIXA: [vCaixa]')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 31.968503940000000000
        Width = 255.118110240000000000
        Height = 15.118120000000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'DATA: [Date] [Time]')
        ParentFont = False
      end
      object mmVendedor: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 63.197588100000000000
        Width = 255.118110240000000000
        Height = 15.118120000000000000
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'USUARIO: [vUsuario]')
        ParentFont = False
      end
      object Memo15: TfrxMemoView
        AllowVectorExport = True
        Left = 32.929133860000000000
        Top = 102.911873810000000000
        Width = 158.227110100000000000
        Height = 13.606299210000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[vEspecie]')
        ParentFont = False
      end
      object Memo17: TfrxMemoView
        AllowVectorExport = True
        Left = 187.537268780000000000
        Top = 102.911873810000000000
        Width = 92.289495550000000000
        Height = 13.606299210000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        HAlign = haRight
        Memo.UTF8W = (
          '[vValor]')
        ParentFont = False
      end
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 114.816635710000000000
        Width = 255.118110240000000000
        Height = 5.295838020000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = [ftBottom]
        ParentFont = False
      end
      object Memo5: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 120.864254760000000000
        Width = 255.118110240000000000
        Height = 52.913420000000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          '[vDestino]')
        ParentFont = False
      end
      object Memo53: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 173.864254760000000000
        Width = 255.118110240000000000
        Height = 77.232838570000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          ''
          ''
          'Ass.: ____________________________________'
          ''
          ''
          '.')
        ParentFont = False
      end
      object Memo7: TfrxMemoView
        AllowVectorExport = True
        Left = 32.929133860000000000
        Top = 83.197588100000000000
        Width = 158.227110100000000000
        Height = 13.606299210000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = [fsBold]
        Frame.Typ = []
        Memo.UTF8W = (
          'TIPO MOEDA')
        ParentFont = False
      end
      object Memo8: TfrxMemoView
        AllowVectorExport = True
        Left = 187.537268780000000000
        Top = 83.197588100000000000
        Width = 92.289495550000000000
        Height = 13.606299210000000000
        DisplayFormat.FormatStr = '%2.2n'
        DisplayFormat.Kind = fkNumeric
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = [fsBold]
        Frame.Typ = []
        HAlign = haRight
        Memo.UTF8W = (
          'VALOR (R$)')
        ParentFont = False
      end
      object Memo9: TfrxMemoView
        AllowVectorExport = True
        Left = 31.000000000000000000
        Top = 93.626159520000000000
        Width = 255.118110240000000000
        Height = 5.295838020000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Times New Roman'
        Font.Style = []
        Frame.Typ = [ftBottom]
        ParentFont = False
      end
    end
  end
  object frxdbdtstPromissorias: TfrxDBDataset
    UserName = 'frxDBDatasetPromissorias'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PRO_EMPRESA=PRO_EMPRESA'
      'PRO_EMPRESA_DADOS=PRO_EMPRESA_DADOS'
      'PRO_EMPRESA_CNPJ=PRO_EMPRESA_CNPJ'
      'PRO_EMPRESA_RAZAO=PRO_EMPRESA_RAZAO'
      'PRO_ORDEM=PRO_ORDEM'
      'PRO_DOCUMENTO=PRO_DOCUMENTO'
      'PRO_NUMERO_VENDA=PRO_NUMERO_VENDA'
      'PRO_DT_EMISSAO=PRO_DT_EMISSAO'
      'PRO_DT_VENCIMENTO=PRO_DT_VENCIMENTO'
      'PRO_VALOR=PRO_VALOR'
      'PRO_EXTENSO=PRO_EXTENSO'
      'PRO_SACADO=PRO_SACADO'
      'PRO_CNPJ_CPF_SACADO=PRO_CNPJ_CPF_SACADO'
      'PRO_END_SACADO=PRO_END_SACADO'
      'PRO_BAI_SACADO=PRO_BAI_SACADO'
      'PRO_COM_SACADO=PRO_COM_SACADO'
      'PRO_CID_SACADO=PRO_CID_SACADO'
      'PRO_EST_SACADO=PRO_EST_SACADO'
      'PRO_CEP_SACADO=PRO_CEP_SACADO'
      'PRO_TEL_SACADO=PRO_TEL_SACADO'
      'PRO_VENDEDOR=PRO_VENDEDOR'
      'PRO_CEL_SACADO=PRO_CEL_SACADO'
      'PRO_TRAB_RAZAO=PRO_TRAB_RAZAO'
      'PRO_TRAB_COMPLEMENTO=PRO_TRAB_COMPLEMENTO'
      'PRO_TRAB_ENDERECO=PRO_TRAB_ENDERECO'
      'PRO_TRAB_NUMERO=PRO_TRAB_NUMERO'
      'PRO_TRAB_BAIRRO=PRO_TRAB_BAIRRO'
      'PRO_TRAB_CIDADE=PRO_TRAB_CIDADE'
      'PRO_TRAB_UF=PRO_TRAB_UF'
      'PRO_TRAB_CEP=PRO_TRAB_CEP'
      'PRO_TRAB_TELEFONE=PRO_TRAB_TELEFONE'
      'PRO_FAX_SACADO=PRO_FAX_SACADO')
    DataSet = fdmPromissorias
    BCDToCurrency = False
    DataSetOptions = []
    Left = 379
    Top = 504
  end
  object frxImprimir_Promissoria: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 46097.430563368060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      ''
      'end.')
    ShowProgress = False
    Left = 64
    Top = 312
    Datasets = <
      item
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
      end
      item
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end
      item
        Name = 'vRazaoSocial'
        Value = Null
      end
      item
        Name = 'vCNPJ'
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
    object RelPromissorias: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 504.566904720000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
        RowCount = 0
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 18.039270000000000000
          Width = 451.653660470000000000
          Height = 26.456710000000000000
          DataField = 'PRO_EMPRESA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 44.544682410000000000
          Width = 451.653660470000000000
          Height = 45.354360000000000000
          DataField = 'PRO_EMPRESA_DADOS'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_DADOS"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 520.000000000000000000
          Top = 18.039270000000000000
          Width = 177.637910000000000000
          Height = 34.015770000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasVALOR_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 520.000000000000000000
          Top = 55.883294380000000000
          Width = 177.637910000000000000
          Height = 34.015748030000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'R$[frxDBDatasetPromissorias."PRO_VALOR"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Top = 87.119512410000000000
          Width = 718.110700000000000000
          Height = 3.779530000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -27
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 94.102350000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Documento:')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO1: TfrxMemoView
          AllowVectorExport = True
          Left = 77.000000000000000000
          Top = 94.102350000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DOCUMENTO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 293.157700000000000000
          Top = 93.779530000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Venda:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 339.480520000000000000
          Top = 93.779530000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_NUMERO_VENDA'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_NUMERO_VENDA"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 561.000000000000000000
          Top = 94.102350000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 621.000000000000000000
          Top = 94.102350000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'PRO_DT_EMISSAO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 57.000000000000000000
          Top = 130.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'No dia')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasPRO_DT_VENCIMENTO: TfrxMemoView
          AllowVectorExport = True
          Left = 102.000000000000000000
          Top = 130.102350000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 178.000000000000000000
          Top = 130.102350000000000000
          Width = 468.661720000001000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'pagarei por esta '#250'nica via de NOTA PRONISS'#211'RIA emitida por compu' +
              'tador a')
          ParentFont = False
        end
        object vRazaoSocial: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 151.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_RAZAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 189.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'ou a sua ordem, a quantia de')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 208.102350000000000000
          Width = 680.315075350000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EXTENSO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 245.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sacado:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 264.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cnpj/Cpf:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 283.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 321.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 1.000000000000000000
          Top = 340.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 492.322820000000000000
          Top = 339.834880000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vendedor:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 25.779530000000000000
          Top = 413.968460000000000000
          Width = 166.299320000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '_____/_____/__________'
            'Data do Aceite')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 194.779530000000000000
          Top = 413.968460000000000000
          Width = 506.457020000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '____'
            'Assinatura do Sacado')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 245.102350000000000000
          Width = 631.181510000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_SACADO"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 264.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CNPJ_CPF_SACADO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 283.102350000000000000
          Width = 439.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_END_SACADO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          AllowVectorExport = True
          Left = 515.000000000000000000
          Top = 283.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          AllowVectorExport = True
          Left = 561.559370000000000000
          Top = 283.102350000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_BAI_SACADO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 321.102350000000000000
          Width = 233.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CID_SACADO"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 533.897650000000000000
          Top = 321.102350000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 561.559370000000000000
          Top = 321.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EST_SACADO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 526.338590000000000000
          Top = 302.362400000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 561.559370000000000000
          Top = 302.362400000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEP_SACADO"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 340.102350000000000000
          Width = 105.826771650000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TEL_SACADO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 561.559370000000000000
          Top = 339.834880000000000000
          Width = 144.448670000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_VENDEDOR"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 19.000000000000000000
          Top = 170.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'CNPJ: [frxDBDatasetPromissorias."PRO_EMPRESA_CNPJ"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 186.346630000000000000
          Top = 339.834880000000000000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cel:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 232.346630000000000000
          Top = 339.834880000000000000
          Width = 98.267711650000000000
          Height = 18.897650000000000000
          DataField = 'PRO_CEL_SACADO'
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEL_SACADO"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          AllowVectorExport = True
          Left = 0.559060000000000000
          Top = 302.362400000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'Compl:')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          AllowVectorExport = True
          Left = 69.000000000000000000
          Top = 302.362400000000000000
          Width = 438.425480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_COM_SACADO"]')
          ParentFont = False
        end
      end
    end
  end
  object fdmPromissorias: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'PRO_EMPRESA'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_EMPRESA_DADOS'
        DataType = ftMemo
      end
      item
        Name = 'PRO_EMPRESA_CNPJ'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_EMPRESA_RAZAO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_ORDEM'
        DataType = ftInteger
      end
      item
        Name = 'PRO_DOCUMENTO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_NUMERO_VENDA'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_DT_EMISSAO'
        DataType = ftDate
      end
      item
        Name = 'PRO_DT_VENCIMENTO'
        DataType = ftDate
      end
      item
        Name = 'PRO_VALOR'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'PRO_EXTENSO'
        DataType = ftMemo
      end
      item
        Name = 'PRO_SACADO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_CNPJ_CPF_SACADO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_END_SACADO'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'PRO_BAI_SACADO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_COM_SACADO'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PRO_CID_SACADO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_EST_SACADO'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'PRO_CEP_SACADO'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'PRO_TEL_SACADO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_VENDEDOR'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_CEL_SACADO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_TRAB_RAZAO'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PRO_TRAB_COMPLEMENTO'
        DataType = ftString
        Size = 80
      end
      item
        Name = 'PRO_TRAB_ENDERECO'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'PRO_TRAB_NUMERO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_TRAB_BAIRRO'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_TRAB_CIDADE'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'PRO_TRAB_UF'
        DataType = ftString
        Size = 2
      end
      item
        Name = 'PRO_TRAB_CEP'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'PRO_TRAB_TELEFONE'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'PRO_FAX_SACADO'
        DataType = ftString
        Size = 20
      end>
    IndexDefs = <
      item
        Name = 'fdmPromissoriasIndex1'
        Fields = 'PRO_ORDEM'
      end>
    Indexes = <
      item
        Active = True
        Name = 'fdmPromissoriasIndex1'
        Fields = 'PRO_ORDEM'
      end>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 379
    Top = 553
    object fdqryPromissoriasPRO_EMPRESA: TStringField
      FieldName = 'PRO_EMPRESA'
      Size = 255
    end
    object fdqryPromissoriasPRO_EMPRESA_DADOS: TMemoField
      FieldName = 'PRO_EMPRESA_DADOS'
      BlobType = ftMemo
    end
    object fdqryPromissoriasPRO_EMPRESA_CNPJ: TStringField
      FieldName = 'PRO_EMPRESA_CNPJ'
    end
    object fdqryPromissoriasPRO_EMPRESA_RAZAO: TStringField
      FieldName = 'PRO_EMPRESA_RAZAO'
      Size = 255
    end
    object fdqryPromissoriasPRO_ORDEM: TIntegerField
      FieldName = 'PRO_ORDEM'
    end
    object fdqryPromissoriasPRO_DOCUMENTO: TStringField
      FieldName = 'PRO_DOCUMENTO'
    end
    object fdqryPromissoriasPRO_NUMERO_VENDA: TStringField
      FieldName = 'PRO_NUMERO_VENDA'
    end
    object fdqryPromissoriasPRO_DT_EMISSAO: TDateField
      FieldName = 'PRO_DT_EMISSAO'
    end
    object fdqryPromissoriasPRO_DT_VENCIMENTO: TDateField
      FieldName = 'PRO_DT_VENCIMENTO'
    end
    object fdqryPromissoriasPRO_VALOR: TCurrencyField
      FieldName = 'PRO_VALOR'
    end
    object fdqryPromissoriasPRO_EXTENSO: TMemoField
      FieldName = 'PRO_EXTENSO'
      BlobType = ftMemo
    end
    object fdqryPromissoriasPRO_SACADO: TStringField
      FieldName = 'PRO_SACADO'
      Size = 255
    end
    object fdqryPromissoriasPRO_CNPJ_CPF_SACADO: TStringField
      FieldName = 'PRO_CNPJ_CPF_SACADO'
    end
    object fdqryPromissoriasPRO_END_SACADO: TStringField
      FieldName = 'PRO_END_SACADO'
      Size = 255
    end
    object fdqryPromissoriasPRO_BAI_SACADO: TStringField
      FieldName = 'PRO_BAI_SACADO'
      Size = 50
    end
    object fdqryPromissoriasPRO_COM_SACADO: TStringField
      FieldName = 'PRO_COM_SACADO'
      Size = 100
    end
    object fdqryPromissoriasPRO_CID_SACADO: TStringField
      FieldName = 'PRO_CID_SACADO'
      Size = 50
    end
    object fdqryPromissoriasPRO_EST_SACADO: TStringField
      FieldName = 'PRO_EST_SACADO'
      Size = 2
    end
    object fdqryPromissoriasPRO_CEP_SACADO: TStringField
      DisplayWidth = 10
      FieldName = 'PRO_CEP_SACADO'
      Size = 10
    end
    object fdqryPromissoriasPRO_TEL_SACADO: TStringField
      FieldName = 'PRO_TEL_SACADO'
    end
    object fdqryPromissoriasPRO_VENDEDOR: TStringField
      FieldName = 'PRO_VENDEDOR'
      Size = 50
    end
    object fdqryPromissoriasPRO_CEL_SACADO: TStringField
      FieldName = 'PRO_CEL_SACADO'
    end
    object fdqryPromissoriasPRO_TRAB_RAZAO: TStringField
      FieldName = 'PRO_TRAB_RAZAO'
      Size = 100
    end
    object fdqryPromissoriasPRO_TRAB_COMPLEMENTO: TStringField
      DisplayWidth = 80
      FieldName = 'PRO_TRAB_COMPLEMENTO'
      Size = 80
    end
    object fdqryPromissoriasPRO_TRAB_ENDERECO: TStringField
      FieldName = 'PRO_TRAB_ENDERECO'
      Size = 100
    end
    object fdqryPromissoriasPRO_TRAB_NUMERO: TStringField
      FieldName = 'PRO_TRAB_NUMERO'
    end
    object fdqryPromissoriasPRO_TRAB_BAIRRO: TStringField
      FieldName = 'PRO_TRAB_BAIRRO'
      Size = 50
    end
    object fdqryPromissoriasPRO_TRAB_CIDADE: TStringField
      FieldName = 'PRO_TRAB_CIDADE'
      Size = 50
    end
    object fdqryPromissoriasPRO_TRAB_UF: TStringField
      DisplayWidth = 2
      FieldName = 'PRO_TRAB_UF'
      Size = 2
    end
    object fdqryPromissoriasPRO_TRAB_CEP: TStringField
      DisplayWidth = 10
      FieldName = 'PRO_TRAB_CEP'
      Size = 10
    end
    object fdqryPromissoriasPRO_TRAB_TELEFONE: TStringField
      FieldName = 'PRO_TRAB_TELEFONE'
    end
    object fdqryPromissoriasPRO_FAX_SACADO: TStringField
      FieldName = 'PRO_FAX_SACADO'
    end
  end
  object fdqryPESQUISA_CONV_UNIDADE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_produto_unidade.prdu_unidade,'
      '    tb_produto_unidade.prdu_preco_venda,'
      '    tb_produto_unidade.prdu_produto,'
      '    tb_produto_unidade.prdu_sequencia,'
      '    tb_produto_unidade.prdu_fator_conversao,'
      '    tb_produto_unidade.prdu_quantidade,'
      '    tb_produto_unidade.prdu_cod_barras,'
      '    tb_produto.prd_descricao'
      'from tb_produto_unidade'
      
        '   left outer join tb_produto on (tb_produto_unidade.prdu_empres' +
        'a = tb_produto.prd_empresa) and (tb_produto_unidade.prdu_produto' +
        ' = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_produto_unidade.prdu_empresa = :prdu_empresa)'
      '   and '
      '      (tb_produto_unidade.prdu_produto = :prdu_produto)'
      '   )')
    Left = 379
    Top = 358
    ParamData = <
      item
        Name = 'PRDU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRDU_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_CONV_UNIDADEPRDU_SEQUENCIA: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRDU_SEQUENCIA'
      Origin = 'PRDU_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONV_UNIDADEPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_UNIDADE: TStringField
      DisplayLabel = 'UN'
      DisplayWidth = 4
      FieldName = 'PRDU_UNIDADE'
      Origin = 'PRDU_UNIDADE'
      Size = 4
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRDU_PRECO_VENDA'
      Origin = 'PRDU_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_PRODUTO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRDU_PRODUTO'
      Origin = 'PRDU_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_FATOR_CONVERSAO: TStringField
      DisplayLabel = 'Fator Convers'#227'o'
      FieldName = 'PRDU_FATOR_CONVERSAO'
      Origin = 'PRDU_FATOR_CONVERSAO'
      Size = 1
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_QUANTIDADE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'PRDU_QUANTIDADE'
      Origin = 'PRDU_QUANTIDADE'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryPESQUISA_CONV_UNIDADEPRDU_COD_BARRAS: TStringField
      DisplayLabel = 'C'#243'd. Barras'
      FieldName = 'PRDU_COD_BARRAS'
      Origin = 'PRDU_COD_BARRAS'
    end
  end
  object dsPESQUISA_CONV_UNIDADE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_CONV_UNIDADE
    Left = 379
    Top = 406
  end
  object frxCupomOrcamento: TfrxReport
    Tag = 1
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 44566.686183969910000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure ReportTitle1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  //Se tiver vendedor imprime'
      '  if <vMostraDados> = '#39'N'#39' then'
      '  begin'
      '    mmDadosEmpresa.Visible := False;'
      '    ReportTitle1.Height := 30;'
      '  end;'
      ''
      '  //Se for consumidor final n'#227'o imprime a parte de clientes'
      '  if <frxDBDtsCupom."ORC_CLIENTE_AVULSO"> = '#39'S'#39' then'
      '  begin'
      
        '    mmCliente.Text := '#39'NOME: '#39' + <frxDBDtsCupom."ORC_CLIENTE_NOM' +
        'E">;'
      
        '    mmDocumentacao.Text := '#39'CNPJ/CPF: '#39' + <frxDBDtsCupom."ORC_CL' +
        'IENTE_CNPJ_CPF"> + '#39'   '#39' + '#39'I.E/C.I: '#39' + <frxDBDtsCupom."ORC_CLI' +
        'ENTE_IE_CI">;'
      '    mmEndereco.Text := <frxDBDtsCupom."ORC_CLIENTE_ENDERECO">;'
      
        '    mmEndBaiCid.Text := <frxDBDtsCupom."ORC_CLIENTE_BAIRRO"> + '#39 +
        ' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_CIDADE">;'
      
        '    mmEstCepTel.Text := <frxDBDtsCupom."ORC_CLIENTE_ESTADO"> + '#39 +
        ' - '#39' + <frxDBDtsCupom."ORC_CLIENTE_CEP"> + '#39' - '#39' +  <frxDBDtsCup' +
        'om."ORC_CLIENTE_TEL">;'
      '  end'
      '  else //Se for consumidor final n'#227'o imprime a parte de clientes'
      '  begin'
      '    if <frxDBDtsCupom."CLI_TIPO_PESSOA"> = '#39'C'#39' then'
      '      ColumnHeader1.Visible := False'
      '    else'
      '    begin'
      
        '      mmCliente.Text := '#39'CLIENTE: '#39' + IntToStr(<frxDBDtsCupom."O' +
        'RC_CLIENTE">) + '#39' - '#39' + <frxDBDtsCupom."CLI_RSOCIAL_NOME">;'
      
        '      mmDocumentacao.Text := '#39'CNPJ/CPF: '#39' + <frxDBDtsCupom."CLI_' +
        'CNPJ_CPF"> + '#39'   '#39' + '#39'I.E/C.I: '#39' + <frxDBDtsCupom."CLI_IE_RG">;'
      
        '      mmEndereco.Text := <frxDBDtsCupom."CLI_ENDERECO"> + '#39' '#39' + ' +
        '<frxDBDtsCupom."CLI_NUMERO">;'
      
        '      mmEndBaiCid.Text := <frxDBDtsCupom."CLI_BAIRRO"> + '#39' - '#39' +' +
        ' <frxDBDtsCupom."CID_NOME">;'
      
        '      mmEstCepTel.Text := <frxDBDtsCupom."EST_SIGLA"> + '#39' - '#39' + ' +
        '<frxDBDtsCupom."CLI_CEP"> + '#39' - '#39' + <frxDBDtsCupom."CLI_TELEFONE' +
        '">;'
      '    end;'
      '  end;'
      ''
      '  //Se tiver vendedor imprime'
      '  if <vMostraVendedor> = '#39'N'#39' then'
      '  begin'
      '    mmVendedor.Visible := False;'
      '    PageHeader1.Height := 60;'
      '  end;'
      ''
      '  //Restante na conta for maior que zero aparece'
      '  if <vMostraRestante> = '#39'N'#39' then'
      '  begin'
      '    mmTituloRestante.Visible := False;'
      '    mmValorRestante.Visible := False;'
      '    Footer2.Height := 14;'
      '  end'
      ''
      'end;'
      ''
      ''
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 64
    Top = 358
    Datasets = <
      item
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
      end
      item
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
      end
      item
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vMostraRestante'
        Value = Null
      end
      item
        Name = 'vValorRestante'
        Value = Null
      end
      item
        Name = 'vMostraVendedor'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketOrcamento: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -8
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 72.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 31.529228940000000000
        Top = 351.496290000000000000
        Width = 260.787570000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 31.529228940000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.000699470000000000
          Width = 26.738551050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'SEQ.')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 17.737541580000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Left = 29.364705900000000000
          Top = 2.000699469999970000
          Width = 227.527590790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 73.921259840000000000
          Top = 17.737541579999900000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 114.631578950000000000
          Top = 17.737541579999900000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'UN.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 139.526315790000000000
          Top = 17.737541579999900000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 17.737541579999900000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 108.442486190000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object mmDadosEmpresa: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 25.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object BarCode1: TfrxBarCodeView
          Align = baWidth
          AllowVectorExport = True
          Left = 1.393785000000000000
          Top = 76.867656190000000000
          Width = 258.000000000000000000
          Height = 26.456710000000000000
          BarType = bcCode39
          Expression = '<frxDBDtsItens."ORCI_ORCAMENTO">'
          Frame.Typ = []
          HAlign = haCenter
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345678'
          WideBarRatio = 2.000000000000000000
          Zoom = 2.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ColorBar = clBlack
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 31.370078740000000000
        Top = 404.409710000000000000
        Width = 260.787570000000000000
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
        RowCount = 0
        object Memo15: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.934006839999995000
          Width = 26.738551050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_SEQUENCIAL"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 17.763779530000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 29.364705900000000000
          Top = 0.934006839999995000
          Width = 227.527590790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 73.921259840000000000
          Top = 17.763779530000000000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 114.631578950000000000
          Top = 17.763779530000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_UNIDADE"] X')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 139.526315790000000000
          Top = 17.763779530000000000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 17.763779530000000000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 37.795268270000000000
        Top = 151.181200000000000000
        Width = 260.787570000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 37.795268270000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 16.564978700000000000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDtsCupom."ORC_NUMERO"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 1.517359650000000000
          Width = 126.614080470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA: [frxDBDtsCupom."ORC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          AllowVectorExport = True
          Left = 135.425279840000000000
          Top = 1.517359650000000000
          Width = 122.834550470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            
              'VEND: [frxDBDtsCupom."ORC_VENDEDOR"] - [frxDBDtsCupom."VDR_FANTA' +
              'SIA_APELIDO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 35.905494720000000000
        Top = 457.323130000000000000
        Width = 260.787570000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 35.905494720000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 30.270156690000000000
          Top = 2.161002629999980000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_SUB_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.161002630000000000
          Width = 26.456710000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'SUB:')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 131.270156690000000000
          Top = 2.161002630000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_DESCONTO_VALOR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          AllowVectorExport = True
          Left = 91.984339840000000000
          Top = 2.161002629999980000
          Width = 34.015770000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DESC:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          AllowVectorExport = True
          Left = 228.270156690000000000
          Top = 2.161002630000000000
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_ACRESCIMO_VALOR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          AllowVectorExport = True
          Left = 183.456819840000000000
          Top = 2.161002629999980000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            'ACRES:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          AllowVectorExport = True
          Left = 145.120496690000000000
          Top = 16.237833680000000000
          Width = 113.385900000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo33: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 16.237833680000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 15.874015750000000000
        Top = 517.795610000000000000
        Width = 260.787570000000000000
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
        RowCount = 0
        object Memo37: TfrxMemoView
          AllowVectorExport = True
          Left = 182.915796690000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_FORMA_PAGTO"]:')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 31.748031496063000000
        Top = 555.590910000000000000
        Width = 260.787570000000000000
        object Memo51: TfrxMemoView
          AllowVectorExport = True
          Left = 182.915796690000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TROCO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTituloRestante: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 15.094928100000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'D'#201'BITO DO CLIENTE:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmValorRestante: TfrxMemoView
          AllowVectorExport = True
          Left = 182.915796690000000000
          Top = 15.094928100000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vValorRestante]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 35.111469720000000000
        Top = 646.299630000000000000
        Width = 260.787570000000000000
        object Memo53: TfrxMemoView
          AllowVectorExport = True
          Left = 0.755905510000000000
          Top = 0.755905510000000000
          Width = 258.897637800000000000
          Height = 30.576034210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'OBRIGADO PELA PREFERENCIA. VOLTE SEMPRE!'
            ' *** SEM VALOR FISCAL ***'
            ''
            '.')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 77.781777270000000000
        Top = 211.653680000000000000
        Width = 260.787570000000000000
        object mmCliente: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.619665709999992100
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDtsCupom."ORC_CLIENTE"] - [frxDBDtsCupom."CLI_RSO' +
              'CIAL_NOME"]')
          ParentFont = False
        end
        object mmEndereco: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 30.823666230000000000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_ENDERECO"] [frxDBDtsCupom."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmEndBaiCid: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 45.613139920000000000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_BAIRRO"] - [frxDBDtsCupom."CID_NOME"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object mmEstCepTel: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 60.455245180000000000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              '[frxDBDtsCupom."EST_SIGLA"] - [frxDBDtsCupom."CLI_CEP"] - TEL: [' +
              'frxDBDtsCupom."CLI_TELEFONE"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object mmDocumentacao: TfrxMemoView
          AllowVectorExport = True
          Left = 0.952380950000000000
          Top = 15.737785710000000000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'CNPJ/CPF: [frxDBDtsCupom."CLI_CNPJ_CPF"]   I.E/C.I: [frxDBDtsCup' +
              'om."CLI_IE_RG"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
    end
  end
  object ACBrPrinter: TACBrPosPrinter
    Modelo = ppEscPosEpson
    ConfigBarras.MostrarCodigo = False
    ConfigBarras.LarguraLinha = 0
    ConfigBarras.Altura = 0
    ConfigBarras.Margem = 0
    ConfigQRCode.Tipo = 2
    ConfigQRCode.LarguraModulo = 4
    ConfigQRCode.ErrorLevel = 0
    LinhasEntreCupons = 0
    CortaPapel = False
    Left = 704
    Top = 17
  end
  object fdqryLISTA_GRUPO_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select'
      '    tb_prod_grupo.pgru_empresa,'
      '    tb_prod_grupo.pgru_id,'
      '    tb_prod_grupo.pgru_descricao,'
      '    tb_prod_grupo.pgru_foto,'
      '    tb_prod_grupo.pgru_mostrar,'
      '    tb_prod_grupo.pgru_ordem    '
      'from tb_prod_grupo'
      'where '
      '   ('
      '      (tb_prod_grupo.pgru_empresa = :pgru_empresa)'
      '    and'
      '      (tb_prod_grupo.pgru_mostrar = '#39'S'#39')'
      '   )'
      'order by tb_prod_grupo.pgru_ordem')
    Left = 1058
    Top = 167
    ParamData = <
      item
        Name = 'PGRU_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_GRUPO_TOUCHPGRU_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PGRU_ID'
      Origin = 'PGRU_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRUPO_TOUCHPGRU_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_GRUPO_TOUCHPGRU_FOTO: TStringField
      FieldName = 'PGRU_FOTO'
      Origin = 'PGRU_FOTO'
      Size = 255
    end
    object fdqryLISTA_GRUPO_TOUCHPGRU_MOSTRAR: TStringField
      FieldName = 'PGRU_MOSTRAR'
      Origin = 'PGRU_MOSTRAR'
      Size = 1
    end
    object fdqryLISTA_GRUPO_TOUCHPGRU_ORDEM: TIntegerField
      FieldName = 'PGRU_ORDEM'
      Origin = 'PGRU_ORDEM'
    end
  end
  object dsLISTA_GRUPO_TOUCH: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_GRUPO_TOUCH
    Left = 1058
    Top = 217
  end
  object fdqryLISTA_PRODUTO_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda,'
      
        '    case when not(tb_produto.prd_foto = '#39#39') then tb_produto.prd_' +
        'foto'
      
        '                                            else tb_emp_conf_cad' +
        'astros.empc_caminho_fotos_prod || '#39'\SemFoto.Jpg'#39
      '    end  prd_foto,'
      '    tb_produto.prd_utilizar_grade'
      'from tb_produto'
      
        '   left outer join tb_emp_conf_cadastros on (tb_produto.prd_empr' +
        'esa = tb_emp_conf_cadastros.empc_empresa)'
      'where'
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '    and'
      '      (tb_produto.prd_status <> '#39'I'#39')'
      '    and '
      '      (tb_produto.prd_grupo = :prd_grupo)'
      '   )'
      'order by tb_produto.prd_descricao '
      '')
    Left = 1058
    Top = 264
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRD_GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_TOUCHPRD_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_TOUCHPRD_DESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_PRODUTO_TOUCHPRD_UN_VENDA: TStringField
      DisplayLabel = 'Unid.'
      DisplayWidth = 4
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 4
    end
    object fdqryLISTA_PRODUTO_TOUCHPRD_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_TOUCHPRD_FOTO: TStringField
      DisplayLabel = 'Foto'
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      Size = 500
    end
    object fdqryLISTA_PRODUTO_TOUCHPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
  end
  object dslLISTA_PRODUTO_TOUCH: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_TOUCH
    Left = 1058
    Top = 312
  end
  object fdqryLISTA_PROD_COMPL_TOUCH_SEM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_prod_complemento.pco_empresa,'
      '    tb_complemento.com_id,'
      '    tb_complemento.com_descricao,'
      '    tb_complemento.com_status,'
      '    tb_complemento.com_valor,'
      '    tb_complemento.com_foto'
      'from tb_prod_complemento'
      
        '   left outer join tb_complemento on (tb_prod_complemento.pco_em' +
        'presa = tb_complemento.com_empresa) and (tb_prod_complemento.pco' +
        '_complemento = tb_complemento.com_id)'
      'where'
      '   ('
      '      (tb_prod_complemento.pco_empresa = :pco_empresa)'
      '    and'
      '      (tb_prod_complemento.pco_produto = :pco_produto)'
      '    and'
      '      (tb_complemento.com_status <> '#39'I'#39')'
      '    and'
      '      ((tb_complemento.com_status = '#39'R'#39') '
      '    or'
      '      (tb_complemento.com_status = '#39'T'#39')) '
      '   )'
      'order by tb_complemento.com_descricao'
      '')
    Left = 1058
    Top = 358
    ParamData = <
      item
        Name = 'PCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PCO_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PROD_COMPL_TOUCH_SEMPCO_EMPRESA: TIntegerField
      FieldName = 'PCO_EMPRESA'
      Origin = 'PCO_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_SEMCOM_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_SEMCOM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_DESCRICAO'
      Origin = 'COM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_SEMCOM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_STATUS'
      Origin = 'COM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_SEMCOM_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'COM_VALOR'
      Origin = 'COM_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_SEMCOM_FOTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_FOTO'
      Origin = 'COM_FOTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 500
    end
  end
  object dsLISTA_PROD_COMPL_TOUCH_SEM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROD_COMPL_TOUCH_SEM
    Left = 1058
    Top = 406
  end
  object fdqryLISTA_ORCAMENTO_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_ecf,'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_mesa,'
      '    tb_orcamento.orc_tipo_venda,'
      '    tb_orcamento.orc_pgto_delivery'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      
        '      ((tb_orcamento.orc_status = '#39'D'#39') or (tb_orcamento.orc_stat' +
        'us = '#39'S'#39'))'
      '   and '
      '      (tb_orcamento.orc_valor_total > 0)'
      '   and '
      '      (coalesce(tb_orcamento.orc_tipo_venda, '#39'N'#39') = '#39'N'#39')'
      '   )'
      'order by tb_orcamento.orc_id desc')
    Left = 1058
    Top = 73
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_ORCAMENTO_TOUCHORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_ECF: TIntegerField
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_MESA: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_TIPO_VENDA: TStringField
      FieldName = 'ORC_TIPO_VENDA'
      Origin = 'ORC_TIPO_VENDA'
      Size = 1
    end
    object fdqryLISTA_ORCAMENTO_TOUCHORC_PGTO_DELIVERY: TStringField
      FieldName = 'ORC_PGTO_DELIVERY'
      Origin = 'ORC_PGTO_DELIVERY'
      Size = 30
    end
  end
  object dsLISTA_ORCAMENTO_TOUCH: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_TOUCH
    Left = 1058
    Top = 120
  end
  object fdqryLISTA_ORCAMENTO_ITEM_COMPL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_complemento.ocom_empresa,'
      '    tb_orcamento_complemento.ocom_orcamento,'
      '    tb_orcamento_complemento.ocom_produto,'
      '    tb_orcamento_complemento.ocom_complemento,'
      '    tb_orcamento_complemento.ocom_id,'
      '    tb_orcamento_complemento.ocom_valor,'
      '    tb_orcamento_complemento.ocom_sequencial,'
      '    tb_complemento.com_descricao,'
      '    tb_complemento.com_foto,'
      
        '    case tb_orcamento_complemento.ocom_status when '#39'A'#39' then '#39'ADI' +
        'CIONAR'#39
      
        '                                              when '#39'R'#39' then '#39'RET' +
        'IRAR'#39
      '    end as ocom_Status'
      'from tb_orcamento_complemento'
      
        '   left outer join tb_complemento on (tb_orcamento_complemento.o' +
        'com_empresa = tb_complemento.com_empresa) and'
      
        '                                     (tb_orcamento_complemento.o' +
        'com_complemento = tb_complemento.com_id)'
      'where'
      '   ('
      '      (tb_orcamento_complemento.ocom_empresa = :ocom_empresa)'
      '    and'
      
        '      (tb_orcamento_complemento.ocom_orcamento = :ocom_orcamento' +
        ')'
      '    and'
      '      (tb_orcamento_complemento.ocom_produto = :ocom_produto)'
      '    and'
      
        '      (tb_orcamento_complemento.ocom_sequencial = :ocom_sequenci' +
        'al)'
      '   )'
      'order by tb_complemento.com_descricao')
    Left = 860
    Top = 406
    ParamData = <
      item
        Name = 'OCOM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'OCOM_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OCOM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OCOM_SEQUENCIAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_EMPRESA: TIntegerField
      FieldName = 'OCOM_EMPRESA'
      Origin = 'OCOM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_ORCAMENTO: TIntegerField
      FieldName = 'OCOM_ORCAMENTO'
      Origin = 'OCOM_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_PRODUTO: TIntegerField
      FieldName = 'OCOM_PRODUTO'
      Origin = 'OCOM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_COMPLEMENTO: TIntegerField
      FieldName = 'OCOM_COMPLEMENTO'
      Origin = 'OCOM_COMPLEMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLCOM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_DESCRICAO'
      Origin = 'COM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLCOM_FOTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_FOTO'
      Origin = 'COM_FOTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 500
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OCOM_STATUS'
      Origin = 'OCOM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 9
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_VALOR: TBCDField
      FieldName = 'OCOM_VALOR'
      Origin = 'OCOM_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_ID: TIntegerField
      FieldName = 'OCOM_ID'
      Origin = 'OCOM_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ORCAMENTO_ITEM_COMPLOCOM_SEQUENCIAL: TIntegerField
      FieldName = 'OCOM_SEQUENCIAL'
      Origin = 'OCOM_SEQUENCIAL'
    end
  end
  object dsLISTA_ORCAMENTO_ITEM_COMPL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_ITEM_COMPL
    Left = 860
    Top = 455
  end
  object fdqryIMP_ORC_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_mesa,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_vendedor.vdr_fantasia_apelido,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_quantidade,'
      '    tb_orcamento_item.orci_valor_unitario,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_orcamento_item.orci_local_preparo,'
      '    tb_orcamento_item.orci_obs_item,'
      
        '    CASE tb_orcamento_item.orci_local_venda WHEN '#39'B'#39' THEN '#39'BALCA' +
        'O'#39
      
        '                                            WHEN '#39'V'#39' THEN '#39'VIAGE' +
        'M'#39
      '    END AS orci_local_venda,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_local_preparo.loc_descricao,'
      '    tb_local_preparo.loc_modelo,'
      '    tb_local_preparo.loc_impressora,'
      '    tb_produto.prd_utilizar_grade,'
      '    tb_grade.gra_descricao,'
      '    tb_produto_grade_identificacao.prdgi_descricao,'
      '    tb_modo_preparado.mdp_descricao,'
      '    tb_orcamento.orc_pedido_dia'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_local_preparo on (tb_produto.prd_empresa =' +
        ' tb_local_preparo.loc_empresa) and (tb_produto.prd_local_preparo' +
        ' = tb_local_preparo.loc_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_vendedor = t' +
        'b_vendedor.vdr_id) and (tb_orcamento.orc_empresa = tb_vendedor.v' +
        'dr_empresa)'
      
        '   left outer join tb_grade on (tb_orcamento_item.orci_empresa =' +
        ' tb_grade.gra_empresa) and (tb_orcamento_item.orci_grade = tb_gr' +
        'ade.gra_id)'
      
        '   left outer join tb_produto_grade_identificacao on (tb_orcamen' +
        'to_item.orci_empresa = tb_produto_grade_identificacao.prdgi_empr' +
        'esa) and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_produto = tb_produto_grade_identificacao.prdgi_prod' +
        'uto) and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_grade = tb_produto_grade_identificacao.prdgi_grade)' +
        ' and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_grade_ident = tb_produto_grade_identificacao.prdgi_' +
        'sequencia)'
      
        '   left outer join tb_produto_modo_preparo on (tb_orcamento_item' +
        '.orci_empresa = tb_produto_modo_preparo.prmp_empresa) and'
      
        '                                              (tb_orcamento_item' +
        '.orci_produto = tb_produto_modo_preparo.prmp_produto) and'
      
        '                                              (tb_orcamento_item' +
        '.orci_modo_preparo = tb_produto_modo_preparo.prmp_modo_preparo)'
      
        '   left outer join tb_modo_preparado on (tb_orcamento_item.orci_' +
        'empresa = tb_modo_preparado.mdp_empresa) and'
      
        '                                              (tb_produto_modo_p' +
        'reparo.prmp_modo_preparo = tb_modo_preparado.mdp_id)'
      'where'
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_id)'
      '   and'
      '      (tb_orcamento_item.orci_local_preparo = :orci_local)'
      '   and'
      '      ((tb_orcamento_item.orci_impresso = '#39'N'#39')'
      '    or'
      '      (tb_orcamento_item.orci_impresso is null))'
      '   )'
      'order by tb_local_preparo.loc_descricao')
    Left = 860
    Top = 553
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCI_LOCAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_ORC_TOUCHORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryIMP_ORC_TOUCHORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
    end
    object fdqryIMP_ORC_TOUCHORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryIMP_ORC_TOUCHVDR_FANTASIA_APELIDO: TStringField
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      Size = 100
    end
    object fdqryIMP_ORC_TOUCHORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryIMP_ORC_TOUCHORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryIMP_ORC_TOUCHORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryIMP_ORC_TOUCHORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      Precision = 18
      Size = 6
    end
    object fdqryIMP_ORC_TOUCHORCI_PRODUTO: TIntegerField
      FieldName = 'ORCI_PRODUTO'
      Origin = 'ORCI_PRODUTO'
    end
    object fdqryIMP_ORC_TOUCHORCI_LOCAL_PREPARO: TIntegerField
      FieldName = 'ORCI_LOCAL_PREPARO'
      Origin = 'ORCI_LOCAL_PREPARO'
    end
    object fdqryIMP_ORC_TOUCHORCI_LOCAL_VENDA: TStringField
      FieldName = 'ORCI_LOCAL_VENDA'
      Origin = 'ORCI_LOCAL_VENDA'
      FixedChar = True
      Size = 6
    end
    object fdqryIMP_ORC_TOUCHPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryIMP_ORC_TOUCHLOC_DESCRICAO: TStringField
      FieldName = 'LOC_DESCRICAO'
      Origin = 'LOC_DESCRICAO'
      Size = 100
    end
    object fdqryIMP_ORC_TOUCHLOC_MODELO: TStringField
      FieldName = 'LOC_MODELO'
      Origin = 'LOC_MODELO'
    end
    object fdqryIMP_ORC_TOUCHLOC_IMPRESSORA: TStringField
      FieldName = 'LOC_IMPRESSORA'
      Origin = 'LOC_IMPRESSORA'
      Size = 200
    end
    object fdqryIMP_ORC_TOUCHPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
    object fdqryIMP_ORC_TOUCHGRA_DESCRICAO: TStringField
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      Size = 80
    end
    object fdqryIMP_ORC_TOUCHPRDGI_DESCRICAO: TStringField
      FieldName = 'PRDGI_DESCRICAO'
      Origin = 'PRDGI_DESCRICAO'
      Size = 10
    end
    object fdqryIMP_ORC_TOUCHMDP_DESCRICAO: TStringField
      FieldName = 'MDP_DESCRICAO'
      Origin = 'MDP_DESCRICAO'
      Size = 100
    end
    object fdqryIMP_ORC_TOUCHPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryIMP_ORC_TOUCHORCI_VALOR_UNITARIO: TBCDField
      FieldName = 'ORCI_VALOR_UNITARIO'
      Origin = 'ORCI_VALOR_UNITARIO'
      Precision = 18
    end
    object fdqryIMP_ORC_TOUCHORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryIMP_ORC_TOUCHORC_MESA: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryIMP_ORC_TOUCHORCI_OBS_ITEM: TStringField
      FieldName = 'ORCI_OBS_ITEM'
      Origin = 'ORCI_OBS_ITEM'
      Size = 500
    end
    object fdqryIMP_ORC_TOUCHORC_PEDIDO_DIA: TIntegerField
      FieldName = 'ORC_PEDIDO_DIA'
      Origin = 'ORC_PEDIDO_DIA'
    end
  end
  object fdqryIMP_COMPL_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      ''
      
        '    case tb_orcamento_complemento.ocom_status when '#39'A'#39' then '#39'ADI' +
        'CIONAR -> '#39' || tb_complemento.com_descricao'
      
        '                                              when '#39'R'#39' then '#39'RET' +
        'IRAR   -> '#39' || tb_complemento.com_descricao'
      '    end as ocom_descricao'
      'from tb_orcamento_complemento'
      
        '   left outer join tb_complemento on (tb_orcamento_complemento.o' +
        'com_empresa = tb_complemento.com_empresa) and'
      
        '                                     (tb_orcamento_complemento.o' +
        'com_complemento = tb_complemento.com_id)'
      
        '   left outer join tb_produto on (tb_orcamento_complemento.ocom_' +
        'empresa = tb_produto.prd_empresa) and'
      
        '                                 (tb_orcamento_complemento.ocom_' +
        'produto = tb_produto.prd_id)'
      ''
      'where'
      '   ('
      '      (tb_orcamento_complemento.ocom_empresa = :ocom_empresa)'
      '    and'
      
        '      (tb_orcamento_complemento.ocom_orcamento = :ocom_orcamento' +
        ')'
      '    and'
      '      (tb_orcamento_complemento.ocom_sequencial = :ocom_produto)'
      '   )'
      '')
    Left = 1058
    Top = 553
    ParamData = <
      item
        Name = 'OCOM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OCOM_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OCOM_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_COMPL_TOUCHOCOM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OCOM_DESCRICAO'
      Origin = 'OCOM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 102
    end
  end
  object fdqryLOCAL_PREPARO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select tb_local_preparo.loc_id,'
      '         tb_local_preparo.loc_descricao,'
      '         tb_local_preparo.loc_modelo,'
      '         tb_local_preparo.loc_impressora,'
      '         tb_local_preparo.loc_mostrar_impressora'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_local_preparo on (tb_produto.prd_empresa =' +
        ' tb_local_preparo.loc_empresa) and (tb_produto.prd_local_preparo' +
        ' = tb_local_preparo.loc_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_id)'
      '   )'
      'group by tb_local_preparo.loc_id,'
      '         tb_local_preparo.loc_descricao,'
      '         tb_local_preparo.loc_modelo,'
      '         tb_local_preparo.loc_impressora,'
      '         tb_local_preparo.loc_mostrar_impressora'
      '')
    Left = 860
    Top = 504
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLOCAL_PREPAROLOC_ID: TIntegerField
      FieldName = 'LOC_ID'
      Origin = 'LOC_ID'
    end
    object fdqryLOCAL_PREPAROLOC_DESCRICAO: TStringField
      FieldName = 'LOC_DESCRICAO'
      Origin = 'LOC_DESCRICAO'
      Size = 100
    end
    object fdqryLOCAL_PREPAROLOC_MODELO: TStringField
      FieldName = 'LOC_MODELO'
      Origin = 'LOC_MODELO'
    end
    object fdqryLOCAL_PREPAROLOC_IMPRESSORA: TStringField
      FieldName = 'LOC_IMPRESSORA'
      Origin = 'LOC_IMPRESSORA'
      Size = 200
    end
    object fdqryLOCAL_PREPAROLOC_MOSTRAR_IMPRESSORA: TStringField
      FieldName = 'LOC_MOSTRAR_IMPRESSORA'
      Origin = 'LOC_MOSTRAR_IMPRESSORA'
      Size = 1
    end
  end
  object fdqryLISTA_PROD_COMPL_TOUCH_COM: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_prod_complemento.pco_empresa,'
      '    tb_complemento.com_id,'
      '    tb_complemento.com_descricao,'
      '    tb_complemento.com_status,'
      '    tb_complemento.com_valor,'
      '    tb_complemento.com_foto'
      'from tb_prod_complemento'
      
        '   left outer join tb_complemento on (tb_prod_complemento.pco_em' +
        'presa = tb_complemento.com_empresa) and (tb_prod_complemento.pco' +
        '_complemento = tb_complemento.com_id)'
      'where'
      '   ('
      '      (tb_prod_complemento.pco_empresa = :pco_empresa)'
      '    and'
      '      (tb_prod_complemento.pco_produto = :pco_produto)'
      '    and'
      '      (tb_complemento.com_status <> '#39'I'#39')'
      '    and'
      '      ((tb_complemento.com_status = '#39'A'#39') '
      '    or'
      '      (tb_complemento.com_status = '#39'T'#39')) '
      '   )'
      'order by tb_complemento.com_descricao'
      '')
    Left = 1058
    Top = 455
    ParamData = <
      item
        Name = 'PCO_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PCO_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PROD_COMPL_TOUCH_COMPCO_EMPRESA: TIntegerField
      FieldName = 'PCO_EMPRESA'
      Origin = 'PCO_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_COMCOM_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_COMCOM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_DESCRICAO'
      Origin = 'COM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_COMCOM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_STATUS'
      Origin = 'COM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_COMCOM_VALOR: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'COM_VALOR'
      Origin = 'COM_VALOR'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PROD_COMPL_TOUCH_COMCOM_FOTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_FOTO'
      Origin = 'COM_FOTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 500
    end
  end
  object dsLISTA_PROD_COMPL_TOUCH_COM: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROD_COMPL_TOUCH_COM
    Left = 1058
    Top = 504
  end
  object fdqryLISTA_PROD_GRADE_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_produto_grade.prdg_empresa,'
      '    tb_produto_grade.prdg_produto,'
      '    tb_produto_grade.prdg_grade,'
      '    tb_produto_grade.prdg_referencia,'
      '    tb_produto_grade.prdg_preco_venda,'
      '    tb_grade.gra_descricao,'
      
        '    (select coalesce (produto_estoque, 0) from sp_produto_grade_' +
        'estoque (tb_produto_grade.prdg_empresa, tb_produto_grade.prdg_pr' +
        'oduto, tb_produto_grade.prdg_grade, current_date) ) as estoque_g' +
        'rade'
      'from tb_produto_grade'
      
        '   left outer join tb_grade on (tb_produto_grade.prdg_empresa = ' +
        'tb_grade.gra_empresa) and (tb_produto_grade.prdg_grade = tb_grad' +
        'e.gra_id)'
      'where '
      '   ('
      '      (tb_produto_grade.prdg_empresa = :prdg_empresa)'
      '   and '
      '      (tb_produto_grade.prdg_produto = :prdg_produto)'
      '   )'
      'order by tb_grade.gra_descricao')
    Left = 859
    Top = 601
    ParamData = <
      item
        Name = 'PRDG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDG_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PROD_GRADE_TOUCHPRDG_EMPRESA: TIntegerField
      FieldName = 'PRDG_EMPRESA'
      Origin = 'PRDG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_GRADE_TOUCHPRDG_PRODUTO: TIntegerField
      FieldName = 'PRDG_PRODUTO'
      Origin = 'PRDG_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_GRADE_TOUCHPRDG_GRADE: TIntegerField
      FieldName = 'PRDG_GRADE'
      Origin = 'PRDG_GRADE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_GRADE_TOUCHPRDG_REFERENCIA: TStringField
      FieldName = 'PRDG_REFERENCIA'
      Origin = 'PRDG_REFERENCIA'
    end
    object fdqryLISTA_PROD_GRADE_TOUCHPRDG_PRECO_VENDA: TBCDField
      FieldName = 'PRDG_PRECO_VENDA'
      Origin = 'PRDG_PRECO_VENDA'
      Precision = 18
    end
    object fdqryLISTA_PROD_GRADE_TOUCHGRA_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'GRA_DESCRICAO'
      Origin = 'GRA_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_PROD_GRADE_TOUCHESTOQUE_GRADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ESTOQUE_GRADE'
      Origin = 'ESTOQUE_GRADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
  end
  object dsLISTA_PROD_GRADE_TOUCH: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROD_GRADE_TOUCH
    Left = 859
    Top = 648
  end
  object fdqryLISTA_GRADE_QTDE_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_produto_grade_identificacao.prdgi_empresa,'
      '    tb_produto_grade_identificacao.prdgi_produto,'
      '    tb_produto_grade_identificacao.prdgi_grade,'
      '    tb_produto_grade_identificacao.prdgi_sequencia,'
      '    tb_produto_grade_identificacao.prdgi_descricao,'
      '    tb_produto_grade_identificacao.prdgi_quantidade,'
      '    tb_produto_grade_identificacao.prdgi_dependente,'
      '    tb_produto_grade_identificacao.prdgi_preco_venda'
      'from tb_produto_grade_identificacao'
      'where '
      '   ('
      
        '      (tb_produto_grade_identificacao.prdgi_empresa = :prdgi_emp' +
        'resa)'
      '   and '
      
        '      (tb_produto_grade_identificacao.prdgi_produto = :prdgi_pro' +
        'duto)'
      '   and '
      
        '      (tb_produto_grade_identificacao.prdgi_grade = :prdgi_grade' +
        ')'
      '   )'
      '   order by tb_produto_grade_identificacao.prdgi_sequencia')
    Left = 1058
    Top = 601
    ParamData = <
      item
        Name = 'PRDGI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDGI_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRDGI_GRADE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_EMPRESA: TIntegerField
      FieldName = 'PRDGI_EMPRESA'
      Origin = 'PRDGI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_PRODUTO: TIntegerField
      FieldName = 'PRDGI_PRODUTO'
      Origin = 'PRDGI_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_GRADE: TIntegerField
      FieldName = 'PRDGI_GRADE'
      Origin = 'PRDGI_GRADE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_SEQUENCIA: TSmallintField
      FieldName = 'PRDGI_SEQUENCIA'
      Origin = 'PRDGI_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_DESCRICAO: TStringField
      FieldName = 'PRDGI_DESCRICAO'
      Origin = 'PRDGI_DESCRICAO'
      Size = 10
    end
    object fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_QUANTIDADE: TBCDField
      FieldName = 'PRDGI_QUANTIDADE'
      Origin = 'PRDGI_QUANTIDADE'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_PRECO_VENDA: TBCDField
      FieldName = 'PRDGI_PRECO_VENDA'
      Origin = 'PRDGI_PRECO_VENDA'
      Precision = 18
    end
    object fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_DEPENDENTE: TStringField
      FieldName = 'PRDGI_DEPENDENTE'
      Origin = 'PRDGI_DEPENDENTE'
      Size = 1
    end
  end
  object dsLISTA_GRADE_QTDE_TOUCH: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_GRADE_QTDE_TOUCH
    Left = 1058
    Top = 648
  end
  object fdqryLISTA_PROD_MODO_PREP_TOUCH: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_produto_modo_preparo.prmp_empresa,'
      '    tb_produto_modo_preparo.prmp_produto,'
      '    tb_produto_modo_preparo.prmp_modo_preparo,'
      '    tb_modo_preparado.mdp_descricao'
      'from tb_produto_modo_preparo'
      
        '   left outer join tb_modo_preparado on (tb_produto_modo_preparo' +
        '.prmp_empresa = tb_modo_preparado.mdp_empresa) and (tb_produto_m' +
        'odo_preparo.prmp_modo_preparo = tb_modo_preparado.mdp_id)'
      'where'
      '   ('
      '      (tb_produto_modo_preparo.prmp_empresa = :prmp_empresa)'
      '   and '
      '      (tb_produto_modo_preparo.prmp_produto = :prmp_produto)'
      '   )'
      'order by tb_modo_preparado.mdp_descricao')
    Left = 687
    Top = 553
    ParamData = <
      item
        Name = 'PRMP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRMP_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PROD_MODO_PREP_TOUCHPRMP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRMP_PRODUTO'
      Origin = 'PRMP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_MODO_PREP_TOUCHPRMP_MODO_PREPARO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'PRMP_MODO_PREPARO'
      Origin = 'PRMP_MODO_PREPARO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_MODO_PREP_TOUCHMDP_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MDP_DESCRICAO'
      Origin = 'MDP_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_PROD_MODO_PREP_TOUCH: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROD_MODO_PREP_TOUCH
    Left = 687
    Top = 601
  end
  object fdqryLISTA_TOUCH_PRO_ESCOLHA: TFDQuery
    Connection = DMBase.fdconBase
    SQL.Strings = (
      'select '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_foto,'
      '    tb_produto.prd_utilizar_grade'
      'from tb_produto'
      'where'
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '    and'
      '      (tb_produto.prd_status <> '#39'I'#39')'
      '    and '
      '      (tb_produto.prd_grupo = :prd_grupo)'
      '   )'
      'order by tb_produto.prd_descricao,'
      '         tb_produto.prd_preco_venda '
      '')
    Left = 206
    Top = 457
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRD_GRUPO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_EMPRESA: TIntegerField
      FieldName = 'PRD_EMPRESA'
      Origin = 'PRD_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 120
    end
    object fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      DisplayFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_FOTO: TStringField
      FieldName = 'PRD_FOTO'
      Origin = 'PRD_FOTO'
      Size = 500
    end
    object fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_UTILIZAR_GRADE: TStringField
      FieldName = 'PRD_UTILIZAR_GRADE'
      Origin = 'PRD_UTILIZAR_GRADE'
      Size = 1
    end
  end
  object dsLISTA_TOUCH_PROD_ESCOLHA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_TOUCH_PRO_ESCOLHA
    Left = 206
    Top = 694
  end
  object fdqryPESQUISA_DELIVERY: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select distinct'
      '    tb_cliente.cli_empresa,'
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    tb_cliente.cli_complemento,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_cidade,'
      '    tb_cidade.cid_nome,'
      '    tb_cliente.cli_cep,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_telefone,'
      '    tb_cliente.cli_celular,'
      
        '    (coalesce(tb_cliente.cli_rsocial_nome, '#39#39') || ASCII_CHAR(13)' +
        ' || ASCII_CHAR(10) ||'
      
        '     coalesce(tb_cliente.cli_endereco, '#39#39') || '#39' '#39' || coalesce(tb' +
        '_cliente.cli_numero, '#39#39') || ASCII_CHAR(13) || ASCII_CHAR(10) ||'
      
        '     coalesce('#39'Cel: '#39' || tb_cliente.cli_celular, '#39#39')) as cli_del' +
        'ivery'
      'from tb_cliente'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_cliente.cli_empresa = :cli_empresa)  '
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 529
    Top = 457
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_DELIVERYCLI_EMPRESA: TIntegerField
      FieldName = 'CLI_EMPRESA'
      Origin = 'CLI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_DELIVERYCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_DELIVERYCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryPESQUISA_DELIVERYCLI_COMPLEMENTO: TStringField
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      Size = 80
    end
    object fdqryPESQUISA_DELIVERYCLI_NUMERO: TStringField
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_DELIVERYCLI_BAIRRO: TStringField
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_DELIVERYCLI_CIDADE: TIntegerField
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
    end
    object fdqryPESQUISA_DELIVERYCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_DELIVERYCLI_CEP: TStringField
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryPESQUISA_DELIVERYEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_DELIVERYCLI_TELEFONE: TStringField
      Alignment = taCenter
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryPESQUISA_DELIVERYCLI_CELULAR: TStringField
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryPESQUISA_DELIVERYCLI_DELIVERY: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_DELIVERY'
      Origin = 'CLI_DELIVERY'
      ProviderFlags = []
      ReadOnly = True
      Size = 235
    end
  end
  object dsPESQUISA_DELIVERY: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_DELIVERY
    Left = 529
    Top = 504
  end
  object fdqryJUNTAR_COMANDA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select     '
      '   tb_orcamento_item.orci_orcamento,       '
      '   tb_orcamento_item.orci_sequencial,      '
      '   tb_orcamento_item.orci_produto_digitado,'
      '   tb_produto.prd_descricao,               '
      '   tb_orcamento_item.orci_unidade,         '
      '   tb_orcamento_item.orci_quantidade,      '
      '   tb_orcamento_item.orci_status,          '
      '   tb_orcamento_item.orci_valor_total,     '
      '   tb_orcamento_item.orci_selecionado,     '
      '   tb_orcamento.orc_selecionado,           '
      '   tb_orcamento.orc_mesa,                  '
      '   tb_orcamento.orc_comanda,'
      '   tb_orcamento.orc_vendedor,             '
      '   tb_orcamento.orc_valor_total'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_comanda = :orci_comanda)'
      '   )')
    Left = 67
    Top = 648
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_COMANDA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryJUNTAR_COMANDAORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_COMANDAORCI_SEQUENCIAL: TIntegerField
      Alignment = taCenter
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_COMANDAORCI_PRODUTO_DIGITADO: TStringField
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryJUNTAR_COMANDAPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryJUNTAR_COMANDAORCI_UNIDADE: TStringField
      FieldName = 'ORCI_UNIDADE'
      Origin = 'ORCI_UNIDADE'
      Size = 3
    end
    object fdqryJUNTAR_COMANDAORCI_QUANTIDADE: TFMTBCDField
      FieldName = 'ORCI_QUANTIDADE'
      Origin = 'ORCI_QUANTIDADE'
      DisplayFormat = ',0.000'
      Precision = 18
      Size = 6
    end
    object fdqryJUNTAR_COMANDAORCI_STATUS: TStringField
      FieldName = 'ORCI_STATUS'
      Origin = 'ORCI_STATUS'
      Size = 1
    end
    object fdqryJUNTAR_COMANDAORCI_VALOR_TOTAL: TBCDField
      FieldName = 'ORCI_VALOR_TOTAL'
      Origin = 'ORCI_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryJUNTAR_COMANDAORCI_SELECIONADO: TStringField
      FieldName = 'ORCI_SELECIONADO'
      Origin = 'ORCI_SELECIONADO'
      Size = 1
    end
    object fdqryJUNTAR_COMANDAORC_MESA: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryJUNTAR_COMANDAORC_COMANDA: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryJUNTAR_COMANDAORC_VENDEDOR: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryJUNTAR_COMANDAORC_VALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsJUNTAR_COMANDA: TDataSource
    DataSet = fdqryJUNTAR_COMANDA
    Left = 67
    Top = 698
  end
  object fdqryLISTA_FORMA_PGTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_forma_pagto.fpg_empresa,'
      '    tb_forma_pagto.fpg_id,'
      '    tb_forma_pagto.fpg_descricao,'
      '    tb_forma_pagto.fpg_descricao_resumida,'
      '    tb_forma_pagto.fpg_nr_parcelas,'
      '    case tb_forma_pagto.fpg_entrada when '#39'S'#39' then '#39'SIM'#39
      '                                    when '#39'N'#39' then '#39'N'#195'O'#39
      '                                    end as fpg_entrada,'
      '    tb_forma_pagto.fpg_status,'
      '    tb_forma_pagto.fpg_aplicar_despesa,'
      '    tb_forma_pagto.fpg_valor_despesa,'
      '    tb_forma_pagto.fpg_valor_pedido_despesa,'
      
        '    coalesce(tb_forma_pagto.fpg_especie_moeda, '#39'IN'#39') as fpg_espe' +
        'cie_moeda,'
      '    tb_forma_pagto.fpg_nota_fiscal,'
      '    tb_forma_pagto.fpg_forma_pagto_nfe,'
      '    tb_forma_pagto.fpg_plano_contas,'
      '    tb_forma_pagto.fpg_emitir_finalizar,'
      '    tb_forma_pagto.fpg_imagem,'
      
        '    coalesce(tb_forma_pagto.fpg_permitir_troco, '#39'N'#39') as fpg_perm' +
        'itir_troco'
      'from tb_forma_pagto'
      'where '
      '   ('
      '      (tb_forma_pagto.fpg_empresa = :fpg_empresa)'
      '     and'
      '      (tb_forma_pagto.fpg_status = '#39'A'#39')'
      '     and'
      '      (coalesce(tb_forma_pagto.fpg_usar_nfce, '#39'N'#39') = '#39'S'#39')'
      '   )'
      'order by tb_forma_pagto.fpg_ordem, tb_forma_pagto.fpg_descricao')
    Left = 687
    Top = 457
    ParamData = <
      item
        Name = 'FPG_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FORMA_PGTOFPG_EMPRESA: TIntegerField
      FieldName = 'FPG_EMPRESA'
      Origin = 'FPG_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_ID: TIntegerField
      FieldName = 'FPG_ID'
      Origin = 'FPG_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_DESCRICAO: TStringField
      FieldName = 'FPG_DESCRICAO'
      Origin = 'FPG_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_FORMA_PGTOFPG_NR_PARCELAS: TIntegerField
      FieldName = 'FPG_NR_PARCELAS'
      Origin = 'FPG_NR_PARCELAS'
      Visible = False
    end
    object fdqryLISTA_FORMA_PGTOFPG_ENTRADA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_ENTRADA'
      Origin = 'FPG_ENTRADA'
      ProviderFlags = []
      ReadOnly = True
      Visible = False
      FixedChar = True
      Size = 3
    end
    object fdqryLISTA_FORMA_PGTOFPG_STATUS: TStringField
      FieldName = 'FPG_STATUS'
      Origin = 'FPG_STATUS'
      Visible = False
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_APLICAR_DESPESA: TStringField
      FieldName = 'FPG_APLICAR_DESPESA'
      Origin = 'FPG_APLICAR_DESPESA'
      Visible = False
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_VALOR_DESPESA: TBCDField
      FieldName = 'FPG_VALOR_DESPESA'
      Origin = 'FPG_VALOR_DESPESA'
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_VALOR_PEDIDO_DESPESA: TBCDField
      FieldName = 'FPG_VALOR_PEDIDO_DESPESA'
      Origin = 'FPG_VALOR_PEDIDO_DESPESA'
      Visible = False
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_DESCRICAO_RESUMIDA: TStringField
      FieldName = 'FPG_DESCRICAO_RESUMIDA'
      Origin = 'FPG_DESCRICAO_RESUMIDA'
      Size = 100
    end
    object fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA: TStringField
      FieldName = 'FPG_ESPECIE_MOEDA'
      Origin = 'FPG_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_NOTA_FISCAL: TStringField
      FieldName = 'FPG_NOTA_FISCAL'
      Origin = 'FPG_NOTA_FISCAL'
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE: TStringField
      FieldName = 'FPG_FORMA_PAGTO_NFE'
      Origin = 'FPG_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS: TIntegerField
      FieldName = 'FPG_PLANO_CONTAS'
      Origin = 'FPG_PLANO_CONTAS'
    end
    object fdqryLISTA_FORMA_PGTOFPG_EMITIR_FINALIZAR: TStringField
      FieldName = 'FPG_EMITIR_FINALIZAR'
      Origin = 'FPG_EMITIR_FINALIZAR'
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_PERMITIR_TROCO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'FPG_PERMITIR_TROCO'
      Origin = 'FPG_PERMITIR_TROCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_FORMA_PGTOFPG_IMAGEM: TBlobField
      FieldName = 'FPG_IMAGEM'
      Origin = 'FPG_IMAGEM'
    end
  end
  object dsLISTA_FORMA_PGTO: TDataSource
    DataSet = fdqryLISTA_FORMA_PGTO
    Left = 687
    Top = 504
  end
  object fdqryJUNTAR_MESA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select     '
      '   tb_orcamento.orc_id,           '
      '   tb_orcamento.orc_selecionado,           '
      '   tb_orcamento.orc_mesa,                  '
      '   tb_orcamento.orc_comanda,'
      '   tb_orcamento.orc_vendedor,             '
      '   tb_orcamento.orc_valor_total'
      'from tb_orcamento   '
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_id = :orc_id)'
      '   )')
    Left = 66
    Top = 746
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryJUNTAR_MESAORC_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'ORC_SELECIONADO'
      Origin = 'ORC_SELECIONADO'
      Size = 1
    end
    object fdqryJUNTAR_MESAORC_ID: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryJUNTAR_MESAORC_MESA: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Mesa'
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryJUNTAR_MESAORC_COMANDA: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'Comanda'
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryJUNTAR_MESAORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryJUNTAR_MESAORC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Vlr Total'
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsJUNTAR_MESA: TDataSource
    DataSet = fdqryJUNTAR_MESA
    Left = 66
    Top = 793
  end
  object fdqryLISTA_ORC_LOTE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_selecionar_nfce,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_nf,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_pedido_venda.pev_nota_fiscal,'
      '    tb_pedido_venda.pev_id,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      
        '    case when tb_nota_fiscal_nfe.nfe_forma_emissao = 1 then '#39'NOR' +
        'MAL'#39
      
        '         when tb_nota_fiscal_nfe.nfe_forma_emissao = 9 then '#39'OFF' +
        '-LINE'#39
      '    end as nfe_forma_desc_emissao'
      'from tb_orcamento'
      
        '   left outer join tb_pedido_venda on (tb_pedido_venda.pev_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_pedido_venda.pev_id_orige' +
        'm = tb_orcamento.orc_id) and (tb_pedido_venda.pev_origem = '#39'NFCE' +
        #39') and (tb_pedido_venda.pev_status <> '#39'C'#39')'
      
        '   left outer join tb_nota_fiscal on (tb_pedido_venda.pev_empres' +
        'a = tb_nota_fiscal.nf_empresa) and (tb_pedido_venda.pev_nota_fis' +
        'cal = tb_nota_fiscal.nf_id) and (tb_nota_fiscal.nf_status <> '#39'C'#39 +
        ')'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_ecf = :orc_ecf)'
      '   and'
      '      (tb_orcamento.orc_selecionar_nfce = '#39'S'#39')'
      '   )'
      'order by tb_orcamento.orc_id desc'
      ''
      '')
    Left = 206
    Top = 744
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField1: TStringField
      FieldName = 'ORC_SELECIONAR_NFCE'
      Origin = 'ORC_SELECIONAR_NFCE'
      Size = 1
    end
    object IntegerField2: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object BCDField1: TBCDField
      DisplayLabel = 'Qtde itens'
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object BCDField2: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object StringField2: TStringField
      DisplayLabel = 'Indicador Desconto'
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object BCDField3: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object StringField3: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object BCDField4: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object IntegerField3: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object BCDField5: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object StringField4: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object BCDField6: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object IntegerField4: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object DateField1: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object SQLTimeStampField1: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object SQLTimeStampField2: TSQLTimeStampField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'ORC_DT_FATURAMENTO'
      Origin = 'ORC_DT_FATURAMENTO'
    end
    object BCDField7: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object BCDField8: TBCDField
      DisplayLabel = 'Valor Troco'
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object BCDField9: TBCDField
      DisplayLabel = 'Valor Pago'
      DisplayWidth = 19
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object IntegerField5: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object IntegerField6: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object StringField5: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object StringField6: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object IntegerField7: TIntegerField
      DisplayLabel = 'ECF'
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object StringField7: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object StringField8: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object StringField9: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object IntegerField8: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object StringField10: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object IntegerField9: TIntegerField
      DisplayLabel = 'C'#243'd. Fechamento de Caixa.'
      FieldName = 'ORC_FECHAMENTO_CAIXA'
      Origin = 'ORC_FECHAMENTO_CAIXA'
    end
    object StringField11: TStringField
      DisplayLabel = 'Tipo de Movimento'
      FieldName = 'ORC_TIPO_MOVIMENTO'
      Origin = 'ORC_TIPO_MOVIMENTO'
      Size = 1
    end
    object BCDField10: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'ORC_VALOR_COMISSAO'
      Origin = 'ORC_VALOR_COMISSAO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object BCDField11: TBCDField
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'ORC_PERC_COMISSAO'
      Origin = 'ORC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object IntegerField10: TIntegerField
      DisplayLabel = 'NF Consumidor'
      FieldName = 'ORC_NR_NF'
      Origin = 'ORC_NR_NF'
    end
    object StringField12: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object StringField13: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object StringField14: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object StringField15: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object StringField16: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object StringField17: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object StringField18: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object StringField19: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object IntegerField11: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object IntegerField12: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object StringField20: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Entregador'
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object StringField21: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Entrega'
      DisplayWidth = 10
      FieldName = 'ORC_TIPO_ENTREGA'
      Origin = 'ORC_TIPO_ENTREGA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object StringField22: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status Delivery'
      FieldName = 'ORC_STATUS_DELIVERY'
      Origin = 'ORC_STATUS_DELIVERY'
      Size = 1
    end
    object StringField23: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Venda'
      FieldName = 'ORC_TIPO_VENDA'
      Origin = 'ORC_TIPO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object StringField24: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object IntegerField13: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object IntegerField14: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_NOTA_FISCAL'
      Origin = 'PEV_NOTA_FISCAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object IntegerField15: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PEV_ID'
      Origin = 'PEV_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object DateField2: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object IntegerField16: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object StringField25: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'NFE_FORMA_DESC_EMISSAO'
      Origin = 'NFE_FORMA_DESC_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
  end
  object dsLISTA_ORC_LOTE: TDataSource
    DataSet = fdqryLISTA_ORC_LOTE
    Left = 206
    Top = 792
  end
  object frxREL_ABRIR_GAVETA: TfrxReport
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 44021.414105347220000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    Left = 64
    Top = 600
    Datasets = <
      item
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
      end
      item
        DataSet = frxDBDtsCupom
        DataSetName = 'frxDBDtsCupom'
      end
      item
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vMostraRestante'
        Value = Null
      end
      item
        Name = 'vValorRestante'
        Value = Null
      end
      item
        Name = 'vMostraVendedor'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelAbrirGaveta: TfrxReportPage
      PaperWidth = 79.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 186
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object ReportTitle: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 69.921254960000000000
        Top = 18.897650000000000000
        Width = 287.244280000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 22.921259840000000000
          Width = 239.999980470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'COMANDO ABRIR GAVETA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Date: TfrxMemoView
          AllowVectorExport = True
          Left = 22.921259840000000000
          Top = 49.133890000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object Time: TfrxMemoView
          AllowVectorExport = True
          Left = 183.551110310000000000
          Top = 49.133890000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            '[Time]')
        end
      end
    end
  end
  object fdqryLISTA_PARCELAS_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento_parcela.orcp_empresa,'
      '    tb_orcamento_parcela.orcp_orcamento,'
      '    tb_orcamento_parcela.orcp_parcela,'
      '    tb_orcamento_parcela.orcp_forma_pagto,'
      '    tb_orcamento_parcela.orcp_valor,'
      '    tb_orcamento_parcela.orcp_status,'
      '    tb_orcamento_parcela.orcp_especie_moeda,'
      '    tb_orcamento_parcela.orcp_forma_pagto_nfe,'
      '    tb_orcamento_parcela.orcp_descricao'
      'from tb_orcamento_parcela'
      
        '  left outer join tb_orcamento on (tb_orcamento.orc_empresa = tb' +
        '_orcamento_parcela.orcp_empresa) and (tb_orcamento.orc_id = tb_o' +
        'rcamento_parcela.orcp_orcamento)'
      'where '
      '   ('
      '      (tb_orcamento_parcela.orcp_empresa = :orcp_empresa)'
      '   )'
      'order by tb_orcamento_parcela.orcp_parcela')
    Left = 687
    Top = 648
    ParamData = <
      item
        Name = 'ORCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_EMPRESA: TIntegerField
      FieldName = 'ORCP_EMPRESA'
      Origin = 'ORCP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_ORCAMENTO: TIntegerField
      FieldName = 'ORCP_ORCAMENTO'
      Origin = 'ORCP_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_PARCELA: TIntegerField
      FieldName = 'ORCP_PARCELA'
      Origin = 'ORCP_PARCELA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_FORMA_PAGTO: TIntegerField
      FieldName = 'ORCP_FORMA_PAGTO'
      Origin = 'ORCP_FORMA_PAGTO'
    end
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_VALOR: TBCDField
      FieldName = 'ORCP_VALOR'
      Origin = 'ORCP_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_STATUS: TStringField
      FieldName = 'ORCP_STATUS'
      Origin = 'ORCP_STATUS'
      Size = 2
    end
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_ESPECIE_MOEDA: TStringField
      FieldName = 'ORCP_ESPECIE_MOEDA'
      Origin = 'ORCP_ESPECIE_MOEDA'
      Size = 2
    end
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_FORMA_PAGTO_NFE: TStringField
      FieldName = 'ORCP_FORMA_PAGTO_NFE'
      Origin = 'ORCP_FORMA_PAGTO_NFE'
      Size = 2
    end
    object fdqryLISTA_PARCELAS_ORCAMENTOORCP_DESCRICAO: TStringField
      FieldName = 'ORCP_DESCRICAO'
      Origin = 'ORCP_DESCRICAO'
      Size = 100
    end
  end
  object dsLISTA_PARCELAS_ORCAMENTO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PARCELAS_ORCAMENTO
    Left = 687
    Top = 698
  end
  object fdqryTB_NFCE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select *    '
      'from tb_ecf'
      'where '
      '   ('
      '      (tb_ecf.ecf_empresa = :ecf_empresa)'
      '   and '
      '      (tb_ecf.ecf_id = :ecf_id)'
      '   )')
    Left = 208
    Top = 19
    ParamData = <
      item
        Name = 'ECF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ECF_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object IntegerField17: TIntegerField
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField18: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField26: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object StringField27: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object IntegerField19: TIntegerField
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
    end
    object StringField28: TStringField
      FieldName = 'ECF_PORTA'
      Origin = 'ECF_PORTA'
    end
    object IntegerField20: TIntegerField
      FieldName = 'ECF_VELOCIDADE'
      Origin = 'ECF_VELOCIDADE'
    end
    object IntegerField21: TIntegerField
      FieldName = 'ECF_TIME_OUT'
      Origin = 'ECF_TIME_OUT'
    end
    object IntegerField22: TIntegerField
      FieldName = 'ECF_INTERVALO'
      Origin = 'ECF_INTERVALO'
    end
    object StringField29: TStringField
      FieldName = 'ECF_MD5'
      Origin = 'ECF_MD5'
      Size = 50
    end
    object StringField30: TStringField
      FieldName = 'ECF_MODELO_COMERCIAL'
      Origin = 'ECF_MODELO_COMERCIAL'
      Size = 30
    end
    object StringField31: TStringField
      FieldName = 'ECF_MARCA'
      Origin = 'ECF_MARCA'
      Size = 30
    end
    object StringField32: TStringField
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object StringField33: TStringField
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object DateField3: TDateField
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
    object IntegerField23: TIntegerField
      FieldName = 'ECF_SOFT_HOUSE'
      Origin = 'ECF_SOFT_HOUSE'
    end
    object IntegerField24: TIntegerField
      FieldName = 'ECF_CODIGO_CONSUMIDOR'
      Origin = 'ECF_CODIGO_CONSUMIDOR'
    end
    object StringField34: TStringField
      FieldName = 'ECF_MENSAGEM_CUPOM'
      Origin = 'ECF_MENSAGEM_CUPOM'
      Size = 96
    end
    object IntegerField25: TIntegerField
      FieldName = 'ECF_QTDE_MAX_INTEIRO'
      Origin = 'ECF_QTDE_MAX_INTEIRO'
    end
    object BCDField12: TBCDField
      FieldName = 'ECF_QTDE_MAX_FRACIONADO'
      Origin = 'ECF_QTDE_MAX_FRACIONADO'
      Precision = 18
      Size = 3
    end
    object StringField35: TStringField
      FieldName = 'ECF_IMPRIMIR_VENDEDOR'
      Origin = 'ECF_IMPRIMIR_VENDEDOR'
      Size = 1
    end
    object StringField36: TStringField
      FieldName = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Origin = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object StringField37: TStringField
      FieldName = 'ECF_IMPRIMIR_DEBITO'
      Origin = 'ECF_IMPRIMIR_DEBITO'
      Size = 1
    end
    object StringField38: TStringField
      FieldName = 'ECF_PEDIR_LIBERACAO'
      Origin = 'ECF_PEDIR_LIBERACAO'
      Size = 1
    end
    object StringField39: TStringField
      FieldName = 'ECF_LANCAR_CHEQUE'
      Origin = 'ECF_LANCAR_CHEQUE'
      Size = 1
    end
    object StringField40: TStringField
      FieldName = 'ECF_BAL_MONITORAR'
      Origin = 'ECF_BAL_MONITORAR'
      Size = 1
    end
    object IntegerField26: TIntegerField
      FieldName = 'ECF_BAL_MODELO'
      Origin = 'ECF_BAL_MODELO'
    end
    object StringField41: TStringField
      FieldName = 'ECF_BAL_PORTA'
      Origin = 'ECF_BAL_PORTA'
    end
    object StringField42: TStringField
      FieldName = 'ECF_BAL_VELOCIDADE'
      Origin = 'ECF_BAL_VELOCIDADE'
      Size = 10
    end
    object StringField43: TStringField
      FieldName = 'ECF_BAL_DATA'
      Origin = 'ECF_BAL_DATA'
      Size = 10
    end
    object IntegerField27: TIntegerField
      FieldName = 'ECF_BAL_PARITY'
      Origin = 'ECF_BAL_PARITY'
    end
    object IntegerField28: TIntegerField
      FieldName = 'ECF_BAL_STOP'
      Origin = 'ECF_BAL_STOP'
    end
    object IntegerField29: TIntegerField
      FieldName = 'ECF_BAL_HANDSHAKE'
      Origin = 'ECF_BAL_HANDSHAKE'
    end
    object IntegerField30: TIntegerField
      FieldName = 'ECF_BAL_TIME_OUT'
      Origin = 'ECF_BAL_TIME_OUT'
    end
    object IntegerField31: TIntegerField
      FieldName = 'ECF_BAL_CODIGO'
      Origin = 'ECF_BAL_CODIGO'
    end
    object IntegerField32: TIntegerField
      FieldName = 'ECF_BAL_INICIO'
      Origin = 'ECF_BAL_INICIO'
    end
    object IntegerField33: TIntegerField
      FieldName = 'ECF_BAL_TAMANHO'
      Origin = 'ECF_BAL_TAMANHO'
    end
    object StringField44: TStringField
      FieldName = 'ECF_LIBERAR_PARCELA'
      Origin = 'ECF_LIBERAR_PARCELA'
      Size = 10
    end
    object StringField45: TStringField
      FieldName = 'ECF_MODELO_IMPRESSAO'
      Origin = 'ECF_MODELO_IMPRESSAO'
      Size = 1
    end
    object StringField46: TStringField
      FieldName = 'ECF_ORCAMENTO_MODELO'
      Origin = 'ECF_ORCAMENTO_MODELO'
    end
    object StringField47: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_BOBINA'
      Origin = 'ECF_ORCAMENTO_IMP_BOBINA'
      Size = 1
    end
    object StringField48: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA'
      Origin = 'ECF_ORCAMENTO_PORTA'
    end
    object StringField49: TStringField
      FieldName = 'ECF_ORCAMENTO_BAUD'
      Origin = 'ECF_ORCAMENTO_BAUD'
    end
    object StringField50: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA_REDE'
      Origin = 'ECF_ORCAMENTO_PORTA_REDE'
      Size = 50
    end
    object StringField51: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_REDE'
      Origin = 'ECF_ORCAMENTO_IMP_REDE'
      Size = 1
    end
    object StringField52: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Size = 1
    end
    object StringField53: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Size = 1
    end
    object StringField54: TStringField
      FieldName = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Origin = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Size = 1
    end
    object StringField55: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PRECO'
      Origin = 'ECF_PERMITIR_ALTERAR_PRECO'
      Size = 1
    end
    object StringField56: TStringField
      FieldName = 'ECF_INFORMAR_COMISSIONADO'
      Origin = 'ECF_INFORMAR_COMISSIONADO'
      Size = 1
    end
    object StringField57: TStringField
      FieldName = 'ECF_ORDEM_IMPRESSAO'
      Origin = 'ECF_ORDEM_IMPRESSAO'
      Size = 1
    end
    object StringField58: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO'
      Origin = 'ECF_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object StringField59: TStringField
      FieldName = 'ECF_ARQUIVO_PROMISSORIA'
      Origin = 'ECF_ARQUIVO_PROMISSORIA'
      Size = 255
    end
    object StringField60: TStringField
      FieldName = 'ECF_IMPRIMIR_AO_GRAVAR'
      Origin = 'ECF_IMPRIMIR_AO_GRAVAR'
      Size = 1
    end
    object StringField61: TStringField
      FieldName = 'ECF_ARQUIVO_SAN_SUP'
      Origin = 'ECF_ARQUIVO_SAN_SUP'
      Size = 255
    end
    object StringField62: TStringField
      FieldName = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Origin = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Size = 1
    end
    object StringField63: TStringField
      FieldName = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Origin = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Size = 1
    end
    object IntegerField34: TIntegerField
      FieldName = 'ECF_ORCAMENTO_TIPO_FOLHA'
      Origin = 'ECF_ORCAMENTO_TIPO_FOLHA'
    end
    object StringField64: TStringField
      FieldName = 'ECF_TIPO_PROMISSORIA'
      Origin = 'ECF_TIPO_PROMISSORIA'
      Size = 1
    end
    object StringField65: TStringField
      FieldName = 'ECF_DESC_PADRAO_TIPO'
      Origin = 'ECF_DESC_PADRAO_TIPO'
      Size = 1
    end
    object BCDField13: TBCDField
      FieldName = 'ECF_DESC_PADRAO_VALOR'
      Origin = 'ECF_DESC_PADRAO_VALOR'
      Precision = 18
      Size = 2
    end
    object StringField66: TStringField
      FieldName = 'ECF_ALTERAR_DESCONTO'
      Origin = 'ECF_ALTERAR_DESCONTO'
      Size = 1
    end
    object StringField67: TStringField
      FieldName = 'ECF_RESTAURANTE'
      Origin = 'ECF_RESTAURANTE'
      Size = 1
    end
    object IntegerField35: TIntegerField
      FieldName = 'ECF_TEMPO_ATUALIZACAO'
      Origin = 'ECF_TEMPO_ATUALIZACAO'
    end
    object StringField68: TStringField
      FieldName = 'ECF_FECHAR_FORMA_CLIENTE'
      Origin = 'ECF_FECHAR_FORMA_CLIENTE'
      Size = 1
    end
    object StringField69: TStringField
      FieldName = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Origin = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Size = 1
    end
    object StringField70: TStringField
      FieldName = 'ECF_BAL_BUSCA_PESO'
      Origin = 'ECF_BAL_BUSCA_PESO'
      Size = 1
    end
    object IntegerField36: TIntegerField
      FieldName = 'ECF_TEMPO_CONSUMINDO'
      Origin = 'ECF_TEMPO_CONSUMINDO'
    end
    object IntegerField37: TIntegerField
      FieldName = 'ECF_TEMPO_PERDIDA'
      Origin = 'ECF_TEMPO_PERDIDA'
    end
    object StringField71: TStringField
      FieldName = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Origin = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Size = 1
    end
    object StringField72: TStringField
      FieldName = 'ECF_CONTROLA_COMANDA'
      Origin = 'ECF_CONTROLA_COMANDA'
      Size = 1
    end
    object StringField73: TStringField
      FieldName = 'ECF_CAMINHO_IMAGENS'
      Origin = 'ECF_CAMINHO_IMAGENS'
      Size = 2000
    end
    object IntegerField38: TIntegerField
      Alignment = taCenter
      FieldName = 'ECF_COMIDA_KG'
      Origin = 'ECF_COMIDA_KG'
    end
    object StringField74: TStringField
      DisplayLabel = 'Libera'#231#227'o pend'#234'ncia financeira'
      FieldName = 'ECF_LIBERAR_PENDENCIA_FIN'
      Origin = 'ECF_LIBERAR_PENDENCIA_FIN'
      Size = 1
    end
    object StringField75: TStringField
      FieldName = 'ECF_DELIVERY'
      Origin = 'ECF_DELIVERY'
      Size = 10
    end
    object StringField76: TStringField
      FieldName = 'ECF_BINA'
      Origin = 'ECF_BINA'
      Size = 1
    end
    object StringField77: TStringField
      FieldName = 'ECF_CAMINHO_BINA'
      Origin = 'ECF_CAMINHO_BINA'
      Size = 2000
    end
    object IntegerField39: TIntegerField
      FieldName = 'ECF_CODIGO_ENTREGADOR'
      Origin = 'ECF_CODIGO_ENTREGADOR'
    end
    object IntegerField40: TIntegerField
      FieldName = 'ECF_CODIGO_TX_ENTREGA'
      Origin = 'ECF_CODIGO_TX_ENTREGA'
    end
    object StringField78: TStringField
      FieldName = 'ECF_TP_ENTREGA'
      Origin = 'ECF_TP_ENTREGA'
      Size = 1
    end
    object StringField79: TStringField
      FieldName = 'ECF_CONTROLA_MESA'
      Origin = 'ECF_CONTROLA_MESA'
      Size = 1
    end
    object StringField80: TStringField
      FieldName = 'ECF_PRE_VENDA'
      Origin = 'ECF_PRE_VENDA'
      Size = 1
    end
    object IntegerField41: TIntegerField
      FieldName = 'ECF_NFCE_SERIE'
      Origin = 'ECF_NFCE_SERIE'
    end
    object StringField81: TStringField
      FieldName = 'ECF_NFCE_EMITIR_CARTAO'
      Origin = 'ECF_NFCE_EMITIR_CARTAO'
      Size = 1
    end
    object StringField82: TStringField
      FieldName = 'ECF_PRECO_PADRAO'
      Origin = 'ECF_PRECO_PADRAO'
      Size = 1
    end
    object StringField83: TStringField
      FieldName = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Origin = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Size = 1
    end
    object StringField84: TStringField
      FieldName = 'ECF_FC_CX_IMPORTADO'
      Origin = 'ECF_FC_CX_IMPORTADO'
      Size = 1
    end
    object StringField85: TStringField
      FieldName = 'ECF_FC_CX_POR_DATA'
      Origin = 'ECF_FC_CX_POR_DATA'
      Size = 1
    end
    object StringField86: TStringField
      FieldName = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Origin = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Size = 1
    end
    object IntegerField42: TIntegerField
      FieldName = 'ECF_CAIXA'
      Origin = 'ECF_CAIXA'
    end
    object fdqryTB_NFCEECF_MOSTRAR_VENDAS: TStringField
      FieldName = 'ECF_MOSTRAR_VENDAS'
      Origin = 'ECF_MOSTRAR_VENDAS'
      Size = 1
    end
    object fdqryTB_NFCEECF_TEM_TEF: TStringField
      FieldName = 'ECF_TEM_TEF'
      Origin = 'ECF_TEM_TEF'
      Size = 1
    end
    object fdqryTB_NFCEECF_QTDE_VIAS_PRAZO: TIntegerField
      FieldName = 'ECF_QTDE_VIAS_PRAZO'
      Origin = 'ECF_QTDE_VIAS_PRAZO'
    end
    object fdqryTB_NFCEECF_TIPO_CONSULTA: TStringField
      FieldName = 'ECF_TIPO_CONSULTA'
      Origin = 'ECF_TIPO_CONSULTA'
      Size = 1
    end
    object fdqryTB_NFCEECF_ORCAMENTO_QTDE_LINHAS: TIntegerField
      FieldName = 'ECF_ORCAMENTO_QTDE_LINHAS'
      Origin = 'ECF_ORCAMENTO_QTDE_LINHAS'
    end
    object fdqryTB_NFCEECF_DESCRICAO_GRANDE: TStringField
      FieldName = 'ECF_DESCRICAO_GRANDE'
      Origin = 'ECF_DESCRICAO_GRANDE'
      Size = 1
    end
    object fdqryTB_NFCEECF_TRUNCAR_BALANCA: TStringField
      FieldName = 'ECF_TRUNCAR_BALANCA'
      Origin = 'ECF_TRUNCAR_BALANCA'
      Size = 1
    end
    object fdqryTB_NFCEECF_INDICE_CONF_MESAS: TStringField
      FieldName = 'ECF_INDICE_CONF_MESAS'
      Origin = 'ECF_INDICE_CONF_MESAS'
      Size = 2
    end
    object fdqryTB_NFCEECF_INDICE_MESAS_ABERTAS: TStringField
      FieldName = 'ECF_INDICE_MESAS_ABERTAS'
      Origin = 'ECF_INDICE_MESAS_ABERTAS'
      Size = 2
    end
    object fdqryTB_NFCEECF_TEMPO_OCIOSA: TIntegerField
      FieldName = 'ECF_TEMPO_OCIOSA'
      Origin = 'ECF_TEMPO_OCIOSA'
    end
    object fdqryTB_NFCEECF_HOTEL: TStringField
      FieldName = 'ECF_HOTEL'
      Origin = 'ECF_HOTEL'
      Size = 1
    end
    object fdqryTB_NFCEECF_HOTEL_GRUPO: TIntegerField
      FieldName = 'ECF_HOTEL_GRUPO'
      Origin = 'ECF_HOTEL_GRUPO'
    end
    object fdqryTB_NFCEECF_INFORMAR_PESSOAS: TStringField
      FieldName = 'ECF_INFORMAR_PESSOAS'
      Origin = 'ECF_INFORMAR_PESSOAS'
      Size = 1
    end
    object fdqryTB_NFCEECF_HORARIO_INICIAL: TTimeField
      FieldName = 'ECF_HORARIO_INICIAL'
      Origin = 'ECF_HORARIO_INICIAL'
    end
    object fdqryTB_NFCEECF_HORARIO_FINAL: TTimeField
      FieldName = 'ECF_HORARIO_FINAL'
      Origin = 'ECF_HORARIO_FINAL'
    end
    object fdqryTB_NFCEECF_PERMITIR_DESCONTO_PROMOCAO: TStringField
      FieldName = 'ECF_PERMITIR_DESCONTO_PROMOCAO'
      Origin = 'ECF_PERMITIR_DESCONTO_PROMOCAO'
      Size = 1
    end
    object fdqryTB_NFCEECF_NFCE: TStringField
      FieldName = 'ECF_NFCE'
      Origin = 'ECF_NFCE'
      Size = 1
    end
    object fdqryTB_NFCEECF_DESCONTO_NFCE: TStringField
      FieldName = 'ECF_DESCONTO_NFCE'
      Origin = 'ECF_DESCONTO_NFCE'
      Size = 1
    end
    object fdqryTB_NFCEECF_CANCELAR_SEM_ITEM: TStringField
      FieldName = 'ECF_CANCELAR_SEM_ITEM'
      Origin = 'ECF_CANCELAR_SEM_ITEM'
      Size = 1
    end
    object fdqryTB_NFCEECF_TIPO_CALC_COMISSAO: TStringField
      FieldName = 'ECF_TIPO_CALC_COMISSAO'
      Origin = 'ECF_TIPO_CALC_COMISSAO'
      Size = 1
    end
    object fdqryTB_NFCEECF_INFORMAR_SUPERVISOR: TStringField
      FieldName = 'ECF_INFORMAR_SUPERVISOR'
      Origin = 'ECF_INFORMAR_SUPERVISOR'
      Size = 1
    end
    object fdqryTB_NFCEECF_TABELA_PRECO: TIntegerField
      FieldName = 'ECF_TABELA_PRECO'
      Origin = 'ECF_TABELA_PRECO'
    end
    object fdqryTB_NFCEECF_HABILITAR_DESCONTO_UNITARIO: TStringField
      FieldName = 'ECF_HABILITAR_DESCONTO_UNITARIO'
      Origin = 'ECF_HABILITAR_DESCONTO_UNITARIO'
      Size = 1
    end
    object fdqryTB_NFCEECF_HABILITAR_CANCELAR_FAT: TStringField
      FieldName = 'ECF_HABILITAR_CANCELAR_FAT'
      Origin = 'ECF_HABILITAR_CANCELAR_FAT'
      Size = 1
    end
    object fdqryTB_NFCEECF_HABILITAR_CAIXA_RECEBER: TStringField
      FieldName = 'ECF_HABILITAR_CAIXA_RECEBER'
      Origin = 'ECF_HABILITAR_CAIXA_RECEBER'
      Size = 1
    end
    object fdqryTB_NFCEECF_TROCA_EMISSAO_AUTOMATICA: TStringField
      FieldName = 'ECF_TROCA_EMISSAO_AUTOMATICA'
      Origin = 'ECF_TROCA_EMISSAO_AUTOMATICA'
      Size = 1
    end
    object fdqryTB_NFCEECF_IMPRIMIR_PRINT_MODE: TStringField
      FieldName = 'ECF_IMPRIMIR_PRINT_MODE'
      Origin = 'ECF_IMPRIMIR_PRINT_MODE'
      Size = 1
    end
    object fdqryTB_NFCEECF_IMPRIMIR_SEM_PAGAMENTO: TStringField
      FieldName = 'ECF_IMPRIMIR_SEM_PAGAMENTO'
      Origin = 'ECF_IMPRIMIR_SEM_PAGAMENTO'
      Size = 1
    end
    object fdqryTB_NFCEECF_IMPRIMIR_COZINHA_VALORES: TStringField
      FieldName = 'ECF_IMPRIMIR_COZINHA_VALORES'
      Origin = 'ECF_IMPRIMIR_COZINHA_VALORES'
      Size = 1
    end
    object fdqryTB_NFCEECF_VAREJO_SHOPPING: TIntegerField
      FieldName = 'ECF_VAREJO_SHOPPING'
      Origin = 'ECF_VAREJO_SHOPPING'
    end
    object fdqryTB_NFCEECF_MOSTRAR_DEB_VCTO: TStringField
      FieldName = 'ECF_MOSTRAR_DEB_VCTO'
      Origin = 'ECF_MOSTRAR_DEB_VCTO'
      Size = 1
    end
    object fdqryTB_NFCEECF_PERMITIR_DESCONTO_TABELA: TStringField
      FieldName = 'ECF_PERMITIR_DESCONTO_TABELA'
      Origin = 'ECF_PERMITIR_DESCONTO_TABELA'
      Size = 1
    end
    object fdqryTB_NFCEECF_DESCONTO_MAXIMO: TCurrencyField
      FieldName = 'ECF_DESCONTO_MAXIMO'
      Origin = 'ECF_DESCONTO_MAXIMO'
    end
    object fdqryTB_NFCEECF_IMPRIMIR_COZINHA: TStringField
      FieldName = 'ECF_IMPRIMIR_COZINHA'
      Origin = 'ECF_IMPRIMIR_COZINHA'
      Size = 1
    end
    object fdqryTB_NFCEECF_MOSTRAR_ESTOQUE_POSITIVO: TStringField
      FieldName = 'ECF_MOSTRAR_ESTOQUE_POSITIVO'
      Origin = 'ECF_MOSTRAR_ESTOQUE_POSITIVO'
      Size = 1
    end
    object fdqryTB_NFCEECF_PERMITIR_MUDAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_MUDAR_PRECO'
      Origin = 'ECF_PERMITIR_MUDAR_PRECO'
      Size = 1
    end
    object fdqryTB_NFCEECF_MOSTRAR_ERRO: TStringField
      FieldName = 'ECF_MOSTRAR_ERRO'
      Origin = 'ECF_MOSTRAR_ERRO'
      Size = 1
    end
    object fdqryTB_NFCEECF_PERMITIR_ALTERAR_PARCELAS: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PARCELAS'
      Origin = 'ECF_PERMITIR_ALTERAR_PARCELAS'
      Size = 1
    end
    object fdqryTB_NFCEECF_HABILITAR_VENDA_AGRUPADA: TStringField
      FieldName = 'ECF_HABILITAR_VENDA_AGRUPADA'
      Origin = 'ECF_HABILITAR_VENDA_AGRUPADA'
      Size = 1
    end
    object fdqryTB_NFCEECF_CODIGO_NFCE_VENDA_AGRUPADA: TIntegerField
      FieldName = 'ECF_CODIGO_NFCE_VENDA_AGRUPADA'
      Origin = 'ECF_CODIGO_NFCE_VENDA_AGRUPADA'
    end
    object fdqryTB_NFCEECF_ARQUIVO_IMPRESSAO_COZINHA: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO_COZINHA'
      Origin = 'ECF_ARQUIVO_IMPRESSAO_COZINHA'
      Size = 255
    end
    object fdqryTB_NFCEECF_BUSCAR_VEND_CADASTRO: TStringField
      FieldName = 'ECF_BUSCAR_VEND_CADASTRO'
      Origin = 'ECF_BUSCAR_VEND_CADASTRO'
      Size = 1
    end
    object fdqryTB_NFCEECF_BAIXAR_COMPOSICAO: TStringField
      FieldName = 'ECF_BAIXAR_COMPOSICAO'
      Origin = 'ECF_BAIXAR_COMPOSICAO'
      Size = 1
    end
    object fdqryTB_NFCEECF_PERGUNTAR_LOCAL_VENDA: TStringField
      FieldName = 'ECF_PERGUNTAR_LOCAL_VENDA'
      Origin = 'ECF_PERGUNTAR_LOCAL_VENDA'
      Size = 1
    end
    object fdqryTB_NFCEECF_ITEM_KG: TIntegerField
      FieldName = 'ECF_ITEM_KG'
      Origin = 'ECF_ITEM_KG'
    end
    object fdqryTB_NFCEECF_COPIAS_COZINHA: TIntegerField
      FieldName = 'ECF_COPIAS_COZINHA'
      Origin = 'ECF_COPIAS_COZINHA'
    end
    object fdqryTB_NFCEECF_ARQUIVO_PAINEL_SENHA: TStringField
      FieldName = 'ECF_ARQUIVO_PAINEL_SENHA'
      Origin = 'ECF_ARQUIVO_PAINEL_SENHA'
      Size = 255
    end
    object fdqryTB_NFCEECF_MOSTRAR_ABAIXO_MINIMO: TStringField
      FieldName = 'ECF_MOSTRAR_ABAIXO_MINIMO'
      Origin = 'ECF_MOSTRAR_ABAIXO_MINIMO'
      Size = 1
    end
    object fdqryTB_NFCEECF_PDV_NOVO: TStringField
      FieldName = 'ECF_PDV_NOVO'
      Origin = 'ECF_PDV_NOVO'
      Size = 1
    end
    object fdqryTB_NFCEECF_PGTO_TOUCH_LINHA: TIntegerField
      FieldName = 'ECF_PGTO_TOUCH_LINHA'
      Origin = 'ECF_PGTO_TOUCH_LINHA'
    end
    object fdqryTB_NFCEECF_PGTO_TOUCH_COLUNA: TIntegerField
      FieldName = 'ECF_PGTO_TOUCH_COLUNA'
      Origin = 'ECF_PGTO_TOUCH_COLUNA'
    end
  end
  object fdqryNFCE_DUPLICADO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select'
      '  (select count(*)'
      '   from tb_nota_fiscal tb_nota'
      '   where'
      '     (tb_nota.nf_empresa = tb_nota_fiscal.nf_empresa)'
      '   and'
      '     (tb_nota.nf_pre_venda = tb_nota_fiscal.nf_pre_venda)),'
      '  tb_nota_fiscal.nf_id,'
      '  tb_nota_fiscal.nf_dt_emissao,'
      '  tb_nota_fiscal.nf_data_saida,'
      '  tb_nota_fiscal.nf_numero,'
      '  tb_nota_fiscal.nf_serie,'
      '  tb_nota_fiscal.nf_pre_venda'
      'from tb_nota_fiscal'
      'where'
      '   (tb_nota_fiscal.nf_empresa = :nf_empresa)'
      'and'
      '   (tb_nota_fiscal.nf_modelo = '#39'65'#39')'
      'and'
      '   (tb_nota_fiscal.nf_dt_emissao between :data1 and :data2)'
      'and'
      '   (coalesce(tb_nota_fiscal.nf_pre_venda, 0) > 0)'
      'and'
      '   (tb_nota_fiscal.nf_status = '#39'D'#39')'
      'and'
      '  (select count(*)'
      '   from tb_nota_fiscal tb_nota'
      '   where'
      '     (tb_nota.nf_empresa = tb_nota_fiscal.nf_empresa)'
      '   and'
      '     (tb_nota.nf_pre_venda = tb_nota_fiscal.nf_pre_venda)) > 1'
      ''
      ''
      '')
    Left = 859
    Top = 698
    ParamData = <
      item
        Name = 'NF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DATA1'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA2'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryNFCE_DUPLICADOCOUNT: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COUNT'
      Origin = '"COUNT"'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryNFCE_DUPLICADONF_DT_EMISSAO: TDateField
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
    end
    object fdqryNFCE_DUPLICADONF_NUMERO: TIntegerField
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
    end
    object fdqryNFCE_DUPLICADONF_SERIE: TIntegerField
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
    end
    object fdqryNFCE_DUPLICADONF_PRE_VENDA: TIntegerField
      FieldName = 'NF_PRE_VENDA'
      Origin = 'NF_PRE_VENDA'
    end
    object fdqryNFCE_DUPLICADONF_DATA_SAIDA: TDateField
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
    end
    object fdqryNFCE_DUPLICADONF_ID: TIntegerField
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
  object fdqryPESQUISA_ORCAMENTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_selecionar_nfce,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_nf,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_nota_fiscal.nf_status,'
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_orcamento.orc_desconto_valor,'
      '    tb_orcamento.orc_indicador_desconto,'
      '    tb_orcamento.orc_acrescimo_valor,'
      '    tb_orcamento.orc_indicador_acrescimo,'
      '    tb_orcamento.orc_valor_parcelado,'
      '    tb_orcamento.orc_nr_parcelas,'
      '    tb_orcamento.orc_valor_parcela,'
      '    tb_orcamento.orc_observacao,'
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_dt_faturamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_valor_troco,'
      '    tb_orcamento.orc_valor_pago,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_ecf,'
      '    tb_orcamento.orc_fechamento_caixa,    '
      '    tb_orcamento.orc_valor_comissao,   '
      '    tb_orcamento.orc_perc_comissao,   '
      '    tb_orcamento.orc_tipo_movimento,'
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_nome'
      
        '                                                  else tb_client' +
        'e.cli_rsocial_nome'
      '    end as cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_ecf.ecf_descricao,'
      '    tb_usuario.usu_nome,'
      '    tb_comissionado.com_id,'
      '    tb_comissionado.com_nome_desc,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_fantasia_apelido,'
      '    tb_orcamento.orc_mesa,'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_status_delivery,'
      '    tb_colaborador.col_apelido,'
      '    case tb_orcamento.orc_tipo_entrega when '#39'E'#39' then '#39'ENTREGA'#39
      '                                       when '#39'R'#39' then '#39'RETIRADA'#39
      '                                       else '#39'INDEFINIDO'#39
      '    end as orc_tipo_entrega,'
      '    case tb_orcamento.orc_tipo_venda when '#39'D'#39' then '#39'DELIVERY'#39
      '                                     else '#39'NORMAL'#39
      '    end as orc_tipo_venda,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      
        '    case when tb_nota_fiscal_nfe.nfe_forma_emissao = 1 then '#39'NOR' +
        'MAL'#39
      
        '         when tb_nota_fiscal_nfe.nfe_forma_emissao = 9 then '#39'OFF' +
        '-LINE'#39
      '    end as nfe_forma_desc_emissao,'
      '    tb_orcamento.orc_nota_fiscal,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_usuario on (tb_orcamento.orc_usuario = tb_' +
        'usuario.usu_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      
        '   left outer join tb_comissionado on (tb_orcamento.orc_empresa ' +
        '= tb_comissionado.com_empresa) and (tb_orcamento.orc_comissionad' +
        'o = tb_comissionado.com_id)'
      
        '   left outer join tb_colaborador on (tb_orcamento.orc_empresa =' +
        ' tb_colaborador.col_empresa) and (tb_orcamento.orc_entregador = ' +
        'tb_colaborador.col_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_orcamento.orc_empresa) and (tb_nota_fiscal.nf_id = tb_orcam' +
        'ento.orc_nota_fiscal) and (tb_nota_fiscal.nf_status <> '#39'C'#39')'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_id = :orc_id)'
      '   )'
      'order by tb_orcamento.orc_id desc'
      ''
      '')
    Left = 865
    Top = 264
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_ORCAMENTOORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORC_SELECIONAR_NFCE: TStringField
      FieldName = 'ORC_SELECIONAR_NFCE'
      Origin = 'ORC_SELECIONAR_NFCE'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORC_ID: TIntegerField
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ORCAMENTOORC_NR_NF: TIntegerField
      FieldName = 'ORC_NR_NF'
      Origin = 'ORC_NR_NF'
    end
    object fdqryPESQUISA_ORCAMENTOORC_NR_ITENS: TBCDField
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_STATUS: TStringField
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTONF_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTONF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_ORCAMENTONF_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_ORCAMENTONF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_ORCAMENTOORC_DESCONTO_VALOR: TBCDField
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_INDICADOR_DESCONTO: TStringField
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORC_ACRESCIMO_VALOR: TBCDField
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOORC_VALOR_PARCELADO: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryPESQUISA_ORCAMENTOORC_NR_PARCELAS: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object fdqryPESQUISA_ORCAMENTOORC_VALOR_PARCELA: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryPESQUISA_ORCAMENTOORC_OBSERVACAO: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object fdqryPESQUISA_ORCAMENTOORC_SUB_TOTAL: TBCDField
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryPESQUISA_ORCAMENTOORC_DT_EMISSAO: TDateField
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryPESQUISA_ORCAMENTOORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryPESQUISA_ORCAMENTOORC_DT_FATURAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_FATURAMENTO'
      Origin = 'ORC_DT_FATURAMENTO'
    end
    object fdqryPESQUISA_ORCAMENTOORC_VALOR_TOTAL: TBCDField
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_VALOR_TROCO: TBCDField
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_VALOR_PAGO: TBCDField
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryPESQUISA_ORCAMENTOORC_CLIENTE: TIntegerField
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryPESQUISA_ORCAMENTOORC_ECF: TIntegerField
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryPESQUISA_ORCAMENTOORC_FECHAMENTO_CAIXA: TIntegerField
      FieldName = 'ORC_FECHAMENTO_CAIXA'
      Origin = 'ORC_FECHAMENTO_CAIXA'
    end
    object fdqryPESQUISA_ORCAMENTOORC_VALOR_COMISSAO: TBCDField
      FieldName = 'ORC_VALOR_COMISSAO'
      Origin = 'ORC_VALOR_COMISSAO'
      Precision = 18
    end
    object fdqryPESQUISA_ORCAMENTOORC_PERC_COMISSAO: TBCDField
      FieldName = 'ORC_PERC_COMISSAO'
      Origin = 'ORC_PERC_COMISSAO'
      Precision = 18
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOORC_TIPO_MOVIMENTO: TStringField
      FieldName = 'ORC_TIPO_MOVIMENTO'
      Origin = 'ORC_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_ORCAMENTOCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryPESQUISA_ORCAMENTOCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_ORCAMENTOCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryPESQUISA_ORCAMENTOCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryPESQUISA_ORCAMENTOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_ORCAMENTOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_ORCAMENTOCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryPESQUISA_ORCAMENTOCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_ORCAMENTOECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryPESQUISA_ORCAMENTOUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_ORCAMENTOCOM_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_ORCAMENTOCOM_NOME_DESC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryPESQUISA_ORCAMENTOVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPESQUISA_ORCAMENTOORC_MESA: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryPESQUISA_ORCAMENTOORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryPESQUISA_ORCAMENTOORC_STATUS_DELIVERY: TStringField
      FieldName = 'ORC_STATUS_DELIVERY'
      Origin = 'ORC_STATUS_DELIVERY'
      Size = 1
    end
    object fdqryPESQUISA_ORCAMENTOCOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_ORCAMENTOORC_TIPO_ENTREGA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_TIPO_ENTREGA'
      Origin = 'ORC_TIPO_ENTREGA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryPESQUISA_ORCAMENTOORC_TIPO_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'ORC_TIPO_VENDA'
      Origin = 'ORC_TIPO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_ORCAMENTONF_DATA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_ORCAMENTONFE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPESQUISA_ORCAMENTONFE_FORMA_DESC_EMISSAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_FORMA_DESC_EMISSAO'
      Origin = 'NFE_FORMA_DESC_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryPESQUISA_ORCAMENTOORC_NOTA_FISCAL: TIntegerField
      FieldName = 'ORC_NOTA_FISCAL'
      Origin = 'ORC_NOTA_FISCAL'
    end
    object fdqryPESQUISA_ORCAMENTONFE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
  end
  object fdqryLISTA_DADOS_FISCAIS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '  tb_orcamento_item.orci_sequencial,'
      '  tb_orcamento_item.orci_produto_digitado,'
      '  tb_produto.prd_id,'
      '  tb_produto.prd_descricao,'
      '  tb_produto.prd_ncm,'
      '  tb_produto_tributo.prdt_icms_csosn,'
      '  tb_produto_tributo.prdt_cest,'
      '  tb_ncm.ncm_status'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_co' +
        'digo)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   and '
      '      ((coalesce(tb_produto_tributo.prdt_icms_csosn, '#39#39') = '#39#39')'
      '   or'
      '      (coalesce(tb_produto.prd_ncm, '#39#39') = '#39#39')'
      '   or'
      '      (tb_ncm.ncm_status = '#39'I'#39'))'
      '   and'
      '      (coalesce(tb_produto_tributo.prdt_icms_csosn, '#39'0'#39') <> 500)'
      '   )'
      'union all'
      'select '
      '  tb_orcamento_item.orci_sequencial,'
      '  tb_orcamento_item.orci_produto_digitado,'
      '  tb_produto.prd_id,'
      '  tb_produto.prd_descricao,'
      '  tb_produto.prd_ncm,'
      '  tb_produto_tributo.prdt_icms_csosn,'
      '  tb_produto_tributo.prdt_cest,'
      '  tb_ncm.ncm_status'
      'from tb_orcamento_item'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_co' +
        'digo)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   and '
      '      ((coalesce(tb_produto_tributo.prdt_icms_csosn, '#39#39') = '#39#39')'
      '   or'
      '      (coalesce(tb_produto_tributo.prdt_cest, '#39#39') = '#39#39')'
      '   or'
      '      (coalesce(tb_produto.prd_ncm, '#39#39') = '#39#39')'
      '   or'
      '      (tb_ncm.ncm_status = '#39'I'#39'))'
      '   and'
      '      (coalesce(tb_produto_tributo.prdt_icms_csosn, '#39'0'#39') = 500)'
      '   )')
    Left = 374
    Top = 698
    ParamData = <
      item
        Name = 'ORCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_DADOS_FISCAISORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_DADOS_FISCAISORCI_PRODUTO_DIGITADO: TStringField
      FieldName = 'ORCI_PRODUTO_DIGITADO'
      Origin = 'ORCI_PRODUTO_DIGITADO'
    end
    object fdqryLISTA_DADOS_FISCAISPRD_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_DADOS_FISCAISPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_DADOS_FISCAISPRD_NCM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryLISTA_DADOS_FISCAISPRDT_ICMS_CSOSN: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_ICMS_CSOSN'
      Origin = 'PRDT_ICMS_CSOSN'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_DADOS_FISCAISPRDT_CEST: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDT_CEST'
      Origin = 'PRDT_CEST'
      ProviderFlags = []
      ReadOnly = True
      Size = 7
    end
    object fdqryLISTA_DADOS_FISCAISNCM_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NCM_STATUS'
      Origin = 'NCM_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsLISTA_DADOS_FISCAIS: TDataSource
    DataSet = fdqryLISTA_DADOS_FISCAIS
    Left = 374
    Top = 746
  end
  object fdqryLISTA_PLATAFORMA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select *'
      'from tb_delivery'
      'where '
      '    (tb_delivery.del_empresa = :del_empresa)'
      '  and'
      '    (tb_delivery.del_status <> '#39'I'#39')'
      'order by tb_delivery.del_nome')
    Left = 689
    Top = 746
    ParamData = <
      item
        Name = 'DEL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PLATAFORMADEL_EMPRESA: TIntegerField
      FieldName = 'DEL_EMPRESA'
      Origin = 'DEL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PLATAFORMADEL_ID: TIntegerField
      FieldName = 'DEL_ID'
      Origin = 'DEL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PLATAFORMADEL_NOME: TStringField
      FieldName = 'DEL_NOME'
      Origin = 'DEL_NOME'
      Size = 100
    end
    object fdqryLISTA_PLATAFORMADEL_IMAGEM: TStringField
      FieldName = 'DEL_IMAGEM'
      Origin = 'DEL_IMAGEM'
      Size = 255
    end
    object fdqryLISTA_PLATAFORMADEL_STATUS: TStringField
      FieldName = 'DEL_STATUS'
      Origin = 'DEL_STATUS'
      Size = 1
    end
    object fdqryLISTA_PLATAFORMADEL_TIPO: TStringField
      FieldName = 'DEL_TIPO'
      Origin = 'DEL_TIPO'
      Size = 1
    end
    object fdqryLISTA_PLATAFORMADEL_DESCONTO_ACRESCIMO: TBCDField
      FieldName = 'DEL_DESCONTO_ACRESCIMO'
      Origin = 'DEL_DESCONTO_ACRESCIMO'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_PLATAFORMA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PLATAFORMA
    Left = 689
    Top = 795
  end
  object fdqryLISTA_REC_ABERTO: TFDQuery
    OnCalcFields = fdqryLISTA_REC_ABERTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_recebimento.rec_selecionado,'
      '    tb_recebimento.rec_id,'
      '    tb_recebimento.rec_empresa,'
      '    tb_recebimento.rec_tipo,'
      '    tb_recebimento.rec_status,'
      '    tb_recebimento.rec_dt_emissao,'
      '    tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_documento,'
      '    tb_recebimento.rec_valor,'
      
        '    coalesce(tb_recebimento.rec_cobrar_juros, '#39'N'#39') as rec_cobrar' +
        '_juros,'
      '    tb_recebimento.rec_multa,'
      '    tb_recebimento.rec_valor_multa,'
      '    tb_recebimento.rec_valor_desconto,'
      '    tb_recebimento.rec_valor_acrescimo,'
      '    tb_recebimento.rec_dias_carencia,'
      
        '    cast(tb_recebimento.rec_observacao as varchar(1000)) as rec_' +
        'observacao,'
      '    (coalesce(tb_recebimento.rec_valor, 0) - '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0)'
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0)'
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0)'
      '     /* + coalesce(tb_recebimento.rec_valor_juros, 0) */'
      '    ) as VALOR_DOCUMENTO,'
      
        '    (select coalesce(valor_aberto, 0) from sp_recebimento_aberto' +
        '(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_date' +
        ')) as VALOR_ABERTO,'
      
        '    ((select coalesce(valor_juros, 0) from sp_rec_juros_aberto(t' +
        'b_recebimento.rec_empresa, tb_recebimento.rec_id, current_date))' +
        ') as VALOR_JUROS,'
      
        '    (current_date - (select(DATA) from SP_PROXIMO_DIA_UTIL(tb_re' +
        'cebimento.rec_dt_vencimento))) as DIAS_ATRASO,    '
      '    (coalesce(tb_recebimento.rec_valor, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0)'
      
        '     + coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and cu' +
        'rrent_date > tb_recebimento.rec_dt_vencimento,'
      '                    tb_recebimento.rec_valor_multa +'
      
        '                    (select coalesce(valor_juros, 0) from sp_rec' +
        '_juros_aberto(tb_recebimento.rec_empresa, tb_recebimento.rec_id,' +
        ' current_date)), 0), 0)'
      '    ) as VALOR_TOTAL,'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)) ' +
        'as JUROS_ABERTO,'
      ''
      
        '    ((select coalesce(valor_aberto, 0) from sp_recebimento_abert' +
        'o(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_dat' +
        'e)) -'
      
        '    coalesce(iif(tb_recebimento.rec_cobrar_juros = '#39'S'#39' and curre' +
        'nt_date > tb_recebimento.rec_dt_vencimento,'
      '    tb_recebimento.rec_valor_multa +'
      
        '    (select coalesce(valor_juros, 0) from sp_rec_juros_aberto(tb' +
        '_recebimento.rec_empresa, tb_recebimento.rec_id, current_date)),' +
        ' 0), 0)) as VALOR_DOC_ABERTO,'
      
        '    ((select coalesce(valor_aberto, 0) from sp_recebimento_abert' +
        'o(tb_recebimento.rec_empresa, tb_recebimento.rec_id, current_dat' +
        'e))'
      '     - coalesce(tb_recebimento.rec_valor_desc_cartao, 0) '
      '     - coalesce(tb_recebimento.rec_valor_desconto, 0) '
      '     + coalesce(tb_recebimento.rec_valor_acrescimo, 0)'
      '    ) VALOR_DOC_TOTAL'
      'from tb_recebimento'
      '   where'
      '   ('
      '      (tb_recebimento.rec_empresa = :rec_empresa)'
      '   and '
      '      ((tb_recebimento.rec_status = '#39'AB'#39') or'
      '       (tb_recebimento.rec_status = '#39'PB'#39') or'
      '       (tb_recebimento.rec_status = '#39'PC'#39') or'
      '       (tb_recebimento.rec_status = '#39'BL'#39'))'
      '   and '
      '      (tb_recebimento.rec_cliente = :rec_cliente)   '
      '   )'
      'order by tb_recebimento.rec_dt_vencimento ')
    Left = 529
    Top = 553
    ParamData = <
      item
        Name = 'REC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'REC_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_REC_ABERTOREC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REC_ID'
      Origin = 'REC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ABERTOREC_EMPRESA: TIntegerField
      FieldName = 'REC_EMPRESA'
      Origin = 'REC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_REC_ABERTOREC_TIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'REC_TIPO'
      Origin = 'REC_TIPO'
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'REC_STATUS'
      Origin = 'REC_STATUS'
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'REC_DT_EMISSAO'
      Origin = 'REC_DT_EMISSAO'
    end
    object fdqryLISTA_REC_ABERTOREC_DT_VENCIMENTO: TDateField
      DisplayLabel = 'Dt. Vencto'
      FieldName = 'REC_DT_VENCIMENTO'
      Origin = 'REC_DT_VENCIMENTO'
    end
    object fdqryLISTA_REC_ABERTOREC_DOCUMENTO: TStringField
      DisplayLabel = 'Documento'
      FieldName = 'REC_DOCUMENTO'
      Origin = 'REC_DOCUMENTO'
    end
    object fdqryLISTA_REC_ABERTOVALOR_DOCUMENTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_DOCUMENTO'
      Origin = 'VALOR_DOCUMENTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor Aberto'
      FieldName = 'VALOR_ABERTO'
      Origin = 'VALOR_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_JUROS: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Juros Aberto'
      FieldName = 'VALOR_JUROS'
      Origin = 'VALOR_JUROS'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS: TStringField
      DisplayLabel = 'C. Juros'
      FieldName = 'REC_COBRAR_JUROS'
      Origin = 'REC_COBRAR_JUROS'
      Size = 1
    end
    object fdqryLISTA_REC_ABERTODIAS_ATRASO: TIntegerField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Atraso'
      FieldName = 'DIAS_ATRASO'
      Origin = 'DIAS_ATRASO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO: TCurrencyField
      DisplayLabel = 'Valor Total'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DOCUMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO: TCurrencyField
      DisplayLabel = 'Valor Aberto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_ABERTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR: TBCDField
      DisplayLabel = 'Valor Doc.'
      FieldName = 'REC_VALOR'
      Origin = 'REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOFC_REC_VALOR: TCurrencyField
      DisplayLabel = 'Valor Doc.'
      FieldKind = fkInternalCalc
      FieldName = 'FC_REC_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryLISTA_REC_ABERTOREC_SELECIONADO: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'REC_SELECIONADO'
      Origin = 'REC_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_REC_ABERTOREC_MULTA: TBCDField
      FieldName = 'REC_MULTA'
      Origin = 'REC_MULTA'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_MULTA: TBCDField
      FieldName = 'REC_VALOR_MULTA'
      Origin = 'REC_VALOR_MULTA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_DESCONTO: TBCDField
      FieldName = 'REC_VALOR_DESCONTO'
      Origin = 'REC_VALOR_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_VALOR_ACRESCIMO: TBCDField
      FieldName = 'REC_VALOR_ACRESCIMO'
      Origin = 'REC_VALOR_ACRESCIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOREC_DIAS_CARENCIA: TIntegerField
      FieldName = 'REC_DIAS_CARENCIA'
      Origin = 'REC_DIAS_CARENCIA'
    end
    object fdqryLISTA_REC_ABERTOREC_OBSERVACAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REC_OBSERVACAO'
      Origin = 'REC_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1000
    end
    object fdqryLISTA_REC_ABERTOVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOJUROS_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'JUROS_ABERTO'
      Origin = 'JUROS_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOC_ABERTO'
      Origin = 'VALOR_DOC_ABERTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_REC_ABERTOVALOR_DOC_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_DOC_TOTAL'
      Origin = 'VALOR_DOC_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_REC_ABERTO: TDataSource
    DataSet = fdqryLISTA_REC_ABERTO
    Left = 529
    Top = 601
  end
  object fdqryLISTA_PRC_LICITACAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select'
      '   tb_prc_lic.prpl_empresa,'
      '   tb_prc_lic.prpl_id,'
      '   tb_prc_lic.prpl_produto,'
      '   tb_prc_lic.prpl_cliente,'
      '   tb_prc_lic.prpl_preco_venda,'
      '   tb_prc_lic.prpl_data_inicio,'
      '   tb_prc_lic.prpl_data_termino,'
      '   tb_prc_lic.prpl_identificacao,'
      '   tb_produto.prd_descricao'
      'from tb_prod_preco_licitacao tb_prc_lic'
      
        '   left outer join tb_produto on (tb_prc_lic.prpl_empresa = tb_p' +
        'roduto.prd_empresa) and (tb_prc_lic.prpl_produto = tb_produto.pr' +
        'd_id)'
      'where                                              '
      '      (tb_prc_lic.prpl_empresa = :prpl_empresa)'
      '   and                                             '
      '      (tb_prc_lic.prpl_cliente = :prpl_cliente)'
      '   and                                             '
      '      (tb_prc_lic.prpl_produto = :prpl_produto)'
      '   and                                             '
      '      (tb_prc_lic.prpl_data_termino >= current_date)'
      ''
      'order by tb_prc_lic.prpl_id')
    Left = 529
    Top = 648
    ParamData = <
      item
        Name = 'PRPL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRPL_CLIENTE'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'PRPL_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRC_LICITACAOPRPL_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PRPL_EMPRESA'
      Origin = 'PRPL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRC_LICITACAOPRPL_ID: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'PRPL_ID'
      Origin = 'PRPL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRC_LICITACAOPRPL_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'PRPL_PRODUTO'
      Origin = 'PRPL_PRODUTO'
      Required = True
    end
    object fdqryLISTA_PRC_LICITACAOPRPL_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'PRPL_CLIENTE'
      Origin = 'PRPL_CLIENTE'
      Required = True
    end
    object fdqryLISTA_PRC_LICITACAOPRPL_PRECO_VENDA: TBCDField
      DisplayLabel = 'Pre'#231'o Venda'
      FieldName = 'PRPL_PRECO_VENDA'
      Origin = 'PRPL_PRECO_VENDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_PRC_LICITACAOPRPL_DATA_INICIO: TDateField
      DisplayLabel = 'Data In'#237'cio'
      FieldName = 'PRPL_DATA_INICIO'
      Origin = 'PRPL_DATA_INICIO'
    end
    object fdqryLISTA_PRC_LICITACAOPRPL_DATA_TERMINO: TDateField
      DisplayLabel = 'Data T'#233'rmino'
      FieldName = 'PRPL_DATA_TERMINO'
      Origin = 'PRPL_DATA_TERMINO'
    end
    object fdqryLISTA_PRC_LICITACAOPRPL_IDENTIFICACAO: TStringField
      DisplayLabel = 'Identifica'#231#227'o'
      FieldName = 'PRPL_IDENTIFICACAO'
      Origin = 'PRPL_IDENTIFICACAO'
      Size = 30
    end
    object fdqryLISTA_PRC_LICITACAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
  end
  object dsLISTA_PRC_LICITACAO: TDataSource
    DataSet = fdqryLISTA_PRC_LICITACAO
    Left = 529
    Top = 698
  end
  object fdqryTB_BORDERO_REC: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_bordero_recebimento.bdr_empresa,'
      '    tb_bordero_recebimento.bdr_id,'
      '    tb_bordero_recebimento.bdr_cliente,'
      '    tb_bordero_recebimento.bdr_dt_lancamento,'
      '    tb_bordero_recebimento.bdr_dt_emissao,'
      '    tb_bordero_recebimento.bdr_quantidade_cheque,'
      '    tb_bordero_recebimento.bdr_valor_cheque,'
      '    tb_bordero_recebimento.bdr_quantidade_recebimento,'
      '    tb_bordero_recebimento.bdr_valor_recebimento,'
      '    tb_bordero_recebimento.bdr_quantidade_credito,'
      '    tb_bordero_recebimento.bdr_valor_credito,'
      '    tb_bordero_recebimento.bdr_quantidade_juros,'
      '    tb_bordero_recebimento.bdr_valor_juros,'
      '    tb_bordero_recebimento.bdr_valor_recebido_dinheiro,'
      '    tb_bordero_recebimento.bdr_valor_recebido_cartao,'
      '    tb_bordero_recebimento.bdr_valor_mov_bancaria,'
      '    tb_bordero_recebimento.bdr_valor_recebido_total,'
      '    tb_bordero_recebimento.bdr_valor_total_receber,'
      '    tb_bordero_recebimento.bdr_usuario,'
      '    tb_bordero_recebimento.bdr_gera_credito,'
      '    tb_bordero_recebimento.bdr_status,'
      '    tb_bordero_recebimento.bdr_caixa,'
      '    tb_bordero_recebimento.bdr_conta,'
      '    tb_bordero_recebimento.bdr_ecf'
      'from tb_bordero_recebimento'
      'where '
      '   ('
      '      (tb_bordero_recebimento.bdr_empresa = :bdr_empresa)'
      '   and'
      '      (tb_bordero_recebimento.bdr_id = :bdr_id)'
      '   )')
    Left = 529
    Top = 746
    ParamData = <
      item
        Name = 'BDR_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'BDR_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_BORDERO_RECBDR_EMPRESA: TIntegerField
      FieldName = 'BDR_EMPRESA'
      Origin = 'BDR_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RECBDR_ID: TIntegerField
      FieldName = 'BDR_ID'
      Origin = 'BDR_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_BORDERO_RECBDR_CLIENTE: TIntegerField
      FieldName = 'BDR_CLIENTE'
      Origin = 'BDR_CLIENTE'
    end
    object fdqryTB_BORDERO_RECBDR_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'BDR_DT_LANCAMENTO'
      Origin = 'BDR_DT_LANCAMENTO'
    end
    object fdqryTB_BORDERO_RECBDR_DT_EMISSAO: TDateField
      FieldName = 'BDR_DT_EMISSAO'
      Origin = 'BDR_DT_EMISSAO'
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_CHEQUE: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CHEQUE'
      Origin = 'BDR_QUANTIDADE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_CHEQUE: TBCDField
      FieldName = 'BDR_VALOR_CHEQUE'
      Origin = 'BDR_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_RECEBIMENTO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_RECEBIMENTO'
      Origin = 'BDR_QUANTIDADE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIMENTO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIMENTO'
      Origin = 'BDR_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_CREDITO: TIntegerField
      FieldName = 'BDR_QUANTIDADE_CREDITO'
      Origin = 'BDR_QUANTIDADE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_CREDITO: TBCDField
      FieldName = 'BDR_VALOR_CREDITO'
      Origin = 'BDR_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_QUANTIDADE_JUROS: TIntegerField
      FieldName = 'BDR_QUANTIDADE_JUROS'
      Origin = 'BDR_QUANTIDADE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_JUROS: TBCDField
      FieldName = 'BDR_VALOR_JUROS'
      Origin = 'BDR_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_USUARIO: TIntegerField
      FieldName = 'BDR_USUARIO'
      Origin = 'BDR_USUARIO'
    end
    object fdqryTB_BORDERO_RECBDR_STATUS: TStringField
      FieldName = 'BDR_STATUS'
      Origin = 'BDR_STATUS'
      Required = True
      Size = 1
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_CARTAO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_CARTAO'
      Origin = 'BDR_VALOR_RECEBIDO_CARTAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_DINHEIRO: TBCDField
      FieldName = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      Origin = 'BDR_VALOR_RECEBIDO_DINHEIRO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_RECEBIDO_TOTAL: TBCDField
      DisplayLabel = 'Total Recebido'
      FieldName = 'BDR_VALOR_RECEBIDO_TOTAL'
      Origin = 'BDR_VALOR_RECEBIDO_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_TOTAL_RECEBER: TBCDField
      FieldName = 'BDR_VALOR_TOTAL_RECEBER'
      Origin = 'BDR_VALOR_TOTAL_RECEBER'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECFC_QTDE_RECEBIMENTO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_RECEBIMENTO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_RECEBIMENTO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_RECEBIMENTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_CREDITO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CREDITO'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_CREDITO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CREDITO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_JUROS: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_JUROS'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_JUROS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_QTDE_CHEQUE: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'FC_QTDE_CHEQUE'
      DisplayFormat = ',0'
      EditFormat = ',0'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_VALOR_CHEQUE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_VALOR_CHEQUE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_RECEBIDO: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_DIFERENCA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_DIFERENCA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_RECEBER: TFloatField
      FieldKind = fkCalculated
      FieldName = 'FC_TOTAL_RECEBER'
      Calculated = True
    end
    object fdqryTB_BORDERO_RECBDR_GERA_CREDITO: TStringField
      DisplayLabel = 'Gera Cr'#233'dito'
      FieldName = 'BDR_GERA_CREDITO'
      Origin = 'BDR_GERA_CREDITO'
      Size = 1
    end
    object fdqryTB_BORDERO_RECBDR_VALOR_MOV_BANCARIA: TBCDField
      FieldName = 'BDR_VALOR_MOV_BANCARIA'
      Origin = 'BDR_VALOR_MOV_BANCARIA'
      Precision = 18
      Size = 2
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MOV_BANCARIA: TCurrencyField
      DisplayLabel = 'Mov. Banc'#225'ria'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MOV_BANCARIA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECBDR_CAIXA: TIntegerField
      DisplayLabel = 'Caixa'
      FieldName = 'BDR_CAIXA'
      Origin = 'BDR_CAIXA'
    end
    object fdqryTB_BORDERO_RECBDR_CONTA: TIntegerField
      DisplayLabel = 'Conta'
      FieldName = 'BDR_CONTA'
      Origin = 'BDR_CONTA'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MULTA_REC: TCurrencyField
      DisplayLabel = 'Multa Recebida'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MULTA_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_MORA_JUROS: TCurrencyField
      DisplayLabel = 'Mora Juros'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_MORA_JUROS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_TOTAL_DESCONTO: TCurrencyField
      DisplayLabel = 'Valor Desconto'
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_DESCONTO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_JUROS_REC: TCurrencyField
      DisplayLabel = 'Valor Juros REce'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_JUROS_REC'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECFC_VALOR_DESCONTO_CONCEDIDO: TCurrencyField
      DisplayLabel = 'Desconto Concedido'
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_DESCONTO_CONCEDIDO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
    end
    object fdqryTB_BORDERO_RECBDR_ECF: TIntegerField
      FieldName = 'BDR_ECF'
      Origin = 'BDR_ECF'
    end
  end
  object dsTB_BORDERO_REC: TDataSource
    DataSet = fdqryTB_BORDERO_REC
    Left = 529
    Top = 795
  end
  object frxdbCozinhaCapa: TfrxDBDataset
    UserName = 'frxDBDtsCozinhaCapa'
    CloseDataSource = False
    FieldAliases.Strings = (
      'COZ_SETOR=COZ_SETOR'
      'COZ_MESA=COZ_MESA'
      'COZ_COMANDA=COZ_COMANDA'
      'COZ_PEDIDO=COZ_PEDIDO'
      'COZ_VENDEDOR=COZ_VENDEDOR'
      'COZ_NOME_VENDEDOR=COZ_NOME_VENDEDOR'
      'COZ_TOTAL=COZ_TOTAL'
      'COZ_DATA=COZ_DATA')
    DataSet = fdmCozinhaCapa
    BCDToCurrency = False
    DataSetOptions = []
    Left = 859
    Top = 746
  end
  object frxdbCozinhaItens: TfrxDBDataset
    UserName = 'frxDBDtsCozinhaItens'
    CloseDataSource = False
    FieldAliases.Strings = (
      'COZ_ITEM_SEQ=COZ_ITEM_SEQ'
      'COZ_ITEM_PROD=COZ_ITEM_PROD'
      'COZ_ITEM_DESC=COZ_ITEM_DESC'
      'COZ_ITEM_UNIT=COZ_ITEM_UNIT'
      'COZ_ITEM_QTD=COZ_ITEM_QTD'
      'COZ_ITEM_TOTAL=COZ_ITEM_TOTAL'
      'COZ_ITEM_OBS=COZ_ITEM_OBS')
    DataSet = fdmCozinhaItens
    BCDToCurrency = False
    DataSetOptions = []
    Left = 859
    Top = 795
  end
  object frxdbCozinhaComplemento: TfrxDBDataset
    UserName = 'frxDBDtsCozinhaComplemento'
    CloseDataSource = False
    FieldAliases.Strings = (
      'COZ_COMP_ITEM=COZ_COMP_ITEM'
      'COZ_COMP_SEQ=COZ_COMP_SEQ'
      'COZ_COMP_DESC=COZ_COMP_DESC')
    DataSet = fdmCozinhaComplemento
    BCDToCurrency = False
    DataSetOptions = []
    Left = 859
    Top = 840
  end
  object frxTicketCozinha: TfrxReport
    Tag = 1
    Version = '2023.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 45393.620176134300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      ''
      'begin'
      '          '
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 1059
    Top = 840
    Datasets = <
      item
        DataSet = frxdbCozinhaCapa
        DataSetName = 'frxDBDtsCozinhaCapa'
      end
      item
        DataSet = frxdbCozinhaComplemento
        DataSetName = 'frxDBDtsCozinhaComplemento'
      end
      item
        DataSet = frxdbCozinhaItens
        DataSetName = 'frxDBDtsCozinhaItens'
      end>
    Variables = <
      item
        Name = ' Variaveis Externas'
        Value = Null
      end
      item
        Name = 'vEmpresa'
        Value = Null
      end
      item
        Name = 'vMostraRestante'
        Value = Null
      end
      item
        Name = 'vValorRestante'
        Value = Null
      end
      item
        Name = 'vMostraVendedor'
        Value = Null
      end
      item
        Name = 'vDadosEmpresa'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketCozinha: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -8
      Font.Name = 'Arial'
      Font.Style = []
      PaperWidth = 72.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      Frame.Typ = []
      EndlessHeight = True
      MirrorMode = []
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 31.529228940000000000
        Top = 185.196970000000000000
        Width = 260.787570000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          AllowVectorExport = True
          Width = 260.787570000000000000
          Height = 31.529228940000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 17.737541580000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000699470000000000
          Width = 257.763830790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          AllowVectorExport = True
          Left = 73.921259840000000000
          Top = 17.737541580000000000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          AllowVectorExport = True
          Left = 114.631578950000000000
          Top = 17.737541580000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'UN.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          AllowVectorExport = True
          Left = 139.526315790000000000
          Top = 17.737541580000000000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 17.737541580000000000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 28.346424960000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Width = 258.897630470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Setor: [frxDBDtsCozinhaCapa."COZ_SETOR"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 31.370078740000000000
        Top = 260.787570000000000000
        Width = 260.787570000000000000
        DataSet = frxdbCozinhaItens
        DataSetName = 'frxDBDtsCozinhaItens'
        RowCount = 0
        object Memo16: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 17.763779530000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 0.934006840000000000
          Width = 257.763830790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          AllowVectorExport = True
          Left = 73.921259840000000000
          Top = 17.763779530000000000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          AllowVectorExport = True
          Left = 114.631578950000000000
          Top = 17.763779530000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_UNIDADE"] X')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          AllowVectorExport = True
          Left = 139.526315790000000000
          Top = 17.763779530000000000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          AllowVectorExport = True
          Left = 196.388276690000000000
          Top = 17.763779530000000000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 52.157480310000000000
        Top = 71.811070000000000000
        Width = 260.787570000000000000
        object mmCliente: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 2.619665710000000000
          Width = 141.732200470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'COMANDA: [frxDBDtsCozinhaCapa."COZ_COMANDA"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 148.322929840000000000
          Top = 0.729900710000000000
          Width = 111.495960470000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Ped.: [frxDBDtsCozinhaCapa."COZ_PEDIDO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 18.677180000000000000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            
              'VENDEDOR: [frxDBDtsCozinhaCapa."COZ_VENDEDOR"] - [frxDBDtsCozinh' +
              'aCapa."COZ_NOME_VENDEDOR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 0.921259840000000000
          Top = 35.574830000000000000
          Width = 258.897630470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'DATA: [frxDBDtsCozinhaCapa."COZ_DATA"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 18.897650000000000000
        Top = 313.700990000000000000
        Width = 260.787570000000000000
        DataSet = frxdbCozinhaComplemento
        DataSetName = 'frxDBDtsCozinhaComplemento'
        Filter = 
          '<frxDBDtsCozinhaItens."COZ_ITEM_SEQ"> = <frxDBDtsCozinhaCompleme' +
          'nto."COZ_COMP_ITEM">'
        RowCount = 0
        object frxDBDtsCozinhaComplementoCOZ_COMP_DESC: TfrxMemoView
          AllowVectorExport = True
          Top = 0.755905510000000000
          Width = 260.787570000000000000
          Height = 15.118110240000000000
          DataField = 'COZ_COMP_DESC'
          DataSet = frxdbCozinhaComplemento
          DataSetName = 'frxDBDtsCozinhaComplemento'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsCozinhaComplemento."COZ_COMP_DESC"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Top = 238.110390000000000000
        Width = 260.787570000000000000
        Condition = 'frxDBDtsCozinhaItens."COZ_ITEM_SEQ"'
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 260.787570000000000000
        object frxDBDtsCozinhaItensCOZ_ITEM_OBS: TfrxMemoView
          AllowVectorExport = True
          Top = 0.755905510000000000
          Width = 260.787570000000000000
          Height = 18.897650000000000000
          DataField = 'COZ_ITEM_OBS'
          DataSet = frxdbCozinhaItens
          DataSetName = 'frxDBDtsCozinhaItens'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxDBDtsCozinhaItens."COZ_ITEM_OBS"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 28.346456690000000000
        Top = 400.630180000000000000
        Width = 260.787570000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Width = 77.480190470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Total: ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 87.850449840000000000
          Width = 171.968440470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCozinhaCapa."COZ_TOTAL"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdmCozinhaCapa: TFDMemTable
    Active = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 1058
    Top = 698
    object fdqryCozinhaCapaCOZ_SETOR: TStringField
      FieldName = 'COZ_SETOR'
      Size = 100
    end
    object fdqryCozinhaCapaCOZ_MESA: TIntegerField
      FieldName = 'COZ_MESA'
    end
    object fdqryCozinhaCapaCOZ_COMANDA: TIntegerField
      FieldName = 'COZ_COMANDA'
    end
    object fdqryCozinhaCapaCOZ_PEDIDO: TIntegerField
      FieldName = 'COZ_PEDIDO'
    end
    object fdqryCozinhaCapaCOZ_VENDEDOR: TIntegerField
      FieldName = 'COZ_VENDEDOR'
    end
    object fdqryCozinhaCapaCOZ_NOME_VENDEDOR: TStringField
      FieldName = 'COZ_NOME_VENDEDOR'
      Size = 100
    end
    object fdqryCozinhaCapaCOZ_TOTAL: TCurrencyField
      FieldName = 'COZ_TOTAL'
    end
    object fdqryCozinhaCapaCOZ_DATA: TDateField
      FieldName = 'COZ_DATA'
    end
  end
  object fdmCozinhaItens: TFDMemTable
    Active = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 1058
    Top = 746
    object fdqryCozinhaItensCOZ_ITEM_SEQ: TIntegerField
      FieldName = 'COZ_ITEM_SEQ'
    end
    object fdqryCozinhaItensCOZ_ITEM_PROD: TIntegerField
      FieldName = 'COZ_ITEM_PROD'
    end
    object fdqryCozinhaItensCOZ_ITEM_DESC: TStringField
      FieldName = 'COZ_ITEM_DESC'
      Size = 255
    end
    object fdqryCozinhaItensCOZ_ITEM_UNIT: TCurrencyField
      FieldName = 'COZ_ITEM_UNIT'
    end
    object fdqryCozinhaItensCOZ_ITEM_QTD: TCurrencyField
      FieldName = 'COZ_ITEM_QTD'
    end
    object fdqryCozinhaItensCOZ_ITEM_TOTAL: TCurrencyField
      FieldName = 'COZ_ITEM_TOTAL'
    end
    object fdqryCozinhaItensCOZ_ITEM_OBS: TStringField
      FieldName = 'COZ_ITEM_OBS'
      Size = 500
    end
  end
  object fdmCozinhaComplemento: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 1058
    Top = 795
    object fdqryCozinhaComplementoCOZ_COMP_ITEM: TIntegerField
      FieldName = 'COZ_COMP_ITEM'
    end
    object fdqryCozinhaComplementoCOZ_COMP_SEQ: TIntegerField
      FieldName = 'COZ_COMP_SEQ'
    end
    object fdqryCozinhaComplementoCOZ_COMP_DESC: TStringField
      FieldName = 'COZ_COMP_DESC'
      Size = 100
    end
  end
  object frxdbDBDtsComplemento: TfrxDBDataset
    UserName = 'frxDBDtsComplemento'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OCOM_DESCRICAO=OCOM_DESCRICAO'
      'OCOM_SEQUENCIAL=OCOM_SEQUENCIAL'
      'OCOM_PRODUTO=OCOM_PRODUTO')
    DataSet = fdqryIMP_ORC_COMPL_FAST
    BCDToCurrency = False
    DataSetOptions = []
    Left = 64
    Top = 553
  end
  object fdqryIMP_ORC_COMPL_FAST: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      
        '    lpad(tb_orcamento_complemento.ocom_sequencial, 3, '#39'0'#39') as oc' +
        'om_sequencial,'
      '    tb_orcamento_complemento.ocom_produto,'
      
        '    case tb_orcamento_complemento.ocom_status when '#39'A'#39' then '#39'ADI' +
        'CIONAR -> '#39' || tb_complemento.com_descricao'
      
        '                                              when '#39'R'#39' then '#39'RET' +
        'IRAR   -> '#39' || tb_complemento.com_descricao'
      '    end as ocom_descricao'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento_complemento on (tb_orcamento_com' +
        'plemento.ocom_empresa = tb_orcamento_item.orci_empresa) and'
      
        '                                               (tb_orcamento_com' +
        'plemento.ocom_orcamento = tb_orcamento_item.orci_orcamento)'
      
        '   left outer join tb_complemento on (tb_orcamento_complemento.o' +
        'com_empresa = tb_complemento.com_empresa) and'
      
        '                                     (tb_orcamento_complemento.o' +
        'com_complemento = tb_complemento.com_id)'
      
        '   left outer join tb_produto on (tb_orcamento_complemento.ocom_' +
        'empresa = tb_produto.prd_empresa) and'
      
        '                                 (tb_orcamento_complemento.ocom_' +
        'produto = tb_produto.prd_id)'
      ''
      'where'
      '   ('
      '      (tb_orcamento_item.orci_empresa = :ocom_empresa)'
      '    and'
      '      (tb_orcamento_item.orci_orcamento = :ocom_orcamento)'
      '   )'
      'group by 1,2,3'
      'order by 2, 1, 3'
      '')
    Left = 206
    Top = 406
    ParamData = <
      item
        Name = 'OCOM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'OCOM_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryIMP_ORC_COMPL_FASTOCOM_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OCOM_DESCRICAO'
      Origin = 'OCOM_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 113
    end
    object fdqryIMP_ORC_COMPL_FASTOCOM_SEQUENCIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'OCOM_SEQUENCIAL'
      Origin = 'OCOM_SEQUENCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryIMP_ORC_COMPL_FASTOCOM_PRODUTO: TIntegerField
      FieldName = 'OCOM_PRODUTO'
      Origin = 'OCOM_PRODUTO'
    end
  end
  object fdqryORCAMENTO_SEL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.orc_empresa,'
      '    tb_orcamento.orc_selecionar_nfce,'
      '    tb_orcamento.orc_id,'
      '    tb_orcamento.orc_nr_nf,'
      '    tb_orcamento.orc_nr_itens,'
      '    tb_orcamento.orc_status,'
      '    tb_nota_fiscal.nf_status,    '
      '    tb_nota_fiscal.nf_numero,'
      '    tb_nota_fiscal.nf_id,'
      '    tb_nota_fiscal.nf_serie,'
      '    tb_orcamento.orc_desconto_valor,'
      '    tb_orcamento.orc_indicador_desconto,'
      '    tb_orcamento.orc_acrescimo_valor,'
      '    tb_orcamento.orc_indicador_acrescimo,'
      '    tb_orcamento.orc_valor_parcelado,'
      '    tb_orcamento.orc_nr_parcelas,'
      '    tb_orcamento.orc_valor_parcela,'
      '    tb_orcamento.orc_observacao,'
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_vendedor,'
      '    tb_orcamento.orc_dt_emissao,'
      '    tb_orcamento.orc_dt_lancamento,'
      '    tb_orcamento.orc_dt_faturamento,'
      '    tb_orcamento.orc_valor_total,'
      '    tb_orcamento.orc_valor_troco,'
      '    tb_orcamento.orc_valor_pago,'
      '    tb_orcamento.orc_usuario,'
      '    tb_orcamento.orc_cliente,'
      '    tb_orcamento.orc_ecf,'
      '    tb_orcamento.orc_fechamento_caixa,    '
      '    tb_orcamento.orc_valor_comissao,   '
      '    tb_orcamento.orc_perc_comissao,   '
      '    tb_orcamento.orc_tipo_movimento,'
      
        '    case tb_orcamento.orc_cliente_avulso when '#39'S'#39' then tb_orcame' +
        'nto.orc_cliente_nome'
      
        '                                                  else tb_client' +
        'e.cli_rsocial_nome'
      '    end as cli_rsocial_nome,'
      '    tb_cliente.cli_cnpj_cpf,'
      '    tb_cliente.cli_endereco,'
      '    tb_cliente.cli_numero,'
      '    tb_cliente.cli_bairro,'
      '    tb_cliente.cli_complemento,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla,'
      '    tb_cliente.cli_cep,'
      '    tb_cliente.cli_telefone,'
      '    tb_ecf.ecf_descricao,'
      '    tb_usuario.usu_nome,'
      '    tb_comissionado.com_id,'
      '    tb_comissionado.com_nome_desc,'
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_r' +
        'social_nome) as vdr_fantasia_apelido,'
      '    tb_orcamento.orc_mesa,'
      '    tb_orcamento.orc_comanda,'
      '    tb_orcamento.orc_status_delivery,'
      '    tb_colaborador.col_apelido,'
      '    case tb_orcamento.orc_tipo_entrega when '#39'E'#39' then '#39'ENTREGA'#39
      '                                       when '#39'R'#39' then '#39'RETIRADA'#39
      '                                       else '#39'INDEFINIDO'#39
      '    end as orc_tipo_entrega,'
      '    case tb_orcamento.orc_tipo_venda when '#39'D'#39' then '#39'DELIVERY'#39
      '                                     else '#39'NORMAL'#39
      '    end as orc_tipo_venda,'
      '    tb_nota_fiscal.nf_dt_emissao,'
      '    tb_nota_fiscal.nf_data_saida,'
      '    tb_nota_fiscal.nf_hora_saida,'
      '    tb_nota_fiscal.nf_modelo, '
      '    tb_nota_fiscal_nfe.nfe_forma_emissao,'
      
        '    case when tb_nota_fiscal_nfe.nfe_forma_emissao = 1 then '#39'NOR' +
        'MAL'#39
      
        '         when tb_nota_fiscal_nfe.nfe_forma_emissao = 9 then '#39'OFF' +
        '-LINE'#39
      '    end as nfe_forma_desc_emissao,'
      '    tb_orcamento.orc_nota_fiscal,'
      '    tb_nota_fiscal_nfe.nfe_msg_retorno,'
      '    tb_cliente.cli_trabalho_endereco,'
      '    tb_cliente.cli_trabalho_numero,'
      '    tb_cliente.cli_trabalho_complemento,'
      '    tb_cliente.cli_trabalho_bairro,'
      '    tb_cliente.cli_trabalho_cep,'
      '    tb_cliente.cli_trabalho_razao,'
      '    tb_cliente.cli_trabalho_telefone,'
      '    tb_cliente.cli_trabalho_cidade,'
      '    tb_cliente.cli_trabalho_uf,'
      '    tb_orcamento.orc_usu_cancelou,'
      '    tb_orcamento.orc_usu_dt_cancelado,'
      
        '    (select vforma_pgto from sp_lista_pgto_pre_venda(tb_orcament' +
        'o.orc_empresa, tb_orcamento.orc_id)) as orc_lista_pgto,'
      '    case when tb_orcamento.orc_tipo_venda = '#39'N'#39' then '#39'NAO'#39
      '         when tb_orcamento.orc_tipo_venda = '#39'D'#39' then '#39'NAO'#39
      '         else '#39'SIM'#39
      '    end as orc_devolvido'
      'from tb_orcamento'
      
        '   left outer join tb_ecf on (tb_orcamento.orc_empresa = tb_ecf.' +
        'ecf_empresa) and (tb_orcamento.orc_ecf = tb_ecf.ecf_id)'
      
        '   left outer join tb_cliente on (tb_orcamento.orc_empresa = tb_' +
        'cliente.cli_empresa) and (tb_orcamento.orc_cliente = tb_cliente.' +
        'cli_id)'
      
        '   left outer join tb_usuario on (tb_orcamento.orc_usuario = tb_' +
        'usuario.usu_id)'
      
        '   left outer join tb_vendedor on (tb_orcamento.orc_empresa = tb' +
        '_vendedor.vdr_empresa) and (tb_orcamento.orc_vendedor = tb_vende' +
        'dor.vdr_id)'
      
        '   left outer join tb_comissionado on (tb_orcamento.orc_empresa ' +
        '= tb_comissionado.com_empresa) and (tb_orcamento.orc_comissionad' +
        'o = tb_comissionado.com_id)'
      
        '   left outer join tb_colaborador on (tb_orcamento.orc_empresa =' +
        ' tb_colaborador.col_empresa) and (tb_orcamento.orc_entregador = ' +
        'tb_colaborador.col_id)'
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      
        '   left outer join tb_nota_fiscal on (tb_nota_fiscal.nf_empresa ' +
        '= tb_orcamento.orc_empresa) and (tb_nota_fiscal.nf_id = tb_orcam' +
        'ento.orc_nota_fiscal) and (tb_nota_fiscal.nf_status <> '#39'C'#39')'
      
        '   left outer join tb_nota_fiscal_nfe on (tb_nota_fiscal.nf_empr' +
        'esa = tb_nota_fiscal_nfe.nfe_empresa) and (tb_nota_fiscal.nf_id ' +
        '= tb_nota_fiscal_nfe.nfe_notafiscal)'
      'where '
      '   ('
      '      (tb_orcamento.orc_empresa = :orc_empresa)'
      '   and '
      '      (tb_orcamento.orc_dt_emissao = :orc_dt_emissao)'
      '   and '
      '      (tb_orcamento.orc_ecf = :orc_ecf)'
      '   and'
      '      ((tb_nota_fiscal.nf_status <> '#39'C'#39')'
      '   and'
      '      (tb_nota_fiscal.nf_status <> '#39'T'#39')'
      '   and'
      '      (tb_nota_fiscal.nf_status <> '#39'E'#39'))'
      '   )'
      'order by tb_orcamento.orc_id desc'
      ''
      '')
    Left = 206
    Top = 504
    ParamData = <
      item
        Name = 'ORC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORC_DT_EMISSAO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'ORC_ECF'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryORCAMENTO_SELORC_EMPRESA: TIntegerField
      FieldName = 'ORC_EMPRESA'
      Origin = 'ORC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryORCAMENTO_SELORC_SELECIONAR_NFCE: TStringField
      DisplayLabel = 'Sel.'
      FieldName = 'ORC_SELECIONAR_NFCE'
      Origin = 'ORC_SELECIONAR_NFCE'
      Size = 1
    end
    object fdqryORCAMENTO_SELORC_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'ORC_ID'
      Origin = 'ORC_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryORCAMENTO_SELORC_NR_ITENS: TBCDField
      DisplayLabel = 'Qtde itens'
      FieldName = 'ORC_NR_ITENS'
      Origin = 'ORC_NR_ITENS'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_DESCONTO_VALOR: TBCDField
      DisplayLabel = 'Valor Desconto'
      FieldName = 'ORC_DESCONTO_VALOR'
      Origin = 'ORC_DESCONTO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_INDICADOR_DESCONTO: TStringField
      DisplayLabel = 'Indicador Desconto'
      FieldName = 'ORC_INDICADOR_DESCONTO'
      Origin = 'ORC_INDICADOR_DESCONTO'
      Size = 1
    end
    object fdqryORCAMENTO_SELORC_ACRESCIMO_VALOR: TBCDField
      DisplayLabel = 'Valor Acr'#233'scimo'
      FieldName = 'ORC_ACRESCIMO_VALOR'
      Origin = 'ORC_ACRESCIMO_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_INDICADOR_ACRESCIMO: TStringField
      FieldName = 'ORC_INDICADOR_ACRESCIMO'
      Origin = 'ORC_INDICADOR_ACRESCIMO'
      Size = 1
    end
    object fdqryORCAMENTO_SELORC_VALOR_PARCELADO: TBCDField
      FieldName = 'ORC_VALOR_PARCELADO'
      Origin = 'ORC_VALOR_PARCELADO'
      Precision = 18
      Size = 3
    end
    object fdqryORCAMENTO_SELORC_NR_PARCELAS: TIntegerField
      FieldName = 'ORC_NR_PARCELAS'
      Origin = 'ORC_NR_PARCELAS'
    end
    object fdqryORCAMENTO_SELORC_VALOR_PARCELA: TBCDField
      FieldName = 'ORC_VALOR_PARCELA'
      Origin = 'ORC_VALOR_PARCELA'
      Precision = 18
      Size = 3
    end
    object fdqryORCAMENTO_SELORC_OBSERVACAO: TStringField
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      Size = 100
    end
    object fdqryORCAMENTO_SELORC_SUB_TOTAL: TBCDField
      DisplayLabel = 'Sub Total'
      FieldName = 'ORC_SUB_TOTAL'
      Origin = 'ORC_SUB_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_VENDEDOR: TIntegerField
      FieldName = 'ORC_VENDEDOR'
      Origin = 'ORC_VENDEDOR'
    end
    object fdqryORCAMENTO_SELORC_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'ORC_DT_EMISSAO'
      Origin = 'ORC_DT_EMISSAO'
    end
    object fdqryORCAMENTO_SELORC_DT_LANCAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_LANCAMENTO'
      Origin = 'ORC_DT_LANCAMENTO'
    end
    object fdqryORCAMENTO_SELORC_DT_FATURAMENTO: TSQLTimeStampField
      DisplayLabel = 'Dt. Faturamento'
      FieldName = 'ORC_DT_FATURAMENTO'
      Origin = 'ORC_DT_FATURAMENTO'
    end
    object fdqryORCAMENTO_SELORC_VALOR_TOTAL: TBCDField
      DisplayLabel = 'Valor Total'
      FieldName = 'ORC_VALOR_TOTAL'
      Origin = 'ORC_VALOR_TOTAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_VALOR_TROCO: TBCDField
      DisplayLabel = 'Valor Troco'
      FieldName = 'ORC_VALOR_TROCO'
      Origin = 'ORC_VALOR_TROCO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_VALOR_PAGO: TBCDField
      DisplayLabel = 'Valor Pago'
      DisplayWidth = 19
      FieldName = 'ORC_VALOR_PAGO'
      Origin = 'ORC_VALOR_PAGO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_USUARIO: TIntegerField
      FieldName = 'ORC_USUARIO'
      Origin = 'ORC_USUARIO'
    end
    object fdqryORCAMENTO_SELORC_CLIENTE: TIntegerField
      DisplayLabel = 'Cliente'
      FieldName = 'ORC_CLIENTE'
      Origin = 'ORC_CLIENTE'
    end
    object fdqryORCAMENTO_SELCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social / Nome'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryORCAMENTO_SELORC_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'ORC_STATUS'
      Origin = 'ORC_STATUS'
      Size = 1
    end
    object fdqryORCAMENTO_SELORC_ECF: TIntegerField
      DisplayLabel = 'ECF'
      FieldName = 'ORC_ECF'
      Origin = 'ORC_ECF'
    end
    object fdqryORCAMENTO_SELECF_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Caixa'
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryORCAMENTO_SELUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryORCAMENTO_SELVDR_FANTASIA_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vendedor'
      FieldName = 'VDR_FANTASIA_APELIDO'
      Origin = 'VDR_FANTASIA_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryORCAMENTO_SELCOM_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COM_ID'
      Origin = 'COM_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELCOM_NOME_DESC: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'COM_NOME_DESC'
      Origin = 'COM_NOME_DESC'
      ProviderFlags = []
      ReadOnly = True
      Size = 60
    end
    object fdqryORCAMENTO_SELORC_FECHAMENTO_CAIXA: TIntegerField
      DisplayLabel = 'C'#243'd. Fechamento de Caixa.'
      FieldName = 'ORC_FECHAMENTO_CAIXA'
      Origin = 'ORC_FECHAMENTO_CAIXA'
    end
    object fdqryORCAMENTO_SELORC_TIPO_MOVIMENTO: TStringField
      DisplayLabel = 'Tipo de Movimento'
      FieldName = 'ORC_TIPO_MOVIMENTO'
      Origin = 'ORC_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryORCAMENTO_SELORC_VALOR_COMISSAO: TBCDField
      DisplayLabel = 'Valor Comiss'#227'o'
      FieldName = 'ORC_VALOR_COMISSAO'
      Origin = 'ORC_VALOR_COMISSAO'
      DisplayFormat = ',0.0000'
      Precision = 18
    end
    object fdqryORCAMENTO_SELORC_PERC_COMISSAO: TBCDField
      DisplayLabel = 'Percentual Comiss'#227'o'
      FieldName = 'ORC_PERC_COMISSAO'
      Origin = 'ORC_PERC_COMISSAO'
      DisplayFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_NR_NF: TIntegerField
      DisplayLabel = 'NF Consumidor'
      FieldName = 'ORC_NR_NF'
      Origin = 'ORC_NR_NF'
    end
    object fdqryORCAMENTO_SELCLI_CNPJ_CPF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = []
      ReadOnly = True
      Size = 14
    end
    object fdqryORCAMENTO_SELCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryORCAMENTO_SELCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryORCAMENTO_SELCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryORCAMENTO_SELCID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryORCAMENTO_SELEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryORCAMENTO_SELCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryORCAMENTO_SELCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELORC_MESA: TIntegerField
      FieldName = 'ORC_MESA'
      Origin = 'ORC_MESA'
    end
    object fdqryORCAMENTO_SELORC_COMANDA: TIntegerField
      FieldName = 'ORC_COMANDA'
      Origin = 'ORC_COMANDA'
    end
    object fdqryORCAMENTO_SELCOL_APELIDO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Entregador'
      FieldName = 'COL_APELIDO'
      Origin = 'COL_APELIDO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryORCAMENTO_SELORC_TIPO_ENTREGA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Entrega'
      DisplayWidth = 10
      FieldName = 'ORC_TIPO_ENTREGA'
      Origin = 'ORC_TIPO_ENTREGA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 10
    end
    object fdqryORCAMENTO_SELORC_STATUS_DELIVERY: TStringField
      Alignment = taCenter
      DisplayLabel = 'Status Delivery'
      FieldName = 'ORC_STATUS_DELIVERY'
      Origin = 'ORC_STATUS_DELIVERY'
      Size = 1
    end
    object fdqryORCAMENTO_SELORC_TIPO_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Venda'
      FieldName = 'ORC_TIPO_VENDA'
      Origin = 'ORC_TIPO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryORCAMENTO_SELNF_NUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_NUMERO'
      Origin = 'NF_NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELNF_DATA_SAIDA: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DATA_SAIDA'
      Origin = 'NF_DATA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELNFE_FORMA_EMISSAO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NFE_FORMA_EMISSAO'
      Origin = 'NFE_FORMA_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELNFE_FORMA_DESC_EMISSAO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Forma Emiss'#227'o'
      FieldName = 'NFE_FORMA_DESC_EMISSAO'
      Origin = 'NFE_FORMA_DESC_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 8
    end
    object fdqryORCAMENTO_SELORC_NOTA_FISCAL: TIntegerField
      FieldName = 'ORC_NOTA_FISCAL'
      Origin = 'ORC_NOTA_FISCAL'
    end
    object fdqryORCAMENTO_SELNF_ID: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NF_ID'
      Origin = 'NF_ID'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELNF_SERIE: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NF_SERIE'
      Origin = 'NF_SERIE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELNFE_MSG_RETORNO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NFE_MSG_RETORNO'
      Origin = 'NFE_MSG_RETORNO'
      ProviderFlags = []
      ReadOnly = True
      Size = 200
    end
    object fdqryORCAMENTO_SELNF_HORA_SAIDA: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'NF_HORA_SAIDA'
      Origin = 'NF_HORA_SAIDA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELNF_MODELO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'NF_MODELO'
      Origin = 'NF_MODELO'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryORCAMENTO_SELNF_DT_EMISSAO: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'NF_DT_EMISSAO'
      Origin = 'NF_DT_EMISSAO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELCLI_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_COMPLEMENTO'
      Origin = 'CLI_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_ENDERECO'
      Origin = 'CLI_TRABALHO_ENDERECO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_NUMERO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_NUMERO'
      Origin = 'CLI_TRABALHO_NUMERO'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_COMPLEMENTO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_COMPLEMENTO'
      Origin = 'CLI_TRABALHO_COMPLEMENTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_BAIRRO'
      Origin = 'CLI_TRABALHO_BAIRRO'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_CEP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_CEP'
      Origin = 'CLI_TRABALHO_CEP'
      ProviderFlags = []
      ReadOnly = True
      Size = 10
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_RAZAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_RAZAO'
      Origin = 'CLI_TRABALHO_RAZAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_TELEFONE'
      Origin = 'CLI_TRABALHO_TELEFONE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_CIDADE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_CIDADE'
      Origin = 'CLI_TRABALHO_CIDADE'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryORCAMENTO_SELCLI_TRABALHO_UF: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_TRABALHO_UF'
      Origin = 'CLI_TRABALHO_UF'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryORCAMENTO_SELORC_USU_CANCELOU: TStringField
      DisplayLabel = 'Cancelado por'
      FieldName = 'ORC_USU_CANCELOU'
      Origin = 'ORC_USU_CANCELOU'
      Size = 100
    end
    object fdqryORCAMENTO_SELORC_USU_DT_CANCELADO: TSQLTimeStampField
      DisplayLabel = 'Dt. Cancelado'
      FieldName = 'ORC_USU_DT_CANCELADO'
      Origin = 'ORC_USU_DT_CANCELADO'
    end
    object fdqryORCAMENTO_SELORC_LISTA_PGTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Lista Pagamento(s)'
      DisplayWidth = 100
      FieldName = 'ORC_LISTA_PGTO'
      Origin = 'ORC_LISTA_PGTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 255
    end
    object fdqryORCAMENTO_SELORC_DEVOLVIDO: TStringField
      Alignment = taCenter
      AutoGenerateValue = arDefault
      DisplayLabel = 'Devolu'#231#227'o'
      FieldName = 'ORC_DEVOLVIDO'
      Origin = 'ORC_DEVOLVIDO'
      ProviderFlags = []
      ReadOnly = True
      FixedChar = True
      Size = 3
    end
    object fdqryORCAMENTO_SELNF_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Retorno'
      FieldName = 'NF_STATUS'
      Origin = 'NF_STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object dsORCAMENTO_SEL: TDataSource
    DataSet = fdqryORCAMENTO_SEL
    Left = 206
    Top = 553
  end
end
