object DMOrcamento: TDMOrcamento
  OldCreateOrder = False
  Height = 889
  Width = 1196
  object fdtrnsOrcamento: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 27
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
      '    tb_orcamento.orc_placa,'
      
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
    object fdqryLISTA_ORCAMENTOORC_PLACA: TStringField
      DisplayLabel = 'Placa'
      FieldName = 'ORC_PLACA'
      Origin = 'ORC_PLACA'
      Size = 8
    end
  end
  object fdqryTB_ORCAMENTO: TFDQuery
    OnCalcFields = fdqryTB_ORCAMENTOCalcFields
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select '
      '    tb_orcamento.*'
      'from tb_orcamento'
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
    end
    object fdqryTB_ORCAMENTOFC_VALOR_TROCO: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_VALOR_TROCO'
      DisplayFormat = ',0.00'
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
    object fdqryTB_ORCAMENTOORC_TOTAL_BRINDE: TBCDField
      FieldName = 'ORC_TOTAL_BRINDE'
      Origin = 'ORC_TOTAL_BRINDE'
      Precision = 18
      Size = 2
    end
    object fdqryTB_ORCAMENTOFC_TOTAL_BRINDE: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'FC_TOTAL_BRINDE'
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
    AutoEdit = False
    DataSet = fdqryLISTA_ORCAMENTO_ITEM
    Left = 379
    Top = 312
  end
  object fdqryLISTA_ORCAMENTO_ITEM: TFDQuery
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
      '    tb_orcamento_item.orci_valor_unitario_produto,'
      '    tb_orcamento_item.orci_status,'
      '    tb_orcamento_item.orci_sub_total,'
      '    tb_orcamento_item.orci_valor_total,'
      '    tb_orcamento_item.orci_indicador_desconto,'
      '    tb_orcamento_item.orci_indicador_acrescimo,'
      '    tb_orcamento_item.orci_valor_desconto,'
      '    tb_orcamento_item.orci_valor_acrescimo,'
      '    (tb_produto_tributo.prdt_icms_cst) as orci_tributacao,'
      '    (tb_produto_tributo.prdt_icms_aliq) as orci_aliquota,'
      '    tb_orcamento_item.orci_produto_digitado,'
      '    tb_orcamento_item.orci_grade,'
      '    tb_orcamento_item.orci_importar,'
      '    tb_orcamento_item.orci_desconto_rateado,'
      '    tb_orcamento_item.orci_acrescimo_rateado,'
      '    tb_orcamento_item.orci_comissao,'
      '    tb_orcamento_item.orci_fator_conversao,'
      '    tb_orcamento_item.orci_qtde_conversao,'
      '    tb_orcamento_item.orci_impresso,'
      '    tb_orcamento_item.orci_vendedor,'
      '    tb_orcamento_item.orci_status_controle,'
      
        '    coalesce(tb_orcamento_item.orci_qtde_estoque, tb_orcamento_i' +
        'tem.orci_quantidade) as orci_qtde_estoque,'
      
        '    case when tb_orcamento_item.orci_identificacao > 0 then (tb_' +
        'produto.prd_descricao || '#39' '#39' || tb_ppl.prpl_identificacao)'
      
        '                                                       else  tb_' +
        'produto.prd_descricao'
      '    end as prd_descricao,'
      '    tb_produto.prd_comissao_perc,'
      '    case tb_produto.prd_calcula_comissao '
      '         when '#39'S'#39' then '#39'SIM'#39
      '         when '#39'N'#39' then '#39'N'#195'O'#39
      '    end as prd_calcula_comissao,'
      '    tb_produto.prd_aplica_desconto,'
      '    tb_produto.prd_foto,    '
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_utilizar_grade,'
      '    tb_produto_tributo.prdt_icms_csosn,'
      '    tb_grade.gra_descricao,'
      '    tb_pgi.prdgi_descricao,'
      '    tb_modo_preparado.mdp_descricao,'
      '    tb_ncm.ncm_status,'
      '    tb_produto.prd_referencia,'
      
        '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras from t' +
        'b_prod_codigo_barras'
      
        '        where (tb_prod_codigo_barras.prdc_empresa = :orci_empres' +
        'a)'
      
        '           and (tb_prod_codigo_barras.prdc_produto = tb_orcament' +
        'o_item.orci_produto)'
      '           and (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')'
      '     ) as prd_cod_barras'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      
        '   left outer join tb_produto on (tb_orcamento_item.orci_empresa' +
        ' = tb_produto.prd_empresa) and (tb_orcamento_item.orci_produto =' +
        ' tb_produto.prd_id)'
      
        '   left outer join tb_produto_tributo on (tb_produto.prd_empresa' +
        ' = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_' +
        'produto_tributo.prdt_produto)'
      
        '   left outer join tb_grade on (tb_orcamento_item.orci_empresa =' +
        ' tb_grade.gra_empresa) and (tb_orcamento_item.orci_grade = tb_gr' +
        'ade.gra_id)'
      
        '   left outer join tb_produto_grade_identificacao tb_pgi on (tb_' +
        'orcamento_item.orci_empresa = tb_pgi.prdgi_empresa) and'
      
        '                                                            (tb_' +
        'orcamento_item.orci_produto = tb_pgi.prdgi_produto) and'
      
        '                                                            (tb_' +
        'orcamento_item.orci_grade = tb_pgi.prdgi_grade) and'
      
        '                                                            (tb_' +
        'orcamento_item.orci_grade_ident = tb_pgi.prdgi_sequencia)'
      
        '   left outer join tb_produto_modo_preparo tb_pmp on (tb_orcamen' +
        'to_item.orci_empresa = tb_pmp.prmp_empresa) and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_produto = tb_pmp.prmp_produto) and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_modo_preparo = tb_pmp.prmp_modo_preparo)'
      
        '   left outer join tb_modo_preparado on (tb_orcamento_item.orci_' +
        'empresa = tb_modo_preparado.mdp_empresa) and'
      
        '                                        (tb_pmp.prmp_modo_prepar' +
        'o = tb_modo_preparado.mdp_id)'
      ''
      
        '   left outer join tb_ncm on (tb_produto.prd_ncm = tb_ncm.ncm_co' +
        'digo)'
      
        '   left outer join tb_prod_preco_licitacao tb_ppl on (tb_orcamen' +
        'to_item.orci_empresa = tb_ppl.prpl_empresa) and'
      
        '                                                     (tb_orcamen' +
        'to.orc_cliente = tb_ppl.prpl_cliente) and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_produto = tb_ppl.prpl_produto) and'
      
        '                                                     (tb_orcamen' +
        'to_item.orci_identificacao = tb_ppl.prpl_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :orci_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   )'
      'order by tb_orcamento_item.orci_sequencial desc')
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
    object fdqryLISTA_ORCAMENTO_ITEMPRD_REFERENCIA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_REFERENCIA'
      Origin = 'PRD_REFERENCIA'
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
      'select first 1000 '
      '    tb_produto.prd_empresa,'
      '    tb_produto.prd_status,'
      '    tb_produto.prd_id,'
      '    tb_produto.prd_grupo,'
      '    tb_produto.prd_utilizar_grade,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      
        '    (case when (:Tabela_preco = '#39'A'#39') then Cast(Round((tb_produto' +
        '.prd_preco_venda + (tb_produto.prd_preco_venda * (Cast(:Tabela_V' +
        'alor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))'
      
        '          when (:Tabela_preco = '#39'D'#39') then Cast(Round((tb_produto' +
        '.prd_preco_venda - (tb_produto.prd_preco_venda * (Cast(:Tabela_V' +
        'alor as Numeric(15,2)) / 100))), 4) as Numeric(15,4))'
      
        '          when ((:Tabela_preco = '#39'A'#39') or (:Tabela_preco = '#39'D'#39') a' +
        'nd (tb_produto.prd_especial = '#39'S'#39')) then tb_produto.prd_preco_ve' +
        'nda_varejo'
      '          else Cast(tb_produto.prd_preco_venda as Numeric(15,4))'
      '    end) as prd_preco_venda,'
      '    case tb_produto.prd_controla_estoque when '#39'N'#39' then 0    '
      
        '                                         else coalesce(tb_produt' +
        'o.prd_estoque, 0)'
      '    end as estoque_produto,                          '
      '    case tb_produto.prd_controla_estoque when '#39'N'#39' then 0    '
      
        '                                         else coalesce(tb_produt' +
        'o.prd_estoque_nf, 0)'
      '    end as estoque_produto_nf,'
      '    (select first 1 tb_prod_codigo_barras.prdc_cod_barras '
      '     from tb_prod_codigo_barras   '
      '     where '
      
        '     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)        ' +
        '          '
      '     and '
      '     (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id)'
      '     and '
      
        '    (tb_prod_codigo_barras.prdc_principal =  '#39'S'#39')) as prd_cod_ba' +
        'rras'
      'from tb_produto'
      'where'
      '  (tb_produto.prd_empresa = :prd_empresa)'
      ' and '
      '  (tb_produto.prd_status <> '#39'I'#39')  '
      'order by tb_produto.prd_descricao')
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
      
        ' select                                                         ' +
        '                           '
      
        '    tb_cliente.cli_empresa,                                     ' +
        '                           '
      
        '    tb_cliente.cli_id,                                          ' +
        '                           '
      
        '    tb_cliente.cli_tipo_pessoa,                                 ' +
        '                           '
      
        '    tb_cliente.cli_rsocial_nome,                                ' +
        '                           '
      
        '    tb_cliente.cli_fantasia_apelido,                            ' +
        '                           '
      
        '    tb_cliente.cli_cnpj_cpf,                                    ' +
        '                           '
      
        '    tb_cliente.cli_ie_rg,                                       ' +
        '                           '
      
        '    tb_cliente.cli_endereco,                                    ' +
        '                           '
      
        '    tb_cliente.cli_complemento,                                 ' +
        '                           '
      
        '    tb_cliente.cli_numero,                                      ' +
        '                           '
      
        '    tb_cliente.cli_bairro,                                      ' +
        '                           '
      
        '    tb_cliente.cli_cidade,                                      ' +
        '                           '
      
        '    tb_cidade.cid_nome,                                         ' +
        '                           '
      
        '    tb_cliente.cli_cep,                                         ' +
        '                           '
      
        '    tb_estado.est_sigla,                                        ' +
        '                           '
      
        '    tb_cliente.cli_telefone,                                    ' +
        '                           '
      
        '    tb_cliente.cli_celular,                                     ' +
        '                           '
      
        '    tb_cliente.cli_observacao,                                  ' +
        '                           '
      
        '    tb_cliente.cli_comprador_autorizado_1,                      ' +
        '                           '
      
        '    tb_cliente.cli_comprador_autorizado_2,                      ' +
        '                           '
      
        '    tb_cliente.cli_tel_comp_autorizado_1,                       ' +
        '                           '
      
        '    tb_cliente.cli_tel_comp_autorizado_2,                       ' +
        '                           '
      
        '    tb_cliente.cli_limite_credito,                              ' +
        '                           '
      
        '    tb_cliente.cli_status,                                      ' +
        '                           '
      
        '    tb_cliente.cli_vendedor,                                    ' +
        '                           '
      
        '    tb_cliente.cli_supervisor,                                  ' +
        '                           '
      
        '    tb_cliente.cli_tabela_preco,                                ' +
        '                           '
      
        '    coalesce(tb_vendedor.vdr_fantasia_apelido, tb_vendedor.vdr_f' +
        'antasia_apelido) as vdr_fantasia_apelido,     '
      '    tb_veiculo.vei_placa'
      
        ' from tb_cliente                                                ' +
        '                           '
      
        '   left outer join tb_vendedor on (tb_cliente.cli_empresa = tb_v' +
        'endedor.vdr_empresa) and (tb_cliente.cli_vendedor = tb_vendedor.' +
        'vdr_id) '
      
        '   left outer join tb_cidade on (tb_cliente.cli_cidade = tb_cida' +
        'de.cid_id) '
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id) '
      
        '   left outer join tb_cliente_veiculo on (tb_cliente.cli_empresa' +
        ' = tb_cliente_veiculo.cliv_empresa) and (tb_cliente.cli_id = tb_' +
        'cliente_veiculo.cliv_cliente)'
      
        '   left outer join tb_veiculo on (tb_cliente_veiculo.cliv_empres' +
        'a = tb_veiculo.vei_empresa) and (tb_cliente_veiculo.cliv_veiculo' +
        ' = tb_veiculo.vei_id)'
      
        ' where                                                          ' +
        '                            '
      
        '   (                                                            ' +
        '                            '
      
        '      (tb_cliente.cli_empresa = :cli_empresa)                   ' +
        '                            '
      
        '   and                                                          ' +
        '                            '
      
        '      (tb_cliente.cli_status = '#39'A'#39' )                            ' +
        '                          '
      ''
      
        '   )                                                            ' +
        '                            '
      
        ' order by tb_cliente.cli_rsocial_nome                           ' +
        '                             ')
    Left = 529
    Top = 264
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
      '    tb_orcamento_parcela.orcp_plano_contas'
      'from tb_orcamento_parcela'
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
  object rdprtTICKET: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Visualiza'#231#227'o de Venda - PDV'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Ticket Or'#231'amento'
    TitulodoRelatorio = 'Ticket Venda'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Bobina
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=MODELO'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 1
    TamanhoQteColunas = 56
    TamanhoQteLPP = Oito
    NumerodeCopias = 1
    FonteTamanhoPadrao = S20cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprtTICKETNewPage
    Left = 376
    Top = 17
  end
  object fdqryIMP_ORCAMENTO: TFDQuery
    Active = True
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
      '    tb_orcamento.orc_sub_total,'
      '    tb_orcamento.orc_total_brinde,'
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
      '    tb_orcamento.orc_placa,'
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
      '    ) as orc_valor_credito,'
      
        '    case when coalesce(tb_orcamento.orc_observacao, '#39#39') = '#39#39' the' +
        'n '#39'MODELO: '#39' || tb_veiculo.vei_descricao'
      
        '                                                             els' +
        'e '#39'MODELO: '#39' || coalesce(tb_veiculo.vei_descricao, '#39#39') || '#39' // '#39 +
        ' || tb_orcamento.orc_observacao'
      '    end as orc_observacao'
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
      
        '   left outer join tb_veiculo on (tb_orcamento.orc_empresa = tb_' +
        'veiculo.vei_empresa) and (tb_orcamento.orc_placa = tb_veiculo.ve' +
        'i_placa)'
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
    object fdqryIMP_ORCAMENTOORC_PLACA: TStringField
      FieldName = 'ORC_PLACA'
      Origin = 'ORC_PLACA'
      Size = 8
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
    object fdqryIMP_ORCAMENTOORC_OBSERVACAO: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 255
      FieldName = 'ORC_OBSERVACAO'
      Origin = 'ORC_OBSERVACAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 212
    end
    object fdqryIMP_ORCAMENTOORC_TOTAL_BRINDE: TBCDField
      FieldName = 'ORC_TOTAL_BRINDE'
      Origin = 'ORC_TOTAL_BRINDE'
      Precision = 18
      Size = 2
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
      
        '      ((tb_recebimento.rec_status = '#39'AB'#39') or (tb_recebimento.rec' +
        '_status = '#39'PB'#39'))'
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
  object rdprtA4: TRDprint
    ImpressoraPersonalizada.NomeImpressora = 'Modelo Personalizado - (Epson)'
    ImpressoraPersonalizada.AvancaOitavos = '27 48'
    ImpressoraPersonalizada.AvancaSextos = '27 50'
    ImpressoraPersonalizada.SaltoPagina = '12'
    ImpressoraPersonalizada.TamanhoPagina = '27 67 66'
    ImpressoraPersonalizada.Negrito = '27 69'
    ImpressoraPersonalizada.Italico = '27 52'
    ImpressoraPersonalizada.Sublinhado = '27 45 49'
    ImpressoraPersonalizada.Expandido = '27 14'
    ImpressoraPersonalizada.Normal10 = '18 27 80'
    ImpressoraPersonalizada.Comprimir12 = '18 27 77'
    ImpressoraPersonalizada.Comprimir17 = '27 80 27 15'
    ImpressoraPersonalizada.Comprimir20 = '27 77 27 15'
    ImpressoraPersonalizada.Reset = '27 80 18 20 27 53 27 70 27 45 48'
    ImpressoraPersonalizada.Inicializar = '27 64'
    OpcoesPreview.PaginaZebrada = True
    OpcoesPreview.Remalina = False
    OpcoesPreview.CaptionPreview = 'Visualiza'#231#227'o de Venda - Or'#231'amento'
    OpcoesPreview.PreviewZoom = -1
    OpcoesPreview.CorPapelPreview = clWhite
    OpcoesPreview.CorLetraPreview = clBlack
    OpcoesPreview.Preview = True
    OpcoesPreview.BotaoSetup = Ativo
    OpcoesPreview.BotaoImprimir = Ativo
    OpcoesPreview.BotaoGravar = Ativo
    OpcoesPreview.BotaoLer = Ativo
    OpcoesPreview.BotaoProcurar = Ativo
    OpcoesPreview.BotaoPDF = Ativo
    OpcoesPreview.BotaoEMAIL = Ativo
    Margens.Left = 10
    Margens.Right = 10
    Margens.Top = 10
    Margens.Bottom = 10
    Autor = Deltress
    RegistroUsuario.NomeRegistro = 'PARMASOFT LTDA'
    RegistroUsuario.SerieProduto = 'SITE-0216/02017'
    RegistroUsuario.AutorizacaoKey = '5HU0-11WS-U4HH-XZSX-FGI3'
    About = 'RDprint 6.0 - Registrado'
    Acentuacao = Transliterate
    CaptionSetup = 'Ticket Or'#231'amento'
    TitulodoRelatorio = 'Or'#231'amento'
    UsaGerenciadorImpr = True
    CorForm = clBtnFace
    CorFonte = clBlack
    Impressora = Epson
    Mapeamento.Strings = (
      '//--- Grafico Compativel com Windows/USB ---//'
      '//'
      'GRAFICO=GRAFICO'
      'HP=GRAFICO'
      'DESKJET=GRAFICO'
      'LASERJET=GRAFICO'
      'INKJET=GRAFICO'
      'STYLUS=GRAFICO'
      'EPL=GRAFICO'
      'USB=GRAFICO'
      '//'
      '//--- Linha Epson Matricial 9 e 24 agulhas ---//'
      '//'
      'EPSON=EPSON'
      'GENERIC=EPSON'
      'TEXT=EPSON'
      'LX-300=EPSON'
      'LX-810=EPSON'
      'FX-2170=EPSON'
      'FX-1170=EPSON'
      'LQ-1170=EPSON'
      'LQ-2170=EPSON'
      'OKIDATA=EPSON'
      '//'
      '//--- Rima e Emilia ---//'
      '//'
      'RIMA=RIMA'
      'EMILIA=RIMA'
      '//'
      '//--- Linha HP/Xerox padr'#227'o PCL ---//'
      '//'
      'PCL=HP'
      '//'
      '//--- Impressoras 40 Colunas ---//'
      '//'
      'DARUMA=MODELO'
      'SIGTRON=BOBINA'
      'SWEDA=BOBINA'
      'BEMATECH=BOBINA')
    MostrarProgresso = True
    TamanhoQteLinhas = 66
    TamanhoQteColunas = 96
    TamanhoQteLPP = Seis
    NumerodeCopias = 1
    FonteTamanhoPadrao = S12cpp
    FonteEstiloPadrao = []
    Orientacao = poPortrait
    FonteGrafica = sCourierNew
    ReduzParaCaber = True
    OnNewPage = rdprtA4NewPage
    Left = 632
    Top = 17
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
    Active = True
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
      
        '                                                 when '#39'TR'#39' then ' +
        #39'TROCA'#39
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
    Version = '5.3.16'
    DotMatrixReport = False
    EngineOptions.PrintIfEmpty = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 45974.389627500000000000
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
        DataSet = DMOrcamentoDescontos.frxDBOrcamentoBrinde
        DataSetName = 'frxDBDatasetBrinde'
      end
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
      end
      item
        Name = 'vUsuario'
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
      EndlessHeight = True
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 31.529228940000000000
        Top = 347.716760000000000000
        Width = 260.787570000000000000
        object Memo24: TfrxMemoView
          Align = baClient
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
          Left = 0.921259840000000000
          Top = 2.000699469999970000
          Width = 26.738551050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'SEQ.')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.737541580000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 29.364705900000000000
          Top = 2.000699469999970000
          Width = 227.527590790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 73.921259840000000000
          Top = 17.737541580000000000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 114.631578950000000000
          Top = 17.737541580000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'UN.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 139.526315790000000000
          Top = 17.737541580000000000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 196.388276690000000000
          Top = 17.737541580000000000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        Height = 31.370078740000000000
        Top = 400.630180000000000000
        Width = 260.787570000000000000
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
        RowCount = 0
        object Memo15: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.934006839999995000
          Width = 26.738551050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_SEQUENCIAL"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.763779530000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 29.364705900000000000
          Top = 0.934006839999995000
          Width = 227.527590790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 114.631578950000000000
          Top = 17.763779530000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_UNIDADE"] X')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 68.031508270000000000
        Top = 117.165430000000000000
        Width = 260.787570000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          Width = 260.787570000000000000
          Height = 68.031508270000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 0.921259840000000000
          Top = 16.564978700000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDtsCupom."ORC_NUMERO"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.517359650000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'DATA: [frxDBDtsCupom."ORC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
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
        object Memo22: TfrxMemoView
          Left = 0.921259840000000000
          Top = 49.133890000000000000
          Width = 451.653660470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'USU'#193'RIO : [vUsuario]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 79.370078740157500000
        Top = 453.543600000000000000
        Width = 260.787570000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          Width = 260.787570000000000000
          Height = 79.370078740157500000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 181.270156690000000000
          Top = 2.161002629999980000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_SUB_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.161002629999980000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'SUB-TOTAL (+):')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_DESCONTO_VALOR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          Left = 0.921259840000000000
          Top = 16.842494740000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DESCONTO (-):')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_ACRESCIMO_VALOR"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 0.921259840000000000
          Top = 31.526705260000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'ACR'#201'SCIMO (+):')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 181.270156690000000000
          Top = 61.474073680000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo33: TfrxMemoView
          Left = 0.921259840000000000
          Top = 61.474073680000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 181.348896850000000000
          Top = 46.354360000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_TOTAL_BRINDE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo10: TfrxMemoView
          Left = 1.000000000000000000
          Top = 46.354360000000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'BRINDE (-):')
          ParentFont = False
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        Height = 15.874015750000000000
        Top = 555.590910000000000000
        Width = 260.787570000000000000
        OnBeforePrint = 'PagamentosOnBeforePrint'
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
        RowCount = 0
        object Memo37: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo38: TfrxMemoView
          Left = 0.921259840000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
        Height = 31.748031496063000000
        Top = 650.079160000000000000
        Width = 260.787570000000000000
        object Memo51: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TROCO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 0.755905510000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmTituloRestante: TfrxMemoView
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
          Memo.UTF8W = (
            'D'#201'BITO DO CLIENTE:')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmValorRestante: TfrxMemoView
          Left = 181.270156690000000000
          Top = 15.094928100000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
        Height = 111.248608570000000000
        Top = 873.071430000000000000
        Width = 260.787570000000000000
        object Memo53: TfrxMemoView
          Left = 0.755905510000000000
          Top = 0.755905510000048000
          Width = 266.456690470000000000
          Height = 106.166634210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
        Height = 77.781777270000000000
        Top = 207.874150000000000000
        Width = 260.787570000000000000
        object mmCliente: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.619665709999992000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDtsCupom."ORC_CLIENTE"] - [frxDBDtsCupom."CLI_RSO' +
              'CIAL_NOME"]')
          ParentFont = False
        end
        object mmEndereco: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_ENDERECO"]')
          ParentFont = False
        end
        object mmEndBaiCid: TfrxMemoView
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
          Left = 210.653680000000000000
          Top = 30.823666230000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_NUMERO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 111.118110240000000000
        Top = 740.787880000000000000
        Visible = False
        Width = 260.787570000000000000
        object Memo1: TfrxMemoView
          Width = 266.456690470000000000
          Height = 106.166634210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 32.125984251968500000
        Top = 593.386210000000000000
        Width = 260.787570000000000000
        DataSet = DMOrcamentoDescontos.frxDBOrcamentoBrinde
        DataSetName = 'frxDBDatasetBrinde'
        RowCount = 0
        object Memo34: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.000000000000000000
          Width = 257.763830790000000000
          Height = 11.338582680000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = DMOrcamentoDescontos.frxDBOrcamentoBrinde
          DataSetName = 'frxDBDatasetBrinde'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetBrinde."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 73.921259840000000000
          Top = 17.829772690000000000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          DataField = 'TOTAL_BRINDES'
          DataSet = DMOrcamentoDescontos.frxDBOrcamentoBrinde
          DataSetName = 'frxDBDatasetBrinde'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetBrinde."TOTAL_BRINDES"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 197.246546850000000000
          Top = 18.829772690000000000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          DataField = 'VALOR_BRINDES'
          DataSet = DMOrcamentoDescontos.frxDBOrcamentoBrinde
          DataSetName = 'frxDBDatasetBrinde'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetBrinde."VALOR_BRINDES"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo11: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.829772690000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          DataField = 'ORCI_PRODUTO_DIGITADO'
          DataSet = DMOrcamentoDescontos.frxDBOrcamentoBrinde
          DataSetName = 'frxDBDatasetBrinde'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetBrinde."ORCI_PRODUTO_DIGITADO"]')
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
      'ORC_PLACA=ORC_PLACA'
      'ORC_VALOR_ABERTO=ORC_VALOR_ABERTO'
      'ORC_VALOR_CREDITO=ORC_VALOR_CREDITO'
      'ORC_OBSERVACAO=ORC_OBSERVACAO'
      'ORC_TOTAL_BRINDE=ORC_TOTAL_BRINDE')
    DataSet = fdqryIMP_ORCAMENTO
    BCDToCurrency = False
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
    Active = True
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
    Left = 379
    Top = 457
  end
  object frxPromissorias: TfrxReport
    Tag = 1
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Daruma DR800'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 42605.423572731500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 64
    Top = 217
    Datasets = <
      item
        DataSet = frxdbdtstParcelas
        DataSetName = 'frxDBDatasetParcelas'
      end
      item
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
      end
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
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vValorDocumento'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object ImpressaoTicketOrcamento: TfrxReportPage
      PaperWidth = 77.000000000000000000
      PaperHeight = 4161.000000000000000000
      PaperSize = 186
      LeftMargin = 2.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Bin = 257
      BinOtherPages = 257
      EndlessHeight = True
      ResetPageNumbers = True
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 177.915275240000000000
        Top = 272.000000000000000000
        Width = 275.905690000000000000
        object Memo20: TfrxMemoView
          Align = baClient
          Width = 275.905690000000000000
          Height = 177.915275240000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 1.904761900000000000
          Top = 3.974643809999975000
          Width = 270.236220470000000000
          Height = 28.818800000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '          RECONHECO A DIVIDA REPRESENTADA '
            'PELA VENDA DE NUMERO')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo1: TfrxMemoView
          Left = 1.904761900000000000
          Top = 69.076993809999970000
          Width = 270.236220470000000000
          Height = 79.519285260000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'ASS.: _______________________________________ '
            ''
            ''
            ''
            ''
            '.')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end>
        end
        object Memo15: TfrxMemoView
          Left = 1.904761900000000000
          Top = 30.234888549999990000
          Width = 164.409380470000000000
          Height = 17.007874020000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NO VALOR TOTAL A PRAZO DE')
          ParentFont = False
        end
        object frxDBDtsCupomORC_ID: TfrxMemoView
          Left = 140.380952380000000000
          Top = 15.785569790000010000
          Width = 128.504020000000000000
          Height = 17.007874020000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_ID"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 166.380952380000000000
          Top = 30.234888549999990000
          Width = 104.132034760000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2m'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[SUM(<frxDBDatasetParcelas."VALOR_DOCUMENTO">,MasterData1)]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 232.000000000000000000
        Width = 275.905690000000000000
        DataSet = frxdbdtstParcelas
        DataSetName = 'frxDBDatasetParcelas'
        RowCount = 0
        object Memo21: TfrxMemoView
          Left = 1.904761900000000000
          Top = 1.889763780000010000
          Width = 85.039370080000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetParcelas."REC_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 87.095238100000000000
          Top = 1.889763780000010000
          Width = 90.708720000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetParcelas."REC_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 177.652732370000000000
          Top = 1.889763780000010000
          Width = 94.488250000000000000
          Height = 15.118120000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetParcelas."VALOR_DOCUMENTO"]')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 195.456710000000000000
        Top = 16.000000000000000000
        Width = 275.905690000000000000
        object Memo3: TfrxMemoView
          Left = 2.000000000000000000
          Top = 4.102350000000001000
          Width = 270.236220470000000000
          Height = 170.078740160000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 2.000000000000000000
          Top = 5.307050000000000000
          Width = 270.236220470000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 2.000000000000000000
          Top = 24.412313160000000000
          Width = 270.236220470000000000
          Height = 16.170751580000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDtsCupom."ORC_NUMERO"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 2.000000000000000000
          Top = 41.201786840000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 2.000000000000000000
          Top = 55.938628949999990000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'PROMISS'#211'RIA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 2.000000000000000000
          Top = 82.359681580000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDatasetParcelas."REC_CLIENTE"] - [frxDBDtsCupom."' +
              'CLI_RSOCIAL_NOME"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 2.000000000000000000
          Top = 97.563682100000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsCupom."CLI_ENDERECO"] [frxDBDtsCupom."CLI_NUMERO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo10: TfrxMemoView
          Left = 2.000000000000000000
          Top = 112.353155790000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
        object Memo11: TfrxMemoView
          Left = 2.000000000000000000
          Top = 127.195261050000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
        object Memo12: TfrxMemoView
          Left = 2.000000000000000000
          Top = 142.412313160000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'CNPJ/CPF: [frxDBDtsCupom."CLI_CNPJ_CPF"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 2.000000000000000000
          Top = 157.938628950000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'I.E./C.I.: [frxDBDtsCupom."CLI_IE_RG"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Align = baBottom
          Left = 1.904761900000000000
          Top = 176.559060000000000000
          Width = 85.039370080000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'DOCUMENTO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Align = baBottom
          Left = 87.095238100000000000
          Top = 176.559060000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'VENCIMENTO')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Align = baBottom
          Left = 177.652732370000000000
          Top = 176.559060000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = frxdbdtstPromissorias
          DataSetName = 'frxDBDatasetPromissorias'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'VALOR (R$)')
          ParentFont = False
          VAlign = vaCenter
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
      '      (tb_recebimento.rec_origem = '#39'ORCAMENTO'#39')'
      '   and '
      '      (tb_recebimento.rec_id_origem = :rec_id_origem)'
      '   and'
      '      (tb_recebimento.rec_sistema = '#39'N'#39')'
      '     and '
      
        '      ((tb_recebimento.rec_status = '#39'AB'#39') or (tb_recebimento.rec' +
        '_status = '#39'PB'#39'))'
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
        Name = 'REC_ID_ORIGEM'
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
    Version = '5.3.16'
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
      EndlessHeight = True
      ResetPageNumbers = True
      object Memo6: TfrxMemoView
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
        Left = 31.000000000000000000
        Top = 47.016122990000000000
        Width = 255.118110240000000000
        Height = 15.118120000000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Memo.UTF8W = (
          'CAIXA: [vCaixa]')
        ParentFont = False
      end
      object Memo4: TfrxMemoView
        Left = 31.000000000000000000
        Top = 31.968503940000000000
        Width = 255.118110240000000000
        Height = 15.118120000000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Memo.UTF8W = (
          'DATA: [Date] [Time]')
        ParentFont = False
      end
      object mmVendedor: TfrxMemoView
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
        Memo.UTF8W = (
          'USUARIO: [vUsuario]')
        ParentFont = False
      end
      object Memo15: TfrxMemoView
        Left = 32.929133860000000000
        Top = 102.911873810000000000
        Width = 158.227110100000000000
        Height = 13.606299210000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Memo.UTF8W = (
          '[vEspecie]')
        ParentFont = False
      end
      object Memo17: TfrxMemoView
        Left = 187.537268780000000000
        Top = 102.911873810000000000
        Width = 92.289495550000000000
        Height = 13.606299210000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        HAlign = haRight
        Memo.UTF8W = (
          '[vValor]')
        ParentFont = False
      end
      object Memo1: TfrxMemoView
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
        Left = 31.000000000000000000
        Top = 120.864254760000000000
        Width = 255.118110240000000000
        Height = 52.913420000000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        Memo.UTF8W = (
          '[vDestino]')
        ParentFont = False
      end
      object Memo53: TfrxMemoView
        Left = 31.000000000000000000
        Top = 173.864254760000000000
        Width = 255.118110240000000000
        Height = 77.232838570000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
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
        Left = 32.929133860000000000
        Top = 83.197588100000000000
        Width = 158.227110100000000000
        Height = 13.606299210000000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = [fsBold]
        Memo.UTF8W = (
          'TIPO MOEDA')
        ParentFont = False
      end
      object Memo8: TfrxMemoView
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
        HAlign = haRight
        Memo.UTF8W = (
          'VALOR (R$)')
        ParentFont = False
      end
      object Memo9: TfrxMemoView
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
    Left = 379
    Top = 504
  end
  object frxImprimir_Promissoria: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 44788.692348935180000000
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
      Orientation = poLandscape
      PaperWidth = 210.000000000000000000
      PaperHeight = 148.500000000000000000
      PaperSize = 256
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Duplex = dmSimplex
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 504.566904719999900000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstPromissorias
        DataSetName = 'frxDBDatasetPromissorias'
        RowCount = 0
        object Memo2: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EMPRESA_DADOS"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DT_VENCIMENTO: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasVALOR_DOCUMENTO: TfrxMemoView
          Left = 520.000000000000000000
          Top = 55.883294379999990000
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
          HAlign = haCenter
          Memo.UTF8W = (
            'R$[frxDBDatasetPromissorias."PRO_VALOR"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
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
          Memo.UTF8W = (
            'Documento:')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasREC_DOCUMENTO1: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DOCUMENTO"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            'Venda:')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_NUMERO_VENDA"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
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
          HAlign = haRight
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_EMISSAO"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 57.000000000000000000
          Top = 130.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'No dia')
          ParentFont = False
        end
        object frxDBDatasetPromissoriasPRO_DT_VENCIMENTO: TfrxMemoView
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
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_DT_VENCIMENTO"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 178.000000000000000000
          Top = 130.102350000000000000
          Width = 468.661720000001000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'pagarei por esta '#250'nica via de NOTA PRONISS'#211'RIA emitida por compu' +
              'tador a')
          ParentFont = False
        end
        object vRazaoSocial: TfrxMemoView
          Left = 19.000000000000000000
          Top = 151.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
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
          Left = 19.000000000000000000
          Top = 189.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 19.000000000000000000
          Top = 208.102350000000000000
          Width = 680.315075350000000000
          Height = 37.795275590000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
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
          Left = 1.000000000000000000
          Top = 245.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Sacado:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.000000000000000000
          Top = 264.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cnpj/Cpf:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.000000000000000000
          Top = 283.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 1.000000000000000000
          Top = 321.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 1.000000000000000000
          Top = 340.102350000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 492.322820000000000000
          Top = 339.834880000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Vendedor:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 22.000000000000000000
          Top = 463.102350000000000000
          Width = 166.299320000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '_____/_____/__________'
            'Data do Aceite')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 191.000000000000000000
          Top = 463.102350000000000000
          Width = 506.457020000000000000
          Height = 35.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            
              '________________________________________________________________' +
              '____'
            'Assinatura do Sacado')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo19: TfrxMemoView
          Left = 69.000000000000000000
          Top = 245.102350000000000000
          Width = 631.181510000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_SACADO"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 69.000000000000000000
          Top = 264.102350000000000000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CNPJ_CPF_SACADO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 69.000000000000000000
          Top = 283.102350000000000000
          Width = 439.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_END_SACADO"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 515.000000000000000000
          Top = 283.102350000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 561.559370000000000000
          Top = 283.102350000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_BAI_SACADO"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 69.000000000000000000
          Top = 321.102350000000000000
          Width = 233.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CID_SACADO"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 533.897650000000000000
          Top = 321.102350000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 561.559370000000000000
          Top = 321.102350000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_EST_SACADO"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 526.338590000000000000
          Top = 302.362400000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cep:')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 561.559370000000000000
          Top = 302.362400000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEP_SACADO"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 69.000000000000000000
          Top = 340.102350000000000000
          Width = 105.826771650000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TEL_SACADO"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 561.559370000000000000
          Top = 339.834880000000000000
          Width = 144.448670000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_VENDEDOR"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 19.000000000000000000
          Top = 170.102350000000000000
          Width = 680.315075350000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'CNPJ: [frxDBDatasetPromissorias."PRO_EMPRESA_CNPJ"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 186.346630000000000000
          Top = 339.834880000000000000
          Width = 45.354330710000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cel:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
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
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_CEL_SACADO"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 3.000000000000000000
          Top = 366.614410000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'LOCAL DE TRABALHO:')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 3.779530000000000000
          Top = 385.512060000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Empresa:')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 68.031540000000000000
          Top = 385.512060000000000000
          Width = 325.866110000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_RAZAO"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 411.968770000000000000
          Top = 385.512060000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Complemento:')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 506.220780000000000000
          Top = 385.512060000000000000
          Width = 201.141620000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_COMPLEMENTO"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 3.779530000000000000
          Top = 402.409710000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 68.031540000000000000
          Top = 402.409710000000000000
          Width = 435.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_ENDERECO"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 434.645950000000000000
          Top = 402.409710000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'N'#250'mero:')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 498.897960000000000000
          Top = 402.409710000000000000
          Width = 170.905380000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_NUMERO"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 3.779530000000000000
          Top = 420.086890000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Bairro:')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 68.031540000000000000
          Top = 420.086890000000000000
          Width = 325.866110000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_BAIRRO"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 3.779530000000000000
          Top = 438.425480000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Cidade:')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 68.031540000000000000
          Top = 438.425480000000000000
          Width = 325.866110000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_CIDADE"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 400.630180000000000000
          Top = 438.425480000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UF:')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 464.882190000000000000
          Top = 438.425480000000000000
          Width = 31.062770000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_UF"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 506.457020000000000000
          Top = 438.425480000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'CEP:')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 570.709030000000000000
          Top = 438.425480000000000000
          Width = 110.432900000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_CEP"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 434.645950000000000000
          Top = 420.086890000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Telefone:')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 498.897960000000000000
          Top = 420.086890000000000000
          Width = 170.905380000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[frxDBDatasetPromissorias."PRO_TRAB_TELEFONE"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 0.559060000000000000
          Top = 302.362400000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Compl:')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 69.000000000000000000
          Top = 302.362400000000000000
          Width = 438.425480000000000000
          Height = 18.897650000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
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
      '    tb_produto.prd_descricao,'
      '    unid_prod.un_descricao as prd_un_venda,'
      '    tb_unidade_medida.un_descricao'
      'from tb_produto_unidade'
      
        '   left outer join tb_produto on (tb_produto_unidade.prdu_empres' +
        'a = tb_produto.prd_empresa) and (tb_produto_unidade.prdu_produto' +
        ' = tb_produto.prd_id)'
      
        '   left outer join tb_unidade_medida on (tb_produto_unidade.prdu' +
        '_unidade = tb_unidade_medida.un_sigla)'
      
        '   left outer join tb_unidade_medida unid_prod on (tb_produto.pr' +
        'd_un_venda = unid_prod.un_sigla)'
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
    object fdqryPESQUISA_CONV_UNIDADEPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      DisplayWidth = 30
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 30
    end
    object fdqryPESQUISA_CONV_UNIDADEUN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'UN_DESCRICAO'
      Origin = 'UN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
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
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 45608.634155208330000000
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
      '    mmEndereco.Text := <frxDBDtsCupom."ORC_CLIENTE_ENDERECO">;  '
      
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
      
        '      mmEndereco.Text := <frxDBDtsCupom."CLI_ENDERECO"> + '#39' '#39' + ' +
        '<frxDBDtsCupom."CLI_NUMERO">;  '
      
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
      '  end'
      '    '
      'end;'
      '    '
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
      PaperWidth = 79.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 186
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      EndlessHeight = True
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 35.308758940000000000
        Top = 328.819110000000000000
        Width = 287.244280000000000000
        object Memo24: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 35.308758940000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.000699469999970000
          Width = 26.738551050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'SEQ.')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.737541580000000000
          Width = 72.092911050000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 29.364705900000000000
          Top = 2.000699469999970000
          Width = 238.866180790000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 73.921259840000000000
          Top = 17.737541580000000000
          Width = 39.685039370078700000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 114.631578950000000000
          Top = 17.737541580000000000
          Width = 22.677180000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'UN.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 139.526315790000000000
          Top = 17.737541580000000000
          Width = 55.559045350000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 196.388276690000000000
          Top = 17.737541580000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 73.700784960000000000
        Top = 18.897650000000000000
        Width = 287.244280000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Left = 0.921259840000000000
          Width = 270.236220470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object mmDadosEmpresa: TfrxMemoView
          Left = 0.921259840000000000
          Top = 27.292826190000000000
          Width = 270.236220470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vDadosEmpresa]')
          ParentFont = False
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        Height = 32.125984250000000000
        Top = 385.512060000000000000
        Width = 287.244280000000000000
        DataSet = frxDBDtsItens
        DataSetName = 'frxDBDtsItens'
        RowCount = 0
        object Memo15: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.934006839999995000
          Width = 26.738551050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_SEQUENCIAL"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 0.921259840000000000
          Top = 15.670848950000000000
          Width = 72.092911050000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 29.364705900000000000
          Top = 0.934006839999995000
          Width = 238.866180790000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 73.921259840000000000
          Top = 15.670848950000000000
          Width = 39.685039370078700000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 114.631578950000000000
          Top = 15.670848950000000000
          Width = 26.456710000000000000
          Height = 13.606299210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_UNIDADE"] X')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 143.305845790000000000
          Top = 15.670848950000000000
          Width = 51.779515350000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 196.388276690000000000
          Top = 15.670848950000000000
          Width = 71.811070000000000000
          Height = 13.606299210000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_TOTAL"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 49.133858270000000000
        Top = 117.165430000000000000
        Width = 287.244280000000000000
        object Memo6: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 49.133858270000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 0.921259840000000000
          Top = 16.564978700000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'NUMERO: [frxDBDtsCupom."ORC_NUMERO"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 0.921259840000000000
          Top = 1.517359650000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DATA: [frxDBDtsCupom."ORC_DT_LANCAMENTO"]')
          ParentFont = False
        end
        object mmVendedor: TfrxMemoView
          Left = 0.921259840000000000
          Top = 32.746443810000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
        Height = 77.480324720000000000
        Top = 442.205010000000000000
        Width = 287.244280000000000000
        object Memo23: TfrxMemoView
          Align = baClient
          Width = 287.244280000000000000
          Height = 77.480324720000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 167.279673750000000000
          Top = 2.161002629999980000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_SUB_TOTAL"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 0.921259840000000000
          Top = 2.161002629999980000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'SUB-TOTAL (+):')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 167.279673750000000000
          Top = 16.842494740000000000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_DESCONTO_VALOR"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 0.921259840000000000
          Top = 16.842494740000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'DESCONTO (-):')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 167.279673750000000000
          Top = 31.526705260000000000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_ACRESCIMO_VALOR"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 0.921259840000000000
          Top = 31.526705260000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'ACR'#201'SCIMO (+):')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 167.279673750000000000
          Top = 61.474073680000000000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TOTAL"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 0.921259840000000000
          Top = 61.474073680000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          HAlign = haBlock
          Memo.UTF8W = (
            'VALOR TOTAL:')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 167.137943910000000000
          Top = 47.133890000000000000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VLR_TAXA_ENTRGA"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 0.779530000000000000
          Top = 47.133890000000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'TAXA ENTREGA (+):')
          ParentFont = False
        end
      end
      object Pagamentos: TfrxMasterData
        FillType = ftBrush
        Height = 15.874015750000000000
        Top = 544.252320000000000000
        Width = 287.244280000000000000
        DataSet = frxdbdtstPgto
        DataSetName = 'frxDBDatasetPgto'
        RowCount = 0
        object Memo37: TfrxMemoView
          Left = 167.279673750000000000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_VALOR"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 0.921259840000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[frxDBDatasetPgto."ORCP_FORMA_PAGTO"]:')
          ParentFont = False
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        Height = 31.748031496063000000
        Top = 582.047620000000000000
        Width = 287.244280000000000000
        object Memo51: TfrxMemoView
          Left = 167.279673750000000000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_VALOR_TROCO"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 0.755905510000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'TROCO:')
          ParentFont = False
        end
        object mmTituloRestante: TfrxMemoView
          Left = 0.755905510000000000
          Top = 15.094928099999900000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'D'#201'BITO DO CLIENTE:')
          ParentFont = False
        end
        object mmValorRestante: TfrxMemoView
          Left = 167.279673750000000000
          Top = 15.094928099999900000
          Width = 100.157477870000000000
          Height = 15.118120000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[vValorRestante]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 111.248608570000000000
        Top = 672.756340000000000000
        Width = 287.244280000000000000
        object Memo53: TfrxMemoView
          Left = 0.755905510000000000
          Top = 0.755905510000000000
          Width = 266.456690470000000000
          Height = 106.166634210000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDtsCupom."ORC_OBSERVACAO"]'
            ''
            ''
            'OBRIGADO PELA PREFERENCIA'
            'VOLTE SEMPRE!'
            '*** SEM VALOR FISCAL ***'
            ''
            '.')
          ParentFont = False
        end
      end
      object ColumnHeader1: TfrxColumnHeader
        FillType = ftBrush
        Height = 77.781777270000000000
        Top = 188.976500000000000000
        Width = 287.244280000000000000
        object mmCliente: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.619665709999992100
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            
              'CLIENTE: [frxDBDtsCupom."ORC_CLIENTE"] - [frxDBDtsCupom."CLI_RSO' +
              'CIAL_NOME"]')
          ParentFont = False
        end
        object mmEndereco: TfrxMemoView
          Left = 0.921259840000000000
          Top = 30.823666230000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 45.613139920000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.921259840000000000
          Top = 60.455245180000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
          Left = 0.952380950000000000
          Top = 15.737785710000000000
          Width = 270.236220470000000000
          Height = 15.118120000000000000
          DataSet = frxDBDtsCupom
          DataSetName = 'frxDBDtsCupom'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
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
    object Page1: TfrxReportPage
      PaperWidth = 79.000000000000000000
      PaperHeight = 10000.000000000000000000
      PaperSize = 256
      LeftMargin = 1.000000000000000000
      RightMargin = 2.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 10.000000000000000000
      Duplex = dmSimplex
      EndlessHeight = True
      ResetPageNumbers = True
      object ReportTitle2: TfrxReportTitle
        FillType = ftBrush
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Height = 317.480520000000000000
        ParentFont = False
        Top = 18.897650000000000000
        Width = 287.244280000000000000
        object Memo10: TfrxMemoView
          Left = 2.000000000000000000
          Top = 6.000000000000000000
          Width = 283.464750000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'A'#199#195'O SUCO EXPRESS')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          Left = 2.000000000000000000
          Top = 32.456710000000000000
          Width = 283.464750000000000000
          Height = 64.252010000000000000
          Center = True
          Picture.Data = {
            0D546478536D617274496D616765FFD8FFE000104A4649460001010100000000
            0000FFE201D84943435F50524F46494C45000101000001C80000000004300000
            6D6E74725247422058595A2007E0000100010000000000006163737000000000
            0000000000000000000000000000000000000000000000010000F6D600010000
            0000D32D00000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000000964657363000000F0
            000000247258595A00000114000000146758595A00000128000000146258595A
            0000013C00000014777470740000015000000014725452430000016400000028
            675452430000016400000028625452430000016400000028637072740000018C
            0000003C6D6C756300000000000000010000000C656E5553000000080000001C
            007300520047004258595A200000000000006FA2000038F50000039058595A20
            00000000000062990000B785000018DA58595A2000000000000024A000000F84
            0000B6CF58595A20000000000000F6D6000100000000D32D7061726100000000
            00040000000266660000F2A700000D59000013D000000A5B0000000000000000
            6D6C756300000000000000010000000C656E5553000000200000001C0047006F
            006F0067006C006500200049006E0063002E00200032003000310036FFDB0043
            00030202020202030202020303030304060404040404080606050609080A0A09
            0809090A0C0F0C0A0B0E0B09090D110D0E0F101011100A0C12131210130F1010
            10FFDB00430103030304030408040408100B090B101010101010101010101010
            1010101010101010101010101010101010101010101010101010101010101010
            101010101010FFC00011080280028003012200021101031101FFC4001E000100
            0104030101000000000000000000000205060708030409010AFFC4005B100001
            03030104040808070D0605030501000203040506120708132232011442520911
            15233361627219243143538292B2162141546373741725343536384451567593
            94A23745555764B318262771814783C26584A3D2F2E2FFC4001C010100010501
            0100000000000000000000000703040506080201FFC4003B1100010302050203
            0604040603010000000002030405060107122232134211145215233133627221
            2482A2162534531735434492B236415445FFDA000C03010002110311003F00F5
            4C0000000000000000000000000000000000000000000000000000000000070A
            D7C44CF1AC130433F510F39DB3D8264BC7D07167ED8E973A0A0B7306FE20861E
            B3EF014E7AAB0637A796847D72993EF6A0434F9C948FA8B30D32BF4D89BDE790
            56445797C105CC8C0974AFA3A4C7B275528ECFA06DE7BDC298F6AEFD04159AE4
            9CCCA0455E8C5D2F59A2CE7B8A0CA3C07CCFD46227B546ABF36C32749ED4EAFA
            FD1EE506224E6E50DBE1B8BB45B939666DF1ABFAC978D5DE302AF50ABEBFE968
            47B8712EFCB8FE6EA4B314BCEDA323FD2515BF85A619F379EB19FACC0DF86D71
            FF00C45E3E22FF00AFFE4A8AFEB9F3FC6DA37F6943F85E599EF8BA4E2C3F4661
            246A5D7D1DB42CED33AA35CF9C4326419CE1A1BFEA49E176CCE419AFC7D1FD67
            CE95FA8C4B1B55E77CF4142FDC2A0CEAD445FA78AB41988D99F407F9BBA4B65D
            0A723B4C9198FC4AFEA2CD87A976FC9E77F0F7CABC6B9E8F2509DC4D657F5CD8
            E1DD748A8FF4D212A2C570E4B7CD056C1C2894C2F957913DF747499B6DF61CDE
            8C4B5D0B3B20E1C9633F51740E5E8E9E81E2F19C485F8C2CA3AFD60E60409958
            0040980000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000007C3E80003E003C5EB3889A567
            45F98C46466B7D0847B65ABF29B8E8D6E0C11D4F81D8CFA3A3E4F11C4B7BC49F
            1B85A958D42A140529B6DFDF3BDC416555752EA9373441F8B23DB23DAEE66D1A
            8E8D1AF5AFE93251289325EFD3B4CB526A90632337DF423DE2DAA96A451A1E5B
            B7F7CBF60C4532AB52A92B37E53CBFAE74BCDFCE6044D58CEA9723FA04693678
            D69A11F394645A96AA4A5FF018BF6CB6A65ED5C98A5E73B042FB851F06D67161
            EB239A95F95AA8AF7BCA499A8D4788C769DA7A4CE7BD3CB797F5CEAF6C961EB1
            82D7C86B8B933A6725E2B2FF00430D9F7CC1F0EC3347A8C9F4111E5AFDC2A11A
            D5AE2F922BC82E23D02A72FF0016995A8B65CD61BEF28B9FA8973FCE17333A6F
            702FE61082A0CE945717E91F64CD3360D7DFDC88EA3C2EB705BEF2C923920C80
            8D259DF392D0491A44FF00CE4B59768CB6AFAFE31D452FE2083EB2C2CFD44779
            D1FD4644FDC89CFCE8E2FDC8A523D1CE4153FC32AE7FF3A8F1FC4307D663FCFD
            B23920BE9ED25AC74FA396C94F7B4BABE8FA15966EE5F57DBFF6EA2B22B74E73
            BCB57CF8E32E37AC3B8E37F415FD429CF5B75C67D3C179062E45AF558BF363AC
            B9454232F82D2537EA1CACBCE32BF36B5A3DC585C67D95EED6DAD1F50818EF09
            D037FE282AFB870A9C6B86AB1BD1D49E2B14DD4BAE43C10FE0F20B5168187ACC
            A41BBAAF4E5EB6A42CB6769B0DFE69329D3755E2BDE6E730B6565CB4EBB68952
            FE0F3519981790217210BCDB7168F7090E8F9C95489F84CDE931126D68EE7056
            93649B5A17C8B41CCB5B6830240BC2B90304312D0B423BE5E74AD5188E237752
            6305F7D04B341CD9A455B63DEE97F51ADCCB7E5C7E1B8C9083973F5144A6DC54
            EA927E2B290BF64AAA377D824A8550627A35B0BF130AB6D6DF33B20876C99942
            9807CF1F47F58F1F4007D0000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000400051FB410F1F412F97A0
            E3CFD453AA5588B4D6B7F29F4210594D9ACD3DAEB495F824F68429CFC303BDC8
            53EA75BA6D351F1A5A1058570EAA73B147467ED9614CAC4EA93BBC94FAD64477
            366F41A6ECA6FBD59B0D36DC7A56F7B8990AB1AA2C62B628CDEF97DF2C5A95C3
            52A971CE7D68494E46F02081AB57DD6AB8B5F55DD9E936D89448D0B89359C5C8
            4D0CAD6AF37D19FB082BB47B36B1554A1688AB653DF598183499F535E88CD2D6
            A2F9E92C4446F5941FD6384D0CADEF371DBCFDC32452B4B1B471CE919FB082F0
            816C51A9A846EE0A33EFE049547C9CABCFDF255D249AFC9B9A3B7F277185E1DA
            571CFF0047056847B65D1034AEA2BC1C9CFEE7DC326B286D0AE0703D528911AC
            DC7D08F7C9569793F45808FCEE3A94609DB96749D8DA3496940D31A1B3E9F37B
            DF2B50ECFA040E9CD8A533977F029558D5AB1EDE4AFCA3714442D1F359F198FE
            B1B54595194B441DF3CBF6106C68A65A943E284243302B555E08599B910D0CFA
            36D030E23586A5B5D3FC7D468EB47BE5AB55DAAEFB93FC11B87191EE1E157850
            A26C63032B1AC5AEBFFE91B8F939F957D047AE4447074BE8343EA5ADFA8D3D5F
            CA392CFB8511ED48BF267F0BB8E62FEB96AF663416B823519E672AAA2E7CE5A5
            27A10BA95351FD299FB645758A523FA733F6CF3BD7785CCBE7AE4C5FD73AEBB9
            2B8BE7AAC9FF0018B05E66B3FF00A68B94653BDFDDFDA7A2BE5BA6FF00C41926
            8AC5297FD299FB679CE8B92B28FF007AC9FF0018922E7AFA3D1D664A3EB9EFFC
            4F67FB47A5E523DFDDFDA7A3699D03A791F47DB3950F23C5F89679D4CDF978B3
            E8EBF33ED9506756B50D95E6DDC7251F5CACCE64C4779A3496CF653CE6F83A93
            D08E05FE421B9CFE5420D1DA6ED15A854DE35CA44CFD6A0BC295B5B5C68423CA
            546656BFD119145ED4591F30C248CBCAE47E09D46D2C9A0D2A4A307E0B2BF7D0
            51E65816EC94F9B88867DC30FD2B6B7A1BDFC6B4A799F70BDE89B43E9E57B147
            96110DDFFA8E02AAD36B57362F0428C43D44AED3B7ADA59CD334C585FF00019C
            B47B05BB3F4F6E38D9AD0C21E47B0654837550E7A7A3A954D9792BEE95342DA7
            3F1F4185A8E585BB53F909D3F696E8ACCF87F311FF00235E24D2A74357C6E0BC
            83AEBF7CD8D934D83313E7D842CB6AB1A6F47A979C61BDCAFD8235AC649CB8FB
            E03BACCDC6BB10E7CE4985F158417C5574D2AB1BCE45710F211D82CF994D9D01
            D5A25C55B3EDAC8B6A96AD5692BD3223AD267A3555995C541992FC6750B88FAD
            0B2EAA3DFF0052A6E2894BDF3459BF8BF28467F90A34BB9EAB43775C775493DC
            9A6B12D1BCCD547BFE9558423CFE0AF6CBA10F30B6B342F3E835BD0B5A179F6C
            B8E897E5628EB436E39BE6BDB26DB6339F5AD0C5553FACD4E7DB2BE718CE4847
            8C1695BD7E536B1E6F7E843DDC5975A179A73CFF00113A52AB902B28EB435EA3
            557A32E22F42D27608209832FBCF04C005500000000000000000000000000000
            00000000000000000000000000000000000000003E2BE43E90E9E63C2C132198
            1D3D3D1D1F29E31C7C3E20E1CFD4704998C46694B5AF04144B92ED8342696E3E
            E66BEE18AAE1BE6AB5B52DBDE6E5AEE208CEEFCC7A75BE8E8B6BD4E996A6D124
            4EC75A7817956F52D88C85C583C6EF7CC7552ADD46AAEADC9CFAD7EC1D446EC6
            7EA39AEE3BE6A971AF43ABD86F1028F1E2F140C1CF9C268DDACE6870E5CC7771
            1585BCB2F5A0E9A3F3307EA4E608EE18EA15A554B81ED31905C4BA946888DCA2
            C9870254C77771185BCBF60BBA89A695198A43F527304770C8B4DB6A9D486B08
            AC210AEF1525BCDB285ADF5E08476964F96CE50C1868EB5595A966A13AE37A46
            C60A152ACCA3D2929DDB285ABBCA2BACA108E04210831D5E7AD9695AAD2D0FD4
            5B5BC8EC34B302DE1B4FDC73D6B6280C7566BBEB37A7AA96FDB28D0CA38FA4A9
            4DB62B55F5ED36BEAD7051A88D29FA8CE6594FB4B317DCFB4CD9544CDB8AE75C
            751DC3522B1785C770BAB7EB35193250BEC2D7C051FCDA1269D52CC690FF00F4
            7B491E9594F1D8DF3D5ABED3385CFB52DD5525AD8A54166335DFED98DEAB7FDD
            D58CBADD71E5EF3B085E05B3C0712F3C8D365DC754A8AFDEBA48106D6A3D351E
            EDAD2732DE7E4AF78FBEB5AFDA5904230E470A9C0A0D62A4B437060BCF67FA12
            EDA56856A1D630DC529E650BEDACB46A9F3E7F142D45E3B57A64147BD750831F
            F3FA40DA3B8672A26CA378C95A3CAB518CCB5EC7397AD3764BA532A47946AD26
            4FB186067E358956909D6946935D939874689B307751AB187AC91B970F65EB1E
            37E37185AFDF595D87A09A730D3FC4C85FBE6499CB89CBE6611ECD5A5B6BD885
            28D1718A0DF84E8CE9E214947E0FC6FAE83B68D23B0D1C96E46FB082F1195F2F
            FBA92CD79BD1BB1A51E7E60E7701E82FEE5363FF006721FF008283897A4561AF
            FDC103FC141ED795F27FBA78466F23FF006D1E7EE68246F9BFA1BA78F73DBF1B
            EC14799B37E9EC9E4A72D1EE2CB35E59CB4771768CD8A739CDA51A4986447141
            B753F654B4A4A7E2AB93197DF2D2AC6C912D09CE875542D5DC750639ECBFAA37
            C1265A3665525FD8B56935C97BC5F7D030FD27DB32AD5766FD42A3E6E2222267
            EA4B32ABA7B78D1F3EBD4692CFB7866615DA0D520F26949366897252A7FCA750
            536056EB34A5EF20D666217EC3C5F16F6BDDFF006F2D1BCA975C4771D31D4943
            D197BB5F02FDCC08238CF11EB152A6FCA5A92559747A7D4D1EF50851B456AED5
            D164A50C57E0AD9577DAE432EDB1AB3655D4D25BA757236F7B99E068061EB251
            A4BF19DDE30FAD0B476D0BC168368A7E61CE63FA9DE68B55CAD832BF186AD0A3
            D2C43EDC94668E8439D1EA3AD2E954D9E8C1F8A85FD43466D8D72BE2D5DD2115
            25CC423E978CCED656D3F43AAA12C5C6C7537BB6B5F21BD41BBA915DD9291FF2
            234ABD8359A363ADBDE92FDAC69744939B94A5EE5658F58B56B34AFE17116B47
            7D0663A0DD546B85ADFD3A732F217DC59507A1C792D290FB79A3BAB30B706585
            16BA8EB42DAB3051EB53202F43E6BBE1990CF73E8CCB75ED37A6CD696E44F32E
            F616831ED56D8AAD296BDFB0B5A3BE8203B8F2E2A96FEF5235A0DBE056E3CA28
            ECBCE32BCDBCD0BEFA0BB6DED45A9535686272F7CD168E7EA0835DA2DC952B79
            ED51D7A4BE930234B46F499EE897241ABB49722B88F70AD217E3E8FC46B840A9
            4BA6CADFD39F5A3D83215B7A91BEC22557817DF3A36CACD68F52FCB54B6ACD1E
            A56FBCC6F678194C99D18D2512539A1CCD076C9A187DB928EA366BD8E1E1F862
            33F512F1F8CE2ECF0041535EFD00E60015800000000000000000000000000000
            000000000000000000000000003E749F4867EA00E24721F3B4473DC9D1AAD618
            A6B0A7DF7108418F9B29986CF5DE5E941ED08C5C5E841D99325B8CD66E39820C
            7F756A2EE72894AE35FD296FDD57E4BAC2D6C415E11DBFF5967AF78B39DAFBCD
            8EB257029BFF002370A3DB9AF7C93964CF973246FE5BEB5AFDB3AF87193E0FAE
            5428947A8D61FDC458AB5A3BE41F199995B93A109D6B51B66B661A3D274B9D78
            238CBAADBB02A555521F94DAE335DC5F6CBCAD8D3D8347425F7F07A4178F9B65
            AEE209E6D0C9F461A26D555B3D26A152B997F2E3143A15B90682CF9B6119F78A
            B3D35B8CD6F25AD0841625FF00AC56C58D1D489535B5CBFA24ACD5DBF35D6E3B
            AA42E2457D70E3FB0BE72529D59A25A8CF49847E949E68568552E47BAD8ED41B
            1B7E6D03695A495B0CAFACCBFA26966B7DF3AFD775DAEAD0C3EB811D7D8657C6
            637796E3CBF38B5AFDF18368E4E7231AEDF13AABB1BD8826AA0E5F52E9586B7D
            3AD67D7A5B8F3AB716B5AD4BEF9F0EC40A6CEAAC84310622E4AD7D86519996EC
            9D9A6EAAF21A955573A9C75F63B66160D16A5565FB94EA360A8D76954547BC56
            830FA3CF2B0DD95DA0E9D5DB73A908A550E4E0E76D6836EACCD9E2CEB61097DF
            8BD724747CEC832743A44180D21B8B15084A3B8837DA565C2D7BE7A88B6AB9AA
            B46C8093556D8D93AAAF60FD6676E7D84194ADED9B2C7A2290E4B83D657FA6E3
            33361C630F59BDC3B429707FD2D468351BC2AF51F9AE943A559F40A3B48620D3
            A3C64771082AC88CC37E8DB41D8C3D647FFB86C6DB0DB5F2D06B6E3EE3BCD672
            F08CFD430F590C5056DE5319FA80C3D630F59EB794861EB187AC981BCF5A5043
            1E81E2E82588C7FF0073CEF3EE841138BC48FA43970F591DC954F8A42492061E
            B269478814B79ECE2C1B5FCAD9D47A9B11EF4EC216543E5E820B41F56DE0E7C4
            FB838E37F02C2B8747EC7B912BE997438DD0EAFE7508E3317DC3B28D0E4A56E5
            1AA2B8CBEC76CD87C3A7E8C66AFA4E830932DBA74EF9AD1988173D529DFD3BAA
            3462EDD9EEF8B6337E241EBED23B6C98F27D36A3015B89D05E8D87D2F01E942E
            33125182CB72BDA6F6ADC2D2D8A952997B3EFA0D1EA596CCB9BE1AB49BF52734
            A5B1B27A751E786180E97B351B3B76ECA30568765DB9525B2BEE2CC157569BDC
            F69485A2A34A7B75F4C8466823BAA5AD51A52F7276928522F2A45651E0956F29
            F6F5ED71DB12912A9D55799523B19F019F6C3DA95C5A1A837545C3FEA106B52D
            9CFDC186E55BCEC14A977254692BF74A2AD5ED2A5571BF152379E8A502F3B7EE
            A8A97A9551664217DC595892CB125AC1F4216959E76DBD7857ED59489D47A8AD
            95A179FBE6C4581B4CC199BAA6DD4DF56757F3CBED92A522F4A755D1D1948D2B
            FAB890CDC197D3E93EFA1EE41936E1D31624E4FC0E05F70B02AB47974D7F7129
            85A16671A556E05623A64C1928790BE45248D568306AA9DC4A610B35BBAF2C20
            D750B934CDAB35D835D93017A24980BEF8CFD45DD73D812E9485AE9C8CDA2D1F
            388E7E739CABB6F4FB7A4E9908D26F10E6B33D1A905C16DDE752A0BBE71C5BCD
            771665EA0DC306B6C21C8AFF00BE835FFB4776955595477D12E0BF81BDD8F99B
            2E86BF2D371D4D185ABD0512BDF33C8D8AFC6B413F1FE52C7B4AFB8B585A187D
            783BDC2F342F23A8E895C875D8E9930D7A926892632E22F42CED8219FA867EA3
            39ACA04C007B000000000000000000000000000000000000000000000000001C
            7D3D3D1F28E8F908FABA4B5EEABB58A234BDE39C7D84186AAD5A352232A64956
            D49599657217A10762E1B920D123ADC7D68CFB0830EDC3724EAF485B8E38B435
            DC386B75B9D5894B97297EE20A7A11F487285EB98D26E3716CC6DAD1BFD1E888
            8A8D6BE647A5ECFD1A3809138C8714EA186185AD6B322DA5A7A8C513AA48E3EE
            1AE5AD67CEB924749A46CF5191A8D499828DC5B96DD8D2EAAA44B9CDEE63996E
            9747834A692C456D083BC8436CA1182108418BB54759A896345537D63391D869
            A3A6EDFB428B66C6EB39CFD4690A7675C2F2596CBF6E1B9E8F6B53573EAB2D96
            5A477966B1EA5ED27529EB769B6AF996B917216629BCF522E3BE652DCA94E5A2
            3F623F60B5F9CD56E1BEE44AC7A1076A0972D6CB68F13DF54B72C9CFAACBA93E
            B7E53EB79D5AF9DD5E675F0CD44D98CE3D211158466EAF9108473998B4EB675A
            FDD4A44EAE670E17717CEB353834B9F597BC5A4EA37DA8D6A9B6F33E0A568315
            52A8F52AF4DEA94E88B79DEE21066BD3DD98EB15B5B53AE77FAB47FCDD06C3D9
            9A5D6AD951D0881099DEA3E757CE5E68F1F4239C94A8397D1D8F7D3D5A95E921
            8B8733E4CBF73013A51EA2CCB634AED2B5508453A23285A3B587197AB28E8423
            C4DA3A0FA8F7C9E1EB2458B0A3414688C8D2465266C996BD6FAF59CA4C8132FC
            A60000000000000000000000000000000000007C3E80003E78BA3FA8FA00043B
            64C80070AD19FE428F3E834DA934B6274142D1DC5A332B3F5C9717CA5AB8CA24
            61A1C41F5B5ADAF96B303DEDB34DB770B4A9D40E9EA72FB084721AE578695DDB
            662D7D7A2ADE6BBE84701BFE96FC69F19D29F4A8352616C5463A1E42FB2B41A5
            56AC4835546B67DD2CDD6DECC1A9D197A1EF7A83CDAE747B0716FB73877CDB8D
            48D9A68D5BDED46D8E8EAD291C686BB0B359EEAB26BF664A5C5AC415A3B8F604
            4D57B4E75257B93B09C6857953AB88F0C39FA4AAD81AB57358F31A5C19CB5C4E
            DC7778CDADD34D75B72F669A8AE484469B87A15ACD20F12FE90E5873E5D36435
            3A0CA5B2EA17C0B417942BCA75197A31DC82C2E2B129D59429C6F62CF4A94E30
            FB5F8BC459176D8112B095CA82DA1990609D2BDA29F8CEB54ABB5CCD1C9D63FF
            00EE6CED1EB706B11512A0B8879A5F6D0B2495B745BE60E87BE3FB8832A348A9
            5B12F7FC0C1132952A94FAE2CE616851D7E333D5C36DC0AF31BB7D1C7DF3115C
            96C4EB79F521F42D6D761673D5E99713A86B5BD177346C14BB811370D0E73289
            19E7199087D85E0B476D0648B32F9DF2114DAAAF8D1C08598E108DFF009C6FA0
            9216E23D8EE1ACDAD77CCB624EB671D9DC92EE7D2999C8363595B6F21182F339
            90624B4EF97E32D106A2E70F6166528725131A43885E675D5AB76C3B9A3F55AE
            647D3E9AEC15EE2A20F87D3742C0000000000000000000000000000000000000
            000000000EBF602CF8BE72DABB6E86284C2D6B738BB0830D53A9C7A6C65BF257
            A5292B46656FAF4208DDB76C5A0C55F6E4760C2D55AACEADCA5CA7D79E64EB15
            59D529FD6A52F35AFB075FACF53F387225F57DC9B8E4E2DB7C13C490A974A453
            9085E9D4B507578293DB39A04095529098911BCDD59CB4AA6CAADCC431150BE3
            3305AB6941B762A3CDA16EF6D679B2AC4997248C16E6D67B8F758AD354E468C3
            99D4B3ECC8B47690FCA46723EE175497588CD6F1F71084A0E0AAD4E0D2A12A74
            E7D0CA19E35AD66A66B36BDCBADBAF51EDC7D6889C8F4841D2AA552EC6A72596
            FE3DA6B347A2CFBA25E94FC0BD759B687894ADEDB96AB887A5F6D68EC1AC132A
            B51AF4A76A33A5AD6EAF9D6B59D75A37CB5AF8F8FB6430710B436DB79E7FEB22
            0ABDC132BAF6AC4E87B7ED6836FC6D3873F50DCF121CEC175D99A7B705ED3D11
            28D056B476DE5F220BEB497412B178486A75C685C6A7F3A195F6CDB0B6ED5A35
            A501A834A610CB4DA3B08366B72C49151FCCCCE06A776661B3070F2D0F73A63F
            D34D9EE8767E13A7211265F7D6832EB319865AC1B6F049CC8CC74F3132536951
            A9AD7459410654AAB26A4F75A4AF51CB8A09E1EB260CB164430F593000000000
            0000000000000000000000000000000000000000000000002187AC980010C3D6
            4BA4FA003A9F8F12DCBAAC9A1DDB0D516AB159790B473605C6F21BC48211C05B
            3F159908D0F1F587DC8CBEA30BDE69CEA8ECED54B6F7B52B710B991FA78D6D76
            CC30F467D9756C3E85B2B476167A54F46DFA376E2118185F57767EA3DDB95568
            CDA21D43D8ED9145C760EBD6F4025CB57325E4688D52FF0091A75C89DDA0C81A
            57AC75CD3D9A86F7EB934FEDB2B2D5B92DBAC5AB525D3AB111685B1DB5F6CA4A
            119F1F6C8CA349994597A93B54925B930E05C3134BBBD2A3D05B1B50A877CC06
            A752A5217D2BE76BB8576AB018A9475B0FB085A5679FB67DED5CB32A2D546952
            D68C17C68EF9B8BA59ABB4ABF6125BEB0844B4238DA266A1DCD0EE463C94DE5F
            F6204BA6C7936E39E662EE68A15DB664AA0BEB7E2216B8EBFF00416AF9CC7BE6
            C54986C4C8EA44846685F64C4F79D9BE4A75552A6A17D5F3E3423B043998396C
            BA7E3ED0A6A3DD7A4A144AF217F967B9167AF3E0DD97C58D7CB90DD4D3AA2BE0
            EC2CB1D0F7CD85FE8C8CADEB9265B533AAD1B1CC8689E8E93A6C832F36F23788
            5E693973F1987EC6BE5C65D453672F87B0B32EC679B7D0971076059F76C4B9A2
            60EB3CFB88DAA54D760AF428ECF68990266EE63C000000000000000000000000
            000000007C57C87D21D3CC78501D1D0457C843B653AA53D880C2DE7DCC1082CA
            54A444656FB9DA7B423A9F820EADC95E89448AB7DF5FB8612ADD6E556E52E5CA
            73347610776EAB91FAF4C5AF8FABA17C0509946693937326F872B927CAC65FBA
            49215128E88A8EB2F905AD684E7DA3BB4BA54AAC4A44482CE6A59C50203F3E52
            18610B5AD6660B3ED86283091BFE390BE75988B06CA7AE4978398FCA4F22E2B1
            5545399D9CCE7B56D689418A8DDB7C5DB2A55EAF536834F76A1557D0CB2C71E4
            71D6EBF02DEA6BB5196E79A6519E6B34D358358EA57FD45DA6D35C5B34F617C1
            C7CE74C546741B3602588BF135EB7EDE997549D6BE1DCA3B1AC7AD952BE66BB4
            EA53EB6698C70707CF18891C18A3B1D83973EC61C276E89419F70CF6A954A8AB
            9321FE4C085E74F975D93A95B9474753A040B5E1E94ED49D78D0E554A635160B
            6B79D7F810D20D9DD16D9FD88DBAB82EB637D239D085F60B9747342A1598D355
            2AC3087AA0BE35E68E433431E8BA494AD0B2BA08F3330866F5CC15CDC7C840E1
            EA3EC665B8E8430C3684211D83BA0978BA3A49410DE0DE1E0822BC71F1C7C713
            AFE2E8E85F39F7B7E90E52187ACAE78E1C4E60003D8000000000000000000000
            000000000000000000000000000000000000000000000041643B073000E14115
            9CFD1D3E33881E38160EA169A5BF7E52D6C4E808DEE1C0B4A38D06996A1698D7
            2C398B6E7216F445FA19083D07F1F8FE4281725AB49BAA03B12A5150F257DF41
            A35CD6947AC35D6676ACDC6D3BCE4DBEF6873720F3A335A38F80A85BD72556DB
            A93551A3BEB65D42F3E73216AEE8B546C098ECE88C2DEA62F9168EC18A968C3C
            DFFAC83E740994593E2EED51D1B027C0B961EA4EE4A8DDDD1CD69A6DF9010C4E
            710CD4108C168328498AC3D1D685A3343879C541ADCEA2545AA8D35F5B32185E
            7CE6E468B6B345BE69CCD3652D0CD4D8471E7DB259B5EE862B2C7929FC8836F5
            B1DCA339E76170FF00A9C57858CE5296BA8C56F38FDCEE16667861D83641E6A3
            BCD2DB7119A5C30FDF3662E952172A237F155F1AFD8228CC9CBEF24BF3F4FE1D
            DF498FA0D775FB9925A885E1879CC30322D8979AD0A4D3AA4FF1AF90C77C89E7
            26CBF8BA87185F191ADA57348B627755AE1DC676A5051399DC6C8B3D3E347E23
            EF60B12C0BC115669112539F18417DAF90ECFB7AB91EBB0512E3712329319711
            ED0B39BA7A7A7C47C5FC9D0439820CE217E2A2D8E60015800000000000000000
            0000000812F1F411E928E3F803A2FBCDB29E33115FF753F5290BA7445FC5D1DC
            2E3D42BB7A835E4D88FF009D5F3FB062A5AD6B56EF9FDB39CB356FC4FF009540
            FD46E16E51F5FE65E24BE5DDF60FAD455B2B430DA38D7C883E61EB32458367E7
            8556731C7D8CC892D5B6645CF390D35C3B8D8EA55144164AB58D692294C75E9C
            8F3ABFF4173D4AAB169509D9739C432D2119E4A399E79B8D1D6E2F810D9A99AF
            7AC0E569F7AD9A3CBC19E479E476CEAD5614EB1A9686DBF8A7F71A8D1E952EE7
            9DA13F02DFD69D60977B4F7695477D68A6455E0BC3B66255F6073F19DDA251EA
            55EAA354AA736B5CB7D78230217A8CF935E99A95DC74B5360C3B6E07493B1293
            B16F5BD54B8EA91E8F4A616F48797C1EC1B8FA3FA33074F69A896FA10F555FE3
            79DEE1F747348E0D81050F4E633A83E8F3CBEE19571FC7E26F325EB36CD45391
            E664F320ABE2F55D55CF2D1BE57FD8E6DCA3C44908E847092E8E9E9FCA3A7A7C
            448BBF0D846DB799F7B64C8132B1EC0000000000000000000000000000000000
            000000000000000000000000000000000000000000000001059320B0081C5B93
            B043028E285A381E16842F9146B868906BD01DA6CE610F34B471A5669C6B068E
            4EB3E62EA34A616F53DE5E6B423B06EEAD1994AADD0605721BB0A731BE69EE05
            A566BB70DBCCD723E8573365B62E7916FC8D49E079BA542835BA8D06A2D5569C
            FAD12195F616645D6CD259760549D9D058CE94FAFB08E43162D187BE73DCE832
            683334AB924E99A6D461DCB035278A8DE2D20D57817ED2D96E43886E7308F3CD
            190E753624F696C3E8CD2BF94F3E2D5BB6AB66565AACD35782D0BE3477D06EFE
            9A6A0D3AFCB79AA8B2B46F791E477164C76D57E35C90FC94CE7DC4097ADA6E5B
            F27CD46F94A31EDDF6CB94499E6DBF8BAF9165099460933E5C145895EA7AE238
            8E7E459842B147954798B83290BE0E4209CCDB131A04CF351BFA75FED3D50AAE
            89AD7416429B3DFA54A44A61CE3419BAD2B858AF404BEDB9C7DB4981FC7915DB
            4ABCFDBD3D2E6F3E2EE73A0B6CB5BD57409DE5E463EE547BAED291299D68E667
            A65181347478CE95367B1528A87D85E6859DB41D70C3E8928438DF023AC51D3D
            989D8001900000000000000000000400051FA01D6F1A31E828F7257914484ECA
            717C5D84154796DB2C2D6BE44185EFCB9FCB7515B0C39E6A2FFAC8FF00312EC4
            5B94E5E08F9AAE264E8F4EF3D274F6144AACF7EAB29739F73352CE97A1478832
            871076A9B4A7EB131A82C73E671E21A935B95EA5AD4499EEA9EDE8EC2BB665B0
            FD6E6225B88F8BA3FD66636596E3474A1B4608470627468F488F4580CC4651C8
            8E22D2D5DD4A8BA7B447656F337568C1083ADECDB7E359548EBC9F8F711FC976
            45C13D2C329FB4B03684D63F2553576E50E57C79F473A3B06A7ADE724BAB7D6E
            66B5F3ACA9D76AD3AAB529155A93F9C87F8D6533B285B1C846770D69EAECCD4A
            E1DA7455A76FB36F43F0C79A8E58D1A54F9AD4588C2D6EB9C0CA106DEE86E8CA
            2D5A6B55CAAA10BA83E8CF8FB05ABB3F68E37BAFC31B8D8F3AE7A1697D8365DB
            6D86D3837F2788912CAB410C2513E4916E60DEBE797E421F6F23B2C9CBD08F19
            C58125AFC44ADCD444BC13BCE600150F60000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000001
            C2BEF905A3849AF90E2C3D6515EC5EB3C69D68285725BD12E7A43B4D9CC21E43
            E8E3CCD1FD51D349D61D6568DDAD74F7D7E657DC37E9782D5C9C65A57FD874AB
            DA8D229D398471A39CD46EDB6D9AE47EA239A4DBAD2BA5EA049E9AF828F3EBCE
            73AF9CBE349752255815E6A536FAFA8BEBF8CB251EF3B3EAB67D66451AA2DAD1
            82FCCAFBE82DFDCF1F070103B322451666B4ED524E90759877153742F7A547A2
            F6DDC54DB9E971EAB05685C75A332997DDB6DD6E2EFDB47C619F90D6DD9FB55D
            CB6EA28B62A2FE71DFE042D7DF36ED971B94D21FDE66826B4AA25F348E82FE27
            365769122D8A969ECED35DDE656CBAB6DF6F05A0E2ED97EEA2DA5D595E558ADF
            02F9F02C4F3787A43932E7B7645B15154751BA5367227B3D5497DE9D5CFD5A47
            92A72F817C865846EFFACD6F8D256CBE87DB7305B1C666AB32E0456E9A95AFA7
            CEA39C9CF29EFB44B8FECC9BCD3C4D36E3A57417D64177004104FCA355398104
            133D800000000000000810F90E2ED9D79F2510E2ADE5F2A38CC7CD94888CAE4A
            FB0FA8F785A5A857222040EA2C39E75FE0310E7C79ACA9DC9555D56ACECADE70
            67820A62CE2FCC2B99771D514A4704926D120A2246FB82179AFC7D2656D3AB6D
            BA6C5EBCFA3CEAF90B32C6B7BCAB56438E7A260CD4865B8CD211C88412264FDA
            1D45FB56523676984B9AA3FED90746BB558544A5BD5296BC1A6119A9668C6AEE
            A2CAD42B9972DC717D522AD6865065BDA5B55168FF00C9D4A7F9FF0084E1DC35
            911CFBF36ABF6E1EBBBE419E09242CB3B5B433ED293CFB49A11EDF0197742B4B
            A5DF359455673184282BCD19F6CB0ACCB4AA37857A3D2A237E9D7C66F8593694
            1B3E831E9505084218460BF7CB4B12DEF68C8F38F27624C8E61DD985363F938D
            F3545C50E04787151158460D21186076108C11BB27D0AF11F51C84EEDA306F0D
            181CEF8E38B98F8E3F125C60982B1E8000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00876C62B260020430E339880061CD72D288B7B505D97163A3CA1151E657DF34
            AA7D3E551E52E2CA6D687995E0BCCF4B5E436B46ECD54DA434A16CBEBBB694C6
            08FE92847DF22BBEAD943E8F39191BC9532E2ECF22F79092BD8A35F5979C6568
            7D87305A38CDC2D9E353BF0AA909A1D557F1E8A8C3DF41A719E05C1635E33AC9
            B8625720B8BE05F1A3BE823BB5AB4BA1CE463D9DC499795B88AE405E3873EC3D
            079F091528AB8AFA38568C1660DB92DE72893DD89BBF359E6832FD9F7542BAA9
            4D54622F34BC8CF33A17FDBCDD4A9BBF423CEA0DDF326DA66E7A5F9E87CD273F
            5165BD4999E55E30E2119FA42BD665C8E51EA88DE7A25F02CB7D685A3CDB9CE4
            11CE9EF1CB54AA8BD449E8909E48240931D131952146C84679B7984BE85F02CA
            818F34DEE1EBF17A8BEBF3AC19095CBD27705AF5B6AE0A6A25B44533632E23CA
            42CFA826411C84CD98B600000000000F99740CBA0F1AC1D5C3D663FD4EB93AB4
            5F2730BE35F397C4F9888715D7DCE541812E1AAAEB15476539F5087F366E9C28
            F4EF26CF374CF5B903CDBDAD7C525370CD68395A65C79F430C73AD6411F47E22
            EBB0289E52AA75B7D1E6983996D9A2BB70551A889EE37B99251119528C856851
            18A2535AE0E35F1ACA6EA75F8C5996F489CE3982F0C19F7CBBDEDDB2D78FA791
            1D069AED15A85F84971AE8F05FF89425E0BC3B6B3AFEA321AB46848619EDDA69
            D6C521EB8EAFA57C0C5B5EAC4EB86A922AB515F9D94BCD653D9471EE30E7E018
            7D2194B41F4DFF000DAE86A54B47C529CBCD7ED90A418EF56A7A51DCB3A42A32
            E3DB54D52B0E28335ECDFA6BF8374B4D62AA8CE6CA467EE20CF1863FFC9D7811
            988D1D0C30DE084726076BA3C7E3E93A4E8D01AA54644741CA958A93B5694B92
            BEE1D0DF8944D1D3D1811DCB7966490DE2658C7E8D1C4E60003D800000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000813052075B0E229570D198ADC091065319B
            4F2302B5E3FEA21D3E3FC87C79B448474D6796D78C75F51079EBA9D603F635C7
            2295BBF8ABEBCE32FD82CE47A53773681D3D62F3B55D7E237F1D8BE790B41A54
            B47567776E23D1F3A0E76BCA84BA34EF147059D3B625C785729DD35F3419EF66
            6D455D2AA4BB56A4E79A7FD0E66D6AD0C4B67C7D859E6E52AA52E9531AA9447D
            68762AF341BD5A3F79B1795AB16721CE3C305FBE6F562D6913D95D35EED235CC
            6B7170247B419EE2D6BE6888A55496FB68F34FF196BAF3479C7398CDB79D1115
            8A43BDF4721849685B2EADB7F9DBE0209CD2B5BD8551EBB3C1D2CEDF9FE6E3FE
            3DA54AD8AC2E89546A523D12D7C66758125B97150FB1C8B4666BAE1919574D2B
            DD721F935C5F1B3C86C7939752E249F653DC14585CD03A88F328324239099042
            FC64CEA834900813001F15F21F4F8AF90F0B07D3E74F49C4B389E79084297D94
            14DC730691AF1187E258BA9758EA74DEA2C2F8DF31274764B8AEDAAAEAB56757
            D8617820B717CE714E63D7BDB35A7548E08DA4916F43F2AC9CCCB2E3CEA1B6D1
            C6B337D9F476E8F49431871AF8D6635B028FE52ACA25AD1E69833479B435E2EC
            12B64DDB9D28CAA9BE8E5C4C15CD3FA8BE8A0C79AD978316559B365B6E6121F4
            60C9A253263F5294ECE7FD2BEBCD6663DA4EFF00FC21BA176FC47FE294EE7F7C
            C35E73242FBEB3EDF55A5D465F95470413265B507D954EEBAF9BBB8E58701FA9
            4D6A0B1C6B7D782106F4689E9EB164DB31D8F9E7D19AD66BA6CEBA7BF84971F9
            625233890979A3DB59B9ADB3D08F37D06D397741D0854F7BF49A5667DC3D7793
            4D67F51DB67A3049CC4104C97489400000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000417C83E001F31E8FEB3AFBF6D9478D6BC7DE594C93725221FA69C
            CA3EB964B98C37CD6785AFA6573C40B7D9BDAD892EEEDBAC465AFDF2B08790B4
            216DF1A432F2247059EB5E07149436F30B4388E059A43AFDA75F81F72AEA5158
            C224D5E6B4770DE05ADBFB6637D6CB199BCED290C21BF8DB08CD95FB66B77951
            515982AC51CD06D366575743AA215D8B34557C0BC0CD1B34DFFF0083D7479027
            3FF179BC9EC2CC39321AE1C85C47F81D61781CB4D9EFD1E7C7A9417307585905
            51272E8D37AA9ED3A36BD4E6ABB4A537EA3D27F36F23D8E930C6A1513C9554EB
            68479A7CBAB4AEF46EF0B762CD4399AF04217EF954BF288DD5696BDDFA5678D0
            4A97C5159B9EDFF34D73E4939A60A9DA34FE82CC2EBE0515AB4AABE47ADC77F7
            9C0BE059477918289A17860E76D072653672E8B350F279A166FB319F391B49B1
            719E449690B6CEC2F9D459DA7558F2952528717E751C0B2F13B9ADFAAA2B1011
            251DC455319F28F2D072932082667105004164C82C281C2BF425B977D55BA3D1
            1D796BE25F0171EF3D462AD57AAEF9D6A9CDB9C1DB41A15FD5B451E8AEBBDFC4
            BFA544F352D082C25ADC5AD6E2DCE323C7E9082CA95BD03CA3548F1777C0B59C
            670E3AEA9290D2792D64A6F2D10D8D6650D3AA3F9369BBF711C4FF0018D48BA5
            8B46D79D557DCC372CF8D05D10E3371A134C23B0835AB6ABB9D7BE8F6E30E70F
            3AD07672B45B16E21B476A0D02890575FAD25A35DEB13DFAAD5E5CE7DCCD6FBD
            9ACEA32CB925F430C71BABE447B644C95A0F697E13DF9137EC671E179E5FFF00
            810A5363AEAF524A71EF3A62A525145A5295E841B35A1B667E07DA0D455B783A
            F237CF7BE6544721C2CC66D86BA1A6CE641D334F868A6C644641C9B5092B9F31
            7257DC72A099F3A3E43E9902D800000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000F8AF90F893E7
            6082CA5DE0E5F1111BC38779D07CD68073133873F5130010E226506E1AF41A0C
            076A339F4210DA0F0F388691AD6785AFA676E7D4A252A3ADF9D290CA11DB5989
            6F0D6F6E33AB836EB79ABE95663FBDB50AAB754A5B7BF5A20F61082D1FB9ED91
            8D6AF25AF5B2C98D7A7F620AF56EF9BAAB0EE72AAAF6E7B8859415BCE3CAE371
            6BF7C03475CD92E2F5BAB31BD45B87621BCB66534E216BCF341B7D40E3A4C573
            F4283526DE8CB9959851108E7790836EE9ACF5684D31DC421048B63EB710B5AC
            CB403BB8A3C7F21D798CEF9A5B7D0769CF97A08AD1C0483E1E3A90647C7C3F13
            4575EEC672D5BBDD94C31847A8AF7C8F7CC626E96D1B68797ACB913586F39117
            CF2380D2DF6F90E78BD690BA554558A382CE98CBEAD6155A5A5B5F3419FB65DB
            D9B875476D87DFE05F1B399B5AE328790B6D7CA79D966561FA25C74FA8B0BC15
            15ECCF416D8A93759A244A8B0E66879085A546FD6154913E02E02FB48BF32A88
            BA6D453311DE61ABB695E4DAB48472216BCD051D1D38237664ED51A3E715AA93
            7CE8E7317AFCE2FC4735DFD44F63D75D670E3C8B9A0C9F3710BCF4DEB1D4EAFD
            45C7381F331366B95364F5398D3E8E742D06C152A4A264243F9E79A09BB262BC
            B97055017DA6A57443E9C8EB1532670F39CC4EA835B04164C82CF60E9495EE5A
            DE7710607BAA7F5FACBAFF00673C0CCB79CF440A3487FB5818116BCD79F7D673
            6676D637350106E769C6DEA78FBD28F57217BE9752B7D357517F911C858A8599
            AAC3A6B70282D79BE35F19A2652D1F1A95692E39C50656E393D089A3D45C5507
            988915D94E2F042119F49A07AAF73AEEDBDEA751CD78217B967EA1B85AD970B7
            6F5873656F305AD9C10687AD6E2D6B7D6E71AC9A3326A5E0B442419ECAAA56F7
            6A4BFB47FEDF5CDBDD982D2F23DBEBAE3EDF9D9BC68F70D50B7A9522BD598946
            88DE6B94BC0F436CFA3B141B7E153586F04B0CA105865B52BAF255317DA5FE6A
            D5BA0CA2023B8B83B409827520A2082600000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000082
            C990288318EB4D6EAB47B7DA7E94FAD95ADEC16B30EC0D51BBA1AF7E8AC668EE
            2CCE5ABB445D62CD94DA119AD9F3C6B2A11C6863930E722FBB264C83253A15B0
            C5CE5E2DACCE167EB93135D6A25718EACA73E7BB065A8731898D21F61685A17D
            B41A6085F3F9BCD065DD1DBF25469A9B72A2FE6D3FE857DC2E2DCBB3A8BF2D24
            F51A4F517E0B33ABCF219696E2D7C08359F55EF65DD556F26B0FAFA933C9876C
            CBBABB73F912D975861FF8C4EF32835A8F579555485259656263DD88000235D7
            E3898A4FD600228E746EF8F8F8D07B46B77DD9E51CCBEB48A88BAADDB1DFC382
            2F19B36DFE231D68E59FF83D44EB6FA3E312B8FDC4144DA4F56AA3A4B62A2A34
            3610F562A92510A0217F4EBE0266B4E9ABA741DFCD46C10D9E9A0CD085F8C67E
            A3CD7B8750B5961D7A6D2AE3D5EAC33538A842E7A29D0F34339990344368DBD2
            83785BF4EB9AF145D56BDD727A94696B460B8CFF00B66DA5C9BA9588489F4E7A
            22D085A5C460A49E7DEA45BCE5AB784DA56EF810F2D6CFB87A2095B79701AA5B
            575A4E469F1EE3888E7E07964759834DC25D3FCCA392090F2D6ABE46A9E595C5
            66BBAF995BBED9B8BB31DDBE58B53C8EFBF9BB07811EE760D3AC380CC5B335CF
            E4ABCBC9CFAF044A411AD8F3B183544E18F1592AE6252FDA549539DC836EEEA8
            089F469113B5870181E4C65C690F30FF003A0D8D5F9C6BA5BEF9836F687E4DAC
            BBFA72AE76D1D1D16AA68FB4852D697D3D6C16FF004F02F78662D31AAF5CA322
            22D7C6C701883A57C282F5D31A9371A7F515F22C8D72B6B0BA6D69A671E2B337
            71C6EBC4D7E933167EA26410826768231F1C08DC9905933857CE7BC71F0C018D
            F546A5B980D44CF8DF317A3B3E3F9B2EBD4599D66B6861B5F03282D26CE23CCA
            A92EA35A751E824BB7A374621D8A6C35CCAA44611DB5E06C2D3E37568A863B88
            30D5814DEB95C438BF98E33352D78233E8265C95A5223D39D9F8F71ADDD327A8
            F211E9358B6B1B93CD53E80DB9CEBDFAD06B3F60C9DAF75E456F5125B79E688B
            C083192FD29ACDDD33CF55DD5E074058F4DF23456B5FDC65CD9B283E55BF1152
            5B79B50919FD7376DA67F29AF5B2A5B1D5A8322E071BE394F1B0B9E04CF6240C
            20D2D0BEE5905DFD52F68D657F46D3B60F9D071EF9BFEA37734C394E1DF71E06
            0AD78DB1B43F4062BBF85B7532F54108E0A7C75E6F7D83433517C32373C875D6
            34F6CA8CCB48E4764AF300F5B8867EA3C27ADF855B6A5AABAA720D621C047719
            414273C26BB5B2D59FE1FBC800F7E01E027C265B597F6FE48F84CB6B2FEDFC90
            0F7EC1E027C265B597F6FE48F84CB6B2FEDFC900F7EC1E027C265B597F6FE48F
            84CF6B2FEDF3C01EFAAD6B095E7EF1E5FF0083976C3D70D75D6676D5D43B9D75
            2A7A202DFC17DF3D404679280398E142F3F47D285A4A55C929C8141A9CA61CC1
            E621BEFA17EDA10787577F847F6ABA45DB55A6C4BF1E4478B31C421187B601EE
            EA17E320B5E093C0DF84CF6B2FEDF3C43E132DACBB77FBC01EFC67C24CF1D363
            FDBB7688D54D7AB6ACBBBAEE5C9A64E796879AEFF01EC58000000000070AD789
            3C9653EB6F2E35225BEC2F05A195AD0787FA8BE11DDA96837BD6E8F4DBE1688B
            1662D8651876003DD307809F099ED65FDBE787C265B597F6FE4807BF640F1776
            5DDBF3693D41D7DB2ACEBAAF47A4D2AAF526D892D77D07B38CE7BB6B7801D900
            00002895EB86DFB6203B55AFD623536231CEF487B042002B19F160410B5ACD34
            D68F0A0ECEFA68EC8A6D0E73D745418F9A89E87ED9A9B79F8656FF0098B5B767
            58F021B5D8EB1C78007B0192C67EA3C2AAC785676A1A9297D52AB0E023F4282D
            F5F84DF6B3CBF978BFB001EFAE7EA26780FF0009AED6DFDBF7887C265B597F6F
            E4807BF60F013E132DACBFB7F247C265B597F6FE4807BF19FA867EA3C32D2AF0
            8A6D4170EA35BB43AADF8F3D126CF619790BEE1EDD5296B914D8929EE67E3216
            B5FD400A9A06010BF18CCF1C01D49319B931D6DB88CD0B49ADBA97604AB6EA4B
            9D110B5C47D79E78721B1932731023ADF90FA1A423B4B3086A16B9539EDED02D
            FA5795642F816BEC20D2EF0C69A889AE62F495A352A4D555A194988B3C3CE6F1
            187BE7519B9E9B4798D4AEBDC6CAD0BE03B5F80D52AAAFAD57256E5A5AFD0B3C
            882B30ECFB468ED2E538C2169679D6B39EA4DDED47734C647136E8160C56F7CF
            56A5FD273EA2EABD1EED7E1750EB2F218678F0476CB2BF09E2FE68F23EA15693
            7FD9D0D7B8622E7BBEE209A3516D15FA48AB423DC2849BA67CA77ACB6B91B32F
            2FE0E3FE82CA4A2E7A52FD23EB47BE82A11A64493E81F42D072A2E7D3CAA2376
            B6D1F5D18115D8D409EBDFD1A5EE57D8C165BB371AD1F39AD261E7E5F44ECD48
            FB897B9C68EF993B4A34E9FAC4C6AB9556F08AC2F347B662F811AB16954A3CEA
            CC5F2AD3DB5F1E06CBE9EEA15A575539A628EFA195A11C6D2F8168253B2B1835
            891D65BA9DA69332D6914DF7DA7520BF9965119ADDA397B06B26DC2C3ECDBD66
            D6579F55A5DC2C3F25EEE2333683F565BF79D9F6FDF96F48B62E7828930A5230
            5A09D30F0461F816668FDE167EA55C354D45BBB4DAAB26321F93166B2F33FD3D
            8C38D085945A95A56E40A8E8BDAB674592CD4E556FCA73E3BBC6F216BE7CCCEF
            FF0080CB2A1AD68A1DE35E81117F34893C85F3A45B2D69EE92D59771C15CCA95
            5968FE172D79AD1EE150198A3A1688E9F1F361C8634D78B7BA2E1B26537866B6
            195BC832872253C053EA505BA9409105CE4790B418CA9C64CB86B655DC5D5324
            AE24C4494F69E6DAD182B7654AD5A93F44B8E156587305C5790B3B179D1DFA0D
            D755A52DBC3092BC3DC28485F166731EFA64DD1DC859D728D156A7FD2B41E8FD
            BD3DBAAD2624E439C0FB285962EAD5370623D451EE2C9680D7BA2BD60C45F4AF
            CEC546E565CD7CC3EB96D486D68E44664D17643457ED957D9A8E594A174BAAAD
            BF4ACC23CEB2A74899D42B315FF6CA7E1EB085E0BDE76CE3BA6485C0A821E476
            62485311E618D26C54391BE8E85F6303B6B4FE22DFB56675CA4B4E7B05C68FC6
            83BCA912512E132F27B9244D251D379682670BDC033F514DAF4CEA701D7FB882
            AD524F948AB7BD2786D1D45E8307DCF33AE5665B9EDE0533E784F5EFA43AFF00
            7D799F7A4E11AC49F3F5375EF562A25C848E9C6419134A21F9A90FACBE2E1A93
            747A34AA93FC0D45656B5947D3481D4EDC439DB7B8CA26BC557C9DA7950733F4
            CCAD07595A11BD876B271FA3511EBA8F68D5F067D4B347AE19EBAADC72EA2E39
            9ADF92B5FD4CCEB46656F3AD308EDF011C3CEEF3BE56AC980E562EBA6539BF9C
            79043C8C573E6FDF89D4CF2D10299F620DDFD19A2F4D12C881070C15D11D19FB
            E5FD878FA0E951E3370E034C23B082A074ED3D9F2B150DFA4E43A83DE6A52DEF
            51CC79E9E108DBDBF71F44BD24D2F96CAEE57D184C968FE8685FFF0099B6BB46
            EA833A3FA3772DF8E3982E1435F56E3F9F5F21F9CEBBEE9AC5ED72D4AE7AE4B7
            A4CDA8C971F79D7579F3ACCA140F973DC95CB9EA8ED66B958933E5BCBCD6F485
            E6B285EBFF0050CD79679AFF00F7200004D3D19AB03E2F816011048004412001
            1048006F8F820BF9C648FEED7CF6D4F133C10685A368A91FDDAF1ED80051AEDF
            E4957BFBB657FDB59F998D42FE5CDC1FB7BFF7CFD33DDBFC92AF7F76CAFF00B6
            B3F331A85FCB9B83F6F7FEF805B40000D95F07B7F3ACB27F5CBFB87E84CFCF67
            83DBF9D6593FAE5FDC3F426000000000014CAD7F10D43F665FDC3F335AB3FED2
            EE3FDBDE3F4C570FF10543F6673EE1F9A0D59FF69171FEDEF7DF00B3000019CF
            628FE74BA6FF00DF6D9FA2F6FD120FCE86C51FCE974DFF00BEDB3F45EDFA2400
            731C3239092B98C11B5A6D236FECDFA5536EA9AFA3CA4FA16CD3622F9D6F8050
            B6AEDB32C0D98283BB9CFA265C1291F13A7A17C7F5CF1AB681DB0F58B684AE48
            9573DCD2635333F8B53A3AF065931E6A5EA75DDABB784DBD2F2AABD32A1356B5
            AF35F27B082C700E675D716AF38BE95F78E1000009A388F9C801104B80004412
            0017B68B7FB5CB4BFBD58FBE7E9768BFC4D4FF00D8D9FB87E69344D19EAE5A5F
            DEAC7DF3F4B141E1A453F8FF00A331F7003B7BEF1144B92E7A75BD4876A55171
            0D34CF7CEED4A7B14D84ECB7D7825B466B59ABF77DE13B552E05C4DFAD9A1425
            E1FAE34EBB6E98F6E44EAAF9998A25157557B5FF00A49E42EDBFEB9A97316C45
            7DE87476D787073BC50E6562876645DC30DA37BFEB29379DD916DB42E95476D1
            9E1C6B418BE4CA97527D52A5BEB5AD67335426CCB91EF33257B09DE896DA16D2
            34234B45C75BBFEB9557FCDCBDCB5EC158B66B0FD568D2A8F29F5ADDC33418FD
            7C1D181745933FAB565A439C8FF0141E8C8C1AD89E26D150A5468F17C5082DA5
            B3D2CBEEF8FBF81F0ACDE50FA8D62531870E79A0A3760AC956B41978AEF99650
            E9C0B439BDE4E02FDD345CA5D4F81E5F574238D0B2C742F0517D465A2D8B5D6F
            FF004A9A789684B88D063AB5860E35D1D3BD45CD3353A9C89EAA6BEDE6D72667
            69B868794D562D59DD4E437C685B2BE7F7CC2AB5B8B5ADC5F3AD65C16C5D53A8
            9290DF3C7EDA0A2CB4F537439015A5493073ED94A19F746D96946B4B772616FD
            C6DF56AAB1C1C7DB32EAD79B469D4965BB9186AB14397B9948E365E477CCEBA2
            DA9BF85B15744ACB985621703C8EF93BD837DA6AA9F2137E69095CF6E63131F3
            3193B7B93E9330747C87D3E1F4974D2C82C861EB39881F31C3C41A3FB4B51D14
            DBF3AF6EF044A41889EE34FB06CD6D6F4B6D0C42AAEEF9DEDCAD66B2FF00FE0E
            68BD62795ABAFC0EA2B06679BA2B4AF49B3FB245C3F12A9DBEFAF8F3DF20D88A
            AC3EB902447FA446069C6CD3555C3BF3719F03E8C0DD55F4F0F88952D57BDA76
            FE2CAFED217BF61F90AEA968EFDC6BA4C677329D63B8B5A0E0F9AC0AD5E70FA8
            5C32D86F916BCCA12FF4671ED7222A0D4DE8DE9599F86BEBC642CCB9A5933A24
            D2373E3E26D65FE8E4313692C95A254861CED9961076065AD4BCFD0DAFA3691D
            D619D13143F216A6A13DB9A0BBEDA302EB73F17E32C4D537B0A1A9BE8E65995B
            DA4795A1485A7D25BD351AE5A106225F323DC26CA3CEA3DB20BE73B3191BE9B1
            DBF6D07114247989A84FAB12555AFA6D99D2D68DD5A8D118EE32622DABAA5D4E
            C86A27D3BC668A6A3080D23B88359F6BAA96F934AA523B0B5AD676555BF216CE
            0DA3D09348B4DAF377035F79ADB9F3991767EA23959D4489E6F822F9E598DD06
            C06C9D033BA26D4BE8D9C0896D28E99557690B27FBD64794A2C8520DBD470348
            08E327D8228E43A630C3C3F03957E2686785E6ED9744D9F60D0987306AB73F05
            A3DCE33C4F3DA5F0C1DBF2AABA1547ACB0DAD6D52EA59AD68EC67C078B98ACAC
            08800037B7627F0732F68DB6BF743BD2E05D3288B5E119A691C6F1B8A8F03FEC
            EF871CEAC67FAE313F834F6D2D35B56C88FA357FD719A3CB617F1391278195FB
            199E99D06EAB72E46112ADFAC439ED2FB6D3D980693FC105B3A7E7D58FF323E0
            82D9D3F3EAC7F9937C33F51300D0CF820B674FCFAB1FE647C105B3A7E7D58FF3
            26F9800D0CF820B674FCFAB1FE647C105B3A7E7D58FF00326F9800D5CD9EF60C
            D27D9BEF25DE963CA9EB96B656C79E5E66D061EB260028776FF24ABDFDDB2BFE
            DACFCCC6A17F2E6E0FDBDFFBE7E99EEDFE4957BFBB657FDB59F998D42FE5CDC1
            FB7BFF007C02DA00006CAF83DBF9D6593FAE5FDC3F4267E7B3C1EDFCEB2C9FD7
            2FEE1FA1300000000000A4DC3FC4150FD99CFB87E683567FDA45C7FB7BDF7CFD
            2FDC3FC4150FD99CFB87E683567FDA45C7FB7BDF7C02CC0000673D8A3F9D2E9B
            FF007DB67E8BDBF4483F3A1B147F3A5D37FEFB6CFD17B7E8900117978257BCE4
            3C2CF09A6BC3FA9DAED2ED8A74EDF52ADAF8AA1085F06F3B67B25AF17B7EE75A
            4175DDCDB983B069AFAD9F7F0E03F37772562756EBB50AE4E5E7227495BEF2FD
            B5AF300A3E7C3860400009A51DBE9E8E1330686ECBBAAFB43D511074FE86B7A3
            A3D34B7B8194163D8366D4B50EF2A3D974A6F3955898DC547B19ACFD0FECF1A2
            16B68469AD1ECBA0539942D88C8EB2F211C6E3FDB00D12D37F033D3BA84797A8
            DA84F75B711C712233C9F5CCA11BC0F3B3D2109DFD56B0B5FEB8DF8423C44C03
            433E082D9D3F3EAC7F991F0416CE9F9F563FCC9BE6003433E082D9D3F3EAC7F9
            91F0416CE9F9F563FCC9BE600347ED8F0536CFD6ADC34FB8E0CEAAF58A73C879
            9CDEEDA0DCF8D19B8715A8BD86508420EDACA6566A48A6D3644E7F9194665371
            CC1A475161BC3A8BE998575FAF097BD8965D1DFF003B37F84E1D84160E14AB6E
            9AD41DFA108C0E94379FB9EBD5BBB672F3CDEC237B08418AAEAAF3F55AEBAB43
            9E691C0841C9579549EB8EAEEE1AF6209D2D8B7FDCA23B7DBC8EDDE76CD460CD
            7677A68EF2F342D05AF8174512F07E1AFAAD55BEB3117C181DAAADB106B695CE
            A02D1EDB5DC31885A984250B2438B21D81F9691F0F5167E7EA270E4AE34A69F6
            F9D0B20F32E4652DB71B5A168E7CC8FE90A86C58E890DFE05DBA8486E62E2D55
            BFE94C96967C882EA7BF7CAD542DCE35455969722BDB29B5C3418DA4E3A23E2C
            AFB4AF5B147726545A42D1E691C6BF60ED5E75844FA8EE18F451781083BD47FD
            E1B7245557FC21FE041662DE5ADDE3E7ED9E508D6BD459C6479E96A797DA417F
            49E3268E4E725993432B5AFCC2335770AC6C4B5E0DA37971D8D73AE833DA8AE3
            9F17717C68EE192A64C7EDBAA42BD694E7A35A3ACE1DB418EA8361D464AD32A5
            6119AF6CCAB19EA5C9A5AE9485A1E4219DC2F031D8D45749988991B91195C2DC
            771DF73BBD46CEDB75E897252225560B885B4FA332AD9F0E6604D9BEB6FC344D
            B3E539C7096B5B39F70CFD9E093ADEDEAAA6B34D6A5A4E7EAAC1F674B5B47290
            CF1085E416833A58187F693A23755D3E96FF006E2F9E41A4F860A3D03D4889E5
            2B22AAC39D19EF232CF3F17BC43ABF7C83332A374E5A1E47713BE53C9EA43763
            2FB545E1A3F525C0BFA94BDE702E4A193D036D79B493CD2A0CF72955B85556F8
            1715E42CF46A8333AE5263CA476D942CCDE59C8EA32EB060B362374E734F7D26
            32D4E8D855D0FF007CB2BF48645D5767CEC77F7663D5F21CF99931BCAD7DD2CE
            82BEA44417669BBCB66BC86F3E7419AD1CE6BFD8D277370C4F6CCF68F449271C
            9595D4A42D9FA8D56E667A72CEC74FC8632D5A7B08B1DBF6CC9A627D5A5F9D8E
            C1B4E66BDD0A03A59D051AE720C78BE73BD6C33BEAB446FBEB3A2556C946FAE0
            85EC2CE45B6D1D4AC4747D692449EBD111667E47224D32DAAE7ADEBF1A89D844
            63729BF448347768493D66FE75B73E61181D757E3DE5E8F823D460B2D99EA573
            5FA4C5EC9B35B25C6F35365E1CEBC0D62ED9B77B2A46422D876577DE236CBF46
            BABA49533317D3A42BEA360BA020133A33BCE694185F6B1D2CE8D64D07BA2CE6
            D8DF487E36FA323DB471A0FCED57A873EDCACCAA155585B52E9EF2D8790AF60F
            D45EE5BFEB3CBEF0906C1952AF4D95AD3A514643CF619D560C7471AFDB41ECF6
            7940B5F8C81DE930DF84FAE2CA616CBA85E0B42D182D07530477C039595AD2BC
            DB5E0BFC8ACF0C0BEECCD72D58B0642255A37DD6202D1C98C95ACC7D9FA88806
            FC692F85BB5CECF8AD536F88B0EE48E8FE90BE078DB7D34F0B8E845CEA698BD2
            24FB79D5F3AF0DF20F140007E97EC6D78D24D4886895675F7479FBFF009A4494
            6FBEC19059790BFC4DB8859F97AB76E6B9ED999D7ADBAE4EA6C8EFC47968FB86
            CAE8FF008477690D2890D6FEE3F2F53D0BE38F3B8F3FAE01EFA933447413C2A1
            A3BA91D5E957E2176C5557C1E7BD0E66EAD2ABD4EADD39AAB51EA31A6447919A
            1E8EBCD0B00AC8208E4260143BB7F9255EFEED95FF006D67E66350BF973707ED
            EFFDF3F4CF76FF0024ABDFDDB2BFEDACFCCC6A17F2E6E0FDBDFF00BE016D0000
            3657C1EDFCEB2C9FD72FEE1FA133F3D9E0F6FE75964FEB97F70FD09800000000
            00526E1FE20A87ECCE7DC3F341AB3FED22E3FDBDEFBE7E97EE1FE20A87ECCE7D
            C3F341AB3FED22E3FDBDEFBE01660000339EC51FCE974DFF00BEDB3F45EDFA24
            1F9D0D8A3F9D2E9BFF007DB67E8BDBF44800D62F08A561FA26CB575B8DB986FD
            0864FCFD1EF5784F978ECB15BE8EFBCC7DF3C15000000368FC1C76DB3726D4B6
            BB72119A22AFAD7D83DFF47FA0F08BC161FCEA68DFB33FF70F775086D001CC00
            00000020416B26168F180B3AFD2BF198C75E2BCBA2587350C2F075F46E51F5CC
            A3DA300ED3927E254783D97E671A0D52EA92B834890E992A14743F51690B317D
            524A28565F98E07568FBE618EDADC5995751E4E14B6A298ABD839520EEC16B3A
            7ED863C1952FD440ED40AC4AA6BE85C55AD9C3FD67570C3B043EA191D98A0D99
            C65B7F0D0B2F37AA54BBA528EB4DA1997F4BD8596E54ADE954A7D7D6DB5E0BED
            A3916755A730E4E0595DA6DC8B5B4889556F7CD77FB851DC830D8B4F53B1F75C
            09DA7250F313694BF9F6783DF28D0602E4D45A8A8EDAF8FD82E38744EAD31AA8
            D39C43D1D0BCF0ED953F253F4876A151DC2D6EAD7846420A7D6420B15CF436EA
            948EF2DFBAAA4879F453A2FA2848C302DF446724BBE6F8D6BEC20BA19B7B8972
            AAB390CA17C6B476C83D7253A8E9DDD2A2A33FA559510B2EA2495A19E94746F2
            14DB2A5218EB5517D11A3FB654FCBD40B6DA4314E8BD66477D65AF52AF546AAA
            F14A7D78770A7AD03A5AF995BD9CF4AFEAD6576AB75556A2EAB395823E85055B
            4F6B6E46ACB4C6F16B69E2CFC332A16DAFAB5522B88EFA0F0F328C59D27C994D
            65B88B4E0672B7A62EDED50A64B42F06AA28DCBC6D6B7CE9E9FC86A2D7BE2D54
            A15477982D13106DAD11EEB34D8EFAFB6826BCA29BE6A96B8DE851CE77AB1E0B
            69E2A681D2BE21C8098CD30B7EE467ACD225B1E3E742FEE1E7657A3753AF4D8B
            DC79683D209ECE715DE8EFA1679E5A84CF56BDEB0C77262C88B3359F74D2C983
            2917F99751F494447224F40B4B2A1D7EC6A34AFEB65079FA6F86872FA17A7349
            E9FEA64C56583DD390EA0C966DB3AE234BEED44F55D9CE04773B8F18B15E97EA
            19835219CEDEDE770C3EBE722CCE18FE5EBBAFD49352B597AE21DEA0BD85723A
            FB8F1B05178D84FB86BAC35EE5F439DB42CD8480BCE0B4BF6106F1913275B2FB
            261EEC46F696544C3FAB4AFDF48EDF71066030E6ACAFF7EDA47E84DDB37FFF00
            1B5FDC92C2DCFEB9058FD82E8D3746770B5EC16BF60BAF4C51FBFC8F70E61B29
            1D4AEC7FBD26EF55FE91D335778D0AD725E7A8D50F6166FAAFD09A01ADEBCF50
            6ADFAE3A9B31BFCB51F71472A91AEA8BFB4B24DC6D9519C34EDA5F7DE5FDF34E
            4DCED9751869F4773DB59A5E5CA3F9BFE937BCD55FF2847DC66A2643B64D0741
            9CE4826751719B5A1D65CE842DA5F60ED807B349F69FF06B6976B63B2EE7B49B
            66DBB8DFE3CE3A3065E5FB683CBAD68D87B5FB45A448F2E59F266426F925C446
            685A0FD0E9D17A331310B6253085A3DBE300FCB9C9813A1BAA62745799751D87
            5181D3C17DC3F451AB5B156CEFAC0875FB8F4F202272FF00A744460F1A81A97E
            070B7E625D97A6D7A3D0D7D866423300F25B0F59136AF567C1C5B4D6972DD7FF
            0003975E848E3DF533CF701ADF5CB4EE3B6646E2BF439901D473A24338005109
            2178910012CF88DA1D96B6E9D54D9D6A70A97E557AA56BE7E7A9F2179E08F60D
            5C27C9C0B00FD29683EBDD89AFD6344BD6CA9D9B4B479E8EBE7657ED99350BC8
            F077C1D1B4856345B5929F6E4A96BFC1FB95E44292CAD7C085AFB67BB50DE6E4
            B487D0BE05A3347B801D1BB7F9255EFEED95FF006D67E66350BF973707EDEFFD
            F3F4CF76FF0024ABDFDDB2BFEDACFCCC6A17F2E6E0FDBDFF00BE016D00003657
            C1EDFCEB2C9FD72FEE1FA133F3D3E0F6FE75F64FEB97F70FD0B0000000000052
            6E1FE20A87ECCE7DC3F341AB3FED22E3FDBDEFBE7E97EE2FE249FF00B32CFCD0
            6ACFFB48B8FF006F7BEF805980000CE7B147F3A5D37FEFB6CFD17B7E8907E743
            628FE74BA6FF00DF6D9FA2F6FD1200352BC281FCD5EBBFAE67EF9E091EF6F84E
            D9DF6CB15EF61E63EF9E090000001B97E0A9FE7554AFD8DFFB87BBA7839E0B29
            2DC6DA9E8FBCEDC67FEE1EF0004C00000000082C99058071774D7FDA73D3DBEB
            FF00AC3600C0FB4E43DF50E154BF329885FF00ACD2EF6656FD15E3376E7F98B4
            629BDAD27EB101A720E1920C7A8D3BABAD5E71C8E85FB4B2FDBE6AB3A35BED4A
            82B5A3347A54189D75BAAAD59B951797F5CE5683848C1AC70D4742509139C676
            2CB951A7CF35E9AAACA3EB9F7F03E94CFF000BAE23EA16A2E7CB5F3BEB5FD738
            B7CE2FB6B5978843DDEA33D853662F9BA5DABA0DAACE79D633C0EBF4A2CE8C8E
            3716F7B85AFBF73D1955A3D1255557BC5A308E8E75ACABC372C3D0D6C23DF3A5
            DB694CA7332B382C49DD76D6F2F81082EEAF5560A216686D6B5211CECF3A0C5D
            327A33452A95C0D217C6BEF951AC56FA61D752DAFF0083EE50879258BB075AF5
            9AF4981ADD4AC84FB798AA2B7912B8893FAD594A956C5561A7F1C55AD1EC719C
            B5BA5394A522530BF893FC685A0E944B86A3115C1297823B1D82EF0C16676322
            460D27A2AD493A2F457D0BDDBE85A08E6B470605D4CDEB164A77754A732F7B67
            612CD9158FC9D59D59535FACAFED1798F9CD167E7F50ECD1FF0087C4733F9E41
            753DA7CDC946F2955543DEC10A3E9ED63CA6D6FE2F02179E6535C8674145CABC
            77195E0B5693205E08CD9A27EDE836CE89FC571DBEE20D4CADFC66B76E52BFEB
            10B36EE023084D37EC12F64E33A20BAE7D44057AAFC52D230FA8A80009B0D0B0
            3A8FFF000759E7BEA8B3D5AFCADA3FEA56B3D0D73A7349E7EEB0230D41AC7EB9
            64619988FC8A17F512A6532FF98BA8FA4B30DE3D9E1EDF69DD3FF468C0D1C375
            B66C5E7A7908D572D97FCC57F69B666AB7FCB90BFA8BD75211FF00966474F70C
            28B5E6BF3666ED42E3B665F4184568C146939D88FE6E8C7E923BB4FF00A751F5
            1CE9361290ACE9D1FF0056835E11CE9361682BFDEB89FA932B914BD12247E928
            DD88D8D1553116ACA3F7EDA5FE84CBA622D5947EFB47FD492466FF00FE3CBFB9
            2612DCFEB9058885F017769C7F1EA3DC2D2472172E9A2F0B85AFD21CC364FF00
            9EC7FBD26F555FE91D336BBF228D04D6947FEA0D63F5C6FEF78D08D6F461A875
            5F7CEA4CC9FF002D47DC51CAD5FF00345FDA5826E86CC0BCF4EE3FBEB34BCDC8
            D95DECF4EDA6FB8F2FEF9A7E5B2FF9BFE9378CD547F2847DC66D5934FC9D23A0
            974FC84FCBE473AA381C80867EA267B3D8000000001C2B6D0B460B42168F6CB0
            AF6D10D28BFE2AA2DDD6252A7A17DF65083219C2B436B00D02D6FF0004A68EDE
            689155D3296F5B75073923A38E31E5AED15B3ADFDB37DE4AB46F589C0E71C490
            8E47907E9150B6F9F8107933E18CBB6D8A95C76D5B905F8CF5620A3393873A11
            ED80798BF93FF904D5CA4002B16DD59FA056E9F58617C70A4A1E41FA57D22AC7
            97B4CADAACAD79AE55362AFF00D083F33711B71D90CB68E7CF03F4AFB3FC07E9
            BA3167C17F9D14A63EE005D175233B6AB0DF7E03FF007167E68353995B3A8771
            31D3D18A91527D0BFB67E9BE6328930E430BE55A1683F38BB545B6FDA5B425F7
            4A7DBC3C55B94B651EC67C00187C0001B27E0F7DDFFE2B6CACD7F3CBFB87E854
            FCD56CE57F234D35A2D4BC5FC10CC1A9237D9FD1ACFD1BDBD70D36EAA1D3EE2A
            3CA43D06A2CA1F65D42F9D0B00AF03850BC8E6000219FB033F500532E4E0A0D4
            3F6659F9A0D575A17A9771F8B93AFBE7E88B687D4BA1E976905C577572522335
            1602F0CFB6BEE1F9C0B86AAE562B736AABE695256F0052400019EF61E8DBFDAB
            34D19EFD6DB3F44ACA3769437DC41E07F834ECF7EE7DABED47D86F3451DEF282
            D7EE1EFC006BA6DED6C3973ECC5784561BCD6C46EB5F60FCF2AD182F03F4FF00
            7CDB112F6B3EB76A4A5F99ABC37E12D7DCCD181F9B8D60B0E769AEA5DC767545
            85B2F53A7BE8465DCCF8002C400006C1EC317CB1606D2D685566BFB98EF4C445
            5F4FBE7E86A33CDC969A7D1C8B46683F2E54D9D2A9B3199D05FE966430B42D97
            51D859EDAEC37B73D95AAF65532CBBE2B91A95745399446F8C3D8759C00378C1
            D36DE43C942D85E7D0BE3CD1C87673E10098219FA898040867C44CF9F94148E3
            5A33498FB576DDFC21B426C26D19AF739A3EA190CEA4A651263ADB5F23863EA3
            1BCFC55B0A2E613DE524A1E49A74DC6FC27B2DD8ABFE10C230C3DC30BCC8CB65
            6B8AB471A0D80ADD11FB0F50E5D29FE089515EFA318CF52ADE5D36ADD690DF9A
            7B8CE469B19747A92E1BA74A5A95246AD09E2BDC92CB1F8F0CD1C0473C145C14
            1B6DFAABB9B9C1151C6B59E54B4A372CDFE4C944546B59D7B62DB975E7F373CC
            C7471ADD2A170DC8DA18F23D1F0447639DDEF92B9EBCC4663C8D47E9C1A4702D
            68ED969211823CE0427AFBD66259657397E65EE1DA92A74142DEA9456F9D1BE3
            B576BD9D6DD478F9380E2B5519D662A3DB1722FF007DA5AD7DB78F1DE79FFF00
            47C0AADBD318A9435D02A3DBF42B2DF9F4D5D3663B16573A17FE83AE879C8CEA
            16C3982CBCE4C662EAA3F5E630EBB151C7ED9EF81F1D5634E7B57628B2BF26F0
            7213710B42D685A30C0861F487B4FA8CF61E0A6CEDB352950FA12B6252D0AF7C
            C9BA635BAC555D90C549CCDA638D0B3164642E52D084233CD781976890D167DB
            8EB8FB9E770CCB0A8E0D62D743BD669B73743A5D1EF2F0D3AA539756ABA256EF
            38F4B673FAE6D1AF8D261FD9E2D8974AB5D55CA8B7F1BAA2F7DC7DC32FE7D0EA
            7C474EE5F51FD8F4569A59CE772CC4CB9CA4A382369CC4C81337A302712CF3F3
            58D79EA0D6FF006959E803DE89679E9AA8F759BF2BAE7FD62D04579A0BFC8B48
            FA89472991FCD1D5FD25AA8E4377766A47FE9CC2F70D224721BC5B392373A690
            7DCCCD572D91FCC57F69B866C2FF0097211F5176EA17F26A5FB860E5FA53395F
            EBC2D991ED9847E78D333B57FCCDAFB48EAD0F92A08E7360E83FC591FDC35FDB
            F4A8360E8E8C2971FD84195C8946B7A47E928DDBC5A2ABD3F21893575183B1DF
            32DF4FC862FD5D673623B9ED929E6833D7A03A60682BD1390634EF158B19EDCD
            C70BDB59452A56ABD8566139DC78E4BB617D3AD4757D69241A9235C359B06BF9
            3A0D17DA123756D4697EDA33378399C34EB6A580B8DA8687FB0FC642CEB6BF11
            E6295AFD26272CDEE856B47A9261936D76549285DAEB633E459A95D8366F6489
            99C59B07B8BCC8DB2FDEE8D51249B9988EA52546CE9F57C87CEC041D2073516D
            5FF58956F5955DAE415A3AC4280FCA467EC20F19EB1E156DA5E055E6C562740C
            1879C423CCFB67B1BABBFECCAEEFEE495F7167E68AE1FE50D4FF006973EF82A9
            B81F0B16D35F9F53FF00C11F0B16D35F9F53FF00C134A8006EAFC2C5B4D7E7D4
            FF00F047C2C5B4D7E7D4FF00F04D2A001BABF0B16D35F9F53FFC11F0B16D35F9
            F53FFC134A8006E2D7BC289B4ED6213B158AE4387BC460B5B31906AD5E1785C7
            7CD7A45CF755624D4AA72979BD2243D9ACB7C004B3E1220EDC286FCF7DA89118
            5BD21E5E08691DB00C9BB3869D4ED57D69B5ECE622ADE4CA9E85BC842391BCF8
            CFD1AD0A9ADD1A870A948E48B19B63EC20D07F05DEC84FE9BDBC8D65BE29DB9A
            ED619F8834F238D960F42D9E6E400EC1E1FF0085734ADEB375F7F0B9B8AB444B
            919DF6F70E0CCF700D64DBB76786F687D16A852A0C442EB74B475A80BC38F3EE
            007E7C8158B868952B6EB32A875588F469715782DA751C6828E01CB9F1666EB6
            CBBE12EBFF0041E8712CAB8E9A8B868517819DEAF8D947B0692000F69683E183
            D9FA64347956DFB861C8EDA10842D0557E17AD997F35B87FC141E22800F6EBE1
            7AD9A7FE1B70FF0082828576F86274320425FE0B5AB5B99370E0DEA10841E310
            00D9DDA976E4D46DA65D4536AB9D2ADF42F3F27475F02CD675AF3529CE95F19C
            400049044B82CDB56B37CDC30AD8A0445C99D50790C3284007A2FE06AD375BD7
            6DCBA8CFB0BC188DD4995FBE7AE2604D8FF67E83B3C68CD1ECE6DBFDF35A112A
            A4BEFBEBE733D80759685AFF002F0F6CF24BC2CFB37D569B71C4D70B7E96B5C4
            9BE62A5B94722FB0B59EBB16A6A45876FEA5D9B53B2AE68A8934FAA33B95A160
            1F985E969C4FCA8206CDED87B1D5E3B34DE92308AF4FB6A6AD6B853908F93D85
            9AC801347228EDC49F3A14A44E8B296CC86791685E0B41D1001B1161EDD5B4F6
            9EC56A0D1B5367C98E8E042272FACFDF325C6F0A9ED3B1D086DCAB407BFF00B2
            834B0006EAFC2BFB4BFE7D03FC11F0B16D35F9F53FFC134A8006EAFC2C5B4D7E
            7D4FFF00049FC2BBB4B7E7F03FC141A4E00378A0785736977A6C76DF9501685A
            D19F993DA5B56A0F556DAA4D425FA6950D87D7EFAD199F986A67F1945FD7367E
            9E6C3FE45D0FFBB62FFD840063FD6BB01FB9E82B9D4DE0A842F3CCAD3F70C0BF
            CB080BA6CE6F094C702D2BE741B90B65B7DA4A33CD06BFEB1E9A4EA0CF76F4B5
            585AFF0039888FBE43999566AEA2D79F87CD26F5685C298FF937BF4A8C091F4F
            6A31662FCA2DE11585F32C8DCF7230CC5F23D1F81A473AD064D667B773D05D43
            0E60EAD187B79985EBD449D4A9AF30FB0BF7C8163BAB79DE9CAE69268A4CAF69
            3BF9BC7724A667F4633C14473CFB648C99BEE1E1E05C76231BEADA7D8466512B
            6F6FA53AE7E98BBB4D19F8E4B95DC8C5992579CA5FBE53473301197D79CEAFD3
            A4E22B16DD63A28F310FA397917ED944ED9CABE0495569D7B4CBC9651211D259
            775E14A616A4D669ADE6CBE8E3C0B3F3C168EF97C69ED558A97EF1CB46F90B47
            02FB85C1034B22227A9F9CFE71DB5E65A2E5A22EC74D591564D2F5C691DA51B4
            F6D9E3F2C5491C08E4CCC83695065EA5DDB1E9BB85AE954E5E7257D85ACA774C
            59576D719B56D56D68F1703CEA3910836634F6C6A5593416A9D051E77E79DEFA
            CDE6C7B4245627A2A5311EE92467765C78328D587CD5FED2E6870DB81151162B
            3821BE0424EC71EF0ECF8FA0F874BB68C1A468410EAF1C5CC7C71208DE132643
            A798A80A7CC7B08AEFB0859E796A13DD66F5ADBFDF92B37FEE17911A9729F5F6
            10B3CEDB864F5CB86A12BE91E5AC87F3357ADA6904C1946CFE71D5FD27511E88
            DEED076773A7D4FF0070D0E6B9107A07A4B0FA9D8D4C630F99418DCB0675C875
            6657361ED11908FA89EA43DB9B7948EFACC34658D537B0A6C76FBEF189D7C0BF
            A845F9C327AF5CE8FA126996B23444D672C3466FA1BEDE66C3D293853A3A3D84
            18028ECE75C888FA478D858DD38464FB86EB912CEC90F18DBB17BDA41D87390B
            0B55236F28DBCE8E6417EF4FC85A9A82CEFA86EFB08CC972F98DD7A14847D26B
            94C5E896859849676E1BDB99F1DCF6F33A4B5865783ED1C454F5F426A17E9C49
            55C4751B36369EBDF42657DF41ABFB5D52B09547AAEEF9F360D95B7A4F59A4C7
            7DBEE186B6B4A6F59B4A24EDDFA078ECAACFE7AD9EA23D0934BB45EF297035F7
            9A84C9B05B25CFC2E39B4DEFB3BE35FD08C33325ECF75EF23EA2446FB3351B82
            25B41D43157696B279BE23F9BA2BE941BDA391398471A09A13E23A770F81CB1F
            02CCD5AE3D32BBBFB9257DC59F9A3B9BF8F6A7FB63FF007CFD38DD56EB1725B9
            53B71F7D686AA919715E5A39F05A3034227F81B74A27CD9139CD46B850B7D6B5
            E1C07D078DE0F62BE05BD24FF99570FD840F816F493FE655C3F61001E3A83D8A
            F816F493FE655C3F6103E05BD24FF99570FD840078EA0F62BE05BD24FF009957
            0FD840F816F493FE635C3F61001E3C608EF8C7F2F4711ED152BC0E1A090D6972
            75E3724CF6178196EC9F0716CC364BAD3E8B47AFAD8E3F8DAF300F13F48B4075
            635B2A8D53AC0B467CF4E782E42195EE11EFACF537642F0625034C66C4BF356D
            B66AB5B638D983F32CACDE5B62C9B56CF848A75B140814D651C18468C84171E1
            EB00E8B30E2B2D34DB0C210842304211D82A200008608C7764C0079F9B76F83C
            626B3487B5374CA2468772E19C98E8461D73FF00FB3C85BF34E2F2D35AE48B76
            F5B76652A6C55E0B4486703F4EEB42D7DB31BEA8ECFDA51ABF17717E59D027AF
            E9B0C17F6C03F355823B7C0711ECBEA7781F349EE1DF4EB02E79F4490BE465DE
            364D70B87C0EDADB4D7D7E46BB68F52467C18216800F3DC1BB527C13BB50B2EE
            ED8A540791DF44941C1F0506D4FF00F0381FE65001A580DD3F82836A7FF81C0F
            F3283BB1BC135B4EBCAF13F129ACA3DB79001A44CE1971FC81787E43D0DB67C0
            DDACD53752E572F8A3406BB68C16B59B2BA63E085D19B63753AF8AFCFAF4B473
            B5C8C807925A69A4B7DEAD5C0CDBB61DBB32AB2DE5E1E699E047BE7B05B0C783
            EA95A0ED357E5FEC333EEB7D1E650BE344636AF4D344F4C748A0354DB0ED2814
            D4B68F4A8678D7F5CC8187AC0208E7398E14238107300000016A5F3A75676A2D
            BD22D9BC6871AA54F7D182D975199E5E6D27E097AEC39936E3D0C7D12622D79A
            29CF2F05A0F5B8E1DCF73A403F3317FE916A369754DEA55EF6754A94FB3DA799
            5A10B2C9C32EC1FA75BB74DEC7BE62AE25DB6AD36A485FE71190B5980AF3F06F
            ECB779A96FB963A203ABEDC45AD001E02E1D3DC207B5B58F03CECFB52756E41B
            9EE181EC34B416E2FC0BDA439F06A4DC987B8800F1D41EC57C0B7A49FF0032AE
            1FB081F02DE927FCCAB87EC2003C7507B15F02DE927FCCAB87EC207C0B7A49FF
            0032AE1FB0800F2029BFC3E3FEB907E9DEC6CFF02ADF47FF00A545FF00B08343
            63781AF4A21CA6A537A8D70AF72BCF05F4238CDFFA3D29BA3D26151D0E2D6984
            CB6C217EE2002A28E4385E8EDBAD29B7119A0ED9F3A7C5FF00C9E1C6FA987862
            3C7C381AF7A97A332E34F55C76279990BE37A2761662E5CFA74C75747BC62753
            9A8E0C24239FDC372D08E0E36CB4AF0D34B76F34FEF8C446F7B0EA11C68228BB
            32D62557F330F63A6E345BB1C8E94B32787ABB8D4AADE9630F7C6A80FA30EE2C
            B1E7DA55F80EE0FD35E5FB68E43616B7A217C5B0EADFB4AAA899111F33239CB6
            A4BD73D296B62E3B4A4AFDB678C8765DB75FA3EA43AD6B253A6DDBAD1EE9DD5F
            F62D1B1E953A352EA129F8AB42B73C063A79183EBDE73E667566F3A34346EDF8
            B2632FB8B670289E5EB2DE5FA042D7EC326159C67A16AEB47517B0EBEA61E756
            B4F231543A354A62B08AC2D7EE20B8E95A5D5F9FC7291B94190A1D61B715BBA3
            DBF31E5FE863153816DEAA5C2ADDC1A57935A5FCEBDCE83251A995AA8AF44664
            A932EE5211F14A4A152A8347B19289D515A37BED95DA551EEAD4E94889438AF4
            3A67CF485F3AD0645B3367E891968A95E2FAEA5239F05F220CC14DA253A95093
            169D050CA11C884923DB7954BC5EF3B5557E9232ACDE4D62BF08FBDDF57696CE
            9EE9D52AC6A7222C1613BDEDBAAE8E3597A60DE03B27CE86F0E9FF00DC9C22C3
            66033D3610474FC97A5BCA79E56E3B67D00BD3C020B57882CE25A322902D1D4B
            9888166D5A538BF46CACF3DE4F1ADE73BEB378F684AAB74AD399A8CF8E523728
            345FB3BC212CCA7B5CB4328278CA48DD388EC95FA8A851E1AE7D522416F9DF79
            083D10B563753A0D3E2F260847DC34334AE02EA57E5298DDE783C85ACF40E1F9
            B651EE195CB38DD365D78C0E6C49EA4B69931D6ABC9CD4D3063AE8E9F11796A8
            BD9D45A63B8594BE3E039E73264F9AAEBA5B5051A20A4AD5A51B7D71C26FB8BC
            CCF4CA3CDA3A3D4618D3D677D71A17D8420CDA8E8FC5E3F5138E4946E9D216F7
            D469F732FA927405A3F1947B923759A73AC7B056FA3F19C123F1A7A7C64B15A8
            DE6E12D9F5182615A17ACD6B9E8DCC8758EE2C8F3953AF43EA75A96C7B7994E4
            1C23568DE42A0EB3E9C496E2AFA9190668D379FD72DC69BEDB1C05B9AFD4AF29
            69DD41BC3D0216B27A51333624452F3B9E94DD6EDE9B4D7396532B41D7768C9F
            6E5A69FB3491EE2BF6755F07BD2B3CDF5E79EEFD82E3B0EA5E47BC2953B3E492
            828F5B81D42E1974E5B782D879681197D5A534FF006D1C64368D502723E8C4EA
            692944FA669F5A0F4969527A24C069F476D076302CED2BABF966CDA6D47799A9
            C8C8C8BC51DB3A860BDE6A2A17EA39026B3D094B47A4ED83E1F4C814C0000000
            000000000000000001F003E80000000010C564C004013001004C0070A33C8E60
            00000000000000000000000000000000000000000000000040990EC0075D7BB5
            FE2DDE6751EA6C17FD23083BBC64FA7A0A0BC118FC50305ADBE0B2DF93665B92
            78E5D2A33CAF6D941D76F4F6CE6792DDA723DD8C82E8F1F40F1F416DECF8BAB5
            E82A79D7FD652A2D069503822C28CCFBA82A08461D1E6F00B420978BD6556D86
            DBE083C2DCC5CE6B3EA17C07608132ECF87CF1741F4000000020B016433F51F3
            1C7C01ACFB5A5630A5C2A3B6BE77B359AB59F17B0668DA7EB7D72F2441CF3445
            418697CDBC39AEF899E6AA8BF03A7F2FA0F94A3231F5996B66FA52E7DEE87D08
            E061199BB1863F88D62D92E83C553AE2D1C19E08364E7CC44661D7D7D84664A3
            68B3ECDA162F2FEE21ACC097E7AB8A423B4C2D7CC9EB970485B6E70365097C09
            39A7BDD667C87FBEB59C283902BF2D53EAAF48F52CD8A023A119092FED258CB5
            CC90FF0070CB98F8FF0017418FF4A626E290B717CEB597DFCA83AF72D69BECEA
            135F5EE235AC3DAE5ACEC9D779199D820B245C70F1C0C6984B50A1F53AE2DFEC
            2D059E85EED4650D57A6E6C3539B6F917C66314238CE23CCAA72E9D5D77D2B24
            EB7DEEBC42EBD3AA9371AB2B63E9F80CCBD835DE8F27A855A3BFDC5E66C1427B
            ACC569EEFA099F262A9E6296EC2F49AC5D11BA4F21CF51A27ADF41F23DF937CD
            E0894BCD063C5AF1362B6B1B6D71A453EBE86F817E656B35D7E6B8CD5EEC89E4
            6A8EA4E83B367FB4690D2BF49B7BB2A5CEDCFB3D54771CCD7057FE833DA11C06
            9A6CC172750BC974A5B98226A383DF37233E426AB26779FA5A30EE4902DF14DF
            66D65D47AF71DE001BA1A780000000000000000003873F51CC70AF76785838B3
            F10E729F52AF53A9A8F8D3C83869F7251EA4AC22BC851895D620B6E7416EA759
            EFCB3DA75E8DA578A4D7AB0DD128D36AAB6F3EAACADEC3BF8151E72837E7F236
            B7C1FD01FF00B864D95F50F079FF0052F0C7D950264883FB9E4C5A985E19EFB9
            CE2F866ECACBC5FB9E4CFF0018F39F436A5A6547D738F2B56D8DF5B2898BEB99
            A33E0CCDF8FDD3BC15EB4FF1023FCB2CAC0DBBD92F6BDA3ED5D4EAC4EA3DBEBA
            5792DEDCAD0F2F3CCCE9725566D2A8936A34E83D72446656B4328ED9AF1B1B5C
            9B315C34BAC7FE1CE0F568EC2FE39E6568E3366FBFC001A1947F0AE59DFBA433
            A797758F328323AE75292B90BFE0CBF6CDD5A95E76FD1ED49178D4A732CD2A2C
            3EBAF485AF8108C333CE5F09F6C78E4F617B40E9CD2BE3117CF56198E8E3F7CD
            34B936E0D5EBB740A0E82CB96B5A18F30B9685F9E798EE2C03D1BB33C27D40D4
            BD508FA736269E4FA93AFCCEAA8790BEC77CDE58CF2D6C21C7D182D68E43433C
            1A1B1FB1A516935AB77AC1FF00CCB5B6738C85A3F83306FB73F9C6C035876B4D
            B7ADFD9527D320D62DC9352555119A16859AF5F0CDD8EBE3469CCFFF0018C75E
            19B47FE63B3F3FA15994361CB3B64DAAECFD6FCED4E6ECFE8ADE19BCB9D31085
            FDF00BA34D3C2CBA3B79D72250EBF4793415CA5A11BE7979A38CDE4A6D4A2566
            047A9417D0F4494CA1E65D476D0B3C13F082D2B49295AF0F31A34B808A575642
            DEF272F3677FEC2CF66B64E5CE7B67AB1D739C5E7E4A639FB980052B6ABDA8A9
            5B2ED9512F1AAD0DEA9352A4F55421A353FE198B2B8FFF004F26707E98B8FC30
            C8FF00D09A2211FF001547DC35F3C1DD67ECECBD25BA2F8D77A55356D53A661B
            D97D800CD14DF0CC69CBD2908A8D873E335DB5A1799BA1A0FAFD626D096922ED
            B1276FA3F23C85F3A167999B6ADC9B0C4FD2590C68B44A57E12A1E46E571D0B4
            2F032DF81B68F5C8761DD1529D1DE453DF988EACB5F2007A11785C8DDA56D54A
            E37119B54E8CB7D68F70F3D1EF0CC596CAD6C7EE79316B42FE98DF0D6C47FE93
            DD7FDDAFFDC3C0AD96AB1A3541D5A54ED778BBEB7305E7C19F1807A0BF0CF595
            9FFB3999FE31B6DB28ED3F4ADA8ACF957552A86F535115EDC2D0B34A57A9DE0A
            F4257FF97119FECCB371B645AF6CF55EB2E5CAD9FA26E68FD67CF6085A38C033
            BCC98C438EECA7DF432D328CD6B5F70D22D5AF0AF68ED8172CAB66DFA34CAF3B
            09EDCBCF35C08CCDC2D48A6CEADD837052694E612E5407D967DFC0FCF9D9EBA3
            E86EB4C846BBE9EC9ADC48AF2D1260BDC0B5F1F3A003D0D5F866ECA47FF4E667
            3FD31B4BB276D5D4ADA96DAA85C74AB7D74A453DEDC60B5E669EE945F9E0C8D4
            54C7832ED28D4190FF003C79D9F02FDF37DF4474D34874F6DE5FEE49060334AA
            8AF7F9C45E685805F158AC41A0D2E4572AAFA19890995BEF3ABEC20D18D42F0B
            BE90DAB704AA35BB6FCCADB51578758697C0B3677699B3EE3BE741EF0B62D27D
            6CD4E6C05EE568FB781E17E8B57B4F745B5225C4D7BD36935B8EDF995C15F02D
            900F4211E19EB1B0E3D399F97EB8DBDD96B690A6ED33A78BBFA95477A034893D
            5B059A6FA5170F831353BABC445B9028F2DFE0EAF3B3460BF7CDF5D25D3AD3CD
            37B51AA3E9B53A346A53FE791D5D79A17ED805F39FA867EA1D83A932A1121B59
            BEFA1082C1F7D9868EA3EBD8342D7C0EDE7EA25D05BF1AEDA1C97770C4E42D7E
            F95843C8739165B43A9439CBFCB3BA8FAB65E6F9A0EC61EB2780F1F40F1F1993
            3E68187AC980550430F58C3D64C1E3482187AC9807B000000000070AFE53A532
            4B70E1BB29CE9E042333BB9FE4F118D35B2E26EDCB266BFD0E60A5B3D2847D73
            1F5094889196F2FB4AF4F8CB97290CA3B8D35D45ADAEBD7954EA39E79C95E1EE
            16EFCF1F16BCD6B5B9CEB3B76DC07EB15E854A6119AE53C841CC2BD7539BAFD6
            B3AE59422934CD1E841BA1B39507A283A7D1D7BBF3B2BCF2CBCEF399D42DF94F
            B9C19A303B96AD358A3D062416D1C0CB38166EAD54BE24D41439CFC6B267B9E6
            22DFB655F669397B15AEAB575AFD4A31BE7EA268E3385EE42A34787D7EA91108
            EF9C770A32E7CE4348EFC490E4AFCBB1A8CD167C3EA746691EC1702390E8C08F
            D0CC5431DC41DD5F6CEEFA2C6444A7B2CA7B50449257D4796B3B24164C82CCE1
            40B6AF6A6F44FA2486FB7818270C383B86C6CC6BACC75B0E76D0600B861AE0D6
            6445EE2CE66CEDA3F829A9E8373B4E4F26713A48EFF6F333658D3FCA144697E3
            E4E0309BDBBCF765FF00A5155710EBB4E5F2760D4F286B18D36AE9617C5D2FEE
            68DD789ACE5D7EB67F08AC3A823A119BAC237C8346968C15BB70F496AB0DBA94
            39105F4668790B4749E7D6A15BCFDB776D429AB460843DC1EE76097332699A5D
            4CCC0D9729AABAFAB01674AD2AC2E8371C2AAA1CC3AABC878F436DBA9315BA34
            59CC399A1F650B3CDC47E9398DC8D9A6F0E9AF5B49A53EBF8C53FCCAD1EC1E32
            D6A5D17951165DE6AD1FA8844F47699E0FA40136106930000000000000000003
            8568E23981F31FC70062EBDAC9AAD564AE742737DFA2594DB6EC0AE33516A74A
            7171B05F221665D218A08F5EB0213F3BDA5AD5ACC8A2A8EA19E89165182108EE
            144BFF00F91B5DFD81FF00B85C7D1F2147B8695E58A1CEA56F305CA8CB633F7C
            DE9B6538212831C7E753436D2D3CBDB5CE3DB9A9B55F26DBF2A62FACC8CF0C38
            CDFB46C7FE0E7E952D7FBADB3FE64EBCFF00035CBA854654EFDD2908DF3CB5E1
            B93A4BF02F4E4726A523FC12E41B81B1B691680E97D36B6C6865D68ADC79AF67
            31687B3C166CBAD18FC9D8358362DD8FDFD952975882E5C7E52F2A3D9F21B1B5
            E8D5193469716952911A6B8CAD0CBCBEC0079EFE13EDAF5769511DD0CB127675
            6ABA377555A3B08EE1A2B5DD8A757AD3D0A83B42488CBE888FAF7DD5128F3C86
            3E90DF5A6F82EE756F5893AA1AA1A86BAF2DC9FD764B2BE3CFD837CAA5685BF5
            2B5DDB2E752997A94FC6EAAB8EB4706180069AF83736BD83AC162C7D36BC6721
            172D119DCB39FF004960DEDEC1E765A7E0CAADE9B6B235A9DA75A8CBA6F5598B
            94CC4C3E6D6BE43D068C996884D225B99C8C38F0EF807949E19CFE51D9FF00A9
            59616CD3E0D6AAEBC69152B5198D425C06AA28CD11FB86F56DA5B10BFB55D529
            539BB9D14AF27230E346665ED99B4597A09A4B4AD39F2975FF0027230DEA1001
            A79A6FE07FB2A835B8F58BE2F59358698790BEAF8702CF4228344A6DB7468940
            A3B086615399430CA11D8420AD7E4FFE0E25FF00A003CFFF000C47FB09A3FF00
            7B23EE1A9BB306825C1AFDB25DF743B6179D4E9D311299657FD270EC1E956D99
            B2EB9B52D810ACE62B9E4A5C599D6B359D2D8C364E5ECA96D556DF7EE0F2AF95
            24E79E001E416CBD6F69252F5A5AB1F68CB71E4475C9EAB9BCB5B3B97F3ED9EF
            2E9BD9F655996A42A369ED361C3A26E50B8C88E8E05A0D4CDABBC1B968EBDDE8
            8BFED8ACFE0F54968F8E608F4DED9B07B36E97DE9A3DA771EC7BBAEE5DC3D478
            21C95F3E1DC00B975C3FD945D7FDD8FF00DC3C0AD96AC0D2BD48D57550357ABB
            E4AA274A16BEB0A5E1C67E836F6B6FA2EDB4AB16DEFF000F28C65B19F7333CCD
            5F819272E42DFF00DD2B0E3CFD080777FF00085E0EB4216BFDD6D9CFF6937176
            42D31D16D31B2A5D2B45AE3F2C5316F66F3A87B3E334ABE061948FFEA6A33F6D
            93743636D9757B2ED9136D57EB9E525CA93BECC033EC97D88CC2DF7D68434846
            6B5AFB06AAEB1C9D84758DD760EA1D56DB93391C1BE43DB9791F5D06CED7A9BE
            5BA24DA567875D8CB8B9FBE83CCAADF81D27562AD2EA5FBA36E7AD3CB7F0DCF2
            00612DAAF66CD936CCB4A5DDDA41AB11A4D4185F99A6679E66C8781E6F9BC6B7
            66DC76E562749934AA73C85C6DF71E1EC20B7A8FE067891A6A175CD4A5AE276D
            0864DF8D01D9FAC7D9DACB6ACBB120EE5AE793217CEF2C0321556A50A934E915
            1A94843311842D6F3CBE4420D42D60A6F83F35B339D7A566DBEBBF9DC77B72BF
            F41B47A856AFE1CD915BB45B7FAB79521B9173EE6683CCFF0081867679B7A9BF
            FF00080605DADB678D9A34C6DC45DBA2FAB0CD5652E4A30A6679FF00ACDE5F04
            EDED7ADCFA23508B734A9926253A66E21BB2179AF03165B7E064A3C6A8C77EE6
            D4679E899F1B2CA39CF40F47F476CAD11B36258F6353BAB41679D7DB5AFDB00B
            EF9D059D7CDB13AB71D3D45F52168EC77CBD71E822612AF4B6AB11150DEE2566
            5E5B0BD6830940D3AAFBD2908948EAD876D0B32C51E1F4D36135156F2D6B4239
            CA961D3E31C0616DFB4A25035797D45DCBA8BB3799CC81DB260DD4C700000000
            000000000000409807596BE135776AEBABE3112DC88E7E99E41B33527DB890DD
            90FAF85B471749A07AB573FE155E936A2873CD217B8648F7306A5E529DD04735
            9BEE5B52BCF55BACBE282CDE432D6CDF6C22B77D35517D19B50919FD73112CDB
            AD96AD5F26DB8F565F6305CD5E685FB045D6543F3D536BC7B497B302A5853690
            EB7DCB33C67820C2B7CD4BCA55975BCFD01976BD3DB8149912FB88CCC0532639
            326BB2DCF9F597F9D95743711AA6A3EE20EB5A37516A7CEBA0BCF4BA9BBEACF5
            A5F22105A2BC16B32B69652BAB52FAF2D1C6F91665952D752AD34E76A0D86E09
            9D088AC3D464242C99042099DA6DE1E187811A130082CA80EBE1C2627D57A6F5
            69ACD45B6F817CE658E973C5D1E3F116BDF14EF2B515D46EF35A38C8F3306888
            AC515D6BBF9192A549F2B2D06125A305158B56A4E536AD1E5ADCE0CF05949C30
            471F38E338E604B5D2E521E4F242C92A4B4896C69362E3BCC3D1D2E239166ACE
            D51697539912E3618E07FCCBCB360AC4ABF95690D21C5F9D4702CA6EABDA4C5D
            B6A48A738DE6BC383DF3B2E421173DB88791F152351A45B939743AD257D86847
            23BC6658D9D6EDFC1BBF1A61F5E0D4DF32BFFF000314CF86E439EEC17F816C2F
            059CD0263F025353A2AF07985E68590BD2A62E93524BBE93A5AB51115AA529AF
            5A4F4B5890DBC8DE23A7C680B57098EF482EF45D76BB551DE237B8F421DF7CC8
            E859D2D4F9889F191250725CD8CB83317197DA73F47C87D20826640A00000000
            00000000000000003870E3E73980070A10B4239CE60002187AC61EB260020B47
            8C86E4E60010C3DB187AC9800861EB18F8B90980000002187AC980010C3D6430
            C0E60000000430E22600070E28398000E15A322787AC9800861ED90423139800
            430F590DCA3DC39800000003E78BA3FA8FA00000000000000000000000008105
            A8974FC8703CBDDF42DCFEA29E38F86F3C7C7618B35EEF3FC18B2256E1CC244A
            F328E334816BDF2D6E39C7DB32D6D157CB9725CAAA3B0FFC521702FDF3117072
            20E79BE2AABA954747620E93CBBA27B2A99D45F35950B6E8EFD6EB74FA531C6B
            94F607A0F6651D8A25B90A9A84608619420D58D982C9F2C5C6F57E5A3CD308C1
            19F7CDC2E95A1867F172741BCD854844388B9EBEE23DCCCAD79F9C9868ED2C5D
            4EAAEE60229ADAF897CE6295F395BBCEABE52ACBAE217C2C7020A233C6738664
            D6B1ACD69D75BE08DA28313CAC439A1C6EB2FB4C239D6B36028901B8101A611D
            841886C3A3F5FADA25B9C8C19A19E725FC95A0AD888A9EBEE358BA6678BC964E
            C67EA39127C3EA49F3BCD60910260AA081D492C21E69485F22CEF102D5F610EA
            341F70C7C31F135F6E4A5394DAA486FB0E2F80A1AF9CCA3A9D44CE2F955B6FD0
            7398C97CFEF9C53989415D0EB4EA30E2BDC4994199E6992EDD3AADF50ACF515B
            9E69F3316E5B79AC1C35D61BCE4675A7D1CEC2CCDF6AD55BAAD2DA7FA57C7860
            B25FC9CB9912232A98F7249AD5CD07A6F75D069EED0F61BF6ADD6ED55847C52A
            1C7F5CC5A85E08DDF70DDFD7BB2BF0B6D091B86F39B1519B268FBD196CBAB61C
            E74739697BD17D9B3958A382B7136E5E579155A72587B9A0CE1B34EA13741ACF
            E0E4E73E2937D0FBE6E036E36B5EED079B5479EFD1E745AAC5E761799BE5A517
            B44BCEDA8951617D1BDC307BDF375CBBAEF9A65501EED23BCCDB797124A67B3D
            DC8BF8990412F1F47F592B9171F4000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000001D6717E2E82C2D5ABE98B26D591396E79DC30651DF59
            7C3CF36CB59B8E1A6BB49EA2F97AE155BF0579C785CF877CD4AECABA28F4E52B
            BD46C56951575BAA21AEC30FD4A7BF3E648952979BAFAF35ACE1870DF98FA188
            8DE6EAD7820328DF73995B678B017755DA896FA3E29097BECFDB200A6C67AB53
            7A49E4A3A62B1399A15314EFA4D8FD1AB25167DB5158711E2561BE74BA2F3AC2
            2954675FEDAF8105C1D086D09DDE1820C45A915BEBF52EA2C2F818E725FBD2AE
            D5A96E741AE7C52730C4C5EAE54BAEB2CD79EDF2B78B3979DA477CE27919957B
            569BE57AB35151D85E6721C28CF55E6A194F35AC90E4BC8891B519234DE91D42
            9C992E2305BC5F28E43A70D96E130861BEC20EE2CEE7B76948A3D35119AED22A
            9927CDBCA59C9D1CA4FA7E421D1F213E9F90CE27816A7D204C1580204C0051AB
            101BA8C07623FC68710605AC535CA54F7622FB0B36216BF1A0C65AA3415AD28A
            9446FDF213CDBB6155583E7D9E6D1B0DB93FA0F747B546392F3D3DAF75095E4A
            7DCE05F1A0B2B916873BE76A3495C37D12985F1A16739DA55D5DBF576A5E3DA6
            F1528C896CE833FC965898C6E1CF916834A35FB4F576ADD0B95158C2154579FB
            8B3716D8ABB15BA5A1C6D7C68E72D5D63B018BDADC91170F8C619B3EF9D71548
            2CDCF45EBB3CD5B8D52D3AD3D6FD5FC17C0D0F657C666BD9E3517F056E3F2354
            97F149BC08F616621A9407E9B29D83398C24455E0B38A3497233ED4A6F81D617
            990AD2E73D469E9753C9274556A0C7B869AA6B0E2B3D2B8CF36B4E6DF1A17C87
            3F8BA3A3C661FD02D4BE9BCE80D3139EC25B1C0B4196FB674AD2AA0D54A321E6
            8E54A9D3DDA6495C67B924EC668CF76731D442D791D84F27419531E85EB26000
            7B00000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000400219FA867C0456BC4E
            854EA5169B09D952978259466B28AD7D2C35AC230EAE3A10587AD3A8516C9B52
            43FBCF8D3C8C1947B668D4998FCF98B9D2D7E75F5E6B2F8D69BFDCBE6E8757CF
            0A12F067DB31E79C5AFCE76CE79BE2BB8D6276847041D2B97F6DFB1E0F5DCE6B
            3B10D97E7BA98F15B5ADD7178211DF378B442C36ED2B4A3B7B8C244A46F9E5FB
            6600D9D74F57725C3F841398F8BC55F99F7CDC542188D1F77D836EB0A85E5DB5
            54A4F71A1664DC3E61E4D359ED29973D71BA452DD7D6BE25A380C1525E5C97D7
            297D3C6B5E65DBA8570F94A7F9363AFCD305959B9890C669DCDEDCA8F96657B1
            A3196E40F2B1F5AF9A8E546064ED34B7BAB34BA8B8DF1B9C863CA251DCAAD45A
            828E4CF8CCF54786DC084D456F950833193D6AAE74B5549EE092CEE69FA11D14
            1534721CBD1D1D2451D1C3E326753A11E068C000560000000000753BA746B14D
            62A50D6CB9CAB41532263E6C544C65715CEF0DAD6DAF5A0D79AAD3574DA8BB11
            68E45F014FE73286A45B7D662F94586FCEA0C6084709C4D7DDB8BB72A8B6BB3B
            49428F3912E3EA2EAD3DB87C9554EA8FAFCD3E665E8E843CD7E3FC6835BD0B71
            0EF9BE7EC198B4FAE445629A98AB5F8DE638164AD9497978FF002A94BFB4D72E
            5A762DAFCCB66BC6D2DA64BA54FF00C2EA4B1F177F824E1DF30276CF456EDB6A
            9D7550DDA6CA46687D0687EA2D9F2AC6B82452A536BDD679B2BEF998BEADFF00
            2523CE329D8A24ECB6B9BCDC7F21257BD22C0BDA758D7047AAB19AE3E783C8EF
            A0DF3B56E183725258AA417D0F34FA3342D079CFC7F5CCDDB3C6AA2ED89E8B62
            A4FF00C5DF5F995AFB07BB12E3F2323C9BCBD87ACC6B57CF35E7E37349B8BF7C
            E64721D48D25125A43E8C305F19DACF849DF0C70C70D78101628F05FE2730204
            16B59F41CC000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000010CFD40132033F510C
            F8C0389E47421ACCD6ADA37553A835F8234A7FE30FFA65A3B083296B06A5C1B0
            EDC7A52DC47585A3CCA0D17ADD6255C754915294FAD72252F35AD64637DDC688
            B1FC9B2BDE49997769E35191E7DE46C49D7C332A36CD0675D35C89468285ADE9
            4B2988DE726ED6BEC1B65B37E95B944808B9AB2C23AEBE8E0CFB04656CD1575C
            9C94F67712EDD970376FC05E2AE7D8653D3DB262D93448F4E611C88E35FB672D
            ED70B744A6ABE957C082E29325B88D2DF717821BE7309DE770F962A8B5A17E69
            1C0837CCC4B8D9B6291E522F351CE54C8EF55E775DE282F2DC5BAB717CEB19E0
            A0B2AD6DD1175BA8B4C7CCF6CE55A6C17AB7352CA79AC90DE7910D9D6B2FAD31
            B6FA2347F2ABE8E37F90C95F8BA0A6C08688D15A6DB46084150C0EDBB4A888B7
            E96D46688A66C95CB794B593413208E4266DC5B0000000000000043A7E41D1F2
            0051572D40A7C98CDC98EB6DCE45984AF0B79744A93A86FF0083BFC8677E9FC8
            5B5785B68AF435A30F3A8E4234CC7B41171D396E33F35065A893FC8C8DFC0C20
            8F1FD73BB41ADAE893DA96C7077CEBCC65C86FAE23EDE0B42CE1E7391E349934
            495AD1B56851232D0898DEEE06C1D2AAAC5561352D8738168318EB6697B77B51
            972E223E3AC233656756C7B9244094882FB9C0BE4F60CBEBE8E89317A777D19F
            8CEBFB4EBB12F5A474DE4FE3DC684B4C8B7E7A5F65479BD3E1AE9B3DE832D0B4
            3AC702D0BEF9D6664AD7BA5B6BE2476D06C86D0FA3FB94BB74D0D8E3F9E691DB
            35B594756CF9F0229AED15DA14B5A55FA4E90B72B51AE081D44F336CB67BD606
            2B709AB72BF2908A833C8B5F6D06C021C4639F41E6BD36B13A83516AAB4E7168
            90CAF34606E868B6AA45BDA8CD4596E23AEB08C1E4127D9576A25A11024F321C
            BFACD5D397E7E1F05197B3F930394EBB5CDD276093B4685916A17AD04C007B2B
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000043B63A57C5E21DB21CA01D75F223C4512
            EABA2956AD2DDAAD49F432D23BE76EAB558B4A80ECE7D78348466B5ACD2FD69D
            5D7EF9A8AE9B05C5A29915782FDB354B9EE3451E37D66CB6ADB2F57E5E09C387
            716BEAA6A1556FCAF3B39F5AFAA217832CFB05AE8FB8450BCD45CBA7563546F9
            AE354982C2F05AFE32B2015F98AF4CFA9674CE1E4EDDA6E85EC420BE342B4BA5
            DE75C6AB329BFDEF85C7C68E759B9B021A21C54308460D368C1082836559F4EB
            2A8CD51A0A11BA4239FBE4EEFB9D16EC252F79E757C88268A747836552D4E3DF
            1EE39B2E3AD49B9EA3E08E1DA5BBA9776E1FBD5157C7DB31BEF91DC27264BF3E
            43B2E5399AD67511D3E3394AF0B8DDB92A2B755C0DA2954E441674E3CCE58C85
            ADDDC23B6660B02DCF23D352FBE8F3AF16A69EDB0B9F2BCA3291E691C865B6D2
            8C30474721326535938308F6ACCE5D86B3735575AFCB20EC23784C03A1B91A90
            41300A80000000000000000000F98F411E94132053C518620C53A85697E25D66
            0B3C7DB418EF8F2DE760D8A98C224B4B4388CD0617BCED57E893D6FB08F8BBFF
            00E83997356C4F2ABF6940EEE46E76FD636745E2DC47072194EC0BA9B92D269B
            397E758418ABD22CEC4398FC39089CC2F05A1646B66DD2FDB15143A9E1DC933B
            57A6A2733F819FEA10D99F116C3E8429A711C6859A6BADFA3F2ECCABAEB94E63
            F7BE52F35E1D836B6CCB918AF31838E79D4760EEDC96DD2AE7A4BB4AA8A10B69
            68C1683A9E647837B52D0FB0AFC4D6A835B936ACFF00A3B8F3ABCE238FB055AD
            2BAAA5695599AAD19F5A1D4763BE5E1ABBA573B4EAB2EBEDB0B5D3DF5F02D1D8
            31BE7F37BB211799974299A57B5493A421C98772C0D49DE851BE5A57AA94EBFE
            9CCBEC3E84484238DA321A3A73FC9E23CEAB26F3AAD935466A34A7D68C17C68E
            F9BA5A57AA94ED42A721F61F42DEC3CF344DB685DED5511D17F9900DEB653D44
            7BAECFCA325F474788F8A4F8CE35ADB4042CDF14A573C08FF6F03978F2264099
            58F6000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000020B0010FAE4CE2E003EF38578213CE75E65498811
            54FCA7304239F321327C4811D729F5E084238F3354B5BF5BDFAF487A81409783
            48E079D41AD57ABD1E871F5AF9999B7ADE935D93D26781D5D72D697EE594ED02
            812F088CAF079D476CC23BE6D7C6E7D822F6F169DE6EF9F9CE5814D973E6B306
            0A16B79F5E08420E7EAAD524D764EA51D3947A443B6A06949D8A25BD51B92A8D
            53A9513390FAF041BBBA39A5D174F6848616842E43C8CDE74A168568CC4B3202
            2B3556F3A83E8EDF60CC12A4B719A5ADFC31412BDA96EB7468DED09BC884EF8B
            C97597BC9C6F94938AAB528B4A84B96FAF0420C1973DC32EB7356FB9C99F020A
            ADF376B95B94B8B157F14416BA17BE410AE66DF18D665F9386BF7492CADFA574
            51E65633C3DE2A76F511FAD4F6A231C9DB5F70E9468CFC99086186F8D6665B26
            DB6E83012BDDA37ABE759AFE5DDA0F5C751F15E1EE93C8BEADD491059D9CCAD5
            1294C52A1B51186F81B4151C3D6410F2D64D0763458A880CA18611B08DB15F98
            C75E272E1EB2601933E000000000000000000000007CE9FC443C7D1E3F113E9F
            C67161EB28AF5F682052ABD478B588AB8AFA39CAC7602CB59B09998C2D87F8A8
            F685ADB5EB41AF570D0A5D127AE2BFC9D82991968419CEEDB6D8AF425B6E238D
            1C8617A9535FA6CA5C47D182D1C871FE60D94E5B9256FB3F29448544AAA2533A
            17CC52EB12A8F3132A12F0599AAD9B862D7A0225B0BE2EDA4C10BE3E3739CA95
            06BD2ADE9FD6A2AF83B683D65F5F0BA048C187BE51EAB54844E675B3CCCBB785
            B14DBB68CED2A6C443CD2D1DBEC1A61AA3A5755D3DAA3AC39C7096BF32E9BAF6
            DDC312BB0B3617C5DB41C57859F4EBC296ED36A4C216D388E759D1559A443BBE
            0A6545E6626D8B9A65B133A2F70EE3CEDE4561FEB2B1695E158B3EA88AAD19FC
            1D47611C8B2EAD54D28ACE9ED51DF319D333F32F18FF0093CE702C859E665D0A
            6685ED5A4E8A8D2605CB0F5F2428DE2D2ED63A3DF9010DEF10CCB47A6696B328
            B3E2C780F36A895BA95067B552A74A5B32185F0606D968CEBC536E761146AABE
            866A1EDF6C97ED3BD51391E4E66D5906DE560AE94BF390F720CF7FFB8FC475D9
            5A1CC56DB99A09A0929BC518A3C5046DE0BC3E27601026540000000000000000
            0000000000000000000000000000000000000000000000000000000000020013
            20B0457C878D60E15ACA4D7EBD06891552E6BE86908471AD6752EDBBE8F69539
            D9F559486528EFF3A8D35D5AD6FAADF329D89116B8D4D42F93BE6A971DCF1A8C
            CE8C372CD96D8B56657E46D46C2E3D66D759D73A9DB7E86FAD989C8B751DB307
            AD7F5CE573A3FF00F07352A952EA531A83058DF487D782108207AA5524D764EA
            51D2148A440B6E1E94ED25021BF529AD418AC2DE90FF000210836B742B44D16C
            30D572B8DA1E9AB470668F424F45B4358B6DA6AB9703087AA6B4678770CE79B7
            11ACDCE0E824EB52D16E1B3E7E7F221CBE2F8C6A2E79081C02D6C21A52DCE043
            662CBFEF25CC7574AA72FCD76CE6BDAFCEB3952A0B9C1DB598FF003DF23CE719
            1DE64E6275B55329BFA946028541FF0071249E19A79380F8842D0BC11CFD8239
            FF00ACBEAC0B31C98FA2AB51479A47220886D8B7A4DC93BA4D1B1CF988A6B3B8
            AAE9F5A5D5928A8CE6FCEAF90C928E0410650DA11836729DA56BDBD1EDC8288E
            CFC48D664C5CB7B5AC6190423051CC0D9741660007B000000000000000000000
            0000000082C99058070E1EB2CCBDAD2456D8DE308C1D417A2D017C8602B74689
            5D88B8D2D1B4AD1A4AE23DAD06B7CC872A9B294C4B6F05A082D085A0CC179D92
            C56E3EFD8460EA0C3F321CBA5485C596DAD0B41C7F7A5952EDC93E2AE1DA48F4
            AAAA2A28DBCCEEDB75B976F4AEB4C38BC3B68335DBD70C1AF404C861CE3EDA0C
            04BFD1950A156E751E5A1F88BC3BE8EF994B133124DB8EF45FC7534AFDA51ADD
            1115147591CCCCF725B74ABAA9CAA6D55942DA5FFA0D3DD60D13A8D8729E9D4D
            617269EB5F63B06DD5B17845AF348F3983BDB41589F4A83528AA8B3A2A1E697C
            E859D0F2E0D2EF9829931BE3EA30742B8E75AB23F1E1E93CD8EC7B04A3497E33
            AD3EC2D685A17C0B41B01AC7B3F2E95BDAFDA28CE3AF9E21AFAF47721BAA88FB
            0B42DBE742C882AF4499427BC54743D0ABB0EE889A926C2E8FED14E535D6A8D7
            8AD6B6B91120D9DA557A9B588A89506521E6968E05A1679B4FFE3F38832069BE
            B05C760486908717269FDB8EB59BADB37C2E2A131A61A15D996C895AE65379FA
            4DF8E7085E6931E69DEB15BB7CB49EA8E2197BB6D2D7C66404AD1867D1D24C30
            A7B33DAD6CA88465407A03BD1928D2A3BA7D219932F4A0400CFD433F5004C10C
            FD44C00000000000000000000000000000000000000000000000000000000000
            0E3E8E8F11C7D825920A655AB74DA2475BF3A5219423B6B594DC710D61AD6796
            DB71DD8D9DBDF36CA3CE18D353B5B2DCB1A1ADBDFA1E97D8650628D53DA410BD
            ED1AD55F1F275835D2A5529D5894B975294B79D5AF8D6B22FB86FA658D6CC3DC
            B253B4F2EDE9DA1F9FB505C17E6A5DC17CD53AF549F5EEB3E067B082D7C33C37
            9CE72F9BC3CE760BA34F74D2BF7FCFEA34A61688FF003CF2FB04548F395D93A7
            92D44DAB5C0B6A0EB46D4A0A25BD41AC5CF526A954E88B7A42D7D8EC1B81A39A
            154EB222A2AB55610F5417C79AFB05C7A69A3F40B021A1B61842E476DD2F8992
            5886C2DF71CC10825CB76D68D426FCECFE5FF5207BBEF87AB8BF2D0F6B44D6B6
            E3B3E37178210634BE6F3DF25D834E5FB0B59D5BCEFC72A4A5C1A5398348E759
            64A17BE230BFB3316FEAA6D317B3B946328542FF0072F1F5B6F8B78E74E67C5F
            1F21C59B9E8DBE42F0B26CF975B77ADCB6D688E8590DD168B3AE19DE5E3EE528
            DB264C4404755D1655A0E54A42274A4611D0660871988CD218437C221C062034
            8618460941D8C3D675ED956644B7226094F3EE232AAD45E9CBD676104C813243
            31A000000000000000000000000000000000000000000000759CFC659579D928
            AC34A7E2A30751C85E6BE327870180ACD0E25763A999282B4692F447B5A0D71A
            9535FA6CAEA92D182D075512705E6B3385CF67C1ADB4A5EEF074C4358A24EA24
            A5B12D1F5CE4BBCB2FA4DB8F2DC6F73448B4AADB3351A17CCEAC09EFB52112A0
            BEB42D0650B4AFF89526911272F0906275F9BF37D049979C42B343982CB0B4EF
            99D6C3DB7E4FA4AB52A3B3391E26C5B8C4792CF8BB0617D54D9EE8F76B0ED468
            68443A87B08E72AB6C6A13F0D68895173CD761D5993634944F690FB0FF000ACE
            9BA2DC745BDA268C7E3E934E65CA8DB7252F32AD279E573D9F705A53D706B905
            6CAD1C8BEC2CA2AE4F70F42AF3D3DB72F6A7751ACC142FB8BC38D06A96A7680D
            72CF94ECAA1B0B9F0BD8EC1A1DC1644BA762B722EE689A2D8CC48951F73336BB
            FB4C594AAAD4A953112E9529719D476D0B33F69A6D32FC04354ABA919B5C9D60
            D795B2B42F0710BCD1CFEC11E4E4E741AFD22BB3E8CF6A6946D757B6E9B70B3E
            2EA4F452DEBD6DFBAA2A65D1EA2CC96BA7B8B2E442CF386D5BDAE3B62622750E
            72D1DF4666C2D87B51312508837537D59D5FF48EC12DD06FE8951F73336AC842
            E0CB99D4B5EB87BD06CAB2BE127FFC16D50EF3A1D79285C19CCAD0BEE2CB8DB7
            B341BF32FB3211EE5647AF32F475E8791A4EC13204CBA3E000F801F400000000
            00000000000000000000000000000000204C0071FF00F071E7EA19FA8EA3D318
            6519ADFE02863A1BE6B1860B7381D842FA71E341C3224B3191BC90FE09F68C6B
            7CEB95A56630B6FADA1E91F44D1AD57FED03775DAA762C17FA8445F739CD56AF
            79D3A8F868C15AD66D741B2AA95C5EB4A3420D87D45DA12D1B4A3BAC447D1266
            F61A477CD58BE7552E7BDA43BD6E5EE622F923A0B516B71E77CE38B7BBF99D7F
            38B5EF1043D5ABCA7565CD182B4209C2DCB1E9D43C35B9BD6383B072A10E2D7B
            B61B5AD7EC15BB4AC6B82F69A8834682B7B3E77B0E041B51A63B3C52AD5DD54A
            BEDA24CD471E6BEC1E28B6B4EACAF6A367A8B9B8AEFA75011F82F7FA4C43A51B
            3F556EA90D546E36D70E12F8F0EDACDAEB6ED3A3DAB011068EC210847751CE56
            111986518238125B9725ED12829DDE7BE77B84AED41A459B07ACE2B4E3EA203A
            BDC351B9E47E1F0F495BAAD6E0D1E3ADF94E21061FBAAF39D5C754C30B5B31D1
            FEB2955BB86A35B7F7F2D6BC3B083A39FD21CFD7C6664BACE2B8B0B6B465E954
            14B1EF9E085A168C02F05AC219CD7BB47397DD9963AE4AD351AAA306BB08347B
            6ED8997248E93466264F66033AB029F67D92FD49C44B9ADE2D19760436E04543
            0C37825072C68CC46690861BC1276FB075BD9F6644B662694E1BFD447552A93B
            515EF397E53E806FF818D0003E80000000000000000000000000000000000000
            000000000430F593001D6C0A3D6EDE8B588EA61F6FEB95BF11C5DBFC46326D3E
            34F67A2FA3524216B617AD060AB86D29D445AD786F9AEF96FF000213BC41B193
            22449ED29890DE69319DDB603919D5CEA32383B6839BAFBCAC7A0E2B9F4DDC8F
            49BB51EE34B9EE5E31FF00C9CFC656ADBBAAAB4491E61F5ADAEE2CA3AD97195E
            EDC460BF6C10D40A8CDA0C9EAC756859B33CCB3311A55B8CDB6F5EB4AAE27CCB
            C843BD1CE82BD3598F25AC5F6F342FB26BBC698FC67D0E30E2D95A3B682FAB73
            52DF8CA444A971A3BE743DA19B51E5B7842A9ED57A8D3AA36E3D1FDE4629FA8B
            B3FDB976A572E9CCEE66F3E68E4358AF0D31B9ECC98B45469CB7A3F62435C86F
            7D2AB112A91F7F11F42FFF0063ED4A8B06AB1D4C4E88CBC9E9EFA0DF2A36CD2A
            E467CCC55E95FD25E50AFBA8DBEBE8BFB9079B4B5FCE13679B8D66DC5F9B3050
            EBCB5D4A80E75697DCEC1AE978695DD567BF854A9CB5B5F4CCA334116D6AD39D
            4A5F8A93B09B68B7C52EBA8D095695949A25D5705B6FA1FA3CE799E3E4CCCE16
            66D4B2E1C7698B8E9B9A3B6F346BD2F8147121791674EB86A3495FBA597754B4
            E9759478BA937FED2D5DB4AEA6D3D46A31F7BF459F197B4692DBC8CDB71079A5
            1A64E8CEEFE2BEB65D476DA5E05FB6C6B95F16C2D0844EEB8D7D13C48F4ACC94
            2FDDCC47EA22DAAE553CDFBC80BFD26FC74ACE252F0E441ADF6DED5D4E929691
            5C8AB8CBEDAD1C8655B7358EC7B9108EA3598D9AFB0A59BF40B929D51F92E91D
            D46D8AA52D7F9868C804CE8B33E0BC8DE30FA168F65676F342F90CDE0E60E70C
            4C3E2DE2DFC49E7EA19FA882F842167C3E1CC433F50208F6CAA067EA19FA8978
            BA078BA01E3791CFD433F5025E2E80379F73F51320401ECE6219FA81042CA406
            7EA19FA870105ADBE8FCA83CEBC30E63C3C4823C7EA3EE7FD6512AB76DBF446B
            7951AB4667DF598DEE4DA66C4A264DC45F5C77D831B32B30212353CEE9321028
            D3EA2AD31DA528CC5D2F74213F8CA6D46E7A2D29A52E6CF65A47477D781A9F76
            ED45735573628D1110D1DE5F3989EB779DC770AD6BAAD624BD9FB7C069552CCA
            84C6C8C9D66F74ACB0A8CBDF2761B51786D3F6AD114B8947F8CC8476D1C8605B
            DB5BEF1BC1F5B0897D4222FB0C98E79FD20EC7B047754BCAA955F82B42094291
            6152293878E29D6B0F497E4E6B7D6B5AFBEB228C3B99A8EDD368F3AAB291169B
            15E92EAFB08466667B0F663B8EB696A75C0FF538FCF8239CC5C1A3CFAC3DA5A4
            EA33551B82956FB3E0E2B4985E052AA358908894D8AF495AF830650673D37D9A
            6A555EAF52BB7CCB5CE88E8360ACFD28B56CF6908A745673EDBAA471ACBC7CDB
            285F22093A8B62C681F99A82B510DDC198D267FB981B52506D5B328D6AC5445A
            5C56D9423B084157995189011D2FBEFA109416C5C37FD3A9A95B11579BBEC18D
            6B7754EAAAD7BF7D686BB88285D398F4BB6DBF2D0B72FE9350894599565F5A51
            745D5A90E2D4B834773EB9623D25C79DDFBEE2D6EFB671230F47D825C8735DC7
            754FB91EEAC85FE9374834D660A34A5233F51CD1A1BF3242188A8CDD5F60A950
            6D8A956DDDDC46D7876D6655B62CCA6DBCC2383377B6B362B2B2EE75C4F759CC
            3433EA2C6A95E6616C47328567D80886B44E9ADE6E990D0CB684A1B6F949A381
            1C048EABA0DB506DF8FD18C83439931E96BD6B2787AC61EB260D98B300000000
            000000000000000000000000000000000000000000000000000F9D2711CC7CF1
            747F514548D60E0C388388E8592C3C5F9461D1FD67A5E1863878627CC13A3816
            55CF6041AC35BC61BC1D317D6EDBA951DD5B72985E1DF360BC5D3E3F94E954A9
            B167B5BB7DBCD244B7965941AE32B93151A5E3394DAEBD0762F89AEE8423C7DF
            1BB3205C3A6EE21A5BF4AFB058B321CB80EEE25B0B42CE69AEDA554B7D7E3211
            B0DEE255634B46D51CB02B73A94ADE417D6832050753985A1316A3CFDF31A721
            1E72EEDCBEEA96FAFC1A5EC3C4BA3C69C8DC9361E054A0CF466C3E8FAA42AB46
            8355696C4B610B4AFB2BE830552AB551A53B9C294B417CD1353B850DD458E3EF
            93CDB99B14BACA7CB54D3A57FB4D425DBF2602F5C628779ECD968DC285B94D6F
            A9C85F6DA302DD5A037C5B6B5B9162A26348FA2372E9D5EA554119C59682A583
            6B477CDBE5DBB42B811D58B8FF00C4C852EF8AD50D7A17BD1F51E6ACCA6CEA6B
            AB625B0F32B477D181D741E855C9A5B675CC8FDF1A3C65BBF4B871988AE7D946
            953335DBF397197DC5F19A154B2F2747FE9B7126D2B3560BFB262741AAE10B71
            0B43885AD0AF60C91736CF7A856F3AB71BA6AE4B48FCDD05853EDEACD29784EA
            74967DF41AA48A3D4202BDEB4A49BEC4AC532A68F74EA165768FA857C5130EA3
            5C928423B0B5E65E744DA66FFA6F9B7DC8D270FA5E03122F839F808E0FAFE733
            3DC7B82AB078BA5B4BB62913BE6B48365E8BB5BA30FDFF00A3BD9FE8965ED4DD
            A7EC099E9DF5C3FD6A0D35FD1FFA082F788ED99F879835163663B8D5E4E58526
            56F46C37CA06B969E54BCDA2BECA3DF2B11B522CE7BD1D721FDB3CF5F12FE906
            6FA3B6B32ACE66486F9B461D79471D7C241E8EA2EDA03DC95C8DF6D0763F0869
            4BF47558DF6CF389999291C8FAFED9CA8AC5551C952928FAE5E2334FD6D166BC
            A15F648FDA7A31E5EA4FFC499FB6820BB9E868E7AC46FB679CEBAF56791CAAC9
            FB6457559CBE79CF2FEB9ED79A5E868F08CA15F7C8FDA7A1AF5FF6933E92E067
            EDA0A549D5AB121A337EE08DF51679FEB92FAFD238B259BFF485B2F33E42F834
            5E2328D08E6F9BC13F687D3987FEF842D7EC1695636B4B4A3668A7419925DEC7
            70D4C23861CEE1877B312A2E6C46D32AC656D258F9CB528CF55BDABAE7999B74
            7A6C6651DF5AF8CB0AB1AD97FD555C7555B3EE7016161EE23DB208CF1F1E7998
            593755525FFAA6CD12CAA2C1E2D1539F5BAC555DDE54AA5264AFF4ABCCE8F213
            65994F290DB0DAD6B5971D134AEFBB9168F26D0E4AD0BEDAD1C0639A8D36A4BE
            2B5A8CA3B269F4C6B72D08496C914679F9B33EDABB2AD7E6250FD7EA28651DB6
            9065DB57675B1E8983EFC244C751F9C23336581615465FCC4E834EAA66552E06
            1A1856B51A8F6F69EDE373A91E4AA3C95A17DB5A30419AEC9D95DFC913AEA7FF
            00FDBB5C86CD43A4D369AD211118432847260733B263B1C6B908241A75914DA4
            A3AD357A88CAAF98D54A963A22A74A4B46D5D31B72D5691E4E84CA15DEC38CBC
            736D88FC7C05A758D42A3D353E617D61DF60B0AB77FD62A59A1B7372D18FAEE6
            0D0AD867A31772FE935B6A9D51AB2F5BE648ADDF346A5214DADFCDDF60C7170D
            F955A92D686DCDCB45AEB5ADEF38FAF3F7C9E7D0BE0E7207B9B336A95CF7386C
            47D26D302DE8F137F2219B8BF38E739238BAB2F02E0A0D9355ADA90BDDE11FE9
            566974DA54DAD3DA594EB32F26646888DCA28A88CE4991BB61B5AD65EF6C69D3
            F31689758E06BB85E741B269D474A1CDDE6EF7D65CBD0847278B84E87B3729D9
            89822654B728D2AAB732DFF72C9D7814A894D610C456D08420EDAD191CA470C0
            9B988ADC34258611B0D5578F53F159241CB8F41C5860A398BDD00000F6000000
            0000000000000000000000000000000000000000000000000000000000000020
            0028E2AF4838B0E02835BB569D5B69687D8467DE2E0E9F907474788C7D42991A
            A6D7464A369ED0F2DB56B4186AB7A6F3A1A14FD2BCF348EC167AE33D19D5B6FB
            0B47BE6C829085FCBD1E22835BB569558460FA38BBE8214BAB27A3CAF7D4D569
            51B140B8D6DEC7B898297FA323E71692FAADE98CE879BF4A7334770B4A7C3970
            1784E88B42C832B36955686BD121AFD46DF0EAB1A5F03AECCF9519DDE477D6CA
            CBAE8FA9155A6E0DCBF8CA0B4BA3C58FE32181674EB92AB465FE59E524B8934D
            8D2F9A4CC14AD4BA34C5A1895E657ED973C3ABC0948F31290BFAE6BAA10E1DB8
            752970D7F1596F2168255A2673CE89B27A7AA6B932D66BE2CA8D87651D2BFE15
            E229B52B6E875569689D0633C85F071A0C5503516E086BF38FA1E47B65D54DD5
            182F23E3D1305929D2F33E815647BFD9F7185768D3E1AF5B7FB4A557B672D39A
            DE6E229BD4DDEFB45895BD91622D7FBD55C791EF99AE05FF006FCCFE9C847BE5
            6A35629B311E62532BFAE65304DAD58E0B428B98D705769DC5D51A8B58D952F4
            8DFC05F65EF7D78167D6343752A89E9286F4947FD3F19BE5BEEE604F8D652916
            1D1E46F617A4CEC6CCCAD35F334A8F39E4D9378C6FE176E4F67DF64A7AE8F556
            7D3D39E47BE83D1F552A13DFC22232BF7D074D76C5017CF4A657F50C42F2CD1D
            8E99B67379EC11EFA39E752E1CA47CC2FEC1C5B9908F985FD83D157ACAB61EE7
            A1C4FB083AEBD3DB497FEE087F60B35E59AFFBBFB4BF466F23BE3FEE3CF2C247
            D02FEC12EACFFE6EB3D0A469EDA3FF000087F60E6458768A392870D1F50232CD
            7FDDFDA179BCD7FF003FEE3CF244094BF47156BFA876A35B75F93FC1287317EE
            327A0A8B3EDC67928D1BEC20EF3344A3B3E8E9B191EE20B9672C11DEE966F66C
            2FB1AFDC68243D2ED439EB4A18B627FBEB64BAE9BB366A34C42172E2B2CA17DF
            59BB4865B67D1A1080B437F2994672F29ADFCC5988939A55773632849AB14DD9
            32AAB5A1CA95570F6105F544D96ACE87839557DE98BEE760CD1BE4329CDFC11E
            F9D2997550E1A3CFCE67ED97DEC9B728DBDEC509FB8C0C9BBEE0A8ECEAFF00C4
            A25074CAC7A0FE3A6DBF0DA5F7B02EB66345651E6E3A11EE20B3E4EA55BF1B3D
            C2D6B2DCA96ABCE796B6E0B08651DF598D9F7EDB3464696D5AFED31BECFAACE5
            6B5E2BFD465879E6D9466E388420A254AF3A1D353F1A948CFBA6209F755727FA
            79CB292BDE3DC6BF3DEF91FD573B75ECA7B5A7EE3291AD6FFE95191AABAA39F9
            BA745E0EFACB32A55EAC5496BEB52978771053461E3FCA44F5ABEEB55BFC1D77
            69B0C4A3C48BC082D6E2C8239CEC7FF6F35FB05768F66562B187C556CB4BEDAC
            C2C0A3D42AEBD31DA5ACBE913D8888DE5BFCE5569169556AEEA7AAB0BC3BEB32
            350B4DE9D4DC572BCF2CBC22C46232376C21084FB24CD6C64DBCFAD0FD495B3D
            26AD3EE94A36462CFB6F4DE0C0E84BF39BDF2FDBEC17AB3190CA776DA10849D8
            47210FC797CA4EF47B6A9B42474A1B46A52653D2D7AD6A2787AC9806C9C8B608
            2601500000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000007C22B478C99058071605327D120CE4612E2A
            17F50AC10E931932146989D0FA0F68716DF031BD6F4C62C9CDCA738A657DD416
            7D4AC3AE53BFA2ADE47B0673C30F942D0DAF808DEBB95348AAE0B5B5B17F4998
            8970CB636626B7C965F8CBC1C6D685F7168219FE8CCFB3ED9A54F479F8E8596A
            CFD28A6BB97517F72B223AC64DD5227F47B926C51AE98EBFC1E316701F70E82E
            DA969A5721FA0C1E41419341AAC3CF7F05E23CA8DA558A6AF43ACA8CE33558CF
            F0514F41CC87A5B3E8253C8F71670AD0E23D2707BE478CC52173602F6AB1415B
            430F9588D785C10FD1CE5FD7595267522E067E7D0B2CFF003C73719978D78D62
            17CA78A4ED32339D892F867552B08C3791105419D575FCFC1FB0639E31FAC337
            1B332BEC7FABA8B65DBF05CEC3282356A0F6E0BC72A355E94BFE8AF18A88F199
            1466F573D65AFF000B4132C7EEA94A47F4578E15EAD53BE6E0BC62FE322179B7
            5CF51F7F85A199357AAEC7620AFED9D27B56A77CC41418FF00EA1F372E7F5963
            2734ABEFF07749ED16FC14734178C9D4EAFBCAF36DA193A326F6AFBDFD2F0F70
            B7F8D017BCFA330F22F6AECAF9B20B9451E237C10779EAAD4A4ABCFCE797F5CE
            A2D6B5FA470E2CD7DC24615E9B50A82FDF2D6B2ED0C30D9F4F87333025BDE822
            3CBFA855605995F9FC9170F7CB98940A9547647656A0F4D658E6B2DFDF667323
            F17B0642A6E943EBE3A94AFA882E2A6E9D50E079CDC66BF6CDEE9594F579F8FB
            F4E8498593734447031440A0D567FF000582B5FB65D54AD2E9CF2D0E545FE0EE
            194E3536246460C30847B87616C12CD1326E9D055AE62B59ADCCB9A5B9F24B66
            8F6353A9786EE2A32F68B999650C2304230263B04A74DA340A3A3446469308F4
            979FE672F8BA3FA89747478889332C8414410C3D64C158000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000082C98008026002187AC130010590C3D64C0070AD1D0702E1B0
            F7A4610777A51E2FCA430F5964E4461DF9980C16BC3E050A4DAB4699D3E7E9CC
            FBD816FCCD28A049756FA3342CBF7CC8F1747F51819967D1677CE8E92E599F25
            BE0B317BDA4ABF989DC1DC29B274AEAA8E47D0B33123A3A3A4974E3FD46AD272
            9E8123835A4C933704D63B8C16F69A5CECF610BF70EA2ECCAE33CF4E7BEA20CF
            5C64568474FCBD06124E49519CE0EA905645D32FBCD7F5D06B88FF007549FB07
            17906B9FF0A93F60D82DCA3E8CFBD558FA36CC6AF2260F64851591763DE835FF
            00C835CFF8549FB049144B817FEEA93F60CFBD4D8FA340EACC23E6CF08C8C83D
            F2147BFE2A77D260545B75C5FF00BAA4FD83B0CD8D5F7BFA2AD1EF99D7728FC8
            D9F3A52BFA4E82FD9C8FA4B7CDD528A2BBA64F624C351B4C6BEBE7DCA0A833A5
            339586737032DE1EB18F47F599D8D94340639A35141771CE598EA3691537FA5B
            EB78AC43B02DF86847C550BC3BE5DB9FA874B7F97C66C502C4A153BE54731CF5
            4A5B9DE5298A3C08DE822A11F50EFA19437E8DB39BC6430CFE70D958A7C58FB5
            94692D3A8E39CD673607121189CA0C878781F00260F3A0101E2E83E63D1FD631
            E8FEB3C69403E9300AC000000000000000000000000000000000000000000000
            000003FFD9}
          HightQuality = False
          Transparent = True
          TransparentColor = clWhite
        end
        object Memo11: TfrxMemoView
          Left = 2.000000000000000000
          Top = 100.488250000000000000
          Width = 283.464750000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Nome Completo: _______________________________________________'
            ''
            '_______________________________________________________________')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 2.000000000000000000
          Top = 153.401670000000000000
          Width = 283.464750000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'CPF:'
            '_______________________________________________')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 2.000000000000000000
          Top = 187.417440000000000000
          Width = 283.464750000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'TELEFONE:'
            '_______________________________________________')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 2.000000000000000000
          Top = 221.433210000000000000
          Width = 279.685220000000000000
          Height = 56.692950000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            ''
            
              '            EU AUTORIZO O USO DOS MEUS DADOS PARA CADASTRO NA EM' +
              'PRESA SUCOEXPRESS/REDEEXPRESS.')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 3.779530000000000000
          Top = 223.992270000000000000
          Width = 34.015770000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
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
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_balanca_tipo,'
      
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
    object fdqryLISTA_PRODUTO_TOUCHPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
    object fdqryLISTA_PRODUTO_TOUCHPRD_BALANCA_TIPO: TIntegerField
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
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
      
        '      (((tb_orcamento.orc_status = '#39'D'#39') or (tb_orcamento.orc_sta' +
        'tus = '#39'S'#39'))'
      '   or'
      
        '      ((tb_orcamento.orc_status = '#39'I'#39') and (tb_orcamento.orc_dt_' +
        'faturamento is null)))'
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
      '      (tb_orcamento_item.orci_local_preparo > 0)'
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
    Version = '5.3.16'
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
      EndlessHeight = True
      ResetPageNumbers = True
      object ReportTitle: TfrxReportTitle
        FillType = ftBrush
        Height = 69.921254960000000000
        Top = 18.897650000000000000
        Width = 287.244280000000000000
        OnBeforePrint = 'ReportTitle1OnBeforePrint'
        object Memo2: TfrxMemoView
          Left = 22.921259840000000000
          Width = 239.999980470000000000
          Height = 45.354360000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'COMANDO ABRIR GAVETA')
          ParentFont = False
          VAlign = vaCenter
        end
        object Date: TfrxMemoView
          Left = 22.921259840000000000
          Top = 49.133890000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
        object Time: TfrxMemoView
          Left = 183.551110310000000000
          Top = 49.133890000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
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
    object fdqryTB_NFCEECF_EMPRESA: TIntegerField
      FieldName = 'ECF_EMPRESA'
      Origin = 'ECF_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCEECF_ID: TIntegerField
      FieldName = 'ECF_ID'
      Origin = 'ECF_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_NFCEECF_DESCRICAO: TStringField
      FieldName = 'ECF_DESCRICAO'
      Origin = 'ECF_DESCRICAO'
      Size = 50
    end
    object fdqryTB_NFCEECF_NUMERO_SERIE: TStringField
      FieldName = 'ECF_NUMERO_SERIE'
      Origin = 'ECF_NUMERO_SERIE'
      Size = 30
    end
    object fdqryTB_NFCEECF_MODELO: TIntegerField
      FieldName = 'ECF_MODELO'
      Origin = 'ECF_MODELO'
    end
    object fdqryTB_NFCEECF_PORTA: TStringField
      FieldName = 'ECF_PORTA'
      Origin = 'ECF_PORTA'
    end
    object fdqryTB_NFCEECF_VELOCIDADE: TIntegerField
      FieldName = 'ECF_VELOCIDADE'
      Origin = 'ECF_VELOCIDADE'
    end
    object fdqryTB_NFCEECF_TIME_OUT: TIntegerField
      FieldName = 'ECF_TIME_OUT'
      Origin = 'ECF_TIME_OUT'
    end
    object fdqryTB_NFCEECF_MD5: TStringField
      FieldName = 'ECF_MD5'
      Origin = 'ECF_MD5'
      Size = 50
    end
    object fdqryTB_NFCEECF_MODELO_COMERCIAL: TStringField
      FieldName = 'ECF_MODELO_COMERCIAL'
      Origin = 'ECF_MODELO_COMERCIAL'
      Size = 30
    end
    object fdqryTB_NFCEECF_MARCA: TStringField
      FieldName = 'ECF_MARCA'
      Origin = 'ECF_MARCA'
      Size = 30
    end
    object fdqryTB_NFCEECF_NUMERO_CX: TStringField
      FieldName = 'ECF_NUMERO_CX'
      Origin = 'ECF_NUMERO_CX'
      Size = 3
    end
    object fdqryTB_NFCEECF_STATUS: TStringField
      FieldName = 'ECF_STATUS'
      Origin = 'ECF_STATUS'
      Size = 1
    end
    object fdqryTB_NFCEECF_DATA_CADASTRO: TDateField
      FieldName = 'ECF_DATA_CADASTRO'
      Origin = 'ECF_DATA_CADASTRO'
    end
    object fdqryTB_NFCEECF_INTERVALO: TIntegerField
      FieldName = 'ECF_INTERVALO'
      Origin = 'ECF_INTERVALO'
    end
    object fdqryTB_NFCEECF_SOFT_HOUSE: TIntegerField
      FieldName = 'ECF_SOFT_HOUSE'
      Origin = 'ECF_SOFT_HOUSE'
    end
    object fdqryTB_NFCEECF_CODIGO_CONSUMIDOR: TIntegerField
      FieldName = 'ECF_CODIGO_CONSUMIDOR'
      Origin = 'ECF_CODIGO_CONSUMIDOR'
    end
    object fdqryTB_NFCEECF_BAL_MODELO: TIntegerField
      FieldName = 'ECF_BAL_MODELO'
      Origin = 'ECF_BAL_MODELO'
    end
    object fdqryTB_NFCEECF_BAL_PORTA: TStringField
      FieldName = 'ECF_BAL_PORTA'
      Origin = 'ECF_BAL_PORTA'
    end
    object fdqryTB_NFCEECF_BAL_VELOCIDADE: TStringField
      FieldName = 'ECF_BAL_VELOCIDADE'
      Origin = 'ECF_BAL_VELOCIDADE'
      Size = 10
    end
    object fdqryTB_NFCEECF_BAL_DATA: TStringField
      FieldName = 'ECF_BAL_DATA'
      Origin = 'ECF_BAL_DATA'
      Size = 10
    end
    object fdqryTB_NFCEECF_BAL_PARITY: TIntegerField
      FieldName = 'ECF_BAL_PARITY'
      Origin = 'ECF_BAL_PARITY'
    end
    object fdqryTB_NFCEECF_BAL_STOP: TIntegerField
      FieldName = 'ECF_BAL_STOP'
      Origin = 'ECF_BAL_STOP'
    end
    object fdqryTB_NFCEECF_BAL_HANDSHAKE: TIntegerField
      FieldName = 'ECF_BAL_HANDSHAKE'
      Origin = 'ECF_BAL_HANDSHAKE'
    end
    object fdqryTB_NFCEECF_BAL_TIME_OUT: TIntegerField
      FieldName = 'ECF_BAL_TIME_OUT'
      Origin = 'ECF_BAL_TIME_OUT'
    end
    object fdqryTB_NFCEECF_BAL_MONITORAR: TStringField
      FieldName = 'ECF_BAL_MONITORAR'
      Origin = 'ECF_BAL_MONITORAR'
      Size = 1
    end
    object fdqryTB_NFCEECF_BAL_CODIGO: TIntegerField
      FieldName = 'ECF_BAL_CODIGO'
      Origin = 'ECF_BAL_CODIGO'
    end
    object fdqryTB_NFCEECF_BAL_INICIO: TIntegerField
      FieldName = 'ECF_BAL_INICIO'
      Origin = 'ECF_BAL_INICIO'
    end
    object fdqryTB_NFCEECF_BAL_TAMANHO: TIntegerField
      FieldName = 'ECF_BAL_TAMANHO'
      Origin = 'ECF_BAL_TAMANHO'
    end
    object fdqryTB_NFCEECF_MENSAGEM_CUPOM: TStringField
      FieldName = 'ECF_MENSAGEM_CUPOM'
      Origin = 'ECF_MENSAGEM_CUPOM'
      Size = 96
    end
    object fdqryTB_NFCEECF_QTDE_MAX_INTEIRO: TIntegerField
      FieldName = 'ECF_QTDE_MAX_INTEIRO'
      Origin = 'ECF_QTDE_MAX_INTEIRO'
    end
    object fdqryTB_NFCEECF_QTDE_MAX_FRACIONADO: TBCDField
      FieldName = 'ECF_QTDE_MAX_FRACIONADO'
      Origin = 'ECF_QTDE_MAX_FRACIONADO'
      Precision = 18
      Size = 3
    end
    object fdqryTB_NFCEECF_IMPRIMIR_VENDEDOR: TStringField
      FieldName = 'ECF_IMPRIMIR_VENDEDOR'
      Origin = 'ECF_IMPRIMIR_VENDEDOR'
      Size = 1
    end
    object fdqryTB_NFCEECF_VENDER_ESTOQUE_NEGATIVO: TStringField
      FieldName = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Origin = 'ECF_VENDER_ESTOQUE_NEGATIVO'
      Size = 1
    end
    object fdqryTB_NFCEECF_IMPRIMIR_DEBITO: TStringField
      FieldName = 'ECF_IMPRIMIR_DEBITO'
      Origin = 'ECF_IMPRIMIR_DEBITO'
      Size = 1
    end
    object fdqryTB_NFCEECF_PEDIR_LIBERACAO: TStringField
      FieldName = 'ECF_PEDIR_LIBERACAO'
      Origin = 'ECF_PEDIR_LIBERACAO'
      Size = 1
    end
    object fdqryTB_NFCEECF_LANCAR_CHEQUE: TStringField
      FieldName = 'ECF_LANCAR_CHEQUE'
      Origin = 'ECF_LANCAR_CHEQUE'
      Size = 1
    end
    object fdqryTB_NFCEECF_LIBERAR_PARCELA: TStringField
      FieldName = 'ECF_LIBERAR_PARCELA'
      Origin = 'ECF_LIBERAR_PARCELA'
      Size = 10
    end
    object fdqryTB_NFCEECF_MODELO_IMPRESSAO: TStringField
      FieldName = 'ECF_MODELO_IMPRESSAO'
      Origin = 'ECF_MODELO_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_NFCEECF_ORCAMENTO_MODELO: TStringField
      FieldName = 'ECF_ORCAMENTO_MODELO'
      Origin = 'ECF_ORCAMENTO_MODELO'
    end
    object fdqryTB_NFCEECF_ORCAMENTO_IMP_BOBINA: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_BOBINA'
      Origin = 'ECF_ORCAMENTO_IMP_BOBINA'
      Size = 1
    end
    object fdqryTB_NFCEECF_ORCAMENTO_PORTA: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA'
      Origin = 'ECF_ORCAMENTO_PORTA'
    end
    object fdqryTB_NFCEECF_ORCAMENTO_BAUD: TStringField
      FieldName = 'ECF_ORCAMENTO_BAUD'
      Origin = 'ECF_ORCAMENTO_BAUD'
    end
    object fdqryTB_NFCEECF_ORCAMENTO_PORTA_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_PORTA_REDE'
      Origin = 'ECF_ORCAMENTO_PORTA_REDE'
      Size = 50
    end
    object fdqryTB_NFCEECF_ORCAMENTO_IMP_REDE: TStringField
      FieldName = 'ECF_ORCAMENTO_IMP_REDE'
      Origin = 'ECF_ORCAMENTO_IMP_REDE'
      Size = 1
    end
    object fdqryTB_NFCEECF_ORCAMENTO_MOSTRAR_PREVIEW: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_PREVIEW'
      Size = 1
    end
    object fdqryTB_NFCEECF_SOLICITA_TIPO_MOVIMENTO: TStringField
      FieldName = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Origin = 'ECF_SOLICITA_TIPO_MOVIMENTO'
      Size = 1
    end
    object fdqryTB_NFCEECF_PERMITIR_ALTERAR_PRECO: TStringField
      FieldName = 'ECF_PERMITIR_ALTERAR_PRECO'
      Origin = 'ECF_PERMITIR_ALTERAR_PRECO'
      Size = 1
    end
    object fdqryTB_NFCEECF_INFORMAR_COMISSIONADO: TStringField
      FieldName = 'ECF_INFORMAR_COMISSIONADO'
      Origin = 'ECF_INFORMAR_COMISSIONADO'
      Size = 1
    end
    object fdqryTB_NFCEECF_ORDEM_IMPRESSAO: TStringField
      FieldName = 'ECF_ORDEM_IMPRESSAO'
      Origin = 'ECF_ORDEM_IMPRESSAO'
      Size = 1
    end
    object fdqryTB_NFCEECF_ARQUIVO_IMPRESSAO: TStringField
      FieldName = 'ECF_ARQUIVO_IMPRESSAO'
      Origin = 'ECF_ARQUIVO_IMPRESSAO'
      Size = 255
    end
    object fdqryTB_NFCEECF_ORCAMENTO_MOSTRAR_IMP: TStringField
      FieldName = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Origin = 'ECF_ORCAMENTO_MOSTRAR_IMP'
      Size = 1
    end
    object fdqryTB_NFCEECF_ARQUIVO_PROMISSORIA: TStringField
      FieldName = 'ECF_ARQUIVO_PROMISSORIA'
      Origin = 'ECF_ARQUIVO_PROMISSORIA'
      Size = 255
    end
    object fdqryTB_NFCEECF_IMPRIMIR_AO_GRAVAR: TStringField
      FieldName = 'ECF_IMPRIMIR_AO_GRAVAR'
      Origin = 'ECF_IMPRIMIR_AO_GRAVAR'
      Size = 1
    end
    object fdqryTB_NFCEECF_ARQUIVO_SAN_SUP: TStringField
      FieldName = 'ECF_ARQUIVO_SAN_SUP'
      Origin = 'ECF_ARQUIVO_SAN_SUP'
      Size = 255
    end
    object fdqryTB_NFCEECF_IMPRIMIR_NOME_EMPRESA: TStringField
      FieldName = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Origin = 'ECF_IMPRIMIR_NOME_EMPRESA'
      Size = 1
    end
    object fdqryTB_NFCEECF_ORCAMENTO_VENDA_CONTINUA: TStringField
      FieldName = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Origin = 'ECF_ORCAMENTO_VENDA_CONTINUA'
      Size = 1
    end
    object fdqryTB_NFCEECF_ORCAMENTO_TIPO_FOLHA: TIntegerField
      FieldName = 'ECF_ORCAMENTO_TIPO_FOLHA'
      Origin = 'ECF_ORCAMENTO_TIPO_FOLHA'
    end
    object fdqryTB_NFCEECF_TIPO_PROMISSORIA: TStringField
      FieldName = 'ECF_TIPO_PROMISSORIA'
      Origin = 'ECF_TIPO_PROMISSORIA'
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
    object fdqryTB_NFCEECF_DESC_PADRAO_TIPO: TStringField
      FieldName = 'ECF_DESC_PADRAO_TIPO'
      Origin = 'ECF_DESC_PADRAO_TIPO'
      Size = 1
    end
    object fdqryTB_NFCEECF_DESC_PADRAO_VALOR: TBCDField
      FieldName = 'ECF_DESC_PADRAO_VALOR'
      Origin = 'ECF_DESC_PADRAO_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryTB_NFCEECF_ALTERAR_DESCONTO: TStringField
      FieldName = 'ECF_ALTERAR_DESCONTO'
      Origin = 'ECF_ALTERAR_DESCONTO'
      Size = 1
    end
    object fdqryTB_NFCEECF_ORCAMENTO_QTDE_LINHAS: TIntegerField
      FieldName = 'ECF_ORCAMENTO_QTDE_LINHAS'
      Origin = 'ECF_ORCAMENTO_QTDE_LINHAS'
    end
    object fdqryTB_NFCEECF_QUAL_ESTOQUE_BAIXAR: TStringField
      FieldName = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Origin = 'ECF_QUAL_ESTOQUE_BAIXAR'
      Size = 1
    end
    object fdqryTB_NFCEECF_RESTAURANTE: TStringField
      FieldName = 'ECF_RESTAURANTE'
      Origin = 'ECF_RESTAURANTE'
      Size = 1
    end
    object fdqryTB_NFCEECF_TEMPO_ATUALIZACAO: TIntegerField
      FieldName = 'ECF_TEMPO_ATUALIZACAO'
      Origin = 'ECF_TEMPO_ATUALIZACAO'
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
    object fdqryTB_NFCEECF_FECHAR_FORMA_CLIENTE: TStringField
      FieldName = 'ECF_FECHAR_FORMA_CLIENTE'
      Origin = 'ECF_FECHAR_FORMA_CLIENTE'
      Size = 1
    end
    object fdqryTB_NFCEECF_GERAR_MOVIMENTACAO_ITEM: TStringField
      FieldName = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Origin = 'ECF_GERAR_MOVIMENTACAO_ITEM'
      Size = 1
    end
    object fdqryTB_NFCEECF_BAL_BUSCA_PESO: TStringField
      FieldName = 'ECF_BAL_BUSCA_PESO'
      Origin = 'ECF_BAL_BUSCA_PESO'
      Size = 1
    end
    object fdqryTB_NFCEECF_CONTROLAR_CARTAO_CREDITO: TStringField
      FieldName = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Origin = 'ECF_CONTROLAR_CARTAO_CREDITO'
      Size = 1
    end
    object fdqryTB_NFCEECF_TEMPO_CONSUMINDO: TIntegerField
      FieldName = 'ECF_TEMPO_CONSUMINDO'
      Origin = 'ECF_TEMPO_CONSUMINDO'
    end
    object fdqryTB_NFCEECF_TEMPO_OCIOSA: TIntegerField
      FieldName = 'ECF_TEMPO_OCIOSA'
      Origin = 'ECF_TEMPO_OCIOSA'
    end
    object fdqryTB_NFCEECF_TEMPO_PERDIDA: TIntegerField
      FieldName = 'ECF_TEMPO_PERDIDA'
      Origin = 'ECF_TEMPO_PERDIDA'
    end
    object fdqryTB_NFCEECF_CONTROLA_COMANDA: TStringField
      FieldName = 'ECF_CONTROLA_COMANDA'
      Origin = 'ECF_CONTROLA_COMANDA'
      Size = 1
    end
    object fdqryTB_NFCEECF_PRECO_PADRAO: TStringField
      FieldName = 'ECF_PRECO_PADRAO'
      Origin = 'ECF_PRECO_PADRAO'
      Size = 1
    end
    object fdqryTB_NFCEECF_CAMINHO_IMAGENS: TStringField
      FieldName = 'ECF_CAMINHO_IMAGENS'
      Origin = 'ECF_CAMINHO_IMAGENS'
      Size = 2000
    end
    object fdqryTB_NFCEECF_COMIDA_KG: TIntegerField
      FieldName = 'ECF_COMIDA_KG'
      Origin = 'ECF_COMIDA_KG'
    end
    object fdqryTB_NFCEECF_LIBERAR_PENDENCIA_FIN: TStringField
      FieldName = 'ECF_LIBERAR_PENDENCIA_FIN'
      Origin = 'ECF_LIBERAR_PENDENCIA_FIN'
      Size = 1
    end
    object fdqryTB_NFCEECF_DELIVERY: TStringField
      FieldName = 'ECF_DELIVERY'
      Origin = 'ECF_DELIVERY'
      Size = 1
    end
    object fdqryTB_NFCEECF_BINA: TStringField
      FieldName = 'ECF_BINA'
      Origin = 'ECF_BINA'
      Size = 1
    end
    object fdqryTB_NFCEECF_CAMINHO_BINA: TStringField
      FieldName = 'ECF_CAMINHO_BINA'
      Origin = 'ECF_CAMINHO_BINA'
      Size = 2000
    end
    object fdqryTB_NFCEECF_CODIGO_ENTREGADOR: TIntegerField
      FieldName = 'ECF_CODIGO_ENTREGADOR'
      Origin = 'ECF_CODIGO_ENTREGADOR'
    end
    object fdqryTB_NFCEECF_CODIGO_TX_ENTREGA: TIntegerField
      FieldName = 'ECF_CODIGO_TX_ENTREGA'
      Origin = 'ECF_CODIGO_TX_ENTREGA'
    end
    object fdqryTB_NFCEECF_TP_ENTREGA: TStringField
      FieldName = 'ECF_TP_ENTREGA'
      Origin = 'ECF_TP_ENTREGA'
      Size = 1
    end
    object fdqryTB_NFCEECF_CONTROLA_MESA: TStringField
      FieldName = 'ECF_CONTROLA_MESA'
      Origin = 'ECF_CONTROLA_MESA'
      Size = 1
    end
    object fdqryTB_NFCEECF_PRE_VENDA: TStringField
      FieldName = 'ECF_PRE_VENDA'
      Origin = 'ECF_PRE_VENDA'
      Size = 1
    end
    object fdqryTB_NFCEECF_NFCE_SERIE: TIntegerField
      FieldName = 'ECF_NFCE_SERIE'
      Origin = 'ECF_NFCE_SERIE'
    end
    object fdqryTB_NFCEECF_NFCE_EMITIR_CARTAO: TStringField
      FieldName = 'ECF_NFCE_EMITIR_CARTAO'
      Origin = 'ECF_NFCE_EMITIR_CARTAO'
      Size = 1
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
    object fdqryTB_NFCEECF_MOSTRAR_QUAL_ESTOQUE: TStringField
      FieldName = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Origin = 'ECF_MOSTRAR_QUAL_ESTOQUE'
      Size = 1
    end
    object fdqryTB_NFCEECF_FC_CX_IMPORTADO: TStringField
      FieldName = 'ECF_FC_CX_IMPORTADO'
      Origin = 'ECF_FC_CX_IMPORTADO'
      Size = 1
    end
    object fdqryTB_NFCEECF_FC_CX_POR_DATA: TStringField
      FieldName = 'ECF_FC_CX_POR_DATA'
      Origin = 'ECF_FC_CX_POR_DATA'
      Size = 1
    end
    object fdqryTB_NFCEECF_NFCE: TStringField
      FieldName = 'ECF_NFCE'
      Origin = 'ECF_NFCE'
      Size = 1
    end
    object fdqryTB_NFCEECF_CAIXA: TIntegerField
      FieldName = 'ECF_CAIXA'
      Origin = 'ECF_CAIXA'
    end
    object fdqryTB_NFCEECF_MOSTRAR_VENDAS: TStringField
      FieldName = 'ECF_MOSTRAR_VENDAS'
      Origin = 'ECF_MOSTRAR_VENDAS'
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
    Left = 859
    Top = 840
  end
  object frxTicketCozinha: TfrxReport
    Tag = 1
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintMode = pmSplit
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42425.726429004600000000
    ReportOptions.LastChange = 45701.481011504630000000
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
    object ImpressaoTicketPainelSenha: TfrxReportPage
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
      EndlessHeight = True
      ResetPageNumbers = True
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 31.529228940000000000
        Top = 109.606370000000000000
        Width = 260.787570000000000000
        object Memo24: TfrxMemoView
          Align = baClient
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
          Left = 0.921259840000000000
          Top = 17.737541580000000000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'C'#211'DIGO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Top = 2.000699470000001000
          Width = 257.763830790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'DESCRI'#199#195'O DO PRODUTO')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 73.921259840000000000
          Top = 17.737541580000000000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'QTDE')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 114.631578950000000000
          Top = 17.737541580000000000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'UN.')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 139.526315790000000000
          Top = 17.737541580000000000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'UNIT.(R$)')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 196.388276690000000000
          Top = 17.737541580000000000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'VL. ITEM(R$)')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 28.346424960000000000
        Top = 18.897650000000000000
        Width = 260.787570000000000000
        object Memo2: TfrxMemoView
          Left = 0.921259840000000000
          Width = 258.897630470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'SENHA: [frxDBDtsCozinhaCapa."COZ_PEDIDO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ItensOrcamento: TfrxMasterData
        FillType = ftBrush
        Height = 31.370078740000000000
        Top = 185.196970000000000000
        Width = 260.787570000000000000
        DataSet = frxdbCozinhaItens
        DataSetName = 'frxDBDtsCozinhaItens'
        RowCount = 0
        object Memo16: TfrxMemoView
          Left = 0.921259840000000000
          Top = 17.763779530000020000
          Width = 72.092911050000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_PRODUTO_DIGITADO"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 0.921259840000000000
          Top = 0.934006839999995000
          Width = 257.763830790000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."PRD_DESCRICAO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 73.921259840000000000
          Top = 17.763779530000020000
          Width = 39.685039370000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_QUANTIDADE"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 114.631578950000000000
          Top = 17.763779530000020000
          Width = 22.677180000000000000
          Height = 11.338582680000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_UNIDADE"] X')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 139.526315790000000000
          Top = 17.763779530000020000
          Width = 55.559045350000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_UNITARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 196.388276690000000000
          Top = 17.763779530000020000
          Width = 60.472480000000000000
          Height = 11.338582680000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDtsItens."ORCI_VALOR_TOTAL"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 238.110390000000000000
        Width = 260.787570000000000000
        DataSet = frxdbCozinhaComplemento
        DataSetName = 'frxDBDtsCozinhaComplemento'
        Filter = 
          '<frxDBDtsCozinhaItens."COZ_ITEM_SEQ"> = <frxDBDtsCozinhaCompleme' +
          'nto."COZ_COMP_ITEM">'
        RowCount = 0
        object frxDBDtsCozinhaComplementoCOZ_COMP_DESC: TfrxMemoView
          Top = 0.755905509999990900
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
          Memo.UTF8W = (
            '[frxDBDtsCozinhaComplemento."COZ_COMP_DESC"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Top = 162.519790000000000000
        Width = 260.787570000000000000
        Condition = 'frxDBDtsCozinhaItens."COZ_ITEM_SEQ"'
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 279.685220000000000000
        Width = 260.787570000000000000
        object frxDBDtsCozinhaItensCOZ_ITEM_OBS: TfrxMemoView
          Top = 0.755905509999990900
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
          Memo.UTF8W = (
            '[frxDBDtsCozinhaItens."COZ_ITEM_OBS"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 28.346456690000000000
        Top = 325.039580000000000000
        Width = 260.787570000000000000
        object Memo1: TfrxMemoView
          Width = 77.480190470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total: ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 87.850449840000000000
          Width = 171.968440470000000000
          Height = 26.456710000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = [fsBold]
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
      '      (tb_orcamento.orc_ecf = :orc_ecf)  '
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
  object fdqryLISTA_PRODUTO_COMPOSICAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsOrcamento
    SQL.Strings = (
      'select'
      '    tb_orcamento.orc_dt_faturamento,'
      '    tb_orcamento_item.orci_orcamento,'
      '    tb_orcamento_item.orci_sequencial,'
      '    tb_orcamento_item.orci_produto,'
      '    tb_produto_composicao.prdc_produto,'
      '    tb_produto_composicao.prdc_materia_prima,'
      '    tb_produto.prd_descricao,'
      '    tb_produto_composicao.prdc_quantidade,'
      
        '    (tb_produto_composicao.prdc_quantidade * tb_orcamento_item.o' +
        'rci_quantidade) as Qtde_Estoque'
      'from tb_orcamento_item'
      
        '   left outer join tb_orcamento on (tb_orcamento_item.orci_empre' +
        'sa = tb_orcamento.orc_empresa) and'
      
        '                                   (tb_orcamento_item.orci_orcam' +
        'ento = tb_orcamento.orc_id)'
      
        '   left outer join tb_produto_composicao on (tb_orcamento_item.o' +
        'rci_empresa = tb_produto_composicao.prdc_empresa) and'
      
        '                                        (tb_orcamento_item.orci_' +
        'produto = tb_produto_composicao.prdc_produto)'
      
        '   left outer join tb_produto on (tb_produto_composicao.prdc_emp' +
        'resa = tb_produto.prd_empresa) and'
      
        '                                 (tb_produto_composicao.prdc_mat' +
        'eria_prima = tb_produto.prd_id)'
      'where '
      '   ('
      '      (tb_orcamento_item.orci_empresa = :prdc_empresa)'
      '   and '
      '      (tb_orcamento_item.orci_orcamento = :orci_orcamento)'
      '   and '
      '      (tb_orcamento_item.orci_sequencial = :orci_sequencial)'
      ''
      '   )')
    Left = 206
    Top = 600
    ParamData = <
      item
        Name = 'PRDC_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORCI_ORCAMENTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'ORCI_SEQUENCIAL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTO_COMPOSICAOORCI_ORCAMENTO: TIntegerField
      FieldName = 'ORCI_ORCAMENTO'
      Origin = 'ORCI_ORCAMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOORCI_SEQUENCIAL: TIntegerField
      FieldName = 'ORCI_SEQUENCIAL'
      Origin = 'ORCI_SEQUENCIAL'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_PRODUTO'
      Origin = 'PRDC_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_MATERIA_PRIMA'
      Origin = 'PRDC_MATERIA_PRIMA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 120
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOPRDC_QUANTIDADE: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDC_QUANTIDADE'
      Origin = 'PRDC_QUANTIDADE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOQTDE_ESTOQUE: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'QTDE_ESTOQUE'
      Origin = 'QTDE_ESTOQUE'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 10
    end
    object fdqryLISTA_PRODUTO_COMPOSICAOORC_DT_FATURAMENTO: TSQLTimeStampField
      FieldName = 'ORC_DT_FATURAMENTO'
      Origin = 'ORC_DT_FATURAMENTO'
    end
  end
  object dsLISTA_PRODUTO_COMPOSICAO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PRODUTO_COMPOSICAO
    Left = 206
    Top = 648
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
    Left = 60
    Top = 72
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
    object fdqryTB_ECFECF_VENDER_CODIGO_BARRAS: TStringField
      FieldName = 'ECF_VENDER_CODIGO_BARRAS'
      Origin = 'ECF_VENDER_CODIGO_BARRAS'
      Size = 1
    end
  end
end
